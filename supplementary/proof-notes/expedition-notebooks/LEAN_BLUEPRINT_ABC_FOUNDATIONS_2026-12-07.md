# LEAN-BLUEPRINT — `abc` Fundament-Bausteine (`FH100`, Dedekind-Eta-Bound, Wurzelzug, Wronskian-LP)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Companion Atlas Concept DOI: `10.5281/zenodo.21916900` (v2.1 Record `24978074`)
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Stand:** 2026-12-07 (Revision v2 nach Cross-Provider-Spec-Review Runde 1 durch `automated-audit`)
**Quellprojekt (`<research-root>`):** `workspace/<research-root>/.LAB/.HCT/abc`
**Quellanker:** `ABC_EXPEDITION_PROOFNOTE_12_EISENSTEIN_NORM_ARITHMETIC.md` (`FH100_TYP_II_ABSCHLUSS_20261129`, `FH100-TYPEII-CLOSURE`, `FH100-B02-ODD-CORE`), `PAPER_A__abc_landscape/abc_landscape_EN.tex` (Theorem 2.2 `thm:eta_bound`), `_proof-notes/abc_quadratgewichte_2026-12-05/{ZAHLKOERPER,ZWEITER_SCHRITT}.md`, `_proof-notes/abc_kubikrestklassen_2026-12-03/GEWICHTSNORM.md`, `_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/LASTPROBE_G4.md`
**Zielmodul (local compute server):** `<lean-verify-pipeline>/research-proofs/ResearchProofs/Projects/Abc/`

---

## 1. Zielsätze & gewählte Darstellung

1. **`fh100_typeII_even_no_solution` & `fh100_typeII_even_primes` (`FH100` Typ-II-Ausschluss für gerade Exponenten):**
   - *Informeller Satz (`ABC_EXPEDITION_PROOFNOTE_12_EISENSTEIN_NORM_ARITHMETIC.md#FH100-TYPEII-CLOSURE` & `FH100_LTE_TYP_II_UND_REIN_UNGERADER_REST_REVIEWED.md` §4.1):* Für verschiedene ungerade Primzahlen $p, q$ und ganze $r \ge 2$, $s = 2k \ge 2$ besitzt $|q^s - 16p^r| = 1$ keine Lösung (`fh100_typeII_even_no_solution` beweist das stärkere Hilfslemma für beliebige ungerade $q \in \mathbb{N}$; `fh100_typeII_even_primes` spezialisiert auf den wörtlichen Primzahlvertrag).
   - *Darstellung in Lean 4:* Über `ℕ` ohne trunkierende Subtraktion als `q ^ (2 * k) + 1 ≠ 16 * p ^ r ∧ q ^ (2 * k) ≠ 16 * p ^ r + 1`.
2. **`fh100_square_plus_16_even_power` (Elementare gerade Quadrat-Klassifikation $X^2 + 16 = Y^{2k}$):**
   - *Informeller Satz (Faktorenpaar-Zerlegung $(Y^k - X)(Y^k + X) = 16$ zur Isolierung von $(9, 16, 25)$ in `ABC_EXPEDITION_PROOFNOTE_12_EISENSTEIN_NORM_ARITHMETIC.md#FH100-B02-ODD-CORE`; Abgrenzung: `FH100-TYPEI-SQUARE` behandelt separat ungerade Exponenten $n \ge 3$):* Für $X, Y \ge 1$ und $k \ge 1$ gilt $X^2 + 16 = Y^{2k} \iff k = 1 \land X = 3 \land Y = 5$.
3. **`universal_eta_majorant_bound` & `dedekind_eta_fundamental_domain_bound` (`PAPER_A__abc_landscape` Theorem 2.2 `thm:eta_bound`):**
   - *Informeller Satz (`abc_landscape_EN.tex` Zeilen 242–264):* Für jedes komplexe $\tau \in \mathbb{C}$ im `SL₂(ℤ)`-Fundamentalbereich ($\operatorname{Im}\tau \ge \sqrt{3}/2$) gilt $|\eta(\tau)|^{24} \le e^{-\pi\sqrt{3}}\prod_{n=1}^{\infty}(1 + e^{-\pi n\sqrt{3}})^{24} < 0{,}005$.
   - *Darstellung in Lean 4:*
     - `universal_eta_majorant_bound`: Gleichmäßige Schranke `etaMajorantPartial y N ≤ 49 / 10000 < 5 / 1000` für alle $N \in \mathbb{N}$ und $y \ge \sqrt{3}/2$.
     - `dedekind_eta_fundamental_domain_bound`: Direkter Satz über Mathlibs komplexe Dedekind-Eta-Funktion `ModularForm.eta τ` (`Mathlib.NumberTheory.ModularForms.DedekindEta`): Beweist für alle $\tau \in \mathbb{C}$ mit $\sqrt{3}/2 \le \operatorname{Im}\tau$ die echte Konvergenz (`Multipliable`) des unendlichen Randprodukts sowie die vollständige Ungleichungskette `‖ModularForm.eta τ‖ ^ 24 ≤ etaMajorant (√3 / 2) ≤ 49 / 10000 < 5 / 1000`.
