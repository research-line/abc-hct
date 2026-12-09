# LEAN-BLUEPRINT — Spur B (`abc`: Idealschnitt-Sandwich `Satz BP3-2'`, Euklidische Orthogonalprojektion, bedingte Kovolumen-Quotientenkürzung & Split-Prim-Falle `Satz BP3-4 / NG-M19`, Verallgemeinertes $S_3$-Diagonal-Einheitengesetz & Fermat-Differenzquotient `Satz BP1-2 / NG-M20`)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Companion Atlas Concept DOI: `10.5281/zenodo.21916900` (v2.1 Record `24978074`)
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Stand:** `2026-12-08`
**Quellprojekt (`<research-root>`):** `<research-workspace>/abc`
**Quellanker:** `ABC_EXPEDITION_PROOFNOTE_12_EISENSTEIN_NORM_ARITHMETIC.md`, `_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/SPUR_B_FUEHRERKUERZUNG_SAETTIGUNG_DIAGONALE_2026-12-08.md`, `NO-GO-REGISTER.md` (`NG-M19`, `NG-M20`), `AEQUIVALENZ-REGISTER.md`, `GLOSSAR.md`
**Zielmodul (local compute server):** `<lean-verify-pipeline>/research-proofs/ResearchProofs/Projects/Abc/SpurBSpec.lean` (Phase 1 Spec-Freeze vor Phase 2/3 Beweisabnahme in `SpurBProof.lean`)

---

## 1. Zielsätze & gewählte Darstellungen

1. **Zielsatz T1 (`bp3_ideal_intersection_sandwich_and_filtration` $\leftrightarrow$ algebraischer Kern von `Satz BP3-2'`):**
   - *Informeller Satz:* Für jeden kommutativen Ring $R$, jeden Eigenwert-Ringhomomorphismus $\pi : R \to \mathbb{Z}$ und Ideale $I_1, I_2 \triangleleft R$ mit $\pi(I_1) = c_1 \mathbb{Z}$, $\pi(I_2) = c_2 \mathbb{Z}$ und $\pi(I_1 \cap I_2) = r \mathbb{Z}$ gilt über $\mathbb{Z}$ das zweiseitige Teilbarkeitssandwich $\operatorname{lcm}(c_1, c_2) \mid r \mid c_1 c_2$; für endliche Familien $J : \operatorname{Fin} k \to \operatorname{Ideal} R$ unter surjektivem $\pi$ gilt $(\forall i, c_i \mid c_{\mathrm{old}}) \land c_{\mathrm{old}} \mid \prod_i c_i$. Daraus folgt für jede Primzahl $\ell$ und jedes Tupel von Nichtnull-Moduln (`r_full ≠ 0`, `r_new ≠ 0`, `c_old ≠ 0`, `∀ i, c i ≠ 0`, `∀ i, v_disc i ≠ 0`) mit $v_\ell(c_i) \le v_\ell(v_i)$ die Bewertungskette $0 \le v_\ell(r_{\mathrm{full}}) - v_\ell(r_{\mathrm{new}}) \le v_\ell(c_{\mathrm{old}}) \le v_\ell(\prod_i v_i)$ (samt trunkierungsfreier Additionsform und Gleichheit bei $\ell \nmid r_{\mathrm{new}}$) sowie ein Nicht-Vakuum-Zeuge in $\mathbb{Z} \times \mathbb{Z}$ (`(6,0) ⊓ (10,0) = (30,0)`). *(Externe modulare/Galois-Eingänge für $\ell \ge 5$ aus Ribet, Igusa, Nyssen–Carayol und Raynaud verbleiben als zitierte Literatursätze in §2.2.)*

2. **Zielsatz T2 (`bp3_covolume_projection_and_siegel_circularity` $\leftrightarrow$ euklidisch-algebraischer Kern von `Satz BP3-4`, `NG-M19a` & `NG-M19b`):**
   - *Informeller Satz:* (1) Für jedes $B \in \mathbb{N}$ (`euclidSqNorm` auf `Fin B → ℝ`, bei $B = 0$ leere Summe $0$) und jede **echt orthogonale** Zerlegung $v_E = v_{\parallel} + v_{\perp} \in \mathbb{R}^B$ mit $\sum_n (v_\parallel)_n (v_\perp)_n = 0$ gilt **unbedingt** (ohne Zeugen $c, r$) der Satz des Pythagoras $\|v_E\|_2^2 = \|v_\parallel\|_2^2 + \|v_\perp\|_2^2$; außerdem gelten für jeden ganzzahligen Vektor $c \in \mathbb{Z}^B$ und jedes $r \in \mathbb{N}$ mit $0 < r$ (wodurch automatisch $B \ge 1$ erzwungen wird), $\langle c, v_\parallel\rangle = 0$ und $\langle c, v_E\rangle = r$ die Projektionsgleichung $\langle c, v_\perp\rangle = r$ und die Cauchy–Schwarz-Schranke $r^2 \le \|c\|_2^2 \|v_\perp\|_2^2$ *(die modulare Gitterhypothese $B \ge B_{\mathrm{sat}}$, Existenz/Minimalität des Projektors und die Herleitung der Determinanten-Kovolumenidentität liegen in §3.1)*. (2) **Bedingte algebraische Kovolumen-Quotientenkürzung (`NG-M19a`):** Unter vorausgesetzter Positivität `0 < covol_all`, der skalaren Index-Projektionsgleichung `r_real * covol_all = norm_v_perp * covol_perp` und den Kerngleichheiten `covol_ker_perp = covol_perp`, `covol_ker_all = covol_all` kürzt sich `(covol_ker_perp / covol_ker_all) * norm_v_perp` identisch zu `r_real` (und erfüllt `r_real ≤ C_B * (covol_ker_perp / covol_ker_all) * norm_v_perp` für `1 ≤ C_B, 0 ≤ r_real`). (3) Im zerfallenen quadratischen Modellring $\mathbb{Z} \times \mathbb{Z}$ mit vorzeichenbehafteter Norm `splitQuadNorm(x,y) = x * y` haben $u_1 = (\ell, 1)$ und $u_2 = (1, \ell)$ für jedes $\ell \ge 2$ beide Norm $\ell$ (`ℓ ∣ Int.gcd`), während $u_1 + u_2 - u_1 u_2 = (1, 1)$ im Zwei-Operator-Teilring die Eins erzeugt (`NG-M19b`).

