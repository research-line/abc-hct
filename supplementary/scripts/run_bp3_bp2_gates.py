#!/usr/bin/env python3
"""Mac Studio production runner for Option 2 (Spur B):
  - GATE-BP2-S1: Exact Hermite-Einstein / Bradlow-Donaldson variational gap M_C([xi]),
    1,269-triple balanced-moduli census (Regime II vs Regime I), Wentworth-Arakelov
    collar blow-up integral, and exact ARR-vs-Bogomolov covolume inversion table.
  - GATE-BP3-S1: Component-group product bound Phi(E) = c^{o(1)} across all 1,269
    abc-at-home triples, plus PARI/GP exhaustive squarefree weight-2 newform congruence &
    branch-number alpha_new census (N <= 360) and genuine squarefree-conductor Frey
    curve modular-degree decomposition (N_E <= 1,500).
"""
from __future__ import annotations

import fractions
import hashlib
import json
import math
import subprocess
import time
from pathlib import Path

import numpy as np

WORKDIR = Path(__file__).resolve().parent
KORPUS_PATH = WORKDIR / "Korpusdaten.json"
GP_SCRIPT = WORKDIR / "worker_bp3.gp"
OUT_JSON = WORKDIR / "MAC_BP3_BP2_STAGE1_20261208.json"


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


def load_corpus_rows() -> list[list[int]]:
    raw = json.loads(KORPUS_PATH.read_text(encoding="utf-8"))
    for val in raw.values():
        if isinstance(val, list) and len(val) == 1269:
            return val
    raise RuntimeError("Could not find 1269-row list in Korpusdaten.json")


def run_bp2_corpus_and_arr(rows: list[list[int]]) -> dict:
    """1. Measure balanced-moduli Regime II (lambda_inf = a/c bounded away from 0)
       AND component-group product Phi(E) = prod_{p|abc, p>=3} (2 v_p(abc)) across all 1,269 triples.
       2. Compute exact rational ARR-vs-Bogomolov covolume inversion ratios.
    """
    n_ge_010 = 0
    n_ge_005 = 0
    n_ge_001 = 0
    best_q_ge_010 = (0.0, None)
    best_q_ge_005 = (0.0, None)
    max_log_phi_over_log_c = (0.0, None)
    phi_ratios = []

    for row in rows:
        a, b, c = sorted((int(row[0]), int(row[1]), int(row[2])))
        assert a + b == c
        fa, fb, fc = factor_int(a), factor_int(b), factor_int(c)
        f_all: dict[int, int] = {}
        for f in (fa, fb, fc):
            for p, e in f.items():
                f_all[p] = f_all.get(p, 0) + e
        rad = 1
        phi_odd = 1
        for p, e in f_all.items():
            rad *= p
            if p >= 3:
                phi_odd *= 2 * e
        q_val = math.log(c) / math.log(rad)
        lam = a / c
        if lam >= 0.01:
            n_ge_001 += 1
        if lam >= 0.05:
            n_ge_005 += 1
            if q_val > best_q_ge_005[0]:
                best_q_ge_005 = (q_val, [a, b, c, round(lam, 6)])
        if lam >= 0.10:
            n_ge_010 += 1
            if q_val > best_q_ge_010[0]:
                best_q_ge_010 = (q_val, [a, b, c, round(lam, 6)])

        ratio_phi = math.log(max(phi_odd, 1)) / math.log(c)
        phi_ratios.append((c, ratio_phi))
        if ratio_phi > max_log_phi_over_log_c[0]:
            max_log_phi_over_log_c = (ratio_phi, [a, b, c, phi_odd, len(f_all)])

    # Exact rational ARR-vs-Bogomolov table for N = omega^alpha
    arr_table = []
    for alpha_str in ["1/2", "1", "2", "3", "5", "10", "50"]:
        al = fractions.Fraction(alpha_str)
        rho_avg = (6 * al * al + 6 * al + 1) / (6 * al * al + 3 * al)
        rho_voisin = ((2 * al + 1) / (al + 1)) * rho_avg
        arr_table.append({
            "alpha": alpha_str,
            "rho_avg_exact": f"{rho_avg.numerator}/{rho_avg.denominator}",
            "rho_avg_float": round(float(rho_avg), 8),
            "excess_over_1_exact": f"{(rho_avg - 1).numerator}/{(rho_avg - 1).denominator}",
            "rho_voisin_threshold_float": round(float(rho_voisin), 8),
        })

    return {
        "corpus_total": len(rows),
        "regime_II_counts": {
            "a_over_c_ge_0.10": n_ge_010,
            "a_over_c_ge_0.05": n_ge_005,
            "a_over_c_ge_0.01": n_ge_001,
            "best_quality_ge_0.10": {"q": round(best_q_ge_010[0], 6), "triple": best_q_ge_010[1]},
            "best_quality_ge_0.05": {"q": round(best_q_ge_005[0], 6), "triple": best_q_ge_005[1]},
        },
        "component_group_phi_bound": {
            "median_log_phi_over_log_c": round(float(np.median([r for _, r in phi_ratios])), 6),
            "p95_log_phi_over_log_c": round(float(np.percentile([r for _, r in phi_ratios], 95)), 6),
            "max_all_c": round(max_log_phi_over_log_c[0], 6),
            "max_c_gt_1e12": round(max((r for c_v, r in phi_ratios if c_v > 10**12), default=0.0), 6),
            "max_c_gt_1e18": round(max((r for c_v, r in phi_ratios if c_v > 10**18), default=0.0), 6),
            "count_c_gt_1e18": sum(1 for c_v, _ in phi_ratios if c_v > 10**18),
            "max_witness_small_c": max_log_phi_over_log_c[1],
        },
        "arr_vs_bogomolov_inversion_table": arr_table,
    }