4. **`wurzelzug_local_step_and_split` (Lokale Wurzelzug-Bewertungsbilanz & $S_3$-Komplementspaltung):**
   - *Informeller Satz (`ZAHLKOERPER.md` `ABC-QG-FELD` & `ZWEITER_SCHRITT.md` `ABC-QG-KETTE`):* Lokale Identität $v - 2\lfloor(v-1)/2\rfloor \in \{1,2\}$ nach Parität von $v > 0$ sowie exakte Additivität `jWeight vs + jWeight v1s = jWeight (vs + v1s)` unter der nichtarchimedischen Dreiecksbedingung zu $s + (1-s) = 1$.
5. **`wronskian_three_way_envelope` & `wronskian_real_lp_min_and_g4` (`GEWICHTSNORM.md` Gl. 7–24 & `LASTPROBE_G4.md` Block W1):**
   - *Informeller Satz:*
     - `wronskian_three_way_envelope`: Unbedingte dreifache obere Wronskian-Hülle `|W| ≤ min(H ab (Sa+Sb), H ac (Sa+Sc), H bc (Sb+Sc))` unter $a+b=c$ und Additivität $a u_a + b u_b = c u_c$ (ohne untere Schwelle an $|W|$ und ohne Summenschranke $S$).
     - `wronskian_real_lp_min_and_g4`: Mit der exakten effektiven Konstante `wronskianEffWeight a b c Sa Sb Sc = min(Sa+Sb, (c/b)(Sa+Sc), (c/a)(Sb+Sc)) > 0` aus `GEWICHTSNORM.md` Gl. (7) gilt für jedes normierte Wronskian-Niveau $w \in \mathbb{R}$: (1) jede zulässige Belegung erfüllt $c|w|/(R S_{\mathrm{eff}}) \le H$, (2) bei $H_0 = c|w|/(R S_{\mathrm{eff}})$ existiert tatsächlich ein reelles Tripel $(u_a, u_b, u_c)$, das alle Schranken, die Additivität und $W = w \cdot abc/R$ exakt annimmt, und (3) für $|w| \ge 1$ und $S_a + S_b + S_c \le S$ folgt die `G4`-Spezialisierung $c/(RS) \le H$.

- **Spec-Datei:** `Spec.lean` (`9.263 Bytes`) · **Eingefrorener SHA-256 (nach Spec-Review Runde 2):** `4c004bd8b109c3ff97f0861dedaa1738e6702cb4fbd994cd3a2543fbcb280745`
- **Cross-Provider-Spec-Reviewer:** `automated-audit` (`external-provider` / automated-audit, gegen Autor `independent-review-pass` / `external-provider`) · **Review-Verdikt:** Runde 1 `FAIL` (`01a2507a-a595-7b41-9055-de36700965f1`, 3 präzise Befunde behoben in v2); Runde 2 **`PASS — Spec-Freeze freigegeben`** (`01a2508d-23ed-7a72-83a6-d6a44f8f8a98`, `LEAN_SPEC_REVIEW_AUDIT_2026-12-07.md`)

---

## 2. Abhängigkeitsgraph (Bottom-up)

| Knoten | Lean-Bezeichner | Art | Quellanker | Abhängigkeiten | Status |
|---|---|---|---|---|---|
| D1 | `etaMajorantPartial` | `def` | `abc_landscape_EN.tex#thm:eta_bound` | `Real.exp`, `Real.pi` | geplant |
| D1b | `etaMajorant` | `def` | `abc_landscape_EN.tex#thm:eta_bound` | `∏'`, `Real.exp`, `Real.pi` | geplant |
| D2 | `jWeight` | `def` | `ZAHLKOERPER.md`, `ZweiterSchritt.gp` | `Int.toNat` | geplant |
| D3 | `wronskianEffWeight` | `def` | `GEWICHTSNORM.md` Gl. (7) | `min` | geplant |
| T1 | `fh100_typeII_even_no_solution` | `theorem` | `ABC_EXPEDITION_PROOFNOTE_12_EISENSTEIN_NORM_ARITHMETIC.md#FH100-TYPEII-CLOSURE` | `Nat.Prime`, mod-4 & ggT-Zerlegung | geplant |
| T1b | `fh100_typeII_even_primes` | `theorem` | `ABC_EXPEDITION_PROOFNOTE_12_EISENSTEIN_NORM_ARITHMETIC.md#FH100-TYPEII-CLOSURE` | T1 | geplant |
| T2 | `fh100_square_plus_16_even_power` | `theorem` | `ABC_EXPEDITION_PROOFNOTE_12_EISENSTEIN_NORM_ARITHMETIC.md#FH100-B02-ODD-CORE` | Faktorpaar $(Y^k-X)(Y^k+X)=16$ | geplant |
| T3 | `universal_eta_majorant_bound` | `theorem` | `abc_landscape_EN.tex#thm:eta_bound` | D1, `Real.add_one_le_exp`, `Real.sum_le_exp_of_nonneg` | geplant |
| T3b | `dedekind_eta_fundamental_domain_bound` | `theorem` | `abc_landscape_EN.tex#thm:eta_bound` | D1b, T3, `ModularForm.eta`, `HasProd` | geplant |
| T4 | `wurzelzug_local_step_and_split` | `theorem` | `ZAHLKOERPER.md`, `ZWEITER_SCHRITT.md` | D2, `omega` | geplant |
| T5 | `wronskian_three_way_envelope` | `theorem` | `GEWICHTSNORM.md` Zeilen 18–23 | `abs_sub`, `abs_add`, `nlinarith` | geplant |
| T5b | `wronskian_real_lp_min_and_g4` | `theorem` | `GEWICHTSNORM.md` Gl. 7–24, `LASTPROBE_G4.md` | D3, T5, 1D-Helly-Intervallschnitt | geplant |

