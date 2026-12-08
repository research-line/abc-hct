/* =========================================================================
   export_pass2_29pairs.gp
   Exports explicit strict (t != p, t != q0, t != ell') witnesses for ALL
   non-locally-eliminated Pass-2 pairs (p, q0) with 5 <= p <= 2000 and
   q0 in {5..53} on |p^r - q_0^s| = 16 (r, s >= 5, gcd(rs, 6) = 1).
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

ms_branch_witness(M, L, d, T2, T3, t_list, allowed_map, Tt_cache) = {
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
       K = matker(Mod(M23, ell)),
       t_kill = 0);
    if(matsize(K)[2] == 0,
      t_kill = 3,
      for(iu = 1, #t_list,
        my(t = t_list[iu]);
        if(t == ell, next);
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

run_pass2_export() = {
  gettime();
  my(V_q0_aux = [5, 7, 13, 19, 31, 37, 43, 61, 67, 73, 11, 17, 23],
     Q_small = [5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53],
     trace_tab3 = Map(), trace_tab1 = Map(),
     n_total_pairs = 0, n_local_killed = 0, n_modular_pairs = 0, n_survivors = 0,
     rows_str = List());

  for(iu = 1, #V_q0_aux,
    my(t = V_q0_aux[iu],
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
    if(p == 5 || p == 7 || p == 13, next); /* genus 0 */
    my(tab = if(p % 4 == 3, trace_tab3, trace_tab1),
       M_inited = 0, M, S, d, L, T2, T3, Tt_cache);

    for(iq = 1, #Q_small,
      my(q0 = Q_small[iq]);
      if(q0 == p, next);
      my(sgn_q = 0);
      if(p % 3 == 2 && q0 % 3 == 1, sgn_q = 1);
      if(p % 3 == 1 && q0 % 3 == 2, sgn_q = -1);
      if(sgn_q == 0, next);
      n_total_pairs++;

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

      if(local_imp,
        n_local_killed++;
        next
      );

      /* Only initialize msinit(p, 2, 1) for the 29 non-local pairs! */
      n_modular_pairs++;
      if(!M_inited,
        M = msinit(p, 2, 1);
        S = mscuspidal(M)[1];
        d = matsize(S)[2];
        L = mslattice(M, S);
        T2 = mshecke(M, 2, L);
        T3 = mshecke(M, 3, L);
        Tt_cache = Map();
        M_inited = 1;
      );

      my(res2 = ms_branch_witness(M, L, d, T2, T3, V_q0_aux, allowed_per_t, Tt_cache),
         ok = (res2[1] == 0 && res2[2] == 1));
      if(!ok, n_survivors++);

      my(w_vec = res2[5], w_strs = List());
      for(iw = 1, #w_vec,
        my(w = w_vec[iw]);
        listput(w_strs, Str("[", w[1], ",", w[2], ",", w[3], "]"));
      );
      my(init_vec = res2[4], init_strs = List());
      for(ii = 1, #init_vec, listput(init_strs, Str(init_vec[ii])));

      listput(rows_str, Str(
        "{\"p\":", p,
        ",\"q0\":", q0,
        ",\"dim\":", d,
        ",\"branch\":\"", if(sgn_q == 1, "+16", "-16"),
        "\",\"q_ker_dim\":", res2[1],
        ",\"surv_prod\":", res2[2],
        ",\"g6_init\":\"", res2[3],
        "\",\"init_ts\":[", strjoin(Vec(init_strs), ","),
        "],\"ell_t_kill_dim\":[", strjoin(Vec(w_strs), ","),
        "],\"eliminated\":", if(ok, "true", "false"), "}"
      ));
    );
  );

  my(elapsed_ms = gettime(),
     fp = fileopen("MAC_ROUTE_R_PASS2_29PAIRS_20261208.json", "w"));
  filewrite(fp, "{");
  filewrite(fp, "  \"schema\": \"abc.route_r.k1_cert_pass2_nonlocal_pairs.v1\",");
  filewrite(fp, "  \"host\": \"Mac Studio (local Apple Silicon workstation)\",");
  filewrite(fp, "  \"strict_t_ne_p_q0_ell_enforced\": true,");
  filewrite(fp, Str("  \"n_total_genus_pos_pairs_tested\": ", n_total_pairs, ","));
  filewrite(fp, Str("  \"n_locally_impossible_pairs\": ", n_local_killed, ","));
  filewrite(fp, Str("  \"n_modular_witness_pairs\": ", n_modular_pairs, ","));
  filewrite(fp, Str("  \"n_surviving_pairs\": ", n_survivors, ","));
  filewrite(fp, Str("  \"elapsed_ms\": ", elapsed_ms, ","));
  filewrite(fp, "  \"modular_pair_witnesses\": [");
  for(ir = 1, #rows_str,
    my(comma = if(ir < #rows_str, ",", ""));
    filewrite(fp, Str("    ", rows_str[ir], comma));
  );
  filewrite(fp, "  ]");
  filewrite(fp, "}");
  fileclose(fp);
  print("DONE_29PAIRS total=", n_total_pairs, " local=", n_local_killed, " mod=", n_modular_pairs, " surv=", n_survivors, " ms=", elapsed_ms);
};

run_pass2_export();
quit;
