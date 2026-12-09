# LEAN-BLUEPRINT — `abc` Algebraische & Analytische Goal-Kernlemmata vom 2026-12-08 (`BP-2` ARR-Inversion, `BP-3'` Sättigung & Annihilator, `BP-1` Zwei-Hörner-Kern, `Route R` / `NG-M14`)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Companion Atlas Concept DOI: `10.5281/zenodo.21916900` (v2.1 Record `24978074`)
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Stand:** 2026-12-08 (Eingefrorene Endfassung nach Cross-Provider-Spec-Review Runde 3 **`PASS — Spec-Freeze freigegeben`** durch `independent-review-pass` `01a25343` & Verifier-Verdikt `5/5 PASS`, Gates 1–4 ausgeführt, optionales Gate-5-`lean4checker`-Replay `not_installed_stage3`)
**Quellprojekt (`.RESEARCH`):** `workspace/.TOPICS/.RESEARCH/.LAB/.HCT/abc`
**Quellanker:**
- `_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/STUFENPRUEFUNG_BP3_BP2_2026-12-08.md` (Satz BP2-1 (4) `NG-M15`, Satz BP3-1 (3))
- `_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/GATE_K1_S2_NEUMANN_SETZER_BARRIERE_2026-12-07.md` (§2 Satz K1-S2-1 (3) `NG-M14`)
- `_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/GOAL_DREI_FRONTEN_BP3_BP1_R_2026-12-08.md` (§2.1, §2.2 Schritt 3 / Satz BP3-2, §2.3 Schritt 1 / Satz BP3-3, §3.1 Satz BP1-1 / `NG-M17`, §4 Satz R-K1-1 (2))
- `NO-GO-REGISTER.md` (`NG-M14`, `NG-M15`, `NG-M17`, `NG-M18`)

**Zielmodul (local compute server):** `/Volumes/MODELLE/pipelines/6-lean-verify/research-proofs/ResearchProofs/Projects/Abc/{GoalSpec,GoalProof}.lean` *(das eingefrorene Bestands-`Spec.lean` vom 2026-12-07 mit SHA-256 `4c004bd8b109c3ff97f0861dedaa1738e6702cb4fbd994cd3a2543fbcb280745` bleibt unangetastet!)*
**Spec-Datei (eingefroren):** `GoalSpec.lean` (`15.604 Bytes`, UTF-8 LF) · **Eingefrorener SHA-256 (`PASS` in Runde 3):** `02e6e15b0e7d4a8aa010ab2b8ae3144af1e15843e1f765e63dabd5f9ff7a0f65`
**Cross-Provider-Spec-Reviewer:** `independent-review-pass` (`openai` / Codex, gegen Autor `gemini-4-carbon-high` / `google`; [`LEAN_SPEC_REVIEW_GOAL_CODEX_2026-12-08.md`](LEAN_SPEC_REVIEW_GOAL_CODEX_2026-12-08.md): Runde 1 `01a25323` `FAIL` $\to$ Runde 2 `01a2533c` `FAIL` [nur 2 Quellzuordnungs-Sätze] $\to$ Runde 3 `01a25343` **`PASS — Spec-Freeze freigegeben`**, `72/72` Prüfpunkte bestanden)

> **Präzise Abgrenzung (Formalisierter Kern vs. Literatur-Eingänge):** `GoalSpec.lean` formalisiert ausschließlich die abgeschlossenen algebraischen und endlich-analytischen Kernlemmata der genannten Sätze. Tiefe zahlentheoretische und arithmetisch-geometrische Literaturresultate (Arithmetischer Riemann–Roch, Agashe–Ribet–Stein, Mazur–Kenku, Carayol, Ramakrishna, Böckle–Khare–Manning, Kumar–Mondal–Ross–Xue, Ridouts Satz und Ribets Level-Lowering) werden **nicht** in Lean axiomatisiert oder beansprucht, sondern verbleiben als explizit nachgewiesene Literatur-Schritte in den Beweisnotizen.

---

## 1. Zielsätze, exakte Abgrenzung & verifizierte Nicht-Vakuitäts-Zeugen