---

## 3. Bekannte Mathlib4-Bausteine

- `ModularForm.eta`, `ModularForm.multipliable_one_sub_pow` (`Mathlib.NumberTheory.ModularForms.DedekindEta`) — für die komplexe Dedekind-Eta-Funktion auf der oberen Halbebene
- `multipliable_one_add_of_summable`, `HasProd.tendsto_prod_nat`, `Multipliable.tprod_pow` — für die unendliche reelle und komplexe Produktkonvergenz
- `Real.add_one_le_exp`, `Real.sum_le_exp_of_nonneg`, `Real.pi_gt_d4` — für die analytische Schranke $\le 49/10000 < 0{,}005$

---

## 4. Kalte Endabnahme (Phase 3–4 abgeschlossen am 2026-12-07)

- **Verifier-Befehl:** `verify_lean_proof.py --module ResearchProofs.Projects.Abc.Proof --theorem ResearchProofs.Projects.Abc.<Theorem> --project abc --spec ResearchProofs/Projects/Abc/Spec.lean --expected-spec-sha256 4c004bd8b109c3ff97f0861dedaa1738e6702cb4fbd994cd3a2543fbcb280745`
- **Lean-Toolchain & Mathlib:** `leanprover/lean4:v4.36.0` · `shared-mathlib4` Commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`
- **Proof-Modul-SHA-256 (`Proof.lean`, 0 `sorry`, 0 `admit`, 0 eigene `axiom`s):** `5d10aa387d4467833b37fdc8149662528b16234b0351e9c74efed3c1babbf306`
- **Kalt geprüfte 5-Gate-Zertifikate (`8/8 PASS` in `<lean-verify-pipeline>/certificates/`):**
  1. `abc_ResearchProofs.Projects.Abc.fh100_typeII_even_no_solution_2026-12-07.cert.json` (`SHA-256: 3fb9b9ac49aad14c3399cf62657229cc82bcaf2a6e68b2e9b59d24288d7ff285`)
  2. `abc_ResearchProofs.Projects.Abc.fh100_typeII_even_primes_2026-12-07.cert.json` (`SHA-256: 96a9f93c9f7a9a27c00989800f3f0ca1f148e11d6ae188ad1cb4fc71c0e50a26`)
  3. `abc_ResearchProofs.Projects.Abc.fh100_square_plus_16_even_power_2026-12-07.cert.json` (`SHA-256: 5cb1c88922645d83ed2b6b98e64d0e2ad869172ab88c0b8a8ce2a14e860ace44`)
  4. `abc_ResearchProofs.Projects.Abc.universal_eta_majorant_bound_2026-12-07.cert.json` (`SHA-256: 5830169cdfef355aa219a8767113e86d21d56c725df086fe8976ee6bb89f21fd`)
  5. `abc_ResearchProofs.Projects.Abc.dedekind_eta_fundamental_domain_bound_2026-12-07.cert.json` (`SHA-256: 6ba78294b8211f83b7f313150d4a71d1717cbd9847aae2d61d9d57d45570a4dd`)
  6. `abc_ResearchProofs.Projects.Abc.wurzelzug_local_step_and_split_2026-12-07.cert.json` (`SHA-256: 7f0eae5538eae0a884f78a2124b0c9a1d0447956c0f8de47abaebe57279b42d7`, konstruktiv: nur `propext, Quot.sound`)
  7. `abc_ResearchProofs.Projects.Abc.wronskian_three_way_envelope_2026-12-07.cert.json` (`SHA-256: f27cb0977851660b12e8f0519c79c3c86d736875940e3b78e61ebbb0af1677f2`)
  8. `abc_ResearchProofs.Projects.Abc.wronskian_real_lp_min_and_g4_2026-12-07.cert.json` (`SHA-256: 1f59cbe72b881e198c35001517e7442d0ffc47c0f5ffd64cee48372b6a8d30d1`)
- **Axiome:** ausschließlich Standard-Kernel-Axiome `propext, Classical.choice, Quot.sound` (`0` `sorryAx`, `0` `Lean.ofReduceBool`)
- **Rückspiegelung:** `VERIFIKATIONS-REGISTER.md` [x] · `ABC_EXPEDITION_PROOFNOTE_12_EISENSTEIN_NORM_ARITHMETIC.md` [x] · `_claims/abc_konsolidierung_gates_20261207.json` [x]
