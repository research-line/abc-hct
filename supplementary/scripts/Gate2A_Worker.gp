default(nbthreads, 1);
default(parisizemax, "512M");

eval_deficit(nf, t, P2abc) = {
  my(d = poldegree(nf.pol), log_rd = log(abs(nf.disc)) / d, log_R = 0.0, h_fin = 0.0, h_arch = 0.0, pf_sum = 0.0);
  for(i = 1, #P2abc,
    my(q = P2abc[i], L = idealprimedec(nf, q), lq = log(q));
    for(j = 1, #L,
      my(pr = L[j], vt = idealval(nf, t, pr), v1 = idealval(nf, 1 - t, pr));
      if(vt != 0 || v1 != 0, log_R += (pr.f * lq) / d);
      if(vt < 0, h_fin += (-vt * pr.f * lq) / d);
      if(vt != 0, pf_sum -= (vt * pr.f * lq) / d);
    );
  );
  my(rts = polroots(nf.pol), lt = lift(t), vvar = variable(nf.pol));
  for(i = 1, #rts,
    my(val = abs(subst(lt, vvar, rts[i])));
    if(val > 1.0, h_arch += log(val) / d);
    pf_sum += log(val) / d;
  );
  if(abs(pf_sum) > 1e-16, error("Product formula violation: ", pf_sum));
  my(h_val = h_fin + h_arch);
  return([h_val - log_R - log_rd, h_val, log_R, log_rd, d]);
};

s3_list(s, full6) = {
  if(full6,
    return([s, 1 - s, 1/s, 1/(1 - s), -s/(1 - s), -(1 - s)/s]),
    return([s, 1/s, -s/(1 - s)])
  );
};

explore_node(nf, t, depth, kmax, P2abc, had_drop, best_any, best_nodrop, use_bnb) = {
  my(F = nffactor(nf, 'x^2 - t), is_drop = (#F[,1] == 2), nfL, s, next_drop = (had_drop || is_drop));
  if(is_drop,
    my(beta = -polcoeff(F[1,1], 0, 'x) / polcoeff(F[1,1], 1, 'x));
    if(beta^2 != t, error("Drop square mismatch"));
    nfL = nf;
    s = (1 + beta) / 2;
  ,
    my(lt = lift(t), den = denominator(content(lt)), rel = 'x^2 - den^2 * t);
    my(R = rnfequation(nf, rel, 1), polL = R[1], alpha = R[2], kk = R[3]);
    polL = subst(polL, variable(polL), 'y);
    alpha = subst(lift(alpha), variable(R[1]), 'y);
    nfL = nfinit([polL, P2abc]);
    my(Z = Mod('y, polL) - kk * Mod(alpha, polL), beta = Z / den);
    my(t_in_L = subst(lt, variable(nf.pol), Mod(alpha, polL)));
    if(beta^2 != t_in_L, error("Quadratic extension square mismatch"));
    s = (1 + beta) / 2;
    if(depth < kmax,
      my(PR = polredbest(nfL, 1));
      polL = PR[1];
      nfL = nfinit([polL, P2abc]);
      s = subst(lift(s), 'y, PR[2]);
    );
  );
  my(ev = eval_deficit(nfL, s, P2abc), Dval = ev[1]);
  if(Dval > best_any[depth], best_any[depth] = Dval);
  if(!next_drop && Dval > best_nodrop[depth], best_nodrop[depth] = Dval);
  if(depth < kmax,
    my(rem = kmax - depth);
    if(!use_bnb || depth < 3 || (Dval + 3.0 * rem >= -0.5),
      my(cands = s3_list(s, is_drop));
      for(c = 1, #cands,
        my(res = explore_node(nfL, cands[c], depth + 1, kmax, P2abc, next_drop, best_any, best_nodrop, use_bnb));
        best_any = res[1];
        best_nodrop = res[2];
      );
    );
  );
  return([best_any, best_nodrop]);
};

eval_triple(a, b, c, kmax, use_bnb) = {
  my(P2abc = factor(2 * a * b * c)[,1]~, nfQ = nfinit('y - 1));
  my(Rrad = prod(i = 1, #P2abc, if(P2abc[i] == 2 && ((a*b*c)%2 != 0), 1, P2abc[i])));
  my(D0 = log(c * 1.0 / Rrad));
  my(starts = [a/c, b/c, c/a, c/b, -a/b, -b/a]);
  my(best_any = vector(kmax, i, -1e99), best_nodrop = vector(kmax, i, -1e99));
  for(i = 1, #starts,
    my(res = explore_node(nfQ, starts[i], 1, kmax, P2abc, 0, best_any, best_nodrop, use_bnb));
    best_any = res[1];
    best_nodrop = res[2];
  );
  return([D0, best_any, best_nodrop]);
};