1. **`bp2_arr_covolume_inversion` (`STUFENPRUEFUNG_BP3_BP2_2026-12-08.md` Satz BP2-1 (4), `NO-GO-REGISTER.md` `NG-M15`):**
   - *Formalisierter Kern:* Für jede natürliche Tensorpotenz $\alpha \in \mathbb{N}$ ($\alpha \ge 1$) und jedes generische Geschlecht $g \in \mathbb{N}$ ($g \ge 2$) ist der natürliche Gitterrang `arrLatticeRankNat α g = (2 * α + 1) * (g - 1)` strikt positiv mit reeller Einbettung $(2\alpha+1)(g-1)$; der kombinierte Bogomolov–ARR-Multiplikator `arrAvgRho α g` ist unabhängig von $g$, erfüllt
     $$\operatorname{arrAvgRho}(\alpha, g) = \frac{6\alpha^2 + 6\alpha + 1}{6\alpha^2 + 3\alpha} = 1 + \frac{3\alpha + 1}{6\alpha^2 + 3\alpha} > 1 \qquad (\operatorname{arrAvgRho}(1, g) = \tfrac{13}{9}),$$
     an Voisins Sekanten-Faktor gilt $\frac{2\alpha+1}{\alpha+1}\operatorname{arrAvgRho}(\alpha, g) = 2 + \frac{1}{3\alpha(\alpha+1)} > 2$, und das kombinierte führende Minkowski–ARR- / Soulé–Bogomolov-System $\{\mu \le \frac{c_{\mathrm{ARR}}}{r_\alpha} W,\; W \le M_{\mathrm{Bog}}\,\mu\}$ wird für **beliebig große** Selbstschnittwerte $W \ge 0$ simultan durch $\mu = \frac{c_{\mathrm{ARR}}}{r_\alpha} W$ erfüllt (liefert also prinzipiell keine obere Schranke für $W$).
   - *Verifizierter Zeuge:* $\alpha = 1, g = 2 \implies \operatorname{arrLatticeRankNat}(1, 2) = 3 > 0$, `arrCovolumeCoeff 1 = 13/12`, `souleBogomolovMult 1 2 = 4`, $\operatorname{arrAvgRho}(1, 2) = 13/9 > 1$, Voisin-Produkt $(3/2)\cdot(13/9) = 13/6 = 2 + 1/6 > 2$; für beliebiges $W = 90 \ge 0$ erfüllt $\mu = (13/36)\cdot 90 = 65/2$ simultan $\mu \le 65/2$ und $90 \le 4 \cdot (65/2) = 130$.

2. **`bp3_component_group_am_gm_bound` (`STUFENPRUEFUNG_BP3_BP2_2026-12-08.md` Satz BP3-1 (3)):**
   - *Formalisierter Kern:* Für jede Stellenanzahl $k \in \mathbb{N}$ ($k \ge 1$) und jedes Budget $S \ge 0$ gilt für jeden reellen Vektor $v : \operatorname{Fin} k \to \mathbb{R}$ mit $v_i \ge 0$ und $\sum_i v_i \le S$ die scharfe AM–GM-Produktschranke $\prod_i v_i \le (S/k)^k$ (mit reeller Gleichheitsannahme bei $v_i = S/k$), sowie spezialisiert auf natürliche Diskriminantenbewertungen `v_nat : Fin k → ℕ` unter $\sum_i v_{\mathrm{nat}}(i) \le 6\,\mathrm{log2\_c}$ ($\mathrm{log2\_c} \ge 0$) die Schranke $(\prod_i v_{\mathrm{nat}}(i) : \mathbb{R}) \le (6\,\mathrm{log2\_c} / k)^k$ *(der nachfolgende asymptotische Übergang $\omega(N_E) \le (1+o(1))\frac{\log R}{\log\log R} \implies c^{o(1)}$ bleibt Teil der analytischen Beweisnotiz)*.
   - *Verifizierter Zeuge:* $k = 3, S = 12$: $v = (2, 4, 6)$ ergibt $48 \le 64$; $v_0 = (4, 4, 4)$ ergibt $64 = 64$; natürlichzahlig `v_nat = (2, 3, 7)` bei `log2_c = 2` ($6\,\mathrm{log2\_c} = 12$) ergibt $42 \le 64$.

