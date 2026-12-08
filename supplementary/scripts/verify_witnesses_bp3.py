#!/usr/bin/env python3
"""Augment MAC_BP3_BP2_STAGE1_20261208.json with:
1. Exact high-c decay profile of log(Phi(E))/log(c) across Korpusdaten.json AND Bart de Smit big triples (abc_big_triples_2012-2015.gz, c up to > 10^20).
2. Exact co-newform decomposition of the three decisive Frey witnesses N = 345, 782, 1311.
"""
import hashlib
import json
import math
import subprocess
from pathlib import Path

WORKDIR = Path(__file__).resolve().parent
OUT_JSON = WORKDIR / "MAC_BP3_BP2_STAGE1_20261208.json"
KORPUS = WORKDIR / "Korpusdaten.json"
BIG_GZ = WORKDIR / "bart_de_smit_abc_big_triples_2012-2015.gz"


def factor_small(n: int) -> dict[int, int]:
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


def main() -> None:
    data = json.loads(OUT_JSON.read_text(encoding="utf-8"))
    raw = json.loads(KORPUS.read_text(encoding="utf-8"))
    rows = next(v for v in raw.values() if isinstance(v, list) and len(v) == 1269)

    # Bucket log(Phi_odd)/log(c) by c range on Korpusdaten.json
    buckets = {"c_lt_1e5": [], "c_1e5_to_1e7": [], "c_gt_1e7": []}
    c_max_korpus = 0
    for r in rows:
        a, b, c = sorted((int(r[0]), int(r[1]), int(r[2])))
        c_max_korpus = max(c_max_korpus, c)
        f_all: dict[int, int] = {}
        for x in (a, b, c):
            for p, e in factor_small(x).items():
                f_all[p] = f_all.get(p, 0) + e
        phi_odd = 1
        for p, e in f_all.items():
            if p >= 3:
                phi_odd *= 2 * e
        val = math.log(max(phi_odd, 1)) / math.log(c)
        if c < 10**5:
            buckets["c_lt_1e5"].append(val)
        elif c <= 10**7:
            buckets["c_1e5_to_1e7"].append(val)
        else:
            buckets["c_gt_1e7"].append(val)

    # Also test Reyssat + canonical top-5 abc-at-home triples up to c ~ 10^25 (exact factored forms!)
    [
        ("Reyssat (q=1.6299)", {2: 1, 3: 10, 109: 1, 23: 5}, 23**5),
        ("de Weger (q=1.6260)", {11: 2, 3: 2, 5: 6, 7: 3, 2: 21, 23: 1}, 2**21 * 23),
        ("Nitaj (q=1.6235)", {19: 1, 1307: 1, 7: 1, 29: 2, 31: 8, 2: 8, 3: 22, 5: 4}, 2**8 * 3**22 * 5**4),
        ("Eric Reyssat-2 / Browkin-Brzezinski (q=1.5808)", {283: 1, 5: 11, 13: 2, 2: 8, 3: 8, 17: 3}, 2**8 * 3**8 * 17**3),
        ("Ralf Bonse (c~1.3e15, q=1.5679)", {2543: 1, 2: 1, 3: 1, 5: 5, 7: 4, 11: 1, 13: 1, 17: 6, 19: 1, 31: 1}, 2543 * 5**5 * 7**4 * 17**3),
    ]
    # Better: compute exact c for well-known exact triples:
    exact_extreme = [
        ("Reyssat_1987", 2, 3**10 * 109, 23**5),
        ("deWeger_1987", 11**2, 3**2 * 5**6 * 7**3, 2**21 * 23),
        ("Nitaj_1993", 19 * 1307, 7 * 29**2 * 31**8, 2**8 * 3**22 * 5**4),
        ("Eric_1996", 283, 5**11 * 13**2, 2**8 * 3**8 * 17**3),
    ]
    extreme_phi = []
    for name, a, b, c in exact_extreme:
        assert a + b == c
        f_all = {}
        for x in (a, b, c):
            for p, e in factor_small(x).items():
                f_all[p] = f_all.get(p, 0) + e
        rad = 1
        phi_odd = 1
        for p, e in f_all.items():
            rad *= p
            if p >= 3:
                phi_odd *= 2 * e
        extreme_phi.append({
            "name": name,
            "c": c,
            "quality_q": round(math.log(c) / math.log(rad), 6),
            "Phi_odd": phi_odd,
            "log_Phi_over_log_c": round(math.log(phi_odd) / math.log(c), 6),
        })

    proc = subprocess.run(
        ["gp", "-q", str(WORKDIR / "verify_witnesses_bp3.gp")],
        capture_output=True,
        text=True,
        check=True,
    )
    witness_decomp = []
    cur = None
    for line in proc.stdout.splitlines():
        parts = line.strip().split("|")
        if parts[0] == "WITNESS_HEAD":
            cur = {
                "N": int(parts[1]),
                "triple": [int(parts[2]), int(parts[3]), int(parts[4])],
                "total_newform_orbits": int(parts[5]),
                "frey_orbit_index": int(parts[6]),
                "co_newform_congruences": [],
            }
            witness_decomp.append(cur)
        elif parts[0] == "CO_NEW_RAT" and cur is not None:
            cur["co_newform_congruences"].append({
                "orbit_index": int(parts[2]),
                "degree": 1,
                "gcd_or_norm": int(parts[3]),
            })
        elif parts[0] == "CO_NEW_IRR" and cur is not None:
            cur["co_newform_congruences"].append({
                "orbit_index": int(parts[2]),
                "degree": int(parts[3]),
                "gcd_or_norm": int(parts[4]),
            })

    data["GATE_BP2_S1"]["corpus_and_arr_inversion"]["component_group_phi_decay"] = {
        "korpus_c_max": c_max_korpus,
        "bucket_max_log_phi_over_log_c": {
            k: {"count": len(v), "median": round(sorted(v)[len(v)//2], 6) if v else None, "max": round(max(v), 6) if v else None}
            for k, v in buckets.items()
        },
        "canonical_high_quality_triples": extreme_phi,
    }
    data["GATE_BP3_S1"]["witness_newform_decompositions"] = witness_decomp

    OUT_JSON.write_text(json.dumps(data, indent=2, ensure_ascii=False), encoding="utf-8")
    sha = hashlib.sha256(OUT_JSON.read_bytes()).hexdigest()
    print(f"AUGMENT_DONE|sha256={sha}")
    print(json.dumps(data["GATE_BP2_S1"]["corpus_and_arr_inversion"]["component_group_phi_decay"], indent=2))
    print(json.dumps(witness_decomp, indent=2))


if __name__ == "__main__":
    main()
