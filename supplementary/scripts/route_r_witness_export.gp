/* =========================================================================
   route_r_witness_export.gp
   Exports per-prime reproducible certificate witnesses for all 301 primes
   5 <= p <= 2000 on |p^r - q^s| = 16 (r, s >= 5, gcd(rs, 6) = 1),
   STRICTLY enforcing t != ell' (in addition to t != p and t != q0) in every
   mod-ell' kernel intersection step!
   ========================================================================= */

default(parisize, 256000000);
default(parisizemax, 1024000000);

part_coprime_6(n) = {
  my(m = abs(n));
  if(m == 0, return(0));
  while(m % 2 == 0, m /= 2);
  while(m % 3 == 0, m /= 3);
  return(m);
};

frey_trace_P_mod_t(P0, t, p_mod4) = {
  my(s4 = if(p_mod4 == 3, 1, -1),
     E = ellinit([0, s4 * (2 * P0 + 16), 0, P0 * (P0 + 16), 0], t));
  return(ellap(E, t));
};

get_Tt(M, L, t, Tt_cache) = {
  if(mapisdefined(Tt_cache, t), return(mapget(Tt_cache, t)));
  my(Tt = mshecke(M, t, L));
  mapput(Tt_cache, t, Tt);
  return(Tt);
};

/* Strict t != ell eliminator with explicit per-ell witness logging:
   Returns [q_ker_dim, surv_prod, g6_init_str, init_t_used, ell_witnesses]
   where ell_witnesses is a vector of [ell, t_kill, final_dim] for each prime ell >= 5 dividing g6_init.
   Crucially: if an initial Q-kernel prime t_init happened to equal ell, we DO NOT trust H~ mod ell alone;
   instead we rebuild the mod-ell kernel starting purely from [T2^2 - I; T3] mod ell (which only uses 2, 3 < 5)
   and intersect ONLY over t in t_list with t != ell! */