3. **`bp3_projector_saturation_and_annihilator` (`GOAL_DREI_FRONTEN_BP3_BP1_R_2026-12-08.md` §2.2 Schritt 3 & §2.3 Schritt 1):**
   - *Formalisierter Kern (abstraktes $\mathbb{Q}$-Gitter-Projektorlemma):* Auf einem $\mathbb{Q}$-Vektorraum $V$ mit Teilmengen $L_{\mathrm{new}}, L \subseteq V$ und linearen Operatoren $e, h, A : V \to_{\mathbb{Q}} V$:
     - *(1)* Teilt der minimale positive Projektor-Nenner `r_new` (`isMinProjectorModulus L_new e f₀ r_new`) jeden Eigenwert $M_0 \in \mathbb{Z}$ eines $L_{\mathrm{new}}$-erhaltenden Operators $A$ mit $A(y) = M_0 \cdot e(y)$ auf $L_{\mathrm{new}}$, sofern ein auf $L_{\mathrm{new}}$ ganzzahliges Funktional $a_1 : V \to_{\mathbb{Q}} \mathbb{Q}$ den Vektor $f_0$ durch $a_1(f_0) = 1$ normiert.
     - *(2)* Für minimale positive Projektor-Nenner `r_new` auf $L_{\mathrm{new}}$ und `m_full` auf $L$ teilt `m_full` das Produkt $\Phi_h \cdot r_{\mathrm{new}}$, sobald $h$ auf $L$ mit $e$ kommutiert, $L$ nach $L_{\mathrm{new}}$ abbildet und $h(f_0) = \Phi_h \cdot f_0$ mit $\Phi_h \in \mathbb{Z} \setminus \{0\}$ erfüllt.
     - *(3)* Entsteht $\Phi_h = u \cdot \Phi_0$ durch Herausmultiplizieren eines zu einer Primzahl $\ell$ teilerfremden Nenners $u \in \mathbb{Z}$ ($\ell \nmid u$), so folgt aus $m_{\mathrm{full}} \mid (u\Phi_0) r_{\mathrm{new}}$ für jede Primzahlpotenz $\ell^k \mid m_{\mathrm{full}}$ exakt $\ell^k \mid \Phi_0 \cdot r_{\mathrm{new}}$. *(Die Identifikation von $r_{\mathrm{new}}, m_{\mathrm{full}}$ mit $r_E^{\mathrm{new},\varepsilon}, m_E$ an $\ell \ge 5$ über Agashe–Ribet–Stein/Mazur–Kenku sowie die Konstruktion von $h \in \mathbb{T}_{\mathfrak{m}_\ell}$ über Carayol/Ramakrishna und die KMRX-Schranke für $\log |M_E|$ liegen in §§2.1–2.3 der Beweisnotiz.)*
   - *Verifizierter Zeuge (aus Spec-Review Runde 1 übernommen):* $V = \mathbb{Q}^2$, $f_0 = (1, 1)$, $e(x, y) = \frac{x+y}{2} f_0$, $a_1(x, y) = x$, $L_{\mathrm{new}} = \mathbb{Z}^2$, $L = \mathbb{Z}^2 + \mathbb{Z}\bigl(\frac{1}{5}, 0\bigr)$ (echte Gitterinklusion $L_{\mathrm{new}} \subset L$!), $A = 2 e$ ($M_0 = 2$), $h = 15\cdot\mathrm{id}$ ($\Phi_h = 15 \ne 0$). Dann sind $r_{\mathrm{new}} = 2$ ($2 \mid 2$) und $m_{\mathrm{full}} = 10$ ($10 \mid 15 \cdot 2 = 30$); für $\ell = 5, k = 1, u = 3, \Phi_0 = 5$ gilt $5 \nmid 3$, $10 \mid (3 \cdot 5)\cdot 2$, $5^1 \mid 10 \implies 5^1 \mid 5 \cdot 2 = 10$.

