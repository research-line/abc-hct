default(parisizemax, "3G");

/* Supersingular j-invariants mod w^2 or w^4 */
ss_field(w, a) = {
  my(m = (w - 1) / 2, H = sum(k = 0, m, Mod(binomial(m, k)^2, w) * 'x^k), R = polrootsmod(H * a^0, a));
  if(#R != m, error("Hasse roots"));
  return(Set(vector(#R, i, 256 * (1 - R[i] + R[i]^2)^3 / (R[i] * (1 - R[i]))^2)));
};

model_ab(j) = {
  if(j == 0, return([0 * j, j^0]));
  if(j == 1728, return([j^0, 0 * j]));
  my(k = j / (1728 - j));
  return([3 * k, 2 * k]);
};

jin(A, B) = 1728 * (4 * A^3) / (4 * A^3 + 27 * B^2);

kern(A, B, l, a) = {
  my(f = if(l == 2, 'x^3 + A * 'x + B, elldivpol(ellinit([A, B]), l)), roots = polrootsmod(f, a), out = List());
  my(E = ellinit([A, B]));
  if(l == 2,
    if(#roots != 3, error("ext2"));
    return(vector(3, i, [roots[i]]));
  );
  if(#roots != (l^2 - 1) / 2, error("extension ", l, " got ", #roots));
  my(used = vector(#roots, i, 0));
  for(i = 1, #roots,
    if(used[i], next);
    my(u = roots[i], y2 = u^3 + A * u + B, rts_y = polrootsmod('x^2 - y2, a));
    if(#rts_y == 0, error("no y root"));
    my(pt = [u, rts_y[1]], orb = List());
    for(m = 1, (l - 1) / 2,
      my(pm = ellmul(E, pt, m));
      listput(orb, pm[1]);
    );
    my(S = Set(Vec(orb)));
    for(j = 1, #roots, if(setsearch(S, roots[j]), used[j] = 1));
    listput(out, S);
  );
  if(#out != l + 1, error("kernels count ", #out));
  return(Vec(out));
};

label(A, B, U) = {
  if(A != 0 && B != 0, return(Set(vector(#U, i, U[i] * A / B))));
  if(#U == 1, return(if(A == 0, [U[1]^3 / B], [U[1]^2 / A])));
  return(if(A == 0, Set(vector(#U, i, U[i]^3 / B)), Set(vector(#U, i, U[i]^2 / A))));
};

velu(A, B, U, l) = {
  my(t = vector(#U), b = vector(#U));
  for(i = 1, #U, my(u = U[i]); t[i] = if(l == 2, 1, 2) * (3 * u^2 + A); b[i] = if(l == 2, 0, 4 * (u^3 + A * u + B)));
  return([A - 5 * vecsum(t), B - 7 * sum(i = 1, #U, b[i] + U[i] * t[i]), U, t, b]);
};

imagex(M, u) = u + sum(i = 1, #M[3], M[4][i] / (u - M[3][i]) + M[5][i] / (u - M[3][i])^2);

brandt_mat(l, J) = {
  my(n = #J, A = matrix(n, n), ph = polmodular(l));
  for(i = 1, n,
    my(f = subst(ph, 'y, J[i]));
    for(k = 1, n, while(poldegree(f) > 0 && subst(f, 'x, J[k]) == 0, f = f / ('x - J[k]); A[i, k]++));
    if(poldegree(f) != 0 || sum(k = 1, n, A[i, k]) != l + 1, error("Brandt regularity"));
  );
  return(A);
};

largest_snf(M, n) = {
  my(s = select(z -> z != 0, Vec(matsnf(M))));
  if(#s != n, return(0));
  return(s[1]);
};

smith_pair_check(P, Q) = {
  my(fp = factor(P), fq = factor(Q), p = fp[1,1], r = fp[1,2], q = fq[1,1], s = fq[1,2], N = p * q);
  my(E = ellinit([1, (if(P % 4 == 1, P - 16, 16 - P) - 1) / 4, 0, -P, 0]));
  if(ellglobalred(E)[1] != N, error("Conductor mismatch ", N));
  my(moddeg_E = ellmoddegree(E));
  my(L = [2, 3, 5, 7, 11, 13, 17, 19]);
  my(out_sides = List());
  for(side = 1, 2,
    my(v = if(side == 1, p, q), w = if(side == 1, q, p), ev = if(side == 1, r, s));
    my(a2 = ffgen(ffinit(w, 2, 'z), 't), J = ss_field(w, a2), n = #J);
    my(Av = brandt_mat(v, J), idn = matid(n));
    my(Mplus = Av - (v + 1) * idn, Mminus = Av + (v + 1) * idn, dp = 0, dm = 0);
    for(i = 1, #L,
      my(l = L[i]);
      if(N % l == 0, next);
      my(Bl = brandt_mat(l, J), al = ellap(E, l));
      Mplus = matconcat([Mplus; Bl - al * idn]);
      Mminus = matconcat([Mminus; Bl - al * idn]);
    );
    dp = largest_snf(Mplus, n);
    dm = largest_snf(Mminus, n);
    my(dlcm = lcm(dp, dm));
    if(dlcm % ev != 0, error("Smith divisibility failed at ", v));
    listput(out_sides, [v, w, ev, n, dp, dm, dlcm]);
  );
  return([P, Q, N, moddeg_E, Vec(out_sides)]);
};

flat_mat(M) = Col(concat(Vec(M)));

toric_operator_measure(P, Q, v, w, hecke_primes) = {
  my(all_l = concat([v], hecke_primes), d_even = 2);
  for(i = 1, #all_l,
    my(l = all_l[i]);
    if(l > 2,
      my(o1 = znorder(Mod(w, l)), o2 = znorder(Mod(-w, l)));
      d_even = lcm(d_even, 2 * lcm(o1, o2));
    );
  );
  my(a = ffgen(ffinit(w, d_even, 'z), 't), J = ss_field(w, a), n = #J, Ed = List(), indices = vector(n), labels = vector(n), vertex = vector(n));
  my(E0 = ellinit([1, (if(P % 4 == 1, P - 16, 16 - P) - 1) / 4, 0, -P, 0]));
  for(i = 1, n,
    my(ab = model_ab(J[i]), A = ab[1], B = ab[2], us = kern(A, B, v, a), ids = Set(vector(#us, k, label(A, B, us[k]))), starts = vector(#ids));
    vertex[i] = ab; labels[i] = ids;
    for(k = 1, #ids,
      my(U, orb = 0);
      for(t = 1, #us, if(label(A, B, us[t]) == ids[k], U = us[t]; orb++));
      my(M = velu(A, B, U, v), dest = setsearch(J, jin(M[1], M[2])), aut = if(A == 0, 3, if(B == 0, 2, 1)));
      if(!dest || aut % orb, error("edge orbit"));
      listput(Ed, [i, dest, aut / orb, U]);
      starts[k] = #Ed;
    );
    indices[i] = starts;
  );
  my(m = #Ed, D = matrix(2 * n, m), W = matdiagonal(vector(m, k, Ed[k][3])));
  for(k = 1, m, D[Ed[k][1], k] = -1; D[n + Ed[k][2], k] = 1);
  my(Z = matkerint(D), base = Z, N = v * w, d_lat = matsize(Z)[2]);
  my(T_mats = List());
  for(b = 1, #hecke_primes,
    my(l = hecke_primes[b], val = ellap(E0, l), H = matrix(m, m));
    for(i = 1, n,
      my(ab = vertex[i], A = ab[1], B = ab[2], us = kern(A, B, l, a));
      for(k = 1, #us,
        my(M = velu(A, B, us[k], l), ii = setsearch(J, jin(M[1], M[2])));
        for(t = 1, #indices[i],
          my(col = indices[i][t], U = Ed[col][4], img = vector(#U, h, imagex(M, U[h])), idx = setsearch(labels[ii], label(M[1], M[2], img)));
          H[indices[ii][idx], col]++;
        );
      );
    );
    my(Tl = matinverseimage(Z, H * Z));
    listput(T_mats, Tl);
    base = base * matker(matinverseimage(base, H * base) - val);
  );
  if(matsize(base)[2] != 1, error("Not isolated: dim=", matsize(base)[2]));
  my(y = base[,1] * denominator(base[,1]));
  y = y / content(y);
  if(y[select(u -> y[u] != 0, [1..m])[1]] < 0, y = -y);
  my(u_vec = matinverseimage(Z, y));
  my(gv = content(y~ * W * Z), hv = y~ * W * y, Rv = hv / gv);
  my(row_dual = (y~ * W * Z) / gv, P_int = u_vec * row_dual);
  if(P_int * P_int != Rv * P_int, error("Projector idempotence check failed"));

  my(alg_list = List([matid(d_lat)]));
  for(j = 1, #T_mats,
    my(curM = matid(d_lat));
    for(pw = 1, d_lat - 1,
      curM = curM * T_mats[j];
      listput(alg_list, curM);
    );
  );
  if(#T_mats >= 2,
    my(Tcomb = sum(j = 1, #T_mats, (2 * j - 1) * T_mats[j]), curC = matid(d_lat));
    for(pw = 1, d_lat - 1,
      curC = curC * Tcomb;
      listput(alg_list, curC);
    );
  );
  my(A_span = mathnf(matconcat(vector(#alg_list, i, flat_mat(alg_list[i])))));
  my(p_flat = flat_mat(P_int));
  my(sol = matinverseimage(A_span, p_flat), b_hecke = -1);
  if(#sol > 0,
    my(k_mult = denominator(content(sol)));
    b_hecke = k_mult * Rv;
  );
  my(moddeg_X0 = ellmoddegree(E0));
  return([P, Q, v, w, N, d_lat, hv, gv, Rv, b_hecke, moddeg_X0]);
};

work() = {
  my(smith_cases = [
    [11, 27],
    [3, 19],
    [27, 43],
    [7, 23],
    [13, 29],
    [109, 125],
    [227, 243]
  ]);
  for(i = 1, #smith_cases,
    my(r = smith_pair_check(smith_cases[i][1], smith_cases[i][2]));
    print("SMITH|", r);
  );
  my(toric_cases = [
    [11, 27, 3, 11, [2, 5]],
    [3, 19, 3, 19, [2, 5]],
    [27, 43, 3, 43, [2, 5]],
    [7, 23, 7, 23, [2, 3]],
    [13, 29, 13, 29, [2, 3, 5]],
    [109, 125, 5, 109, [2, 3]],
    [227, 243, 3, 227, [2, 5]]
  ]);
  for(i = 1, #toric_cases,
    my(c = toric_cases[i]);
    my(t = toric_operator_measure(c[1], c[2], c[3], c[4], c[5]));
    print("TORIC|", t);
  );
};

work();
quit;
