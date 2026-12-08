default(nbthreads, 1);
default(parisize, "1024M");
default(parisizemax, "4096M");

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
  return(psi \ 6 + 1);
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

prim_int_row(row_vec) = {
  my(d = denominator(row_vec),
     v = numerator(d * row_vec),
     g = content(v));
  if(g > 1, v = v / g);
  return(v);
};

fast_hnf_full_row(M) = {
  my(nr = matsize(M)[1], nc = matsize(M)[2]);
  if(nr == 0 || nc == 0, return(matrix(nr, 0)));
  my(rk_idx = matindexrank(M));
  if(#(rk_idx[1]) != nr, error("fast_hnf_full_row called on rank-deficient matrix!"));
  my(M0 = vecextract(M, rk_idx[1], rk_idx[2]),
     D0 = abs(matdet(M0)));
  if(D0 == 0, error("Zero determinant minor in fast_hnf_full_row!"));
  my(step = max(nr, 64), H, j);
  if(nc <= step, return(mathnfmodid(M, D0)));
  H = mathnfmodid(M0, D0);
  j = 1;
  while(j <= nc,
    my(j2 = min(nc, j + step - 1),
       blk = vecextract(M, Str("1..", nr), Str(j, "..", j2)));
    H = mathnfmodid(matconcat([H, blk]), matdet(H));
    j = j2 + 1;
  );
  return(H);
};

in_z_colspan(M, w_target) = {
  my(nr = matsize(M)[1], nc = matsize(M)[2]);
  if(nc == 0, return(w_target == matrix(nr, 1)));
  my(rk_idx = matindexrank(M), r0 = #(rk_idx[1]));
  if(r0 == 0, return(w_target == matrix(nr, 1)));
  if(r0 < nr,
    if(matrank(matconcat([M, w_target])) > r0, return(0));
    my(P_rows = rk_idx[1],
       M_piv = vecextract(M, P_rows, "1.."),
       w_piv = vecextract(w_target, P_rows, "1.."),
       H_piv = fast_hnf_full_row(M_piv),
       x_piv = matinverseimage(H_piv, w_piv));
    return(#x_piv > 0 && denominator(x_piv) == 1);
  );
  my(H = fast_hnf_full_row(M),
     x = matinverseimage(H, w_target));
  return(#x > 0 && denominator(x) == 1);
};

subring_cond_and_proj(W, w_proj, r_sec) = {
  my(d = matsize(W)[1], rk_idx = matindexrank(W), r0 = #(rk_idx[1]));
  if(r0 == 0, return([0, 0]));
  if(r0 == d,
    my(H = fast_hnf_full_row(W),
       cond_Z = matdet(H),
       x = matinverseimage(H, w_proj),
       r_Z = if(#x > 0, r_sec * denominator(x), 0));
    return([cond_Z, r_Z]);
  );
  if(matrank(matconcat([W, w_proj])) > r0, return([0, 0]));
  my(P_rows = rk_idx[1],
     M_piv = vecextract(W, P_rows, "1.."),
     w_piv = vecextract(w_proj, P_rows, "1.."),
     H_piv = fast_hnf_full_row(M_piv),
     x_piv = matinverseimage(H_piv, w_piv),
     r_Z = if(#x_piv > 0, r_sec * denominator(x_piv), 0));
  return([0, r_Z]);
};

hnf_proj_index(vE, rows_list) = {
  my(k = #rows_list, B = #vE);
  if(k == 0, return(1));
  my(prim_rows = vector(k, r, prim_int_row(rows_list[r])),
     A_sub = matrix(k, B, r, n, prim_rows[r][n]),
     H_sub = fast_hnf_full_row(A_sub),
     M_vE = matrix(1, B, r, n, vE[n]),
     A_all = matconcat([M_vE; A_sub]),
     H_all = fast_hnf_full_row(A_all),
     idx = matdet(H_all) / matdet(H_sub));
  if(denominator(idx) != 1, error("Non-integer HNF projector index!"));
  return(numerator(idx));
};

polmod_coef(x, r) = {
  if(type(x) == "t_POLMOD", return(polcoef(lift(x), r)));
  return(if(r == 0, x, 0));
};

build_hecke_mat_from_TA(H_inv, TA_all, U_base, q) = {
  my(TU = H_inv * TA_all,
     Mq = matinverseimage(U_base~, TU~)~);
  if(denominator(Mq) != 1 || Mq * U_base != TU,
    error(Str("Hecke matrix integrality/consistency error at q=", q)));
  return(Mq);
};

rational_newspace_qrows(mfM, B) = {
  my(bas = mfbasis(mfM), d = #bas);
  if(d == 0, return([]));
  my(rows = vector(d));
  for(j = 1, d,
    my(cf = mfcoefs(bas[j], B));
    rows[j] = prim_int_row(vector(B, n, cf[n + 1]));
  );
  return(rows);
};

/* =========================================================================
   MODULE B1A:
   Exact Z-lattice ideal-intersection sandwich on all 17 squarefree Frey witnesses
   ========================================================================= */
analyze_oldspace_sandwich_one(a, b, c) = {
  my(EN = eval_frey_any(a, b, c), E = EN[1], N = EN[2]);
  if(!issquarefree(N), error("Conductor not squarefree!"));
  my(fN = factor(N)[,1],
     Bs = sturm_w2(N),
     B = max(Bs + 24, vecmax(fN) + 24),
     mfN = mfinit([N, 2], 0),
     forms = mfeigenbasis(mfN),
     vE = ellan(E, B),
     epsE = vector(#fN, k, ellap(E, fN[k])));
  if(#forms == 0, error(Str("Empty newspace at N=", N)));

  my(other_new_rows = List(), other_sec_rows = List(), found_E = 0);
  for(j = 1, #forms,
    my(pol = mfparams(forms[j])[4],
       d = poldegree(pol),
       cf = mfcoefs(forms[j], B),
       same_sec = 1);
    for(k = 1, #fN,
      my(ap = lift(cf[fN[k] + 1]));
      if(poldegree(ap) != 0 || polcoef(ap, 0) != epsE[k], same_sec = 0; break);
    );
    my(is_E = (same_sec && d == 1));
    if(is_E,
      forprime(q = 2, min(B, 50),
        if(polcoef(lift(cf[q + 1]), 0) != vE[q], is_E = 0; break);
      );
    );
    if(is_E,
      found_E = 1;
      my(chk = vector(B, n, polcoef(lift(cf[n + 1]), 0)));
      if(chk != vE, error(Str("f_E q-expansion mismatch at N=", N))),
      for(r = 0, d - 1,
        my(row = prim_int_row(vector(B, n, polcoef(lift(cf[n + 1]), r))));
        listput(other_new_rows, row);
        if(same_sec, listput(other_sec_rows, row));
      );
    );
  );
  if(!found_E, error(Str("f_E not found in mfeigenbasis at N=", N)));

  my(divs = divisors(N), old_rows = List(),
     p_old_lists = vector(#fN, k, List()));
  for(i = 1, #divs,
    my(M = divs[i]);
    if(M >= N, next);
    my(mfM = mfinit([M, 2], 0), base_rows_M = rational_newspace_qrows(mfM, B));
    if(#base_rows_M == 0, next);
    my(shifts = divisors(N \ M));
    for(j = 1, #base_rows_M,
      my(base_row = base_rows_M[j]);
      for(si = 1, #shifts,
        my(s = shifts[si],
           sh_row = vector(B, n, if(n % s == 0, base_row[n \ s], 0)));
        listput(old_rows, sh_row);
        for(k = 1, #fN,
          if((N \ fN[k]) % M == 0, listput(p_old_lists[k], sh_row));
        );
      );
    );
  );

  my(full_perp_rows = List());
  for(i = 1, #other_new_rows, listput(full_perp_rows, other_new_rows[i]));
  for(i = 1, #old_rows, listput(full_perp_rows, old_rows[i]));
  my(dim_full = mfdim(mfinit([N, 2], 1)));
  if(1 + #full_perp_rows != dim_full,
    error(Str("Dimension mismatch at N=", N, ": ", 1 + #full_perp_rows, " vs ", dim_full)));

  my(r_sec = hnf_proj_index(vE, other_sec_rows),
     r_new = hnf_proj_index(vE, other_new_rows),
     c_old = hnf_proj_index(vE, old_rows),
     r_full = hnf_proj_index(vE, full_perp_rows),
     c_p_vec = vector(#fN, k, hnf_proj_index(vE, p_old_lists[k])),
     vp_vec = vector(#fN, k, valuation(abs(E.disc), fN[k])),
     Phi_E = prod(k = 1, #fN, vp_vec[k]),
     m_E_num = numerator(ellmoddegree(E)));

  my(lcm_on = lcm(c_old, r_new),
     prod_on = c_old * r_new,
     ok_sandwich_full = (r_full % lcm_on == 0) && (prod_on % r_full == 0),
     lcm_p = 1, prod_p = 1, ok_p_div_vp = 1);
  for(k = 1, #fN,
    lcm_p = lcm(lcm_p, c_p_vec[k]);
    prod_p *= c_p_vec[k];
    if(part_coprime_6(vp_vec[k]) % part_coprime_6(c_p_vec[k]) != 0, ok_p_div_vp = 0);
  );
  my(ok_sandwich_old = (c_old % lcm_p == 0) && (prod_p % c_old == 0),
     ok_mE_rE_6 = (part_coprime_6(m_E_num) == part_coprime_6(r_full)),
     ok_sec_new_6 = (part_coprime_6(r_sec) == part_coprime_6(r_new)));

  print(Str("B1A|", a, ",", b, ",", c, "|", N, "|", dim_full, "|", 1 + #other_sec_rows,
            "|", m_E_num, "|", Phi_E, "|", r_full, "|", r_new, "|", r_sec, "|", c_old,
            "|", Vec(fN), "|", c_p_vec, "|", vp_vec,
            "|", ok_sandwich_full, "|", ok_sandwich_old, "|", ok_p_div_vp, "|", ok_mE_rE_6, "|", ok_sec_new_6));
};

/* =========================================================================
   MODULE B1B:
   Two-prime conductor cancellation census on 14 genuine Route-R Frey curves
   (Fast modular-symbol sector split msinit(N,2,1) + msnew + mssplit + msqexpansion
    up to B_base = Bs + 16 <= 473 only — zero mfeigenbasis stack blowup!)
   ========================================================================= */
analyze_twoprime_conductor_one(a, b, c) = {
  my(EN = eval_frey_any(a, b, c), E = EN[1], N = EN[2],
     fN = factor(N)[,1]);
  if(#fN != 2 || !issquarefree(N), error(Str("Not two-prime squarefree: N=", N)));

  my(q_good = List(), qp = 2);
  while(#q_good < 25,
    if(N % qp != 0, listput(q_good, qp));
    qp = nextprime(qp + 1);
  );
  my(q1 = q_good[1], q2 = q_good[2], q3 = q_good[3], q25 = q_good[25],
     Bs = sturm_w2(N),
     B_base = max(Bs + 16, q25 + 2),
     vE = ellan(E, B_base),
     eps1 = ellap(E, fN[1]),
     eps2 = ellap(E, fN[2]),
     M = msinit(N, 2, 1),
     S = msnew(M)[1],
     d_new = matsize(S)[2]);
  if(d_new == 0, error(Str("Empty newspace at two-prime N=", N)));

  my(U1 = mshecke(M, fN[1], S),
     U2 = mshecke(M, fN[2], S),
     id_new = matid(d_new),
     K_sec = matker(matconcat([U1 - eps1 * id_new; U2 - eps2 * id_new])),
     d_sec_ms = matsize(K_sec)[2]);
  if(d_sec_ms == 0, error(Str("Empty Atkin-Lehner sector at N=", N)));
  if(d_sec_ms == 1,
    print(Str("B1B|", a, ",", b, ",", c, "|", N, "|1|", Bs, "|1|1|1|1|1|1|1|1|1|1|1|1|1|1|1|1|[]|[]|[]"));
    return();
  );

  my(L_orbits = mssplit(M, S * K_sec),
     other_rows_list = List(),
     T1_other_list = List(),
     T2_other_list = List(),
     T3_other_list = List(),
     norm_vals = vector(25, m, 1),
     M_q1_ann = 1,
     found_E = 0);

  for(j = 1, #L_orbits,
    my(d = matsize(L_orbits[j][1])[2],
       is_E = 0);
    if(d == 1 && !found_E,
      my(q_chk = msqexpansion(M, L_orbits[j], min(B_base, 60)));
      is_E = 1;
      forprime(pr = 2, min(B_base, 53),
        if(q_chk[pr] != vE[pr], is_E = 0; break);
      );
      if(is_E,
        found_E = 1;
        next
      );
    );

    my(cf = msqexpansion(M, L_orbits[j], B_base),
       pol = 0);
    if(d > 1,
      for(n = 1, B_base,
        if(type(cf[n]) == "t_POLMOD", pol = component(cf[n], 1); break);
      );
      if(pol == 0, error(Str("No t_POLMOD found for degree ", d, " orbit at N=", N)));
    );

    for(r = 0, d - 1,
      my(raw_r = vector(B_base, n, polmod_coef(cf[n], r)),
         den_r = denominator(raw_r),
         int_r = numerator(den_r * raw_r),
         g_r = content(int_r));
      if(g_r > 1, int_r = int_r / g_r);
      my(sc_r = den_r / g_r,
         t1_r = sc_r * vector(B_base, n, polmod_coef(cf[q1] * cf[n], r)),
         t2_r = sc_r * vector(B_base, n, polmod_coef(cf[q2] * cf[n], r)),
         t3_r = sc_r * vector(B_base, n, polmod_coef(cf[q3] * cf[n], r)));
      if(denominator(t1_r) != 1 || denominator(t2_r) != 1 || denominator(t3_r) != 1,
        error(Str("Non-integral Hecke action on primitive coordinate row at N=", N)));
      listput(other_rows_list, int_r);
      listput(T1_other_list, t1_r);
      listput(T2_other_list, t2_r);
      listput(T3_other_list, t3_r);
    );

    /* Update M_q1_ann (monic minpoly of a_{q1}(g) evaluated at a_{q1}(f_E)) */
    if(d == 1,
      my(aq1_g = cf[q1]);
      if(aq1_g != vE[q1],
        M_q1_ann *= abs(vE[q1] - aq1_g),
        for(n = 2, Bs,
          if(cf[n] != vE[n], M_q1_ann *= abs(vE[n] - cf[n]); break);
        );
      ),
      my(aq1_gp = if(type(cf[q1]) == "t_POLMOD", cf[q1], Mod(cf[q1], pol)),
         mp1 = minpoly(aq1_gp),
         val1 = abs(numerator(subst(mp1, variable(mp1), vE[q1]))));
      if(val1 != 0,
        M_q1_ann *= val1,
        for(n = 2, Bs,
          my(an_gp = if(type(cf[n]) == "t_POLMOD", cf[n], Mod(cf[n], pol)),
             mpn = minpoly(an_gp),
             valn = abs(numerator(subst(mpn, variable(mpn), vE[n]))));
          if(valn != 0, M_q1_ann *= valn; break);
        );
      );
    );

    /* Update resultant norms |Norm_{K_g/Q}(a_{q_m}(f_E) - a_{q_m}(g))| for m = 1..25 */
    for(m = 1, 25,
      my(qm = q_good[m],
         nm = if(d == 1,
                 abs(vE[qm] - cf[qm]),
                 abs(numerator(norm(if(type(cf[qm]) == "t_POLMOD",
                                       vE[qm] - cf[qm],
                                       Mod(vE[qm] - cf[qm], pol)))))));
      norm_vals[m] *= nm;
    );
  );

  if(!found_E, error(Str("f_E not found in sector at N=", N)));
  my(k_o = #other_rows_list, d_sec = 1 + k_o);
  if(d_sec != d_sec_ms,
    error(Str("Sector dimension mismatch at N=", N, ": ", d_sec, " vs ", d_sec_ms)));

  my(A_other_base = matrix(k_o, B_base, r, n, other_rows_list[r][n]),
     M_vE_base = matrix(1, B_base, r, n, vE[n]),
     A_all_base = matconcat([M_vE_base; A_other_base]),
     H_other = fast_hnf_full_row(A_other_base),
     H_all = fast_hnf_full_row(A_all_base),
     r_sec = matdet(H_all) / matdet(H_other));
  if(denominator(r_sec) != 1, error("Non-integer r_sec!"));
  r_sec = numerator(r_sec);

  my(H_inv = H_all^(-1),
     U_base = H_inv * A_all_base);
  if(denominator(U_base) != 1 || matdet(fast_hnf_full_row(U_base)) != 1,
    error(Str("U_base not saturated at N=", N)));
  my(U_perp_base = (H_other^(-1)) * A_other_base);
  if(denominator(U_perp_base) != 1 || matdet(fast_hnf_full_row(U_perp_base)) != 1,
    error(Str("U_perp_base not saturated at N=", N)));

  my(e1_col = matrix(d_sec, 1, i, j, if(i == 1, r_sec, 0)),
     w_proj = H_inv * e1_col);
  if(denominator(w_proj) != 1, error("Non-integer w_proj!"));

  my(lo_s = d_sec, hi_s = B_base);
  while(lo_s < hi_s,
    my(mid = (lo_s + hi_s) \ 2,
       Ub0 = matrix(d_sec, mid, i, n, U_base[i, n]),
       rk_u = #(matindexrank(Ub0)[1]),
       sat_ok = if(rk_u == d_sec, matdet(fast_hnf_full_row(Ub0)) == 1, 0));
    if(sat_ok, hi_s = mid, lo_s = mid + 1);
  );
  my(B_sat = lo_s);

  my(lo_p = 1, hi_p = B_sat);
  while(lo_p < hi_p,
    my(mid = (lo_p + hi_p) \ 2,
       Ub0 = matrix(d_sec, mid, i, n, U_base[i, n]));
    if(in_z_colspan(Ub0, w_proj), hi_p = mid, lo_p = mid + 1);
  );
  my(B_proj = lo_p);

  my(G1 = norm_vals[1],
     G2 = gcd(G1, norm_vals[2]),
     G3 = gcd(G2, norm_vals[3]),
     G5 = G3, G10 = G3, G25 = G3);
  for(m = 4, 5, G5 = gcd(G5, norm_vals[m]));
  G10 = G5;
  for(m = 6, 10, G10 = gcd(G10, norm_vals[m]));
  G25 = G10;
  for(m = 11, 25, G25 = gcd(G25, norm_vals[m]));

  my(TA1 = matconcat([vE[q1] * M_vE_base; matrix(k_o, B_base, r, n, T1_other_list[r][n])]),
     TA2 = matconcat([vE[q2] * M_vE_base; matrix(k_o, B_base, r, n, T2_other_list[r][n])]),
     TA3 = matconcat([vE[q3] * M_vE_base; matrix(k_o, B_base, r, n, T3_other_list[r][n])]),
     Mq1 = build_hecke_mat_from_TA(H_inv, TA1, U_base, q1),
     Mq2 = build_hecke_mat_from_TA(H_inv, TA2, U_base, q2),
     Mq3 = build_hecke_mat_from_TA(H_inv, TA3, U_base, q3),
     w_id = matrix(d_sec, 1, i, j, U_base[i, 1]));

  my(W1 = matrix(d_sec, d_sec, i, j, 0), cur1 = w_id);
  for(a1 = 1, d_sec,
    for(i = 1, d_sec, W1[i, a1] = cur1[i, 1]);
    cur1 = Mq1 * cur1;
  );
  my(res1 = subring_cond_and_proj(W1, w_proj, r_sec),
     cond_Z1 = res1[1], r_Z1 = res1[2]);

  my(cols2 = List(), pow1 = matid(d_sec), deg_cap = min(d_sec, 18));
  for(a1 = 0, deg_cap - 1,
    my(cur2 = pow1 * w_id);
    for(a2 = 0, deg_cap - 1,
      listput(cols2, cur2);
      cur2 = Mq2 * cur2;
    );
    pow1 = Mq1 * pow1;
  );
  my(W2 = matrix(d_sec, #cols2, i, j, cols2[j][i, 1]),
     res2 = subring_cond_and_proj(W2, w_proj, r_sec),
     cond_Z2 = res2[1], r_Z2 = res2[2]);

  my(cols3 = List(), dc3 = min(d_sec, 9), p1 = matid(d_sec));
  for(a1 = 0, dc3 - 1,
    my(p12 = p1);
    for(a2 = 0, dc3 - 1,
      my(cur3 = p12 * w_id);
      for(a3 = 0, dc3 - 1,
        listput(cols3, cur3);
        cur3 = Mq3 * cur3;
      );
      p12 = Mq2 * p12;
    );
    p1 = Mq1 * p1;
  );
  my(W3 = matrix(d_sec, #cols3, i, j, cols3[j][i, 1]),
     res3 = subring_cond_and_proj(W3, w_proj, r_sec),
     cond_Z3 = res3[1], r_Z3 = res3[2]);

  my(B_cov = max(B_sat, d_sec + 1),
     vE_cov = vector(B_cov, n, vE[n]),
     U_all_cov = vector(d_sec, i, vector(B_cov, n, U_base[i, n])),
     U_perp_cov = vector(k_o, i, vector(B_cov, n, U_perp_base[i, n])));

  print(Str("B1B|", a, ",", b, ",", c, "|", N, "|", d_sec, "|", Bs, "|", B_sat, "|", B_proj,
            "|", r_sec, "|", M_q1_ann, "|", G1, "|", G2, "|", G3, "|", G5, "|", G10, "|", G25,
            "|", r_Z1, "|", cond_Z1, "|", r_Z2, "|", cond_Z2, "|", r_Z3, "|", cond_Z3,
            "|", B_cov, "|", vE_cov, "|", U_all_cov, "|", U_perp_cov));
};

run_all_spur_b() = {
  my(triples_17 = [
    [7, 16, 23],
    [16, 27, 43],
    [3, 29, 32],
    [9, 112, 121],
    [125, 243, 368],
    [3, 61, 64],
    [13, 16, 29],
    [13, 19, 32],
    [5, 43, 48],
    [17, 512, 529],
    [1, 3887, 3888],
    [7, 169, 176],
    [16, 6859, 6875],
    [37, 32768, 32805],
    [361, 368, 729],
    [1, 6655, 6656],
    [1024, 2187, 3211]
  ]);
  for(i = 1, #triples_17,
    analyze_oldspace_sandwich_one(triples_17[i][1], triples_17[i][2], triples_17[i][3]);
  );

  my(twoprime_14 = [
    [11, 16, 27],
    [3, 16, 19],
    [16, 27, 43],
    [7, 16, 23],
    [16, 25, 41],
    [16, 81, 97],
    [13, 16, 29],
    [16, 109, 125],
    [16, 227, 243],
    [31, 16, 47],
    [16, 121, 137],
    [37, 16, 53],
    [16, 343, 359],
    [43, 16, 59]
  ]);
  for(i = 1, #twoprime_14,
    analyze_twoprime_conductor_one(twoprime_14[i][1], twoprime_14[i][2], twoprime_14[i][3]);
  );
};

run_all_spur_b();
quit;