4. **`bp1_cylindrical_slope_and_hyperplane_trap` (`GOAL_DREI_FRONTEN_BP3_BP1_R_2026-12-08.md` §3.1 Satz BP1-1, `NO-GO-REGISTER.md` `NG-M17`):**
   - *Formalisierter algebraischer Kern:*
     - *(1)* Nichtnegative Koordinaten-Randordnungen $\alpha_0(i) + \alpha_1(i) + \alpha_\infty(i) \le d(i)$ mit $0 \le L_a(i), L_b(i) \le L_c(i)$ erfüllen $\sum_{i=1}^m (\alpha_0(i) L_a(i) + \alpha_1(i) L_b(i) + \alpha_\infty(i) L_c(i)) \le \sum_{i=1}^m d(i) L_c(i)$.
     - *(2)* Kombiniert man für $0 \le d(i), L_c(i)$, Zylinderanteil $\theta(i) \in [0, 1]$ auf disjunkten Primstellen und geteilte Ridout-Nähe $\mu_{\mathrm{sh}}(i) \le 2$ mit dem Roth-Simplex-Faktor $\frac{1-\theta(i)}{2}$, so gilt $\sum_{i=1}^m d(i)\bigl(\theta(i) + \frac{1-\theta(i)}{2}\mu_{\mathrm{sh}}(i)\bigr) L_c(i) \le \sum_{i=1}^m d(i) L_c(i)$ mit Gleichheit bei $\mu_{\mathrm{sh}}(i) = 2$.
     - *(3) & (4)* Auf $(\mathbb{P}^1_{\mathbb{Z}})^2$ hat die tautologische Form $F_0 = (c_1 X_1 - a_1 Y_1) Y_2$ quadrierte $L^2$-Norm $0^2 + c_1^2 + 0^2 + (-a_1)^2 = c_1^2 + a_1^2$, erfüllt $a_1 \mid F_0(0,1;1,1)$, $(c_1-a_1) \mid F_0(1,1;1,1)$, $c_1 \mid F_0(1,0;1,1)$ und $F_0(a_1,c_1;a_2,c_2) = 0$, während jede ganzzahlige Bilinearform $F$ mit $F(a_1,c_1;a_2,c_2) \ne 0$ und $(J_1 J_2) \mid F(a_1,c_1;a_2,c_2)$ der 4-Term-Cauchy–Schwarz-Schranke $(J_1 J_2)^2 \le (c_{00}^2 + c_{01}^2 + c_{10}^2 + c_{11}^2)(a_1^2 + c_1^2)(a_2^2 + c_2^2)$ genügt.
   - *Verifizierte Zeugen:* (1)–(2) $m = 2$, $d = (3, 3)$, $\alpha_0 = \alpha_1 = \alpha_\infty = (1, 1)$, $(L_a, L_b, L_c) = (1, 2, 3)$ je Koordinate, $\theta = (1/2, 1/2)$, $\mu_{\mathrm{sh}} = (3/2, 2)$ ergibt $12 \le 18$ sowie $3\cdot(7/8)\cdot 3 + 3\cdot 1\cdot 3 = 135/8 < 18$ und Gleichheit $18 = 18$ bei $\mu_{\mathrm{sh}} = (2, 2)$. (3)–(4) Echte $abc$-Tripel $(1, 8, 9)$ ($J_1 = 72/6 = 12$) und $(5, 27, 32)$ ($J_2 = 4320/30 = 144$): $F_0$ hat Normquadrat $81 + 1 = 82$ und Punktwert $0$; $F = 1728 X_1 X_2$ hat $F(1,9;5,32) = 8640 \ne 0$ mit $(12\cdot 144) = 1728 \mid 8640$ und $1728^2 \le 1728^2 \cdot 82 \cdot 1049$.