def build_theta_basis_torus(T: float, M: int = 24) -> tuple[np.ndarray, np.ndarray, float]:
    xs = np.arange(M) / M
    ys = np.arange(M) / M
    X, Y = np.meshgrid(xs, ys, indexing="ij")
    area_elem = T / (M * M)
    sections = []
    for a_char in (0, 1):
        val = np.zeros((M, M), dtype=np.complex128)
        for k in range(-12, 13):
            m_idx = 2 * k + a_char
            exponent = -0.5 * math.pi * T * (m_idx * m_idx) + 2j * math.pi * m_idx * (X + 1j * T * Y)
            val += np.exp(exponent)
        val_metric = val * np.exp(-2.0 * math.pi * T * (Y * Y))
        sections.append(val_metric)
    w = area_elem / math.pi
    G = np.zeros((2, 2), dtype=np.complex128)
    for i in range(2):
        for j in range(2):
            G[i, j] = np.sum(sections[i] * np.conj(sections[j])) * w
    evals, evecs = np.linalg.eigh(G)
    q0 = (evecs[0, 0] * sections[0] + evecs[1, 0] * sections[1]) / math.sqrt(evals[0])
    q1 = (evecs[0, 1] * sections[0] + evecs[1, 1] * sections[1]) / math.sqrt(evals[1])
    return q0, q1, w


