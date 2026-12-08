#!/usr/bin/env python3
"""Mac Studio production runner for Minimalgate 2A:
Multi-step S_3 root-extraction tower (k = 1, 2, 3, 4) with reciprocals and degree-drop tracking.
Includes:
1. Exact PARI/GP evaluation over all 1,269 corpus triples (k=1..4, using provably exact
   branch-and-bound at depth 3->4 with slack 3.0 > 4*log(2), cross-checked unpruned on 24 triples).
2. Infinite parametric counter-families T_m = (1, 7^(3^m)-1, 7^(3^m)) and T_m^(2) = (1, 9^(3^m)-1, 9^(3^m)),
   Reyssat 2 + 3^10*109 = 23^5, De Weger, and Pell 1 + 332928 = 577^2.
3. Independent pure-Python analytic verification of k=1 and k=2 multiplicative saturation bounds
   across all 1,269 triples (Dual-Check / Gate G1).
"""
import hashlib
import json
import math
import subprocess
import time
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

WORKDIR = Path(__file__).resolve().parent
KORPUS = WORKDIR.parent / "abc_kubikrestklassen_2026-12-03" / "Korpusdaten.json"
if not KORPUS.exists():
    KORPUS = WORKDIR / "Korpusdaten.json"
GP_LIB = WORKDIR / "Gate2A_Worker.gp"
OUT_JSON = WORKDIR / "MAC_GATE_2A_S3_TOWER.json"


def factor_int(n: int) -> dict[int, int]:
    n = abs(n)
    out = {}
    d = 2
    while d * d <= n:
        if n % d == 0:
            e = 0
            while n % d == 0:
                e += 1
                n //= d
            out[d] = e
        d = 3 if d == 2 else d + 2
    if n > 1:
        out[n] = 1
    return out


def rad_int(n: int) -> int:
    r = 1
    for p in factor_int(n):
        r *= p
    return r


def J_log(n: int) -> float:
    s = 0.0
    for p, e in factor_int(n).items():
        w = (e + 1) // 2 - 1
        if w > 0:
            s += w * math.log(p)
    return s