5. **`route_r_mod3_sign_and_neumann_setzer_iso` (`GOAL_DREI_FRONTEN_BP3_BP1_R_2026-12-08.md` §4 Satz R-K1-1 (2) & `GATE_K1_S2_NEUMANN_SETZER_BARRIERE_2026-12-07.md` §2 Satz K1-S2-1 (3), `NO-GO-REGISTER.md` `NG-M14`):**
   - *Formalisierter Kern:*
     - *(1) Satz R-K1-1 (2):* Für alle $p, q \in \mathbb{Z}$ mit $3 \nmid p, 3 \nmid q$ und ungeraden $r, s \in \mathbb{N}$ impliziert $p^r - q^s = 16$ zwingend $p \bmod 3 = 2 \land q \bmod 3 = 1$, und $q^s - p^r = 16$ impliziert $p \bmod 3 = 1 \land q \bmod 3 = 2$ *(der vorangehende modulare Ausschluss von $3 \in \{p, q\}$ für $r, s \ge 5, \gcd(rs,6)=1$ über $\dim S_2(\Gamma_0(3)) = 0$ steht in §4 Satz R-K1-1 (1))*.
     - *(2) Ungerader affiner Bijektionsschritt von Satz K1-S2-1 (3):* Für jeden ungeraden Modul $t \in \mathbb{N}$ mit $t \ge 3$ und $u, P_0 \in \mathbb{Z}$ mit $t \mid u$ sowie $t \mid (P_0 - 16)$ ist $(X, W) \mapsto (4X, 8W)$ eine Bijektion auf $(\mathbb{Z}/t\mathbb{Z})^2$, unter der die quadratisch vervollständigte Neumann–Setzer-Gleichung $W^2 = 4X^3 + u X^2 - 4X$ und die umskalierte Frey-Gleichung $(8W)^2 = 4(4X)^3 + (P_0-16)(4X)^2 - 4 P_0(4X)$ beide in `ZMod t` äquivalent zu $W^2 = 4X(X^2-1)$ sind.
   - *Verifizierte Zeugen:* (1) $(p, q, r, s) = (23, 7, 1, 1)$ ($23 - 7 = 16$, Reste $2, 1$) und $(7, 23, 1, 1)$ ($23 - 7 = 16$, Reste $1, 2$); (2) $t = 5 \ge 3$ ungerade, $u = -135$ ($u \equiv 1 \pmod 8$, $5 \mid u$, Primleiter $q = (-135)^2 + 64 = 18\,289$), $P_0 = 81$ ($P_0 \equiv 1 \pmod 8$, $5 \mid (81 - 16) = 65$): $(X, W) = (2, 2) \in (\mathbb{Z}/5\mathbb{Z})^2$ erfüllt $2^2 = 4 \equiv 4\cdot 2\cdot 3 = 24 \equiv 4 \pmod 5$ und bildet bijektiv auf $(4X, 8W) = (3, 1) \in (\mathbb{Z}/5\mathbb{Z})^2$ ab.

---

## 2. Abhängigkeitsgraph (Bottom-up)

| Knoten | Lean-Bezeichner | Art | Quellanker | Abhängigkeiten | Status |
|---|---|---|---|---|---|
| D1–D4 | `arrLatticeRankNat`, `arrCovolumeCoeff`, `souleBogomolovMult`, `arrAvgRho` | `def` | `STUFENPRUEFUNG_BP3_BP2` Satz BP2-1 (4) | `ℕ` & `ℝ` | kompiliert (`GoalProof.lean`) |
| D5–D6 | `clearsProjectorZ`, `isMinProjectorModulus` | `def` | `GOAL_DREI_FRONTEN` §2.1 | `Module ℚ V`, `→ₗ[ℚ]` | kompiliert (`GoalProof.lean`) |
| D7 | `evalBilinearP1Sq` | `def` | `GOAL_DREI_FRONTEN` §3.1 | Grundarithmetik in `ℤ` | kompiliert (`GoalProof.lean`) |
| T1 | `bp2_arr_covolume_inversion` | `theorem` | `STUFENPRUEFUNG_BP3_BP2` Satz BP2-1 (4) / `NG-M15` | D1–D4, `field_simp`, `nlinarith` | kompiliert (`0 sorry`) |
| T2 | `bp3_component_group_am_gm_bound` | `theorem` | `STUFENPRUEFUNG_BP3_BP2` Satz BP3-1 (3) | `Real.add_one_le_exp`, endliche Produktinduktion | kompiliert (`0 sorry`) |
| T3 | `bp3_projector_saturation_and_annihilator` | `theorem` | `GOAL_DREI_FRONTEN` §2.2 Schritt 3 & §2.3 Schritt 1 | D5–D6, Euklidische Division in `ℤ`, `Nat.prime_iff_prime_int` | kompiliert (`0 sorry`) |
| T4 | `bp1_cylindrical_slope_and_hyperplane_trap` | `theorem` | `GOAL_DREI_FRONTEN` §3.1 Satz BP1-1 / `NG-M17` | D7, `Finset.sum_le_sum`, Lagrange-4-Quadrate-Cauchy–Schwarz | kompiliert (`0 sorry`) |
| T5 | `route_r_mod3_sign_and_neumann_setzer_iso` | `theorem` | `GOAL_DREI_FRONTEN` §4 Satz R-K1-1 (2) & `GATE_K1_S2` §2 Satz K1-S2-1 (3) | `Int.emod`, `ZMod`, explizites Inverses von `2` mod ungeradem `t` | kalt zertifiziert (`PASS`) |