def eval_donaldson_gap_torus(T: float = 1.0, M: int = 20) -> dict:
    n_deg = 2.0
    q0, q1, w = build_theta_basis_torus(T=T, M=M)
    xs = np.arange(M) / M
    ys = np.arange(M) / M
    X, Y = np.meshgrid(xs, ys, indexing="ij")
    modes = []
    lap_weights = []
    for kx in range(-3, 4):
        for ky in range(-3, 4):
            if kx == 0 and ky == 0:
                modes.append(np.ones((M, M)))
                lap_weights.append(0.0)
            elif (kx > 0) or (kx == 0 and ky > 0):
                ang = 2.0 * math.pi * (kx * X + ky * Y)
                grad_sq_avg = 0.5 * ((2.0 * math.pi * kx) ** 2 + (2.0 * math.pi * ky / T) ** 2)
                dirichlet_coeff = (1.0 / (8.0 * math.pi)) * grad_sq_avg * T
                modes.append(np.cos(ang))
                lap_weights.append(dirichlet_coeff)
                modes.append(np.sin(ang))
                lap_weights.append(dirichlet_coeff)
    Phi = np.stack(modes, axis=0)
    lap_w = np.array(lap_weights)

    def solve_for_xi(xi_vec: np.ndarray) -> tuple[float, float, float]:
        norm_sq_0 = float(np.sum(np.abs(xi_vec) ** 2))
        soule_val = n_deg * math.log((2.0 * math.e / n_deg) * norm_sq_0)

        def obj_and_grad(coeffs: np.ndarray) -> tuple[float, np.ndarray]:
            u = np.tensordot(coeffs, Phi, axes=(0, 0))
            eu_w = np.exp(u) * w
            g00 = float(np.sum(eu_w * (np.abs(q0) ** 2)))
            g11 = float(np.sum(eu_w * (np.abs(q1) ** 2)))
            g01 = complex(np.sum(eu_w * q0 * np.conj(q1)))
            Gmat = np.array([[g00, g01], [np.conj(g01), g11]], dtype=np.complex128)
            v = np.linalg.solve(Gmat, xi_vec)
            inv_quad = float(np.real(np.vdot(xi_vec, v)))
            val = 2.0 * inv_quad + n_deg * float(coeffs[0]) + float(np.sum(lap_w * (coeffs ** 2)))
            comb_sq = np.abs(v[0] * np.conj(q0) + v[1] * np.conj(q1)) ** 2
            grad_inv = -2.0 * np.tensordot(Phi, eu_w * comb_sq, axes=([1, 2], [0, 1]))
            grad = grad_inv + 2.0 * lap_w * coeffs
            grad[0] += n_deg
            return val, grad

        c = np.zeros(len(modes), dtype=np.float64)
        c[0] = math.log(max(2.0 * norm_sq_0 / n_deg, 1e-30))
        val, g = obj_and_grad(c)
        diag_pre = 1.0 / (2.0 * lap_w + n_deg)
        step = 1.0
        prev_c, prev_g = None, None
        for _ in range(400):
            if float(np.max(np.abs(g))) < 1e-11:
                break
            if prev_c is not None:
                dc = c - prev_c
                dg = g - prev_g
                denom = float(np.dot(dc, dg))
                if denom > 1e-20:
                    d_dir = -g
                    step = min(max(float(np.dot(dc, dc)) / denom, 1e-4), 10.0)
                else:
                    d_dir = -diag_pre * g
                    step = 1.0
            else:
                d_dir = -diag_pre * g
                step = 1.0
            slope = float(np.dot(g, d_dir))
            t_arm = step
            for _ls in range(30):
                c_try = c + t_arm * d_dir
                v_try, g_try = obj_and_grad(c_try)
                if v_try <= val + 1e-4 * t_arm * slope:
                    prev_c, prev_g = c, g
                    c, val, g = c_try, v_try, g_try
                    break
                t_arm *= 0.5
            else:
                break
        he_val = float(val)
        gap = soule_val - he_val
        return soule_val, he_val, gap

    base_xi = np.array([math.cos(0.37), math.sin(0.37)], dtype=np.complex128)
    gaps_scale = {}
    for scale in (1e-3, 1.0, 1e3):
        _, _, g_val = solve_for_xi(scale * base_xi)
        gaps_scale[str(scale)] = g_val
    max_scale_drift = max(abs(gaps_scale["1000.0"] - gaps_scale["1.0"]), abs(gaps_scale["0.001"] - gaps_scale["1.0"]))

    theta_sweep = []
    for th in np.linspace(0.0, 0.5 * math.pi, 9):
        xv = np.array([math.cos(float(th)), math.sin(float(th))], dtype=np.complex128)
        s_v, h_v, g_v = solve_for_xi(xv)
        theta_sweep.append({
            "theta": round(float(th), 4),
            "soule_4c2_split": round(s_v, 8),
            "he_4c2_inf": round(h_v, 8),
            "donaldson_gap_M": round(g_v, 8),
        })

    collar_table = []
    for L in (5.0, 10.0, 20.0, 40.0):
        s_grid = np.linspace(0.0, L, 4000)
        ds = L / 3999.0
        for g in (2, 3):
            integrand = np.exp((2.0 * (g - 1.0) / g) * s_grid * (L - s_grid) / L)
            q_norm_sq = float(2.0 * (np.sum(integrand) - 0.5 * (integrand[0] + integrand[-1])) * ds)
            asymp = math.sqrt(math.pi * g * L / (2.0 * (g - 1.0))) * 2.0 * math.exp(((g - 1.0) / (2.0 * g)) * L)
            collar_table.append({
                "g": g,
                "L": L,
                "q1_collar_L2_sq": round(q_norm_sq, 4),
                "dual_KS_norm_sq_upper": round(1.0 / q_norm_sq, 8),
                "ratio_to_analytic_saddle": round(q_norm_sq / asymp, 6),
            })

    return {
        "torus_modulus_T": T,
        "scale_invariance_max_drift": max_scale_drift,
        "scale_invariance_values": {k: round(v, 10) for k, v in gaps_scale.items()},
        "max_donaldson_gap_on_P1": round(max(r["donaldson_gap_M"] for r in theta_sweep), 8),
        "min_donaldson_gap_on_P1": round(min(r["donaldson_gap_M"] for r in theta_sweep), 8),
        "theta_sweep": theta_sweep,
        "wentworth_collar_integrals": collar_table,
    }


