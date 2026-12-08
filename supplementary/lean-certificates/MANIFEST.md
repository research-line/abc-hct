# Lean 4 Cold 5-Gate Verification Certificates Manifest

- **Toolchain:** `leanprover/lean4:v4.36.0`
- **Mathlib commit:** `fc4f59e5`
- **Permitted kernel axioms:** `propext`, `Classical.choice`, `Quot.sound` (zero `sorry`, zero custom axioms)
- **Pre-proof interface check:** Independent cross-provider specification review before proof synthesis (`01a2508d`, `01a25343`, `01a253fb`, `01a25411`, `01a25708`, `01a25714`)

## Mirrored Local Certificate Files (`23` `.cert.json` + `10` `.lean` files)

All twenty-three certificate JSONs and ten Lean source modules below are archived verbatim in this directory (preserving cryptographic SHA-256 digests). Note that `.cert.json` records carry build-system metadata from the verification sandbox and contain no personal Windows host paths, emails, or internal tracking IDs.

### 1. Goal Suite (`goal_20261208/`)
- `GoalSpec.lean` — SHA-256: `02e6e15b0e7d4a8aa010ab2b8ae3144af1e15843e1f765e63dabd5f9ff7a0f65`
- `GoalProof.lean` — SHA-256: `4f80032b7a0c06f93fa927d75da6fbe0f65a728fd9844673987168f49f5c658e`

| Theorem (`ResearchProofs.Projects.Abc.*`) | Date | Cert SHA-256 (prefix) | Capsule | Scope Summary |
|---|---|---|---|---|
| `bp2_arr_covolume_inversion` | 2026-12-08 | `9ccc6079e08b` | A / Atlas | ARR covolume inversion $\rho_{\mathrm{avg}}(\alpha) > 1$ (`NG-M15`) |
| `bp3_component_group_am_gm_bound` | 2026-12-08 | `283ebb1ffe1e` | B | AM–GM product bound $\prod v_i \le (S/k)^k$ (`Satz BP3-1(3)`) |
| `bp3_projector_saturation_and_annihilator` | 2026-12-08 | `e70c70684cfb` | B | Abstract projector divisibility $r_{\mathrm{new}} \mid M_0$ (`Satz BP3-2/3`) |
| `bp1_cylindrical_slope_and_hyperplane_trap` | 2026-12-08 | `ee090cf33d97` | A | Cylinder slope cap, Ridout–Roth cancellation, $F_0$ trap (`NG-M17`) |
| `route_r_mod3_sign_and_neumann_setzer_iso` | 2026-12-08 | `143f1f3ec1fe` | B | Mod-3 sign splitting & Neumann–Setzer $\mathbb{F}_t$-isomorphism (`NG-M14`) |

### 2. Spur B Suite (`spur_b_20261208/`, includes Gate 5 `leanchecker` replay PASS)
- `SpurBSpec.lean` — SHA-256: `f49064fb6ffd86d6a28b05280ad0b3c3e51f207f11e82ea52e0f66d1742a478e`
- `SpurBProof.lean` — SHA-256: `e6fa84e40cf2428a6d881f27685f7cb2ae1ec89acebcba2775d49153de2b357b`

| Theorem (`ResearchProofs.Projects.Abc.*`) | Date | Cert SHA-256 (prefix) | Capsule | Scope Summary |
|---|---|---|---|---|
| `bp3_ideal_intersection_sandwich_and_filtration` | 2026-12-08 | `a255cd4400fc` | B | $\operatorname{lcm}(c_1,c_2) \mid r \mid c_1 c_2$ & $\ell$-valuation filtration (`Satz BP3-2'`) |
| `bp3_covolume_projection_and_siegel_circularity` | 2026-12-08 | `7c846921d733` | B | Pythagoras, covolume quotient cancellation (`NG-M19a`), split-prime GCD trap (`NG-M19b`) |
| `bp1_s3_diagonal_unit_and_buium_obstruction` | 2026-12-08 | `b76f760c699e` | A | $S_3$-diagonal unit law, $|D_\gamma| < c_1 c_2$, binary specialization, Fermat quotient (`NG-M20`) |

### 3. NoGoCores Suite (`nogo_cores_20261208/`, includes Gate 5 `leanchecker` replay PASS)
- `Spec.lean` — SHA-256: `3dbec684d01b93f06dee78c8c33a7e7b8b2aea02b4ba7da5e5a38f9132dd4953`
- `Proof.lean` — SHA-256: `6f3d4179efd59ad359ad2e20d4fc2edc046db0feffdedd8c0741ff33ac403aec`

| Theorem (`ResearchProofs.Projects.NoGoCores.*`) | Date | Cert SHA-256 (prefix) | Capsule | Scope Summary |
|---|---|---|---|---|
| `k1_frey_mod3_trace_zero_and_twotorsion_mod4` | 2026-12-08 | `eb13d7fa2501` | B | Frey small-trace laws $a_2 = \varepsilon_8(P)$, $a_3 = 0$, $4 \mid \#E(\mathbb{F}_t)$ (`Satz K1-1`) |
| `k2_kummer_galois_schur_orthogonality` | 2026-12-08 | `b50bdcb8eb16` | A | Kummer fiber-trace vanishing, prime-exponent annihilators, $\langle x_1,x_2\rangle_{\mathrm{NT}}=0$ (`NG-M13`) |