ms_branch_witness(M, L, d, T2, T3, t_list, allowed_map, Tt_cache) = {
  for(iu = 1, #t_list,
    my(t = t_list[iu]);
    if(mapisdefined(allowed_map, t) && #mapget(allowed_map, t) == 0,
      return([0, 1, "1", [t], [[0, t, 0]]])
    );
  );

  my(Id = matid(d),
     M23 = matconcat([T2^2 - Id; T3]),
     K0 = matker(M23),
     M_init = M23,
     init_ts = List());

  if(matsize(K0)[2] > 0,
    for(iu = 1, #t_list,
      my(t = t_list[iu]);
      if(!mapisdefined(allowed_map, t), next);
      my(allowed = mapget(allowed_map, t),
         Tt = get_Tt(M, L, t, Tt_cache),
         Y0 = K0);
      for(z = 1, #allowed, Y0 = Tt * Y0 - allowed[z] * Y0);
      my(U0 = matker(Y0));
      K0 = K0 * U0;
      my(Pt = Id);
      for(z = 1, #allowed, Pt = Pt * (Tt - allowed[z] * Id));
      M_init = matconcat([M_init; Pt]);
      listput(init_ts, t);
      if(matsize(K0)[2] == 0, break);
    );
    if(matsize(K0)[2] > 0, return([matsize(K0)[2], 0, "0", Vec(init_ts), []]));
  );

  my(H = mathnf(M_init~),
     g6_init = part_coprime_6(abs(matdet(H))));
  if(g6_init == 1 && #init_ts == 0,
    return([0, 1, "1", [], []])
  );

  /* Candidate primes: all prime divisors ell >= 5 of g6_init, PLUS any t in init_ts (in case t == ell was used in M_init!) */
  my(cand_set = List());
  if(g6_init > 1,
    my(f = factor(g6_init)[,1]);
    for(i = 1, #f, listput(cand_set, f[i]));
  );
  for(i = 1, #init_ts,
    if(init_ts[i] >= 5, listput(cand_set, init_ts[i]));
  );
  my(cands = Set(Vec(cand_set)),
     surv_prod = 1,
     w_list = List());

  for(il = 1, #cands,
    my(ell = cands[il],
       /* Start purely from M23 mod ell (uses ONLY t = 2, 3, so NEVER t = ell >= 5!) */
       K = matker(Mod(M23, ell)),
       t_kill = 0);
    if(matsize(K)[2] == 0,
      t_kill = 3,
      for(iu = 1, #t_list,
        my(t = t_list[iu]);
        if(t == ell, next); /* STRICTLY EXCLUDE t == ell! */
        if(!mapisdefined(allowed_map, t), next);
        my(allowed = mapget(allowed_map, t),
           Tt_mod = Mod(get_Tt(M, L, t, Tt_cache), ell),
           Y = K);
        for(z = 1, #allowed, Y = Tt_mod * Y - allowed[z] * Y);
        K = K * matker(Y);
        if(matsize(K)[2] == 0,
          t_kill = t;
          break
        );
      );
    );
    listput(w_list, [ell, t_kill, matsize(K)[2]]);
    if(matsize(K)[2] > 0, surv_prod *= ell);
  );
  return([0, surv_prod, Str(g6_init), Vec(init_ts), Vec(w_list)]);
};

export_json() = {
  my(t0 = gettime(),
     V = [5, 7, 13, 19, 31, 37, 43, 11, 17, 23, 29, 41, 47, 53],
     V_q0_aux = [5, 7, 13, 19, 31, 37, 43, 61, 67, 73, 11, 17, 23],
     Q_small = [5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53],
     trace_tab3 = Map(), trace_tab1 = Map(), all_V = Set(concat(V, V_q0_aux)),
     n_primes = 0, n_elim_pass1 = 0, n_qsmall_pairs_tested = 0, n_qsmall_survivors = 0,
     rows_str = List());

  for(iu = 1, #all_V,
    my(t = all_V[iu],
       vt3 = vector(t - 1, P0, 9999),
       vt1 = vector(t - 1, P0, 9999));
    for(P0 = 1, t - 1,
      if((P0 + 16) % t != 0,
        vt3[P0] = frey_trace_P_mod_t(P0, t, 3);
        vt1[P0] = frey_trace_P_mod_t(P0, t, 1);
      );
    );
    mapput(trace_tab3, t, vt3);
    mapput(trace_tab1, t, vt1);
  );

  forprime(p = 5, 2000,
    n_primes++;
    my(M = msinit(p, 2, 1),
       S = mscuspidal(M)[1],
       d = matsize(S)[2],
       sgn = if(p % 3 == 2, 1, -1),
       sgn_str = if(sgn == 1, "+16", "-16"));

    if(d == 0,
      n_elim_pass1++;
      listput(rows_str, Str("{\"p\":", p, ",\"dim\":0,\"branch\":\"", sgn_str, "\",\"method\":\"genus_0\",\"pass1_eliminated\":true,\"pass2_q_le_53_survivors\":0}"));
      next
    );

    my(L = mslattice(M, S),
       T2 = mshecke(M, 2, L),
       T3 = mshecke(M, 3, L),
       Tt_cache = Map(),
       tab = if(p % 4 == 3, trace_tab3, trace_tab1),
       allowed_map = Map());

    for(iu = 1, #V,
      my(t = V[iu]);
      if(t == p, next);
      my(v_tr = mapget(tab, t), allowed = List(), pm = p % t, g6t = gcd(t - 1, 6));
      for(r = 1, t - 1,
        if(gcd(r, g6t) != 1, next);
        my(pr_mod = lift(Mod(pm, t)^r),
           P0 = if(sgn == 1, (pr_mod - 16) % t, pr_mod % t));
        if(P0 < 0, P0 += t);
        if(P0 == 0 || (P0 + 16) % t == 0, next);
        my(tr_val = v_tr[P0], seen = 0);
        for(z = 1, #allowed, if(allowed[z] == tr_val, seen = 1; break));
        if(!seen, listput(allowed, tr_val));
      );
      mapput(allowed_map, t, Vec(allowed));
    );

    my(res1 = ms_branch_witness(M, L, d, T2, T3, V, allowed_map, Tt_cache),
       p1_ok = (res1[1] == 0 && res1[2] == 1));
    if(p1_ok, n_elim_pass1++);

    /* Pass 2: all q0 in Q_small with t != p, t != q0, AND t != ell */
    my(p2_surv = 0, p2_tested = 0);
    for(iq = 1, #Q_small,
      my(q0 = Q_small[iq]);
      if(q0 == p, next);
      my(sgn_q = 0);
      if(p % 3 == 2 && q0 % 3 == 1, sgn_q = 1);
      if(p % 3 == 1 && q0 % 3 == 2, sgn_q = -1);
      if(sgn_q == 0, next);
      p2_tested++;
      n_qsmall_pairs_tested++;

      my(local_imp = 0, allowed_per_t = Map());
      for(iu = 1, #V_q0_aux,
        my(t = V_q0_aux[iu]);
        if(t == p || t == q0, next);
        my(v_tr = mapget(tab, t), qpow_set = vector(t, z, 0), qm = q0 % t, pm = p % t, g6t = gcd(t - 1, 6));
        for(s = 1, t - 1,
          if(gcd(s, g6t) == 1,
            my(qs = lift(Mod(qm, t)^s));
            if(qs > 0, qpow_set[qs] = 1);
          );
        );
        my(allowed = List());
        for(r = 1, t - 1,
          if(gcd(r, g6t) != 1, next);
          my(pr = lift(Mod(pm, t)^r),
             qs_need = if(sgn_q == 1, (pr - 16) % t, (pr + 16) % t));
          if(qs_need < 0, qs_need += t);
          if(qs_need == 0 || qpow_set[qs_need] == 0, next);
          my(P0 = if(sgn_q == 1, qs_need, pr));
          if(P0 == 0 || (P0 + 16) % t == 0, next);
          my(tr_val = v_tr[P0], seen = 0);
          for(z = 1, #allowed, if(allowed[z] == tr_val, seen = 1; break));
          if(!seen, listput(allowed, tr_val));
        );
        if(#allowed == 0, local_imp = 1; break);
        mapput(allowed_per_t, t, Vec(allowed));
      );
      if(!local_imp,
        my(res2 = ms_branch_witness(M, L, d, T2, T3, V_q0_aux, allowed_per_t, Tt_cache));
        if(!(res2[1] == 0 && res2[2] == 1),
          p2_surv++;
          n_qsmall_survivors++
        );
      );
    );

    /* Format ell_witnesses JSON array */
    my(w_vec = res1[5], w_strs = List());
    for(iw = 1, #w_vec,
      my(w = w_vec[iw]);
      listput(w_strs, Str("[", w[1], ",", w[2], ",", w[3], "]"));
    );
    my(init_vec = res1[4], init_strs = List());
    for(ii = 1, #init_vec, listput(init_strs, Str(init_vec[ii])));

    listput(rows_str, Str(
      "{\"p\":", p,
      ",\"dim\":", d,
      ",\"branch\":\"", sgn_str,
      "\",\"q_ker_dim\":", res1[1],
      ",\"surv_prod\":", res1[2],
      ",\"g6_init\":\"", res1[3],
      "\",\"init_ts\":[", strjoin(Vec(init_strs), ","),
      "],\"ell_t_kill_dim\":[", strjoin(Vec(w_strs), ","),
      "],\"pass1_eliminated\":", if(p1_ok, "true", "false"),
      ",\"pass2_q_le_53_tested\":", p2_tested,
      ",\"pass2_q_le_53_survivors\":", p2_surv, "}"
    ));
  );

  my(elapsed_ms = gettime(),
     fp = fileopen("MAC_ROUTE_R_CERT_2000_WITNESSES_20261208.json", "w"));
  filewrite(fp, "{");
  filewrite(fp, Str("  \"schema\": \"abc.route_r.k1_cert_2000_strict_t_ne_ell.v1\","));
  filewrite(fp, Str("  \"host\": \"Mac Studio (local Apple Silicon workstation)\","));
  filewrite(fp, Str("  \"strict_t_ne_ell_enforced\": true,"));
  filewrite(fp, Str("  \"p_max\": 2000,"));
  filewrite(fp, Str("  \"n_odd_primes_5_to_2000\": ", n_primes, ","));
  filewrite(fp, Str("  \"n_eliminated_pass1_q_gt_53\": ", n_elim_pass1, ","));
  filewrite(fp, Str("  \"n_q_le_53_pairs_tested\": ", n_qsmall_pairs_tested, ","));
  filewrite(fp, Str("  \"n_q_le_53_survivors\": ", n_qsmall_survivors, ","));
  filewrite(fp, Str("  \"elapsed_ms\": ", elapsed_ms, ","));
  filewrite(fp, "  \"prime_certificates\": [");
  for(ir = 1, #rows_str,
    my(comma = if(ir < #rows_str, ",", ""));
    filewrite(fp, Str("    ", rows_str[ir], comma));
  );
  filewrite(fp, "  ]");
  filewrite(fp, "}");
  fileclose(fp);
  print("DONE_WITNESS_EXPORT n_primes=", n_primes, " n_elim=", n_elim_pass1, " qsmall_surv=", n_qsmall_survivors, " ms=", elapsed_ms);
};

export_json();
quit;
