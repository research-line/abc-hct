# Supplementary Verification Archive (`december-2026-capsules`)

This directory contains the reproducible formal, computational, and documentary artifacts accompanying the two December 2026 monographs by Lukas Geiger:

1. **Capsule A (`wronskian-multipoint-nogo`):** *Wronskian Linear-Programming Barriers, Belyi–Kummer Schur Orthogonality, and Multipoint Jet Obstructions to Elementary Height Proofs of the abc Conjecture* (`NG-M07`, `NG-M08`, `NG-M13`, `NG-M17`, `NG-M20`).
2. **Capsule B (`frey-sector-saturation-router`):** *Atkin–Lehner Sector Bounds, Universal $\ell$-Power Saturation, and Explicit Prime-Power Elimination via Frey Curves* (`BP-3'`, `NG-M14`, `NG-M16` / `NG-C07`, `NG-M18`, `NG-M19a`, `NG-M19b`, `Route R`).

## Directory Structure

- `lean-certificates/`: Cold 5-gate Lean 4 (`leanprover/lean4:v4.36.0`, Mathlib `fc4f59e5`) specifications (`*Spec.lean`), proofs (`*Proof.lean`), and cryptographic `.cert.json` files (`goal_20261208/`, `spur_b_20261208/`, `nogo_cores_20261208/`), together with [`MANIFEST.md`](lean-certificates/MANIFEST.md) cataloging all 18 verified theorems.
- `proof-notes/`: Self-contained mathematical summaries for [Capsule A](proof-notes/WRONSKIAN_MULTIPOINT_NOGO_PROOFNOTE_2026-12.md) and [Capsule B](proof-notes/FREY_SECTOR_SATURATION_ROUTER_PROOFNOTE_2026-12.md).
- `scripts/`: Path-sanitized PARI/GP (`2.17.3`) and Python (`3.12`) scripts reproducing the Wronskian LP/conic checks, $S_3^k$ tower scans, Kummer product curve pairings, $232$-curve Frey census, $17$-curve `BP3-2'` witness checks, toric Brandt–Smith invariants, Neumann–Setzer escape towers, and strict $t \notin \{p, q_0, \ell'\}$ Route R eliminations ($p \le 2{,}000$).
- `compute/`: Stored JSON computation records (`MAC_*.json`) with host paths and network addresses sanitized for public release.

## Reproduction Requirements

- **Lean 4:** `leanprover/lean4:v4.36.0` with Mathlib `fc4f59e5`.
- **Modular / Diophantine computations:** Python `3.10+` (`sympy`, `numpy` where applicable) and PARI/GP `2.17+` (`gp`). Place any optional external corpus files (`Korpusdaten.json`) in the `scripts/` working directory if re-running full corpus sweeps.
