# Supplementary Verification & Proof-Notes Archive (`abc-hct`)

This directory contains the reproducible formal (`Lean 4`), computational (`PARI/GP` & `Python`), and curated documentary (`proof-notes/`) artifacts accompanying the published **`abc` / HCT** and **`abc` Gap Series** monographs by **Lukas Geiger** (`ORCID 0009-0005-7296-1534`):

1. **Atlas Paper A (`10.5281/zenodo.21916900`, v2.1 `10.5281/zenodo.24978074`):** *The abc Landscape: Multi-Route Cartography of an Ongoing Expedition*.
2. **Capsule A (`10.5281/zenodo.24973378`):** *Wronskian Linear-Programming Barriers, Belyi–Kummer Schur Orthogonality, and Multipoint Jet Obstructions to Elementary Height Proofs of the abc Conjecture* (`NG-M07`, `NG-M08`, `NG-M13`, `NG-M17`, `NG-M20`).
3. **Capsule B (`10.5281/zenodo.24973399`):** *Atkin–Lehner Sector Bounds, Universal $\ell$-Power Saturation, and Explicit Prime-Power Elimination via Frey Curves* (`BP-3'`, `NG-M14`, `NG-M16` / `NG-C07`, `NG-M18`, `NG-M19a`, `NG-M19b`, `Route R`).
4. **Companion Studies:** *No Positive Margin from Pencils* (`10.5281/zenodo.24046159`) and *Typed Bridge Obligations for Same-Level Congruence Mass (`K_2`)* (`10.5281/zenodo.24973342`, v0.2 `10.5281/zenodo.24983228`).
5. **The *abc Gap Series* (Completed Corpus: Parts 1–6 & Supplements):** Part 1 (`10.5281/zenodo.19960781`), Part 2 (`10.5281/zenodo.21960476`), Part 3 (`10.5281/zenodo.21925803`), Part 4 (`10.5281/zenodo.21951155`), Part 5 (`10.5281/zenodo.21956398`), Part 6 (`10.5281/zenodo.21952486`), GNC Tool Supplement (`10.5281/zenodo.21924253`), and Machine-Checked Lean 4 Obstruction Supplement (`10.5281/zenodo.24985035`, v0.1 `10.5281/zenodo.24985036`).

## Directory Structure

- `lean-certificates/`: Cold 5-gate Lean 4 (`leanprover/lean4:v4.36.0`, Mathlib `fc4f59e5`) specifications (`*Spec.lean`), proofs (`*Proof.lean`), and cryptographic `.cert.json` files (`foundation_20261207/`, `goal_20261208/`, `spur_b_20261208/`, `nogo_cores_20261208/`, `iut_gap_series_20261208/`), together with [`MANIFEST.md`](lean-certificates/MANIFEST.md) cataloging all 22 verified theorems (`0 sorry`, `0` custom axioms, `leanchecker` C++ kernel replay).
- `proof-notes/`: Curated, path-sanitized archive of **152** proof notes and chronological expedition notebooks (Policy P-007 release), indexed in [`proof-notes/README.md`](proof-notes/README.md) across `expedition-notebooks/` (Parts 1–12 & Lean blueprints), `paper-a-landscape/`, `pmb-pencil-nogo/`, `k2-bridge-obligations/`, `gap-series/` (Parts 1–6 & GNC Tool Supplement), and root summaries for [Capsule A](proof-notes/WRONSKIAN_MULTIPOINT_NOGO_PROOFNOTE_2026-12.md) and [Capsule B](proof-notes/FREY_SECTOR_SATURATION_ROUTER_PROOFNOTE_2026-12.md).
- `scripts/`: Path-sanitized PARI/GP (`2.17.3`) and Python (`3.12`) scripts reproducing the Wronskian LP/conic checks, $S_3^k$ tower scans, Kummer product curve pairings, $232$-curve Frey census, $17$-curve `BP3-2'` witness checks, toric Brandt–Smith invariants, Neumann–Setzer escape towers, and strict $t \notin \{p, q_0, \ell'\}$ Route R eliminations ($p \le 2{,}000$).
- `compute/`: Stored JSON computation records (`MAC_*.json`) with host paths and network addresses sanitized for public release.

## Reproduction Requirements

- **Lean 4:** `leanprover/lean4:v4.36.0` with Mathlib `fc4f59e5`.
- **Modular / Diophantine computations:** Python `3.10+` (`sympy`, `numpy` where applicable) and PARI/GP `2.17+` (`gp`). Place any optional external corpus files (`Korpusdaten.json`) in the `scripts/` working directory if re-running full corpus sweeps.