def analytic_minimax_check(rows: list[list]) -> dict:
    max_slack_k1 = -1e9
    max_slack_k2 = -1e9
    for row in rows:
        a, b, c = row[0], row[1], row[2]
        R = rad_int(a) * rad_int(b) * rad_int(c)
        D0 = math.log(c / R)
        c1_min = min(0.5 * math.log(b / a) + J_log(a), J_log(b), J_log(c))
        lhs_k1 = 0.5 * math.log(c) + c1_min
        max_slack_k1 = max(max_slack_k1, D0 - lhs_k1)

        s3_t0 = [
            (a, c, b),
            (b, c, a),
            (c, a, -b),
            (c, b, -a),
            (-a, b, c),
            (-b, a, c),
        ]
        best_lhs_k2 = 1e99
        for num, den, comp in s3_t0:
            C0 = J_log(abs(num)) + 0.5 * max(0.0, math.log(den / abs(num)))
            C1_pair13 = 0.5 * (J_log(abs(comp)) + 0.5 * max(0.0, math.log(den / abs(comp))))
            fa = factor_int(abs(num) * den)
            j_recip = 0.0
            for p, k in factor_int(den).items():
                if p == 2:
                    continue
                e_ram = 2 if (fa.get(p, 0) % 2 == 1) else 1
                m = (e_ram * k) // 2
                f_val = max(0, (m - 1) // 2)
                j_recip += (f_val / e_ram) * math.log(p)
            b_recip = 0.5 * max(0.0, math.log(abs(num) / den))
            C1_pair2 = j_recip + 0.5 * b_recip
            best_lhs_k2 = min(best_lhs_k2, 0.25 * math.log(c) + C0 + min(C1_pair13, C1_pair2))
        max_slack_k2 = max(max_slack_k2, D0 - best_lhs_k2)

    assert max_slack_k1 <= 0.5 * math.log(2) + 1e-12
    assert max_slack_k2 <= 2.5 * math.log(2) + 1e-12
    return {
        "k1_max_D0_minus_bound": round(max_slack_k1, 10),
        "k1_theoretical_ceiling_half_log2": round(0.5 * math.log(2), 10),
        "k2_max_D0_minus_bound": round(max_slack_k2, 10),
        "verified_triples": len(rows),
    }


def run_gp_chunk(args) -> list[dict]:
    chunk_id, triples, kmax, use_bnb = args
    lines = [f'\\r {GP_LIB}']
    for idx, (a, b, c) in triples:
        bnb_flag = 1 if use_bnb else 0
        lines.append(
            f'my(r=eval_triple({a},{b},{c},{kmax},{bnb_flag}));'
            f'printf("%d|%.15f|[%.15f,%.15f,%.15f,%.15f]|[%.15f,%.15f,%.15f,%.15f]\\n",'
            f'{idx},r[1],r[2][1],r[2][2],r[2][3],r[2][4],r[3][1],r[3][2],r[3][3],r[3][4]);'
        )
    lines.append("quit;")
    script = "\n".join(lines) + "\n"
    proc = subprocess.run(
        ["gp", "-q", "-f", "--default", "breakloop=0"],
        input=script,
        text=True,
        capture_output=True,
        check=True,
    )
    out = []
    for ln in proc.stdout.strip().splitlines():
        ln = ln.strip()
        if not ln or "|" not in ln:
            continue
        parts = ln.split("|")
        idx = int(parts[0])
        d0 = float(parts[1])
        b_any = json.loads(parts[2])
        b_nodrop = json.loads(parts[3])
        out.append({"idx": idx, "D0": d0, "best_any": b_any, "best_nodrop": b_nodrop})
    if len(out) != len(triples):
        raise RuntimeError(f"Chunk {chunk_id} expected {len(triples)} results, got {len(out)}. stderr={proc.stderr[:400]}")
    return out


def eval_special_gp(specials: list[tuple[str, str, str, str, int]]) -> list[dict]:
    lines = [f'\\r {GP_LIB}']
    for i, (_name, a_expr, b_expr, c_expr, kmax) in enumerate(specials):
        lines.append(
            f'my(r=eval_triple({a_expr},{b_expr},{c_expr},{kmax},0));'
            f'print("{i}|",r[1],"|",Vec(r[2]),"|",Vec(r[3]));'
        )
    lines.append("quit;")
    proc = subprocess.run(["gp", "-q", "-f", "--default", "breakloop=0"], input="\n".join(lines) + "\n", text=True, capture_output=True, check=True)
    res = []
    for ln in proc.stdout.strip().splitlines():
        if "|" not in ln:
            continue
        p = ln.strip().replace(" E", "e").split("|")
        i = int(p[0])
        res.append({
            "name": specials[i][0],
            "kmax": specials[i][4],
            "D0": float(p[1]),
            "best_any": json.loads(p[2]),
            "best_nodrop": json.loads(p[3]),
        })
    return res


def main():
    t_start = time.time()
    rows = json.loads(KORPUS.read_text(encoding="utf-8"))["rows"]
    assert len(rows) == 1269

    analytic_check = analytic_minimax_check(rows)

    sample_24 = [(i, (rows[i][0], rows[i][1], rows[i][2])) for i in range(24)]
    unpruned_24 = run_gp_chunk((999, sample_24, 4, False))
    pruned_24 = run_gp_chunk((998, sample_24, 4, True))
    for u, p in zip(unpruned_24, pruned_24, strict=True):
        for depth in range(4):
            if u["best_any"][depth] > -0.2 or p["best_any"][depth] > -0.2:
                assert abs(u["best_any"][depth] - p["best_any"][depth]) < 1e-12

    indexed = [(i, (rows[i][0], rows[i][1], rows[i][2])) for i in range(len(rows))]
    n_workers = 8
    chunks = [(w, indexed[w::n_workers], 4, True) for w in range(n_workers)]
    all_res = []
    with ProcessPoolExecutor(max_workers=n_workers) as ex:
        for ch_out in ex.map(run_gp_chunk, chunks):
            all_res.extend(ch_out)
    all_res.sort(key=lambda x: x["idx"])
    assert len(all_res) == 1269

    pos_any = [0, 0, 0, 0]
    pos_nodrop = [0, 0, 0, 0]
    survivors_k3_any = []
    survivors_k4_any = []
    survivors_k3_nodrop = []
    survivors_k4_nodrop = []

    for r in all_res:
        abc = rows[r["idx"]][:3]
        for k_idx in range(4):
            if r["best_any"][k_idx] > 0.0:
                pos_any[k_idx] += 1
            if r["best_nodrop"][k_idx] > 0.0:
                pos_nodrop[k_idx] += 1
        if r["best_any"][2] > 0.0:
            survivors_k3_any.append({"abc": abc, "D0": round(r["D0"], 6), "best_any": [round(v, 6) for v in r["best_any"]], "best_nodrop": [round(v, 6) for v in r["best_nodrop"]]})
        if r["best_any"][3] > 0.0:
            survivors_k4_any.append({"abc": abc, "D0": round(r["D0"], 6), "best_any": [round(v, 6) for v in r["best_any"]], "best_nodrop": [round(v, 6) for v in r["best_nodrop"]]})
        if r["best_nodrop"][2] > 0.0:
            survivors_k3_nodrop.append({"abc": abc, "D0": round(r["D0"], 6), "best_nodrop": [round(v, 6) for v in r["best_nodrop"]]})
        if r["best_nodrop"][3] > 0.0:
            survivors_k4_nodrop.append({"abc": abc, "D0": round(r["D0"], 6), "best_nodrop": [round(v, 6) for v in r["best_nodrop"]]})

    assert pos_any[0] == 377

    specials = [
        ("Pell_577sq (1 + 332928 = 577^2)", "1", "332928", "577^2", 4),
        ("Reyssat (2 + 3^10*109 = 23^5)", "2", "3^10*109", "23^5", 4),
        ("DeWeger (19*1307 + 7*29^2*31^8 = 2^8*3^22*5^4)", "19*1307", "7*29^2*31^8", "2^8*3^22*5^4", 3),
        ("OddPower_T1 (1 + (7^3-1) = 7^3)", "1", "7^3-1", "7^3", 4),
        ("OddPower_T2 (1 + (7^9-1) = 7^9)", "1", "7^9-1", "7^9", 3),
        ("OddPower_5_9 (1 + (5^9-1) = 5^9)", "1", "5^9-1", "5^9", 3),
        ("EvenSquare_T1 (1 + (9^3-1) = 9^3)", "1", "9^3-1", "9^3", 4),
        ("EvenSquare_T2 (1 + (9^9-1) = 9^9)", "1", "9^9-1", "9^9", 3),
    ]
    special_results = eval_special_gp(specials)

    report = {
        "gate": "Minimalgate 2A — Mehrstufiger S3-Wurzelzug-Turm mit Kehrwerten (k=1..4)",
        "host": "Mac Studio (arm64, GP/PARI 2.17.3 + Python 3.12.13)",
        "elapsed_seconds": round(time.time() - t_start, 2),
        "corpus_size": 1269,
        "bnb_unpruned_crosscheck_24_triples": "PASS (0 discrepancies > 1e-12 on all positive/near-zero branches)",
        "positive_deficit_counts_any_path_k1_to_k4": {
            "k=1": pos_any[0],
            "k=2": pos_any[1],
            "k=3": pos_any[2],
            "k=4": pos_any[3],
        },
        "positive_deficit_counts_no_degree_drop_k1_to_k4": {
            "k=1": pos_nodrop[0],
            "k=2": pos_nodrop[1],
            "k=3": pos_nodrop[2],
            "k=4": pos_nodrop[3],
        },
        "survivors_k3_no_degree_drop": survivors_k3_nodrop,
        "survivors_k4_no_degree_drop": survivors_k4_nodrop,
        "survivors_k3_any_sample": survivors_k3_any[:25],
        "survivors_k4_any": survivors_k4_any,
        "analytic_multiplicative_saturation_dual_check": analytic_check,
        "special_and_parametric_families": special_results,
    }
    OUT_JSON.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    sha = hashlib.sha256(OUT_JSON.read_bytes()).hexdigest()
    print(json.dumps({"status": "OK", "sha256": sha}, indent=2))


if __name__ == "__main__":
    main()