---

## 3. Kalte Endabnahme (Phase 3–4 abgeschlossen am 2026-12-08)

- **Verifier-Befehl:** `verify_lean_proof.py --module ResearchProofs.Projects.Abc.GoalProof --theorem ResearchProofs.Projects.Abc.<Theorem> --project abc --spec ResearchProofs/Projects/Abc/GoalSpec.lean --expected-spec-sha256 02e6e15b0e7d4a8aa010ab2b8ae3144af1e15843e1f765e63dabd5f9ff7a0f65`
- **Lean-Toolchain & Mathlib:** `leanprover/lean4:v4.36.0` · `shared-mathlib4` Commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`
- **Proof-Modul-SHA-256 (`GoalProof.lean`, `0` `sorry`, `0` `admit`, `0` eigene `axiom`s):** `4f80032b7a0c06f93fa927d75da6fbe0f65a728fd9844673987168f49f5c658e` *(Bestands-`Spec.lean` unverändert `4c004bd8b109c3ff97f0861dedaa1738e6702cb4fbd994cd3a2543fbcb280745`)*
- **Lokaler Read-Only-Belegspiegel im Projektbaum (byte-identisch zum local compute server):** [`lean_goal_certs_20261208/GoalSpec.lean`](lean_goal_certs_20261208/GoalSpec.lean) (`02e6e15b0e7d...`), [`lean_goal_certs_20261208/GoalProof.lean`](lean_goal_certs_20261208/GoalProof.lean) (`4f80032b7a0c...`) sowie alle 5 `.cert.json`-Verifier-Receipts unter [`lean_goal_certs_20261208/`](lean_goal_certs_20261208/).
- **Verifier-Receipts (`5/5` Theoreme mit Verifier-Verdikt `PASS`, Gates 1–4 ausgeführt, optionales Gate-5-`lean4checker`-Replay `status: not_installed_stage3`, in `/Volumes/MODELLE/pipelines/6-lean-verify/certificates/` & lokal gespiegelt in `lean_goal_certs_20261208/`):**
  1. `abc_ResearchProofs.Projects.Abc.bp2_arr_covolume_inversion_2026-12-08.cert.json` (`SHA-256: 9ccc6079e08b1d660e266df99d75da75c3789429eacbddf628c53f172036359e`)
  2. `abc_ResearchProofs.Projects.Abc.bp3_component_group_am_gm_bound_2026-12-08.cert.json` (`SHA-256: 283ebb1ffe1e5dbc4b648834757ffe5ec710dcfbd3e9ee6bcf3f667ffd45a114`)
  3. `abc_ResearchProofs.Projects.Abc.bp3_projector_saturation_and_annihilator_2026-12-08.cert.json` (`SHA-256: e70c70684cfbeb59571ef646df94313fc86a54523c72e9c02b915215b26b2f2d`)
  4. `abc_ResearchProofs.Projects.Abc.bp1_cylindrical_slope_and_hyperplane_trap_2026-12-08.cert.json` (`SHA-256: ee090cf33d97746f166c63328546adcffa40a662db625e7df006797ee07bd8e2`)
  5. `abc_ResearchProofs.Projects.Abc.route_r_mod3_sign_and_neumann_setzer_iso_2026-12-08.cert.json` (`SHA-256: 143f1f3ec1fe8a73fe94e0c5252fdb25947061a2f5397fabe02384f46710c2fd`)
- **Axiome:** ausschließlich Standard-Kernel-Axiome `propext, Classical.choice, Quot.sound` (`0` `sorryAx`, `0` `Lean.ofReduceBool`)
- **Rückspiegelung:** `VERIFIKATIONS-REGISTER.md` [x] · `ABC_EXPEDITION_PROOFNOTE_12_EISENSTEIN_NORM_ARITHMETIC.md` [x] · `_claims/abc_goal_bp3_bp1_r_20261208.json` [x]
