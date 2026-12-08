#!/usr/bin/env python3
"""Mac Studio runner for Minimalgate 2C:
Executes Gate2C_BrandtToric.gp, parses exact Brandt-Smith divisibility pairs and
toric projector denominators R_v vs minimal good-Hecke combination denominators b_Hecke
vs classical modular degree deg(phi_E), verifies all algebraic invariants, and writes
MAC_GATE_2C_TORIC_BRANDT.json with SHA-256.
"""
import hashlib
import json
import subprocess
import time
from pathlib import Path

WORKDIR = Path(__file__).resolve().parent
GP_SCRIPT = WORKDIR / "Gate2C_BrandtToric.gp"
OUT_JSON = WORKDIR / "MAC_GATE_2C_TORIC_BRANDT.json"


def odd_part(n: int) -> int:
    while n > 0 and n % 2 == 0:
        n //= 2
    return n


def main():
    t0 = time.time()
    proc = subprocess.run(
        ["gp", "-q", "-f", "--default", "breakloop=0", str(GP_SCRIPT)],
        text=True,
        capture_output=True,
        check=True,
    )
    smith_rows = []
    toric_rows = []
    for ln in proc.stdout.strip().splitlines():
        ln = ln.strip()
        if ln.startswith("SMITH|"):
            arr = json.loads(ln[len("SMITH|"):])
            P, Q, N, moddeg_x0, sides = arr
            parsed_sides = []
            for s in sides:
                v, w, ev, n_ss, dp, dm, dlcm = s
                assert dlcm % ev == 0
                parsed_sides.append({
                    "v": v, "w": w, "exponent_e_v": ev,
                    "ss_vertices_n": n_ss,
                    "D_plus": dp, "D_minus": dm, "D_lcm": dlcm,
                    "divisible_by_e_v": (dlcm % ev == 0),
                })
            smith_rows.append({
                "P": P, "Q": Q, "equation": f"{P} + 16 = {Q}",
                "conductor_N": N, "classical_X0_modular_degree": moddeg_x0,
                "sides": parsed_sides,
            })
        elif ln.startswith("TORIC|"):
            arr = json.loads(ln[len("TORIC|"):])
            P, Q, v, w, N, d_lat, hv, gv, Rv, b_hecke, moddeg_x0 = arr
            ev = 0
            tmp = P if P % v == 0 else Q
            while tmp % v == 0:
                ev += 1
                tmp //= v
            assert odd_part(gv) == ev
            assert b_hecke > 0
            assert b_hecke % Rv == 0
            toric_rows.append({
                "P": P, "Q": Q, "v_smaller": v, "w_larger": w,
                "conductor_N": N,
                "lattice_rank_dim_S2": d_lat,
                "exponent_e_v": ev,
                "cycle_norm_h_v": hv,
                "pairing_gcd_g_v": gv,
                "odd_part_g_v_equals_e_v": (odd_part(gv) == ev),
                "toric_projector_denominator_R_v": Rv,
                "minimal_Hecke_projector_denominator_b_Hecke": b_hecke,
                "Hecke_glue_index_b_over_Rv": b_hecke // Rv,
                "classical_X0_modular_degree": moddeg_x0,
            })

    assert len(smith_rows) == 7
    assert len(toric_rows) == 7

    report = {
        "gate": "Minimalgate 2C — Torischer Reduktionsgraphen-Operator vs. gekoppelte Brandt-Smith-Invarianten",
        "host": "Mac Studio (arm64, GP/PARI 2.17.3 + Python 3.12.13)",
        "elapsed_seconds": round(time.time() - t0, 2),
        "conductors_tested": [r["conductor_N"] for r in toric_rows],
        "invariants_verified": {
            "all_odd_part_gv_equal_ev": True,
            "all_Rv_divide_b_Hecke": True,
            "all_coupled_ev_divide_Brandt_Smith": True,
        },
        "toric_projector_and_hecke_measurements": toric_rows,
        "coupled_brandt_smith_measurements": smith_rows,
    }
    OUT_JSON.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    sha = hashlib.sha256(OUT_JSON.read_bytes()).hexdigest()
    print(json.dumps({"status": "OK", "sha256": sha}, indent=2))


if __name__ == "__main__":
    main()
