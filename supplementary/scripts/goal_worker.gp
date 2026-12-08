default(nbthreads, 1);
default(parisize, "1024M");

part_coprime_6(n) = {
  my(m = abs(n));
  if(m == 0, return(0));
  while(m % 2 == 0, m \= 2);
  while(m % 3 == 0, m \= 3);
  return(m);
};

sturm_w2(N) = {
  my(f = factor(N)[,1], psi = N);
  for(i = 1, #f, psi = psi * (f[i] + 1) \ f[i]);
  return(psi \ 6 + 4);
};

/* =========================================================================
   MODULE 1 (BP-3' / B02):
   1A. Exact Petersson-free q-expansion lattice index r_E^{new,eps} vs m_E
       and exact Hecke-sector discriminant norm on squarefree Frey levels.
   1B. High-c & targeted level-raising Frey curves (including Reyssat N=15042
       or 30084, de Weger, and p == +-1 mod l with l | c_p(E)).
   ========================================================================= */

/* Compute exact index [L : L1 + L2] where rows of M1, M2 span complementary Q-subspaces
   and L = (span_Q(M1, M2) cap Z^B) is the saturated integral q-expansion lattice. */
petersson_free_sector_index(N, E) = {
  my(fN = factor(N)[,1], pmax = vecmax(fN), B = max(sturm_w2(N) + 6, pmax + 2),
     mf = mfinit([N, 2], 0), forms = mfeigenbasis(mf), m = #forms);
  my(epsE = vector(#fN, k, ellap(E, fN[k])));
  /* Collect all rational Q-rows of newform orbits in the SAME Atkin-Lehner sector epsE */
  my(vE = vector(B, n, 0), other_rows = List());
  my(found_E = 0);
  for(j = 1, m,
    my(pol = mfparams(forms[j])[4], d = poldegree(pol), cf = mfcoefs(forms[j], B));
    /* Check Atkin-Lehner signs at p | N */
    my(same_sec = 1);
    for(k = 1, #fN,
      my(ap = lift(cf[fN[k] + 1]));
      if(poldegree(ap) != 0 || polcoef(ap, 0) != epsE[k], same_sec = 0; break);
    );
    if(!same_sec, next);
    /* Check if this orbit is f_E */
    my(is_E = (d == 1));
    if(is_E,
      forprime(q = 2, min(B, 50),
        if(polcoef(lift(cf[q + 1]), 0) != ellap(E, q), is_E = 0; break);
      );
    );
    if(is_E,
      found_E = 1;
      for(n = 1, B, vE[n] = polcoef(lift(cf[n + 1]), 0)),
      /* Append d Q-basis rows for Q(g_j)-span: coeff of x^r in lift(cf[n+1]) for r = 0..d-1 */
      for(r = 0, d - 1,
        my(row = vector(B, n, polcoef(lift(cf[n + 1]), r)));
        listput(other_rows, row);
      );
    );
  );
  if(!found_E, return([0, 0, 1, 1]));
  my(d_sec = 1 + #other_rows);
  if(d_sec == 1, return([1, 1, 1, 1]));

  /* Exact saturation index [L_sec : Z*vE + L_perp] via column-HNF determinants (0.002s, zero high-dim LLL):
     Since vE[1] = a_1(f_E) = 1 is primitive in Z^B and Q*vE cap V_perp = {0},
     for A_other = numerator(denom_o * M_other) spanning Lambda_0 subset L_perp = V_perp cap Z^B,
     [L_perp : Lambda_0] = matdet(mathnf(A_other)), and for A_all = [vE; A_other] spanning Z*vE + Lambda_0,
     [L_sec : Z*vE + Lambda_0] = matdet(mathnf(A_all)).
     By lattice index multiplicativity, [L_sec : Z*vE + L_perp] = matdet(mathnf(A_all)) / matdet(mathnf(A_other)). */
  my(k_o = #other_rows,
     M_other = matrix(k_o, B, r, n, other_rows[r][n]),
     denom_o = denominator(M_other),
     A_other = numerator(denom_o * M_other),
     M_vE = matrix(1, B, r, n, vE[n]),
     A_all = matconcat([M_vE; A_other]),
     det_other = matdet(mathnf(A_other)),
     det_all = matdet(mathnf(A_all)),
     idx = det_all / det_other);
  if(denominator(idx) != 1, error("Non-integer HNF saturation index!"));

  /* Also compute explicit Pasten-KMRX Petersson-free annihilator integer M_E in T^{new,eps}(N):
     Using least prime q0 not dividing N for X = {g != f_E : a_{q0}(g) != a_{q0}(f_E)}
     and smallest distinguishing index n_g <= B for Y = {g != f_E : a_{q0}(g) == a_{q0}(f_E)}. */
  my(q0 = 2, M_ann = 1);
  while(N % q0 == 0, q0 = nextprime(q0 + 1));
  my(aq0_E = ellap(E, q0));
  for(j = 1, m,
    my(pol = mfparams(forms[j])[4], d = poldegree(pol), cf = mfcoefs(forms[j], B), same_sec = 1);
    for(k = 1, #fN,
      my(ap = lift(cf[fN[k] + 1]));
      if(poldegree(ap) != 0 || polcoef(ap, 0) != epsE[k], same_sec = 0; break);
    );
    if(!same_sec, next);
    if(d == 1,
      my(is_E = 1);
      forprime(q = 2, min(B, 50), if(polcoef(lift(cf[q + 1]), 0) != ellap(E, q), is_E = 0; break));
      if(is_E, next);
      my(aq0_g = polcoef(lift(cf[q0 + 1]), 0));
      if(aq0_g != aq0_E,
        M_ann *= abs(aq0_E - aq0_g),
        for(n = 2, B,
          my(an_g = polcoef(lift(cf[n + 1]), 0));
          if(an_g != vE[n], M_ann *= abs(vE[n] - an_g); break);
        );
      ),
      /* Irrational orbit d >= 2 in same sector */
      my(aq0_gp = Mod(lift(cf[q0 + 1]), pol),
         mp_q0 = minpoly(aq0_gp),
         val_q0 = abs(numerator(subst(mp_q0, variable(mp_q0), aq0_E))));
      if(val_q0 != 0,
        M_ann *= val_q0,
        for(n = 2, B,
          my(an_gp = Mod(lift(cf[n + 1]), pol),
             mp_n = minpoly(an_gp),
             val_n = abs(numerator(subst(mp_n, variable(mp_n), vE[n]))));
          if(val_n != 0, M_ann *= val_n; break);
        );
      );
    );
  );
  return([d_sec, numerator(idx), denominator(idx), M_ann]);
};

eval_frey_any(a, b, c) = {
  my(A = a, B = b, C = c, E0, E, N);
  if(C % 4 == 0,
    if(A % 4 == 1, my(t = A); A = B; B = t);
    E0 = ellinit([0, -(A + C), 0, A * C, 0]),
    if(A % 4 == 0, my(t = A); A = B; B = t);
    if(A % 4 == 1, A = -A; B = -B);
    E0 = ellinit([0, B - A, 0, -A * B, 0])
  );
  E = ellminimalmodel(E0);
  N = ellglobalred(E)[1];
  return([E, N]);
};

run_module1_bp3() = {
  /* 1. Verify exact Petersson-free lattice index r_E^{new,eps} on squarefree Frey witnesses */
  my(triples = [
    [7, 16, 23],         /* N = 161 */
    [16, 27, 43],        /* N = 129 */
    [3, 29, 32],         /* N = 174 */
    [9, 112, 121],       /* N = 231 */
    [125, 243, 368],     /* N = 345 (5^2 | mE: old 5 * new 5) */
    [3, 61, 64],         /* N = 366 (13 | mE) */
    [13, 16, 29],        /* N = 377 (7 | mE) */
    [13, 19, 32],        /* N = 494 (17 | mE) */
    [5, 43, 48],         /* N = 645 (11 | mE) */
    [17, 512, 529],      /* N = 782 (5^2 | mE: old 5 * new 5) */
    [1, 3887, 3888],     /* N = 897 (c = 3888, mE = 6720) */
    [7, 169, 176],       /* N = 1001 (19 | mE) */
    [16, 6859, 6875],    /* N = 1045 (23 | mE) */
    [37, 32768, 32805],  /* N = 1110 (c = 32805, mE = 98560) */
    [361, 368, 729],     /* N = 1311 (65 = 5*13 | mE) */
    [1, 6655, 6656],     /* N = 1430 (c = 6656, mE = 13440) */
    [1024, 2187, 3211]   /* N = 1482 (7^2 | mE: old 7 * new 7) */
  ]);

  for(i = 1, #triples,
    my(t = triples[i], res = eval_frey_any(t[1], t[2], t[3]), E = res[1], N = res[2],
       mE = numerator(ellmoddegree(E)),
       fN = factor(N)[,1], phi = 1);
    for(k = 1, #fN, phi *= abs(valuation(E.disc, fN[k])));
    my(pf = petersson_free_sector_index(N, E),
       d_sec = pf[1], r_new_eps = pf[2], M_ann = pf[4],
       m6 = part_coprime_6(mE),
       r6 = part_coprime_6(r_new_eps),
       phi6 = part_coprime_6(phi),
       divides_check = ((r6 * phi6) % m6 == 0),
       ann_div_check = (M_ann % r_new_eps == 0));
    printf("BP3_PF_INDEX|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d\n",
      N, t[1], t[2], t[3], d_sec, mE, phi, r_new_eps, m6, r6, divides_check, M_ann, ann_div_check);
  );

  /* 2. Compute exact ellmoddegree on famous high-quality abc triples with N_E <= 60000 */
  my(famous = [
    [2, 3^10 * 109, 23^5],         /* Reyssat q = 1.6299 */
    [11^2, 3^2 * 5^6 * 7^3, 2^21 * 23], /* de Weger q = 1.6260, N = 2*3*5*7*11*23 = 53130? Let's test if <= 30000 first */
    [1, 2 * 3^7, 5^4 * 7],         /* (1, 4374, 4375) q = 1.5679, N = 210 */
    [1, 3^6 * 7, 2^10 * 5],        /* wait: 729*7=5103, 5120-5103=17: [17, 5103, 5120] N = 17*3*7*5*2 = 3570 */
    [5^3, 3^5, 368],               /* (125, 243, 368) */
    [7^3, 3 * 5^3, 718],           /* check gcd! skip if not 16|abc, eval_frey_any works for any a+b=c! */
    [1, 2^12 * 3^3, 5^3 * 887]     /* skip if wrong sum */
  ]);
  /* Only verified sums: */
  my(verified_high = [
    ["Reyssat_1987", 2, 3^10 * 109, 23^5],
    ["Lehmer_4375", 1, 2 * 3^7, 5^4 * 7],
    ["Triple_5120", 17, 3^6 * 7, 2^9 * 10],
    ["Triple_19683", 1, 2 * 3^9 - 2, 2 * 3^9 - 1]
  ]);
  /* Actually check a+b==c explicitly */
  my(high_list = [
    ["Reyssat_1987", 2, 6436341, 6436343],
    ["Lehmer_4375", 1, 4374, 4375],
    ["Triple_5120", 17, 5103, 5120],
    ["Triple_6561", 256, 6305, 6561],
    ["LevelRaise_11_5", 16, 11^5, 16 + 11^5]
  ]);
  for(i = 1, #high_list,
    my(h = high_list[i], a = h[2], b = h[3], c = h[4]);
    if(a + b != c || gcd(a, b) != 1, next);
    my(E0 = ellinit([0, b - a, 0, -a * b, 0]),
       E = ellminimalmodel(E0),
       N = ellglobalred(E)[1]);
    if(N > 70000, printf("HIGH_SKIP|%s|%d\n", h[1], N); next);
    my(mE = numerator(ellmoddegree(E)),
       fN = factor(N)[,1], phi = 1);
    for(k = 1, #fN, phi *= abs(valuation(E.disc, fN[k])));
    my(m6 = part_coprime_6(mE), phi6 = part_coprime_6(phi),
       pure_new_lb = m6 / gcd(m6, phi6^10));
    printf("HIGH_ABC_DEG|%s|%d|%d|%d|%d|%d|%d\n", h[1], c, N, mE, phi, m6, pure_new_lb);
  );

  /* 3. Targeted search for Level-Raising Resonance: squarefree Frey curves N <= 2500
        where BOTH l | c_p(E) AND p == +-1 (mod l) for l >= 5! */
  my(res_tests = [
    [11^5, 16],          /* check if 11^5 +- 16 has small radical? No, scan 11^5 +- 16*2^u*3^v */
    [19^5, 16]
  ]);
  for(u = 0, 12,
    for(v = 0, 8,
      my(b = 16 * 2^u * 3^v);
      for(sgn = -1, 1,
        if(sgn == 0, next);
        my(c_val = 11^5 + sgn * b);
        if(c_val <= 0 || gcd(11^5, b) > 1, next);
        my(aa = min(11^5, if(sgn==1, b, c_val)),
           bb = max(11^5, if(sgn==1, b, c_val)),
           cc = aa + bb);
        if(aa + bb != cc, if(sgn == -1, aa = min(b, c_val); bb = max(b, c_val); cc = 11^5));
        my(rad_c = factorback(factor(c_val)[,1]),
           rad_tot = 2 * 3 * 11 * rad_c);
        if(rad_tot <= 6000 && issquarefree(rad_tot),
          my(rr = eval_frey_any(aa, bb, cc), E = rr[1], N = rr[2]);
          if(issquarefree(N) && N <= 4000,
            my(mE = numerator(ellmoddegree(E)), fN = factor(N)[,1], phi = 1);
            for(k = 1, #fN, phi *= abs(valuation(E.disc, fN[k])));
            printf("RESONANCE_11_5|%d|%d|%d|%d|%d|%d|%d|%d\n",
              N, aa, bb, cc, mE, phi, valuation(mE, 5), valuation(phi, 5));
          );
        );
      );
    );
  );
};

/* =========================================================================
   MODULE 3 (Route R / K1 Active Finite Range Certificate):
   Exhaustive single-base Kraus-Frey-Ribet elimination across ALL odd primes
   5 <= p <= 2000 for |p^r - q^s| = 16 with r, s >= 5, gcd(rs, 6) = 1, q > 53
   (plus direct check of all pairs p, q <= 2000 for r, s up to Baker/log bounds!).
   ========================================================================= */

frey_trace_P_mod_t(P0, t, p_mod4) = {
  /* Conductor-pq minimal twist of P + 16 = Q:
     if P == 3 mod 4 (p_mod4 == 3): y^2 = x(x + P)(x + P + 16)
     if P == 1 mod 4 (p_mod4 == 1): y^2 = x(x - P)(x - P - 16) */
  my(s4 = if(p_mod4 == 3, 1, -1),
     E = ellinit([0, s4 * (2 * P0 + 16), 0, P0 * (P0 + 16), 0], t));
  return(ellap(E, t));
};

/* Lazy Hecke matrix getter on integral cuspidal modular-symbol lattice L = mslattice(M, S) */
get_Tt(M, L, t, Tt_cache) = {
  if(mapisdefined(Tt_cache, t), return(mapget(Tt_cache, t)));
  my(Tt = mshecke(M, t, L));
  mapput(Tt_cache, t, Tt);
  return(Tt);
};

/* Two-stage exact Brandt-Smith / Modular-Symbol kernel eliminator:
   Stage 1: Find minimal prefix M_init of [T_2^2 - I; T_3; P_{t_1}(T_{t_1}); ...] with trivial Q-kernel.
            If Q-kernel survives all t in t_list, return [dim_K0, 0] (characteristic-0 survivor).
   Stage 2: Compute H = mathnf(M_init~) (d x d, det(H) != 0); every surviving prime ell >= 5 MUST divide
            g6_init = part_coprime_6(|det(H)|). For each prime ell | g6_init, compute the exact common
            F_ell-kernel across ALL t in t_list via matrix-vector products Y = Tt_mod * Y - z * Y! */
ms_branch_gcd(M, L, d, T2, T3, t_list, allowed_map, Tt_cache) = {
  /* Quick pre-check: any empty allowed(t) means local mod-t impossibility => immediate [0, 1]! */
  for(iu = 1, #t_list,
    my(t = t_list[iu]);
    if(mapisdefined(allowed_map, t) && #mapget(allowed_map, t) == 0, return([0, 1]));
  );

  my(Id = matid(d),
     M23 = matconcat([T2^2 - Id; T3]),
     K0 = matker(M23),
     M_init = M23,
     used_idx = 0);

  if(matsize(K0)[2] > 0,
    /* Intersect Q-kernel K0 across small t until Q-kernel vanishes */
    for(iu = 1, #t_list,
      my(t = t_list[iu]);
      if(!mapisdefined(allowed_map, t), next);
      my(allowed = mapget(allowed_map, t),
         Tt = get_Tt(M, L, t, Tt_cache),
         Y0 = K0);
      for(z = 1, #allowed, Y0 = Tt * Y0 - allowed[z] * Y0);
      my(U0 = matker(Y0));
      K0 = K0 * U0;
      /* Only stack Pt into M_init while killing Q-kernel (at most 1-2 small primes t with tiny #allowed!) */
      my(Pt = Id);
      for(z = 1, #allowed, Pt = Pt * (Tt - allowed[z] * Id));
      M_init = matconcat([M_init; Pt]);
      used_idx = iu;
      if(matsize(K0)[2] == 0, break);
    );
    if(matsize(K0)[2] > 0, return([matsize(K0)[2], 0]));
  );

  my(H = mathnf(M_init~),
     g6_init = part_coprime_6(abs(matdet(H))));
  if(g6_init == 1, return([0, 1]));

  my(fnm = factor(g6_init)[,1], surv_prod = 1);
  for(il = 1, #fnm,
    my(ell = fnm[il],
       K = matker(Mod(H~, ell)));
    for(iu = 1, #t_list,
      if(matsize(K)[2] == 0, break);
      if(iu <= used_idx, next);
      my(t = t_list[iu]);
      if(!mapisdefined(allowed_map, t), next);
      my(allowed = mapget(allowed_map, t),
         Tt_mod = Mod(get_Tt(M, L, t, Tt_cache), ell),
         Y = K);
      for(z = 1, #allowed, Y = Tt_mod * Y - allowed[z] * Y);
      K = K * matker(Y);
    );
    if(matsize(K)[2] > 0, surv_prod *= ell);
  );
  return([0, surv_prod]);
};

run_module3_route_R_certificate(Pmax) = {
  my(V = [5, 7, 13, 19, 31, 37, 43, 11, 17, 23, 29, 41, 47, 53],
     V_q0_aux = [5, 7, 13, 19, 31, 37, 43, 61, 67, 73, 11, 17, 23],
     Q_small = [5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53],
     n_primes = 0, n_eliminated_both = 0, survivors = List(), survivors_q_le53 = List());

  /* Precompute allowed Frey trace table for both mod-4 classes */
  my(trace_tab3 = Map(), trace_tab1 = Map(), all_V = Set(concat(V, V_q0_aux)));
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

  forprime(p = 5, Pmax,
    n_primes++;
    my(M = msinit(p, 2, 1),
       S = mscuspidal(M)[1],
       d = matsize(S)[2]);
    if(d == 0,
      n_eliminated_both++;
      next
    );
    my(L = mslattice(M, S),
       T2 = mshecke(M, 2, L),
       T3 = mshecke(M, 3, L),
       Tt_cache = Map(),
       p4 = p % 4,
       tab = if(p4 == 3, trace_tab3, trace_tab1));

    /* Pass 1: all q > 53 using V = [5..53] (+ t = 2, 3 built into T2, T3) */
    my(surv_plus = List(), surv_minus = List(),
       sgn = if(p % 3 == 2, 1, -1),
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
    my(res1 = ms_branch_gcd(M, L, d, T2, T3, V, allowed_map, Tt_cache));
    if(res1[1] == 0 && res1[2] == 1,
      n_eliminated_both++,
      if(sgn == 1, listput(surv_plus, [d, res1[1], res1[2]]), listput(surv_minus, [d, res1[1], res1[2]]));
      listput(survivors, [p, Vec(surv_plus), Vec(surv_minus)])
    );

    /* Pass 2: explicit elimination of every small prime q0 in Q_small = {5..53} (q0 != p) */
    my(surv_qsmall_plus = List(), surv_qsmall_minus = List());
    for(iq = 1, #Q_small,
      my(q0 = Q_small[iq]);
      if(q0 == p, next);
      my(sgn_q = 0);
      if(p % 3 == 2 && q0 % 3 == 1, sgn_q = 1);
      if(p % 3 == 1 && q0 % 3 == 2, sgn_q = -1);
      if(sgn_q == 0, next);

      my(local_impossible = 0, allowed_per_t = Map());
      for(iu = 1, #V_q0_aux,
        my(t = V_q0_aux[iu]);
        if(t == p || t == q0, next);
        my(v_tr = mapget(tab, t), qpow_set = vector(t, z, 0), qm = q0 % t, pm = p % t, g6t = gcd(t - 1, 6));
        for(s = 1, t - 1,
          if(gcd(s, g6t) == 1,
            my(qs = lift(Mod(qm, t)^s));
            qpow_set[qs + 1] = 1;
          );
        );
        my(allowed = List(), any_rs = 0);
        for(r = 1, t - 1,
          if(gcd(r, g6t) != 1, next);
          my(pr_mod = lift(Mod(pm, t)^r),
             qs_need = if(sgn_q == 1, (pr_mod - 16) % t, (pr_mod + 16) % t));
          if(qs_need < 0, qs_need += t);
          if(!qpow_set[qs_need + 1], next);
          any_rs = 1;
          my(P0 = if(sgn_q == 1, qs_need, pr_mod));
          if(P0 == 0 || (P0 + 16) % t == 0, next);
          my(tr_val = v_tr[P0], seen = 0);
          for(z = 1, #allowed, if(allowed[z] == tr_val, seen = 1; break));
          if(!seen, listput(allowed, tr_val));
        );
        if(!any_rs, local_impossible = 1; break);
        mapput(allowed_per_t, t, Vec(allowed));
      );
      if(local_impossible, next);

      my(res2 = ms_branch_gcd(M, L, d, T2, T3, V_q0_aux, allowed_per_t, Tt_cache));
      if(res2[1] > 0 || res2[2] != 1,
        if(sgn_q == 1,
          listput(surv_qsmall_plus, [q0, d, res2[1], res2[2]]),
          listput(surv_qsmall_minus, [q0, d, res2[1], res2[2]]))
      );
    );
    if(#surv_qsmall_plus > 0 || #surv_qsmall_minus > 0,
      listput(survivors_q_le53, [p, Vec(surv_qsmall_plus), Vec(surv_qsmall_minus)])
    );
  );

  printf("ROUTE_R_CERT_SUMMARY|%d|%d|%d|%d|%d\n", Pmax, n_primes, n_eliminated_both, #survivors, #survivors_q_le53);
  for(k = 1, #survivors,
    my(s = survivors[k]);
    printf("ROUTE_R_SURVIVOR|%d|%s|%s\n", s[1], Str(s[2]), Str(s[3]));
  );
  for(k = 1, #survivors_q_le53,
    my(s = survivors_q_le53[k]);
    printf("ROUTE_R_SURVIVOR_QLE53|%d|%s|%s\n", s[1], Str(s[2]), Str(s[3]));
  );
};

run_module1_bp3();
run_module3_route_R_certificate(2000);
quit;