def run_bp3_pari() -> dict:
    t0 = time.time()
    proc = subprocess.run(
        ["gp", "-q", str(GP_SCRIPT)],
        capture_output=True,
        text=True,
        check=True,
    )
    elapsed = time.time() - t0
    if ("***" in proc.stderr and "Error" in proc.stderr) or "nonexistent" in proc.stderr or "incorrect type" in proc.stderr:
        raise RuntimeError(f"PARI/GP error:\n{proc.stderr}")
    census_summary = {}
    mod4_ge5_examples = []
    mod4_multibranch = []
    frey_curves = []

    for line in proc.stdout.splitlines():
        line = line.strip()
        if not line:
            continue
        parts = line.split("|")
        tag = parts[0]
        if tag == "CENSUS_SUMMARY":
            vals = [int(x) for x in parts[1:]]
            census_summary = {
                "N_range_squarefree": "15..360",
                "total_rational_newforms": vals[0],
                "mod4_frey_signature_newforms": vals[1],
                "no_2torsion_newforms": vals[2],
                "mod4_with_odd_same_level_congruence": vals[3],
                "mod4_with_ge5_same_level_congruence": vals[4],
                "mod4_max_coform_branches_odd": vals[5],
                "mod4_max_coform_branches_ge5": vals[6],
                "no_2torsion_with_ge5_same_level_congruence": vals[7],
                "no_2torsion_max_coform_branches_ge5": vals[8],
            }
        elif tag == "MOD4_GE5_EX":
            mod4_ge5_examples.append({
                "N": int(parts[1]),
                "prime_l": int(parts[2]),
                "orbit_branches": int(parts[3]),
                "ideal_branches_alpha_new": int(parts[4]),
                "atkin_lehner_sector": parts[5],
            })
        elif tag == "MOD4_MULTIBRANCH":
            mod4_multibranch.append({
                "N": int(parts[1]),
                "prime_l": int(parts[2]),
                "orbit_branches": int(parts[3]),
                "ideal_branches_alpha_new": int(parts[4]),
                "atkin_lehner_sector": parts[5],
            })
        elif tag == "FREY_CURVE":
            vals = [int(x) for x in parts[1:]]
            frey_curves.append({
                "N": vals[0],
                "triple": [vals[1], vals[2], vals[3]],
                "tors_order": vals[4],
                "m_E": vals[5],
                "Phi_E": vals[6],
                "m_E_coprime6": vals[7],
                "m_E_old_supp_coprime6": vals[8],
                "m_E_pure_new_coprime6": vals[9],
                "excess_old_exp": vals[10],
            })

    pure_new_hits = [r for r in frey_curves if r["m_E_pure_new_coprime6"] > 1]
    pure_new_hits.sort(key=lambda r: (-r["m_E_pure_new_coprime6"], r["N"]))
    excess_old_hits = [r for r in frey_curves if r["excess_old_exp"] > 0]

    return {
        "pari_elapsed_sec": round(elapsed, 3),
        "newform_census": census_summary,
        "mod4_ge5_congruence_examples": mod4_ge5_examples,
        "mod4_multibranch_examples": mod4_multibranch,
        "genuine_squarefree_frey_curves": {
            "distinct_frey_curves_tested": len(frey_curves),
            "curves_with_pure_new_l_ge5": len(pure_new_hits),
            "curves_with_excess_old_exponent_l_ge5": len(excess_old_hits),
            "max_pure_new_coprime6_factor": max((r["m_E_pure_new_coprime6"] for r in frey_curves), default=1),
            "top_pure_new_frey_witnesses": pure_new_hits[:20],
            "excess_old_exponent_witnesses": excess_old_hits[:15],
        },
    }


def main() -> None:
    t_start = time.time()
    rows = load_corpus_rows()
    bp2_corpus_arr = run_bp2_corpus_and_arr(rows)
    bp2_he_T1 = eval_donaldson_gap_torus(T=1.0, M=20)
    bp2_he_T4 = eval_donaldson_gap_torus(T=4.0, M=24)
    bp3_data = run_bp3_pari()

    payload = {
        "gate_suite": "ABC-BP3-BP2-STAGE1-20261208",
        "host": "Mac Studio (local Apple Silicon workstation)",
        "timestamp_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "total_elapsed_sec": round(time.time() - t_start, 3),
        "GATE_BP2_S1": {
            "corpus_and_arr_inversion": bp2_corpus_arr,
            "donaldson_he_variational_T1": bp2_he_T1,
            "donaldson_he_variational_T4": bp2_he_T4,
        },
        "GATE_BP3_S1": bp3_data,
    }
    text = json.dumps(payload, indent=2, ensure_ascii=False)
    OUT_JSON.write_text(text, encoding="utf-8")
    sha = hashlib.sha256(OUT_JSON.read_bytes()).hexdigest()
    print(f"DONE|sha256={sha}|elapsed={payload['total_elapsed_sec']}s")


if __name__ == "__main__":
    main()
