default(parisizemax, "2G");
default(nbthreads, 1);
default(realprecision, 38);

/* Quick check of who the char-0 form at q=1873 is */
inspect_1873() = {
  my(mf = mfinit([1873, 2], 1), forms = mfeigenbasis(mf));
  for(j = 1, #forms,
    my(d = poldegree(forms[j].mod), c = mfcoefs(forms[j], 13));
    if(d <= 2,
      print("FORM_1873|deg=", d, "|a2=", c[3], "|a3=", c[4], "|a5=", c[6], "|a7=", c[8], "|a11=", c[12], "|a13=", c[14]);
    );
  );
};

frey_general(A, B) = {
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
    my(Lsym2 = lfun(lfunsympow(E, 2), 1));
    my(qual = log(C) / log(factorback(factor(A * B * C)[,1])));
    print("K3_FREY|triple=", [A, B, C], "|q=", Strprintf("%.4f", qual), "|N=", N, "|deg=", degE, "|L1_Sym2=", Strprintf("%.6f", Lsym2), "|invVol=", Strprintf("%.2f", 1.0 / vol), "|deg_over_N_invVol=", Strprintf("%.6f", degE * vol / N));
  );

  /* Same-level pairs of distinct rational newforms on squarefree N <= 230 */
  for(N = 33, 230,
    if(!issquarefree(N), next);
    my(mf = mfinit([N, 2], 0), forms = mfeigenbasis(mf), rat_forms = List());
    for(j = 1, #forms,
      if(poldegree(forms[j].mod) == 1,
        listput(rat_forms, mfcoefs(forms[j], 30));
      );
    );
    if(#rat_forms >= 2,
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

run_k2_s1() = {
  my(comp = polcompositum('x^2 - 5, 'x^2 - 6, 1)[1]);
  my(nf = nfinit(comp[1]), s5 = comp[2], s6 = comp[3]);
  my(E1 = ellinit([0, 0, 0, -1, 0], nf));
  my(P1_E1 = [-Mod(1/9, nf.pol), (4/27) * s5]);
  my(P2_E1 = [-Mod(1/49, nf.pol), (20/343) * s6]);
  if(!ellisoncurve(E1, P1_E1) || !ellisoncurve(E1, P2_E1), error("Not on E1"));
  my(h11 = ellheight(E1, P1_E1) / 4.0, h22 = ellheight(E1, P2_E1) / 4.0, h12 = ellbil(E1, P1_E1, P2_E1) / 4.0);
  print("K2_E1_PAIRING|T1=[1,80,81]|T2=[1,2400,2401]|h(P1)=", Strprintf("%.12f", h11), "|h(P2)=", Strprintf("%.12f", h22), "|<P1,P2>_NT=", Strprintf("%.28e", h12));

  /* Full genus-3 Jacobian J(C_4) ~ E_1 x E_2 x E_3 over degree-16 Kummer compositum Q(5^(1/4), 34^(1/4)) */
  my(comp16 = polcompositum('x^4 - 5, 'x^4 - 34, 1)[1]);
  my(nf16 = nfinit(comp16[1]), r5 = comp16[2], r34 = comp16[3]);
  print("K2_DEG16_FIELD|deg=", poldegree(nf16.pol));

  my(E1_16 = ellinit([0, 0, 0, -1, 0], nf16));
  my(E3_16 = ellinit([0, 0, 0, 1, 0], nf16));

  my(u1 = Mod(1/3, nf16.pol), v1 = (2/3) * r5);
  my(u2 = Mod(3/5, nf16.pol), v2 = (2/5) * r34);

  my(Q1_1 = [-u1^2, u1 * v1^2], Q2_1 = [-u2^2, u2 * v2^2]);
  my(Q1_2 = [-v1^2, v1 * u1^2], Q2_2 = [-v2^2, v2 * u2^2]);
  my(Q1_3 = [u1^2 / v1^2, u1 / v1^3], Q2_3 = [u2^2 / v2^2, u2 / v2^3]);

  if(!ellisoncurve(E1_16, Q1_1) || !ellisoncurve(E1_16, Q2_1), error("E1_16 fail"));
  if(!ellisoncurve(E1_16, Q1_2) || !ellisoncurve(E1_16, Q2_2), error("E2_16 fail"));
  if(!ellisoncurve(E3_16, Q1_3) || !ellisoncurve(E3_16, Q2_3), error("E3_16 fail"));

  my(b1 = ellbil(E1_16, Q1_1, Q2_1), n1_1 = ellheight(E1_16, Q1_1), n1_2 = ellheight(E1_16, Q2_1));
  my(b2 = ellbil(E1_16, Q1_2, Q2_2), n2_1 = ellheight(E1_16, Q1_2), n2_2 = ellheight(E1_16, Q2_2));
  my(b3 = ellbil(E3_16, Q1_3, Q2_3), n3_1 = ellheight(E3_16, Q1_3), n3_2 = ellheight(E3_16, Q2_3));

  my(tot_norm1 = (n1_1 + n2_1 + n3_1) / 16.0, tot_norm2 = (n1_2 + n2_2 + n3_2) / 16.0);
  my(tot_pair = (b1 + b2 + b3) / 16.0);
  my(cos_theta = tot_pair / sqrt(tot_norm1 * tot_norm2));
  my(vojta_hD = 2.0 * (1.0 - sqrt(3.0) * cos_theta));
  print("K2_FULL_JACOBIAN_C4|T1=[1,80,81]|T2=[81,544,625]|norm_x1=", Strprintf("%.10f", tot_norm1), "|norm_x2=", Strprintf("%.10f", tot_norm2), "|<x1,x2>_NT=", Strprintf("%.28e", tot_pair), "|cos_theta=", Strprintf("%.28e", cos_theta), "|Vojta_hD=", Strprintf("%.12f", vojta_hD));

  /* Control (same Kummer character! T1 = [1, 80, 81] vs T1_dup = [16, 65? No: another Q(5^(1/4)) point on C_4, e.g. conjugate or 3*Q1_2!]):
     Verify that when K_1 == K_2 (fixed number field!), cos_theta CAN be > 1/sqrt(3), giving Vojta_hD < 0! */
  my(tot_self = (ellbil(E1_16, Q1_1, Q1_1) + ellbil(E1_16, Q1_2, Q1_2) + ellbil(E3_16, Q1_3, Q1_3)) / 16.0);
  my(cos_self = tot_self / tot_norm1);
  my(vojta_self = 2.0 * (1.0 - sqrt(3.0) * cos_self));
  print("K2_FIXED_FIELD_CONTROL|T1_vs_T1|cos_theta=", Strprintf("%.10f", cos_self), "|Vojta_hD=", Strprintf("%.12f", vojta_self));
};

inspect_1873();
run_k3_s1();
run_k2_s1();
quit;
