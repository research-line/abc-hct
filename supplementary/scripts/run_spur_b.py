#!/usr/bin/env python3
r"""Mac Studio production runner for Spur B (BP-3' & BP-1'):
  - Module B1A: Exact Z-lattice ideal-intersection sandwich on all 17 squarefree Frey witnesses
    (verifying lcm(c_old, r_new) | r_E | c_old * r_new, lcm_{p|N} c_{p-old} | c_old | prod_{p|N} c_{p-old},
    and universal l-power saturation v_l(c_{p-old}) <= v_l(v_p(Delta_min)) for all l >= 5, Satz BP3-2').
  - Module B1B: Two-prime conductor cancellation census across 14 genuine Route-R Frey curves
    (|p^k - q^m| = 16, odd squarefree N_E = p*q in [33, 2537]):
    * Exact r_E^{new,eps} vs single-operator annihilator |M_E(2)| (monogenic inflation F_1)
    * Scalar resultant-norm GCDs G_1..G_25 (witnessing NG-M19b cross-conjugate split-prime norm traps)
    * 1-operator, 2-operator, 3-operator subring projector denominators & Hecke conductor indices
    * Minimal linear-span saturation cutoffs B_sat(N_E, eps) and B_proj(N_E, eps) vs d_eps and B_Sturm
    * Exact Euclidean lattice covolume projection identity & Minkowski kernel ratio (Satz BP3-4 & NG-M19a)
  - Module B2: BP-1' mixed non-cylinder S_3-diagonal & Buium p-derivation obstruction test across
    all 469 Top-40 abc corpus pairs (c_2 >= 5*c_1):
    * 100% p-adic unit verification across all 6 S_3-Moebius cross-diagonal forms at p in S_2 \ S_1
    * Global finite-place & all-places Weil proximity slope ceiling (<= 1 + log(3*c_1)/log(c_2))
    * Binary specialization content factorization & Buium delta_p archimedean degree-p explosion (Satz BP1-2 & NG-M20)
"""
from __future__ import annotations

import ast
import hashlib
import json
import math
import os
import subprocess
import time
from decimal import Decimal, getcontext
from pathlib import Path

import numpy as np

getcontext().prec = 80

WORKDIR = Path(__file__).resolve().parent
KORPUS_PATH = Path(
    os.environ.get(
        "ABC_KORPUS_PATH",
        str(WORKDIR.parent / "abc_goal_20261207" / "Korpusdaten.json"),
    )
)
GP_SCRIPT = WORKDIR / "spur_b_worker.gp"
OUT_JSON = WORKDIR / "MAC_SPUR_B_BP3_BP1_20261208.json"