3. **Zielsatz T3 (`bp1_s3_diagonal_unit_and_buium_obstruction` $\leftrightarrow$ ganzzahliger Kern von `Satz BP1-2` & `NG-M20`):**
   - *Informeller Satz:* (1) Verallgemeinertes modulares $S_3$-Diagonal-Einheitengesetz: Für beliebige ganze Zahlen $a_1 + b_1 = c_1$, $a_2 + b_2 = c_2 \in \mathbb{Z}$ mit `IsCoprime a₂ c₂` und jede Primzahl `Prime p` mit $p \nmid a_1, b_1, c_1$ und $p \mid a_2 \lor p \mid b_2 \lor p \mid c_2$ (ohne Positivitäts- oder Primitivitätsannahme an $(a_1, b_1, c_1)$) teilt $p$ keine der sechs $S_3$-Kreuzdiagonalen. (2) Für $a_i, b_i > 0$ erfüllen alle sechs Formen strikt $|D_\gamma| < c_1 c_2$ (inkl. möglichem $D_\gamma = 0$; logarithmische projektive Weil-Näherungssummen für $D_\gamma \ne 0$ sind geometrischer Kontext in §4). (3) Jede binäre Faserspezialisierung $\sum_{j=0}^d u_j a^j c^{d-j}$ ($d \in \mathbb{N}$, $0 < a < c$) erfüllt $|\sum u_j a^j c^{d-j}| \le (\sum |u_j|) c^d$. (4) Ganzzahliger Fermat-Differenzquotient $\delta_p^{\mathrm{id}}(x) = (x - x^p)/p = -(x^p - x)/p$ (aus Joyals/Buiums $\delta$-Ring-Gleichung $\phi(x) = x^p + p\delta(x)$ bei $\phi = \operatorname{id}_{\mathbb{Z}}$, entgegengesetzt zum Vorzeichen $(x^p - \phi(x))/p$; projektive $p$-Jet-Aussagen liegen außerhalb der Signatur): Für `Nat.Prime p` gelten $p \mid (a - a^p)$, $(c - c^p) - (a - a^p) - (b - b^p) = a^p + b^p - (a+b)^p$, Nicht-Trunkierung $q^e \mid \delta_p^{\mathrm{id}}(c)$ für jedes $q \in \mathbb{N}$ mit $\gcd(q, p) = 1, e \ge 1, q^e \mid c$ (divisionsfrei und via `/ (p : ℤ)`) sowie $c^p \le 2(c^p - c)$ für $c \ge 2$.

- **Spec-Datei:** `SpurBSpec.lean` (v3, eingefroren nach 3-Runden-Review `01a253e7` $\to$ `01a253f2` $\to$ `01a253fb`) · **Eingefrorener SHA-256:** `f49064fb6ffd86d6a28b05280ad0b3c3e51f207f11e82ea52e0f66d1742a478e` (`11.843 Bytes`)
- **Beweismodul:** `SpurBProof.lean` · **SHA-256:** `e6fa84e40cf2428a6d881f27685f7cb2ae1ec89acebcba2775d49153de2b357b` (`28.509 Bytes`, `0 sorry`, `0 admit`, `0` eigene `axiom`-Deklarationen)
- **Cross-Provider-Spec-Reviewer:** `automated-audit` (`external-provider` / automated-audit CLI, `LEAN_SPEC_REVIEW_SPUR_B_AUDIT_2026-12-08.md`) · **Review-Status:** `PASS — Spec-Freeze freigegeben` (`30 / 30` Prüfpunkte in Runde 3 `01a253fb`)

---

## 2. Abhängigkeitsgraph (Bottom-up)

