default(nbthreads, 1);
default(parisize, "768M");

/* Exact Sturm bound for Gamma_0(N) weight 2: floor(psi(N)/6) + 2 */
sturm_w2(N) = {
  my(f = factor(N)[,1], psi = N);
  for(i = 1, #f, psi = psi * (f[i] + 1) \ f[i]);
  return(psi \ 6 + 3);
};

/* Remove 2^a * 3^b from n */
part_coprime_6(n) = {
  my(m = abs(n));
  if(m == 0, return(0));
  while(m % 2 == 0, m \= 2);
  while(m % 3 == 0, m \= 3);
  return(m);
};

/* Part A: Exhaustive squarefree newform congruence & branch-number census */
run_sqfree_newform_census(Nmax) = {
  my(tot_rat = 0, tot_mod4 = 0, tot_non2 = 0,
     mod4_with_odd_new = 0, mod4_with_ge5_new = 0, mod4_max_alpha_ge5 = 0, mod4_max_alpha_odd = 0,
     non2_with_ge5_new = 0, non2_max_alpha_ge5 = 0,
     examples_mod4_ge5 = List(), examples_mod4_multibranch = List());

  for(N = 15, Nmax,
    if(!issquarefree(N), next);
    my(pdiv = factor(N)[,1],
       pmax = if(#pdiv > 0, vecmax(pdiv), 2),
       B = max(sturm_w2(N), pmax + 2),
       mf = mfinit([N, 2], 0),
       forms = mfeigenbasis(mf),
       m = #forms);
    if(m == 0, next);

    my(coefs = vector(m), pols = vector(m), degs = vector(m), nfs = vector(m), signs = vector(m));
    for(j = 1, m,
      coefs[j] = mfcoefs(forms[j], B);
      pols[j] = mfparams(forms[j])[4];
      degs[j] = poldegree(pols[j]);
      if(degs[j] > 1, nfs[j] = nfinit(pols[j]));
      /* Atkin-Lehner / Steinberg vector at p | N: for rational forms lift(coefs[j][p+1]) is +-1 */
      my(sv = vector(#pdiv));
      for(k = 1, #pdiv,
        my(ap = lift(coefs[j][pdiv[k] + 1]));
        sv[k] = if(poldegree(ap) == 0, polcoef(ap, 0), 999);
      );
      signs[j] = sv;
    );

    for(i = 1, m,
      if(degs[i] != 1, next);
      tot_rat++;
      my(is_mod4 = 1, is_mod2 = 1);
      forprime(q = 3, B,
        if(N % q == 0, next);
        my(aq = polcoef(lift(coefs[i][q + 1]), 0));
        if((q + 1 - aq) % 4 != 0, is_mod4 = 0);
        if((q + 1 - aq) % 2 != 0, is_mod2 = 0);
      );
      if(is_mod4, tot_mod4++, if(!is_mod2, tot_non2++));

      /* Map prime l >= 3 to [orbit_branches, prime_ideal_branches, sum_val] */
      my(l_orbits = Map(), l_ideals = Map(), l_degs = List());

      for(j = 1, m,
        if(j == i, next);
        if(degs[j] == 1,
          my(g = 0);
          for(n = 2, B,
            if(gcd(n, N) > 1, next);
            my(ai = polcoef(lift(coefs[i][n + 1]), 0),
               aj = polcoef(lift(coefs[j][n + 1]), 0));
            g = gcd(g, abs(ai - aj));
            if(g == 1, break);
          );
          if(g > 1,
            my(fg = factor(g));
            for(r = 1, matsize(fg)[1],
              my(l = fg[r, 1]);
              if(l >= 3,
                my(c1 = if(mapisdefined(l_orbits, l), mapget(l_orbits, l), 0),
                   c2 = if(mapisdefined(l_ideals, l), mapget(l_ideals, l), 0));
                mapput(l_orbits, l, c1 + 1);
                mapput(l_ideals, l, c2 + 1);
                listput(l_degs, [l, 1, fg[r, 2], signs[i] == signs[j]]);
              );
            );
          ),
          /* Irrational newform orbit degs[j] >= 2: exact ideal GCD in O_{K_j} */
          my(nf = nfs[j], id = 0, init_done = 0);
          for(n = 2, B,
            if(gcd(n, N) > 1, next);
            my(ai = polcoef(lift(coefs[i][n + 1]), 0),
               aj_pol = lift(coefs[j][n + 1]),
               diff_el = Mod(ai - aj_pol, pols[j]));
            if(!init_done,
              id = idealhnf(nf, diff_el);
              init_done = 1,
              id = idealadd(nf, id, diff_el)
            );
            if(idealnorm(nf, id) == 1, break);
          );
          my(nm = idealnorm(nf, id));
          if(nm > 1,
            my(fn = factor(nm));
            for(r = 1, matsize(fn)[1],
              my(l = fn[r, 1]);
              if(l >= 3,
                /* Count distinct prime ideals above l dividing id */
                my(pr = idealprimedec(nf, l), n_id = 0, v_tot = 0);
                for(u = 1, #pr,
                  my( vp = idealval(nf, id, pr[u]) );
                  if(vp > 0, n_id++; v_tot += vp * pr[u].f);
                );
                if(n_id > 0,
                  my(c1 = if(mapisdefined(l_orbits, l), mapget(l_orbits, l), 0),
                     c2 = if(mapisdefined(l_ideals, l), mapget(l_ideals, l), 0));
                  mapput(l_orbits, l, c1 + 1);
                  mapput(l_ideals, l, c2 + n_id);
                  listput(l_degs, [l, degs[j], v_tot, 1]);
                );
              );
            );
          );
        );
      );

      my(primes_hit = Mat(l_ideals));
      my(has_odd = 0, has_ge5 = 0);
      for(r = 1, matsize(primes_hit)[1],
        my(l = primes_hit[r, 1], al_id = primes_hit[r, 2], al_orb = mapget(l_orbits, l));
        has_odd = 1;
        if(is_mod4 && al_id > mod4_max_alpha_odd, mod4_max_alpha_odd = al_id);
        if(l >= 5,
          has_ge5 = 1;
          if(is_mod4,
            if(al_id > mod4_max_alpha_ge5, mod4_max_alpha_ge5 = al_id);
            if(#examples_mod4_ge5 < 25,
              listput(examples_mod4_ge5, [N, l, al_orb, al_id, signs[i]])
            );
            if(al_id >= 2 && #examples_mod4_multibranch < 20,
              listput(examples_mod4_multibranch, [N, l, al_orb, al_id, signs[i]])
            );
          );
          if(!is_mod2 && al_id > non2_max_alpha_ge5, non2_max_alpha_ge5 = al_id);
        );
      );
      if(is_mod4 && has_odd, mod4_with_odd_new++);
      if(is_mod4 && has_ge5, mod4_with_ge5_new++);
      if(!is_mod2 && has_ge5, non2_with_ge5_new++);
    );
  );

  printf("CENSUS_SUMMARY|%d|%d|%d|%d|%d|%d|%d|%d|%d\n",
    tot_rat, tot_mod4, tot_non2,
    mod4_with_odd_new, mod4_with_ge5_new, mod4_max_alpha_odd, mod4_max_alpha_ge5,
    non2_with_ge5_new, non2_max_alpha_ge5);
  for(k = 1, #examples_mod4_ge5,
    my(x = examples_mod4_ge5[k]);
    printf("MOD4_GE5_EX|%d|%d|%d|%d|%s\n", x[1], x[2], x[3], x[4], Str(x[5]));
  );
  for(k = 1, #examples_mod4_multibranch,
    my(x = examples_mod4_multibranch[k]);
    printf("MOD4_MULTIBRANCH|%d|%d|%d|%d|%s\n", x[1], x[2], x[3], x[4], Str(x[5]));
  );
};

/* Part B: Genuine Frey curves E_{a,b,c}: y^2 = x(x-a)(x+b) with squarefree conductor N_E <= 1500 */
rad_int(n) = {
  if(n <= 1, return(1));
  return(factorback(factor(n)[,1]));
};

eval_frey_triple(a, b, c) = {
  /* Choose signs/ordering so 16 | even term and odd term == 3 mod 4 for Hellegouarch-Frey semistability at 2 */
  my(A = a, B = b, C = c);
  if(C % 4 == 0,
    if(A % 4 == 1, my(t = A); A = B; B = t);
    my(E0 = ellinit([0, -(A + C), 0, A * C, 0]),
       E = ellminimalmodel(E0),
       gr = ellglobalred(E),
       N = gr[1]);
    return([E, N]);
  );
  if(A % 4 == 0, my(t = A); A = B; B = t);
  if(A % 4 == 1, A = -A; B = -B);
  my(E0 = ellinit([0, B - A, 0, -A * B, 0]),
     E = ellminimalmodel(E0),
     gr = ellglobalred(E),
     N = gr[1]);
  return([E, N]);
};

run_genuine_frey_scan() = {
  /* Build smooth numbers <= 200000 with rad <= 1500, precomputing rad(s) for instant pruning */
  my(P = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97],
     S = List([1]), lim = 200000, seen_curves = Map());
  for(i = 1, #P,
    my(p = P[i], cur = #S);
    for(j = 1, cur,
      if(rad_int(S[j]) * p > 1500, next);
      my(v = S[j] * p);
      while(v <= lim,
        listput(S, v);
        v *= p;
      );
    );
  );
  S = vecsort(Vec(S));
  my(nS = #S, Rvec = vector(nS, i, rad_int(S[i])));
  for(i = 1, nS,
    my(a = S[i], ra = Rvec[i]);
    for(j = i, nS,
      my(rb = Rvec[j]);
      if(ra * rb > 1500, next);
      if(gcd(ra, rb) > 1, next);
      my(b = S[j], c = a + b);
      if((a * b * c) % 16 != 0, next);
      my(rc = rad_int(c));
      if(ra * rb * rc > 3000, next);
      my(res = eval_frey_triple(a, b, c), E = res[1], N = res[2]);
      if(!issquarefree(N) || N > 1500 || N < 15, next);
      my(key = [N, E.a1, E.a2, E.a3, E.a4, E.a6]);
      if(mapisdefined(seen_curves, key), next);
      mapput(seen_curves, key, 1);

      my(mE_raw = ellmoddegree(E),
         mE = numerator(mE_raw),
         mE_den6 = part_coprime_6(denominator(mE_raw)),
         tors = elltors(E)[1],
         fN = factor(N)[,1],
         phi = 1);
      if(mE_den6 != 1, error("Unexpected prime >= 5 in ellmoddegree denominator"));
      for(k = 1, #fN,
        phi *= abs(valuation(E.disc, fN[k]));
      );
      my(m6 = part_coprime_6(mE),
         fm6 = if(m6 > 1, factor(m6), Mat([1,0])),
         m6_old_supp = 1, m6_pure_new = 1, excess_old_exp = 0);
      if(m6 > 1,
        for(r = 1, matsize(fm6)[1],
          my(l = fm6[r, 1], e = fm6[r, 2], vp = valuation(phi, l));
          if(vp > 0,
            m6_old_supp *= l^e;
            if(e > vp, excess_old_exp = 1),
            m6_pure_new *= l^e
          );
        );
      );
      printf("FREY_CURVE|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d|%d\n",
        N, a, b, c, tors, mE, phi, m6, m6_old_supp, m6_pure_new, excess_old_exp);
    );
  );
};

run_sqfree_newform_census(360);
run_genuine_frey_scan();
quit;