---

### 4. Foundations Suite (`foundation_20261207/`, 8 Theorem Certificates + 1 Smoke-Test Certificate)

The following cold-verified Foundation certificates (`foundation_20261207/`) share frozen specification `Spec.lean` (SHA-256 `4c004bd8b109c3ff97f0861dedaa1738e6702cb4fbd994cd3a2543fbcb280745`, verified in Gate 4) and proof module `Proof.lean` (SHA-256 `5d10aa387d4467833b37fdc8149662528b16234b0351e9c74efed3c1babbf306`, verified in Gate 2). Both `.lean` files are archived byte-identically without editing internal claim-anchor docstring tags (`#FH100-*`) so their cryptographic SHA-256 digests match the cold 5-gate certificates verbatim (no `BEWEISNOTIZ*.md` files are tracked, per Policy P-007):

| Theorem (`ResearchProofs.Projects.Abc.*`) | Date | Cert SHA-256 (prefix) | Capsule | Scope Summary |
|---|---|---|---|---|
| `fh100_typeII_even_no_solution` | 2026-12-07 | `3fb9b9ac49aa` | B | Type-II even-exponent exclusion over $\mathbb{N}$ (`FH100`) |
| `fh100_typeII_even_primes` | 2026-12-07 | `96a9f93c9f7a` | B | Type-II closure for distinct odd primes, $s=2k$ |
| `fh100_square_plus_16_even_power` | 2026-12-07 | `5cb1c8892264` | B | $X^2 + 16 = Y^{2k} \iff (k,X,Y)=(1,3,5)$ |
| `universal_eta_majorant_bound` | 2026-12-07 | `5830169cdfef` | Atlas | Partial eta majorant bound $\le 49/10000 < 0.005$ |
| `dedekind_eta_fundamental_domain_bound` | 2026-12-07 | `6ba78294b821` | Atlas | $\|\eta(\tau)\|^{24} < 0.005$ on fundamental domain |
| `wurzelzug_local_step_and_split` | 2026-12-07 | `7f0eae5538ea` | A | Local root-tower valuation balance & $S_3$ complement (`NG-M07`) |
| `wronskian_three_way_envelope` | 2026-12-07 | `f27cb0977851` | A | Unconditional three-way Wronskian upper envelope (`NG-M08`) |
| `wronskian_real_lp_min_and_g4` | 2026-12-07 | `1f59cbe72b88` | A | Exact real LP minimum $c|w|/(R S_{\mathrm{eff}})$ & $G_4$ bound |

---

### 5. IUT Gap Series Obstruction Suite (`iut_gap_series_20261208/`, includes Gate 5 `leanchecker` replay PASS)
- `Spec.lean` — SHA-256: `43cbcef426e377d9139db129b9a3471f5880c41aa551a7e7376abe65bb9d7e0d`
- `Proof.lean` — SHA-256: `47358b6eb35f964d314a18d0aa4b46350ba3c49962de9bfcced5a28f88fed836`
- Companion preprint: *Machine-Checked Obstructions to the Corollary 3.12 Numerical Bridge in Lean 4* (Zenodo Record `24985036`, DOI `10.5281/zenodo.24985036`, Concept DOI `10.5281/zenodo.24985035`)

| Theorem (`ResearchProofs.Projects.IutGapSeries.*`) | Date | Cert SHA-256 | Capsule | Scope Summary |
|---|---|---|---|---|
| `iut_gap1_multiradial_gauge_unprovability_and_invariant_mean` | 2026-12-08 | `6ce61d4bc3955f85b44214c97e992c08b5bc9bf533f7fa75c8bb242d45905ce4` | Gap Lean (10.5281/zenodo.24985036) | Unique transitive-invariant mean, centering vs. raw non-invariance, weighted non-descent, coupled multiradial gauge unprovability (`IUT-G1`) |
| `iut_gap2_product_formula_weight_rigidity_rat_and_abstract` | 2026-12-08 | `3abe2628c1d532dd786f0ab3622f48ea9c93b157c91bed4201e4bab0a97ed821` | Gap Lean (10.5281/zenodo.24985036) | Classical product formula & exact All-Place Weight Rigidity equivalence over $\mathbb{Q}^\times$, plus Artin–Whaples 2-place separation (`IUT-G2`) |
| `iut_gap3_part1_theta_torsion_l5_counterexample_and_scaling` | 2026-12-08 | `e76f92d90715b92cadd9a5e4ed977b5f282a125b65e3eb872206bf1696b4618d` | Gap Lean (10.5281/zenodo.24985036) | Cyclotomic factorization over $\mathbb{C}$, $v_q \ge 1$ negativity, ramified $(l,v_q)=(5,1/8)$ witness, exact finite-$l$ scaling (`IUT-G3`) |
| `iut_gap4_rank_one_secular_kernel_and_sign_indeterminacy` | 2026-12-08 | `c6ea6336f9eef1d6457773e5bc6b163600d927732cf5decf14352f5efe26a82d` | Gap Lean (10.5281/zenodo.24985036) | Rank-1 secular kernel $\ker(T_0 + c|\hat{q}\rangle\langle\hat{q}|)=\mathbb{R}\mathbf{1}$, $c=-1$ breakdown, $T_0$ vs. $-T_0$ sign flip (`IUT-G4`) |
