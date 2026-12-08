default(nbthreads, 1);
default(parisize, "512M");

check_frey_newforms(a, b, c) = {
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
  my(fN = factor(N)[,1], pmax = vecmax(fN),
     psi = N);
  for(i = 1, #fN, psi = psi * (fN[i] + 1) \ fN[i]);
  my(Bst = max(psi \ 6 + 3, pmax + 2),
     mf = mfinit([N, 2], 0),
     forms = mfeigenbasis(mf),
     m = #forms);
  /* Match E's newform by ap for primes <= Bst */
  my(idx_E = 0);
  for(j = 1, m,
    my(pol = mfparams(forms[j])[4]);
    if(poldegree(pol) != 1, next);
    my(cf = mfcoefs(forms[j], Bst), ok = 1);
    forprime(q = 2, min(Bst, 60),
      if(polcoef(lift(cf[q + 1]), 0) != ellap(E, q), ok = 0; break);
    );
    if(ok, idx_E = j; break);
  );
  my(cfE = mfcoefs(forms[idx_E], Bst));
  printf("WITNESS_HEAD|%d|%d|%d|%d|%d|%d\n", N, a, b, c, m, idx_E);
  for(j = 1, m,
    if(j == idx_E, next);
    my(pol = mfparams(forms[j])[4], d = poldegree(pol), cf = mfcoefs(forms[j], Bst));
    if(d == 1,
      my(g = 0);
      for(n = 2, Bst,
        if(gcd(n, N) > 1, next);
        g = gcd(g, abs(polcoef(lift(cfE[n + 1]), 0) - polcoef(lift(cf[n + 1]), 0)));
      );
      if(g > 1, printf("CO_NEW_RAT|%d|%d|%d\n", N, j, g)),
      my(nf = nfinit(pol), id = 0, init_done = 0);
      for(n = 2, Bst,
        if(gcd(n, N) > 1, next);
        my(el = Mod(polcoef(lift(cfE[n + 1]), 0) - lift(cf[n + 1]), pol));
        if(!init_done, id = idealhnf(nf, el); init_done = 1, id = idealadd(nf, id, el));
        if(idealnorm(nf, id) == 1, break);
      );
      my(nm = idealnorm(nf, id));
      if(nm > 1, printf("CO_NEW_IRR|%d|%d|%d|%d\n", N, j, d, nm));
    );
  );
};

check_frey_newforms(125, 243, 368);   /* N = 345, mE = 600, Phi = 120, 5^2 | mE */
check_frey_newforms(17, 512, 529);    /* N = 782, mE = 800, Phi = 80, 5^2 | mE */
check_frey_newforms(361, 368, 729);   /* N = 1311, mE = 3120, Phi = 96, 65 = 5*13 | mE_pure_new */
quit;
