default(parisizemax, "2G");
default(nbthreads, 1);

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

frey_curve(P) = ellinit([1, (if(P % 4 == 1, P - 16, 16 - P) - 1) / 4, 0, -P, 0]);

ns_curve(u_odd) = {
  my(u = if(u_odd % 4 == 1, u_odd, -u_odd));
  return(ellinit([1, (u - 1) / 4, 0, -1, 0]));
};

odd_primes_ge5(N) = {
  if(N == 0, return([-1]));
  my(f = factor(abs(N)), L = List());
  for(i = 1, matsize(f)[1], if(f[i, 1] >= 5, listput(L, f[i, 1])));
  return(Vec(L));
};

/* PART 1: Verify Theorem K1-S2-1 (Neumann-Setzer Characteristic-0 Escape Theorem)
   ensuring P0*(P0+16) is ALSO coprime to t_next so good reduction holds at t_next too! */
part1_neumann_setzer_escapes() = {
  my(configs = [
    [15, [2, 3, 5]],
    [105, [2, 3, 5, 7]],
    [1155, [2, 3, 5, 7, 11]],
    [15015, [2, 3, 5, 7, 11, 13]],
    [255255, [2, 3, 5, 7, 11, 13, 17]],
    [4849845, [2, 3, 5, 7, 11, 13, 17, 19]]
  ]);

  for(c = 1, #configs,
    my(M = configs[c][1], Vset = configs[c][2], found = 0);
    my(t_next = nextprime(Vset[#Vset] + 1));
    my(P0 = lift(chinese(Mod(1, 8), Mod(16, M))));
    if(P0 <= 0, P0 += 8 * M);
    while((P0 % t_next == 0) || ((P0 + 16) % t_next == 0) || gcd(P0, P0 + 16) > 1, P0 += 8 * M);
    my(EF = frey_curve(P0));

    forstep(k = 1, 5000, 2,
      my(u_raw = k * M, u_norm = if(u_raw % 4 == 1, u_raw, -u_raw));
      if(u_norm % 8 != 1, next);
      my(q = u_norm^2 + 64);
      if(!isprime(q), next);
      my(A = ns_curve(u_norm));
      if(ellglobalred(A)[1] != q, error("Conductor mismatch at q=", q));
      for(j = 1, #Vset,
        my(t = Vset[j]);
        if(ellap(A, t) != ellap(EF, t),
          error("Trace mismatch at t=", t, " q=", q);
        );
      );
      my(diff_next = abs(ellap(A, t_next) - ellap(EF, t_next)));
      print("NS_ESCAPE|M=", M, "|Vmax=", Vset[#Vset], "|k=", k, "|u=", u_norm, "|q=", q, "|all_V_equal=1|t_next=", t_next, "|a_tnext_A=", ellap(A, t_next), "|a_tnext_Frey=", ellap(EF, t_next), "|diff=", diff_next);
      found++;
      if(found >= 2, break);
    );
  );
};

/* PART 2: Find coupled Two-Level Neumann-Setzer Escape Witness Pair (p, q)
   defeating V = {2, 3, 5, 7, 11, 13} AND BOTH dropped-prime operators with
   distinct primes ell, ell' >= 29 BOTH inside the logarithmic Laurent window (< 3*log(p))! */
part2_laurent_window_witness() = {
  my(M = 15015, primes_ns = List());
  forstep(k = 1, 8000, 2,
    my(u_raw = k * M, u_norm = if(u_raw % 4 == 1, u_raw, -u_raw));
    if(u_norm % 8 != 1, next);
    my(q = u_norm^2 + 64);
    if(isprime(q), listput(primes_ns, [q, u_norm]));
    if(#primes_ns >= 45, break);
  );
  print("NS_15015_POOL_SIZE|", #primes_ns);
  my(best_pair = 0, best_max = 10^18);
  for(i = 1, #primes_ns - 1,
    for(j = i + 1, #primes_ns,
      my(p = primes_ns[i][1], vp = primes_ns[i][2], q = primes_ns[j][1], uq = primes_ns[j][2]);
      my(Ap = ns_curve(vp), Aq = ns_curve(uq));
      my(ap_Aq = ellap(Aq, p), aq_Ap = ellap(Ap, q));
      my(Lq = select(z -> z >= 29, odd_primes_ge5(lcm(abs(ap_Aq - (p + 1)), abs(ap_Aq + (p + 1))))));
      my(Lp = select(z -> z >= 29, odd_primes_ge5(lcm(abs(aq_Ap - (q + 1)), abs(aq_Ap + (q + 1))))));
      for(a = 1, #Lq, for(b = 1, #Lp,
        if(Lq[a] != Lp[b],
          my(mx = max(Lq[a], Lp[b]));
          if(mx < best_max,
            best_max = mx;
            best_pair = [p, q, ap_Aq, aq_Ap, Lq[a], Lp[b], log(p), log(q)];
          );
        );
      ));
    );
  );
  if(best_pair != 0,
    print("LAURENT_COUPLED_WITNESS|p=", best_pair[1], "|q=", best_pair[2], "|ap_Aq=", best_pair[3], "|aq_Ap=", best_pair[4], "|ell_on_q=", best_pair[5], "|ell_prime_on_p=", best_pair[6], "|log_p=", Strprintf("%.2f", best_pair[7]), "|log_q=", Strprintf("%.2f", best_pair[8]));
  );
};

/* PART 3: Direct 174-node Brandt-Matrix Verification at q = 2089 = 45^2 + 64 */
part3_brandt_2089() = {
  my(q0 = 2089, a2_0 = ffgen(ffinit(q0, 2, 'z), 't), J0 = ss_field(q0, a2_0), n0 = #J0, id0 = matid(n0));
  my(B2_0 = brandt_mat(2, J0), B3_0 = brandt_mat(3, J0), B5_0 = brandt_mat(5, J0), B7_0 = brandt_mat(7, J0));
  my(M235_0 = matconcat([B2_0 - id0; B3_0; B5_0 + 2 * id0]));
  my(D235_0 = largest_snf(M235_0, n0));
  my(D2357_m4 = largest_snf(matconcat([M235_0; B7_0 + 4 * id0]), n0));
  my(D2357_0  = largest_snf(matconcat([M235_0; B7_0]), n0));
  my(D2357_p4 = largest_snf(matconcat([M235_0; B7_0 - 4 * id0]), n0));
  print("BRANDT_2089|n=", n0, "|D235=", D235_0, "|D2357_traces[-4,0,4]=", [D2357_m4, D2357_0, D2357_p4]);
};

part1_neumann_setzer_escapes();
part2_laurent_window_witness();
part3_brandt_2089();
quit;
