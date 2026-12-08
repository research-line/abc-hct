default(parisizemax, "4G");
default(nbthreads, 1);
default(realprecision, 38);

ss_field(w, a) = {
  my(m = (w - 1) / 2, H = sum(k = 0, m, Mod(binomial(m, k)^2, w) * 'x^k), R = polrootsmod(H * a^0, a));
  if(#R != m, error("Hasse roots at w=", w));
  return(Set(vector(#R, i, 256 * (1 - R[i] + R[i]^2)^3 / (R[i] * (1 - R[i]))^2)));
};

brandt_mat(l, J) = {
  my(n = #J, A = matrix(n, n), ph = polmodular(l));
  for(i = 1, n,
    my(f = subst(ph, 'y, J[i]));
    for(k = 1, n, while(poldegree(f) > 0 && subst(f, 'x, J[k]) == 0, f = f / ('x - J[k]); A[i, k]++));
    if(poldegree(f) != 0 || sum(k = 1, n, A[i, k]) != l + 1, error("Brandt regularity l=", l));
  );
  return(A);
};

largest_snf(M, n) = {
  my(s = select(z -> z != 0, Vec(matsnf(M))));
  if(#s < n, return(0));
  return(s[1]);
};

max_prime_ge5(D) = {
  if(D == 0, return(-1));
  my(f = factor(abs(D)), mx = 1);
  for(i = 1, matsize(f)[1],
    if(f[i, 1] >= 5 && f[i, 1] > mx, mx = f[i, 1]);
  );
  return(mx);
};

/* =========================================================================
   1. GATE-K1-S1 EXTENSION:
      (a) Scan UNIV23 across 1013 <= q <= 2003 (find all char-0 escapes & max prime!)
      (b) Inspect char-0 escapes q in {17, 73, 109, 359, ...} against {5, 7, 11, 13}
      (c) Test {2, 3, 5, 7, 11} filter at larger primes q in [1009, 1109] (n up to 93)
   ========================================================================= */
run_k1_extension() = {
  my(T5 = [-2, 2], T7 = [-4, 0, 4], T11 = [-4, 0, 4], T13 = [-6, -2, 2, 6]);
  my(char0_all = List([[17, -1], [73, 1], [109, 1], [359, -1]]));
  my(max_univ_p = 1, max_univ_q = 0, cnt = 0);
  forprime(q = 1013, 2003,
    cnt++;
    my(a2 = ffgen(ffinit(q, 2, 'z), 't), J = ss_field(q, a2), n = #J, idn = matid(n));
    my(B2 = brandt_mat(2, J), B3 = brandt_mat(3, J));
    my(Dm1 = largest_snf(matconcat([B2 + idn; B3]), n));
    my(Dp1 = largest_snf(matconcat([B2 - idn; B3]), n));
    if(Dm1 == 0, listput(char0_all, [q, -1]));
    if(Dp1 == 0, listput(char0_all, [q, 1]));
    my(pm = max_prime_ge5(Dm1), pp = max_prime_ge5(Dp1));
    if(pm > max_univ_p, max_univ_p = pm; max_univ_q = q);
    if(pp > max_univ_p, max_univ_p = pp; max_univ_q = q);
  );
  print("K1_UNIV23_1013_2003|primes=", cnt, "|max_prime_ge5=", max_univ_p, "|at_q=", max_univ_q, "|all_char0_le_2003=", Vec(char0_all));

  /* Test every char-0 escape prime <= 2003 against {5, 7, 11, 13} */
  for(idx = 1, #char0_all,
    my(q = char0_all[idx][1], eps8 = char0_all[idx][2]);
    my(a2 = ffgen(ffinit(q, 2, 'z), 't), J = ss_field(q, a2), n = #J, idn = matid(n));
    my(M23 = matconcat([brandt_mat(2, J) - eps8 * idn; brandt_mat(3, J)]));
    my(B5 = if(q == 5, 0, brandt_mat(5, J)), B7 = if(q == 7, 0, brandt_mat(7, J)));
    my(B11 = if(q == 11, 0, brandt_mat(11, J)), B13 = if(q == 13, 0, brandt_mat(13, J)));
    my(c0_57 = 0, mx_57 = 1, c0_571113 = 0, mx_571113 = 1);
    for(i5 = 1, #T5, for(i7 = 1, #T7,
      my(M7 = matconcat([M23; B5 - T5[i5] * idn; B7 - T7[i7] * idn]));
      my(D7 = largest_snf(M7, n), mp7 = max_prime_ge5(D7));
      if(mp7 == -1, c0_57++, if(mp7 > mx_57, mx_57 = mp7));
      for(i11 = 1, #T11, for(i13 = 1, #T13,
        my(M13 = matconcat([M7; B11 - T11[i11] * idn; B13 - T13[i13] * idn]));
        my(D13 = largest_snf(M13, n), mp13 = max_prime_ge5(D13));
        if(mp13 == -1, c0_571113++, if(mp13 > mx_571113, mx_571113 = mp13));
      ));
    ));
    print("K1_CHAR0_TEST|q=", q, "|eps8=", eps8, "|n=", n, "|c0_57=", c0_57, "|mx_57=", mx_57, "|c0_571113=", c0_571113, "|mx_571113=", mx_571113);
  );

  /* Test {2,3,5,7,11} on 1009 <= q <= 1103 (n = 84..92) */
  forprime(q = 1009, 1103,
    my(a2 = ffgen(ffinit(q, 2, 'z), 't), J = ss_field(q, a2), n = #J, idn = matid(n));
    my(B2 = brandt_mat(2, J), B3 = brandt_mat(3, J), B5 = brandt_mat(5, J), B7 = brandt_mat(7, J), B11 = brandt_mat(11, J));
    for(s8 = 1, 2,
      my(eps8 = if(s8 == 1, -1, 1), M23 = matconcat([B2 - eps8 * idn; B3]));
      my(surv7 = 0, mx7 = 1, surv11 = 0, mx11 = 1, c0 = 0);
      for(i5 = 1, #T5,
        my(M5 = matconcat([M23; B5 - T5[i5] * idn]));
        for(i7 = 1, #T7,
          my(M7 = matconcat([M5; B7 - T7[i7] * idn]), mp7 = max_prime_ge5(largest_snf(M7, n)));
          if(mp7 >= 5, surv7++; if(mp7 > mx7, mx7 = mp7));
          for(i11 = 1, #T11,
            my(M11 = matconcat([M7; B11 - T11[i11] * idn]), mp11 = max_prime_ge5(largest_snf(M11, n)));
            if(mp11 == -1, c0++, if(mp11 >= 5, surv11++; if(mp11 > mx11, mx11 = mp11)));
          );
        );
      );
      print("K1_HIGH_FILTER|q=", q, "|n=", n, "|eps8=", eps8, "|surv7=", surv7, "/6|mx7=", mx7, "|surv11=", surv11, "/18|c0=", c0, "|mx11=", mx11);
    );
  );
};

/* =========================================================================
   2. GATE-K3-S1:
      (a) Measure L(1, Sym^2 E) vs Period Lattice Area Vol(C/Lambda_E) vs deg(phi_E)
          across real Frey curves of increasing abc quality!
      (b) Measure pairs of distinct rational optimal newforms (elliptic curves)
          at the SAME squarefree conductor N.
   ========================================================================= */
frey_general(A, B) = {
  /* Coprime A + B = C; standard Frey curve y^2 = x(x - A)(x + B), minimal model */
  my(E = ellinit([0, B - A, 0, -A * B, 0]));
  return(ellminimalmodel(E));
};

run_k3_s1() = {
  my(triples = [
    [1, 8, 9],
    [11, 16, 27],
    [1, 80, 81],
    [3, 125, 128],
    [109, 16, 125],
    [227, 16, 243],
    [1, 512, 513],
    [1, 2400, 2401],
    [1, 4374, 4375],
    [5, 1024, 1029],
    [1, 19682, 19683]
  ]);
  for(i = 1, #triples,
    my(A = triples[i][1], B = triples[i][2], C = triples[i][3]);
    my(E = frey_general(A, B), N = ellglobalred(E)[1]);
    if(N > 15000, print("K3_SKIP|C=", C, "|N=", N); next);
    my(degE = ellmoddegree(E), per = ellperiods(E));
    my(vol = abs(imag(conj(per[1]) * per[2])));
    my(Lsym2 = lfun(lfuncreate(ellsympow(E, 2)), 1));
    my(qual = log(C) / log(factorback(factor(A * B * C)[,1])));
    print("K3_FREY|triple=", [A, B, C], "|q=", Strprintf("%.4f", qual), "|N=", N, "|deg=", degE, "|L1_Sym2=", Strprintf("%.6f", Lsym2), "|invVol=", Strprintf("%.2f", 1.0 / vol), "|deg_over_N=", Strprintf("%.3f", degE * 1.0 / N));
  );

  /* Part 2b: Same-level pairs of distinct rational newforms (weight 2, trivial char) on squarefree N <= 300 */
  for(N = 33, 230,
    if(!issquarefree(N), next);
    my(mf = mfinit([N, 2], 0), forms = mfeigenbasis(mf), rat_forms = List());
    for(j = 1, #forms,
      if(poldegree(forms[j].mod) == 1,
        /* Reconstruct elliptic curve from a_p via Cremona/mfcoefs -> ellfromeqn or trace vector */
        my(v_ap = mfcoefs(forms[j], 30));
        listput(rat_forms, v_ap);
      );
    );
    if(#rat_forms >= 2,
      /* Compute congruence overlap mod primes between pairs of rational newforms at level N */
      my(npairs = 0, max_cong_p = 1);
      for(a = 1, #rat_forms - 1,
        for(b = a + 1, #rat_forms,
          npairs++;
          my(g = 0);
          forprime(p = 2, 29,
            if(N % p == 0, next);
            g = gcd(g, abs(lift(rat_forms[a][p + 1] - rat_forms[b][p + 1])));
          );
          if(g > 0,
            my(fg = factor(g));
            for(r = 1, matsize(fg)[1], if(fg[r, 1] > max_cong_p, max_cong_p = fg[r, 1]));
          );
        );
      );
      if(#rat_forms >= 3 || max_cong_p >= 3,
        print("K3_PAIR_LEVEL|N=", N, "|num_rat_newforms=", #rat_forms, "|pairs=", npairs, "|max_inter_pair_cong_prime=", max_cong_p);
      );
    );
  );
};

/* =========================================================================
   3. GATE-K2-S1:
      38-digit verification of Kummer-Galois Neron-Tate Orthogonality on
      Fermat quartic C_4: X^4 + Y^4 = Z^4 (genus g = 3), whose Jacobian
      splits over Q via J(C_4) ~ E_1 x E_2 x E_3:
        E_1: y^2 = x - x^3  (map phi_1(u,v) = (u^2, u*v^2))
        E_2: y^2 = x - x^3  (map phi_2(u,v) = (v^2, v*u^2))
        E_3: y^2 = -x^3 - x (map phi_3(u,v) = (-u^2/v^2, u/v^3))
      For any abc-triple a + b = c, u = (a/c)^(1/4), v = (b/c)^(1/4) satisfies
      u^4 + v^4 = 1. Note phi_1(u,v) = (sqrt(a/c), (a/c)^(1/4) * sqrt(b/c))
      lives in a degree <= 4 subfield!
      We compute the EXACT Neron-Tate pairing <phi_k(Q_1), phi_k(Q_2)>_NT
      over the compositum number field K_12 using PARI's ellheight / ellbil!
   ========================================================================= */
run_k2_s1() = {
  /* Take two real high-quality coprime abc-triples:
     Triple 1: (a1, b1, c1) = (1, 80, 81 = 3^4) -> c1^(1/4) = 3!
       u1 = (1/81)^(1/4) = 1/3 (RATIONAL!), v1 = (80/81)^(1/4) = (2^4 * 5 / 3^4)^(1/4) = (2/3) * 5^(1/4)
       Then on E_1: y^2 = x - x^3, phi_1(u1, v1) = (u1^2, u1 * v1^2) = (1/9, (1/3)*(4/9)*sqrt(5)) = (1/9, (4/27)*sqrt(5)) in Q(sqrt(5))!
       On E_2: phi_2(u1, v1) = (v1^2, v1 * u1^2) = ((4/9)*sqrt(5), (2/27)*5^(1/4)) in Q(5^(1/4))!
       On E_3: phi_3(u1, v1) = (-u1^2/v1^2, u1/v1^3) = (-1/(4*sqrt(5)), (1/3)/((8/27)*5^(3/4))) = (-sqrt(5)/20, 9/(8*5^(3/4))) in Q(5^(1/4))!
     Triple 2: (a2, b2, c2) = (1, 2400, 2401 = 7^4) -> c2^(1/4) = 7!
       u2 = 1/7 (RATIONAL!), v2 = (2400/2401)^(1/4) = (2^5 * 3 * 5^2 / 7^4)^(1/4) = (2/7) * (300/16? wait 2400 = 16 * 150) -> (2/7) * 150^(1/4)!
       On E_1: phi_1(u2, v2) = (u2^2, u2 * v2^2) = (1/49, (1/7)*(4/49)*sqrt(150)) = (1/49, (20/343)*sqrt(6)) in Q(sqrt(6))!
     Even better: test THREE pairs on E_1, E_2, E_3 over the compositum!
     First on E_1 over Q(sqrt(5), sqrt(6)) = Q(sqrt(5) + sqrt(6)) (degree 4): */
  my(polK = polcompositum('x^2 - 5, 'x^2 - 6, 1)[1]); /* [pol, root1, root2] -> let's use polcompositum(..., 2) */
  my(comp = polcompositum('x^2 - 5, 'x^2 - 6, 2)[1]);
  my(nf = nfinit(comp[1]), s5 = comp[2], s6 = comp[3]);
  /* E_1: y^2 = x - x^3 -> via x = -X: Y^2 = X^3 - X, i.e., [0,0,0,-1,0] with X = -u^2 */
  my(E1 = ellinit([0, 0, 0, -1, 0], nf));
  my(P1_E1 = [Mod(-1/9, nf.pol), Mod((4/27) * lift(s5), nf.pol)]);
  my(P2_E1 = [Mod(-1/49, nf.pol), Mod((20/343) * lift(s6), nf.pol)]);
  if(!ellisoncurve(E1, P1_E1) || !ellisoncurve(E1, P2_E1), error("Not on E1"));
  my(h11 = ellheight(E1, P1_E1), h22 = ellheight(E1, P2_E1), h12 = ellbil(E1, P1_E1, P2_E1));
  print("K2_E1_PAIRING|T1=[1,80,81]|T2=[1,2400,2401]|h(P1)=", Strprintf("%.12f", h11), "|h(P2)=", Strprintf("%.12f", h22), "|<P1,P2>_NT=", Strprintf("%.28e", h12));

  /* Now test ALL THREE factors E_1, E_2, E_3 simultaneously for two fourth-power-free Kummer points:
     Triple A: 1 + 80 = 81 -> Q(5^(1/4)), Triple B: 81 + 175 = 256 (c=4^4, a=3^4, b=175=5^2*7 -> v=(7*25)^(1/4)) in Q(175^(1/4)):
     Compositum of x^4 - 5 and x^4 - 175? Wait: 175 = 25*7, so (175)^(1/4) = sqrt(5)*7^(1/4); take instead coprime Triple C:
     Triple C: 1 + 15 = 16 (c=2^4, a=1^4, b=15) -> u3 = 1/2, v3 = 15^(1/4)/2 in Q(15^(1/4))!
     Compositum of Q(5^(1/4)) and Q(3^(1/4))? Take Triple D: 1 + 255 = 256 (b=255) or 16 + 65 = 81 (c=3^4, a=2^4, b=65):
       uD = 2/3, vD = 65^(1/4)/3 in Q(65^(1/4))! gcd(5, 65)=5, take coprime:
     Triple E: 81 - 16 = 65; what about 2^4 + 3^4 = 16 + 81 = 97? Wait: we want c = z^4 so u,v live in degree 4!
       - T_A: 1 + 15 = 16 (2^4): uA = 1/2, vA = 15^(1/4)/2 -> field Q(15^(1/4)), ramified at {3,5}
       - T_B: 16 + 625? No, 609 + 16 = 625 (5^4): take 1 + 2400 = 2401 (7^4), or simpler:
         3^4 + 160 = 241; what is 7^4 - 2^4 = 2401 - 16 = 2385; 11^4 - ...
         Even simpler: T_A: 1 + 80 = 81 (Q(5^(1/4)), ramified at 5) and T_C: 16 + 225? No, 256 - 243 = 13 -> 13 + 243 = 256 (c=4^4, b=3^5, a=13)!
         Better yet: T_C = (256 - 81 = 175); T_D = (625 - 256 = 369); T_E: 1 + 255 = 256 -> take T_F: 81 + 175 = 256 vs T_G:
         Check 2^8 = 256: 243 + 13 = 256? Wait: we only need u^4 + v^4 = 1:
         T_1 = (1, 80, 81): u1 = 1/3, v1 = (2/3)*5^(1/4) -> field Q(5^(1/4)) [degree 4]
         T_2 = (243? No: 1, 255, 256): u2 = 1/4, v2 = (1/4)*255^(1/4) -> Wait: 5 | 255.
         How about c = 4^4 = 256, a = 3^4 = 81? 5 | 175.
         How about c = 2^4 = 16, a = 1? 5 | 15.
         How about c = 6^4? Not coprime. c = 5^4 = 625: 625 - 81 = 544 = 32 * 17 -> (81, 544, 625)!!
         CHECK (81, 544, 625): gcd(81, 544) = gcd(3^4, 2^5 * 17) = 1!!
         AND 81 = 3^4, 625 = 5^4, 544 = 2^4 * 34!!
         SO FOR T_2 = (81, 544, 625):
           u2 = (81/625)^(1/4) = 3/5 (RATIONAL!!),
           v2 = (544/625)^(1/4) = (2/5) * 34^(1/4) in Q(34^(1/4)) [ramified ONLY at 2, 17 — COMPLETELY COPRIME TO 5]!! */
  my(comp16 = polcompositum('x^4 - 5, 'x^4 - 34, 2)[1]);
  my(nf16 = nfinit(comp16[1]), r5 = comp16[2], r34 = comp16[3]);
  print("K2_DEG16_FIELD|deg=", poldegree(nf16.pol));

  /* E_1: Y^2 = X^3 - X (X = -u^2, Y = u*v^2)
     E_2: Y^2 = X^3 - X (X = -v^2, Y = v*u^2)
     E_3: Y^2 = X^3 - X? Wait: earlier eta_3^2 = -xi_3^3 - xi_3 -> set X = -xi_3 = u^2/v^2, Y = eta_3 = u/v^3:
          Y^2 = u^2/v^6 = (u^2/v^2)*(1 + u^4/v^4) = X*(1 + X^2) = X^3 + X -> ellinit([0,0,0,1,0])! */
  my(E1_16 = ellinit([0, 0, 0, -1, 0], nf16));
  my(E3_16 = ellinit([0, 0, 0, 1, 0], nf16));

  my(u1 = Mod(1/3, nf16.pol), v1 = Mod(2/3, nf16.pol) * r5);
  my(u2 = Mod(3/5, nf16.pol), v2 = Mod(2/5, nf16.pol) * r34);

  my(Q1_1 = [-u1^2, u1 * v1^2], Q2_1 = [-u2^2, u2 * v2^2]);
  my(Q1_2 = [-v1^2, v1 * u1^2], Q2_2 = [-v2^2, v2 * u2^2]);
  my(Q1_3 = [u1^2 / v1^2, u1 / v1^3], Q2_3 = [u2^2 / v2^2, u2 / v2^3]);

  if(!ellisoncurve(E1_16, Q1_1) || !ellisoncurve(E1_16, Q2_1), error("E1_16 fail"));
  if(!ellisoncurve(E1_16, Q1_2) || !ellisoncurve(E1_16, Q2_2), error("E2_16 fail"));
  if(!ellisoncurve(E3_16, Q1_3) || !ellisoncurve(E3_16, Q2_3), error("E3_16 fail"));

  my(b1 = ellbil(E1_16, Q1_1, Q2_1), n1_1 = ellheight(E1_16, Q1_1), n1_2 = ellheight(E1_16, Q2_1));
  my(b2 = ellbil(E1_16, Q1_2, Q2_2), n2_1 = ellheight(E1_16, Q1_2), n2_2 = ellheight(E1_16, Q2_2));
  my(b3 = ellbil(E3_16, Q1_3, Q2_3), n3_1 = ellheight(E3_16, Q1_3), n3_2 = ellheight(E3_16, Q2_3));

  /* Remember ellheight in PARI over nf returns absolute*deg or sum over places; divide by 16 for absolute NT height */
  my(tot_norm1 = (n1_1 + n2_1 + n3_1) / 16.0, tot_norm2 = (n1_2 + n2_2 + n3_2) / 16.0);
  my(tot_pair = (b1 + b2 + b3) / 16.0);
  my(cos_theta = tot_pair / sqrt(tot_norm1 * tot_norm2));
  my(vojta_hD = 2.0 * (1.0 - sqrt(3.0) * cos_theta));
  print("K2_FULL_JACOBIAN_C4|T1=[1,80,81]|T2=[81,544,625]|norm_x1=", Strprintf("%.10f", tot_norm1), "|norm_x2=", Strprintf("%.10f", tot_norm2), "|<x1,x2>_NT=", Strprintf("%.28e", tot_pair), "|cos_theta=", Strprintf("%.28e", cos_theta), "|Vojta_hD=", Strprintf("%.12f", vojta_hD));
};

run_k1_extension();
run_k3_s1();
run_k2_s1();
quit;