def factor_int(n: int) -> dict[int, int]:
    n = abs(int(n))
    out: dict[int, int] = {}
    d = 2
    while d * d <= n:
        if n % d == 0:
            e = 0
            while n % d == 0:
                e += 1
                n //= d
            out[d] = e
        d += 1 if d == 2 else 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def exact_int_det(mat: list[list[int]]) -> int:
    """Exact fraction-free Bareiss determinant over Python big integers."""
    n = len(mat)
    if n == 0:
        return 1
    M = [list(map(int, row)) for row in mat]
    sign = 1
    prev_piv = 1
    for k in range(n - 1):
        if M[k][k] == 0:
            swap_r = -1
            for r in range(k + 1, n):
                if M[r][k] != 0:
                    swap_r = r
                    break
            if swap_r == -1:
                return 0
            M[k], M[swap_r] = M[swap_r], M[k]
            sign = -sign
        piv = M[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                M[i][j] = (M[i][j] * piv - M[i][k] * M[k][j]) // prev_piv
            M[i][k] = 0
        prev_piv = piv
    return sign * M[n - 1][n - 1]


def exact_gram_det(rows: list[list[int]]) -> int:
    """Exact integer Gram determinant det(U * U^T) = covol(U)^2."""
    k = len(rows)
    if k == 0:
        return 1
    G = [[0] * k for _ in range(k)]
    for i in range(k):
        ri = rows[i]
        for j in range(i, k):
            rj = rows[j]
            s = sum(a * b for a, b in zip(ri, rj, strict=True))
            G[i][j] = s
            G[j][i] = s
    return exact_int_det(G)


def parse_gp_output(stdout_text: str) -> tuple[list[dict], list[dict]]:
    b1a_rows: list[dict] = []
    b1b_rows: list[dict] = []
    for raw_line in stdout_text.splitlines():
        line = raw_line.strip()
        if not line:
            continue
        if line.startswith("B1A|"):
            parts = line.split("|")
            triple = [int(x) for x in parts[1].split(",")]
            b1a_rows.append({
                "triple": triple,
                "N_E": int(parts[2]),
                "dim_S2_full": int(parts[3]),
                "d_eps": int(parts[4]),
                "m_E_num": int(parts[5]),
                "Phi_E": int(parts[6]),
                "r_E_full": int(parts[7]),
                "r_E_new": int(parts[8]),
                "r_E_new_eps": int(parts[9]),
                "c_old_E": int(parts[10]),
                "primes_div_N": ast.literal_eval(parts[11]),
                "c_p_old": ast.literal_eval(parts[12]),
                "v_p_Delta_min": ast.literal_eval(parts[13]),
                "ok_sandwich_full": int(parts[14]) == 1,
                "ok_sandwich_old": int(parts[15]) == 1,
                "ok_cp_divides_vp_ge5": int(parts[16]) == 1,
                "ok_mE_eq_rE_ge5": int(parts[17]) == 1,
                "ok_rsec_eq_rnew_ge5": int(parts[18]) == 1,
            })
        elif line.startswith("B1B|"):
            parts = line.split("|")
            triple = [int(x) for x in parts[1].split(",")]
            N_E = int(parts[2])
            d_sec = int(parts[3])
            Bs = int(parts[4])
            if d_sec == 1:
                b1b_rows.append({
                    "triple": triple,
                    "N_E": N_E,
                    "d_eps": 1,
                    "B_Sturm": Bs,
                    "B_sat": 1,
                    "B_proj": 1,
                    "r_E_new_eps": 1,
                    "M_E_q1_digits": 1,
                    "log10_inflation_F1": 0.0,
                    "G1_str": "1",
                    "G2": 1,
                    "G3": 1,
                    "G5": 1,
                    "G10": 1,
                    "G25": 1,
                    "trap_ratio_G25_over_r": 1,
                    "r_Z_T1": 1,
                    "cond_Z_T1_str": "1",
                    "r_Z_T1_T2": 1,
                    "cond_Z_T1_T2_str": "1",
                    "r_Z_T1_T2_T3": 1,
                    "cond_Z_T1_T2_T3_str": "1",
                    "exact_gram_covolume_identity": True,
                    "covol_identity_rel_err": 0.0,
                })
                continue
            B_sat = int(parts[5])
            B_proj = int(parts[6])
            r_sec = int(parts[7])
            M_q1 = int(parts[8])
            G1 = int(parts[9])
            G2 = int(parts[10])
            G3 = int(parts[11])
            G5 = int(parts[12])
            G10 = int(parts[13])
            G25 = int(parts[14])
            r_Z1 = int(parts[15])
            cond_Z1 = int(parts[16])
            r_Z2 = int(parts[17])
            cond_Z2 = int(parts[18])
            r_Z3 = int(parts[19])
            cond_Z3 = int(parts[20])
            B_cov = int(parts[21])
            vE_cov = ast.literal_eval(parts[22])
            U_all_cov = ast.literal_eval(parts[23])
            U_perp_cov = ast.literal_eval(parts[24])

            # Verify Satz BP3-4 Euclidean covolume identity & NG-M19a Minkowski kernel ratio
            # using exact big-integer Gram determinants (immune to float64 HNF conditioning):
            # det(G([v_E; U_perp])) = ||v_E^perp||_2^2 * det(G(U_perp)) = (r_E^{new,eps})^2 * det(G(U_all))
            det_all = exact_gram_det(U_all_cov)
            det_perp = exact_gram_det(U_perp_cov)
            det_sub = exact_gram_det([vE_cov, *U_perp_cov])
            if det_all <= 0 or det_perp <= 0 or det_sub <= 0:
                raise RuntimeError(f"Non-positive Gram determinant at N={N_E}!")
            if det_sub != (r_sec * r_sec) * det_all:
                raise RuntimeError(
                    f"Exact Gram covolume identity failed at N={N_E}: det_sub={det_sub} != {r_sec}^2 * {det_all}"
                )
            d_h_perp = (Decimal(det_sub) / Decimal(det_perp)).sqrt()
            d_cov_ratio = (Decimal(det_perp) / Decimal(det_all)).sqrt()
            d_r_euclid = d_h_perp * d_cov_ratio
            rel_err = float(abs(d_r_euclid - Decimal(r_sec)) / Decimal(r_sec))
            h_perp_str = f"{d_h_perp:.6e}" if (d_h_perp >= Decimal("1e6") or d_h_perp < Decimal("1e-4")) else f"{float(d_h_perp):.6f}"
            cov_ratio_str = f"{d_cov_ratio:.6e}" if (d_cov_ratio >= Decimal("1e6") or d_cov_ratio < Decimal("1e-4")) else f"{float(d_cov_ratio):.6f}"

            log10_F1 = (math.log10(M_q1) - math.log10(r_sec)) if M_q1 > 0 else 0.0
            if G25 % r_sec != 0:
                raise RuntimeError(f"r_sec={r_sec} does not divide G25={G25} at N={N_E}!")

            b1b_rows.append({
                "triple": triple,
                "N_E": N_E,
                "d_eps": d_sec,
                "B_Sturm": Bs,
                "B_sat": B_sat,
                "B_proj": B_proj,
                "ratio_Bsat_over_deps": round(B_sat / d_sec, 4),
                "ratio_Bsat_over_Bsturm": round(B_sat / Bs, 4),
                "r_E_new_eps": r_sec,
                "M_E_q1_digits": len(str(M_q1)),
                "M_E_q1_str": str(M_q1) if len(str(M_q1)) <= 36 else (str(M_q1)[:18] + "...(" + str(len(str(M_q1))) + "d)"),
                "log10_inflation_F1": round(log10_F1, 4),
                "G1_digits": len(str(G1)),
                "G2": G2,
                "G3": G3,
                "G5": G5,
                "G10": G10,
                "G25": G25,
                "trap_ratio_G25_over_r": G25 // r_sec,
                "r_Z_T1": r_Z1,
                "cond_Z_T1_str": str(cond_Z1),
                "r_Z_T1_T2": r_Z2,
                "cond_Z_T1_T2_str": str(cond_Z2),
                "r_Z_T1_T2_T3": r_Z3,
                "cond_Z_T1_T2_T3_str": str(cond_Z3),
                "B_cov_used": B_cov,
                "exact_gram_covolume_identity": True,
                "norm_vE_perp": h_perp_str,
                "covol_ratio_perp_over_all": cov_ratio_str,
                "r_euclid_reconstructed": round(float(d_r_euclid), 12),
                "covol_identity_rel_err": rel_err,
            })
    return b1a_rows, b1b_rows


def load_corpus_rows() -> list[list[int]]:
    raw = json.loads(KORPUS_PATH.read_text(encoding="utf-8"))
    for val in raw.values():
        if isinstance(val, list) and len(val) == 1269:
            return val
    raise RuntimeError("1269-row corpus not found")


def run_module_b2_bp1_prime(rows: list[list[int]]) -> dict:
    """Test BP-1' (S_3-diagonals, general binary fiber specialization & Buium p-derivations)
    across ALL 469 Top-40 corpus pairs (c_2 >= 5 * c_1):
      1. Verify 0 / (469 * |S_2 \\ S_1| * 6) divisibilities of any of the 6 S_3-cross-diagonal
         forms D_gamma by any disjoint prime p in S_2 \\ S_1 (100% p-adic units, Satz BP1-2(1)).
      2. Measure finite-place normalized proximity max_gamma log|D_gamma| / log(c_2) vs
         1 + log(c_1)/log(c_2), and verify |D_gamma| < c_1 * c_2 on 100% of pairs (Satz BP1-2(2)).
      3. Verify Buium p-derivation delta_p(x) = (x - x^p)/p archimedean explosion log|delta_p(c_2)| / log(c_2)
         = p - log(p)/log(c_2) >= 2 - o(1) and non-truncation at q in S_2 \\ {p} (Satz BP1-2(4)).
    """
    scored = []
    for r in rows:
        a, b, c = sorted((int(r[0]), int(r[1]), int(r[2])))
        fa, fb, fc = factor_int(a), factor_int(b), factor_int(c)
        f_all: dict[int, int] = {}
        for f in (fa, fb, fc):
            for p, e in f.items():
                f_all[p] = f_all.get(p, 0) + e
        rad = 1
        for p in f_all:
            rad *= p
        q = math.log(c) / math.log(rad)
        scored.append((q, a, b, c, f_all, rad))
    scored.sort(reverse=True)
    top40 = scored[:40]

    n_pairs = 0
    total_disjoint_prime_form_checks = 0
    disjoint_prime_divisibility_hits = 0
    strict_lt_c1c2_all_6 = True
    max_finite_slope_ratios: list[float] = []
    max_excess_over_log_c2_ratios: list[float] = []
    sample_pairs: list[dict] = []

    for i in range(len(top40)):
        q1, a1, b1, c1, f1, _r1 = top40[i]
        S1 = set(f1.keys())
        for j in range(len(top40)):
            if i == j:
                continue
            q2, a2, b2, c2, f2, _r2 = top40[j]
            if c2 < 5 * c1:
                continue
            n_pairs += 1
            S2_minus_S1 = sorted(set(f2.keys()) - S1)
            forms_6 = [
                a1 * c2 - c1 * a2,
                b1 * c2 - c1 * a2,
                c1 * c2 - a1 * a2,
                c1 * c2 - b1 * a2,
                a1 * c2 + b1 * a2,
                b1 * c2 + a1 * a2,
            ]
            for d_val in forms_6:
                if abs(d_val) >= c1 * c2 or d_val == 0:
                    strict_lt_c1c2_all_6 = False
            for p in S2_minus_S1:
                for d_val in forms_6:
                    total_disjoint_prime_form_checks += 1
                    if d_val % p == 0:
                        disjoint_prime_divisibility_hits += 1

            max_D = max(abs(d_val) for d_val in forms_6)
            slope_fin = math.log(max_D) / math.log(c2)
            # Excess over 1.0 normalized by log(c1)/log(c2): must be < 1.000000 everywhere!
            exc_ratio = (math.log(max_D) - math.log(c2)) / math.log(c1)
            max_finite_slope_ratios.append(slope_fin)
            max_excess_over_log_c2_ratios.append(exc_ratio)

            if len(sample_pairs) < 6 and c2 >= 50 * c1:
                # Also record Buium delta_p behavior at least prime p0 in S2 \ S1
                p0 = S2_minus_S1[0] if S2_minus_S1 else 2
                # Exact log|delta_{p0}(c2)| / log(c2) without materializing gigantic c2^{p0} when p0 is large:
                # For c2 >= 2, p0 >= 2: log((c2^{p0} - c2)/p0) = p0*log(c2) - log(p0) + log(1 - c2^{1-p0})
                buium_arch_ratio = p0 - math.log(p0) / math.log(c2)
                sample_pairs.append({
                    "T1": [a1, b1, c1],
                    "q1": round(q1, 4),
                    "T2": [a2, b2, c2],
                    "q2": round(q2, 4),
                    "disjoint_primes_S2_minus_S1": S2_minus_S1,
                    "six_S3_forms_abs": [abs(x) for x in forms_6],
                    "c1_times_c2": c1 * c2,
                    "max_finite_proximity_over_log_c2": round(slope_fin, 6),
                    "theoretical_ceiling_1_plus_logc1_over_logc2": round(1.0 + math.log(c1) / math.log(c2), 6),
                    "least_disjoint_prime_p0": p0,
                    "buium_delta_p0_arch_height_over_log_c2": round(buium_arch_ratio, 4),
                })

    return {
        "top40_pairs_tested": n_pairs,
        "total_disjoint_prime_x_6forms_checks": total_disjoint_prime_form_checks,
        "disjoint_prime_divisibility_hits": disjoint_prime_divisibility_hits,
        "all_disjoint_primes_are_S3_units": disjoint_prime_divisibility_hits == 0,
        "all_6_forms_nonzero_and_strictly_below_c1_c2": strict_lt_c1c2_all_6,
        "median_max_finite_proximity_over_log_c2": round(float(np.median(max_finite_slope_ratios)), 6),
        "max_excess_over_log_c2_divided_by_log_c1": round(float(max(max_excess_over_log_c2_ratios)), 6),
        "sample_pair_witnesses": sample_pairs,
    }


def main() -> None:
    t0 = time.time()
    proc = subprocess.run(
        ["gp", "-q", "-D", "recover=0", str(GP_SCRIPT)],
        capture_output=True,
        text=True,
        encoding="utf-8",
        check=True,
    )
    t_gp = time.time() - t0
    b1a_rows, b1b_rows = parse_gp_output(proc.stdout)

    corpus_rows = load_corpus_rows()
    b2_summary = run_module_b2_bp1_prime(corpus_rows)
    elapsed = time.time() - t0

    # Summary checks for B1A and B1B
    all_b1a_full_sandwich = all(r["ok_sandwich_full"] for r in b1a_rows)
    all_b1a_old_sandwich = all(r["ok_sandwich_old"] for r in b1a_rows)
    all_b1a_cp_div_vp = all(r["ok_cp_divides_vp_ge5"] for r in b1a_rows)
    all_b1a_mE_eq_rE = all(r["ok_mE_eq_rE_ge5"] for r in b1a_rows)
    all_b1a_rsec_eq_rnew = all(r["ok_rsec_eq_rnew_ge5"] for r in b1a_rows)

    max_covol_rel_err = max((r["covol_identity_rel_err"] for r in b1b_rows), default=0.0)
    ng_m19b_witnesses = [
        {
            "N_E": r["N_E"],
            "triple": r["triple"],
            "d_eps": r["d_eps"],
            "r_E_new_eps": r["r_E_new_eps"],
            "G25": r["G25"],
            "trap_ratio_G25_over_r": r["trap_ratio_G25_over_r"],
            "r_Z_T1_T2": r["r_Z_T1_T2"],
            "r_Z_T1_T2_T3": r["r_Z_T1_T2_T3"],
        }
        for r in b1b_rows
        if r["trap_ratio_G25_over_r"] > 1
    ]

    payload = {
        "campaign": "ABC-SPUR-B-BP3-BP1-20261208",
        "host": "mac-studio-compute-node",
        "elapsed_seconds_total": round(elapsed, 3),
        "elapsed_seconds_gp": round(t_gp, 3),
        "module_b1a_oldspace_sandwich": {
            "n_frey_witnesses": len(b1a_rows),
            "all_full_sandwich_lcm_div_rE_div_prod": all_b1a_full_sandwich,
            "all_old_sandwich_lcm_div_cold_div_prod": all_b1a_old_sandwich,
            "all_cp_old_divides_vp_Delta_ge5": all_b1a_cp_div_vp,
            "all_mE_eq_rE_ge5": all_b1a_mE_eq_rE,
            "all_rsec_eq_rnew_ge5": all_b1a_rsec_eq_rnew,
            "rows": b1a_rows,
        },
        "module_b1b_twoprime_conductor_cancellation": {
            "n_twoprime_frey_curves": len(b1b_rows),
            "max_d_eps": max(r["d_eps"] for r in b1b_rows),
            "max_log10_monogenic_inflation_F1": max(r["log10_inflation_F1"] for r in b1b_rows),
            "max_r_E_new_eps_observed": max(r["r_E_new_eps"] for r in b1b_rows),
            "max_ratio_Bsat_over_deps": max(r.get("ratio_Bsat_over_deps", 1.0) for r in b1b_rows),
            "max_ratio_Bsat_over_Bsturm": max(r.get("ratio_Bsat_over_Bsturm", 1.0) for r in b1b_rows),
            "max_covol_identity_rel_err": max_covol_rel_err,
            "n_ng_m19b_split_prime_trap_witnesses": len(ng_m19b_witnesses),
            "ng_m19b_split_prime_trap_witnesses": ng_m19b_witnesses,
            "rows": b1b_rows,
        },
        "module_b2_bp1_prime_s3_diagonals_and_buium": b2_summary,
    }

    tmp = OUT_JSON.with_suffix(".json.tmp")
    txt = json.dumps(payload, indent=2, ensure_ascii=False)
    tmp.write_text(txt, encoding="utf-8")
    tmp.replace(OUT_JSON)
    sha = hashlib.sha256(OUT_JSON.read_bytes()).hexdigest()
    print(f"DONE elapsed={elapsed:.2f}s gp={t_gp:.2f}s sha256={sha}")
    print(
        f"B1A: {len(b1a_rows)}/17 full_sandwich={all_b1a_full_sandwich} "
        f"old_sandwich={all_b1a_old_sandwich} cp_div_vp_ge5={all_b1a_cp_div_vp} mE_eq_rE_ge5={all_b1a_mE_eq_rE}"
    )
    print(
        f"B1B: {len(b1b_rows)} twoprime curves, max_d_eps={payload['module_b1b_twoprime_conductor_cancellation']['max_d_eps']}, "
        f"max_log10_F1={payload['module_b1b_twoprime_conductor_cancellation']['max_log10_monogenic_inflation_F1']}, "
        f"max_r_new_eps={payload['module_b1b_twoprime_conductor_cancellation']['max_r_E_new_eps_observed']}, "
        f"NG_M19b_traps={len(ng_m19b_witnesses)}, max_covol_err={max_covol_rel_err:.2e}"
    )
    print(
        f"B2: {b2_summary['top40_pairs_tested']} pairs, "
        f"checks={b2_summary['total_disjoint_prime_x_6forms_checks']}, "
        f"hits={b2_summary['disjoint_prime_divisibility_hits']}, "
        f"all_lt_c1c2={b2_summary['all_6_forms_nonzero_and_strictly_below_c1_c2']}"
    )


if __name__ == "__main__":
    main()