| Knoten | Lean-Bezeichner | Art | Quellanker | Abhängigkeiten | Status |
|---|---|---|---|---|---|
| D1 | `euclidSqNorm` | `def` | `SPUR_B_..._2026-12-08.md` §3.1 (`Fin B → ℝ`, $B \in \mathbb{N}$) | — | Spec Frozen (`f49064fb6ffd`) |
| D2 | `splitQuadNorm` | `def` | `SPUR_B_..._2026-12-08.md` §3.3 (`NG-M19b`, vorzeichenbehaftet) | — | Spec Frozen (`f49064fb6ffd`) |
| T1 | `bp3_ideal_intersection_sandwich_and_filtration` | `theorem` | `SPUR_B_..._2026-12-08.md` §2.2 (`Satz BP3-2'`) | Mathlib `Ideal.map`, `Nat.factorization` | **5-Gate PASS** (`a255cd4400fc`) |
| T2 | `bp3_covolume_projection_and_siegel_circularity` | `theorem` | `SPUR_B_..._2026-12-08.md` §§3.1–3.3 (`Satz BP3-4`, `NG-M19`) | D1, D2 | **5-Gate PASS** (`7c846921d733`) |
| T3 | `bp1_s3_diagonal_unit_and_buium_obstruction` | `theorem` | `SPUR_B_..._2026-12-08.md` §4 (`Satz BP1-2`, `NG-M20`) | Mathlib `IsCoprime`, `Prime`, `ZMod.pow_card` | **5-Gate PASS** (`b76f760c699e`) |

---

## 3. Bekannte Mathlib4-Bausteine

- `Ideal.mem_map_iff_of_surjective` / `Ideal.map_mono` — Idealschnitt-Sandwich unter Ringhomomorphismen `R →+* ℤ`.
- `Nat.factorization_mul` / `Nat.ordProj_dvd` — exakte Primfaktor-Bewertungsarithmetik auf positiven natürlichen Zahlen.
- `ZMod.pow_card` / `ZMod.intCast_zmod_eq_zero_iff_dvd` — kleiner Satz von Fermat `(p : ℤ) ∣ (a - a^p)`.

---

## 4. Kalte 5-Gate-Endabnahme (`2026-12-08`, inkl. Gate 5 `leanchecker` Kernel-Replay `enforced_active`)

- **Verifier-Befehl:** `verify_lean_proof.py --module ResearchProofs.Projects.Abc.SpurBProof --theorem <Theorem> --project abc --spec ResearchProofs/Projects/Abc/SpurBSpec.lean --expected-spec-sha256 f49064fb6ffd86d6a28b05280ad0b3c3e51f207f11e82ea52e0f66d1742a478e`
- **Lokal gespiegelte Zertifikate & Quellen (`abc/_proof-notes/lean_spur_b_certs_20261208/`):**
  - [`SpurBSpec.lean`](../../lean-certificates/spur_b_20261208/SpurBSpec.lean) — SHA-256 `f49064fb6ffd86d6a28b05280ad0b3c3e51f207f11e82ea52e0f66d1742a478e`
  - [`SpurBProof.lean`](../../lean-certificates/spur_b_20261208/SpurBProof.lean) — SHA-256 `e6fa84e40cf2428a6d881f27685f7cb2ae1ec89acebcba2775d49153de2b357b`
  - [`abc_ResearchProofs.Projects.Abc.bp3_ideal_intersection_sandwich_and_filtration_2026-12-08.cert.json`](../../lean-certificates/spur_b_20261208/abc_ResearchProofs.Projects.Abc.bp3_ideal_intersection_sandwich_and_filtration_2026-12-08.cert.json) — SHA-256 `a255cd4400fcb85faa71a61cbe7fe63acaa8b424f1424b885109946de05fdb22` (**5-Gate PASS**)
  - [`abc_ResearchProofs.Projects.Abc.bp3_covolume_projection_and_siegel_circularity_2026-12-08.cert.json`](../../lean-certificates/spur_b_20261208/abc_ResearchProofs.Projects.Abc.bp3_covolume_projection_and_siegel_circularity_2026-12-08.cert.json) — SHA-256 `7c846921d733c059279eaa1949dde1c2500682ce31c01994c5f6c1340564ab76` (**5-Gate PASS**)
  - [`abc_ResearchProofs.Projects.Abc.bp1_s3_diagonal_unit_and_buium_obstruction_2026-12-08.cert.json`](../../lean-certificates/spur_b_20261208/abc_ResearchProofs.Projects.Abc.bp1_s3_diagonal_unit_and_buium_obstruction_2026-12-08.cert.json) — SHA-256 `b76f760c699e88f28ad5fcdd5c3ba95d59b7138333ae411d55eb7c0e8b61d033` (**5-Gate PASS**)
- **Axiome:** `{propext, Classical.choice, Quot.sound}` · **Kernel-Replay:** `lake env leanchecker ResearchProofs.Projects.Abc.SpurBProof` (Exit 0)
- **Rückspiegelung:** `VERIFIKATIONS-REGISTER.md` [x] · `ABC_EXPEDITION_PROOFNOTE_12_EISENSTEIN_NORM_ARITHMETIC.md` [x] · `_claims/abc_spur_b_20261208.json` [x]
