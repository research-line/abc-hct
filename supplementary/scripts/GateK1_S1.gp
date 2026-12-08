default(parisizemax, "4G");
default(nbthreads, 1);

/* Supersingular j-invariants over F_{w^2} */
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

/* Largest Smith invariant if full column rank n; else 0 (char-0 kernel exists!) */
largest_snf(M, n) = {
  my(s = select(z -> z != 0, Vec(matsnf(M))));
  if(#s < n, return(0));
  return(s[1]);
};

/* Nullity over Q */
char0_nullity(M) = matsize(matker(M))[2];

frey_curve(P) = ellinit([1, (if(P % 4 == 1, P - 16, 16 - P) - 1) / 4, 0, -P, 0]);

max_prime_ge5(D) = {
  if(D == 0, return(-1)); /* char-0 escape */
  my(f = factor(abs(D)), mx = 1);
  for(i = 1, matsize(f)[1],
    if(f[i, 1] >= 5 && f[i, 1] > mx, mx = f[i, 1]);
  );
  return(mx);
};

/* Part 1: Verify universal (a2, a3) law on Frey family P + 16 = Q */
part1_verify_universal_traces() = {
  my(checked = 0);
  forstep(P = 5, 405, 2,
    my(Q = P + 16);
    if(P % 3 == 0 || Q % 3 == 0, next);
    if(gcd(P, Q) != 1, next);
    my(E = frey_curve(P), a2 = ellap(E, 2), a3 = ellap(E, 3));
    my(exp_a2 = if(P % 8 == 1 || P % 8 == 7, -1, 1));
    if(a2 != exp_a2 || a3 != 0, error("Universal trace mismatch at P=", P, " got ", [a2, a3]));
    checked++;
  );
  print("PART1_UNIVERSAL_TRACES_OK|checked=", checked);
};

/* Admissible Frey traces a_t(E_P) for P + 16 = Q mod t, P,Q != 0 mod t, given eps4 in {1, 3} (P mod 4) */
admissible_traces_mod_t(t, eps4) = {
  my(S = List());
  for(rP = 1, t - 1,
    my(rQ = (rP + 16) % t);
    if(rQ == 0, next);
    /* Pick integer P0 == rP mod t and P0 == eps4 mod 4 */
    my(P0 = lift(chinese(Mod(rP, t), Mod(eps4, 4))));
    if(P0 <= 0, P0 += 4 * t);
    while(gcd(P0, P0 + 16) > 1 || (P0 % t == 0) || ((P0 + 16) % t == 0), P0 += 4 * t);
    my(E = frey_curve(P0));
    listput(S, ellap(E, t));
  );
  return(Set(Vec(S)));
};

/* Part 2: Universal (B_q(2) - eps8*I, B_q(3)) filter across all primes 5 <= q <= 1009 */
part2_universal_23_scan() = {
  my(cnt = 0, char0_escapes_m1 = List(), char0_escapes_p1 = List());
  forprime(q = 5, 1009,
    cnt++;
    my(a2 = ffgen(ffinit(q, 2, 'z), 't), J = ss_field(q, a2), n = #J, idn = matid(n));
    my(B2 = brandt_mat(2, J), B3 = brandt_mat(3, J));
    my(Mm1 = matconcat([B2 + idn; B3]), Mp1 = matconcat([B2 - idn; B3]));
    my(Dm1 = largest_snf(Mm1, n), Dp1 = largest_snf(Mp1, n));
    my(km1 = if(Dm1 == 0, char0_nullity(Mm1), 0), kp1 = if(Dp1 == 0, char0_nullity(Mp1), 0));
    if(Dm1 == 0, listput(char0_escapes_m1, [q, n, km1]));
    if(Dp1 == 0, listput(char0_escapes_p1, [q, n, kp1]));
    if(q <= 109 || q >= 557,
      print("UNIV23|", q, "|", n, "|", Dm1, "|", max_prime_ge5(Dm1), "|", km1, "|", Dp1, "|", max_prime_ge5(Dp1), "|", kp1);
    );
  );
  print("PART2_SUMMARY|primes_scanned=", cnt, "|char0_m1=", Vec(char0_escapes_m1), "|char0_p1=", Vec(char0_escapes_p1));
};

/* Part 3: Full small-trace filter {2,3,5,7,11,13} on primes q in [557, 709] */
part3_small_trace_filter() = {
  my(T5_1 = admissible_traces_mod_t(5, 1), T5_3 = admissible_traces_mod_t(5, 3));
  my(T7_1 = admissible_traces_mod_t(7, 1), T7_3 = admissible_traces_mod_t(7, 3));
  my(T11_1 = admissible_traces_mod_t(11, 1), T11_3 = admissible_traces_mod_t(11, 3));
  my(T13_1 = admissible_traces_mod_t(13, 1), T13_3 = admissible_traces_mod_t(13, 3));
  print("TRACE_SETS|5:", [T5_1, T5_3], "|7:", [T7_1, T7_3], "|11:", [T11_1, T11_3], "|13:", [T13_1, T13_3]);

  forprime(q = 557, 661,
    my(a2 = ffgen(ffinit(q, 2, 'z), 't), J = ss_field(q, a2), n = #J, idn = matid(n));
    my(B2 = brandt_mat(2, J), B3 = brandt_mat(3, J), B5 = brandt_mat(5, J), B7 = brandt_mat(7, J), B11 = brandt_mat(11, J));
    /* Test all 4 mod-8 classes of P: r8 in {1, 3, 5, 7} */
    forstep(r8 = 1, 7, 2,
      my(eps4 = r8 % 4, eps8 = if(r8 == 1 || r8 == 7, -1, 1));
      my(T5 = if(eps4 == 1, T5_1, T5_3), T7 = if(eps4 == 1, T7_1, T7_3), T11 = if(eps4 == 1, T11_1, T11_3));
      my(M23 = matconcat([B2 - eps8 * idn; B3]));
      my(max_p_2357 = 1, char0_2357 = 0, surviv_2357 = 0, total_pat = 0);
      my(max_p_235711 = 1, char0_235711 = 0, surviv_235711 = 0);
      for(i5 = 1, #T5,
        my(M5 = matconcat([M23; B5 - T5[i5] * idn]));
        for(i7 = 1, #T7,
          total_pat++;
          my(M7 = matconcat([M5; B7 - T7[i7] * idn]));
          my(D7 = largest_snf(M7, n), mp7 = max_prime_ge5(D7));
          if(mp7 == -1, char0_2357++, if(mp7 >= 5, surviv_2357++; if(mp7 > max_p_2357, max_p_2357 = mp7)));
          for(i11 = 1, #T11,
            my(M11 = matconcat([M7; B11 - T11[i11] * idn]));
            my(D11 = largest_snf(M11, n), mp11 = max_prime_ge5(D11));
            if(mp11 == -1, char0_235711++, if(mp11 >= 5, surviv_235711++; if(mp11 > max_p_235711, max_p_235711 = mp11)));
          );
        );
      );
      print("FILTER|", q, "|n=", n, "|r8=", r8, "|2357_surv=", surviv_2357, "/", total_pat, "|char0=", char0_2357, "|maxp=", max_p_2357, "|235711_surv=", surviv_235711, "/", total_pat * #T11, "|char0_11=", char0_235711, "|maxp11=", max_p_235711);
    );
  );
};

part1_verify_universal_traces();
part2_universal_23_scan();
part3_small_trace_filter();
quit;
