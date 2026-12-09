# Beweisnotiz 12 · Arithmetik der Eisenstein-Norm

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Companion Atlas Concept DOI: `10.5281/zenodo.21916900` (v2.1 Record `24978074`)
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

## [G 2026-12-08 Spur-B-Abschluss & Kapsel-Ernte: Unbedingte $\ell$-Potenzsättigung (`Satz BP3-2'`), Euklidische Kovolumen-Identität (`Satz BP3-4` / `NG-M19a-b`), $S_3$-Diagonal- & Buium-No-Go (`Satz BP1-2` / `NG-M20`), 5 neue `.LEAN`-Gate-5-Zertifikate & Live-Zenodo-Releases]

MARKER: ABC-SPUR-B-BP3-BP1-20261208

1. **Satz BP3-2' (`ABC-BP3-S3-UNIVERSAL-SATURATION-20261208`, `PARTIAL_RESULT`):** Über Ribets perfekte $\mathbb{Z}$-Dualität $L \cong \operatorname{Hom}_{\mathbb{Z}}(\mathbb{T}, \mathbb{Z})$ (Ribet 1983 Thm. 2.2), die kommutativen Idealschnitt-Sandwiches $\operatorname{lcm}(c_{\mathrm{old}}(E), r_E^{\mathrm{new}}) \mid r_E \mid c_{\mathrm{old}}(E) r_E^{\mathrm{new}}$ und $\operatorname{lcm}_{p\mid N_E} c_{p\text{-old}}(E) \mid c_{\mathrm{old}}(E) \mid \prod_{p\mid N_E} c_{p\text{-old}}(E)$ sowie den Abstieg auf die reduzierte anemische Hecke-Algebra $A_{0,p}$ vom Niveau $N_E/p$ samt Igusa (1959), Nyssen (1996)/Carayol (1994) und Raynaud (1974 §2.1 & Cor. 3.3.6 bei $e = 1 < \ell - 1$ über $\mathbb{Z}_{\ell^2}$) ist für alle minimalen quadratfreien Frey-Kurven mit $E[2](\mathbb{Q}) \cong (\mathbb{Z}/2\mathbb{Z})^2$ und **alle** Primzahlen $\ell \ge 5$ (inkl. $p = \ell$) die universelle $\ell$-Potenzsättigung **$0 \le v_\ell(m_E) - v_\ell(r_E^{\mathrm{new},\varepsilon}) \le v_\ell(c_{\mathrm{old}}(E)) \le v_\ell(\Phi(E))$** ohne jede Zusatzhypothese bewiesen (`17/17` Frey-Zeugen `100 %` bestätigt).
2. **Satz BP3-4 & Zwei-Teil-Barriere `NG-M19a` / `NG-M19b` (`ABC-BP3-S4-COVOLUME-NORMTRAP-20261208`, `PARTIAL_RESULT`):** Für alle $B \ge B_{\mathrm{sat}}(N_E, \varepsilon)$ gilt exakt $r_E^{\mathrm{new},\varepsilon} = \|\Phi_B(f_E)^\perp\|_2 \cdot \operatorname{covol}(\Phi_B(L_\perp^{\mathrm{new},\varepsilon})) / \operatorname{covol}(\Phi_B(L^{\mathrm{new},\varepsilon}))$ (`14/14` Zweiprim-Frey-Kurven $N_E \in [33, 2\,537]$ bis $d_\varepsilon = 61$ über exakte Bareiss-Gram-Determinanten mit 80-Stellen-Relativfehler `4,59e-80` bestätigt; monogene Einzeloperator-Inflation bis $10^{4{,}6926}$ bei $N_E = 2\,513$). Im linearen Siegel-Kern $K_\perp$ kürzt das Kovolumenverhältnis über $K_{\mathrm{all}}$ identisch zu $r_E^{\mathrm{new},\varepsilon}$ (`NG-M19a`), und skalare Resultanten-GCDs $G_k(E)$ unterliegen der Split-Prim-Normfalle (`NG-M19b` / `NG-C08`: $N_E = 1\,457 = 31 \cdot 47$ hat $G_{25}(E) = 640 = 4 \cdot 160$ vs. $r_E(\mathbb{Z}[T_2, T_3, T_5]) = 160 = r_E^{\mathrm{new},\varepsilon}$).
3. **Satz BP1-2 / Barriere `NG-M20` (`ABC-BP1-S2-S3-DIAGONAL-BUIUM-NOGO-20261208`, `PARTIAL_RESULT`):** Für jede disjunkte Primzahl $p \in S_2 \setminus S_1$ sind alle sechs $S_3$-Möbius-Kreuzdiagonalformen $D_\gamma$ $p$-adische Einheiten (`0 / 6.006` Treffer über alle `469` Top-40-Korpuspaare, $0 < |D_\gamma| < c_1 c_2$ überall); allgemeine Faserspezialisierungen $\sum_{j=0}^d u_j a^j c^{d-j}$ bezahlen Überschuss über $c^d$ mit $\sum |u_j|$, und $\delta_p^{\mathrm{id}}(x) = (x - x^p)/p$ lässt alle $q^e \mid c$ ($q \ne p$) ungekürzt bei archimedischer Grad-$p$-Explosion $|\delta_p^{\mathrm{id}}(c)|_\infty \ge c^p / (2p)$.
4. **Kalte 5-Gate-Lean-4-Härtung inkl. aktivem Gate-5-`leanchecker`-Replay (`18 + 1 = 19` `abc`-Zertifikate `PASS`) & Live-Zenodo-Ernte:**
   - Spur B (`SpurBSpec.lean` `f49064fb6ffd`, `SpurBProof.lean` `e6fa84e40cf2`): `bp3_ideal_intersection_sandwich_and_filtration` (`a255cd4400fc`), `bp3_covolume_projection_and_siegel_circularity` (`7c846921d733`), `bp1_s3_diagonal_unit_and_buium_obstruction` (`b76f760c699e`); Stage-1-Kerne (`NoGoCores`, `Spec.lean` `3dbec684d01b`, `Proof.lean` `6f3d4179efd5`): `k1_frey_mod3_trace_zero_and_twotorsion_mod4` (`eb13d7fa2501`), `k2_kummer_galois_schur_orthogonality` (`b50bdcb8eb16`).
   - Live auf Zenodo verifiziert: `PP__K2_Bridge_Obligations` v0.1 (`10.5281/zenodo.24973342`, Record `24973343`), `PP__Wronskian_Multipoint_NoGo` v0.1 (`10.5281/zenodo.24973378`, Record `24973379`, Familie-W-Hold aufgehoben), `PP__Frey_Sector_Saturation_RouteR` v0.1 (`10.5281/zenodo.24973399`, Record `24973400`).
   [Spur-B-Beweisnotiz](_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/SPUR_B_FUEHRERKUERZUNG_SAETTIGUNG_DIAGONALE_2026-12-08.md) · [Mac-Beleg JSON](_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/MAC_SPUR_B_BP3_BP1_20261208.json) · [Lean-Blueprint Spur B](_proof-notes/LEAN_BLUEPRINT_ABC_SPUR_B_2026-12-08.md) · [Routen-Ledger](_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/ROUTE_UPDATE_SPUR_B_2026-12-08.md)


## [G 2026-12-08 Drei-Fronten-Ergebnisse (`/goal`): Satz BP3-2 ($\ell$-Potenzsättigung), Satz BP3-3 (KMRX–Pasten-Sektorschranke & `NG-M18`), Satz BP1-1 (`NG-M17`), Satz R-K1-1 ($p \le 2\,000$) & 5 kalte `.LEAN`-Zertifikate]

MARKER: ABC-GOAL-BP3-BP1-R-20261208

1. **Satz BP3-3 / `NG-M18` & Satz BP3-2 (`ABC-BP3-S2-SATURATION-KMRX-20261208`, `PARTIAL_RESULT`):** Über **Kumar–Mondal–Ross–Xue (`arXiv:2609.17806v1` Thm. 1.2, Cor. 2.2 & 2.7)** und **Pasten (`arXiv:2609.17390v1` §3)** gilt für quadratfreies $N_E$ Petersson-frei **$\log r_E^{\mathrm{new},\varepsilon} \ll \frac{N_E}{2^{\omega(N_E)}} + N_E^{1/2+o(1)}$** (`= o(N_E)` für $\omega(N_E)\to\infty$; bei beschränktem $\omega(N_E)$ liefert diese Abschätzung $O(N_E)$, `NG-M18`). Für $\ell \ge 5$ gilt allgemein $v_\ell(r_E^{\mathrm{new},\varepsilon}) \le v_\ell(m_E)$ sowie die bedingte Projektorsättigung unter Altform-Annihilator; auf allen `17/17` ausgewerteten Frey-Kurven (inkl. $N \in \{345, 782, 1482\}$) gelten $0 \le v_\ell(m_E) - v_\ell(r_E^{\mathrm{new},\varepsilon}) \le v_\ell(\Phi(E))$ und die $\ell \nmid N_E$-Gleichheit exakt (universelle lokale/integrale BKM-Vergleiche offen).
2. **Satz BP1-1 / Barriere `NG-M17` (`ABC-BP1-S1-CYLINDER-HYPERPLANE-NOGO-20261208`, `PARTIAL_RESULT`):** Auf $(\mathbb{P}^1_{\mathbb{Z}})^m$ erfüllen gemeinsame geometrische Koordinaten-Verschwindensordnungen ($\sum_\alpha k_{i,\alpha} \le d_i$) die Gradschranke $\le \sum_i d_i \log c_i$, und im angesetzten Split-Slope-Modell bei festem Stellenbestand gilt unter Ridout (1958) $\mu_{\mathrm{sh},i} \le 2+\varepsilon$ algebraisch $\theta_i + \frac{1-\theta_i}{2}\mu_{\mathrm{sh},i} \le 1 + \frac{1-\theta_i}{2}\varepsilon$ (`469` Top-40-Paare Median `1.0000` Überschuss außerhalb $S_{\mathrm{prev}}\cap\{p>3\}$); punktgekoppelte ganzzahlige Multilinearformen $\prod_i J_i \mid F(P)$ enthalten $F_{0,1} = (c_1 X_1 - a_1 Y_1)\prod_{j\ge 2} Y_j$ ($F_{0,1}(P)=0$), während nichtverschwindende Formen $\|F\|_2 \ge 2^{-m/2}\prod_i \frac{a_i b_i}{R_i}$ erfüllen (bis `5.367,33 * R_1 R_2` im Korpus; motivierte Ausweichrichtungen: gemischte Nicht-Zylinder-Divisoren / Buium-$p$-Derivationen **`BP-1'`**).
3. **Satz R-K1-1 (`ABC-ROUTE-R-K1-CERT-2000-20261208`, `PARTIAL_RESULT`):** Auf $|p^r - q^s| = 16$ ($r, s \ge 5$, $\gcd(rs,6)=1$) besitzt $|3^r - q^s| = 16$ das ganzzahlige Minimalmodell $y^2 + xy = x^3 + \frac{15-P}{4}x^2 - Px$ ($\Delta = 3^{2r} q^{2s}$, Leiter $3q$) und scheitert unbedingt an $\dim S_2(\Gamma_0(3)) = 0$; folglich gilt $3 \nmid pq$, $p \equiv 2, q \equiv 1 \pmod 3$ für $p^r - q^s = 16$, und das `mslattice`-Modularsymbol-Zertifikat eliminiert **alle `300 / 301` ungeraden Primbasen $5 \le p \le 2\,000, p \ne 17$** in beiden Vorzeichenzweigen und gegen alle $q \ge 3$ unbedingt bis $\infty$ (`0` Überlebende für $q \le 53$, `0` Treffer über `11.236` Potenzen bis $10^{300}$).
4. **Formale Härtung in Pipeline 6 (`.LEAN`, `ABC-LEAN-GOAL-20261208`, Lean `v4.36.0`, Mathlib `fc4f59e5`, 3-stufiges Cross-Provider-Spec-Review durch `independent-review-pass` `01a25343` **`PASS`**, `GoalSpec.lean` SHA-256 `02e6e15b0e7d4a8aa010ab2b8ae3144af1e15843e1f765e63dabd5f9ff7a0f65`, `GoalProof.lean` SHA-256 `4f80032b7a0c06f93fa927d75da6fbe0f65a728fd9844673987168f49f5c658e`, `0` `sorry`, `5/5` kalte 5-Gate-Zertifikate `PASS`):**
   - `bp2_arr_covolume_inversion` (Cert-SHA256 `9ccc6079e08b`)
   - `bp3_component_group_am_gm_bound` (`283ebb1ffe1e`)
   - `bp3_projector_saturation_and_annihilator` (`e70c70684cfb`)
   - `bp1_cylindrical_slope_and_hyperplane_trap` (`ee090cf33d97`)
   - `route_r_mod3_sign_and_neumann_setzer_iso` (`143f1f3ec1fe`).
   [Drei-Fronten-Beweisnotiz](_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/GOAL_DREI_FRONTEN_BP3_BP1_R_2026-12-08.md) · [Mac-Beleg JSON](_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/MAC_GOAL_BP3_BP1_R_20261208.json) · [Lean-Blueprint](_proof-notes/LEAN_BLUEPRINT_ABC_GOAL_2026-12-08.md) · [Codex-Spec-Review](_proof-notes/LEAN_SPEC_REVIEW_GOAL_CODEX_2026-12-08.md)


## [G 2026-12-08 Entscheidung von GATE-BP2-S1 (NG-M15) & GATE-BP3-S1 (Satz BP3-1 + NG-M16 / NG-C07)]

MARKER: ABC-BP3-BP2-GATES-20261208

1. **Satz BP2-1 / Barriere `NG-M15` (`ABC-BP2-S1-HE-ARR-NOGO-20261208`, `PARTIAL_RESULT`):** Bei fester Faser und Referenzmetrik ist der definierte Donaldson–Simpson-Variationsgewinn $\mathcal{M}_{X_\sigma}([\xi]) = n\log(\frac{2e}{n}\|\xi\|_{L^2}^2) - \inf_u J_\xi(u) \ge 0$ (bei endlichem Infimum) nichtnegativ und skaleninvariant (`< 4.89e-15` Drift über $\|\xi\| \in [10^{-3}, 10^3]$ auf zwei Geschlecht-1-Modelltori; `[0.4168, 0.6794]` bei $T=1$; `433 / 1.269` Korpustripel mit $a/c \ge 0{,}05$ bis $q = 1{,}435006$; volle Arakelov-HE-Identifikation und uniforme Familienschranken offen). Im führenden ARR-/Soulé-Bogomolov-Ungleichungssystem auf $H^1(\mathcal{X},\omega^{-\alpha}) \cong H^0(\mathcal{X},\omega^{\alpha+1})^\vee$ gilt für alle $\alpha \in \mathbb{Z}_{\ge 1}, g \ge 2$ die Kovolumen-Inversion $\rho_{\mathrm{avg}}(\alpha) = \frac{6\alpha^2+6\alpha+1}{6\alpha^2+3\alpha} = 1 + \frac{3\alpha+1}{6\alpha^2+3\alpha} > 1$ (`13/9` bei $\alpha=1$; Voisin-Ausdruck $2 + \frac{1}{3\alpha(\alpha+1)} > 2$, beliebig große $W \ge 0$ zulässig).
2. **Satz BP3-1 & Barriere `NG-M16` / `NG-C07` (`ABC-BP3-S1-NEWFORM-LOCALIZATION-20261208`, `PARTIAL_RESULT`):** Für positive teilerfremde Frey-Tripel mit quadratfreiem $N_E$, voller rationaler $2$-Torsion und $R \le c^2$ liegt der Altform-Primträger für $\ell \ge 5$ in $\Phi(E) = \prod_{p\mid N_E} v_p(\Delta_{\min}(E)) \le c^{O(\log\log\log c / \log\log c)} = c^{o(1)}$, sodass jeder $\ell$-Teiler ($\ell \ge 5$) von $m_E$ außerhalb dieses Trägers eine Ko-Neuform-Kongruenz im selben Atkin–Lehner-Sektor liefert. Im ausgewiesenen Scan (`232` quadratfreie Frey-Kurven $N_E \le 1\,500$) haben `43 / 232` (`18,5 %`) Kurven einen solchen Primteiler (bis `65 = 5 * 13` bei $N = 1\,311$) und `3 / 232` erfüllen $v_\ell(m_E) = 2 > 1 = v_\ell(\Phi(E))$ ($N = 345, 782$ bei $\ell=5$; $N = 1\,482$ bei $\ell=7$), was $v_\ell(m_E) \le v_\ell(\Phi(E))$ widerlegt (`NG-M16`). [Stufenprüfung BP3 & BP2](_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/STUFENPRUEFUNG_BP3_BP2_2026-12-08.md) · [Mac-Beleg JSON](_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/MAC_BP3_BP2_STAGE1_20261208.json)


## [G 2026-12-07 Entscheidung von GATE-K1-S2: Rationaler Neumann–Setzer-Entweichsatz NG-M14 im Laurent-Fenster]

MARKER: ABC-GATE-K1-S2-NS-BARRIERE-20261207

- **Satz K1-S2-1 / No-Go `NG-M14` (`ABC-K1-S2-NEUMANN-SETZER-NOGO-20261207`, `PARTIAL_RESULT`):** Für jede endliche Primzahlmenge $\mathcal{V} = \{2,3,\dots,V\}$ ($M_{\mathcal{V}} = \prod_{3\le t\le V} t$) sind die rationalen Neumann–Setzer-Kurven $A_u: y^2 + xy = x^3 + \frac{u-1}{4}x^2 - x$ vom Primleiter $q = u^2 + 64$ ($M_{\mathcal{V}} \mid u$, $u \equiv 1 \pmod 8$) über $\mathbb{F}_t$ für alle $t \in \mathcal{V}$ isomorph zur Abstand-16-Frey-Reduktion $E_{P_0,Q_0}$ ($P_0 \equiv 1 \pmod 8, P_0 \equiv 16 \pmod{M_{\mathcal{V}}}$); damit verschwindet der gestapelte Brandt-Smith-Invariant $D_{\mathcal{V}}(q) = 0$ identisch in Charakteristik $0$ bis $V(q) \asymp \frac{1}{2}\log q$ (auf dem 174-Knoten-Brandt-Modul bei $q = 2\,089$ durch `D235 = 0` bestätigt). Auf dem expliziten Primpaar $p = 8\,224\,649\,658\,289$ ($\log p = 29{,}74$) und $q = 113\,969\,823\,192\,289$ ($\log q = 32{,}37$) überleben trotz Hinzunahme beider weggefallener Primoperatoren $B_q(p)\mp(p+1)I$ und $B_p(q)\mp(q+1)I$ simultan die teilerfremden Primteiler $\ell = 31 < \log q$ und $\ell' = 29 < \log p$. Zweiniveaus-Brandt-Smith-Kleinspurensiebe sind damit als asymptotische Schwanzmethode für $p,q\to\infty$ geschlossen (`TERMINAL_METHOD`), bleiben aber als endliches Bereichs-Zertifikat unterhalb von $M_{\mathcal{V}}^2 + 64$ voll gültig. [Beweisnotiz GATE-K1-S2](_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/GATE_K1_S2_NEUMANN_SETZER_BARRIERE_2026-12-07.md) · [Mac-Beleg JSON](_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/MAC_GATE_K1_S2_20261207.json)


## [G 2026-12-07 Entscheidung der Kombinationsrouten-Gates GATE-K1-S1 (PASS), GATE-K3-S1 (NG-M12) & GATE-K2-S1 (NG-M13)]

MARKER: ABC-KOMBINATIONSROUTEN-STAGE1-20261207

1. **Satz K1-1 & Mac-Studio-Prüfung (`ABC-K1-S1-TRACE-FILTER-20261207`, `PARTIAL_RESULT`):** Für alle teilerfremden ungeraden $P + 16 = Q$ mit $3 \nmid PQ$ erfüllt das minimale Frey-Modell $E_{P,Q}$ ($\Delta_{\min} = P^2 Q^2$, Leiter $N = pq$) automatisch $a_2 = \varepsilon_8(P) \in \{\pm 1\}$ (Eisenstein-Vernichtung für alle $\ell \ge 5$), **$a_3 = 0$ identisch** und $a_t \equiv t+1 \pmod 4$. Auf allen `302` Primniveaus $5 \le q \le 2\,003$ eliminiert $\{2,3,5,7,11,13\}$ sämtliche `9/9` Charakteristik-0-Entweichformen mit $q > 17$ (darunter `1873a` an $a_{13}=-3$ ungerade); auf allen `35` voll geprüften offenen Primniveaus $q \in [557,661] \cup [1009,1103]$ (`1.944` Systeme) überlebt kein Primteiler $\ell \ge 7$. Offen für `GATE-K1-S2` ist die asymptotische Deckelung der Maeda-Normteiler für $q \to \infty$.
2. **Satz K3-1 / No-Go `NG-M12` (`ABC-K3-S1-PETERSON-PERIOD-NOGO-20261207`, `PARTIAL_RESULT`):** Da semistabile Frey-Kurven nicht-CM sind, gilt nach Goldfeld–Hoffstein–Lieman (1994) $(\log N_E)^{-1} \ll L_{\mathrm{anal}}(1,\operatorname{Sym}^2 f_E) \ll (\log N_E)^3$ (`deg * Vol / N` gemessen in $[0{,}149047; 0{,}256381]$ über Faktor `35.840` in $\deg\varphi_E$). Normierte $\mathrm{GL}_4$-Rankin–Selberg-Konvolutionen sind daher blind gegen die reine Periodengitter-Schrumpfung $\mathrm{Vol}(\mathbb{C}/\Lambda_E) \asymp (\log c)^2/c$.
3. **Satz K2-1 / No-Go `NG-M13` (`ABC-K2-S1-KUMMER-ORTHOGONALITY-NOGO-20261207`, `PARTIAL_RESULT`):** Auf jeder festen abelschen Belyi-/Fermat-Überlagerung $\pi_n: C_n \to \mathbb{P}^1$ ($g \ge 2$) verschwindet die $F$-rationale Faserspur in $J(C_n)(F)\otimes\mathbb{Q}$, und Schur-Orthogonalität erzwingt für linear disjunkte Kummer-Körper **identisch $\langle x_1, x_2 \rangle_{\mathrm{NT}} = 0$** (`0.e-38` auf $J(C_4) \sim E_{32}^2 \times E_{64}$ zu 38 Stellen) sowie $h_D(Q_1,Q_2) = +2 > 0$. [Stufenprüfung](_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/STUFENPRUEFUNG_K1_K3_K2_STAGE1_2026-12-07.md) · [Mac-Beleg JSON](_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/MAC_K1_K3_K2_STAGE1_20261207.json) · [No-Go-Register](NO-GO-REGISTER.md)


## [G 2026-12-07 Minimalgates 2A/2B/2C, L1-Claim-Heilung & 8 kalte 5-Gate-Lean-4-Zertifikate]

MARKER: ABC-DEZ-KONSOLIDIERUNG-G4-20261207

1. **Mechanische Registerheilung & Cross-Provider-Reviews:** Doppel-ID `ABC-KO-FAMILIE` in `_claims/abc_klassenordnung_20261205.json` auf `ABC-KLO-FAMILIE` bereinigt; `30` anbieterfremde Q2-Reviews (`gemini-4-carbon-high` gegen `codex`) über 8 Dezember-Claimdateien via `claim_review_bind.py` kryptografisch gebunden; `4` neue Teilclaims (`ABC-G2A-SATURATION-20261207`, `ABC-G2B-DICHOTOMIE-20261207`, `ABC-G2C-TORUS-AEQUIVALENZ-20261207`, `ABC-LEAN-FUNDAMENT-20261207`) in `_claims/abc_konsolidierung_gates_20261207.json` verankert.
2. **Entscheidung der Minimalgates 2A, 2B und 2C (local compute server):**
   - *Gate 2A (`MAC_GATE_2A_S3_TOWER.json`, SHA-256 `c2f55df6be991a3f2fad7ab0253c396657d03a10350121008ac5450ca1731577`):* Multiplikative Sättigung und Galois-Paarbindung $s_{i+1} \leftrightarrow 1-s_{i+1}$ schließen reine $S_3^k$-Wurzelzug-Türme als `TERMINAL_METHOD` (`0 / 1.269` Korpustripel positiv ab $k=3$ ohne Grad-Ausfall; $\max \mathcal{D}_{K_2}(T_m) \to -\infty$ auf $T_m = (1, 7^{3^m}-1, 7^{3^m})$).
   - *Gate 2B (`MAC_GATE_2B_WRONSKIAN_CONIC.json`, SHA-256 `0e8f298ed981cffabbe1866dd4739d500580723a202aa8594d0a27172a4eb362`):* Scharfe Dichotomie $W_{ac}(w)-W_{ab}(w)=a\,\mathcal{E}(w)$ schließt direkte lineare/Kegelschnitt-gekoppelte Wronskian-Höhenwidersprüche als `TERMINAL_METHOD` (`2.197/2.197` innere Kegelschnitt-Kongruenzen, `1.269/1.269` triviale $\|w\|_\infty \le 2$-Zeugen bei $\mathcal{E}\ne 0$).
   - *Gate 2C (`MAC_GATE_2C_TORIC_BRANDT.json`, SHA-256 `4d8cc8e808a150202adb4ac6b68f1e588f422e0e51f7da05d47f94cba78ad623`):* Torischer Projektornenner $R_v = \delta_{pq,1}/I_v \in [\delta_{pq,1}/4, \delta_{pq,1}]$ auf `7/7` Zweiprimleitern $N \in \{33 \dots 681\}$ als `⇔ B02` erwiesen; gekoppelte Zwei-Niveaus-Brandt-Smith-Teilbarkeit $\operatorname{odd}(g_v) = e_v \mid D_{v,\sigma_v}(w)$ auf allen 14 Seiten verifiziert.
3. **Formale Härtung in Pipeline 6 (`.LEAN`, Lean `v4.36.0`, Mathlib `fc4f59e5`, 2-stufiges Cross-Provider-Spec-Review durch `independent-review-pass` `01a2508d`, eingefrorener `Spec.lean`-SHA-256 `4c004bd8b109c3ff97f0861dedaa1738e6702cb4fbd994cd3a2543fbcb280745`, `Proof.lean`-SHA-256 `5d10aa387d4467833b37fdc8149662528b16234b0351e9c74efed3c1babbf306`, `0` `sorry`, `8/8` kalte 5-Gate-Zertifikate `PASS` unter `~/pipelines/6-lean-verify/certificates/`):**
   - `fh100_typeII_even_no_solution` (Cert-SHA256 `3fb9b9ac49aa`) & `fh100_typeII_even_primes` (`96a9f93c9f7a`)
   - `fh100_square_plus_16_even_power` (`5cb1c8892264`)
   - `universal_eta_majorant_bound` (`5830169cdfef`) & `dedekind_eta_fundamental_domain_bound` über `ModularForm.eta` (`6ba78294b821`)
   - `wurzelzug_local_step_and_split` (`7f0eae5538ea`, konstruktiv nur `propext, Quot.sound`)
   - `wronskian_three_way_envelope` (`f27cb0977851`) & `wronskian_real_lp_min_and_g4` (`1f59cbe72b88`).
   [Lean-Blueprint](_proof-notes/LEAN_BLUEPRINT_ABC_FOUNDATIONS_2026-12-07.md) · [Codex-Spec-Review](_proof-notes/LEAN_SPEC_REVIEW_CODEX_2026-12-07.md) · [Gate 2A](_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/GATE_2A_WURZELZUG_TURM.md) · [Gate 2B](_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/GATE_2B_WRONSKIAN_KEGELSCHNITT.md) · [Gate 2C](_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/GATE_2C_REDUKTIONSGRAPH_OPERATOR.md)


## [P 2026-12-05 Preis des zweiten Schritts]

MARKER: ABC-QUADRATGEWICHTE-20261205

Die beiden konjugierten Wahlen verteilen den endlichen Hauptverlust am Komplement exakt. Die dritte Möglichkeit, der Kehrwert, wird durch die Polordnungen bestimmt. [Forschungsnotiz](_proof-notes/abc_quadratgewichte_2026-12-05/ZWEITER_SCHRITT.md)


## [P 2026-12-05 Wann gleiche Fehler über allen Ordnungen gleich bleiben]

MARKER: ABC-FEHLERFASERN-20261205

Die kleinstmögliche allgemeine Skalierung ist das Radikal des Gradienten-ggT. Der Preis für die Richtungen ist polylogarithmisch. [Forschungsnotiz](_proof-notes/abc_fehlerfasern_2026-12-05/FEHLERFASERN.md)


## [P 2026-12-05 Gemeinsame Herkunft der inneren Reste]

MARKER: ABC-KEGELSCHNITT-20261205

Die inneren Primgewichte erfüllen eine Kongruenz, deren Quadratwurzel aus demselben Punkt auf dem Kegelschnitt stammt. Das rechnet die beiden großen inneren Primstellen bei c=3^69 nach. [Forschungsnotiz](_proof-notes/abc_kegelschnitt_2026-12-05/RESTKLASSEN.md)


## [P 2026-12-05 Ein exakt großes ganzzahliges Minimum]

MARKER: ABC-KLASSENORDNUNG-20261205

Bei c=3^69 erkennt sowohl 139 als auch 277 den Minimalzeugen. Dessen Höhe beträgt 852 384, während die erste erlaubte Wronskianstufe im reellen Raum bei etwa 25,846 liegt. [Forschungsnotiz](_proof-notes/abc_klassenordnung_2026-12-05/GEWICHT.md)


## [P 2026-12-05 Höhere Einheitenstellen und die Masse großer Primquadrate]

MARKER: ABC-EINHEITENSTUFEN-20261205

Die höheren lokalen Fasern sind exakt beschrieben. Formel (5) lokalisiert für jedes Ausnahmetripel mit zwei kleinen Basen die notwendige Masse in zwei ausdrücklich bestimmten Primstellenmengen. [Forschungsnotiz](_proof-notes/abc_einheitenstufen_2026-12-05/GROSSE_PRIMSTELLEN.md)


## [P 2026-12-05 Höhere Einheitenkongruenzen und die Ableitung]

MARKER: ABC-KONTAKTGITTER-20261205

Der wahre Exponentenvektor erzeugt den nächsten Quotienten an allen ungeraden Primstellen. Eine CRT- und Bézout-Konstruktion hebt die markierten Reste an den ursprünglichen zahmen Stellen zur exakten Additivität. [Forschungsnotiz](_proof-notes/abc_kontaktgitter_2026-12-05/EINHEITEN.md)


## [P 2026-12-05 Kummerfasern und die ursprüngliche Ableitung]

MARKER: ABC-KUMMERFASERN-20261205

Eine feste Liste regulärer Überlagerungen verfehlt auf echten Radikaltreffern einen festen Exponenten der Höhe. Auf derselben Familie divergiert das Ursprungsminimum. [Forschungsnotiz](_proof-notes/abc_kummerfasern_2026-12-05/VERZWEIGUNG.md)


## [P 2026-12-05 Drei ganzzahlige Ableitungswerte und ihr Höhenpreis]

MARKER: ABC-DUALEFASER-20261205

Eine balancierte Rundung schließt jeden einzelnen Block ohne Wechsel der Wronskianstufe. Aus zwei Primstellen allein verschwindet die gemeinsame Information zum Teil. [Forschungsnotiz](_proof-notes/abc_dualefaser_2026-12-05/BLOCKHEBUNG.md)


## [P 2026-12-05 Rückführung mit nur einer Primkorrektur]

MARKER: ABC-TANGENTENHEBUNG-20261205

Der Quotient und die Differenz der zwei ungeraden Blockfehler bilden ein ganzzahliges Paar. Zwei unabhängige Paare liefern einen additiven Wronskian nach einer Korrektur an der 2. [Forschungsnotiz](_proof-notes/abc_tangentenhebung_2026-12-05/URSPRUNGSGEWICHTE.md)


## [P 2026-12-04 Eine quadratische Norm für beide Primgruppen]

MARKER: ABC-FEHLERABGLEICH-20261204

Die beiden Fehlerphasen haben an ihren Primteilern denselben lokalen Faktor. Für eine additive Ableitung ergibt sich daraus ein ganzzahliger Ausdruck mit der Eisensteinnorm. [Forschungsnotiz](_proof-notes/abc_fehlerabgleich_2026-12-04/NORM.md)


## [P 2026-12-04 Additive Richtung und verbleibende Gewichtskosten]

MARKER: ABC-FASERKURVEN-20261204

Bei höchstens einem echten Potenzglied ist eine kubisch erkennbare additive Richtung von minimaler euklidischer Länge erreichbar. Ihre kleinste Darstellung durch alte Primgewichte ist offen. [Forschungsnotiz](_proof-notes/abc_faserkurven_2026-12-04/POTENZTEILER.md)


## [P 2026-12-04 Normrichtungen und Zweistellenkorrektur]

MARKER: ABC-LEITERGITTER-20261204

Der Quotient eines normteilbaren Wertes durch die Ursprungsrichtung ist an jeder alten Primzahl skalar. Ist seine Norm ein Quadrat, genügen lokale Vorzeichen und zwei berechenbare ganzzahlige Korrekturen. [Forschungsnotiz](_proof-notes/abc_leitergitter_2026-12-04/VORZEICHEN.md)


## [P 2026-12-04 Primitive Rückrichtung der Kubikgleichung]

MARKER: ABC-KUBIKFASER-20261204

Die Reduktion der sechs Einheiten modulo zwei entfernt die letzte Mehrdeutigkeit der Kubikdarstellung. Jede positive primitive Lösung ergibt genau ein positives sortiertes Tripel. [Forschungsnotiz](_proof-notes/abc_kubikfaser_2026-12-04/KUBIK.md)


## [P 2026-12-04 Ganzzahliger Bildsatz für arithmetische Ableitungen]

MARKER: ABC-RICHTUNGSSUMME-20261204

Alle ganzzahligen Rückführungen einer Orientierung erzeugen genau die Ursprungsrichtungen mit einer einzigen Wronskianteilbarkeit. Die Rückrichtung folgt aus Nennerbedingungen und einem lokalen Bézoutargument. [Forschungsnotiz](_proof-notes/abc_richtungssumme_2026-12-04/INTEGRALBILD.md)


## [P 2026-12-04 Wronskian mit Korrekturterm]

MARKER: ABC-RUECKZUG-20261204

Für an Ursprung und Quadratbild additive Gewichte ist der normierte Ursprungswronskian eine explizite Linearkombination der Bildstufe und des ganzen Korrekturparameters. [Forschungsnotiz](_proof-notes/abc_rueckzug_2026-12-04/IDENTITAET.md)


## [P 2026-12-04 Vier Richtungen aus den Primfaktoren]

MARKER: ABC-GAUSSRICHTUNG-20261204

Die vier gekürzten Nenner kommen aus a,b,c,a+c. Ihr Gitter hat einen expliziten Index, und bei Primhypotenusen genügt höchstens eine Halbierung für die Ebene modulo P. [Forschungsnotiz](_proof-notes/abc_gaussrichtung_2026-12-04/VIER_RICHTUNGEN.md)


## [P 2026-12-04 Die große Hypotenusenprimstelle]

MARKER: ABC-FASERWEITE-20261204

Die ganzzahlige Projektion auf die Wronskianstufe und das Gewicht der großen Hypotenusenprimstelle ist exakt bestimmt. Ihre Relaxation liegt um höchstens die vierte Höhenwurzel mal einen logarithmischen Faktor unter dem vollen Minimum. [Forschungsnotiz](_proof-notes/abc_faserweite_2026-12-04/PROJEKTION.md)


## [P 2026-12-04 Ein Erzeuger für die kubischen Primstellen]

MARKER: ABC-TEILUNGSFASER-20261204

Auf primitiven Quadrattripeln schließt der Satz von Darmon und Merel zwei q-te Potenzen aus. Der positive Erzeuger der ganzzahligen Wronskianwerte ist an allen kubischen Primstellen q>3 eine Einheit. [Forschungsnotiz](_proof-notes/abc_teilungsfaser_2026-12-04/QUADRATE.md)


## [P 2026-12-04 Ganzzahligkeit auf einer positiven Wronskianstufe]

MARKER: ABC-TANGENTENRICHTUNG-20261204

Das Auffüllen der drei Blöcke lässt höchstens zwei gebrochene Gewichte. Für den alternativen Widerspruch mit zwei Einträgen genügt ein Nenner. [Forschungsnotiz](_proof-notes/abc_tangentenrichtung_2026-12-04/INTERVALLE.md)


## [P 2026-12-04 Ursprungsgewichte und höhere Primordnungen]

MARKER: ABC-LUCASGEWICHTE-20261204

Beim Primindex ℓ ist die einzige mögliche gemeinsame Stelle ℓ selbst, mit Bewertung eins. Die korrigierte Kongruenz legt den alten Teil des Gewichtswerts für jeden hohen Treffer fest. [Forschungsnotiz](_proof-notes/abc_lucasgewichte_2026-12-04/UEBERGANG.md)


## [P 2026-12-04 Potenzbilder und Ursprungsnorm]

MARKER: ABC-QUOTIENTENRAUM-20261204

An 1+(h^n-1)=h^n erfordert jede nichtverschwindende additive Ableitung für große n mindestens eine basisabhängige Konstante mal die Wurzel von c/R mal log n. Ein vorgeschriebener kubischer Primzeuge kann dort einen wirklichen Wronskian erkennen. [Forschungsnotiz](_proof-notes/abc_quotientenraum_2026-12-04/FESTEBASIS.md)


## [P 2026-12-04 Kubische Faktoren und kleine Primgewichte]

MARKER: ABC-KUBIKCHARAKTER-20261204

Im Gewichtswürfel genügen für exakte Additivität zwei Restbedingungen, sobald das Produkt der Moduln den größtmöglichen Fehler übersteigt. Der zweite Modul kann auf der vorbereiteten Klasse einen vorgegebenen kleinen festen Höhenexponenten haben. [Forschungsnotiz](_proof-notes/abc_kubikcharakter_2026-12-04/MODULTEST.md)


## [P 2026-12-04 Kleine Ableitungen am Ausgangstripel]

MARKER: ABC-QUELLABLEITUNG-20261204

Auf fortsetzbaren Gewichten übertragen sich Additivitätsfehler und Wronskian durch explizite ganzzahlige Faktoren, auch bei nichtadditiven Zwischenvektoren. [Forschungsnotiz](_proof-notes/abc_quellableitung_2026-12-04/KETTENREGELN.md)


## [P 2026-12-04 Große Primteiler auf kubischen Bahnen]

MARKER: ABC-PRIMORDNUNGSKETTE-20261204

Der kubische Schritt faktorisiert auf einer Potenzbahn nach Kreisteilungsordnungen. Feste Bahnen liefern schließlich beliebig viele Primteiler oberhalb jedes festen Vielfachen des Höhenlogarithmus. [Forschungsnotiz](_proof-notes/abc_primordnungskette_2026-12-04/POTENZBAHN.md)


## [P 2026-12-04 Kubische Primteiler und additive Primgewichte]

MARKER: ABC-RATIONALWURZEL-20261204

Die exakte Korrektur des Additivitätsfehlers erreicht an einer einfachen lokalen Stelle die kleinste mögliche Wronskianbewertung. [Forschungsnotiz](_proof-notes/abc_rationalwurzel_2026-12-04/PRIMGEWICHTE.md)


## [P 2026-12-04 Kurze fünfte Einheitswurzeln und Normtest]

MARKER: ABC-SPURQUOTIENT-20261204

Zwei verschiedene Primzahlbasen unter derselben größeren Primzahl würden sechs verschiedene Monome in einer Gruppe mit fünf Elementen liefern. [Forschungsnotiz](_proof-notes/abc_spurquotient_2026-12-04/WURZEL.md)


## [P 2026-12-04 Ein Primfaktor im Nenner der elliptischen Verdopplung]

MARKER: ABC-PRIMNORMSPUR-20261204

Zwei aufeinanderfolgende Nenner am Punkt und am Zweiertorsionsverschobenen bestimmen den Quadratanteil der Quartik durch den Nenner des doppelten Punktes. [Forschungsnotiz](_proof-notes/abc_primnormspur_2026-12-04/NENNER.md)


## [P 2026-12-04 Quadratfreie Kofaktoren am fünften Exponenten]

MARKER: ABC-QUARTIKREST-20261204

Die Quartik ist an jeder Stelle lokal lösbar. Bereits ein Produkt von Legendre-Symbolen kann das Fehlen rationaler Punkte und eine Tate–Schafarewitsch-Klasse der Ordnung zwei belegen. [Forschungsnotiz](_proof-notes/abc_quartikrest_2026-12-04/REZIPROZITAET.md)


## [P 2026-12-04 Primzahlpotenzen und ursprüngliche Primgewichte]

MARKER: ABC-POTENZWECHSEL-20261204

Eine Kongruenz auf den Gewichten an a und c bestimmt das Wronskianniveau. Die Ergänzung auf dem quadratfreien Kofaktor hat einen exakten Intervalltest. [Forschungsnotiz](_proof-notes/abc_potenzwechsel_2026-12-04/ABLEITUNG.md)


## [P 2026-12-04 Mehrfach auftretende Primzahlen und Überträge]

MARKER: ABC-UEBERTRAGSABLEITUNG-20261204

Zwischen zwei benachbarten Basispotenzen verschwindet für kleines Restprodukt einer von zwei ganzzahligen Überträgen. Daraus folgt eine Radikalungleichung mit ausrechenbaren Konstanten. [Forschungsnotiz](_proof-notes/abc_uebertragsableitung_2026-12-04/PRIMZAHLPOTENZ.md)


## [P 2026-12-04 Primgewichte und Polynomidentitäten]

MARKER: ABC-VORZEICHENCHARAKTERE-20261204

Bei gemeinsamen Resten plus oder minus eins bestimmt die erste nichtverschwindende signierte Potenzsumme den ersten Übertrag. Für konzentrierte Primteiler einer Primzahlpotenz folgt ein Defizitausschluss. [Forschungsnotiz](_proof-notes/abc_vorzeichencharaktere_2026-12-04/POLYNOMHEBUNG.md)


## [P 2026-12-04 Kongruenz an den beiden Summanden]

MARKER: ABC-FEHLERVERTEILUNG-20261204

Auf dem pythagoreischen Bild lässt sich der multiplikative Rest der ersten Wronskianstufe mit drei rationalen Katheteneinheiten an allen Hypotenusenprimzahlen vorgeben. [Forschungsnotiz](_proof-notes/abc_fehlerverteilung_2026-12-04/WRONSKIANREST.md)


## [P 2026-12-04 Primgewichte und kubische Primteiler]

MARKER: ABC-WURZELIDEAL-20261204

Die Ordnung der Wurzelklasse steigt an einem kubischen Primteiler von 2k auf 6k. Weitere Primzahlstufen hängen nur von seiner Bewertung im kubischen Faktor ab. [Forschungsnotiz](_proof-notes/abc_wurzelideal_2026-12-04/IDEALORDNUNG.md)


## [P 2026-12-04 Quadratklassen und kubischer Primzeuge]

MARKER: ABC-QUADRATKLASSENABSTIEG-20261204

Das Defizit am Ursprung wird auf dem Bild exakt mit drei Potenzanteilen fortgeschrieben. Der quadratische Teiler verteuert jede nichtverschwindende Wronskianstufe. [Forschungsnotiz](_proof-notes/abc_quadratklassenabstieg_2026-12-04/DEFIZIT.md)


## [P 2026-12-04 Kubikzeuge und Gewichte eines Normwerts]

MARKER: ABC-KREISTEILUNGSSCHNITT-20261204

Bei gegebenem W=jG und vorgegebenen Gewichten am Normwert F ist ganzzahlige Fortsetzung genau eine explizite Kongruenz modulo 8F. [Forschungsnotiz](_proof-notes/abc_kreisteilungsschnitt_2026-12-04/KONGRUENZ.md)


## [P 2026-12-04 Kubische Restklassen und ursprüngliche Primgewichte]

MARKER: ABC-PRIMHEBUNG-20261204

Gleichzeitiges Versagen aller vorhandenen kubischen Primteiler q>3 erzwingt auf einer unbeschränkt hohen Folge ein subpolynomielles Radikal und drei hohe Potenzen. [Forschungsnotiz](_proof-notes/abc_primhebung_2026-12-04/POTENZPAARE.md)


## [P 2026-12-04 Ursprüngliche Primstellen und erste Mehrfachheit auf elliptischen Kurven]

MARKER: ABC-ORDNUNGSDEFEKT-20261204

Eine 3-Isogenie setzt den kubischen Anteil jedes primitiven Tripels genau in den rationalen x-Nenner eines Punktes um. Die gesamte Klasse mit kubikfreiem Anteil 12 liegt auf einer einzigen Folge. [Forschungsnotiz](_proof-notes/abc_ordnungsdefekt_2026-12-04/ISOGENIE.md)


## [P 2026-12-04 Ursprüngliche Primreste, genaue Normminima und kubische Zeugen]

MARKER: ABC-URSPRUNGSRESTE-20261204

Der Wronskianerzeuger zerfällt in die Produktanteile der gekürzten Nenner und einen expliziten, höchstens quadratisch logarithmischen Faktor. [Formel](_proof-notes/abc_ursprungsreste_2026-12-04/RESTKLASSEN.md) · [Ganzzahlige Annäherung](_proof-notes/abc_ursprungsreste_2026-12-04/ANNAEHERUNG.md)


## [P 2026-12-04 Die ursprünglichen kubischen Primstellen und die Kosten der gemeinsamen Gewichte]

MARKER: ABC-EISENSTEINTEILUNG-20261204

An q mit qᵏ genau in 3b−a oder b−3a hat die passende normierte Potenzform Abstandsbewertung 2k von eins. Die geteilten logarithmischen Primgewichte erreichen Fehlerbewertung g+k und Wronskianbewertung g. [Herleitung](_proof-notes/abc_eisensteinteilung_2026-12-04/GEWICHTE.md) · [Sechs Referenzen](_proof-notes/abc_eisensteinteilung_2026-12-04/SECHS.md)


## [P 2026-12-04 Teilbarkeitsordnungen an der Eisenstein-Norm]

MARKER: ABC-EISENSTEINLOG-20261204

Für N=a²+ab+b² ist der ggT von \(N^3\) und \((-1)^c c^{3c}-a^{3a}b^{3b}\) genau N². Für q>3 hat der Eulerquotient des Additivitätsausdrucks Bewertung 2k−1, der des Wronskians Bewertung k−1. [Ganzzahlige Formel](_proof-notes/abc_eisensteinlog_2026-12-04/FORSCHUNG.md) · [Konstruktion](_proof-notes/abc_eisensteinlog_2026-12-04/GEWICHTE.md)


## [P 04.12.2026 · Ganzzahlige Mehrkosten über dem reellen Minimum]

Bei frei gewähltem Wronskianwert übersteigt die ganzzahlige Minimalnorm das reelle erste Minimum um höchstens Wurzelgröße bis auf subpolynomielles Wachstum. [Herleitung](_proof-notes/abc_ausloeschung_2026-12-04/STUFEN.md)

<!-- ABC-AUSLOESCHUNG-20261204 -->


## [P 04.12.2026 · Erweiterung durch eine Kongruenz]

Für vorgegebene Ursprungsgewichte berechnet eine lineare Kongruenz den kleinsten Erweiterungsmultiplikator. An jeder neuen Primstelle hängt seine Bewertung allein vom ursprünglichen Wronskian ab. [Herleitung](_proof-notes/abc_tangentenindex_2026-12-04/KETTENREGEL.md)

<!-- ABC-TANGENTENINDEX-20261204 -->


## [P 04.12.2026 · Ein Modul für den Wronskian]

Auf der Quadratfamilie erzwingt eine Kongruenz der ursprünglichen Gewichte die benötigte Wronskiandivisibilität. Die kleinste Norm am Bild von eins plus zwei ist 13. [Herleitung](_proof-notes/abc_kubische_twists_2026-12-04/KONGRUENZ.md)

<!-- ABC-KUBISCHE-TWISTS-20261204 -->


## [P 04.12.2026 · Zwei Primzahlmengen für die Identität]

Nach zwei gaußschen Quadrierungen tragen zwei getrennte Kathetenfaktoren jede ganzzahlige Fehlerkorrektur. Ihre Exponenten bleiben bei weiteren Kubierungen erhalten. [Herleitung](_proof-notes/abc_gewichtsbudget_2026-12-04/VIERERPOTENZ.md)

<!-- ABC-GEWICHTSBUDGET-20261204 -->


## [P 04.12.2026 · Ordinatenprimstellen und kleine Primgewichte]

Die Ganzzahligkeit der Winkelwerte ist an jeder Hypotenusenprimstelle genau eine Restklassenbedingung an das zugehörige Primgewicht. Auf 49+576=625 gibt dies unmittelbar die minimale Gewichtsnorm acht. [Beweisnotiz](_proof-notes/abc_ordinatenkontakt_2026-12-04/GEWICHTE.md)

<!-- ABC-ORDINATENKONTAKT-20261204 -->


## [P 04.12.2026 · Sättigung des elliptischen Punktepaares]

Für jeden festen ungeraden Primteiler des Index erhalten wir eine feste Quotientenkurve von Geschlecht mindestens zwei. Faltings beschränkt die zugehörigen primitiven Parameter auf endlich viele. [Beweisnotiz](_proof-notes/abc_zweideszensus_2026-12-04/UNGERADE.md)

<!-- ABC-ZWEIDESZENSUS-20261204 -->


## [P 04.12.2026 · Pythagoreische Primzeugen und elliptische Höhen]

Der normierte Kleinsterzeuger ist 2J. J ist das Produkt der Primzahlen, die ihre eigene Bewertung im Wurzelprodukt teilen. Für die Herleitung schließen Darmon und Merel sowie zwei Kurven vom Rang null gemeinsame Exponenten der Wurzeln aus. [Beweisnotiz](_proof-notes/abc_pythagoraszeugen_2026-12-04/WRONSKIAN.md)

<!-- ABC-PYTHAGORASZEUGEN-20261204 -->


## [P 04.12.2026 · Kubische Primzeugen und Gewichtsgröße]

Die beiden neuen Primträger sind disjunkt. Ihre blinden Teile teilen ein gemeinsames Budget aus zwei ursprünglichen Primexponenten. Stewart und Yu liefern daraus den Produktzuwachs. [Beweisnotiz](_proof-notes/abc_gemeinsamerindex_2026-12-04/ZEUGENWECHSEL.md)

<!-- ABC-GEMEINSAMERINDEX-20261204 -->


## [P 04.12.2026 · Primteiler großer multiplikativer Ordnung]

Stewarts Satz 1.2 und der Mittelwert des ggT ergeben einen subexponentiellen Beitrag aller Primzahlen bis j·exp(κ log j/log log j) für κ<1/104 an Potenzsummen und -differenzen mit beschränkter Anzahl von Basisprimteilern. [Beweisnotiz](_proof-notes/abc_kreisteilungsverluste_2026-12-04/PRIMANTEIL.md)

Bilu, Gun und Hongs Satz 1.4 beseitigt bei κ<1/1000 die Abhängigkeit von der Anzahl der Basisprimteiler. [Uniforme Fassung](_proof-notes/abc_kreisteilungsverluste_2026-12-04/UNIFORME_BASEN.md)

<!-- ABC-KREISTEILUNGSVERLUSTE-20261204 -->


## [P 03./04.12.2026 · Potenzabstieg und Wieferich-Primzahlen]

Wenn es keine neue kubische Primzahl gibt, fallen alle Primzeugen genau in vier expliziten dyadischen Familien und beim Tripel 9+11=20 aus. Der Beweis bestimmt die alten Stellen zwei und drei vollständig. [Beweisnotiz](_proof-notes/abc_kubikpotenzabstieg_2026-12-03/ZWEIERFAMILIEN.md)

<!-- ABC-KUBIKPOTENZABSTIEG-20261203 -->


## [P 2026-12-03 Kubische Primteiler und ursprüngliche Gewichtsgröße]

Das Bild der ursprünglichen Wronskians ist exakt berechnet. Für jede erreichbare Stufe liegen reelles und ganzzahliges Normminimum höchstens 3EP/2 auseinander. Auf RP≤c^(1−ξ) wird die erste Stufe asymptotisch optimal. [Beweisnotiz](_proof-notes/abc_kubikrestklassen_2026-12-03/GEWICHTSNORM.md)

<!-- ABC-KUBIKRESTKLASSEN-20261203 -->


## [P 2026-12-03 Gemeinsame arithmetische Ableitungen bei kleinem Radikal]

Zwei ausgewertete Kettenregeln haben einen gemeinsamen ganzzahligen Fehler. Bei Gewichtsnorm unter 2c/(m(m+1)log₂ c) verschwindet er zwangsläufig. [Beweisnotiz](_proof-notes/abc_radikalrichtungen_2026-12-03/KETTENREGEL.md)

<!-- ABC-RADIKALRICHTUNGEN-20261203 -->


## [P 2026-12-03 Produktidentität und Wronskians am selben Tripel]

Der vorzeichenbehaftete Wiederholungsfaktor beider Oktiken verbindet den Wronskian am Ursprung und am Grad-19-Bild modulo dem doppelten ursprünglichen Radikal. Die gemeinsame Fortsetzung und der genaue Spielraum bei festen alten Gewichten sind bestimmt. [Beweisnotiz](_proof-notes/abc_relationsbruecke_2026-12-03/GEMEINSAME_ABLEITUNG.md)

<!-- ABC-RELATIONSBRUECKE-20261203 -->


## [P 2026-12-03 Herkunft der Primteiler auf der Verdopplungsbahn]

Aufeinanderfolgende Oktikwerte haben stets quadratfreien ggT. In jedem festen Block sind bis auf endlich viele Anfangstripel die Quadratklassen der Oktikwerte unabhängig von den Primteilern aller Tripelglieder im Block. [Beweisnotiz](_proof-notes/abc_bahnstruktur_2026-12-03/BLOCK.md)

<!-- ABC-BAHNSTRUKTUR-20261203 -->


## 03.12.2026 · Gemeinsame Potenzanteile

Die Form vom Grad elf verbindet die ursprünglichen Potenzen und die Normprimquadrate. Die Verzweigungsformel gilt exakt über dem Funktionenkörper. [Beweisnotiz](_proof-notes/abc_gleichzeitigkeit_2026-12-03/ELF_STELLEN.md)

<!-- ABC-GLEICHZEITIGKEIT-20261203 -->


## [P 2026-12-03 Normidentität und gemeinsame Wronskians]

MARKER: ABC-IDENTITAET-20261203

Die gewöhnliche Richtungsableitung der Norm und ihre arithmetische Ableitung haben einen Differenz-ggT gleich demjenigen des Wronskians. Eine Primzahl über log₂ c kostet genau ihren vollen Faktor. Eine unendliche Geradenfamilie erreicht den gemeinsamen Exponenten 31/8. [Herleitung und Belege](_proof-notes/abc_identitaet_2026-12-03/NORM_UND_WRONSKIAN.md)


## [P 2026-12-03 Kleine Oktikmatrizen und arithmetische Ableitungen]

MARKER: ABC-KOFAKTORKONTAKT-20261203

Unter Gitterbedingungen gilt der Primeinzelexponent 15/4. Eine Determinante mit Betrag 512abc z und vier kleinere Minoren verbinden die Oktik mit dem Originaltripel. [Herleitung und Belege](_proof-notes/abc_kofaktorkontakt_2026-12-03/URSPRUNG.md)


## [P 2026-12-03 Primquadrate, drei Quadratwerte und bewegliche Hilfspolynome]

MARKER: ABC-PRIMNENNER-20261203

Die Henselhebung und ein lineares Gleichungssystem liefern Normidentitäten beliebiger Kontaktordnung mit expliziter Abhängigkeit von der Koeffizientenhöhe. [Herleitung und Belege](_proof-notes/abc_primnenner_2026-12-03/PADE.md)


## [P 2026-12-03 Elliptische Teilbarkeit und simultane Quadratanteile]

MARKER: ABC-QUADRATVERLUST-20261203

Über dem reellquadratischen Teilkörper ist die Hilfsstelle die Koordinate des Doppelten eines Punktes unendlicher Ordnung. Die Nenner der festen Abszisse beschreiben die Oktikprimzahlen. [Herleitung und Belege](_proof-notes/abc_quadratverlust_2026-12-03/ELLIPTISCHE_KOORDINATE.md)


## [P 2026-12-03 Konjugierte Pell-Einheiten und die beiden quadratischen Formen]

MARKER: ABC-PELLPARAMETER-20261203

Eine einzige Einheitenbasis genügt für beide großen Paarwurzeln. Der quadratische Hilfskörper über dem Fixkörper hat den guten Diskriminantenbetrag D. [Herleitung und Belege](_proof-notes/abc_pellparameter_2026-12-03/PAARHOEHE.md)


## [P 2026-12-03 Sechs Quadriken und Höhen der ursprünglichen Quadratkerne]

MARKER: ABC-QUADRIKEN-20261203

Drei konjugierte lineare Faktoren ergeben zwei simultane Pellgleichungen mit Diskriminantenexponent sechs. Zwei rationale Quadrate vermindern diesen Exponenten bis auf eins. [Herleitung und Belege](_proof-notes/abc_quadriken_2026-12-03/URSPRUNGSKERNE.md)


## [P 2026-12-03 Gemeinsame Norm der Grad-36-Form und Quadratwurzeln im Zahlkörper]

MARKER: ABC-VERBUNDDICHTE-20261203

Alle drei nichtlinearen Faktoren der Grad-36-Form sind die eine Norm von (2−θ)z⁴−64acb². Die Zuordnung von Primteilern zu abc und a+c bestimmt eine gemeinsame Charaktergleichung. [Herleitung und Belege](_proof-notes/abc_verbunddichte_2026-12-03/GANZEFORM.md)


## [P 2026-12-03 Primquadrate im Kreisteilungskörper und Grenzen des Zweierturms]

MARKER: ABC-FAKTORTEILUNG-20261203

Zwei vollständige Twists der ursprünglichen Oktik mit Kernen 137 und −103 sind überall lokal lösbar und haben keine rationalen Punkte. Ein direkter Quadratentest prüft sämtliche relevanten Reste und reellen Lagen. [Herleitung und Belege](_proof-notes/abc_faktorteilung_2026-12-03/ABSTIEG.md)


## [P 2026-12-03 Primquadrate auf elliptischen Familien und zweite Normrelation]

MARKER: ABC-KREISTEILORDNUNG-20261203

Eine elliptische Familie mit positivem Rang liefert für jeden Primquadratteiler der ursprünglichen Oktik den Exponenten zwei. Die Familie enthält 2+3=5 und unendlich viele Eingaben ohne rationalen Potenzabstieg. [Herleitung und Belege](_proof-notes/abc_kreisteilordnung_2026-12-03/OKTIKFAMILIE.md)


## [P 2026-12-03 Gemeinsame neue Primteiler und Radikalverteilung]

MARKER: ABC-NEUEPRIMEN-20261203

Am selben Tripel können beide neuen Faktoren der Potenzschritte und beide gespiegelten Bildoktiken vorgegebene Bewertungsanteile tragen. In der stärksten Rechnung betragen die Bewertungen im Bildprodukt 740, 598, 191 und 211. [Herleitung und Belege](_proof-notes/abc_neueprimen_2026-12-03/ZWEISTUFEN.md)


## [P 2026-12-03 Quadratklassen und gemeinsame Primzahlverluste]

MARKER: ABC-QUADRATFASER-20261203

Die zwei Quadratklassen 1,17 liefern den Primquadratexponenten zwei. Ungerade Potenzbilder erhalten alle drei ursprünglichen Quadratklassen. Die Fehler der früheren Quadratpaar- und Diskriminantenprüfungen sind korrigiert. [Herleitungen und Belege](_proof-notes/abc_quadratfaser_2026-12-03/FORSCHUNG.md)


## [P 2026-12-03 Radikale beider Oktiken und Grad-19-Transfer]

MARKER: ABC-GAUSSTANGENTE-20261203

Neun lokale Teilaussagen verbinden den kleineren Transfer, die normale Spaltung der Primideale, eine gewichtete Twistzählung und tatsächlich realisierbare arithmetische Tangenten. Formale Abnahme und globale Radikalschranke sind offen. [Beweisnotizen und Rechennachweise](_proof-notes/abc_gausstangente_2026-12-03/FORSCHUNG.md)


## [P 2026-12-03 Pythagoreische Eingaben und dünner Primträger]

MARKER: ABC-KREUZVERHAELTNIS-20261203

Äquivalenz über a,c,a+c als Quadrate, kleine vollständige Einzelpotenzen und ein kleines Außenradikal. Die offene Größe ist das tatsächliche Produkt der aufgetretenen Primteiler. [Herleitung](_proof-notes/abc_kreuzverhaeltnis_2026-12-03/PRIMTRAEGER.md)


## [P 2026-12-03 Gemeinsame Hebung und zyklotomische Ableitung]

MARKER: ABC-MODULGITTER-20261202

Die Ableitung in den guten Spurklassen ist bis auf einen bekannten Faktor und ein Vorzeichen eine 34-te Potenz. Die doppelte Hebung koppelt dadurch den ersten Konvergenten an die anderen Primzahlen. [Herleitung](_proof-notes/abc_modulgitter_2026-12-02/DOPPELHEBUNG.md)


## [P 2026-12-02 Verteilte Primzahlpotenzen und gemeinsame Radikalfrage]

MARKER: ABC-RANDPUNKT-20261202

Der individuelle Oktikgewinn ist auf abc-hinreichenden Bildern hergestellt. Die kongruenten Torusordnungen geben eine exakte Radikalformel. Für höchstens mittelgroße Primstellen sind alle festen Momente in den ausgewiesenen Bereichen beschränkt. [Teilsätze und Reichweite](_proof-notes/abc_randpunkt_2026-12-02/FORSCHUNG.md)


## [P 2026-12-02 Quadratfaktoren und elliptische Überlagerung]

MARKER: ABC-OKTIK-20261202

Faltings gibt für den größten quadratisch teilenden Primfaktor gleichmäßig ℓ=o(z⁴). Eine Selmer-Rangschranke und der Uniformitätssatz von Dimitrov, Gao und Habegger begrenzen die Anzahl der möglichen Ausnahmen einer festen Potenzersparnis. [Herleitung](_proof-notes/abc_oktik_2026-12-02/OKTIK.md)


## [P 2026-12-02 Dihedrale Überlagerung und quadratische Klassen]

MARKER: ABC-STRAHLRICHTUNG-20261202

Im Abstieg von X^p−Y^q=16 ergibt die Bedingung Y=dv² eine dihedrale Überlagerung vom Grad 2p mit einer expliziten anti-invarianten Torsionsgeraden auf der quadratischen Zwischenkurve. Imaginärteil und Spur tragen beide Exponenten. Für jeden Primexponenten p>1041 sind alle ungeraden quadratfreien Kerne bis eine Million ausgeschlossen. [Geometrie](_proof-notes/abc_strahlrichtung_2026-12-02/DIEDER.md) · [Kernbereich](_proof-notes/abc_strahlrichtung_2026-12-02/TORSIONSFASERN.md)


## [P 2026-12-02 Einheiten und zwei Hilfsprimstellen]

MARKER: ABC-EINHEITENPROFIL-20261202

Zwei Linearformen auf den Faktoren über 4373 und 17489 stimmen auf den fünf Einheiten überein. Auf der Kurve haben sie disjunkte Wertemengen. Der Quotient enthält 79 Kurvenpunkte auf 17 Geraden. Zusätzlich liefert der lokale Frobenius einen Koeffiziententest modulo k² mit globalem Normwiderspruch. Für zehn weitere Paare großer Primexponenten ist die Hilfsgleichung schon modulo 2hk+1 unlösbar. [Zweistellenbeweis](_proof-notes/abc_einheitenprofil_2026-12-02/ZWEISTELLEN.md) · [Koeffizientensatz](_proof-notes/abc_einheitenprofil_2026-12-02/EINHEITEN.md)


## [P 2026-12-02 Quadratfaktoren und drei gekoppelte Normen]

MARKER: ABC-ERZEUGERFENSTER-20261202

Wurzelabstände geben beim zusätzlichen Quadratfaktor ℓ≥Y die absolute Schranke O(X²/Y+X^(3/2)). Der kubische Primfaktorfall kostet O(X^(3/2+ε)). Drei Normringe liefern kompatible Wurzeln von −1, −2 und 2 über dem ganzen ungeraden Rest. Ein gewichtetes Codeargument beschränkt die Zahl kurzer Eingabebrüche pro gekoppelter Wurzel. [Kofaktor](_proof-notes/abc_erzeugerfenster_2026-12-02/KOFAKTOR.md) · [Kubik](_proof-notes/abc_erzeugerfenster_2026-12-02/KUBIK.md) · [Kurze Brüche](_proof-notes/abc_erzeugerfenster_2026-12-02/WURZELCODE.md)


## [P 2026-12-02 Quadratfaktor am elliptischen Erzeuger]

MARKER: ABC-ZENTRALTEST-20261202

Auf den beiden elliptischen Quotienten ist der neue gemeinsame Nenner der Verdopplungen nach Division durch 2rs genau der Quadratfaktor w. Übersteigt der quadratfreie Teil 2d die Größe 500H^(8/9), sind beide Punktklassen unteilbar. Bei Rang eins liefert ein Erzeuger w=B(2G)/(2 B(G)B(G+T)). [Nennerbeweis](_proof-notes/abc_zentraltest_2026-12-02/GEMEINSAMER_NENNER.md) · [Höhenlücke und Erzeugerformel](_proof-notes/abc_zentraltest_2026-12-02/HOEHENLUECKE.md)


## [P 2026-12-02 Auslöschung zwischen primitiven Winkeln]

MARKER: ABC-WINKELSUMME-20261202

Für denselben geglätteten Block a,b von Größe X⁴ mit g=n=1 und Quartikkern f>X⁹ stehen O(X^(27/16+ε)) mit Vorzeichen und mindestens X^(9/4)/log X nach Betragsbildung einander gegenüber. [Zweiseitiger Vergleich](_proof-notes/abc_winkelsumme_2026-12-02/GEGENMASSE.md)


## [P 2026-12-02 Hohe Richtungen und Quartikwerte]

MARKER: ABC-RADIALBAND-20261202

Beim Fehler O(X^(7/4+ε)) sind im Fenster Q=X^(5/2) sämtliche Vielfachen primitiver Richtungen bis X^(13/4), der Frequenzkasten bis X^(15/4) und alle Kerne f≤X^(29/4) kontrolliert. [Beweis und Geltungsbereich](_proof-notes/abc_radialband_2026-12-02/FORSCHUNG.md)


## [P 2026-12-02 Quadratfilter und Hensel-Hebung]

MARKER: ABC-SIEBKREUZ-20261202

Für das ausgewählte Paritätsgitter existiert eine zentrierte duale Darstellung mit vertauschten Charakteren. Die kurze Frequenzbox und sämtliche Vielfachen der kurzen primitiven Richtungen sind kontrolliert. [Herleitung und Beispiel](_proof-notes/abc_siebkreuz_2026-12-02/FORSCHUNG.md)


## [P 2026-12-02 Quadratrest und Ringklasse der Pell-Einheit]

MARKER: ABC-PRIMNENNER-20261202

Dichte null gilt ab H³/(log H)^κ für jedes κ<(log 8)/2, einschließlich κ=1. Für q>H² bestimmt ein einziges Gitter das mögliche ungeordnete Paar. Die Treffer kleiner Pell-Ordnung lassen sich durch Divisoren einer expliziten Folge zählen. [Forschungsnotiz](_proof-notes/abc_primnenner_2026-12-02/FORSCHUNG.md)


## [P 2026-12-02 Beweglicher Rest und elliptische Nenner]

MARKER: ABC-RESTIDEAL-20261202

Über eine 2-Isogenie und Translation ergeben sich vier teilerfremde Nenner. Die 41-Potenz liegt im Nenner des Translats um (d,0), der wiederholte q-Faktor im Nenner des Ausgangspunkts. Die Rückrichtung rekonstruiert das primitive Paar. [Herleitung](_proof-notes/abc_restideal_2026-12-02/NENNER.md)


## [P 2026-12-02 Die zweite 17 und zwei Kreisteilungsstufen]

MARKER: ABC-ZWEITE17-20261202

Der 2-adische Abstieg bestimmt die positiven primitiven Lösungen von u⁸+v⁸=2·84449·17^e für sämtliche e≥0. Die Kurven zu d=257 und 1217 sind überall lokal lösbar und haben keine rationalen Punkte. Die Orientierungstabelle und zwei unabhängige Rechnungen der logarithmischen Determinante tragen den Eindeutigkeitsbeweis. [Herleitung](_proof-notes/abc_zweite17_2026-12-02/EINDEUTIGKEIT.md)


## [P 2026-12-02 Primträger, Frey-Perioden und Rangverzweigung]

MARKER: ABC-LOGARITHMENPAAR-20261202

Der geometrische Rang über jedem rationalen Basiswechsel der dyadischen Frey-Fläche ist durch die Verzweigung über glatten Fasern beschränkt. Genau diese Zahl kommt im Höhengrad hinzu. Ein Pell-Kegelschnitt liefert einen Punkt unendlicher Ordnung. [Forschungsnotiz](_proof-notes/abc_logarithmenpaar_2026-12-02/RANG_UND_VERZWEIGUNG.md)


## [P 2026-12-02 Primzahlbewertungen und logarithmische Differentiale]

MARKER: ABC-KREISTEILUNG-20261202

Eine einzige quadratische Kombination zweier lokaler Logarithmen bestimmt jede Vielfachheit eines ungeraden Primteilers von V²−U² exakt. Die Rechnung schließt die verzweigten Stellen über drei ein. [Forschungsnotiz](_proof-notes/abc_kreisteilung_2026-12-02/LOGARITHMEN.md)


## [P 2026-12-02 Verdoppelte Punkte und die Kurven der kongruenten Zahlen]

MARKER: ABC-REDUKTIONSGITTER-20261202

Die Verdopplung auf der festen Kurve y²=x³−x führt jedes abc-Tripel auf drei primitive Quadrate in arithmetischer Folge. Eine einzige markierte Stelle genügt. [Forschungsnotiz](_proof-notes/abc_reduktionsgitter_2026-12-02/EIN_POL.md)


## [P 2026-12-02 Quadratklassen und bewegliche Primstellen]

MARKER: ABC-ZWEIPRIMSTELLEN-20261202

Eine feste Kurve mit Rang null erzwingt auf jeder Verdopplung einen neuen Primteiler mit ungerader Bewertung. Andere Fasern haben Punkte unendlicher Ordnung und zeigen die Grenzen einer einzelnen Markierung. [Forschungsnotiz](_proof-notes/abc_zweiprimstellen_2026-12-02/QUADRATKERN.md)


## [P 2026-12-02 Primzahlbasis 17 und neue Primteiler]

MARKER: ABC-TEILUNGSWERTE-20261202

Bei der Basis 17 reduzieren zwei Sätze über 17-adische Logarithmen die offenen Primexponenten auf neun Werte. Jeder davon widerspricht einer expliziten Gleichung für globale Einheiten. Die Nachbarn von 17^e sind für jedes e ab zwei potenzfrei. [Forschungsnotiz](_proof-notes/abc_teilungswerte_2026-12-02/BASIS17.md)


## [P 2026-12-02 Gekoppelte Nenner und zwei gelöste Quadratklassenfasern]

MARKER: ABC-SECHSPUNKTE-20261202

Zwei quadratische Höhenbeziehungen bei 13 bestimmen alle acht rationalen Punkte der Faser (5,3,2). Bei 61 lässt sich derselbe Beweis für die Faser (33,255,2) führen. [Forschungsnotiz](_proof-notes/abc_sechspunkte_2026-12-02/FASER_532.md)


## [P 2026-12-02 Verdopplung und erste Nennerquadrate]

MARKER: ABC-CMCHARAKTERE-20261202

Bei D gleich drei erklären der Frobenius über 181 und das Eisenstein-Ideal der Norm 63 die erste doppelte Nennerbewertung am 21. Vielfachen. Alle alten Stellen ab fünf, auch die additiven des Twists, haben eine exakte Zuwachsformel. [Forschungsnotiz](_proof-notes/abc_cmcharaktere_2026-12-02/LOKALE_STELLEN.md)


## [P 2026-12-02 abc- und BSD-Fassungen]

MARKER: ABC-HECKEGITTER-20261202

Auf der Isogeniefamilie über den beiden Frey-Kurven ist der Quotient der ungeraden Kongruenzzahlen exakt 1 oder 3. Die absolute Größe des gemeinsamen Anteils ist offen. [Forschungsnotiz](_proof-notes/abc_heckegitter_2026-12-02/HECKE.md)


## [P 2026-12-02 Ordnungsfasern und Potenzabstieg]

MARKER: ABC-ORDNUNGSFASERN-20261202

Der vollständige Einheitenabstieg schließt U¹⁹+Zᵏ=16 für k gleich 5, 23, 29, 31, 37, 1093 und 3511 aus. Bei den beiden Wieferich-Exponenten erfolgt der Ausschluss an 6562373 und 3869123. Eine getrennte Rechnung hat alle U-Reste geprüft. [Forschungsnotiz](_proof-notes/abc_ordnungsfasern_2026-12-02/GRAD19.md)


## [P 2026-12-02 Cassels–Tate-Paarung und Hilfsprimstellen]

MARKER: ABC-PAARUNG-20261202

Für Frey-Kurven zu (q¹⁶−1)+1=q¹⁶ mit q prim und q≡3 mod 4 bestimmt eine Legendre-Symbolmatrix den ganzen ersten Cassels–Tate-Quotienten. Sein Rang ist auf expliziten Primzahlprogressionen unbeschränkt. Zwei simultane quadratische Gleichungen geben eine überall lokal lösbare Überlagerung ohne rationalen Punkt. [Forschungsnotiz](_proof-notes/abc_paarung_2026-12-02/PRIMZAHLEN.md)


## [P 2026-12-02 Fermatpunkte, Frey-Kurven und BSD]

MARKER: ABC-SPURMOMENTE-20261202

Die Frey-Periode misst die Höhe bis auf einen absoluten Faktor. Im unverzweigten Siebener-Klassenkörper erzwingt die Cassels–Tate-Paarung für den bezeichneten Quotienten einen Dimensionszuwachs in Sechserschritten. Für 210.e2 steigt die 2-Selmerdimension im Hilbertschen Klassenkörper von ℚ(√−2083) von 5 auf 23. [Forschungsnotiz](_proof-notes/abc_spurmomente_2026-12-02/BSD_BRUECKE.md)


## [P 2026-12-01 Frobenius und globale Einheiten bei Potenzabstand 16]

MARKER: ABC-FROBENIUS-20261201

Die Frobeniusrechnung schließt für h>32k+2 alle nichttrivialen Kombinationen aus fünf unabhängigen globalen Einheiten aus. Die triviale Kombination ist bei k genau im Wieferich-Fall mit U in k²Z_k möglich. [Forschungsnotiz](_proof-notes/abc_frobenius_2026-12-01/FROBENIUS.md)


## [P 2026-12-01 Reziprozität und Hilfsprimzahlen bei Potenzabstand 16]

MARKER: ABC-HILFSPRIMZAHLEN-20261201

Im bisherigen Fenster und im Einzelfall 3511 sind 730 verschiedene Exponentenpaare über allen ganzen Zahlen ausgeschlossen. Die Rechnung umfasst nichtinvertierbare Koordinaten. Für (5,7) existieren an allen Primstellen lokale Einheitenpunkte, während ein Strahlklassencharakter der Ordnung 7 die globale Verträglichkeit verhindert. [Forschungsnotiz](_proof-notes/abc_hilfsprimzahlen_2026-12-01/GANZZAHLEN.md)


## [P 2026-12-01 Einheitenabstieg und Fermat-Twist]

MARKER: ABC-STRAHLKLASSE-20261201

Für h=5,7 und verschiedene Primzahlen k von 5 bis 2503 scheiden 729 ungeordnete Exponententeilerpaare in beiden Orientierungen aus. Zusätzlich ist das Paar 5 und 3511 ausgeschlossen. Klassenzahl und volle Grundeinheiten sind zertifiziert. Zwei Implementierungen stimmen über sämtliche 845176 Normlifte überein. [Forschungsnotiz](_proof-notes/abc_strahlklasse_2026-12-01/EINHEITENABSTIEG.md)


## [P 2026-12-01 Hebetiefe, Basenfenster und Pell-Einheit]

MARKER: ABC-HEBETIEFE-20261201

Für die Basis p der kleineren Potenz gilt jetzt p>10000, für q weiterhin q>2503. Alle 432 neuen Basen wurden mit unabhängiger Klassenzahl- und Kongruenzrechnung ausgeschlossen. Der Funktionenkörpersatz über die Nichtteilbarkeit von (T,4T) verwendet die Spezialisierung −3−2√2 und die Norm aus einem Erweiterungskörper des zu k teilerfremden Grades r. [Forschungsnotiz](_proof-notes/abc_hebetiefe_2026-12-01/PELLEINHEIT.md)


## [P 2026-12-01 Vorzeichen, Basenfenster und CM-Kontakt]

MARKER: ABC-VORZEICHENPAAR-20261201

Im Abstand-16-Zweiprimzweig gilt p,q>2503, unabhängig von der Größe der anderen Basis. Dazu kommen ein elementarer Beweis der exakten Klassenordnung s und die Kontaktidentitäten auf einem rationalen 2-Isogeniepaar. [Einseitiger Ausschluss](_proof-notes/abc_vorzeichenpaar_2026-12-01/BASISFENSTER.md) · [Spurkurve](_proof-notes/abc_vorzeichenpaar_2026-12-01/SPURKURVE.md) · [Klassenordnung](_proof-notes/abc_vorzeichenpaar_2026-12-01/CM_KREISE.md)


## [P 2026-12-01 Exponenten im Reduktionsgraphen und alternative Beweiswege]

MARKER: ABC-EIGENZYKLUS-20261201

Im ursprünglichen Zweig ist der ungerade Anteil des Paarungs-ggT mit dem primitiven Frey-Zyklus genau r bzw. s. Ein Hecke-Potenzial modulo dem ganzen Exponenten lebt auf den supersingulären Knoten des Gegenniveaus. Der Exponent teilt einen einzelnen vorzeichenbestimmten Smith-Invarianten. Beim Leiter 681 hat der einzige Zweikantenzyklus Paarung null, ein Viereck hat Paarung 10. [Ableitung](_proof-notes/abc_eigenzyklus_2026-12-01/EIGENZYKLUS.md) · [Endliche Gegenrechnungen](_proof-notes/abc_eigenzyklus_2026-12-01/KONTROLLEN.md)


## [P 2026-12-01 Unabhängiges Routenreview durch Gemini Carbon]

MARKER: ABC-CARBON-ROUTENREVIEW-20261201

Das Routenreview prüft die Schlussrichtung vom primitiven lokalen Anteil zur Höhe. Die Skalierung der Parametrisierung lässt die lokalen Werte unverändert und vervielfacht Höhe und Grad gleich stark. In der lokalen Graphenformel steht der quadratische Sättigungsindex. Am kleineren Leiterprimteiler kostet er im oberen Gradvergleich höchstens den Faktor N. [Höhenvergleich](_proof-notes/abc_carbon_routenreview_2026-12-01/HOEHENVERGLEICH.md) · [Quellennachweis zur Monodromie](_proof-notes/abc_carbon_routenreview_2026-12-01/TOPOLOGIE.md)


## [P 2026-12-01 Welche Beziehung zwischen beiden Spuren besteht]

MARKER: ABC-SPURFASERN-20261201

Der genaue gemeinsame Körper folgt aus den lokalen Einheitennormen bei 7. Für p ≡ 1, 3 oder 7 modulo 8 liefert eine quadratische Teilerweiterung der zweiten Ordnung zwei verschiedene Partnernebenklassen. Nichttriviale horizontale Charakteranteile beider Körper haben im Kompositum trivialen Schnitt. Die beiden Kontrollbahnen haben bei 3 gemeinsam Verschiebungsrang 349 von 350. [Körperschnitt](_proof-notes/abc_spurfasern_2026-12-01/GESCHLECHTSCHARAKTERE.md) · [Spurformel und Rang](_proof-notes/abc_spurfasern_2026-12-01/SPURVERGLEICH.md) · [Zwischenstufen](_proof-notes/abc_spurfasern_2026-12-01/ZWISCHENSTUFEN.md)


## [P 2026-12-01 Trennung der beiden CM-Familien und Heegner-Index bei drei]

MARKER: ABC-SPIEGELUNG-20261201

Ein gemeinsamer supersingulärer Punkt der vollen Stufe würde eine durch ℓPQ teilbare positive Kommutatornorm kleiner als 4PQ liefern. Bei ℓ=3 müsste (2P−309)²−87381 ein Quadrat sein. In zwei separaten Grad-350-Kontrollkörpern sind jeweils 175 Heegner-Konjugierte modulo 3 unabhängig. [Beweis im ursprünglichen Teilfall](_proof-notes/abc_spiegelung_2026-12-01/KOMMUTATOR.md) · [Indexnachweis](_proof-notes/abc_spiegelung_2026-12-01/HEEGNERGITTER.md)


## [P 2026-12-01 Volle Frobeniusordnung und kubische Strahlklassen]

MARKER: ABC-CHARAKTERORDNUNG-20261201

Zentrierte Kreisteilungspolynome erhalten sämtliche Primzahlpotenzen beider Exponenten. Die besetzten Ringklassencharaktere haben algebraischen und analytischen Rang eins. Ein 3-Abstieg überträgt die Komponenten an einen endlichen Strahlklassenraum. [Filter](_proof-notes/abc_charakterordnung_2026-12-01/FILTER.md) · [Führerabstieg](_proof-notes/abc_charakterordnung_2026-12-01/MULTIPLIZITAET.md) · [Lokaler Beweis](_proof-notes/abc_charakterordnung_2026-12-01/QUADRATMODUL.md)


## [P 2026-12-01 Gemeinsame Frobeniuswirkung auf der Frey-Kurve]

MARKER: ABC-ZWEISTUFEN-20261201

Für P = p^r und Q = P + 16 = q^s teilt rs die Ringklassenzahlen der Diskriminanten 225 − 4P und 36 − 4P. Vier Orientierungen an derselben Spitze liefern in jeder Ordnung eine gemischte Punktdifferenz unendlicher Ordnung. [Klassenzahlen](_proof-notes/abc_zweistufen_2026-12-01/DOPPELORDNUNG.md) · [Vierpunktsatz](_proof-notes/abc_zweistufen_2026-12-01/VIERPUNKTE.md)


## [P 2026-12-01 Potenzen zur Basis 17 und Primstufen bis 509]

MARKER: ABC-BASIS17NORM-20261201

Für s ≥ 2 ist 17^s−16 keine echte positive ganze Potenz. Die Startkongruenz gilt bei allen ungeraden s. Für 146 Primgrade überschreitet ein nachgewiesener Teiler von s−1 die jeweilige Thue-Obergrenze. Quadrate, Kuben und gerades s sind mit erfasst. [Herleitung und Zertifikate](_proof-notes/abc_basis17norm_2026-12-01/BASIS17.md)


## [P 2026-12-01 Selmertangente, Primstufen und der Exponent bei 17]

MARKER: ABC-SELMERTANGENTE-20261201

Für |pʳ−qˢ| = 16 mit r,s ≥ 5, ungeraden zu drei und untereinander teilerfremden Exponenten, gilt symmetrisch für jede Basis q ≤ 251 zwingend q = 17. In diesem Fall gilt pʳ = 17ˢ−16 und 20.643.840 ∣ s−1. Die Gewicht-zwei-Restdarstellung der Minimalstufe erfasst auch Exponentenprimzahlen, die Leiterprimzahlen sind. [Primstufentest](_proof-notes/abc_selmertangente_2026-12-01/PRIMSTUFEN.md) · [Punktzahlen und Bewertungsbeweis](_proof-notes/abc_selmertangente_2026-12-01/BASIS17.md)


## [P 2026-12-01 Trägheit, Isogenieklasse und globale Galoisklassen]

MARKER: ABC-TRAEGHEIT-20261201

Für die tatsächliche Frey-Kurve gilt d₀ = 2ᶻrsδ mit −2 ≤ z ≤ 2 und m ∣ d₀ ∣ 16rsm. An der Stufe 3205 erfüllen drei vollständig neue Zweige eine zusätzliche lineare Kongruenz modulo 9. An der Stufe 681 tritt die weitere Bedingung erst bei allen vier Zweigen auf. [Gradvergleich](_proof-notes/abc_traegheit_2026-12-01/ISOGENIEQUADRUPPEL.md) · [Globale Klassen auf derselben Stufe](_proof-notes/abc_traegheit_2026-12-01/SELMERKERN.md) · [Vier Zweige](_proof-notes/abc_traegheit_2026-12-01/STUFENVERGLEICH.md)


## [P 2026-12-01 Gemeinsame Hecke-Spuren und tatsächlicher Frey-Rest]

MARKER: ABC-HECKEPAAR-20261201

Der Primträger eines trennenden Hecke-Paares folgt aus seinem Determinantenpolynom. Die Galoisbahn vom Grad 49 beim Leiter 3205 trifft die Frey-Form an sämtlichen guten Indizes modulo 23 mit Tiefe eins. Der zusätzliche Faktor 3 im vollen Projektorpreis entsteht beim Zusammenfügen der beiden Konkurrenzbahnen. Für einen hypothetischen tatsächlichen Restfall erzwingen die kleinen guten Hecke-Spuren und der vorhandene untere Preis eine simultan kongruente Konkurrenzbahn. [Algebra](_proof-notes/abc_heckepaar_2026-12-01/HECKEPAARE.md) · [Frey-Folgerung](_proof-notes/abc_heckepaar_2026-12-01/FREY_REST.md)


## [P 2026-12-01 Primfasern und Normform]

MARKER: ABC-NORMFORM-20261201

Drei Primfasern mit 355, 371 und 378 Stellen erfüllen das genaue gruppen- und zahlentheoretische Profil. Die durch ein Beispiel gelegte Grad-20-Linie ist explizit und hat einen zertifizierten Primwert. Die Fastprimfamilie liefert für verschiedene d bis Z die untere Schranke ≫ Z¹ᐟ¹⁰/log Z bei höchstens elf verschiedenen Primteilern.

[Forschungsstand](_proof-notes/abc_normform_2026-12-01/PRUEFSTAND.md) · [Routenentscheidung](_proof-notes/abc_normform_2026-12-01/ROUTENUPDATE.md).


## [P 2026-12-01 Normierter Rückzug und Primwertfrage]

MARKER: ABC-VERZWEIGUNG-NORMIERT-20261201

Für unendlich viele verschiedene positive quadratfreie d mit höchstens 16 Primteilern ergibt sich die Grad-25-Diskriminante 19²⁰d¹². Die lokalen Bedingungen betreffen alle Primstellen. Für primen quadratfreien Anteil liegt eine hinreichende Einzelpolynombedingung vor.

[Arbeitsableitung](_proof-notes/abc_verzweigung_2026-12-01/NORMIERTER_RUECKZUG.md) · [Primwertfrage](_proof-notes/abc_verzweigung_2026-12-01/PRIMWERT.md) · [Routenstand](_proof-notes/abc_verzweigung_2026-12-01/ROUTENFORTSCHRITT.md). Die fachliche Abnahme ist zurückgestellt.


## [P 2026-12-01 Verzweigung und abc-Beweisfelder]

MARKER: ABC-VERZWEIGUNG-20261201

Ein Abstieg auf Geschlecht vier bzw. fünf begrenzt feste Überlagerungen mit zu vielen Rotationspunkten oder getrennten Spiegelungsbahnen. Die verbleibende Signatur wird über einer elliptischen 5-Isogenie konstruiert. [Herleitung](_proof-notes/abc_verzweigung_2026-12-01/VERZWEIGUNG.md) · [Rechnung](_proof-notes/abc_verzweigung_2026-12-01/QUARTIK.md). Fachliche Abnahme zurückgestellt.


## [P 2026-12-01 Isogenie-Selmergruppen am Führer 19]

MARKER: ABC-QUADRATSPUR-20261201

Die gewöhnliche Selmerbedingung bei 19 ist null. Auf der Normierung der singulären Faser wird die Abstiegsfunktion zu (Z−12)⁵. Ihre Freigabe ergibt Cl(−q)[5]. Poitou–Tate macht den vollen Rangsprung durch eine zweite Klasse bezeugbar. [Selmeridentifikation](_proof-notes/abc_quadratspur_2026-12-01/SELMERKERN.md) · [Duales Kriterium](_proof-notes/abc_quadratspur_2026-12-01/DUALITAET.md).


## [P 2026-12-01 Kubische Primwerte am Führer 19]

MARKER: ABC-PRIMKERN-20261201

Die Normidentität (2+5t−6t²)²+t²f(t)=4(t+1)⁵ liefert für passende Primwerte f(t) eine Klasse der Ordnung fünf. Geschlecht null erklärt die Gradgrenze innerhalb dieses Ansatzes. [Kubische Identität](_proof-notes/abc_primkern_2026-12-01/KUBIK.md) · [Gradgrenze](_proof-notes/abc_primkern_2026-12-01/GESCHLECHT_NULL.md).


## Nachtrag vom 1. Dezember 2026 – Fünfte Potenzen am Führer 19

MARKER: ABC-QUINTIK-20261201

Am Führer 19 entscheiden vier Geraden über die lokale fünfte Potenz. Zwei unabhängige Berechnungen finden unter 8639 Primzahlen genau 389 Rangsprünge mit nichttrivialer Torsion. Die Basen 8 425 171 und 37 617 607 sind für alle zulässigen Exponenten ausgeschlossen. [Beweis und Rechnungen](_proof-notes/abc_quintik_2026-12-01/BASEN.md).


## Nachtrag vom 1. Dezember 2026 – Eine unendliche Primzahlfamilie

MARKER: ABC-FAMILIENTEST-20261201

Die Progression q≡58 073 089 modulo 163 148 592 ist für jede zulässige Potenz ausgeschlossen. Bei freiem p unterscheidet der Übergang zur Ringklassengruppe die beiden Basen 9463 und 105907 trotz identischen Rests und gleicher Klassenzahlen. [Beweise und gemeinsamer Klassentest](_proof-notes/abc_familientest_2026-12-01/RINGKLASSENTEST.md).


## Nachtrag vom 1. Dezember 2026 – Idealklassen an trägen Primstellen

MARKER: ABC-DREISTELLEN-20261201

Vier Primzahlbasen scheitern an drei rationalen Kongruenzen. Die drei weiteren Basen 6 645 943, 11 104 207 und 11 243 047 bestehen diesen Test. Die Erzeuger ihrer Klassengruppen erzwingen eine Klassenkoordinate, die an zusätzlichen trägen Stellen mit den möglichen Exponenten unverträglich ist. [Rationaler Ausschluss](_proof-notes/abc_dreistellen_2026-12-01/KLEINE_BASEN.md) · [Drei Klassengruppen](_proof-notes/abc_dreistellen_2026-12-01/DREI_VOLLSTAENDIGE_AUSSCHLUESSE.md).


## Nachtrag vom 1. Dezember 2026 – Ein gemeinsamer Exponent an mehreren Primstellen

MARKER: ABC-EINHEITSWURZELN-20261201

Die Primzahlbasen 1 748 911, 1 934 071 und 2 016 199 sind für R₃ vollständig ausgeschlossen. Sie haben Klassenzahl 1087. Beide einzelnen Primstellen erlauben Exponenten, ihre Schnittmenge ist leer. Die volle Ordnung der Idealklasse lässt sich jetzt bereits aus der Bewertung des imaginären Koeffizienten ableiten. [Drei Basen](_proof-notes/abc_einheitswurzeln_2026-12-01/GEMEINSAMER_EXPONENT_GEPRUEFT.md) · [Klassenzahlargument](_proof-notes/abc_einheitswurzeln_2026-12-01/IDEALKLASSENORDNUNG.md).


## Nachtrag vom 30. November 2026 – Erzwungene Primzahlen im Fall mit Abstand 16

MARKER: ABC-SIEBZEHN-20261130

Für q=150 901 würde 17|R zuerst p=137 und dann q≡9 mod 16 verlangen. Die Basis hat Rest 5. Für 7|R scheitert der Potenztest an 43. Damit ist der Einzelfall vollständig entschieden. Zehn weitere feste Basen sind durch zwei Klassencharaktere und die Prüfungen der übrigen Exponententeiler erledigt. Für variable Basen liefert das Argument explizite Restfamilien an 137 und 1129. [Kurzbeweis und Dichten](_proof-notes/abc_siebzehn_2026-11-30/ERZWUNGENE_PRIMZAHL.md) · [Zehn feste Basen](_proof-notes/abc_siebzehn_2026-11-30/ZEHN_BASEN.md).


## Nachtrag vom 30. November 2026 – Gemeinsame Exponenten an zwei Primstellen

MARKER: ABC-ORDNUNGSFENSTER-20261130

**Nachtrag [P 2026-11-30].** Für primitive Basenreste an 97 und 769 fehlen genau bei 512 der 8192 Paare gemeinsame neutrale Werte für alle ungeraden Exponenten. Bei acht Primzahlbasen sind beide Klassencharaktere auf der ganzen Siebenertorsion neutral. Weitere Restprüfungen schließen die übrigen Teiler des Exponenten aus. [Klassenformel](_proof-notes/abc_ordnungsfenster_2026-11-30/PAAR.md) · [Zertifikate](_proof-notes/abc_ordnungsfenster_2026-11-30/BASEN.md). Acht Aussagen sind extern abgenommen. Die fünf übrigen, einschließlich der Basisausschlüsse, sind zur Fachprüfung vorgemerkt. [Prüfstand](_proof-notes/abc_ordnungsfenster_2026-11-30/PRUEFSTAND.md).


## Nachtrag vom 30. November 2026 – Idealklassen an Primstellen

MARKER: ABC-KUMMERSTELLEN-20261130

**NACHTRAG [P 2026-11-30] – ERGÄNZT.** Zwei verschiedene feste r-Klassen lassen sich an einer Menge von Primzahlen der Dichte 1/r unterscheiden. Für den nichtverschwindenden wilden Wert liegt der zugehörige reelle Grad-r-Körper in der größeren der beiden Diskriminantenfamilien von Cohen, Rubinstein-Salzedo und Thorne. Neun feste q sind in R₃ ausgeschlossen. Für q=22 717 und 5|R ergeben die Werte an 5,79,199 einen Widerspruch für alle s≡77 (mod 51 480). [Dichten](_proof-notes/abc_kummerstellen_2026-11-30/PAARUNG.md) · [Spiegelkörper](_proof-notes/abc_kummerstellen_2026-11-30/SPIEGELKOERPER.md) · [Neun Basen](_proof-notes/abc_kummerstellen_2026-11-30/BEISPIELE.md) · [Rechnung bei Klassenrang zwei](_proof-notes/abc_kummerstellen_2026-11-30/MEHRERE_STELLEN.md).


## Nachtrag vom 30. November 2026 – die erzwungene Primzahl 53

MARKER: ABC-KONTROLLBASIS-20261130

**NACHTRAG [P 2026-11-30] – ERGÄNZT.** Die Moduln 43, 49 und 547 erzwingen bei q₀=53⁷−16 und 7|r den Rest s≡1 (mod 546), also p=53. Der gesamte Ausschluss für q₀ benutzt die Klassenzahl 477 162 und zwei unvereinbare Listen für den Teiler 541. Umgekehrt deckt das Zertifikat bei p=53 alle 1 235 möglichen Primteiler des Exponenten s ab. Topologisch unterscheidet die Stelle 53 eine tatsächliche Primzahl von profiniten Grenzwerten von Semiprimzahlen. [Beweis](_proof-notes/abc_kontrollbasis_2026-11-30/BEWEIS.md) · [Zertifikate](_proof-notes/abc_kontrollbasis_2026-11-30/FESTE_PRIMZAHL.md) · [Topologie](_proof-notes/abc_kontrollbasis_2026-11-30/PRIMZAHLABSCHLUSS.md).


## Nachtrag vom 30. November 2026 – dieselbe Idealklasse an zwei Stellen

MARKER: ABC-KLASSENZAHL-NORM-20261130

**NACHTRAG [P 2026-11-30] – ERGÄNZT.** Die Spur 8 koppelt den Fermatquotienten an r² an den Klassenvektor der tatsächlichen Primstelle über p. Für den neutralen Charakter hat das Spurpolynom \(O(r^{2/3})\) mögliche Normreste. Daraus folgt bei 15 Hilfsprimzahlen bis \(r^{113/60}\) die reziproke Summierbarkeit dieses Zweigs für prime r∤pq. Die drei Basen 3 049, 23 593 und 170 857 sind vollständig aus R₃ ausgeschlossen. Der Kontrollfall mit s=1 zeigt die Reichweite endlicher Stellenfamilien bei wechselndem s. [Lokale Identität](_proof-notes/abc_klassenzahl_norm_2026-11-30/KLASSEN.md) · [Summation](_proof-notes/abc_klassenzahl_norm_2026-11-30/SPURWERTE.md) · [Kontrollfall](_proof-notes/abc_klassenzahl_norm_2026-11-30/GRENZE.md). Für jede Klasse mit ungerader Primordnung r ist die ganzzahlige Form Tr(α(e₁X+e₂Y)ʳ) irreduzibel. Ihre Gleichung mit rechter Seite 8 hat für feste Daten endlich viele ganzzahlige Lösungen. [Beweis und Koeffizienten des Kontrollfalls](_proof-notes/abc_klassenzahl_norm_2026-11-30/SPURFORM.md).


## Nachtrag vom 30. November 2026 – Parität und Primstellen über dem Quadrat

MARKER: ABC-ZYKLOTOMISCHE-FASERN-20261130

**NACHTRAG [P 2026-11-30] – ERGÄNZT.** Für die Stellen t=kr+1 mit k>r und 2(k+1)≤3r schließt jede bei festem Exponentenrest mindestens ein Viertel der Einheiten aus. Reicht ihre Zahl N für 4ᴺ≥r²3ᴺ, sind die zugehörigen Primzahlbasen unabhängig von der Ordnung reziprok summierbar. Glatte Multiplikatoren erweitern das Verfahren für fast alle primen Exponenten über r²(log r)^A hinaus. [Satz](_proof-notes/abc_zyklotomische_fasern_2026-11-30/SIEB.md) · [Primzahlvorrat](_proof-notes/abc_zyklotomische_fasern_2026-11-30/MULTIPLIKATOREN.md) · [Zertifikate](_proof-notes/abc_zyklotomische_fasern_2026-11-30/BEISPIELE.md). Im gezielten Vergleich der 72 Exponenten mit H(r)<18 bis 20 000 erfüllen auf denselben Stellen r²<t≤4r² fünf alte und 59 neue Bilderprodukte die Schwelle. Die übrigen 13 erreicht das gewichtete Produkt bis 4r².


## Nachtrag vom 30. November 2026 – Alle Hilfsprimzahlen und der Modul des Exponenten

MARKER: ABC-AUSNAHMEEXPONENTEN-20261130

**NACHTRAG [P 2026-11-30] – ERGÄNZT.** Das große Sieb entfernt das frühere Modulbudget. Der Einheitentest modulo r² berechnet an derselben Basis q die Zahl der möglichen lokalen Klassen und gilt bis in ℤ_r. Außerhalb einer reziprok summierbaren Menge erzwingt jede Lösung C_r(ord_r q)P(r)>(log r)^B und q^(r−1)≢1 mod r². Bei ord_r(q)≤√r genügen neun kleine Stellen. Die Klassenzahl 132 und der Modul 121 entscheiden q=32 401 für sämtliche Exponenten. [Produktsieb](_proof-notes/abc_ausnahmeexponenten_2026-11-30/PRODUKTSIEB.md) · [Gemeinsamer Satz](_proof-notes/abc_ausnahmeexponenten_2026-11-30/VERZWEIGUNG.md) · [Ordnungsschwelle](_proof-notes/abc_ausnahmeexponenten_2026-11-30/ORDNUNG.md) · [Zahlenbeispiele](_proof-notes/abc_ausnahmeexponenten_2026-11-30/BEISPIELE.md).


## Nachtrag vom 30. November 2026 – Gemeinsamer Exponent an mehreren Primstellen

MARKER: ABC-GEMEINSAMER-EXPONENT-20261130

**NACHTRAG [P 2026-11-30] – ERGÄNZT.** Außerhalb einer reziprok summierbaren Menge von Primzahlbasen hat jeder tatsächlich auftretende Primexponent weniger als 18 kleine Hilfsprimzahlen. Nach Einbeziehung der Seltenheit dieser Exponenten genügt die kritische Gewichtsbedingung W_J(r)≤r^(−2)(log r)^B. 17 Stellen unter r^(32/17)(log r)^C reichen dafür aus. Für q=100 135 381 schließt ein leerer Schnitt zweier lokal nichtleerer Exponentenmengen alle Lösungen aus. [Beweis](_proof-notes/abc_gemeinsamer_exponent_2026-11-30/BEWEIS.md) · [Kritisches Gewicht](_proof-notes/abc_gemeinsamer_exponent_2026-11-30/GEWICHT.md) · [Zertifikat](_proof-notes/abc_gemeinsamer_exponent_2026-11-30/BEISPIEL.md).


## Nachtrag vom 30. November 2026 – Primzahlbasen bei wechselnden Exponenten

MARKER: ABC-POTENZKURVEN-20261130

**NACHTRAG [P 2026-11-30] – ERGÄNZT.** Für zusammengesetztes r und beliebiges p gibt es bei q≤X nur Oε(X^ε) Tupel. Außerhalb einer Menge von Primzahlen mit konvergenter Kehrwertsumme erzwingt jede R₃-Lösung primen Klassenzahlteiler log q/(400 log log q)<r<2522 log q und s>q^(1/5)/(log q)^81. Ein eigener Abstandstest schließt ganze Primzahlintervalle bereits für den ersten Punkt aus. [Beweis](_proof-notes/abc_potenzkurven_2026-11-30/POTENZKURVEN.md) · [Beispiel und Größenbereiche](_proof-notes/abc_potenzkurven_2026-11-30/FOLGERUNG.md). Die Klassenzahl 19 588 und die Moduln 167, 709, 1063 schließen die Basis q=1 000 000 009 vollständig aus. 348 konkrete Klassen modulo 125 862 389 schließen 59 und 83 als Teiler von r aus. [Restklassenbeweis](_proof-notes/abc_potenzkurven_2026-11-30/RESTKLASSEN.md).


## Nachtrag vom 30. November 2026 – reiner Primträger und 3-adische Eindeutigkeit

MARKER: ABC-REINTRAEGER-20261130

**NACHTRAG [P 2026-11-30] – ERGÄNZT.** Aus (a−α)=𝔔ˢ folgt ein Test für den ersten Punkt. q=1123 und 1213 scheitern modulo 9, q=1753 modulo 27. Bei q=3109 erzwingt der Tangentenvergleich (a,s)=(5,1) als einzige Lösung der Quintik bei s≥1. Damit entfallen alle vier Basen für den gesamten Rest R₃. [Strahlklassen](_proof-notes/abc_reiner_traeger_2026-11-30/STRAHLKLASSEN.md) · [Eindeutigkeit](_proof-notes/abc_reiner_traeger_2026-11-30/TANGENTEN.md).


## Nachtrag vom 30. November 2026 – Formenzyklus und frühere Stufen

MARKER: ABC-SIMULTAN-20261130

**NACHTRAG [P 2026-11-30] – ERGÄNZT.** Die Normform jeder Potenz des Primideals liefert auf der Lösungsstufe |B|≤8. Beim Abstieg gilt qᵗB≡8 mod 2pⁱ. Für dasselbe q und dieselbe zyklische Untergruppe, auch bei verschiedenen Erzeugern, erzwingt das s₂>3s₁/2. Der kleinste Imaginärteil im Zyklus ist exakt √(p−16/p^(r−1)). [Teilbeweis](_proof-notes/abc_simultan_2026-11-30/FORMENZYKLUS.md).


## Nachtrag vom 30. November 2026 – feste Spur und Approximationsrate

MARKER: ABC-SPURVERGLEICH-20261130

**NACHTRAG [P 2026-11-30] – ERGÄNZT.** Eine primitive Thuegleichung erfasst alle p je Klasse. Für nahe Basen mit 16(p−q)²<max(p,q) und v_q(b)≥2 erzwingt Bennett einen Primteiler von b außerhalb q. Der notwendige Vektor ist im Gitter der Tiefe k der einzige kürzeste bis auf Vorzeichen. Ridout liefert den logarithmischen Wachstumsquotienten 1 für jede feste Klasse. Zwei ohne GRH gelöste Quintiken schließen für q=1051 alle zulässigen p und jedes ganze b aus. [Hauptbeweis](_proof-notes/abc_spurvergleich_2026-11-30/SPUR_UND_MINIMUM.md) · [Wachstum](_proof-notes/abc_spurvergleich_2026-11-30/WACHSTUM.md) · [Rechnung](_proof-notes/abc_spurvergleich_2026-11-30/MAC_ERGEBNIS.json).


## Nachtrag vom 30. November 2026 – Quelle für die exakte Ordnung und ihr Verlauf im Ringklassenturm

MARKER: ABC-TOPOLOGIE-20261130

**NACHTRAG [P 2026-11-30] — PRÄZISIERT.** Bereits Akiko Ito (2011), §4, beweist die im vorigen Nachtrag verwendete genaue Ordnung r des konkreten Primideals. Die Ordnung des Primideals über p in ℤ+qⁿO_K ändert sich bei einer R₃-Lösung erstmals auf Stufe (s+1)/2. Bei festem q=3109 und r=5 realisiert Tschebotarjow jede vorgegebene endliche Länge des konstanten Anfangs ohne die zusätzliche Spur- und Primträgerbedingung. Die reelle Klassenrelation bei 2 charakterisiert die ungerade Integrallösbarkeit von pX²−qY²=16 und folgt schon aus einem Erzeuger der Norm p^r und Spur 8. [Beweise und Kontrollbeispiel](_proof-notes/abc_topologie_2026-11-30/RINGKLASSEN_UND_SPUR.md).


## Nachtrag vom 30. November 2026 – einseitiger Ausschluss q≤1000

MARKER: ABC-FESTES-LEVEL-20261130

Im Restfall p^r−q^s=16 ist q die Primzahlbasis der kleineren Potenz. Korollar 11.1 von Bennett–Siksek und ein vollständiges Zertifikat für sämtliche 143 Primzahlen 101≤q≤1000 liefern q>1000 bei beliebiger Größe von p. Alle 143 Klassenzahlen wurden unabhängig mit PARI/GP geprüft. Es entfallen 49 q unmittelbar durch die Klassenzahl, 54 durch die erzwungene Basis p=3 und 40 durch vollständige Restklassenprüfungen. Die Ordnung der konkreten Idealklasse ist r, auch bei wiederholten Primfaktoren. Für das Fenster genügt die veröffentlichte Klassenzahlteilbarkeit von Zhu–Wang. Bei q=181 reichen h=10 und der Test fünfter Potenzen modulo 181. [Teilbeweis](_proof-notes/abc_festes_level_2026-11-30/TEILBEWEIS.md) und [Zertifikat](_proof-notes/abc_festes_level_2026-11-30/zertifikat.json).


## NACHTRAG 2026-11-29 — Weg B (gekoppelt) und Interpolationsdeterminanten auf Nutzerentscheid; Fremdnotiz FH105 eingeordnet (Claude, Fable-geprüft)
MARKER: ABC_WEG_B_DETERMINANTEN_20261129

- **Gebunden:** die starke Exponentenfalle, r < e²⁵·log q und s < e²⁵·log p. Quelle ist Laurent 1994, Theorem 2, selbst gelesen. Fable: ACCEPT.
- **Intern bewiesen, Fable-geprüft, Fremdreview offen:** Lemma D1, die Produktschranke von Laurents Theorem 3. Es ist eine Methodenschranke und kein Satz über R.
- **Bedingt** auf Ribet, Irreduzibilität und Kraus-Tabellen, in Lauf 2 zusätzlich auf die Vorzeichenformeln:
  - R₃ hat kein Element, dessen beide Basen in [101, 1000] liegen.
  - Einseitig bleiben die Level 227, 359 und 883 offen.
- **Lokal, nachgeprüft:** Das Paarsieb sperrt für (5,7), (5,11) und (7,11) bei keinem Modul.
- **Offen:** Eingang (a), die Summenform; Eingang (b), ein uniformer Mechanismus. R bleibt BLOCKED_INPUT.
- **Beleg:** `_proof-notes/abc_claude_2026-11-29/WEG_B_UND_DETERMINANTEN.md`.

---

## NACHTRAG 2026-11-29 — Angriffsrunde (a)–(d) auf Nutzerauftrag (Claude)

MARKER: ABC_ANGRIFF_EINGAENGE_A_BIS_D_20261129

**NACHTRAG [C 2026-11-29] — Angriffsrunde auf die Eingänge (a)–(d)**, Nutzerauftrag 29.11.2026. Status: BLOCKED_INPUT, keine Reaktivierung.

- Neu ist G-b0: Lösungen mit s = 1 (3⁵ − 227, 5⁵ − 3109; auf der p-Seite 2203 − 3⁷) zeigen, dass kein einseitiges Levelsieb R sperrt. Eingang (b) ist deshalb auf „beide Level gekoppelt“ präzisiert.
- Die Literaturgates G-c und G-a sind im Suchumfang negativ.
- Die Stärkeordnung lautet: (a) und (d) implizieren R, die Umkehrung ist unbekannt; auf R eingeschränkt fallen sie mit R zusammen.
- Die Rangfolge bleibt unverändert.

Belege: `_proof-notes/abc_claude_2026-11-29/ANGRIFF_EINGAENGE_A_BIS_D.md` (PASS_ROUTE_UPDATE), Fable-Verdikt 5 in `FABLE_VERDIKT_ROUTE_R.md`. Visualisierung: privates Artifact „Lang–Waldschmidt im Gitter“.

---


## NACHTRAG 2026-11-29 — Ideenrunde über alle Routen, Inventur, Neubewertung (Claude)

MARKER: ABC_IDEENRUNDE_ALLE_ROUTEN_20261129

**NACHTRAG [C 2026-11-29] — Ideenrunde über alle Routen, Inventur, Neubewertung** (ABC-IDEENRUNDE-ALLE-ROUTEN-20261129). Status: BLOCKED_INPUT, keine Reaktivierung. Neu ist das PARTIAL_RESULT-Lemma [R-LOCAL-BLINDNESS] (Codex ACCEPT_WITH_CHANGES, umgesetzt) sowie der Wiedereintritt (d). Die Wand-These ist präzisiert, ihre universelle Fassung widerlegt. Die Rangfolge bleibt unverändert. Belege: `_proof-notes/abc_claude_2026-11-29/ROUTE_UPDATE_IDEENRUNDE.md`, `IDEENRUNDE_ALLE_ROUTEN.md`, `ROUTENINVENTUR_UND_NEUBEWERTUNG.md`.

Belege: `_proof-notes/abc_claude_2026-11-29/` (ROUTE_UPDATE_IDEENRUNDE.md, IDEENRUNDE_ALLE_ROUTEN.md, ROUTENINVENTUR_UND_NEUBEWERTUNG.md, REVIEW_CODEX_NEUBEWERTUNG.md, FABLE_VERDIKT_ROUTE_R.md). Eingetragen 29.11.2026 aus `pending-ROUTENKARTE_5-ABC-IDEENRUNDE-ALLE-ROUTEN-20261129.md` nach Freigabe des FH102-Integrationslocks.

---


## NACHTRAG 2026-11-29 — FH102: ursprünglicher B02-Preis und Endlichkeit

MARKER: FH102_ORIGINALPREIS_ENDLICHKEIT_20261129

**GLOBAL_GOAL: active.** Vier begrenzte Claims bleiben **PARTIAL_RESULT**. Tatsächlicher independent-review-pass-Review: 3 ACCEPT, 1 ACCEPT_WITH_CHANGES; sämtliche bezeichneten Auflagen lokal umgesetzt; keine zweite Anbieterprüfung. Endquelle `_proof-notes/abc_transfer_2026-11-29/FH102/FH102_AUSNAHMEBEWERTUNGEN_UND_ORIGINALER_B02_PREIS_REVIEWED.md`, SHA256 `48ec971bdfffa7ec0c6fb11d1840a8131f954a084e44c4b9019b82fcdcdc0111`; sichtbarer Review SHA256 `d89712eedd44d5ce38bf51a671e29250dc7e6e5ce8f1c28ecc3bbfbbba30d4b7`. Die tatsächliche Originaleingabe, das beobachtete Modell und die sichtbare Originalnachricht sind in OPUS_PROVENANCE.json und REVIEW_DECISIONS.json gebunden. Die konkrete Auflösung steht in `_proof-notes/abc_transfer_2026-11-29/FH102/REVIEW_RESOLUTION_FH102.md`. Enddokumentation: `_proof-notes/abc_transfer_2026-11-29/FH102/README_REVIEWED.md` und `_proof-notes/abc_transfer_2026-11-29/FH102/PROVENIENZ.md`. Fable bleibt dem Gesamtbeweisabschluss vorbehalten.

**Genau bezeichneter tatsächlicher Rest.** |p^r−q^s|=16 mit verschiedenen ungeraden Primzahlen p,q, ungeraden r,s≥5, gcd(r,s)=1 und 3∤rs; c=max(p^r,q^s), N=pq, d=P⁻(rs). Die Preisbehauptungen gelten ausschließlich für die tatsächlich semistabile Frey-Kurve beziehungsweise den festgelegten (−1)-Twist mit tatsächlichem Leiter N und dem ursprünglichen guten voll neuen vorzeichenfesten Hecke-Bildpreis m. Eine arithmetische Lösung wird nicht automatisch diesem geometrischen Umfang zugerechnet.

**Abgenommene vier Teilclaims.**

**[FH102-FULL-DEGREE-TRANSFER]** Im tatsächlichen ursprünglichen Frey-/Hecke-Vertrag von §1 gelten δ_(N,1)∣4m und a_cl≤16·163²rs·m. Unter dem zusätzlichen ursprünglichen guten lokalen FH98-Identitätsvertrag ist Θ=(a_cl)_E/m_E eine positive ganze Zahl; mit γ=u/v in gekürzter Form und k=4m/δ_(N,1) gilt vkΘ=4uT_E, also Θ∣4uT_E und Θ≤4·163²T_E. Die guten und ausgenommenen Faktoren werden gemeinsam genau einmal bezahlt. Diese Folgerung verwendet ausdrücklich Pastens Theorem 6.1 und den bezeichneten integralen Projektortransfer.

**[FH102-ORIGINAL-PRICE-LOWER]** Für jedes Element des tatsächlichen Restes aus §1 gilt a_cl≥κ·c/logc mit κ=e^(−4π)/2608 und m≥κ0·c·logp·logq/(logc)³≥κ0·c/(logc)³, wobei κ0=e^(−4π)/(16·163²·2608). Die Ableitung verwendet den normierten ersten Fourierkoeffizienten, die explizite Frey-Periodenfläche und den vollständigen Gradtransfer aus §2. Sie ist eine untere Schranke für den ursprünglichen Preis m, einschließlich aller Ausnahmebewertungen.

**[FH102-POLYNOMIAL-PRICE-FINITENESS]** Auf jeder bezeichneten Teilmenge U des tatsächlichen Restes impliziert eine uniforme Schranke m≤A N^B mit festen A≥1,B≥0 die Höhe c≤(K0 A)²N^(2B) und den Exponententeilerschnitt d≤4B+4log(K0 A)/log15, wobei K0=216e^(−3)/κ0. Für jedes ganze L gemäß (24) gilt c≤C_L aus (25); U ist endlich. Explizite A,B liefern eine explizite endliche arithmetische Obermenge und ein Höhenzertifikat, existentielle Konstanten allein kein numerisches Zertifikat. Die Aussage bleibt auf genau den tatsächlichen Umfang U beschränkt.

**[FH102-UNBOUNDED-HEIGHT-PRICE-ESCAPE]** Entlang jeder hypothetischen Folge im tatsächlichen Rest mit c→∞ gilt logm/logc→1 und logm/logN→∞; für jedes feste B≥0 gilt m/N^B→∞. Unter dem zusätzlichen ursprünglichen guten lokalen Vertrag gilt zugleich logΘ/logc→0. Damit kann eine solche Folge keinen uniformen polynomialen oberen Originalpreis besitzen. Es wird weder die Existenz einer unbeschränkten Folge noch die unbedingte Endlichkeit des Restes behauptet.

**Vollständige untere Preisrichtung.** Der integrale kompakte Vorzeichentransfer gibt δ_(N,1)∣4m. Mit Pastens Gleichung a_cl=δ_(1,N)=(u/v)Tδ_(N,1), T=4rs, und der reduzierten Zählerschranke u≤163² folgt a_cl≤16·163²rs·m. Die eigene Cuspstreifen-/Periodenrechnung liefert a_cl≥κc/logc mit κ=exp(−4π)/2608. Damit gilt

m≥κ0·c·logp·logq/(logc)³≥κ0·c/(logc)³, κ0=exp(−4π)/(16·163²·2608)>0.

Diese Richtung wird nicht aus der älteren oberen Schranke m≲Nc abgelesen. Sie benutzt den eigenständigen unteren klassischen Gradvergleich und den genau bezeichneten kompakten Transfer. Eine obere Schranke für m wird dadurch noch nicht bewiesen.

**Ausnahmequotient nur unter dem Zusatzvertrag.** Unter der zusätzlichen ursprünglichen guten lokalen Identität a_cl,G=m_G T_G und m∣a_cl ist Θ=(a_cl)_E/m_E eine positive ganze Zahl. Mit k=4m/δ_(N,1) gilt exakt vkΘ=4uT_E, also Θ∣4uT_E und Θ≤4·163²T_E≤16·163²rs. Die Faktoren T_G und T_E werden gemeinsam genau einmal als T bezahlt. Die Hauptuntergrenze für m benötigt diesen zusätzlichen lokalen Identitätsvertrag nicht. Insbesondere wird Θ weder mit γ=u/v noch mit einer anderen Hecke-Ordnungsquote gleichgesetzt; Ausnahmebewertungen werden nicht gestrichen.

**Effektiver Schluss aus einem oberen Preis.** Auf jeder bezeichneten Teilmenge U des tatsächlichen Restes impliziert m≤A N^B mit festen uniformen A≥1,B≥0 die explizite Höhe c≤(K0A)²N^(2B), K0=216exp(−3)/κ0, und d≤4B+4log(K0A)/log15. Ein entsprechend gewähltes ganzes L liefert über FH101 c≤C_L und eine explizite endliche arithmetische Obermenge. Explizite A,B ergeben ein numerisches Höhenzertifikat; bloß existentielle Konstanten allein ergeben kein ausgewiesenes numerisches Zertifikat. Die Mitgliedschaft in einer beliebigen U wird nicht als algorithmisch entscheidbar behauptet. Der Satz bleibt auf genau diesen tatsächlichen Umfang U beschränkt.

**Hypothetisch unbeschränkte Höhe.** Erst der FH101-Fixteilerschnitt liefert c→∞ ⇒d→∞ ⇒logc/logN→∞. Zusammen mit der FH102-Untergrenze und dem übernommenen FH99-Obervergleich folgt dann logm/logc→1 und m/N^B→∞ für jedes feste B≥0. Unter dem zusätzlichen ursprünglichen guten lokalen Vertrag gilt zugleich logΘ/logc→0. Die Existenz einer solchen Folge wird nicht behauptet. Eine uniforme polynomiale m-Obergrenze würde auf diesem Rest folglich bereits dessen Endlichkeit leisten; die Untergrenze selbst beweist diese Endlichkeit nicht.

**Historische und fachliche Grenze.** Der kompakte Vorzeichentransfer, Pastens Zählerschranke, der Periodenformfaktor und allgemeine Gradbrücken sind ältere Eingänge. FH46/FH49 enthalten bereits weitergehende allgemeine beziehungsweise asymptotische Gradvergleiche. FH102 verbindet die explizite dünne ursprüngliche Preisuntergrenze, den genau abgegrenzten Ausnahmequotienten und den FH101-Endlichkeitsschnitt. Dies ist eine präzise Zusammenschaltung vorhandener Eingänge; weder eine neue grundlegende Literaturmethode noch globale wissenschaftliche Priorität wird behauptet. Die frühere Geometrie wird nicht insgesamt erneut zertifiziert.

**Aktuelle Routenreihenfolge:** **R > B02 > CM > direkte Höhe > C40**. Die führende Route bleibt R. Ihr konkret gebundenes nächstes Minimalgate sowie genau ein Gate und eine Sprungbedingung je weiterer Route stehen im finalen Nachtrag `_proof-notes/abc_transfer_2026-11-29/FH102/ROUTE_UPDATE_FH102.md`. Die vier FH102-Teilclaims ändern weder diese aktuelle Priorität noch promovieren sie fremde oder anschließende Arbeit zu einem FH102-Claim.

**Offenes B02-Minimalgate, Rang 2 — BLOCKED_INPUT:** Den ursprünglichen vollständigen oberen Preis logm≤(2+ε)logN+O_ε(1) auf dem tatsächlichen Rest uniform in d aus einem neuen konkreten arithmetischen Eingang beweisen. FH102 präzisiert dessen notwendige Endlichkeitsfolge, bezahlt aber diese Obergrenze nicht.

**B02-Sprungbedingung:** Liefert der Kandidat nur einen weiteren unteren Preis, ältere Grad-/Idealidentitäten, feste-Grad-Konstanten oder den Primträger ohne das erforderliche obere Budget, bleibt allgemeines B02 BLOCKED_INPUT. Keine erneute Fixgradleiter und kein Reset verbrauchter Lockerungsbudgets; ein anderer Einstieg benötigt neue konkrete arithmetische Evidenz.

**Offene Gesamtgates.** Der allgemeine obere B02-Preis, die getrennt erforderliche Abdeckung des FH49-Vertrags und der abc-Gesamtbeweis bleiben offen. Auch die unbedingte Endlichkeit des ganzen arithmetischen Restes, eine vollständige Lösungsliste und die Existenz einer unbeschränkten tatsächlichen Familie werden nicht behauptet. Alle vier FH102-Claims bleiben PARTIAL_RESULT.

---


## NACHTRAG 2026-11-29 — Route R: Prüfstein, neue Route R, I2 eng terminal (Claude, Codex-geprüft, Fable-Richterspruch)

MARKER: ABC_ROUTE_R_I2_TERMINAL_20261129

**GLOBAL_GOAL: active.** Vier begrenzte Claims, alle **PARTIAL_RESULT**. Autor ist Claude Opus 5.5 (Sitzung b7915393).

Geprüft hat ein anderer Anbieter: Codex independent-review-pass, Session 01a226f4-fe87-7101-9eb4-ad8f8a0160bc, belegt durch codex_run_proof. Ergebnis: 2 ACCEPT und 3 ACCEPT_WITH_CHANGES; alle Auflagen sind umgesetzt.

Fable war in drei Rollen beteiligt: als Advisor bei der Rangänderung, bei der Buchung und als Richter im Dissens. Fable stammt vom selben Anbieter wie der Autor und ersetzt deshalb keinen Fremdreview.

Quellen in `_proof-notes/abc_claude_2026-11-29/`:
- R_PRUEFSTEIN_UND_ROUTE_R.md (`fc71e451dda67eaab185bda5c5514e835de00b553d9c333a9c81cc6e130d9ebf`)
- I2_DOPPELABSENKUNG_UND_PAARSIEB.md (`9b252edf787579b3b86346def622d4c68df918d5965cf251498eac68e6ad27d5`)
- R_RESTBASEN_UND_REALISIERUNG.md (`30cccc854bf56a7d7dc40051c3ea545e6d288537479af6de2a9f7854ab1e90d6`)
- ROUTE_UPDATE_R.md (`089e9cc915f4f2b2df836ba453ffabbea05225e9ae85c6e1a4bea6056ad0fafa`, PASS_ROUTE_UPDATE)
- FABLE_VERDIKT_ROUTE_R.md
- REVIEW_CODEX_R.md

**[R-FREY-REALIZATION]** (Codex ACCEPT) Jedes Element von R hat eine semistabile Frey-Kurve mit Leiter pq, guter Reduktion bei 2 und Δ_min = p^{2r}q^{2s}. Damit gilt R = R^F. Grundlage ist die FH99-§4-Normierung mit (A, B) = (qˢ, 16) bzw. (−pʳ, 16).
**[R-RESIDUE-FILTER]** (Codex ACCEPT) Wegen q ≥ 101 gilt pʳ ≢ 16 mod t für jede ungerade Primzahl t ≤ 97 mit t ≠ p und qˢ ≢ −16 mod t für jede ungerade Primzahl t ≠ p. Daraus folgt: p ≢ 1 mod 3, p ≢ 1 mod 5 und p ≢ −1 mod 17. Die Basen 37, 41 und 73 fallen damit weg.
**[R3-GENUS0-BASE]** (Codex ACCEPT_WITH_CHANGES, umgesetzt) Es gibt kein Element von R mit p ∈ {3, 5, 7, 13}, bei dem s einen Primteiler ℓ′ ≥ 5 hat. Grund: Die Absenkung auf Level p führt auf X₀(p) vom Geschlecht 0 (Ribet Thm. 8.2, Serre Prop. 4–5). Auf R₃ ist p der Basis der größeren Potenz damit ≥ 101, gleich 17 oder gleich 89 mit s > 1000; außerdem gilt N ≥ 1717.
**[I2-PAIRSIEVE-28]** (numerisch, Codex ACCEPT_WITH_CHANGES, umgesetzt) Für die 28 Paare aus Primzahlen ≤ 23 liefert das Paarsieb mit Primzahlmoduln bis zur Weil-Grenze keine Sperre. Geprüft wurden 352 Tests; Codex hat sie unabhängig nachgerechnet.

**Nebenbefunde ohne eigenen Claim:**
- Exponentenfalle r ≪ log q und s ≪ log p (Laurent 1994, Satz 2, nach Codex; bibliografisch geprüft).
- Für p = 17 gilt r ≡ 1 mod 4, falls s einen Primteiler ≥ 7 hat (a₅-Vergleich mit 17a, nachgerechnet).
- Auf R₃ gilt uniform a₂ ∈ {±1}, a₃ = 0, a₅ ∈ {±2} und a₇ ∈ {0, ±4}.

**Beweise:** [Prüfstein](_proof-notes/abc_claude_2026-11-29/R_PRUEFSTEIN_UND_ROUTE_R.md) · [I2](_proof-notes/abc_claude_2026-11-29/I2_DOPPELABSENKUNG_UND_PAARSIEB.md) · [Restbasen](_proof-notes/abc_claude_2026-11-29/R_RESTBASEN_UND_REALISIERUNG.md) · [Codex-Review](_proof-notes/abc_claude_2026-11-29/REVIEW_CODEX_R.md) · [Fable](_proof-notes/abc_claude_2026-11-29/FABLE_VERDIKT_ROUTE_R.md) · Claims-Entwurf `_claims/drafts/abc_route_r_claude_20261129.json` (Linter: 0 Befunde für die 4 neuen Claims).

---

## NACHTRAG 2026-11-29 — C1: B02 auf R₃ ist ein Pillai-Spezialfall (Claude, Codex-geprüft)

MARKER: ABC_C1_B02_PILLAI_EINORDNUNG_20261129

**GLOBAL_GOAL: active.** Acht begrenzte Claims, alle **PARTIAL_RESULT**. Autor ist Claude Opus 5.5 (Sitzung b7915393). Geprüft hat ein anderer Anbieter: Codex independent-review-pass in zwei Läufen (Sessions 01a22652-7847-7b30-8e17-63180be69a1c und 01a2265c-b16d-7e80-9e0a-f992e5f623a0, beide durch codex_run_proof belegt). Ergebnis: 4 ACCEPT, 4 ACCEPT_WITH_CHANGES; alle Auflagen sind lokal umgesetzt. Quellen in `_proof-notes/abc_claude_2026-11-29/`: C1_PREISFORMEL_UND_KLEINBASIS_SCHNITT.md (SHA256 `23ae307a93b3c7e68f2d6efe0b8c732e443b053033f8786b06a9b0b36dfadc3d`), C2B_GROSSBASIS_SCHNITT_UND_PILLAI_EINORDNUNG.md (SHA256 `1e351e7a28faf5f1c23c9f21f0eaeb8401754e1c977916fc0ca3f5cabffaa0c2`), ROUTE_UPDATE_C1.md (SHA256 `460f883abdeb4cdc90072b0fd785c3f69d2740eede271764138029edf04b561e`, PASS_ROUTE_UPDATE).

**[C1-A-TWO-SIDED-PRICE]** Auf tatsächlichen semistabilen Frey-Kurven des FH99-Vertrags mit Leiter N=pq gilt log m = log c + log N + O(log log c) mit absoluten effektiven Konstanten. Untere Seite: FH99 m·e_f∈B mit Zielwert m, FH90/Pasten Lemma 5.6 δ_{N,1}∣4m, Pasten (9)/Thm. 6.1 γ≤163², T_N=4v_p v_q, FH25/Watkins.
**[C1-B-R3-POINTWISE-PRICE] / [C1-B-R3-EQUIVALENCE]** Auf R₃^F gilt log m ≥ (47/12)log N − 12 log log N − C. B02 mit A<47/12 ist dort äquivalent zur Endlichkeit von R₃^F, mit dem FH101-Fluchtschluss sogar für jedes feste A. Ein direkter oberer m-Preis würde den Höhenabschluss implizieren; er ist kein leichterer unabhängiger Weg.
**[C2-SMALL-BASE-CUT] / [C2-R-SMALLER-BASE]** Bennett–Siksek (ANT 17, 2023) Theorem 1 mit x=4: qˢ+16=pʳ, q<100 ⇒ (11,1,3,3). In R ist die kleinere Basis ≥101.
**[C2B-LARGE-BASE-CUT] / [C2-R-BOTH-BASES]** Theoreme 2/3 mit y=−q: Die größere Basis liegt nicht in L₄∪{97}. Für p∈{41,73,89} gilt s>1000. Die größere Basis ist also ≥101, oder sie liegt in {3,5,17,37}, oder in {41,73,89} mit s>1000. Auf R₃^F gilt N≥303.
**[PILLAI-R-PLACEMENT]** (bedingt) Waldschmidt Conj. 2.6 ⇒ R endlich. Lang–Waldschmidt 2.5 mit m=2 und irgendeinem festen Höhenexponenten κ ⇒ R endlich (mit FH101). Die eingesetzte Produktschranke liefert keine uniforme Höhenschranke. Das ist kein Unmöglichkeitssatz.

**Strukturelle Einsicht.** Es gilt abc ⇒ Waldschmidt 2.6 ⇒ R endlich. Jeder abc-Beweis muss die Endlichkeit von R deshalb mitleisten, gleich auf welcher Route. Eine Ausweichroute bringt hier keinen Rangvorteil. Auf R₃ ist das B02-Gate genau dieses Pillai-Spezialproblem (k=16, Primbasen).

**Beweise:** [C1](_proof-notes/abc_claude_2026-11-29/C1_PREISFORMEL_UND_KLEINBASIS_SCHNITT.md) · [C2-B](_proof-notes/abc_claude_2026-11-29/C2B_GROSSBASIS_SCHNITT_UND_PILLAI_EINORDNUNG.md) · [Reviews](_proof-notes/abc_claude_2026-11-29/REVIEW_CODEX_C1.md), [C2B-Review](_proof-notes/abc_claude_2026-11-29/REVIEW_CODEX_C2B.md) · [Auflösung](_proof-notes/abc_claude_2026-11-29/REVIEW_RESOLUTION_C1.md) · Claims-Entwurf `_claims/drafts/abc_c1_claude_20261129.json`.

---

## NACHTRAG 2026-11-29 — FH101: effektive Höhen und Exponententeiler

MARKER: FH101_EFFEKTIVE_EXPONENTENTEILER_20261129

**GLOBAL_GOAL: active.** Vier begrenzte Claims bleiben **PARTIAL_RESULT**. Tatsächlicher independent-review-pass-Review: 3 ACCEPT, 1 ACCEPT_WITH_CHANGES; sämtliche bezeichneten Auflagen lokal umgesetzt; keine zweite Anbieterprüfung. Quelle `_proof-notes/abc_transfer_2026-11-29/FH101/FH101_EFFEKTIVE_HOEHEN_UND_EXPONENTENTEILER_REVIEWED.md`, SHA256 `eadebeeb07f3052bfee9bd1510ca2db7c180aa1b23bd4f690d1bdceb145c79e5`; sichtbarer Review SHA256 `d3306fc963f968be01749546e9687cc834878f8d242729ebd2b6c7b1628f52dd`. Der tatsächliche Review ist mit ursprünglicher Eingabe, Modell und sichtbarer Originalnachricht in OPUS_PROVENANCE.json und REVIEW_DECISIONS.json gebunden; lokale Umsetzungen stehen in REVIEW_RESOLUTION_FH101.md. Fable bleibt dem Gesamtbeweisabschluss vorbehalten.

**Abgenommener Umfang.** Der veröffentlichte Vertrag von Bérczes–Evertse–Győry (2013), Theoreme2.1/2.3, wird für X^D±16 mit ganzem D≥3 vollständig spezialisiert. Für jeden festen Grenzwert L≥3 ist der Teilumfang mit d=P⁻(rs)≤L effektiv endlich; insbesondere ist der gesamte Kubikzweig 3∣rs bezahlt, einschließlich zusammengesetzter Exponenten. Die arithmetische Aussage verlangt keine Primalität des substituierten X.

**[FH101-FIXED-DEGREE-HEIGHT]** Für jede feste ganze Zahl D≥3 und alle ganzen Zahlen X,Y,k mit X,Y≥2, k≥3 und |X^D−Y^k|=16 gilt k≤M_D, max(logX,logY)≤H_D und max(X^D,Y^k)≤C_D, mit den expliziten Konstanten aus (2). Die Funktionen M_D,H_D,C_D wachsen monoton für D≥3; für jedes feste D ist die Lösungsmenge effektiv endlich.

**[FH101-BOUNDED-PRIME-CUTOFF]** Für jede Lösung des Kerns (1) und jeden Primteiler ℓ von rs gilt c≤C_ℓ. Insbesondere ist für jede feste ganze Zahl L≥3 die Teilmenge mit d=P⁻(rs)≤L effektiv endlich und erfüllt c≤C_L. Der gesamte Zweig 3∣rs erfüllt c≤C_3, wobei M_3=90^120·16^33, H_3=18^(378 M_3^3)·16^(216 M_3^2) und C_3=exp(3H_3)+16.

**[FH101-ESCAPE-QUANTIFIER]** Für jede Lösung von (1), mit d=P⁻(rs) und N=pq, gilt log log log c≤702·d·log d und log c/log N≥rs/(r+s)≥d/2. Entlang jeder hypothetischen Folge solcher Lösungen mit c→∞ müssen deshalb d→∞ und log c/log N→∞ gelten. Falls auf einer Teilmenge U des Kerns feste Konstanten A≥1,B≥0 die Schranke c≤A N^B erfüllen, ist dort d≤2B+2logA/log15 und U endlich; bei expliziten A,B ist diese Endlichkeit effektiv. Umgekehrt erfüllt jede endliche Teilmenge U des Kerns c≤A·N^0 mit A=max(1,max_U c), für leeres U mit A=1. Diese Umkehrung ist eine reine Existenzaussage. Ein numerisches Zertifikat erfordert ein explizit bekanntes Maximum oder eine explizit bekannte obere Höhenschranke; die bloße Endlichkeit von U liefert es nicht. Dies behauptet weder die Existenz einer unbeschränkten Folge noch eine untere Schranke für den ursprünglichen B02-Preis.

**[FH101-B02-CUBIC-BUDGET]** Unter dem ursprünglichen tatsächlichen semistabilen Frey-/Hecke-Vertrag von FH99 gilt auf dem Kern (1) für jede feste ganze Zahl L≥3 und den Teilumfang d=P⁻(rs)≤L das vollständige Budget m_B02≤(326 C_L/π)N(1+log N)^3≪_(L,ε)N^(1+ε). Insbesondere gilt dies mit der absoluten Konstante C_3 auf dem gesamten Kubikzweig 3∣rs. Zusammen mit dem übernommenen FH100-Budget bleibt nach diesem Kubikschnitt nur der notwendige Rest (5) offen; das allgemeine B02-, FH49- und abc-Ziel bleibt aktiv.

**Konstanten und vollständiger Originalpreis.** M_D=(10D²)^(40D)16^(11D), H_D=(6D)^(14M_D³D³)16^(8M_D²D³), C_D=exp(DH_D)+16. Auf dem tatsächlichen semistabilen Frey-Zweig mit quadratfreiem Leiter N=pq bleibt m|a_cl=d₀≤(163/π)σ₁(N)c(1+logN)³ der getrennte FH99-Import. Mit c≤C_L und σ₁(N)≤2N folgt m≤(326C_L/π)N(1+logN)³ ≪_(L,ε)N^(1+ε), einschließlich aller ursprünglichen Ausnahmebewertungen. Die originale Hecke-Bildordnung, Semistabilität und die Modularitäts-, Norm-, Perioden-, Isogenie-, Minimalisierungs- und Manin-Eingänge bleiben sichtbar. Eine arithmetische Primzahlpotenzlösung wird nicht automatisch als Frey-Modell behandelt.

**Verbleibender notwendiger Rest nach dem Kubikschnitt.** |p^r−q^s|=16, verschiedene ungerade Primzahlen p,q, r,s≥5 ungerade, gcd(r,s)=1 und 3∤rs. Für jeden weiteren festen L ist der d≤L-Vertrag bereits mitbewiesen; ein offener uniformer Quantor liegt bei wachsendem d. Die früheren FH100-Teilklassen und ihr N^(2+ε)-Budget bleiben erhalten.

**Quantorgrenze.** logloglogc≤702dlogd und logc/logN≥rs/(r+s)≥d/2. Eine hypothetische Folge c→∞ würde d→∞ und logc/logN→∞ erzwingen; ihre Existenz wird nicht behauptet. Für jede betrachtete Teilmenge U des Kerns würde eine uniforme Höhe c≤A N^B mit festen A≥1,B≥0 bereits d≤2B+2logA/log15 und damit Endlichkeit von U liefern; explizite Konstanten machen diese effektiv. Ein Höhensatz nur für den tatsächlichen Frey-Teil beweist nicht Endlichkeit aller arithmetischen Lösungen. Eine obere Schranke m≤Konstante·N·c liefert keine untere Schranke für m.

**Historischer Filter.** FH46 hatte Schinzel–Tijdeman bereits für andere feste Polynome eingesetzt. Der neue Inhalt ist der konkrete ±16-/Gradvertrag, dessen explizite Quantorgrenze und Rücktransfer. Der FH100-Kubik-DRAFT wird erst durch diese eigene Abnahme zum Resultat. Ein Primärartikel mit festem Primparameter und ein Eindeutigkeitssatz je festem Primzahlpaar liefern ohne zusätzliche uniforme Kontrolle keinen Preis für variable Grundzahlen. Dieser begrenzte Quellenfilter behauptet keine erschöpfende Literaturabwesenheit.

**Genau ein nächstes B02-Minimalgate — BLOCKED_INPUT:** Einen neuen uniformen Vertrag für den ursprünglichen vollständigen Preis m auf dem tatsächlichen Rest mit wachsendem d gewinnen. Der vorhandene lokale Idealvertrag verlangt log((a_cl)_G)−log((n₁n₂)_G)+log m_E≤(2+ε)logN+O_ε(1), mit allen Ausnahmebewertungen und unverändertem Originalideal. Jeder Quellensatz muss seine Abhängigkeit von Primgrundzahlen, Exponenten, Grad, S und Höhe offenlegen. Ein direkter m-Preis darf unabhängig vom groben c-Preis entstehen.

**Sprungbedingung:** Bleibt der Kandidat vom unbeschränkten Grad, einer fixierten Primgrundzahl oder einer nicht bezahlten Höhe abhängig, bleibt allgemeines B02 BLOCKED_INPUT. Keine neue D=5,D=7-Leiter und kein Reset der verbrauchten allgemeinen Lockerungsrunde; Wiedereinstieg erst mit neuem konkreten uniformen Eingang.

**Offene Gesamtgates.** Allgemeines B02, der getrennte Nachweis einer unbeschränkten tatsächlichen Familie, globale FH49-Abdeckung und der abc-Gesamtbeweis bleiben offen. Der kompakte Gradtransfer δ_(N,1)∣4m ist ein älterer separater Import. Keine Leere des Kubikzweigs, keine vollständige Lösungsliste und keine Endlichkeit des ganzen arithmetischen Restes werden behauptet.

**Route:** B02 > CM > direkte Höhe > C40. Die vollständigen Minimalgates und Sprungbedingungen bleiben in `_proof-notes/abc_transfer_2026-11-29/FH101/ROUTE_UPDATE_FH101.md` mit dem tatsächlichen Review gebunden. Ein lokaler Abschluss ändert die offenen Gesamtgates nicht.

---


## NACHTRAG 2026-11-29 — FH100: Typ II geschlossen, rein ungerader Restkern

MARKER: FH100_TYP_II_ABSCHLUSS_20261129

**GLOBAL_GOAL: active.** Vier begrenzte Claims bleiben **PARTIAL_RESULT**. Tatsächlicher independent-review-pass-Review: 3 ACCEPT, 1 ACCEPT_WITH_CHANGES; sämtliche bezeichneten Auflagen lokal umgesetzt, keine zweite Anbieterprüfung. Quelle `_proof-notes/abc_transfer_2026-11-29/FH100/FH100_LTE_TYP_II_UND_REIN_UNGERADER_REST_REVIEWED.md`, SHA256 `56d1c9e95acb3a0a020465b1b646aa662fd4ba28747c4bf7e0fa965503c1f5c0`; sichtbarer Review SHA256 `f3a23218b8ef122c32c92bb6616e46f9818441dfe9b96af68d51c5f490d4e168`. Original-/Endfassung, tatsächliche Reviewnachricht und etwaige lokale Auflagenumsetzung sind in REVIEW_DECISIONS.json, OPUS_PROVENANCE.json und REVIEW_RESOLUTION_FH100.md getrennt gebunden. Fable bleibt gemäß Nutzerentscheidung dem Gesamtbeweisabschluss vorbehalten.

**Vertrag und tatsächlich abgenommener Umfang.** Arithmetische Ausschlüsse gelten für die bezeichneten Primzahlpotenzgleichungen. Der Budgettransfer setzt zusätzlich das positive primitive Tripel a+b=c und die tatsächliche semistabile Frey-Kurve beziehungsweise den bezeichneten (−1)-Twist mit quadratfreiem Zweiprimleiter N voraus. Eine bloße Primzahlpotenzlösung wird nicht automatisch als solches Modell behandelt.

**[FH100-LTE-REDUCTION]** Für verschiedene ungerade Primzahlen p,q, r≥1 und ungerades s≥3 besitzt q^s+1=16p^r keine Lösung, und q^s−1=16p^r erzwingt q=17.

**[FH100-TYPEII-CLOSURE]** Für verschiedene ungerade Primzahlen p,q und ganze r,s≥2 besitzt |q^s−16p^r|=1 keine Lösung; insbesondere erfüllt jeder tatsächliche Typ-II-Fall des FH99-Vertrags min(r,s)=1.

**[FH100-TYPEI-SQUARE]** Für positive ungerade ganze Zahlen X,Y und ungerades n≥3 besitzt X²+16=Y^n keine Lösung; daher ist im schwierigen Typ-I-Rest des FH99-Vertrags auch der kleinere Primzahlpotenzterm kein Quadrat.

**[FH100-B02-ODD-CORE]** Unter dem ursprünglichen tatsächlichen semistabilen Frey-/Hecke-Vertrag und dem getrennt übernommenen FH99-Höhenpreis gilt das vollständige Budget m≤(5542/π)N²(1+log N)³≪_ε N^(2+ε) für alle realisierten geraden Zweiprimleiter, alle realisierten ungeraden Typ-II-Fälle, die ungeraden Typ-I-Fälle mit min(r,s)=1 und die beiden zusätzlichen Tripel (1,15,16),(9,16,25). Jeder hiervon nicht erfasste tatsächliche ungerade Zweiprimfall liegt notwendig in |p^r−q^s|=16 mit r,s≥3 ungerade und gcd(r,s)=1; für diesen Rest wird kein höhenfreies Budget behauptet.

**Preis und Importgrenze.** Der ursprüngliche FH99-Hecke-Preis m|a_cl=d₀≤(163/π)σ₁(N)c(1+log N)³ bleibt separat übernommener Input. Für die budgetierten Zweige gelten c≤17N und σ₁(N)≤2N; damit lautet das vollständige Teilbudget m≤(5542/π)N²(1+log N)³≪_εN^(2+ε). Erfasst sind alle realisierten geraden Zweiprimleiter, sämtliche realisierten ungeraden Typ-II-Fälle, die ungeraden Typ-I-Fälle mit min(r,s)=1 und die zusätzlichen Tripel (1,15,16),(9,16,25). Die zugehörigen Geometrie-, Modularitäts-, Norm-, Perioden-, Isogenie- und Manin-Eingänge werden durch FH100 nicht neu zertifiziert.

**Heutiger schwieriger Rest.** Jeder noch nicht budgetierte tatsächliche ungerade Zweiprimfall liegt notwendig in |p^r−q^s|=16 mit r,s≥3 ungerade und gcd(r,s)=1. Für diesen gesamten Rest wird weiterhin kein höhenfreies Budget behauptet. Typ II mit r,s≥2 ist ausgeschlossen; der kleinere Quadratfall von Typ I wird durch die ausdrücklich geprüfte Cohn-Anwendung ausgeschlossen. Die Reduktion der Basis17 verwendet Bugeaud–Mignotte–Roy, Theorem1, nach Wahl eines Primteilers des Potenzexponenten; Cohns Alternativen einschließlich des Lucas-/BHV-Eingangs werden nicht durch eine bloße elementare Gaußzahlfaktorisierung ersetzt.

**Historischer Filter und Quellenrolle.** Der ursprüngliche Preis, tatsächliche Leitervertrag, Typentabelle, bereits budgetierte Randzweige und ausgeschriebene Lebesgue-Beweis stammen aus der exakt gebundenen FH99-Endfassung. Der gemeinsame Exponenten-ggT-Mechanismus wird nicht als neue allgemeine Methode ausgegeben. FH100 verbindet den aus dem FH99-DRAFT ausgearbeiteten LTE-Schritt mit den genau spezialisierten veröffentlichten Sätzen von BMR und Cohn. Bennett–Levin dient als Literaturabgleich. Eine globale historische Abwesenheit oder Literaturpriorität wird nicht behauptet.

**Genau ein nächstes B02-Minimalgate — DRAFT, außerhalb der vier FH100-Reviewclaims:** Den separaten BEG-Kubikanschluss in NEXT_GATE_CUBIC_SOURCE.md eigenständig abnehmen. Für den Teilumfang 3|rs des weiterhin bestehenden Restes |p^r−q^s|=16 soll der veröffentlichte Vertrag von Bérczes–Evertse–Győry über die Polynome X³±16 (Theoreme2.3 und2.1) eine absolute explizite Exponenten-/Höhenschranke und danach den Transfer auf den ursprünglichen FH99-Preis liefern. Kanonische Quellenidentität, alle Parameter und derselbe tatsächliche Frey-Vertrag sind separat zu binden. Die für 3|r verwendete Einsetzung x=p^(r/3) und die vertauschte Orientierung gehören in diese künftige Abnahme. Dieser Anschluss ist noch kein heutiges Resultat und ändert die gerade registrierte Restliste nicht.

**Sprungbedingung:** Lässt sich dieser konkrete Quellen-/Parametervertrag nicht bestätigen, bleibt der heutige Rest unverändert und allgemeines B02 BLOCKED_INPUT. Auch eine spätere erfolgreiche Abnahme eines festen kubischen Teilumfangs ersetzt weder die Kontrolle wachsender Exponenten noch eine belegte unbeschränkte tatsächliche Familie. Ein anderer Ansatz benötigt einen neuen konkreten Eingang, keinen Lockerungsrundenreset.

**Offene Gesamtgates.** Allgemeines B02, die ausdrücklich nachzuweisende Unbeschränktheit einer tatsächlichen Familie, globale FH49-Abdeckung und der abc-Gesamtbeweis bleiben offen. Der ältere kompakte Gradtransfer δ_(N,1)|4m ist ein getrennter Import; er wird durch FH100 nicht neu bewiesen. Keine Existenz, Unendlichkeit, vollständige Lösungsliste oder Endlichkeit des gesamten Restkerns wird behauptet.

**Route:** B02 bleibt Rang1; das allgemeine Gate bleibt BLOCKED_INPUT. Die gesonderte Routenentscheidung mit allen weiteren Rängen, Gates und Sprungbedingungen steht in `_proof-notes/abc_transfer_2026-11-29/FH100/ROUTE_UPDATE_FH100.md`. Diese Datei wurde separat von Root erstellt und über REVIEW_DECISIONS.route_update mit ihrem tatsächlichen Hash gebunden.

---


## NACHTRAG 2026-11-29 — FH99: volles B02-Teilbudget und ungerader Restkern

MARKER: FH99_B02_VOLLBUDGET_20261129

**GLOBAL_GOAL: active.** Vier Claims bleiben **PARTIAL_RESULT**. Tatsächlicher independent-review-pass-Review: 2 ACCEPT, 2 ACCEPT_WITH_CHANGES; alle bezeichneten Auflagen lokal umgesetzt, keine zweite Anbieterprüfung. Quelle `_proof-notes/abc_transfer_2026-11-29/FH99/FH99_VOLLES_B02_TEILBUDGET_UND_UNGERADER_RESTKERN_REVIEWED.md`, SHA256 `b6c3c7995db2ee4f32caa55f9e97c4f61f7b34287a14c4d7c87f28c57e47384d`; Original-/Endfassung und sichtbarer Review getrennt in `REVIEW_DECISIONS.json`, `OPUS_PROVENANCE.json`, `REVIEW_RESOLUTION_FH99.md` gebunden. Fable bleibt gemäß Nutzerentscheidung dem Gesamtbeweisabschluss vorbehalten.

Für die tatsächliche semistabile Frey-Kurve eines positiven primitiven Tripels a+b=c, einschließlich des bezeichneten (-1)-Twists, mit quadratfreiem Leiter N gilt für den **ursprünglichen** voll neuen festen guten Vorzeichenpreis:

\[
m\mid a_{\rm cl}=d_0\le \frac{163}{\pi}\sigma_1(N)c(1+\log N)^3.
\]

Die volle klassische Hecke-Bildordnung einschließlich Altformen und Uq surjiziert auf die ursprüngliche Vorzeichenordnung; diese globale Teilbarkeit kontrolliert jede Bewertung, auch 2,3 und Leiterprimzahlen. Die obere Norm ist direkt über sämtliche Atkin–Lehner-Nebenklassen und Hasse-Koeffizienten bezahlt; PeriodenFLÄCHE, Minimalisierung, optimale Isogenie und Manin-Konstante sind getrennt festgelegt.

Das komplette Budget m≪epsilon N^(2+epsilon) gilt nun für jeden realisierten geraden Zweiprimleiter N=2p sowie für die ungeraden Zweiprimtypen I/II mit mindestens einem Exponenten1 und die Fälle (1,15,16),(9,16,25). Dort ist c≤17N. Für N=2p gilt n_p=2,n_2=2u−8,H_E∈{2,6}, Ausnahmesupport={2,3,p}; alle Ausnahmebewertungen bleiben im oberen Preis enthalten. Die historischen Höhen-/Periodeneingänge werden nicht als neu ausgegeben. Eine unendliche oder nachgewiesen unbeschränkte Familie wird nicht behauptet.

Bei ungeradem N=pq erzwingt gute Reduktion bei2 genau v2(abc)=4. Nach vollständiger Primträgerverteilung, Quadratfaktorisierungen und dem ausgeschriebenen Lebesgue-Beweis bleiben im schwierigen Zweiprimkern |p^r−q^s|=16 mit r,s≥2 und ungeradem Exponenten≥3 des größeren Terms, oder |q^s−16p^r|=1 mit r,s≥3 beide ungerade. Die tatsächliche Semistabilitätsbedingung bleibt Voraussetzung. Für diesen Rest wird keine höhenfreie Schranke behauptet.

**Historischer Filter:** FH25 enthält den klassischen Modulgrad-/Periodenvergleich, FH49 die gesamte N=2p-Randhöhe, FH44/FH46 die Zweiernormalisierung und FH46 den Lebesgue-Eingang sowie den gemeinsamen Exponenten-ggT. Diese werden wiederverwendet. Der begrenzte neue Zusammenschluss betrifft den originalen Vorzeichenpreis, sämtliche Ausnahmebewertungen und die exakte Restlokalisierung. Keine Literaturpriorität und keine neue allgemeine abc-Höhe werden behauptet.

**Genau ein nächstes B02-Minimalgate:** Den nach dem FH99-Review ausgeschriebenen LTE-Anschlusskandidaten eigenständig abnehmen: Für verschiedene ungerade Primzahlen p,q und ungerades s≥3 soll q^s+1=16p^r unmöglich sein, während q^s−1=16p^r nur q=17 zulassen soll. Der vollständige Kandidatenbeweis steht in `NEXT_GATE_TYP_II_LTE_CANDIDATE.md`; er gehört ausdrücklich nicht zu den vier FH99-Reviewclaims. Historischer Filter und eigener fachlicher Opus-Review müssen vor einer stärkeren registrierten Restlistenänderung folgen. **Sprungbedingung:** Scheitert diese konkrete Faktorisierungs-/Bewertungsrechnung oder erweist sie sich als vollständig bereits erledigt, ohne den aktuellen Rest zu verbessern, bleibt das allgemeine B02-Gate BLOCKED_INPUT; einen anderen Ansatz nur mit neuem konkretem Eingang und ohne Lockerungsrundenreset aufnehmen.

Das größere alte Ziel bleibt unverändert offen: ein unabhängiges vollständiges B02-Budget auf einer ausdrücklich nachgewiesen unbeschränkten tatsächlichen Familie und darüber hinaus die globale FH49-Abdeckung. Der neue minimale Fallenschnitt ist keine Erfüllung dieses Existenz-/Abdeckungsgates. Der kompakte Transfer delta_(N,1)|4m bleibt ein separat übernommener älterer Projektinput.

**Rangfolge:** B02 > CM > direkte Höhe > C40. Für jede Route genau ein Gate und eine Sprungbedingung in `_proof-notes/abc_transfer_2026-11-29/FH99/ROUTE_UPDATE_FH99.md`. GLOBAL_GOAL bleibt active; allgemeines B02, FH49 und abc bleiben offen.

---


## NACHTRAG 2026-11-28 — FH98: Frey-Residualhypothesen und genaue Kongruenzausnahmen

MARKER: ABC-FH98-B02-RESIDUAL-HYPOTHESES-20261128

**GLOBAL_GOAL: active.** Vier ausgeschriebene arithmetische Claims bleiben **PARTIAL_RESULT**. Tatsächliches independent-review-pass-Gutachten: 1 ACCEPT, 3 ACCEPT_WITH_CHANGES; konkrete Auflagen in REVIEW_RESOLUTION_FH98.md aufgelöst; Quelle `_proof-notes/abc_transfer_2026-11-28/FH98/FH98_FREY_RESIDUALBEDINGUNGEN_UND_KONGRUENZAUSNAHMEN_REVIEWED.md`, SHA256 `eac589226529543501cad7dfa66bc731c06c2d048cda4241766988b4b4bff0cb`. Modell- und Antwortbindung: `_proof-notes/abc_transfer_2026-11-28/FH98/OPUS_PROVENANCE.json`; Einzelauflösung: `_proof-notes/abc_transfer_2026-11-28/FH98/REVIEW_RESOLUTION_FH98.md`. Kein Fable-Aufruf; Fable bleibt für den Abschluss eines Gesamtbeweises reserviert.

Für die ursprüngliche rationale Frey-Kurve mit voller rationaler 2-Torsion und quadratfreiem Leiter \(N=q_1q_2\) gilt: \(E[\ell]\) ist für jede Primzahl \(\ell\ge5\) absolut irreduzibel; bei semistabiler Reduktion an \(\ell\) bleibt dies über \(\mathbb Q(\sqrt{(-1)^{(\ell-1)/2}\ell})\) erhalten. Die in FH95 offene Residualvoraussetzung ist damit für diesen Scope bezahlt. Setze \(n_i=v_{q_i}(\Delta_{\min})\), \(H_E=\prod_i\gcd(q_i^2-1,n_i)\), \(\mathcal E=\{\ell:\ell\mid6NH_E\}\), \(\mathcal G=\mathcal E^c\). Für \(\ell\ge5\), \(\ell\nmid N\), scheitert die verbleibende Kim–Ota-Ramifikationshypothese genau bei \(\ell\mid H_E\). Der Träger erfüllt \(\operatorname{rad}(6NH_E)<6N^3\); seine Kongruenztiefen sind dadurch nicht begrenzt.

Unter dem ausdrücklich übernommenen FH91/FH95-Import der ursprünglichen guten, voll neuen, vorzeichenfesten Bildordnung folgt für alle \(\ell\in\mathcal G\):

\[
v_\ell(a_{\rm cl})=v_\ell(m)+v_\ell(n_1n_2),\qquad
\log m=\log(a_{\rm cl})_{\mathcal G}-\log(n_1n_2)_{\mathcal G}+\log m_{\mathcal E}.
\]

**Beweismechanismus:** Volle rationale 2-Torsion würde aus einer rationalen ell-Isogenie eine zyklische 4ell-Isogenie erzeugen; die vollständige Mazur–Kenku-Liste schließt sie aus. Die quadratische Restriktion folgt aus dem Außenklassen-Spurlemma und den semistabilen Trägheitscharakteren. Tate über der maximal unverzweigten Erweiterung liefert auf jeder ell^a-Stufe Unverzweigtheit genau bei ell^a|n_q, auch bei nichtsplit multiplikativer Reduktion. Der lokale Spezialfall und die Gitter-/Twistzuordnung sind in der Quelle ausgeschrieben.

**Nächste Priorität B02. Genau ein Gate:** Auf einer ausdrücklich bezeichneten unbeschränkten tatsächlichen Frey-Teilfamilie das vollständige obere Budget

\[
\log(a_{\rm cl})_{\mathcal G}-\log(n_1n_2)_{\mathcal G}+\log m_{\mathcal E}
\le(2+\varepsilon)\log N+O_\varepsilon(1)
\]

für jedes \(\varepsilon>0\) unabhängig bezahlen. Der klassische Basispreis und die Bewertungshöhen aller Ausnahmen bleiben erhalten. Die alte Teilbarkeit \(\delta_{N,1}\mid4m\) bleibt ein getrennter übernommener Projektinput; FH49-Abdeckung bleibt zusätzlich offen. **Sprung:** Liefert der nächste konkret gebundene Kandidat nur die bekannte Differenzformel, einen kleinen Primträger oder ein umbenanntes Zielbudget, bleibt B02 BLOCKED_INPUT; CM darf nur mit einem wirklich neuen arithmetischen Eingang wieder aufgenommen werden. Keine automatische neue Lockerungsrunde.

**Rangfolge:** B02 → CM → direkte Höhe → C40. Genau ein Gate und eine Sprungbedingung je Route stehen in `_proof-notes/abc_transfer_2026-11-28/FH98/ROUTE_UPDATE_FH98.md`. Alle globalen Gates bleiben offen: abc, FH49, B02-Gesamtbudget, gemeinsames CM-Minimalgate, neuer Höhen-Endzähler und C40-Exponent über zwei.

---


## FH97 — Vier lokale CM-Aussagen mit expliziten Transfergrenzen

MARKER: ABC-FH97-CM-RESIDUES-AND-DEPTH-20261128

1. **Residuen-Zertifikat:** Unter G ist die reduzierte Form auf einer rationalen Komponente genau dann null, wenn sämtliche Knotenresiduen null sind. Glatte Paketstellen dort erfüllen \(u\ge1\), auch nach verzweigtem Basiswechsel.
2. **Einheitsschicht:** Auf der ursprünglichen vertikalfreien Standardkomponente ist \(\bar\omega=P(t)dt/(t^p-t)\), \(\deg P\le p-1\). Unter G und vollständiger glatter Standard-Residuenauflösung an jedem p|D folgt mit denselben tatsächlichen θ-Gewichten und der Bilanz Σ_(v primitiv)w_(p,v)=1−B_p die Schranke \(B_p\le\rho_p\le B_p+(1-B_p)/p+\varepsilon_p\).
3. **Haar-Mittel und endlicher Vergleich:** Im definierten lokalen Modell ist \(\int u\,d\mu_C\le p/(p^2-1)\) scharf. Für ein endliches nullstellenfreies Maß auf denselben L-Punkten und ganzzahliges \(T\ge1\) gilt \(\int u\,d\nu\le p/(p^2-1)+T\Delta_T+\operatorname{Tail}_\nu(T)\).
4. **Verteilung und Tiefe:** Frobenius-stabile formale Punktmengen können perfekte Residuenverteilung oder schwache Konvergenz besitzen und dennoch unbeschränkt große Bewertungsmittel. Sie sind keine behaupteten CM-Pakete. Die gültige untere Halbkontinuität bleibt erhalten.

G verlangt das reguläre semistabile Modell mit reduzierter Faser, die ursprüngliche integrale dualisierende Form und ihren richtigen glatten Gittervergleich. B_p zählt keine Knoten und wird ohne G auf null gesetzt. Die Standardmaßidentifikation und kleine tatsächliche Schicht-/Tailfehler bleiben offen.

**CM bleibt BLOCKED_INPUT:** Auf derselben festen gradkontrollierten Form und demselben archimedisch geeigneten nullstellenfreien Paket fehlt
\(\mathcal D_{\rm fin}-\tfrac12\log M\ge a\log N\),
\(a=1/3+\delta/2+\eta\).
Das unter G hinreichende Residuen-Zertifikat
\(\sum_{p\mid D}B_p\log p-F_D\ge a\log N\)
ist auf diesen tatsächlichen Paketen nicht bewiesen. Die obere Ein-Schicht-Kontrolle schließt weder höhere Tiefen noch andere endliche Beiträge aus.

**Externe Einzelprüfung:** independent-review-pass: 2 ACCEPT und 2 ACCEPT_WITH_CHANGES; vier tatsächliche Einzelurteile abschließend aufgelöst. Die verlangten Änderungen sind umgesetzt. Die Urteile sind an die eingefrorene Ausgangsfassung gebunden; die verlinkte Endfassung und ihre Claims sind separat durch Hashes bestimmt.

**Aussagegrenze:** Vier eigene FH97-Beweise bleiben PARTIAL_RESULT. Die übernommenen älteren Eingänge sind nicht als Gesamtkette neu abgenommen. Weder die gemeinsame CM-Untergrenze noch ein Produktgewinn oder abc sind bewiesen. GLOBAL_GOAL: active.

**Aktuelle Reviewregel:** Opus 5.5 für laufende fachliche Prüfungen; Fable erst beim Abschluss eines Gesamtbeweises.

[Beweis](_proof-notes/abc_transfer_2026-11-28/FH97/FH97_CM_RESIDUEN_HAAR_UND_PAKETTIEFE_REVIEWED.md) · [Routenentscheidung](_proof-notes/abc_transfer_2026-11-28/FH97/ROUTE_UPDATE_FH97.md) · [Review](_proof-notes/abc_transfer_2026-11-28/FH97/REVIEW_RESOLUTION_FH97.md) · [Ideenfilter](_proof-notes/abc_transfer_2026-11-28/FH97/IDEENFILTER_FH97.md)


## FH96 — Vier lokale Folgesätze zu kurzen Dualzeilen

MARKER: ABC-FH96-SHORTARC-DUAL-RIGIDITY-20261128

**Neuer Kurzbogenbefund:** Aus den einzelnen FH68-Fehlergrenzen folgt auf den s+1 Knoten die gemeinsame Hülle \(F\le(s+1)K_0=o(D/(sx))\). Exklusive Endpunktteiler liefern für jede nichtnull rationale Nullrelation
\(\|u\|_1\ge2\exp(\beta h-\beta|\log|\Gamma||/2-F)>p^{L_-}/X\).
Beliebige Basiswechsel der rationalen Nachbarrelationen erfüllen damit das strikte Dualbudget nicht.

**Genauer verbleibender Transfer:** Eine mögliche neue kurze modulare Zeile müsste beide äußeren Knoten des kurzen Bogens tragen, rational nichtnull sein und
\(L_-\le v_p(N(u))<L_-+\kappa<n\) mit \(\kappa\asymp D/(x\log p)\ge c>0\), ganzzahlig \(\kappa\ge1\), erfüllen.
Der direkte Erhalt der vollen Kontakttiefe ist deshalb ausgeschlossen. Der kleine ganze Restquotient \(N(u)=p^{L_-}z\), \(0<|z|<R_X\), beweist keine kurze Bezout-Darstellung.
Das skalare Restfenster enthält weiterhin mindestens \(\exp(c_1D/x)\) ganze Kandidaten; weder eine budgetkurze Zeile noch deren Ausschluss im verbleibenden Band ist damit bewiesen. Der Schluss gilt für lineare Zeilen auf denselben s+1 Knoten mit einheitlichem Radius X und striktem ℓ¹-Budget bei genau L_-.

**Zyklotomischer Anschluss:** Der primitive Kontaktfaktor und seine formalen Laurentvielfachen benötigen Achsenbreite mindestens \(\delta-E_m/h\); sie passen nicht in die kurze Hülle. Eine andere reine Achsenrelation mit ganzzahligen Koeffizienten, nichtnull rationaler Auswertung und voller Tiefe bezahlt \(\log\|c\|_1\ge h(\delta-\alpha)\). Bei \(\alpha=o(1)\) ist dies wieder ein globaler Höhenpreis.


**Externe Abnahme:** independent-review-pass-2: drei ACCEPT und ein ACCEPT_WITH_CHANGES; die verlangten Klarstellungen sind in einer separaten Reviewfassung umgesetzt und lokal gegengeprüft. Keine erneute Anbieterprüfung. Das vollständige sichtbare Gutachten stammt aus dem ursprünglichen, später nach 540 Sekunden abgebrochenen CLI-Lauf.

**Aussagegrenze:** Vier neue Claims bleiben PARTIAL_RESULT. Die FH68-Eingänge sind ausdrücklich übernommene Hypothesen, keine neue Gesamtzertifizierung. Geschlossen ist nur der direkte volle-Tiefe-Transfer im bezeichneten Scope; bewusst präzisionssenkende und andere arithmetische Mechanismen bleiben möglich. Keine neue budgetkurze Zeile, kein uniformer Höhentransfer, keine allgemeine 7/8-Schranke und kein abc-Beweis.

[Beweis](_proof-notes/abc_transfer_2026-11-28/FH96/FH96_KURZBOGEN_DUALKOSTEN_UND_KONTAKTTIEFE_REVIEWED.md) · [Routenentscheidung](_proof-notes/abc_transfer_2026-11-28/FH96/ROUTE_UPDATE_FH96.md) · [Review](_proof-notes/abc_transfer_2026-11-28/FH96/REVIEW_RESOLUTION_FH96.md) · [Ideenfilter](_proof-notes/abc_transfer_2026-11-28/FH96/IDEENFILTER_FH96.md)


## FH95 — Expliziter Fehler und feine Umlaufgewichte

MARKER: ABC-FH95-CONTACT-THRESHOLD-20261128

**Neuer tatsächlicher Kontaktbefund:** Die zyklotomische Abschätzung hat jetzt den expliziten Radikalfehler
\(E_m/h\), mit \(E_m=\log\operatorname{rad}(m)\) bei einer Primstelle und
\(E_m=2^{\omega(m)-2}\log\operatorname{rad}(m)\) sonst. Er ist
\(O(\log h/\sqrt h)\); der Hauptterm bleibt unverändert. Daraus folgt eine gemeinsame Schranke für die Summe der Reziproken aller ungeraden Achsenprimteiler.

**Fenstertransfer:** Die offene Kette behält \(Q^s\) Ausgaben; ganze Kontaktperioden liefern dieselben Restwertmengen. Auf einer vollständigen Schleife gilt eine exakte hochpräzise Übertragssumme. Ihr gemeinsamer Nenner ist mindestens \(B_\Gamma\). Unter dem ausdrücklich vorausgesetzten **gemeinsamen stellenweisen** Fehlerumschlag gilt auf der feinen Schleife zusätzlich \(\log\eta_i\ge h-o(h)\). Die Anwendung der oberen Hülle auf FH68 bleibt ein bedingter Import; der ergänzte notwendige Ganzzahligkeitstest ersetzt diese obere Schranke nicht. Der globale Höhenpreis darf nicht gestrichen werden.

**Formaler Filter:** Index eins, monotone Bewertungsprofile und wachsende Restordnung verhindern keinen kurzen gemeinsamen Rest exakt bei \(L_-\). Die ausdrückliche Familie hat \(L_{\rm eq}-L_-=u+1\). Sie ist keine realisierte primitive Hochkontaktfamilie. \(L_{\rm eq}\) bezeichnet das hinreichende strikte Betragskriterium, nicht die behauptete optimale Ausschlusspräzision.


**Review:** independent-review-pass-2, tatsächlich im Lauf und in der sichtbaren Sitzungsantwort bestätigt: vier ACCEPT und ein ACCEPT_WITH_CHANGES. Die Auflagen zum bedingten FH68-Import, zu den Endpunkten/Trägern und zum notwendigen Ganzzahligkeitstest sind in der bezeichneten Reviewfassung umgesetzt; keine erneute Anbieterbegutachtung dieser Ergänzungen. Die einzelnen Urteile und die unveränderte Quellfassung sind getrennt gebunden. Die lokale Gegenprüfung hat die Nenner-/Gewichteinferenz durch eine ausdrückliche gemeinsame Hüllenrechnung abgesichert.

**Aussagegrenze:** Fünf neue Claims bleiben PARTIAL_RESULT. Der uniforme Kontakt-zu-Endzähler-Transfer, die allgemeine 7/8-Schranke im offenen Bereich, B02-Familienbudget, FH49-Abdeckung, Zweieranteil bei 3205 und abc bleiben offen. Keine erneute Gesamtbegutachtung der älteren geometrischen Eingänge.

[Beweis](_proof-notes/abc_transfer_2026-11-28/FH95/FH95_KONTAKT_SCHWELLE_UND_ZYKLOTOMISCHER_FEHLER_REVIEWED.md) · [Routenakte](_proof-notes/abc_transfer_2026-11-28/FH95/ROUTE_UPDATE_FH95.md) · [Review](_proof-notes/abc_transfer_2026-11-28/FH95/REVIEW_RESOLUTION_FH95.md) · [Ideenfilter](_proof-notes/abc_transfer_2026-11-28/FH95/IDEENRUNDE_FH95.md)


## FH94 — gemeinsame Schrumpfung und exakter Zielindex

MARKER: ABC-FH94-RELATIVE-SEPARATION-20261128

**FH94 — Zielindex und kurze Nullrelationen.** Zusammen mit den beiden ganzzahligen Preiszeugen und der rationalen Projektion zertifizieren vierzehn ganzzahlige Nullrelationen mit maximalem Normquadrat 19 am tatsächlichen Frey-Leiter 681 das eindeutige kürzeste Paar \(\pm y_f\), den Preis \(m=75\) und \(\|y_f\|^2=269603645153/9494383060235\). Die strikte Ganzzahlmarge beträgt \(4371913802328>0\). Der gesonderte rationale Prüfer weist Rang 11 und 12 durch nichtverschwindende Minoren 7 und 75 aus; er verwendet die beiden vorhandenen FH92-Eingaben, aber keine Gitterenumeration und keine LLL-Abnahme.

In der formalen FH91-Familie schrumpfen Zielprojektion und primitive Gittereinheit gemeinsam exponentiell bei konstantem Preis vier. Hasse-Schranken, gute Hecke-Rekursionen und Ganzheit allein erzwingen deshalb keine absolute polynomiale Separation. Eine modulare Gegenfamilie ist damit nicht nachgewiesen. Zusätzlich sind der genaue Zielsättigungsindex, seine Determinantenteilerformel und die lokale Residuenformel samt endlichem Pivotabstieg bewiesen. Diese Identitäten allein liefern keine uniforme obere Schranke.

**Review:** `independent-review-pass-2` (tatsächlich aus der Laufzeitantwort bestätigt), Q2: drei `ACCEPT`, zwei `ACCEPT_WITH_CHANGES`. Die verlangten Voraussetzungen, Quellenanker und Rang-/Zertifikatsangaben sind ergänzt und die Urteile an die einzelnen Claims gebunden. Der Reviewer hat die Eingabematrizen nicht selbst neu gerechnet. Gemini-Neon endete wegen fehlenden Guthabens mit `BACKEND_STOP`; kein zweites fachliches Gutachten.

**Aussagegrenze:** Fünf neue Claims bleiben `PARTIAL_RESULT` im Draftregister. Uniformes B02-Gradbudget, FH49-Abdeckung, Zweieranteil des kompakten Grades bei 3205 und der allgemeine abc-Beweis bleiben offen. Historische FH93-Aufgaben werden nicht als erledigt umgebucht.

[Beweis](_proof-notes/abc_transfer_2026-11-28/FH94/FH94_RELATIVE_SEPARATION_UND_NULLRELATIONEN.md) · [Routenentscheidung](_proof-notes/abc_transfer_2026-11-28/FH94/ROUTE_UPDATE_FH94.md) · [Review und Auflagen](_proof-notes/abc_transfer_2026-11-28/FH94/REVIEW_RESOLUTION_FH94.md) · [Ideenrunde](_proof-notes/abc_transfer_2026-11-28/FH94/IDEENRUNDE_FH94.md)


## FH93 · Wie weit liegen ganze Fourier-Zeilen vom Konkurrenzraum entfernt?

MARKER: ABC-FH93-B02-DUALGITTER-20261128

Eine untere Abstandsschranke für ganzzahlige Fourier-Zeilen würde im B02-Teilfall mit zwei Leiterprimzahlen die benötigte obere Gradschranke liefern. Die Preisschranke ist im vollen Fenster bei 681 und 3205 scharf. Bei 395 liegt der wahre Preis 18 unter der oberen Grenze 28. Bei 395 überstehen vier von 18 kurzen Kernvektoren die äußeren Einzeltests. Die gemeinsame Distanz lässt zwei übrig. Bei 681 genügen die Einzeltests, um 204 Kandidaten auf zwei zu reduzieren. [FH93-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH93/FH93_DUALE_FOURIERGITTER_UND_PROJEKTORPREIS.md) · [FH93-Routenstand](_proof-notes/abc_transfer_2026-11-28/FH93/ROUTE_UPDATE_FH93.md)

## FH92 · Konkurrenzquotienten und kompakter Frey-Grad bei 3205

MARKER: ABC-FH92-B02-HECKE-HEBUNG-20261128

Beim Frey-Leiter 3205 liegt der Durchmesser des gewählten zyklischen Konkurrenzquotienten zwischen 22 und 108. Ein Block aus 75 der 128 guten Spalten erzeugt die ganze Konkurrenzordnung additiv. Der kleinste Vorzeichenpreis ist 207, eine konkrete Relation hat Norm 89. Für den kompakten Grad bleiben 207, 414 und 828. [FH92-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH92/FH92_UEBERZAEHLIGE_HECKESPALTEN_UND_INTEGRALE_HEBUNG.md) · [FH92-Routenstand](_proof-notes/abc_transfer_2026-11-28/FH92/ROUTE_UPDATE_FH92.md)

## FH91 · Das verkürzte Vorzeichenfenster und das Normminimum 22

MARKER: ABC-FH91-HECKE-FENSTER-20261128

Das vorzeichenfeste Fourier-Fenster verkürzt sich bei quadratfreiem Leiter um den Faktor der Anzahl der Spitzen, vor Abrundung. Bei 681 genügen 26 gute Indizes bis 38. Die kleinste zahlende Koeffizientensumme beträgt 22, der Zielwert ist 75. Der Konkurrenzquotient bei 681 hat für die ausgewählte Basis Ordnung 51 und Durchmesser zwei. Ein formales Gegenmodell erzwingt trotz fester Zahlung lange Relationen. [FH91-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH91/FH91_VORZEICHENFENSTER_UND_KURZE_HECKERELATIONEN.md) · [FH91-Routenstand](_proof-notes/abc_transfer_2026-11-28/FH91/ROUTE_UPDATE_FH91.md)

## FH90 · Exakter kompakter Frey-Grad bei 681

MARKER: ABC-FH90-HECKE-681-GLOBAL-20261128

Für das Tripel \(227+16=243\) sind der kompakte Grad und der kleinste gute Projektormultiplikator exakt 75. Ein ganzzahliges Zertifikat auf allen 37 Dimensionen und die Kontrolle in beiden Homologievorzeichen liefern die vom Grad unabhängige obere Teilbarkeit. Im Sturm-Fenster des Vorzeichenraums braucht ein Annihilator mit Koeffizienten ±1 mindestens acht Summanden. Vierzehn reichen. [FH90-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH90/FH90_INTEGRALER_HECKE_ANNIHILATOR_BEI_681.md) · [FH90-Routenstand](_proof-notes/abc_transfer_2026-11-28/FH90/ROUTE_UPDATE_FH90.md)

## FH89 · Frey-Zielblock bei 425267 und Abschluss der Tabellenserie

MARKER: ABC-FH89-HECKE-425267-MOD5-20261128

Bei 425267 und ℓ=5 bestätigen beide Vorzeichen die Rang-zwei-Ordnung mit N_J=a=2. Der Tabellenlauf über alle ungeraden Primzahlen liefert genau sechzehn ausgewählte Paare. Auf allen gilt N_J=a.

Die Auswahl erfolgt ohne Schranke für die ungerade Prüfstelle und ohne vorausgesetzten Frobeniuszeugen bis 79. Alle sechzehn berechneten Fälle haben einen solchen Zeugen. [FH89-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH89/FH89_FREY_ZIELBLOCK_425267_BEI_FUENF.md) · [FH89-Routenstand](_proof-notes/abc_transfer_2026-11-28/FH89/ROUTE_UPDATE_FH89.md)

## FH88 · Frey-Zielblock bei 425267 und Nachbarüberträge

MARKER: ABC-FH88-HECKE-425267-TRIPLE-CARRY-20261128

Bei 425267 und ℓ=3 liefern beide Vorzeichen einen vollständigen Rang-drei-Zielblock mit N_J=a=3. Der Nachbartest erfasst genau die Lücken der Länge eins im Übertragsindex. Ein Driftkriterium grenzt die Primstellen ein, die längere Lücken beitragen können.

Die beiden lokalen Konkurrenzzweige bei ℓ=3 tragen 1 und 2 bei. Der Index der Zielordnung in ihrer Normalisierung beträgt 81. [FH88-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH88/FH88_FREY_425267_UND_NACHBARUEBERTRAEGE.md) · [FH88-Routenstand](_proof-notes/abc_transfer_2026-11-28/FH88/ROUTE_UPDATE_FH88.md)

## FH87 · Frey-Zielblock bei 364967

MARKER: ABC-FH87-HECKE-364967-MOD13-20261128

Bei 364967 und ℓ=13 hat der vollständige gute Zielblock Rang zwei. T₂ erzeugt die Ordnung und es gilt N_J=a=3. Beide Vorzeichen liefern dieselben Hecke-Polynome.

Der einzige lokale Konkurrenzzweig ist rational über Q₁₃. Seine T₃-Eigenzahl hat über Q Grad mindestens sieben. [FH87-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH87/FH87_FREY_ZIELBLOCK_364967_BEI_DREIZEHN.md) · [FH87-Routenstand](_proof-notes/abc_transfer_2026-11-28/FH87/ROUTE_UPDATE_FH87.md)

## FH86 · Frey-Zielblock bei 342161

MARKER: ABC-FH86-HECKE-342161-MOD3-20261128

Bei 342161 und ℓ=3 hat der vollständige Zielblock Rang sechs. T₂ erzeugt die Zielordnung. Die beiden total verzweigten Konkurrenzzweige tragen je eins bei, also N_J=a=2. Beide Vorzeichen liefern dieselben Hecke-Polynome.

Die Zweige haben lokalen Grad zwei und drei. Der Index der Zielordnung in ihrer Normalisierung beträgt 81. [FH86-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH86/FH86_FREY_ZIELBLOCK_342161_BEI_DREI.md) · [FH86-Routenstand](_proof-notes/abc_transfer_2026-11-28/FH86/ROUTE_UPDATE_FH86.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH85 bestimmt den Zielblock bei 161227 und Kongruenzprimzahl 7.

## FH85 · Frey-Zielblock bei 161227

MARKER: ABC-FH85-HECKE-161227-MOD7-20261128

- Bei \(161227\) und \(\ell=7\) hat der vollständige Zielblock Rang zwei. \(T_2\) erzeugt die Zielordnung und \(N_J=a=4\).
- Die \(T_3\)-Eigenzahl des lokalen Konkurrenzzweigs hat global Grad mindestens sieben.
- Die native Elimination ist für \(\mathbb F_3\) und \(\mathbb F_7\) kontrolliert. Der restliche Tabellenlauf findet vier weitere Zielpaare. [FH85-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH85/FH85_FREY_ZIELBLOCK_161227_BEI_SIEBEN.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH84 bestimmt den Zielblock bei 117761 und Kongruenzprimzahl 3.

## FH84 · Frey-Zielblock bei 117761

MARKER: ABC-FH84-HECKE-117761-MOD3-20261128

- Der Rang-zwei-Zielblock bei \(117761\) hat \(N_J=a=4\). \(T_3\) erzeugt die Ordnung. \(T_2\) erzeugt eine Unterordnung vom Index \(3\).
- Die direkte Hecke-Einschränkung ergibt dieselben Matrizen wie die bisherige volle Rechnung auf den geprüften Primärblöcken bei \(117761\) und \(145097\).
- Der erweiterte Tabellenlauf liefert \(161227\) bei \(\ell=7\) mit \(v_7(\deg)=4\). [FH84-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH84/FH84_FREY_ZIELBLOCK_117761_BEI_DREI.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH83 bestimmt den Zielblock bei 145097 und Kongruenzprimzahl 7.

## FH83 · Frey-Zielblock bei 145097

MARKER: ABC-FH83-HECKE-145097-MOD7-20261128

- Bei \(145097\) und \(\ell=7\) hat der vollständige gute Hecke-Zielblock Rang zwei. \(T_3\) erzeugt die Ordnung und liefert \(N_J=a=2\).
- Die von \(T_2\) erzeugte Unterordnung hat Index \(7\). Die Konkurrenz ist lokal rational über \(\mathbb Q_7\), ihre \(T_2\)-Eigenzahl hat global Grad mindestens fünf.
- Plus- und Minuszeichen liefern dieselben charakteristischen Polynome modulo \(7^4\). [FH83-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH83/FH83_FREY_ZIELBLOCK_145097_BEI_SIEBEN.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH82 bestimmt die Höhenkosten tiefer Kantenreste und bestimmt den B02-Fall bei 114857.

## FH82 · Tiefer Kontakt und B02 bei 114857

MARKER: ABC-FH82-DEEP-CONTACT-EDGE-HEIGHT-20261128

- Ein unabhängiger Kontakt modulo \(p^t\) hat transversale Höhe \(\gg t\log p\). Beim frühen Exponenten scheidet das Produktkriterium über einzelne Kantenhöhen aus.
- Mögliche Endzähler benötigen bei gemeinsamer Bewertung \(L-t\) den Abstand \(t\log p-\log(Q/X)\gg b\). In der niedrigeren verbleibenden Präzision kostet die Produktkonstruktion einen großen gemeinsamen ggT.
- Bei \(114857\) reicht der gemeinsame Primärschnitt vom Rang fünf für die Alternative \(N_J\in\{2,3\}\). Der erweiterte Schnitt hat Rang vier. Die Ableitungsbewertung von \(T_2\) bestimmt beide Exponenten als \(2\). [FH82-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH82/FH82_TIEFER_KONTAKT_UND_KANTENHOEHEN.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH81 bestimmt die Aussagegrenze der exakten dualen Basisbedingungen in affinen Fenstermodellen.

## FH81 · Affine Gegenmodelle bei der frühen Präzision

MARKER: ABC-FH81-AFFINE-EARLY-WINDOW-MODELS-20261128

- Zwei Modelle besitzen bei der ersten offenen Präzision denselben Radius, dieselben Kantenreste modulo \(p^\nu\) und eine beliebig hohe gemeinsame Restordnung.
- Im leeren Modell ist die kurze Basis mit Index eins explizit und erfüllt die exakte Ankerdeterminante, den vollständigen Rest und die obere Multiplikatorbedingung aus FH80.
- Der Test mit rationalen Kantenvertretern charakterisiert Treffer über die Größe ihres primitiven Produktvektors. Ein geeigneter Vertreter aus dem wirklichen Kontakt fehlt. [FH81-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH81/FH81_AFFINE_GEGENMODELLE_AN_DER_FRUEHEN_PRAEZISION.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH80 ersetzt eine volle kurze Familie durch eine Basis des dualen Gitters.

## FH80 · Kurze duale Basis

MARKER: ABC-FH80-DUAL-BASIS-LIFT-20261128

- Die Sättigung kostet bei der Norm höchstens den Faktor \((s+1)/2\). Die erste Zeile kann als primitiver Vertreter der kurzen Zeile aus FH77 gewählt werden.
- Im verkleinerten Präfixgitter ist der Index genau \(R=v_\star/M_0\). Der gemeinsame Lift ist bei Verträglichkeit eindeutig.
- Für eine gültige Basis prüft die Adjunkte den Zählerkasten mit rechten Seiten in einem dimensionsabhängigen Kasten. [FH80-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH80/FH80_KURZE_BASIS_UND_EINDEUTIGER_LIFT.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH79 verbindet die primitiven Kontaktkongruenzen mit den kurzen dualen Zeilen.

## FH79 · Kontaktmodul und eindeutige Präfixe

MARKER: ABC-FH79-DUAL-CONTACT-CRT-20261128

- Der primitive Kontakt bestimmt \(p^n\) auf den beiden Teilmoduln des Ankers. Nach Wahl einer zulässigen Grundklasse ist \(Q\bmod M_0\) fest.
- Bei der frühen Präzision ist jeder verbleibende Ziffernmodul größer als \(2K\). Zu jedem festen Multiplikator gibt es damit höchstens ein kurzes Präfix.
- Der Restmodul \(R=v_\star/M_0\) muss den Index im verkleinerten Kongruenzgitter teilen. Hat eine volle kurze Familie Index \(k\), lassen ihre gemeinsamen Kongruenzen höchstens \(k\) Lifte zu. [FH79-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH79/FH79_DUALER_KONTAKTMODUL_UND_EINDEUTIGE_ZIFFERN.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH78 bestimmt den oberen Multiplikatorbereich und die maximalen dualen Minoren.

## FH78 — Große Multiplikatoren und duale Minoren

MARKER: ABC-FH78-LARGE-MULTIPLIERS-DUAL-MINORS-20261128

- Für \(r\) unabhängige kurze Zeilen erzwingen die alten Pivotmoduln eine untere Schranke für den größten Multiplikator mit Exponent \(r-1\).
- Bei vollem Rang reproduzieren die Spaltenersatzminoren die alten Koeffizienten exakt als \(kv_i\). Der Index \(k\) und das obere Multiplikatorintervall sind beim frühen Exponenten klein auf logarithmischer Skala.
- Ist der Index zu \(p\) prim, kann eine kurze Adjunktenspalte einen tatsächlichen Endzählertreffer liefern. [FH78-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH78/FH78_GROSSE_MULTIPLIKATOREN_UND_DUALE_MINOREN.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH77 beendet den vollständigen Ausschluss kurzer dualer Lösungen als Methode und bestimmt den Zielblock bei 61937.

## FH77 — Kurze duale Lösungen und Zielblock bei 61937

MARKER: ABC-FH77-61937-DUAL-RESIDUES-20261128

- Für jede Präzision im offenen FH68-Intervall existiert eine kurze duale Lösung mit \(j\ne0\) und Norm unter \((2s+1)Q\). Der vollständige Ausschluss kurzer Lösungen ist damit als Methode beendet.
- Für eine frühe Präzision und \(H>2m!Q\) sind kurze Lösungen mit \(|j|\le\lfloor H/(2m!Q)\rfloor\) proportional. Ohne Endzählertreffer sind mindestens \(m-1\) unabhängige Lösungen mit größeren Multiplikatoren erforderlich.
- Bei \(61937\) und \(3\) erzeugt \(T_2\) die gesamte Rang-acht-Ordnung. Beide Exponenten sind genau \(2\). Die gefilterte Acht-Fälle-Liste ist abgeschlossen. [FH77-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH77/FH77_ZIELBLOCK_61937_UND_DUALE_RESTKLASSEN.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH76 gibt einen dualen Test für kurze Zähler und bestimmt den Zielblock bei 35657.

## FH76 — Duales Übertragsgitter und Zielblock bei 35657

MARKER: ABC-FH76-35657-AND-CARRY-LATTICE-20261128

- Wenn der Endzähler fehlt, existiert eine kurze duale Lösung mit von null verschiedenem Vielfachen \(Qj\), wobei \(\log(1+|j|)=O(D/x)\). Für jedes \(j\) gibt es eine exakte Restprüfung an den alten Moduln.
- Die exakte Prüfung eines Kantenübertrags kann Gleichheit erzwingen, obwohl beide reellen Radien den Übertrag zulassen. Die affinen Modelle zeigen für fast identische Kantenhöhen beide möglichen Ergebnisse.
- Bei \(35657\) und \(13\) erzeugt \(T_2\) die Zielordnung vom Rang zwei. Sie ist die Kongruenzordnung modulo \(13^3\). Beide Exponenten sind exakt \(3\). [FH76-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH76/FH76_ZIELBLOCK_35657_UND_UEBERTRAGSGITTER.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH75 korrigiert die kritische Präzisionswahl für den Fensterpfad.

## FH75 — Zulässige Präzision und Zielblock bei 35297

MARKER: ABC-FH75-COMPACT-35297-HECKE-20261128

- Die Aufrundung in FH70 §5 liegt im Ausschlussbereich \(L\ge L_+\). FH75 legt unter derselben Teilerbedingung eine Präzision in \(L_-<L<L_+\), ohne erzwungene Paar-Gleichheit selbst im inneren Zählerkasten.
- Erzwungene Gleichheiten lassen sich über Gruppen weiterführen. Der daraus gewonnene Ausschluss kann früher greifen als die ursprüngliche Nachbarschranke.
- Bei 35297 und 3 hat der Zielblock Rang vier. Beide Exponenten sind 2. [FH75-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH75/FH75_ZIELBLOCK_35297_UND_ZULAESSIGE_PRAEZISION.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH74 bestimmt den Zielblock bei 21941 und die strikte Alternative bei Rang vier.

## FH74 — Zielblock bei 21941 und Kotangentialkriterium

MARKER: ABC-FH74-COMPACT-21941-HECKE-20261128

- Der gute Zielblock bei \(21941\) und \(5\) wird von \(T_3\) erzeugt und hat Rang drei. Der Konkurrenzkörper ist \(\mathbb Q_5(\sqrt{10})\). Projektor- und Normindexexponent sind beide exakt \(2\).
- In Rang vier und bei Projektorexponent zwei ist unter Gorenstein der einzige strikte Normindexexponent \(3\). Ein Eigenwertunterschied mit absoluter Tiefe unter eins schließt ihn aus.
- Die Graphenhebung reproduziert die Fitting-Methode im zweiten Modularsymbol-Vorzeichen und an 54 Testmatrizen. [FH74-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH74/FH74_HECKE_ZIELBLOCK_21941.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH73 bestimmt, wann gute Hecke-Erzeuger Gleichheit von Normindex und Projektor liefern.

## FH73 — Gute Hecke-Erzeuger und erweiterte Primpaarsuche

MARKER: ABC-FH73-CREMONA-ODD-HECKE-CANDIDATES-20261128

- Der Typ der Konkurrenzordnung ist die Tangentialdimension der Gorenstein-Zielordnung. Bei positivem Projektorexponenten gilt Gleichheit genau für eine von einem Element erzeugte Zielordnung.
- Bei beidseitig verzweigter, absolut irreduzibler Restdarstellung genügt die Prüfung eines guten Primoperators bis zur Sturm-Schranke für ein positives Erzeugerzertifikat. Sind sämtliche Kandidaten ausgeschöpft, entscheidet das Kriterium auch über einen strikten Gewinn.
- Die Leitersuche bis \(99\,999\) ergibt acht Frey-Zielpaare unter den angegebenen Filtern. Bei \(15545\) und \(3\) erzeugt \(T_3+T_{11}\) den ganzen Rang-vier-Block. Projektor- und Normindexexponent sind exakt \(6\). Die beiden Konkurrenzzweige tragen je \(3\) bei. [FH73-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH73/FH73_ERWEITERTE_PRIMPAARSUCHE_UND_GUTE_HECKE_ERZEUGER.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH72 bestimmt den kompakten Block bei 8441 und die Grenze einer allgemeinen Normindexschranke.

## FH72 — Der kompakte Block bei 8441 und die Grenzen des Normindex

MARKER: ABC-FH72-ODD-HECKE-BLOCK-AND-UNBOUNDED-NORM-20261128

- Bei \(D=8441\), \(M=1\) und \(\ell=3\) hat die ganze Zielordnung Rang zwei und ist die Kongruenzordnung modulo \(9\). Beide Exponenten sind exakt \(2\).
- In einer Gorenstein-Zielordnung vom Rang höchstens drei sind Projektor- und Normindexexponent gleich.
- Bei festem Projektorexponenten zwei können abstrakte vollständige Durchschnitte einen unbeschränkten Normindex haben. Für tatsächliche Hecke-Ordnungen bleibt das einheitliche B02-Budget offen. [FH72-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH72/FH72_KOMPAKTER_BLOCK_8441_UND_NORMINDEX.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH71 weist auf zwei echten Primpaaren einen strikt kleineren Projektorexponenten nach.

## FH71 — Normindex und duale Hecke-Ordnung

MARKER: ABC-FH71-HECKE-CANONICAL-NORM-20261128

- Bei \(\ell=2\) ergeben die Leiter \(141\) und \(291\) genau \((v_2(m),N_J)=(1,2)\) bzw. \((1,4)\). Die Projektormultiplikatoren wurden durch Modularsymbole geprüft.
- Ist die Zielordnung Gorenstein, gilt \(N_J-a=2\delta_C-\chi_C\), mit dem Index und Leiter der Konkurrenzordnung. Bei \(a=1\) ist die Konkurrenz ein diskreter Bewertungsring.
- Für ungerades \(\ell\) mit absolut irreduzibler und an beiden Leiterprimzahlen verzweigter Restdarstellung wird ein strikter Gewinn erst ab \(a=2\) möglich. [FH71-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH71/FH71_NORMINDEX_UND_DUALE_HECKE_ORDNUNG.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH70 bestimmt die Endstellenprüfung und die Mehrdeutigkeit der Kontaktreste.

## FH70 — Endstellen und Wurzelklassen des primitiven Kontakts

MARKER: ABC-FH70-ENDPOINT-CONTACT-ROOTS-20261128

- Ein fester Übertrag bestimmt den Endzähler modulo dem gekürzten Endmodul. Gibt es einen Kandidaten, sind alle übrigen Zähler exakt prüfbar.
- Ein bekannter \(n\)-ter Potenzrest bestimmt die Mehrdeutigkeit der \(L\)-ten Potenzen. Pro möglicher Grundrestklasse bleibt höchstens ein Endzähler.
- Unter der Bedingung an den gemeinsamen Teiler aus FH70, §5, kann die kritische Präzision mit eindeutiger Grundrestklasse gewählt werden. Der Existenznachweis bleibt offen. [FH70-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH70/FH70_ENDSTELLEN_UND_WURZELKLASSEN_DES_KONTAKTS.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH69 bestimmt die simultanen ganzzahligen Bedingungen auf dem Fensterpfad.

## FH69 — Überträge, alte Moduln und Schnitte des Fensterpfads

MARKER: ABC-FH69-CARRY-CRT-CUTS-20261128

- Ein fester Übertragsvektor bestimmt die Zähler modulo einem gemeinsamen alten Modul. Die Zählergrenzen erlauben höchstens einen Treffer.
- Der Index der Übertragsmatrix erfüllt \(\log J=O(s\mathcal E)=o(D/x)\) und ist zu \(p\) prim. Ein Schnitt mit nur einem Übertrag führt auf ein explizites Restklassenintervall.
- Zwei Größenmodelle mit Index eins haben entgegengesetzte Ergebnisse. Der wirkliche Kontakt liefert zusätzlich eine untere Schranke für die Restordnungen der Kantenquotienten. Der benötigte Resttreffer ist offen. [FH69-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH69/FH69_UEBERTRAEGE_ALTE_MODULN_UND_SCHNITTE.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH68 bestimmt die Zählerradien und die kritische Präzisionsspanne für volle Fenster.

## FH68 — Zwei Randphasen und die vollen Fenster

MARKER: ABC-FH68-WHOLE-WINDOW-SATURATION-20261128

- Zwei Randphasen und eine kurze Korrektur auf den Erzeuger des vollen Fensters liefern ganzzahlige Zähler mit logarithmischem Radius \(Dt+\log B+hw+O(D/x)\).
- Existenz und Ausschluss einer gemeinsamen Klasse liegen auf dem abgestimmten Pfad höchstens \(O(D/(x\ell)+1)\) Ziffern auseinander. Die obere Grenze umfasst alle Knoten der Fenster.
- In der Übergangszone gelten kleine Überträge \(|k_r|\le e^{O(D/x)}\) und fast teilerfremde alte Moduli an den inneren Knoten. Die simultane Lösung der Bedingungen an der nötigen Präzision bleibt offen. [FH68-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH68/FH68_ZWEI_RANDPHASEN_UND_VOLLE_FENSTER.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH67 bestimmt lokale Hecke-Ordnungen in neuen kompakten Fällen.

## FH67 — Lokale Hecke-Ordnungen auf kompakten Primpaaren

MARKER: ABC-FH67-SMALL-COMPACT-HECKE-BLOCKS-20261128

- Bei \(395\) gilt \(v_3(\delta)=v_3(m)=2\), \(v_3(\eta)=1\). Die beiden Konkurrenzzweige sind untereinander modulo \(9\) gekoppelt. Die getrennte Blockzahlung liefert \(3\), der Normindex \(2\).
- Bei \(291\) und \(\ell=5\) tritt ein verzweigter quadratischer Konkurrenzzweig mit Projektorexponent \(1\) auf.
- Die exakte Formel in FH67, §2, bezieht bei einem Hauptideal die Kongruenz der normierten Koordinaten ein. Das gleichmäßige FH49-Budget bleibt offen. [FH67-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH67/FH67_LOKALE_HECKE_ORDNUNGEN_AUF_KOMPAKTEN_PRIMPAAREN.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH66 bestimmt rekursive Kosten der Konkurrenztrennung in der Hecke-Ordnung.

## FH66 — Hecke-Blocktrennung und Kongruenzbudget

MARKER: ABC-FH66-HECKE-BLOCK-SEPARATORS-20261128

- In einer Konkurrenzpartition ist der lokale Projektorexponent durch das Maximum von Blockzahlung und zugehörigen Trennkosten entlang eines Pfades beschränkt.
- Der größte Smith-Exponent der Sylvester-Matrix gibt die exakten Trennkosten in der durch einen Operator erzeugten Konkurrenzordnung. Auf dem bekannten Zielblock bei \(3205\) liefern die beiden Konkurrenzblöcke lokal \(a_3=2\).
- Für die Anwendung von FH49 bleibt ein einheitliches Produktbudget aus solchen lokalen Schranken auf zulässigen kompakten Primpaaren offen. [FH66-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH66/FH66_HECKE_BLOCKTRENNUNG_UND_KONGRUENZBUDGET.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH65 trennt den transversalen Logarithmus vom Rest modulo der Kontaktprimzahl.

## FH65 — Alte Logarithmen und zyklotomische Schranke

MARKER: ABC-FH65-AXIAL-LOGS-AND-CYCLOTOMIC-20261128

- Bei Präzision bis \(p^n\) bestimmen der transversale \(p\)-adische Logarithmus und der Rest modulo \(p\) die alte Klasse.
- Die alten Faktoren bilden bei \(N\ell>4R_0+\log2\) genau bei konstantem transversalem Anteil einen Phasencharakter modulo \(p^N\) bis auf Vorzeichen. Dann gilt \(|H|\mid d_0\). Bei \(4k_0s_0<\log2\) folgt der konstante Anteil direkt.
- Der primitive Kontakt erfüllt \(\delta\le\prod_{q\mid d_0,\ q\ {\rm ungerade}}(1-1/q)+O((ex)^{-1})\). Eine unabhängige alte Richtung mit transversaler Größe \(R\) hat Restordnung \(d\) mit \(dR\gg\ell\). [FH65-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH65/FH65_ALTE_LOGARITHMEN_UND_ZYKLOTOMISCHE_HUERDE.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH64 bestimmt den frischen Nenner ganzer Phasenfasern und konstruiert kurze Darstellungen.

## FH64 — Robuste Phasenfasern und Nenner

MARKER: ABC-FH64-ROBUST-PHASE-FIBRES-20261128

- Nach dem Ausschluss vorgegebener Primzahlen bleiben die exakten Phasen der Nebenklasse \(ka+H\) für \(k\ge k_0\) erreichbar. Der ganzzahlige Spann des Grades \(D\) hat frischen Nenner \(q_0^D\).
- Kurze Darstellungen auf den Knoten \(W+T_i\) haben ein Zählerintervall mit \(\log X_{\rm in}=Dt+\log B+O(e^4Dt)\). Zwischen Fenstern ändern sich nur Faktoren auf alten Primstellen.
- Diese Intervalle tragen eine gemeinsame Restklasse bis \(L_-\). Die ganzzahlige Rekursion schließt sie ab \(L_+\) aus, mit \(1\le L_+-L_-=O(e^4Dt/\ell+1)\) auf diesen Stützen. [FH64-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH64/FH64_ROBUSTE_PHASENFASERN_UND_NENNER.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH63 konstruiert gemeinsame Restklassen auf Fortschritten mit exakt konstanter Phase.

## FH63 — Exakte Phasenfasern und Restklassen

MARKER: ABC-FH63-EXACT-FIBRE-RESIDUES-20261128

- Die festen Nenner der axialen Koordinaten liefern exponentiell viele paarweise disjunkte Gruppen gleicher Phase. Aus jeder Differenz zweier Gruppen lässt sich eine Bewegung mit Phase null und ohne alte Primexponenten gewinnen.
- Auf ausgewählten geometrischen Fortschritten sind kurze Charakterkombinationen durch ganzzahlige Zähler in einem bekannten Intervall beschrieben. Ein Schubfachargument liefert eine gemeinsame nichtverschwindende Klasse bei \(N_-\).
- Bei \(N_+\) erzwingt die Kongruenz auf denselben Stützen eine exakte ganzzahlige Zählerrekursion und schließt diese Klasse aus. Es gilt \(1\le N_+-N_-\le2\). Die gemeinsame Klasse bei der hinreichenden Präzision für alle Fensterknoten bleibt offen. [FH63-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH63/FH63_EXAKTE_PHASENFASERN_UND_RESTKLASSENINTERVALLE.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH62 verwendet einen adaptiven Phasenschritt und begrenzt gemischte Differenzen.

## FH62 — Adaptive Fenster und gemischte Differenzen

MARKER: ABC-FH62-ADAPTIVE-STEP-PRECISION-20261128

- Der Phasenabstand \(\beta\) zweier frischer Paarlifts liefert \(D=\lceil4h\beta/(e^2t)\rceil\). Mit \(N=\lceil(1+2e^2)Dt/\ell\rceil\) und \(\log(2B)\le e^2Dt/4\) genügt eine gemeinsame Klasse auf dem Pfad für den Widerspruch. Dabei gilt \(N/n\le\exp(-(1/10-o(1))e^2x)\).
- Der Endstellenvergleich ist unabhängig vom axialen Ausgangspunkt und der Zahl frischer Richtungen. Auf dem verschobenen Pfad liefert ein davon getrennter balancierter Schritt alle Klassen bis mindestens zur Größenordnung \(eD\) bei \(\log(2B)=O(D)\).
- Gemischte Differenzen in einem vollständigen Produkt ausgeglichener Schritte erfüllen \(\ell\sum_i k_i d_i\le Dt+hw+O(D)\). Hohe Teilbarkeit einer Kombination verlangt Aufhebung führender Reste. [FH62-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH62/FH62_ADAPTIVE_FENSTER_UND_MEHRDIMENSIONALE_DIFFERENZEN.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH61 senkt die notwendige Restklassenpräzision exponentiell.

## FH61 — Kleine Fenster und reduzierte Präzision

MARKER: ABC-FH61-EXPONENTIALLY-REDUCED-PRECISION-20261128

- Mit \(D=\lceil e^{-12}h/J\rceil\), \(J=\exp(\kappa e^2x)\) und Fensterbreite \(w=e^2Dt/h\) erfordern gemeinsame exakte Werte den Endstellenvergleich \(h(|c_+-c_-|-w)\le Dt+\log B+O(D)\).
- Auf dem kleinen Fensterpfad genügt \(N=\lceil(1+2e^2)Dt/\ell\rceil\) bei \(\log(2B)\le e^2Dt/4\) für den Widerspruch. Dadurch beträgt \(N/n=\exp(-\kappa e^2x+O(\log x))\).
- Auf Bögen der Länge \(\alpha\le(1-e^2)Dt/h\) sind alle Vielfachen \(j f_\alpha\) für \(|j|\le V_\alpha\) bei Normpreis \(\log(2B)=O(e^{10}Dt)\) gleichzeitig exakt darstellbar. Auf dem ganzen verschobenen Pfad sind \(\gg eD\) Ziffern bei \(\log(2B)=O(D)\) erreichbar. Das ausreichende Niveau bleibt offen. [FH61-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH61/FH61_KLEINE_FENSTER_UND_EXPONENTIELL_REDUZIERTE_PRAEZISION.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH60 konstruiert exakte rationale Darstellungen und begrenzt ihre Reichweite.

## FH60 — Exakte rationale Darstellungen im Phasenbogen

MARKER: ABC-FH60-EXACT-RATIONAL-ARC-20261128

- Eine kurze ganzzahlige Darstellung im geometrischen Fortschritt erzeugt auf jedem Bogen der Länge höchstens \(\delta(1-e/2)-e^2\) dieselbe rationale \(p\)-Einheit. Der logarithmische Koeffizientenpreis ist \(o(e^k n\ell)\) für jedes feste \(k>0\).
- Eine gemeinsame nichtverschwindende rationale Auswertung in zwei Halbfenstern mit Zentren \(c_-,c_+\) erfordert \(h(c_+-c_--W/2)\le Lt+\log B+O(n)\).
- Bei \(\log(2B)\le en\ell/8\) reicht auf dem langen Fensterpfad die Präzision \(p^{\lceil(1-3e/10)n\rceil}\) für den Widerspruch. Die gemeinsame Klasse auf diesem Pfad bleibt offen. [FH60-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH60/FH60_EXAKTE_RATIONALE_DARSTELLUNGEN_IM_PHASENBOGEN.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH59 präzisiert das zweite Moment und das Umlaufkriterium.

## FH59 — Höhenrelevante Primteiler und Restklassen

MARKER: ABC-FH59-HEIGHT-ADAPTIVE-RESIDUES-20261128

- Bei \(x=(\log R)/3\), \(H=\log c\) und \(L_x=\log\log x/\log x\) bilden nur die Primteiler mit \(v_p(S)\log p\ge H/x^2\) das zweite Moment \(Q_H\) der jeweiligen Seite. Mit dem Minimum über alle drei Seiten gilt \(\log\log c\le3x\max\{4\sqrt{Q_H L_x},x^{-1/8}\}\). Dieselbe Schranke gilt mit dem festen Schnitt \(v_p(S)>\exp(x^{7/8})\).
- Im FH58-Bereich genügt eine gemeinsame von null verschiedene Restklasse modulo \(p^n\) bei \(\log(2B)\le en\ell/8\). Die Folgerung verwendet die Produkthöhe benachbarter Fenster und den axialen Faktor nach einem Umlauf.
- Die konstruierten endlichen Differenzen ermöglichen bei diesem Budget kurze Darstellungen bis \(\min(n,(K+1)d)\) Ziffern, mit \(K\asymp e^{-1}\) und \(1\le d\le en/100\). Volle Präzision bleibt offen. [FH59-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH59/FH59_HOEHENRELEVANTE_PRIMEN_UND_RESTKLASSEN.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH58 ergänzt den direkten Weg um verschiebbare Kästen und ein gemeinsames Moment.

## FH58 — Verschiebbarer Kasten und binäre Relationen

MARKER: ABC-FH58-BINARY-RELATIONS-MOVABLE-BOX-20261128

Der axiale Mittelpunkt lässt sich ohne zusätzliche Produkthöhe verschieben. Auf einem solchen \(7/8\)-Kasten existieren nichttriviale Interpolationsrelationen mit Koeffizienten \(\{-1,0,1\}\). Alle Fenster halber Breite haben vollen Momentenrang an derselben Phasenprimzahl. Ein kurzes gemeinsames Moment würde beim Umlauf der Fenster den Widerspruch liefern. Die Größenkontrolle der ganzzahligen Darstellungen ist offen.

Die unabhängige fachliche Gegenprüfung steht aus. Die abc-Vermutung bleibt offen.

[FH58-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH58/FH58_VERSCHIEBBARER_KASTEN_UND_BINAERE_RELATIONEN.md) · [Routenentscheidung](_proof-notes/abc_transfer_2026-11-28/FH58/ROUTE_UPDATE_FH58.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH57 schärft die radikalabhängige Höhe und trennt die kurze Relation von ihrer lokalen Auswertung.

## FH57 — Zweites Primlogmoment und kurze Relationen

MARKER: ABC-FH57-HEIGHT-SECOND-MOMENT-20261128

Mit \(Q=\min_S\sum_{p\mid S}(\log p/x)^2\) gilt unbedingt \(\log\log c\le3x\max(4\sqrt{QL_x},x^{-1/8})\). Im bezeichneten schwierigen \(7/8\)-Kasten liefert die Anzahl der Knoten eine Relation mit \(\log\|z\|_1=o(n)\). Gemischte Produkte von Binomialdifferenzen können eine solche Relation dort nicht erzeugen. Offen bleibt der Nachweis einer nichtverschwindenden führenden Restsumme an einer frischen Primstelle.

Die unabhängige fachliche Gegenprüfung steht aus. Die abc-Vermutung bleibt offen.

[FH57-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH57/FH57_QUADRATISCHES_PRIMLOGMOMENT_UND_RELATION.md) · [Routenentscheidung](_proof-notes/abc_transfer_2026-11-28/FH57/ROUTE_UPDATE_FH57.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH56 verbessert die quantitative Höhe und schärft die Relationensuche.

## FH56 — Adaptive Interpolationsdimension und unbedingte Höhenschranke

MARKER: ABC-FH56-ADAPTIVE-HEIGHT-CONSTANT-20261128

Für alle primitiven Tripel ist der obere asymptotische Koeffizient von \((\log R)\sqrt{\log_3R/\log_2R}\) in \(\log\log c\) höchstens \(\sqrt2/3\). Mit \(s=\log\operatorname{rad}(S)/x\) für die Seite kleinsten Radikals gilt zusätzlich \(\log\log c\le3x\max(s\sqrt{L_x},x^{-1/8})\). Auf den allgemeinen schwierigen \(7/8\)-Kästen scheitern rechteckige Tensorrelationen auch mit lückenhaften Koordinatenmengen.

Die unabhängige fachliche Gegenprüfung steht aus. Der allgemeine abc-Beweis bleibt offen.

[FH56-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH56/FH56_ADAPTIVE_DIMENSION_UND_HOEHENSCHRANKE.md) · [Routenentscheidung](_proof-notes/abc_transfer_2026-11-28/FH56/ROUTE_UPDATE_FH56.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH55 ersetzt die Dünnheitsannahme und belegt die Primzahlphase auf der Zielskala.

## FH55 — Globale Kontaktwahl und Primzahlphase auf der Skala 7/8

MARKER: ABC-FH55-GLOBAL-CONTACT-COMPRESSION-20261128

Die Bündelung der kleinen Exponenten nach Pasten liefert den archimedischen Fehler und die punktweise lokale Schranke mit \(\exp(O(\sqrt{x\log x}))\) für beliebige Primträger. Damit gilt \(G_{1c}\) auf jeder festen Skala \(\vartheta>1/2\). Die komprimierte Hilfsprimzahlgeometrie trägt für \(\vartheta>3/4\), und ein größeres Nennerfenster trägt \(G_{1p}\) für \(\vartheta>5/6\), also auf \(7/8\). Auf dieser Skala fehlt der Nachweis des Rangabfalls.

Die fachliche Gegenprüfung steht aus. Die unbedingte Höhenschranke und abc bleiben offen.

[FH55-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH55/FH55_KONTAKT_UND_KOMPRIMIERTE_PRIMZAHLGEOMETRIE.md) · [Routenentscheidung](_proof-notes/abc_transfer_2026-11-28/FH55/ROUTE_UPDATE_FH55.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH54 begrenzt den B02-Normindex als Methode und bindet einen neuen Höheneingang.

## FH54 — Direkte Primpaarhöhe und Kontakt auf (7/8)

MARKER: ABC-FH54-NORM-COVER-DIRECT-HEIGHT-20261128

Für \(\operatorname{rad}(abc)=2pq\), \(p<q\), gilt unbedingt \(\log c\ll\log p\log q(1+\log\log p)\). Bei drei Seiten größer als eins entfällt der letzte Faktor. Auf der Skala \(7/8\) ist der Höheneingang für diese Klasse damit ausgeschlossen. Für dünne Quotiententräger liefert die direkte Route die FH47-Kontaktdaten. Ein vollrangiger Basiswechsel kann das notwendige Produkt der Primzahllogarithmen nicht senken. Der B02-Normindex kann den benötigten Aufwand bereits bei vollständigen Durchschnitten erheblich überschätzen.

Die fachliche Gegenprüfung und die optimale Potenzhöhe stehen aus.

[FH54-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH54/FH54_NORMINDEX_UND_DIREKTE_PRIMPAARHOEHE.md) · [Routenentscheidung](_proof-notes/abc_transfer_2026-11-28/FH54/ROUTE_UPDATE_FH54.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH53 bestimmt den in FH52 isolierten lokalen Block.

## FH53 — Die Hecke-Zielordnung bei 3205

MARKER: ABC-FH53-COMPACT-FREY-ORDER-3205-20261128

Der vollständige gute Zielblock bei \(3\) für \(3205\) hat genau drei \(\mathbb Q_3\)-Zweige. Er ist durch \(T_2+T_7\) erzeugt, und seine Konkurrenzkoordinaten erfüllen \(b+c-2a\equiv0\bmod9\) bei gleichen Resten modulo 3. Diese Relation erklärt den Faktor 3. Allgemein teilt \(m\) den Index \([\widetilde C:J\widetilde C]\), dessen lokale Bewertung \(\sum_i f_i\beta_i\) bei \(3205\) scharf ist.

Die fachliche Gegenprüfung und die uniforme obere Schranke stehen aus.

[FH53-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH53/FH53_B02_ZIELORDNUNG_3205_UND_NORMINDEX.md) · [Routenentscheidung](_proof-notes/abc_transfer_2026-11-28/FH53/ROUTE_UPDATE_FH53.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH52 belegt den im FH51-Folgeschritt gesuchten Rückschnittverlust.

## FH52 — Eine verlorene 3-adische Stufe im Frey-Block 3205

MARKER: ABC-FH52-COMPACT-FREY-LOSS-3205-20261128

Für \((625,16,641)\) mit \(D=3205,\ M=1\) gilt \(v_3(\delta_{3205,1})=v_3(m_{3205,1})=2\) und \(v_3(\eta)=1\). Damit kostet der Rückschnitt aus der Normalisierung bei 3 genau eine Stufe. Bei ungeraden, an beiden schlechten Stellen verzweigten absolut irreduziblen Residualdarstellungen stimmt die Bewertung des guten Projektors mit der des klassischen Grads überein.

Die fachliche Gegenprüfung steht aus. Das uniforme B02-Gradbudget bleibt offen.

[FH52-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH52/FH52_B02_RUECKSCHNITTVERLUST_3205.md) · [Routenentscheidung](_proof-notes/abc_transfer_2026-11-28/FH52/ROUTE_UPDATE_FH52.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH51 führt das kompakte B02-Gate aus FH50 aus.

## FH51 — Kompakter Frey-Zielblock 681

MARKER: ABC-FH51-COMPACT-FREY-681-20261128

Im kompakten Frey-Fall \((227,16,243)\) mit \(D=681,\ M=1\) gilt \(v_5(\delta_{681,1})=v_5(m_{681,1})=v_5(\eta)=2\). Der Gradtransfer, der Projektor aus \(T_5\) und die Sturm-Kongruenz prüfen die drei Bewertungen getrennt. Der 5-Anteil des Rückschnittverlusts ist trivial.

Die Fachprüfung steht aus. Das uniforme B02-Gradbudget bleibt offen.

[FH51-Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH51/FH51_B02_KOMPAKTER_FREY_ZIELBLOCK_681.md) · [Routenentscheidung](_proof-notes/abc_transfer_2026-11-28/FH51/ROUTE_UPDATE_FH51.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** FH50 führt den B02-Ansatz aus FH49 weiter.

## FH50 — Integraler Rückschnitt der B02-Ordnung

MARKER: ABC-FH50-B02-ORDER-SATURATION-20261128

Der Rückschnitt aus der normalisierten Konkurrenzordnung erklärt exakt den fehlenden Faktor im Projektormultiplikator. Ein einziger Konkurrenzkörper genügt für beliebig viele zusätzliche \(\ell\)-Stufen bei normalisierter Tiefe eins. Aus dem dokumentierten Multiplikator 10 bei 161a1 folgt über den guten Jacquet–Langlands-Quotienten die Kette \(\delta_{161,1}\mid m_{161,1}=\eta_{161,1}\mid10\). Die genaue Größe von \(m_{161,1}\) bleibt offen.

Die Divisibilität folgt aus der exakten Quotientenfolge und der guten Jacquet–Langlands-Projektion. Die Beweisnotiz ist zur Gegenprüfung vorgemerkt.

[Beweisnotiz](_proof-notes/abc_transfer_2026-11-28/FH50/FH50_B02_ORDNUNG_UND_RUECKSCHNITT.md) · [Routenentscheidung](_proof-notes/abc_transfer_2026-11-28/FH50/ROUTE_UPDATE_FH50.md)

> **NACHTRAG [P 2026-11-28] — ERGÄNZT.** Teilresultate und Arbeitsreihenfolge aus FH49.

## FH49 — Bedingungsgraph, B02-Gradbudget auf Rang 1

MARKER: ABC-FH49-CONDITIONAL-GRAPH-20261128

Der B02-Höhentransfer folgt aus FH25 (1.2) und FH46 (19). Auf ungeraden Primpaaren reduziert sich der Verlust auf vier Logarithmuspotenzen vor der \((1-\theta)\)-ten Wurzel. Die gemittelte CM-Produktschwelle ist exakt. Ein festes polylogarithmisches Höhenbudget trägt die numerische C40-Rangkostenungleichung auf beiden Originalzweigen. Die älteren festen FH44-Komplemente sind asymptotisch leer, und die individuellen \(D_2\)- und \(D_4\)-Normschranken folgen aus FH47. Sieben `PARTIAL_RESULT`-Claims sind an die Schlussprüfung der Fassung v7 gebunden. Das Claim-Register wächst von 371 auf 378 Einträge.

[FH49-Akte](_proof-notes/abc_transfer_2026-11-27/FH49/README.md) · [Schlussprüfung](_reviews/fh49_q2_20261128.md)

> **NACHTRAGS-HINWEIS (Stand 2026-11-27, FH48):** Additiver Nachtrag (`20/20 ACCEPT` durch `independent-review-pass`, Autoren `independent-review-pass`; `351→371` aktive Claims); alle früheren Bytes bleiben unverändert.

## FH48 — Rang 1–3 (Teilresultate und Obstruktionen)

MARKER: ABC-FH48-RANK123-20261127

**Ergebnis:** R1: bedingte Translationselimination ohne Zeilenquotienten; Zweiblock-Obstruktion $\log(N_0/N_1)\gg e^{-2}\log(1/e)$; Phasenvolumen-Gegenmaß. R2: $\delta_{D,M}$ als Hodge-Fläche des Eigenraumgitters, exakte Formel aus Kernminoren, Spektralschranke, Ein-Zykel-Nenner $k^2\kappa^2Y$ für $Y=\Im\tau_A>1$. R3: gewichtete Grad-/Arakelov-Identität mit $m_p=\sum_{D\ni p}w_D$, zyklische Familie, bedingte Transfers zu $R^{1-\delta}$, Levelkokern-Boden. Kein globaler abc-Beweis.
**Belege:** [FH48](_proof-notes/abc_transfer_2026-11-27/FH48/README.md), [Review](_reviews/fh48_q2_20261127.md).

> **NACHTRAGS-HINWEIS (Stand 2026-11-27, FH47-Q2):** Additiver Nachtrag (`20/20 Q2/ACCEPT`, `331→351` aktive Claims); alle früheren Bytes bleiben unverändert erhalten.

## FH47-Q2 — Quantitatives subexponentielles `abc`-Theorem ($\alpha=1/2$), allgemeines Eichler-Segmentlemma ($1/3+\varepsilon$, $n^2+1$ auf $5/3+\varepsilon$, semistabil $3+\varepsilon$), `C40`-Hybridform & `B02`-Koflächen-Ungleichungen

MARKER: ABC-FH47-QUANT-SUBEXP-CM-C40-AND-B02-20261127

**Ergebnis:** (A) Uniformes AM–GM-$S$-Unit-Lemma (Satz 47-A1) + kontaktabhängige Dimension $k=\lceil 10b/e\rceil, m\le 485/e^2$ + $M^*=\max_i|(v_0)_i|\ge h/(2x)$ mit $u/2$-Ball + verschobenes Produkt $F(z)=\prod_{j=0}^{m-1}\Delta_\eta(z_j-j/m)$ in Zhangs Architektur (`rz_subexp.pdf`, Palomar `PALOMAR-2026-11-20-000026.json`) beweisen unbedingt $\log c\le R^{C\sqrt{\log_3 R/\log_2 R}}$ ($R\ge 16$; modifizierte feste Wahl $\alpha=1/3$; ohne numerisches $C$ und ohne Prioritätsbehauptung) plus effektive Drei-Primzahlen-Kofaktorschranke $\log c\ll_\theta Z\max(1,A_0/\log R)\log(2R)$ (Satz 47-A3). (B) Orientiertes Eichler-Segmentlemma für beliebige zulässige $N=DM$ ($D>1$) mit $N\mid b^2-de$ ($2^{a+2}\mid b^2-de$ für $2^a\parallel M$) und $|\mathcal R_T(D,M)|\le 2\,d(b^2-de)^2$ (Satz 47-B1) + `FH45` ($\mathcal C_M=\frac{1}{2}\log M$) ergeben unbedingt $-\log\|f\|_{U_0^D(M),2}\le(\frac{1}{3}+\varepsilon)\log N+O_\varepsilon(1)$, für $n^2+1$ (mit nicht quadratfreiem $3$-Anteil $2\le v_3(N_{E_n})\le 3$) $\prod_{p\mid n^2+1}v_p(n^2+1)\ll_\varepsilon\operatorname{rad}(n^2+1)^{5/3+\varepsilon}$ und für alle überall semistabilen $E/\mathbf Q$ ($n=3$ via `FH46-A`, ungerades $n\ge 5$ mit $\frac{5n+6}{3(n-1)}$) $\prod v_p(\Delta_E),\operatorname{Tam}(E)\ll_\varepsilon N_E^{3+\varepsilon}$ sowie $\#\mathcal L(E)<(3+\varepsilon)\frac{\log N_E}{\log\log N_E}+O_\varepsilon(1)$ (Satz 47-B2); via Watkins (`Lemma 3.4`, §4) + `FH45` (21) gilt $J(K)\ge\frac{1}{2}\log\frac{N}{\gamma_{D,M,E}T_D}-O(\log\log(3N))$ samt nichtzirkulärem $D_2$-Abschluss (untere Schranken für alle $s_\varphi\ge 1$, zweiseitiges $J(K)=(\frac{1}{2}+o(1))\log N$ unter `Cor. 5.3`/$s_\varphi=N^{o(1)}$ und `Cor. 10.2`, Satz 47-B3). (C) $Q$-abhängige `C40`-Hybridform $\liminf X_r\log_2 Q_r/L^2\ge\frac{1}{2}$, $\liminf\log P_m\log_2 Q_*/L^2\ge 1$ & Großprimzahl-Zählkorollar (ohne Radikalverschärfung ggü. `FH24`, Satz 47-C1); explizite $n^2+1$-Konstanten $3/16, 3/8$ (`FH46-B`) und $3/10, 3/5$ (Satz 47-B2(2), Satz 47-C2); LFL-Extremalmodell $k_{\mathrm{ext}}=(H-t)_+/A$ & Parametergeometrie-Obstruktion $m_{\mathrm{int}}\gg k^2\gg L^{2\gamma-2}$ im Regime $\ell\asymp X_r\asymp L^\gamma$ ($\gamma>2$, Satz 47-C3). (D) Unstabilisierte Koflächen-Ungleichungen $\frac{\|\eta_w\|_2}{\sqrt{48}\nu_1}\le\ell_{\mathfrak h}^{\mathrm{stab}}(w)\le\ell_{\mathfrak h}(w)\le\sqrt V\,\|\eta_w\|_2$ (Faktor $1$), $\det G_{L^2}=\delta_{D,M}^2$, explizite Umrechnung $\frac{\sqrt{\delta_{D,M}/\Im\tau_A}}{\sqrt{48}\nu_1}\le\inf_{w\ne 0}\ell_{\mathfrak h}(w)\le\sqrt{V\delta_{D,M}/\Im\tau_A}$ (Satz 47-D1); $\|m\pi_0\|_{2\to 2}=|m|\ge\delta_{D,M}$ (`TERMINAL_METHOD` allein für abstrakte Projektoridentität als alleinigen Eingang) & gesättigtes symplektisches Gegenmodell $\mathbf Z(e_1+je_2)\oplus\mathbf Z(f_1+jf_2)$ (Satz 47-D2).
**Abnahme & Register:** `20/20 Q2/ACCEPT` durch `codex-sol-6.2` (`01a21e6c-90bd-7291-a26d-3ff9fc9ff0a4`); Gesamtregister `331→351` aktive Claims (`0 FAIL`, `18` hist. WARN). Keine globale `abc`-Höhenschranke.
**Belege:** [Hauptbeweis](_proof-notes/abc_transfer_2026-11-27/FH47/FH47_QUANTITATIVE_SUBEXP_CM_C40_AND_B02.md), [Routenentscheidung](_proof-notes/abc_transfer_2026-11-27/FH47/ROUTE_UPDATE_FH47_20261127.md), [Q2-Zertifikat](_reviews/fh47_q2_20261127.md).

> **NACHTRAGS-HINWEIS (Stand 2026-11-27, FH46-Q2):** Additiver Nachtrag (`19/19 Q2/ACCEPT`, `312→331` aktive Claims); alle früheren Bytes bleiben unverändert erhalten.

## FH46-Q2 — Atkin–Lehner-Szpiro-Verschärfung, $n^2+1$ ($8/3+\varepsilon$), All-Frey-`GLOBAL_JOIN` und Ein-Zykel-B02

MARKER: ABC-FH46-ATKIN-LEHNER-SZPIRO-N2P1-AND-ONE-CYCLE-B02-20261127

**Ergebnis:** (A) Ganzzahliger Atkin–Lehner-Projektor $W=\prod_{p^r\parallel N}(1+\sigma_f(p^r)W_{p^r})$ + `Lemma 5.6` + `arXiv:2609.17806v1` (`Cor. 2.2, 2.7`, `Prop. 3.2`) + `arXiv:2511.13969v1` beweisen **unbedingt und effektiv für alle $E/\mathbf Q$** $h(E)\ll N\frac{\log^2(\omega(N)+2)}{2^{\omega(N)}}\ll N$ und $\log|\Delta_{\min}(E)|\ll N$, sowie auf $X_0^D(M)$ (via lokalen Steinberg-Twist $\chi_p(p)=a_p=-W_p$ und $d_{t,*}W_{D,M}=W_{D,d}d_{t,*}$) $h(E)\ll\frac{\phi(D)M}{2^{\omega(D)}}\log\ell$ und semistabil außerhalb $S$ $h(E)\ll_S N\,2^{-\omega(N)}$ (ohne Literaturprioritätsbehauptung). (B) `FH45` `Korollar 45-A2(2)` + Schinzel–Tijdeman + `Lemmas 6.14–6.16` + zirkelfreies Pasten 2023 `Thm. 1.2` beweisen unbedingt $\prod_{p\mid n^2+1}v_p(n^2+1)\ll_\varepsilon\operatorname{rad}(n^2+1)^{8/3+\varepsilon}$ (statt $8$). (C) Für alle Frey-Kurven und jede zulässige Zerlegung gilt $|\log\delta_{D,M}-\log c|\ll\log(2R)$ samt $(A-1+\varepsilon)/(1-\theta)$-Transfer; schwellenfrei gelten $\gcd_{r\mid N_{\mathrm{odd}}}c_r(E)\mid 4$ (Fermat-Abstieg + `Lemma 6.12`) und $U^{\mathrm{Betti}}_{N_{\mathrm{odd}},2^{v_2(N)}}+(U^{\mathrm{Betti}}_{N_{\mathrm{odd}},2^{v_2(N)}})^{-1}\ll_\eta N^\eta$ (Standardmodell und $(-1)$-Twist); für `G-B02-RANK2-CYCLES` liefert $\|\eta_w\|_2^2=\delta_{D,M}|m+n\tau_A|^2/\Im\tau_A$ (Faktor $1$) + 3-Fall-Torsionsfreiheit ($\le 48\nu_1^2$) + $\Im\tau_A\le 163\Im\tau_E$ die allgemeine Ein-Zykel-Schranke $\delta_{D,M}\le 48\cdot 163\nu_1^2\Im\tau_E\ell_{\mathfrak h}(w)^2$ (Frey: $\ll H(a,b)\ell_{\mathfrak h}(w)^2$), während Deligne + AM–GM + `Lemma 5.6` die Gewichtsobstruktion $\sum|c_n|\sigma_1(n)\ge |m|\ge\delta_{D,M}$ beweisen. (D) $\Im\tau_E=R^{o(1)}$ auf dem `FH44`-Komplement, effektiv $\log z\ll R^{1/3}\log(2R)$ im Drei-Oddprim-Randfall $1\le k\le 4$, $D_2$-Paartest $e_i e_j\ll g_{ij}^2 N(\log N)^3/\|f_{D_{ij}}\|_2^2$, exakte $J(K)$-Invarianz (36a) + lokales $p\mid D$-Schnittkriterium $\mathcal D_{\mathrm{fin}}\ge\sum_{p\mid D}\rho_p\log p$ (36b) und $\bmod\, p_i^3$-Kongruenzsystem (37) mit explizitem Ausschlussquader $\mathcal Q(B)$ (37a).
**Abnahme & Register:** `19/19 Q2/ACCEPT` durch `codex-sol-6.2` (`01a21c94-1b8a-7602-beaa-b84afa48967e`); Gesamtregister `312→331` aktive Claims (`0 FAIL`, `18` hist. WARN). Keine globale `abc`-Höhenschranke.
**Belege:** [Hauptbeweis](_proof-notes/abc_transfer_2026-11-27/FH46/FH46_ATKIN_LEHNER_SZPIRO_N2P1_AND_ONE_CYCLE_B02.md), [Routenentscheidung](_proof-notes/abc_transfer_2026-11-27/FH46/ROUTE_UPDATE_FH46_20261127.md), [Q2-Zertifikat](_reviews/fh46_q2_20261127.md).

> **NACHTRAGS-HINWEIS (Stand 2026-11-27, FH45-Q2):** Additiver Nachtrag (`18/18 Q2/ACCEPT`, `294→312` aktive Claims); alle früheren Bytes bleiben unverändert erhalten.

## FH45-Q2 — Level-$M$-Kokern, Arakelov–Petersson-Boden ($q\ge 1$), semistabiles $5+\varepsilon$ und Shimura-$D_4$-Abschluss

MARKER: ABC-FH45-COKERNEL-ARAKELOV-FLOOR-AND-SHIMURA-CLOSURE-20261127

**Ergebnis:** (A) Gitterindex-Kürzung + Morita/CM-Idempotenten über $\operatorname{Lie}(\mathcal A)$ liefern für alle $p^n\parallel M$ (inkl. $p=2$) exakt $\mathcal C_M(P_K)=\frac{1}{2}\log M$, schärfen Pasten `Prop. 14.2` ($-\log(2\sqrt M)$), `Thm. 14.1` ($(\frac{5}{6}+\varepsilon)\log N$), `Thm. 16.1/16.4` ($N^{8/3+\varepsilon}D$ bzw. $N^{8/3+\varepsilon}$) und beweisen unbedingt das semistabile/fast-semistabile $5+\varepsilon$-Profil (statt $11/2+\varepsilon$; $37/9$ bei $n=7$, $4=4$ bei $n=9$, ohne Literaturprioritätsbehauptung; globale `abc`-Potenz bleibt $8/3+\varepsilon$). (B) $\|f\|_2^2=\frac{\mathrm e^\gamma\pi^2}{3}\frac{\phi(D)}{D}\frac{\psi(M)}{M}\exp(2\mathcal D_{\mathrm{fin}}-2\mathcal E_K-2X_K)$ und unbedingtes Hadamard–Stechkin $X_K\ge\frac{1}{2\sqrt 5}\log d_K-O(1)$ erzwingen bei $\mathcal D_{\mathrm{fin}}\mapsto 0$, $\mathcal E_K\le U$ ($U\ge 0$) stets $q\ge 1$ (exaktes stückweises FH24-Infimum $2\theta_p+5/3$ für $2\le p\le 3$, $2\theta_p+3/2+1/(2p)$ für $p>3$). (C) Selbstständige Darmon–Granville-/Shafarevich-Reparatur von `Lemma 6.10` ($(Ag^{L-2})x'^L=gy'^3-z'^2$), verlustfreies $M_4=2^t$ und $k\ge 5$ sowie universeller 4.-Primzahl-Transfer $e_1e_2e_3\ll rN(\log N)^3/\|f_{D_4,M_4}\|_2^2$ ($6\delta<\eta$). (D) Lokales $\mathcal D_{\mathrm{fin}}$-Kriterium (31), B02-Rang-2-Schnittgitter $\delta_{D,M}=|\langle u,v\rangle_J|$ / Bézout $n'_f\mid\gcd_i m_i$ und Zwei-Term-Potenzausschluss $\log c\le\ell\log(2c_0)$.
**Abnahme & Register:** `18/18 Q2/ACCEPT` durch `codex-sol-6.2` (`01a21b7b-46b1-7fe1-a61c-fb009a155d53`); Gesamtregister `294→312` aktive Claims (`0 FAIL`, `18` hist. WARN). Keine globale `abc`-Höhenschranke.
**Belege:** [Hauptbeweis](_proof-notes/abc_transfer_2026-11-27/FH45/FH45_COKERNEL_ARAKELOV_FLOOR_AND_SHIMURA_CLOSURE.md), [Routenentscheidung](_proof-notes/abc_transfer_2026-11-27/FH45/ROUTE_UPDATE_FH45_20261127.md), [Q2-Zertifikat](_reviews/fh45_q2_20261127.md).

> **NACHTRAGS-HINWEIS (Stand 2026-11-27, FH44-Q2):** Additiver Nachtrag (`17/17 Q2/ACCEPT`, `277→294` aktive Claims); alle früheren Bytes bleiben unverändert erhalten.

## FH44-Q2 — Ein-Stellen-Reduktion und unbedingtes Drei-Primzahlpotenz-Komplement

MARKER: ABC-FH44-SINGLE-PLACE-AND-THREE-PRIME-NOGO-20261127

**Ergebnis:** (A) Im reinen kubischen Körper $K_j=\mathbb Q(\alpha_j)$ trägt die Ein-Stellen-Menge $S_1=S_\infty(K_j)\cup\{\mathfrak p_{p,1}:p\in\mathcal S\}$ das vollständige kubikfreie Idealprodukt: $s_1=2+|\mathcal S|<3L_R$, $g_{j,1}(\mathcal S)\mid g_j(\mathcal S)$, $\Omega_1\le\Omega$, $A_R^{(1)}=3\log(3\kappa_1 L_R)$, Vorfaktor $L_R^9$ (bei unverändertem $P(\mathcal S)\le Q^2$). (B) Die unbedingte Einzelprimzahl-Schranke $v_p(abc)\log p\le \frac{p}{\log p}\exp(K_0\sqrt{\log R\log_2^*(R)})$ reduziert das gesamte Sub-Stewart–Yu-Komplement ($0<\delta<1/12$) auf $a_0p_1^{e_1}+b_0p_2^{e_2}=c_0p_3^{e_3}$ ($R_{\mathrm{rest}}<R^{3\delta}$, $\log(a_0b_0c_0)<2R^{3\delta+o(1)}$, $e_i\log p_i=(1-o(1))\log c$). Unbedingte Kostenschwellen ($>246\,q\log q$ für $p_j\in\mathcal S$, $p_j\ge 5$; $>8{,}99(e_j\log p_j)\log(2+0{,}38\,e_j\log p_j)$ für $p_j\notin\mathcal S$, $C_j>1$) schließen gleichmäßige $O(R^\alpha)$-Schranken ($\alpha<1/3$) für beide konkrete Preisformeln $\mathcal A_{j,\mathcal S}$ und $\mathcal A_{j,\mathcal S}^{(1)}$ auf unendlichen Komplementfolgen aus.
**Abnahme & Register:** `17/17 Q2/ACCEPT` durch `codex-sol-6.2` (`3 SOURCE_REPORTED`, `14 PARTIAL_RESULT`); Gesamtregister `277→294` aktive Claims (`0 FAIL`, `18` hist. WARN). Keine globale `abc`-Höhenschranke.
**Belege:** [Hauptbeweis](_proof-notes/abc_transfer_2026-11-27/FH44/FH44_SINGLE_PLACE_CUBIC_AND_THREE_PRIME_COMPLEMENT.md), [Routenentscheidung](_proof-notes/abc_transfer_2026-11-27/FH44/ROUTE_UPDATE_FH44_20261127.md), [Q2-Zertifikat](_reviews/fh44_q2_20261127.md).

> **NACHTRAGS-HINWEIS (Stand 2026-11-27, FH43-Q2):** Insgesamt 17 Nachträge; schwerste explizite Stufe ÜBERHOLT. Der neue ÜBERHOLT-Nachtrag steht direkt unter dem früheren FH43-Registerabsatz. Frühere Kopfstände bleiben historisch.

## FH43-Q2 — externe Abnahme gebunden, arithmetische Front offen

MARKER: ABC-FH43-Q2-ACTIVATION-20261127

**Abnahme:** 20/20 unveränderte FH43-Claims mit externem Gemini-Q2/ACCEPT gebunden; aktive Registerzahl 257→277. Status unverändert: 3 SOURCE_REPORTED und 17 PARTIAL_RESULT. Offizieller neuer Zwanzigerlauf: 0 FAIL/0 WARN; Gesamtregister: 0 FAIL und 18 unveränderte historische Warnungen. Originaldrafts bleiben erhalten; die neue aktive Kopie trägt ausschließlich ergänzte Reviewobjekte.

**Scope:** Exakt optimiert ist der normierte klassenbewertete Hilfspreis bei festem zulässigem j und gemeinsamer FH41-Schwelle u. Eine Optimalität der vollständigen tatsächlichen Kostenfunktion oder ein allgemeiner Ausschluss weiterer Q4-Eingänge folgt daraus nicht.

**Nächste Front:** Rang 1 bleibt der uniforme tatsächliche Q4-Preis auf dem großen-E-Komplement; hinreichend wäre R_(K_j)Φ_j(u)≪R^(α−δ) unter demselben uniformen Tailvertrag, 0<δ<α<1/3. Weitere Ränge: gekoppelter CM-Satz, echter C40-Logarithmuspotenzgewinn γ>2, absolutes B02-Oberbudget; F_f ist nur im geraden überall semistabilen I-Zweig die präzisierte Zielgröße. D-/additive Pflichten und optionale 128→2-Schärfung bleiben erhalten.

**Bilanz:** 20/20=100 % ausschließlich für diese externe Reviewübernahme. Keine neue Forschungs-/Reparaturrunde; verbrauchte Budgets und FH40_GLOBAL_HYBRID_SEARCH NOT_STARTED bleiben bestehen. Keine abc-Beweisquote.

**Belege:** [Abnahmeakte](_proof-notes/abc_transfer_2026-11-27/FH43_Q2/README.md), [Originalzertifikat](_proof-notes/abc_transfer_2026-11-27/FH43_Q2/GEMINI_FH43_Q2_REVIEW_ZERTIFIKAT.md), [Scope und Routen](_proof-notes/abc_transfer_2026-11-27/FH43_Q2/SCOPE_AND_ROUTE_REVIEW.md).

> **NACHTRAGS-HINWEIS (Stand 2026-11-27, FH43):** Ein neuer Nachtrag folgt; der gekennzeichnete FH42-Abschnitt und alle älteren Bytes bleiben erhalten.

## FH43 — Einheit, Klassenindex und vollständig bezahlter Preis

MARKER: ABC-FH43-ACTUAL-S-REGULATOR-20261127

Die explizite Einheit liefert R_K≤2log n+O(1) für jedes n≥1. Nur auf der quadratfreien FH40-Teilfamilie gilt hier R_K=O(logR), E=1 und der vollständige tatsächliche Preis A≪L_R²log(2+L_R). Allgemein gilt exakt R_S=R_K g_Σ Ω. Das klassenbewertete Minimum Φ_j(u)=min_𝒮 g_j(𝒮)P(𝒮)max(1,E_out(𝒮)e^(−u)) wird an strikten Exponentenschwellen erreicht und liefert A≪L_R+R_(K_j)Φ_j(u)L_R^15exp(h_R).

**Grenze:** Die Einheit liegt im Kern der Bewertungsabbildung und bezahlt den Klassenindex nicht. Die vollständige tatsächliche Preisverbesserung der E=1-Familie löst das große-E-Gate nicht. Φ optimiert einen Hilfspreis, nicht die gesamte A-Funktion; eine Hüllenuntergrenze ist keine tatsächliche Regulatoruntergrenze.

**Gatebilanz:** G-Q4-ACTUAL-S-REGULATOR-TRANSFER abgeschlossen, 1/1 = 100 % ausschließlich für dieses begrenzte Gate. FH26-Lockerung verbraucht, FH40_GLOBAL_HYBRID_SEARCH NOT_STARTED, keine mathematische Reparaturrunde und keine neue globale numerische Serie. Keine abc-Beweisquote.

**Register:** Die neue externe Q2/ACCEPT-Abnahme betrifft 18 unveränderte FH42-Claims (2 SOURCE_REPORTED, 16 PARTIAL_RESULT). Der gesondert dokumentierte Binder ergänzt ausschließlich reviews und führt 239→257 aktive Claims. 20 neue FH43-Drafts bleiben 3 SOURCE_REPORTED und 17 PARTIAL_RESULT mit reviews=[]; keine PROVED-Promotion und keine externe FH43-Abnahme. Die alten Annahmenfelder zum damaligen Reviewmangel sind historische Entstehungsangaben.

> **NACHTRAG [P 2026-11-27] — ÜBERHOLT**
> Die fehlende externe FH43-Abnahme bezeichnet den damaligen Entstehungsstand. Inzwischen sind genau diese 20 unveränderten Claims durch Gemini Q2/ACCEPT abgenommen und als zusätzliche aktive Datei gebunden; 3 SOURCE_REPORTED und 17 PARTIAL_RESULT bleiben unverändert. Die Originaldrafts mit reviews=[] und alle ursprünglichen Annahmen bleiben als historische Fassungen erhalten.
> **Beleg:** [FH43-Q2-Abnahmeakte](_proof-notes/abc_transfer_2026-11-27/FH43_Q2/README.md), Abschnitt „Bindung und unveränderte Statusgrenzen“; [Originalzertifikat](_proof-notes/abc_transfer_2026-11-27/FH43_Q2/GEMINI_FH43_Q2_REVIEW_ZERTIFIKAT.md), §3.


**Belege:** [Hauptbeweis](_proof-notes/abc_transfer_2026-11-27/FH43/FH43_EXPLICIT_UNIT_AND_ACTUAL_S_REGULATOR.md), [Routenentscheidung](_proof-notes/abc_transfer_2026-11-27/FH43/ROUTE_UPDATE_FH43_20261127.md), [Gemini-Q2-Zertifikat](_reviews/fh42_q2_20261127.md); tatsächliche Registerzahlen und Dateiabgleich im FH43-Integrationsbericht.

> **NACHTRAGS-HINWEIS (Stand 2026-11-26, FH42):** Ein neuer Nachtrag folgt; der gekennzeichnete FH41-Abschnitt und alle älteren Bytes bleiben erhalten.

## FH42 — Norm-Cap-Minimum und genaue Landau-Grenze

> **NACHTRAG [P 2026-11-27] — HISTORISCHER FH42-REGISTERSTAND:** Die hier festgehaltene fehlende externe FH42-Abnahme beschreibt den damaligen Erzeugungsstand. Die 18 unveränderten FH42-Drafts erhalten anhand des bytegebundenen Q2-Zertifikats eine neue aktive Kopie mit ausschließlich ergänzten Reviewobjekten; ihre Statuswerte, historischen Annahmenfelder und ursprünglichen Dateien bleiben unverändert. Die mathematischen FH42-Aussagen und alle bisherigen Rundenbudgets bleiben erhalten. Die neue externe Abnahme betrifft keine FH43-Ableitung.

MARKER: ABC-FH42-NORM-CAP-MINIMAX-20261126

Die gemeinsame FH41-Schwelle u bleibt erhalten. Das endliche Minimum Ψ_j(u)=min_{Y≥2}Y max(1,E_>Y(C_j)e^(−u)) liefert den vollständig bezahlten Preis A≤B≪T_jΨ_j(u)L_R^17 exp(h_R). Die Konstante 5 und die bisherigen logarithmischen Kosten bleiben beim Minimum erhalten. Das gemeinsame Profil θ+q+η<1/3 ist hinreichend; globale Profil-/Regulatorkontrolle bleibt offen.

Status: eigene Ergebnisse PARTIAL_RESULT; die vollständigen Beweise, internen Fachprüfungen und gebundenen Endreviews stehen im FH42-Proof-Verzeichnis. Das Minimum ist ≤ dem alten Preis; Gleichheit und echte Verbesserung sind an tatsächlichen Tripeln belegt.

**Genau begrenzte Obstruktion:** min B≥max_{p|abc,3∤e_p}min(p,e_p) für die explizite Landau-Hülle und alle zulässigen Orientierungen/Teilmengen. Eine tatsächliche unbeschränkte Gegenfamilie und eine Untergrenze für den tatsächlichen Regulator folgen daraus nicht.

**Gatebilanz:** G-Q4-NORM-CAP-MINIMAX abgeschlossen, 1/1 = 100 % ausschließlich für dieses begrenzte Gate. FH40_GLOBAL_HYBRID_SEARCH bleibt NOT_STARTED, FH26-Lockerung verbraucht; keine mathematische Reparaturrunde und keine neue numerische Serie. Keine abc-Beweisquote.

**Register:** Das bytegebundene externe Q2/ACCEPT-Zertifikat betrifft 40 unveränderte FH40/FH41-Claims (5 SOURCE_REPORTED, 35 PARTIAL_RESULT). Der dokumentierte Binderlauf ergänzt ausschließlich reviews und führt 199→239 aktive Claims. Die 18 neuen FH42-Drafts bleiben 2 SOURCE_REPORTED und 16 PARTIAL_RESULT mit reviews=[]; keine PROVED-Promotion und keine externe FH42-Abnahme.

**Belege:** [Hauptbeweis](_proof-notes/abc_transfer_2026-11-26/FH42/FH42_NORM_CAP_MINIMAX_AND_LANDAU_OBSTRUCTION.md), [Routenentscheidung](_proof-notes/abc_transfer_2026-11-26/FH42/ROUTE_UPDATE_FH42_20261126.md), [Gemini-Q2-Zertifikat](_reviews/fh40_fh41_q2_20261126.md); tatsächlicher Registerlauf und Dateiabgleich im FH42-Integrationsbericht.

> **NACHTRAGS-HINWEIS (Stand 2026-11-26, FH40/FH41):** Zwei neue Nachträge folgen; der gekennzeichnete FH39-Abschnitt und alle älteren Bytes bleiben erhalten.

## FH41 — adaptives Preislemma mit vollständig bezahltem Rang

> **NACHTRAG [P 2026-11-26] — ÜBERHOLT (FH42; ausschließlich Registerstand und Preisverfeinerung):** Der hier festgehaltene Stand ohne externe FH40-/FH41-Abnahme ist historisch. Die 40 unveränderten FH40-/FH41-Drafts erhalten anhand des bytegebundenen Q2-Zertifikats eine neue aktive Kopie mit ausschließlich ergänzten Reviewobjekten; die Claimstatuswerte bleiben unverändert. FH42 ergänzt das weiterhin gültige FH41-Preislemma um ein bezahltes Norm-Cap-Minimum. Eine globale Kontrolle dieses gemeinsamen Preises beziehungsweise des tatsächlichen Regulators bleibt offen. Die alten Beweise, Originaldateien und verbrauchten Rundenbudgets bleiben erhalten.

MARKER: ABC-FH41-ADAPTIVE-TAU-TAIL-GEMINI-INTAKE-20261126

Für Lambda<=D0 L_R und K(u)=#{p!=p0:log(e_p+1)>u} gibt es einen gemeinsamen u mit u+9log(9 kappa L_R)K(u)<=sqrt(18 Lambda log(9 kappa L_R)). Vollständige Extraktion mit B=e^u-1 liefert A_{j,S}<=B_{j,S}<<T_jP_j(B)L_R^17 exp(sqrt(18 Lambda log(9 kappa L_R))). Die ausgewählte Norm gehört zwingend zu derselben Schwelle. Ohne Anker gilt derselbe Mechanismus mit Lambda_all=log tau(abc). Die Kernminimierung ist zuvor auf J einzuschränken; (1,7,8) zeigt den Unterschied zum formalen Minimum.

**Aktueller Rang 1:** Q4 / G-Q4-HYBRID-ACTUAL-COST / BLOCKED_INPUT. Ein neuer Eingang muss denselben zulässigen Index und dieselbe vollständig extrahierte Primmenge kontrollieren. Die bereits bezahlte Tailrechnung allein genügt nicht.

**Gatebilanz:** G-Q4-TAU-TAIL-COMPATIBILITY abgeschlossen, 1/1 = 100 % ausschließlich für dieses begrenzte Gate; keine abc-Beweisquote. Keine neue mathematische Reparaturrunde oder globale FH40-Hybridsuche; ältere verbrauchte Budgets bleiben verbraucht.

**Register- und Reviewgrenze:** 24 neue FH41-Drafts = 3 SOURCE_REPORTED + 21 PARTIAL_RESULT; reviews=[] und keine PROVED-Promotion. Das tatsächlich gelesene externe Q2/ACCEPT-Zertifikat betrifft 18 FH39-Claims (2 SOURCE_REPORTED, 16 PARTIAL_RESULT). Seine operative Bindung wird separat belegt. Keine externe FH40-/FH41-Abnahme und keine vorweggenommene aktive Gesamtclaimzahl.

**Belege:** FH41/FH41_ADAPTIVE_TAIL_AND_GEMINI_REVIEW.md, FH41/ROUTE_UPDATE_FH41_20261126.md und FH41/ENDREVIEW_REGISTER_ROUTE_SCOPE.md im proof-notes-Ordner; dort stehen Endfassungsbindungen und mechanische Prüfergebnisse.

## FH40 — rechter Zerlegungspreis und genaue Grenze der globalen Hülle

MARKER: ABC-FH40-RHS-SPLITTING-HYBRID-COST-20261126

FH40 schließt das lokale Gate G-Q4-RHS-SPLITTING: rechte ausgewählte Primzahlen erzwingen P_+<=Q², mit exakten s- und Omega-Daten einschließlich3. Der vollständige tatsächliche Regulatorpreis bleibt getrennt von seiner Landau-Hülle. Im genau benannten festen Profilregime gilt log c << R^(theta+max(q1,2q2)) log^(3r0+4)(2R).

Eine positiv-dichte tatsächliche Familie (n,n+1,2n+1) mit drei quadratfreien Termen hat für alle Orientierungen und sämtliche Primteilmengen min C_FH26 asymptotisch R^(2/3)log^4R; dasselbe gilt für genau die neue Landau-HülleB. Die zuvor angebotene unergänzte globale Hüllenvorgabe ist damit widerlegt. Die gültige obere Höhenungleichung bleibt bestehen. Keine Regulator- oder Höhenuntergrenze und kein Ausschluss sämtlicher kubischer Methoden.

Beweisanker: Hauptfassung §§4–5 für Indexfreiheit/Zerlegung/3; §6 für tatsächliche und Landau-Kosten; §7 für positive Dichte und gleichzeitige Gegenuntergrenze; §8 für das gültige kombinierte Zertifikat. Keine numerische Infinitätsvermutung.

Rang1: Q4/G-Q4-HYBRID-ACTUAL-COST, BLOCKED_INPUT. Verbleibendes Gate: ein neuer uniformer gemeinsamer Auswahlsatz für H_act=min{E logR,min A}, E=max v_p(abc). Eine ausreichend kleine gemeinsame Oberhülle auf dem Komplement des elementaren Asts ist zulässig. Keine globale neue abc-Höhe bewiesen; FH39-Verhältnisbrücke bleibt unverändert. FH26-Lockerung verbraucht, FH40 regulär abgeschlossen, keine neue globale Lockerungs- oder Reparaturrunde begonnen.

16 neue Drafts:2 SOURCE_REPORTED,14 PARTIAL_RESULT, externe Reviews leer. Fassungsgebundene interne Gegenreviews und mechanische Prüfung stehen im Paket. Der tatsächliche kanonische Übernahmelauf ist gesondert zu belegen; diese Nachtragsvorlage behauptet ihn nicht.

[Vollständiger Beweis](_proof-notes/abc_transfer_2026-11-26/FH40/FH40_RHS_SPLITTING_AND_HYBRID_COST.md); [Routenentscheidung](_proof-notes/abc_transfer_2026-11-26/FH40/ROUTE_UPDATE_FH40_20261126.md).

> **NACHTRAGS-HINWEIS (Stand 2026-11-26, FH39):** 13 tatsächliche Nachtragsblöcke; schwerste explizite Stufe: ÜBERHOLT. Frühere Kopfstände bleiben historisch.

## FH39 — ganzer kanonischer Lift und uniforme Frey-Verhältnisbrücke

> **NACHTRAG [P 2026-11-26] — ÜBERHOLT (FH40/FH41; ausschließlich Q4-Gatestatus und Registerstand):** Der hier festgehaltene offene Q4-Suchstand ist historisch. FH40 trennt die gültige Kostenungleichung von der widerlegten Forderung einer global kleinen unergänzten Landau-Hülle. FH41 bezahlt Teilerprodukt- und Tailkosten; die gemeinsame Kontrolle von Kernträger und Primnormen beziehungsweise des tatsächlichen Regulators bleibt offen. Die FH39-Beweise und Claimstatuswerte bleiben unverändert. Die 18 FH39-Drafts erhalten auf Grundlage des vorhandenen bytegebundenen Q2-Zertifikats eine neue aktive Kopie; die historischen Texte und Originaldateien bleiben erhalten.

MARKER: ABC-FH39-CANONICAL-LIFT-UNIFORM-FREY-BRIDGE-20261126

FH39 schließt G-B02-DEPTH5-CANONICAL-LIFT (1/1 = 100 %):64S⊆L_X auf dem ursprünglichen X₀(32M) für alle positiven ungeradenM, Zeugen η=64g,β=0,A=6. Die feinen kanonischen Ordnungen sind mindestens(0,0,2,4,3,6). FH35 gibt128i*S integral. BeiTiefe fünf gelten die Teilbarkeiten n_f/m_f∣128 und n′_f/m_f∣128P(M₀). Über alle standardnormalisierten Frey-Tiefen gilt die uniforme Ungleichung n′_f/m_f≤128P(M₀); gemeinsame Teilbarkeit ist384P(M₀), weil bei2∥N derFaktor 3 erhalten bleibt. Damit ist die relative Radikalbrücke für alle positiven primitiven abc-Tripel geschlossen.

**Neuer Beweisschritt:** Die globalen sechs Komponenten werden über Endlichkeit, eindeutige supersinguläre Fasern und lokale Endpunkt-Faserlänge1 identifiziert. Die positiveInverse der5×5-Schnittmatrix begrenzt a≤(6,6,10,8,3). Die innere Primfaktorisierung gilt zu allen Ordnungen in gemischter Charakteristik. Fein–Grob-e=1/Differente0 und Reflexivität liefern64S⊆L_X. Die Gitteridentität i*S=(m_E/(c_Er_E))Z₂ω_E wird levelunabhängig begründet; kein t≥2 nötig.

**Nachweise und Claimstatus:** [FH39_CANONICAL_LIFT_AND_UNIFORM_FREY_BRIDGE.md](_proof-notes/abc_transfer_2026-11-26/FH39/FH39_CANONICAL_LIFT_AND_UNIFORM_FREY_BRIDGE.md); [Vollständige Routenentscheidung](_proof-notes/abc_transfer_2026-11-26/FH39/ROUTE_UPDATE_FH39_20261126.md). Externes Q2/ACCEPT für42 unveränderte FH36–FH38-Claims(5 SOURCE_REPORTED, 37 PARTIAL_RESULT) wird als neue aktiveKopie gebunden.18 neue FH39-Drafts(2 SOURCE_REPORTED, 16 PARTIAL_RESULT) behaltenReviews leer. Keine PROVED-Promotion. Interne Endreviews sind transparent als zwei Fachendchecks und ein getrennt verfasster Gesamtreview ausgewiesen.

**Präzise Grenzen:** Ganze Cartierverdickungen werden auf der regulären feinen Fläche bezahlt; auf dem groben Modell gelten vollständige generische DVR-/reflexiveOrdnungsbedingungen und der globale 64S-Lift. Keine Optimalität von 6/128, kein zusätzlichest≥2 und keine absolute polynomiale Höhe. ARSConjecture2.3 entspräche bei Tiefe fünf Verhältnispreis 4; das Ziel2 wäre stärker.1.494 historische Dateien bleiben eingefroren, zehn laufende Akten erhalten ausschließlich additive Nachträge. Tatsächliche Integration/Sessionende/Lockabwesenheit stehen in nachlaufenden Belegen.

> **NACHTRAGS-HINWEIS (Stand 2026-11-26, FH38):** 12 tatsächliche Nachtragsblöcke; schwerste explizite Stufe: ÜBERHOLT. Frühere Kopfstände bleiben historisch.

## FH38 — tatsächlicher elliptischer Picard-Lift mit Preis höchstens eins

> **NACHTRAG [P 2026-11-26] — ÜBERHOLT (FH39, nur offener Gatestatus):** Der in diesemFH38-Abschnitt noch offene ganze kanonischeLift ist durch64S⊆L_X mitA=6 geschlossen. Der elliptische128-Preis und die normalisierte all-depth-Verhältnisungleichung sind bezahlt. Zusätzlichet≥2/Residuenkorrekturen bleiben nur für eine optionale Schärfung offen. Neuer Rang 1 istQ4/BLOCKED_INPUT; absolute Höhe bleibt offen und alte Budgets bleiben verbraucht.

MARKER: ABC-FH38-PRICE-ONE-ELLIPTIC-PICARD-LIFT-20261126

Das tatsächliche Preis-eins-Gate ist geschlossen: b_ell(M,i)<=1 für alle positiven ungeraden M und die ursprünglichen optimalen dualen elliptischen Faktoren exakten Leiters32M. Neu ist der Beweis fürM>1; M1 bleibt ein separater früherer Eingang. Auf jeder endlichen Stufe gilt fürM>1 schematisch [2]U_(y,n)=0, daher dim I_(y,9)<=1. Dies behauptet keine stets auftretende Gleichheit b_ell=1 und keine Schranke delta_wild<=1.

**Neuer Beweisschritt:** Für A=C^C2 und rationales C wird die Normalisierung einer regulären Auflösung im Grad-zwei-Körpercover endlich lokal frei. Numerische Trivialität und Lipman12.1 machen den Pullback eines tatsächlichen Linienbündels trivial; Determinante gibt sein Quadrat trivial. Pushforward/treuflache Completion/Adjunktion und Multigrad-Sättigung liefern [2]J0(W) im partiellen Picardbild. Glatte Punkthebung und reduzierte Dichte geben [2]U_(y,n)=0 für alle n. FH37 schließt den Gruppenlift über Z2.

**Nachweise und Status:** [FH38_PRICE_ONE_ELLIPTIC_PICARD_LIFT.md](_proof-notes/abc_transfer_2026-11-26/FH38/FH38_PRICE_ONE_ELLIPTIC_PICARD_LIFT.md); [Vollständige Routenentscheidung](_proof-notes/abc_transfer_2026-11-26/FH38/ROUTE_UPDATE_FH38_20261126.md). Zehn neue Draftclaims:2 SOURCE_REPORTED,8 PARTIAL_RESULT, keine externen Reviews und keine PROVED-Promotion. Drei gebundene interne Endreviews: zwei Endchecks der fachlichen Vorarbeiten sowie ein separater adversarieller Gesamtreview. FH38_REGULAR_ROUND abgeschlossen; keine gezielte Reparatur-/Lockerungsrunde begonnen oder verbraucht.

**Weiter offen:** Ganzer kanonischer Lift ausS und zusätzliche Differentialteilbarkeit. Der Faktor2 in2i=rho^*j bleibt; kein Tiefen5-Annihilator, keine absolute Frey-Höhe und kein abc-Schluss. Die1.431 historischen Dateien bleiben eingefroren; zehn laufende Akten werden ausschließlich additiv ergänzt. Integrations- und Abschlussbelege stehen gesondert im FH38-Paket.

> **NACHTRAGS-HINWEIS (Stand 2026-11-26, FH37):** 11 tatsächliche Nachtragsblöcke; schwerste explizite Stufe: ÜBERHOLT. Frühere Kopfstände bleiben historisch.

## FH37 — exakter elliptischer Bildpreis, fester lokaler Stufentest

> **NACHTRAG [P 2026-11-26] — ÜBERHOLT (FH38, nur offener Gatestatus):** Die in diesem FH37-Abschnitt noch offene tatsächliche Preis-eins-Bildschranke ist durch die FH38-Hauptakte oben geschlossen: [2]U_(y,n)=0 für alle n und b_ell<=1. Die exakte FH37-Preisformel und ihr globaler Abstieg bleiben gültig. Der nächste offene Schritt ist der ganze kanonische Lift aus dem ursprünglichen q-integralen Gitter.

MARKER: ABC-FH37-EXACT-ELLIPTIC-IMAGE-PRICE-20261126

Für ungerades M>1 ist b_ell(M,i)=max_y dim I_(y,9), mit max∅=0. Der lokale Test erfolgt damit auf der festen Greenberg-Stufe9 (modulo512). Die tatsächliche Schranke dim I_(y,9)<=1 bleibt offen; sie ist jetzt äquivalent zur Faktorisierung jedes theta_(y,9) über die additive Spezialfaser. Die uniforme FH36-Schranke<=9 und der separate M1-Fall<=1 bleiben erhalten.

**Neue Beweisbrücke:** Identitätsdilatationen d_(r+1,r) haben Lie-Abbildung2. Die faktorisierte Verdopplung h_r hat Lie-Abbildung1 und ist étale surjektiv. Henselhebung gibt [2^b]G(W)=F_b; reduzierte schematische Greenberg-Bilder ergeben Im[2^b]=K_(b,n). Aus Gamma_n/[2]Gamma_n=Ga fällt jede nichttriviale sukzessive Bilddimension exakt um eins. Die stabile lokale Punktquotientenübertragung und der volle Abstieg identifizieren diesen Exponenten mit dem tatsächlichen Hebungspreis.

**Nachweise und Status:** [FH37_EXACT_ELLIPTIC_IMAGE_PRICE.md](_proof-notes/abc_transfer_2026-11-26/FH37/FH37_EXACT_ELLIPTIC_IMAGE_PRICE.md); [Vollständige Routenentscheidung](_proof-notes/abc_transfer_2026-11-26/FH37/ROUTE_UPDATE_FH37_20261126.md). Neue zehn Claim-Drafts:1 SOURCE_REPORTED,9 PARTIAL_RESULT; drei interne an die Hauptfassung gebundene Endreviews, keine externe Abnahme und keine PROVED-Promotion. FH37_REGULAR_ROUND abgeschlossen; keine gezielte Reparatur- oder Lockerungsrunde begonnen oder verbraucht. Kein ganzer q-integraler Lift, keine neue Teilbarkeit und kein abc-Schluss.

Die alten Beweise und Registerdateien bleiben bytegleich. Die zehn laufenden Akten erhalten additive Nachträge; die operativen Inhalts- und Abschlussbelege werden im neuen FH37-Verzeichnis geführt.

> **NACHTRAGS-HINWEIS (Stand 2026-11-26, FH36):** 10 tatsächliche Nachtragsblöcke; schwerste explizite Stufe: ÜBERHOLT. Frühere Kopfstände bleiben historisch.

## FH36 — uniformer elliptischer Picard-Lift, lokales Gruppengate geschlossen

> **NACHTRAG [PRÄZISIERT 2026-11-26 FH37]:** Die FH36-Maximumschranke bleibt gültig. Die neue Hauptakte oben bestimmt für M>1 den tatsächlichen Preis exakt aus den Bilddimensionen auf Stufe9. N bleibt bei Bedarf die globale Abstiegsstufe; die tatsächliche Preis-eins-Bildschranke ist weiterhin offen.

**ABC-FH36-UNIFORM-PICARD-LIFT-20261126** · 26. November 2026 · PROVED_LOCAL.

**Fortschritt:** G-B02-DEPTH5-LOCAL-OBSTRUCTION **1/1 = 100 %** abgeschlossen. [Hauptbeweis](_proof-notes/abc_transfer_2026-11-26/FH36/FH36_UNIFORM_ELLIPTIC_PICARD_LIFT_PROOF.md) · [vollständige Rangentscheidung](_proof-notes/abc_transfer_2026-11-26/FH36/ROUTE_UPDATE_FH36_20261126.md). Die Prozentangabe betrifft dieses lokale Eingangsgate, nicht abc.

Für das tatsächliche j=rho_*i gilt bei M>1 b_ell<=delta_wild<=9 und für alle ungeraden M b_ell<=max(1,delta_wild)<=9. Partielle globale Modelle liefern die wirklichen lokalen Picard-Gruppen; gemeinsame Punktinjektivität, unipotente elliptische Bilder und der vollständige DVR-/Gruppenabstieg bezahlen den Maximumschluss. M1 behält seinen getrennten Preis1, die Primteilerfamilie q=3 mod4 den Preis0. Der ursprüngliche Faktor2 in 2i=rho^*j bleibt erhalten.

Geminis retrospektives Zertifikat ist an10/10 Dateien und14/14 alte Auditclaims gebunden. Die neue aktive Kopie ergänzt nur Q2-/ACCEPT-Reviews bei unverändert2 SOURCE_REPORTED und12 PARTIAL_RESULT. Neue FH36-Drafts:22 Claims, davon2 SOURCE_REPORTED und20 PARTIAL_RESULT; intern geprüft, noch keine externe Freigabe dieser Fassung und keine PROVED-Promotion. Frühere Hauptakten, Drafts und Reviews bleiben unverändert.

**Rangfolge:** B02 > Q4 > CM > C40 > B02-relativ > KNS-fest. Genaues nächstes Gate: G-B02-DEPTH5-ELLIPTIC-PICARD-LIFT, tatsächliche lokale Bildannulation [2]theta_(y,N)=0 bzw. tatsächlicher modularer Gegenbefund. Eine neue scharfe Runde ist noch nicht begonnen. FH36 regulär abgeschlossen; gezielte Reparaturrunde nicht begonnen/verbraucht.

Offen bleiben der allgemeine Preis1, die rein ringintrinsische Deutung eines n_wild, die vollständige tatsächliche tau-Aktion, der globale Lift aus dem ursprünglichen q-integralen Gitter, zusätzliche Teilbarkeit, der Tiefen-fünf-Annihilator, die absolute Frey-Höhe und abc. Die operative Laptopprüfung und der Lockabschluss erhalten eigene Belege im [FH36-Ordner](_proof-notes/abc_transfer_2026-11-26/FH36).


> **NACHTRAGS-HINWEIS (Stand 2026-11-26, FH35-Gemini):** 9 tatsächliche Nachtragsblöcke; schwerste explizite Stufe: ÜBERHOLT. Frühere Kopfstände bleiben historisch.

## FH35 — Gemini-Abnahme gebunden, verlustfreie Teilfamilie und präzises lokales Folgethema

> **NACHTRAG [C 2026-11-26] — ÜBERHOLT**
> Die folgende FH35/Gemini-Etappe bleibt als historischer Stand erhalten. Ihr damals offenes lokales Gruppengate ist jetzt durch [FH36](_proof-notes/abc_transfer_2026-11-26/FH36/FH36_UNIFORM_ELLIPTIC_PICARD_LIFT_PROOF.md) geschlossen; die externe neue Bindung betrifft genau die alten14 Auditclaims. Der scharfe Preis1 und die nachfolgenden globalen Eingänge bleiben offen.
> **Beleg:** [Routenentscheidung FH36](_proof-notes/abc_transfer_2026-11-26/FH36/ROUTE_UPDATE_FH36_20261126.md).


MARKER: ABC-FH35-GEMINI-REVIEW-20261126

**26. November 2026 — Gemini-Review fachlich ausgewertet.** Live-Bindung15/15 Dateien und19/19 Claims bestätigt. Die19 alten FH35-Claims werden mit belegtem Q2/ACCEPT aktiv übernommen; Status4 SOURCE_REPORTED und15 PARTIAL_RESULT unverändert. Die historische FH35-Hauptakte und ihre ursprünglichen Drafts bleiben bytegleich. Die neuen Ableitungen haben eigene14 Draftclaims (2 SOURCE_REPORTED,12 PARTIAL_RESULT); Geminis rückblickende Abnahme deckt sie nicht.

**Neuer mathematischer Stand:** Ganze gewöhnliche und Spitzen-Invariantenringe beweisen den regulären nicht supersingulären Ort von Y. Existiert ein Primteiler q|M, q=3 mod4, sind beide Gittervergleiche verlustfrei, c_Y ist ein Isomorphismus und b_ell=0. M1 bleibt mit b_ell<=1 bezahlt. Für die wilde Restfamilie ist delta_wild<=9 als lokale kohärente Länge bewiesen, aber der uniforme globale Maximumsatz nicht. Der mittlere tatsächliche Niveau40-Ring ist rational; die vier feinen Aufblasungen sind äquivariant, und die erste schematische Ausnahmegerade ist unter der wilden Aktion fest. Höhere Aktionsterme und Quotientendefekt sind offen.

**Nächstes Einzelgate:** G-B02-DEPTH5-LOCAL-OBSTRUCTION — tatsächliche lokale unipotente Bildobstruktionen von j=rho_*i exakten Leiters32M mit Dimension<=delta_wild und Verschwinden an rationalen Punkten konstruieren. Dies ist ein Eingang zum scharfen Ziel b_ell<=1; ein PASS gäbe zunächst die uniforme Schranke<=9, keinen ganzen q-integralen Lift. Rangfolge B02, Q4, CM, C40, B02-relativ geschlossen, KNS-fest geschlossen. Keine neue FH36-/Reparaturrunde begonnen oder verbraucht.

Belege: [Prüfantwort](_proof-notes/abc_transfer_2026-11-26/FH35_GEMINI_REVIEW/FH35_GEMINI_REVIEW_RESPONSE.md), [vollständige Routenentscheidung](_proof-notes/abc_transfer_2026-11-26/FH35_GEMINI_REVIEW/ROUTE_UPDATE_FH35_GEMINI_20261126.md), [Originalreview](_proof-notes/abc_transfer_2026-11-26/FH35_GEMINI_REVIEW/GEMINI_REVIEW_ORIGINAL_20261126.txt). Operativer Endbeleg folgt separat im Paketordner; diese Passage behauptet keinen zukünftigen Lock-/Registerabschluss.


> **NACHTRAGS-HINWEIS (Stand 2026-11-26, FH35):** 8 tatsächliche Nachtragsblöcke; schwerste explizite Stufe: ÜBERHOLT. Frühere Kopfstände bleiben historisch.

## FH35 — Rationale feine Diagonale und uniformer Vergleich des tatsächlichen Paares

> **NACHTRAG [2026-11-26, FH35-Gemini, PRÄZISIERT]:** Die folgende FH35-Abschlussfassung bleibt historisch unverändert. Das inzwischen eingegangene externe Review ist für19 Claims bei unverändertem Status gebunden; zusätzliche neue Resultate und die nicht geschlossene Maximumbehauptung stehen im vorangestellten Review-Nachtrag. Keine rückwirkende Ausweitung des alten Zertifikats auf neue Ableitungen.

<!-- ABC-FH35-DEPTH5-CANONICAL-NERON-20261126 -->

**Ergebnis (PARTIAL_RESULT):** Für das tatsächliche normale Paar X=X0(32M), Y=X/〈σ〉, M positiv ungerade, gilt auf beiden Modellen 2L_Z⊆Λ_Z⊆L_Z, mit L_Z=H0(Z,ω) und Λ_Z dem Gitter der invarianten Nérondifferentiale. Der neue lokale Beweis löst den feinen Diagonalring C durch vier Punktaufblasungen auf und zeigt R¹π_*O=0, einschließlich der ersten schematischen doppelten Geraden. Der ganze grobe Paartransport und die Kontrolle von Spitzen und gewöhnlichen Stellen bezahlen den uniformen Vergleich. Bei M=1 gilt auf X0(32) sogar L_X=Λ_X.

**Elliptischer Preis:** Für P=ρ*:J_Y→J_X, N=ρ_* und j=Ni bleiben 2i=Pj und 2i*η=j*Tr_ρη erhalten. Es gilt 2Tr_ρ(L_X)⊆Λ_Y. Bei einem zusätzlich vorhandenen kanonischen Lift η=2^a g+β, i*β=0, liefert j*(2^{eY}Tr_ρη)∈2^tRω_E exakt 2^{a+eY+1−t}i*g∈Rω_E. Bei eY1 gewinnt t1 nichts über die direkte Quellschranke; ein weiterer Zweiergewinn braucht t≥2 oder einen besseren individuellen Vergleich.

**Nächstes Einzelgate:** G-B02-DEPTH5-ELLIPTIC-PICARD-LIFT: Für das tatsächliche j=ρ_*i auf E⁰ den uniformen Hebungsexponenten b_ell≤1 nach Pic⁰_Y beweisen oder einen tatsächlichen modularen Gegenbefund finden. Bezahlt ist bereits b_ell≤δ_Y≤g(Y), δ_Y=length(L_Y/Λ_Y); bei M1 folgt ein [2]-Lift. Der allgemeine Schluss „2-Defekt ⇒ [2]-Lift“ scheitert an expliziten glatten Gruppenmodellen und wird nicht als Ersatzbeweis verwendet.

**Grenze:** 19 separate Draftclaims, davon15 PARTIAL_RESULT und4 SOURCE_REPORTED; drei an dieselbe Hauptfassung gebundene interne Endreviews. Kein uniformer verlustfreier Vergleich, keine Rationalität der wilden Niveau-160-Ringe, kein voller Lift aus dem q-integralen S, keine neue modulo-vier-Annihilation und kein Tiefen-fünf-Annihilator. Keine formale PROVED-Promotion oder externe Abnahme, keine neue absolute Frey-Höhe; abc bleibt aktiv. FH35 hat keine Reparaturrunde begonnen oder verbraucht.

[Hauptbeweis](_proof-notes/abc_transfer_2026-11-26/FH35/FH35_CANONICAL_NERON_COMPARISON_PROOF.md) · [Routenentscheidung](_proof-notes/abc_transfer_2026-11-26/FH35/ROUTE_UPDATE_FH35_20261126.md) · [Interner Reviewindex](_proof-notes/abc_transfer_2026-11-26/FH35/FH35_INTERNAL_REVIEW_INDEX_20261126.md). Haupt-SHA256: `c8a84a969d181c25eb7ec306179c0070338d4173a7acb17bb7cac73a6f39095e`.


> **NACHTRAGS-HINWEIS (Stand 2026-11-25, FH34):** 7 tatsächliche Nachtragsblöcke; schwerste explizite Stufe: ÜBERHOLT. Frühere Kopfstände bleiben historisch.

## FH34 — Vollständiges Tiefen-fünf-Modell und integraler mittlerer Pullback

> **NACHTRAG [P 2026-11-26] — PRÄZISIERT**
> Der hier noch offene tatsächliche kanonische–Néron-Vergleich ist durch FH35 mit den expliziten Inklusionen 2L_Z⊆Λ_Z⊆L_Z für beide Modelle bezahlt. Der Faktor2 aus 2i=ρ*ρ_*i bleibt erhalten. Offen ist jetzt der scharfe tatsächliche elliptische Picard-Lift b_ell≤1; der längenabhängige Lift ist vorhanden. Dies ändert die FH34-Modell- und Pullbacksätze nicht und behauptet keine uniforme Gittergleichheit.
> **Beleg:** [FH35 TheoremeA–C und §§9–11](_proof-notes/abc_transfer_2026-11-26/FH35/FH35_CANONICAL_NERON_COMPARISON_PROOF.md) sowie [aktuelle Rangentscheidung](_proof-notes/abc_transfer_2026-11-26/FH35/ROUTE_UPDATE_FH35_20261126.md).

<!-- ABC-FH34-DEPTH5-MODEL-DIFFERENT-20261125 -->

**Ergebnis (PARTIAL_RESULT):** Für die tatsächlichen normalen Modelle X_n=X0(2^nM) über Z2, M positiv ungerade, und den mittleren Pfeil h:X_5→X_3 gilt h*κ/2∈H0(X_5,ω_5) für jedes κ∈H0(X_3,ω_3). Die sechs Komponenten haben v(2)=(1,1,2,2,1,1), die relative Differente von h ist (1,1,4,4,1,1). Das ganze feine Modell und der ganze diagonale Invariantenring mit Einbettung sind bestimmt; die Diagonale ist am geschlossenen Punkt nicht flach.

**Entscheidende Präzisierung:** Der neue diagonale Pfeil ρ:X0(32M)→Y ist in Charakteristik null geometrisch zusammenhängend und étale vom Grad zwei. Sein Jacobi-Pullback hat Kern der Ordnung zwei. Schon E=J0(32), i=id, widerlegt den automatischen Schluss σi=i⇒i=ρ*j. Die tatsächlich verfügbare Identität lautet 2i=ρ*(ρ_*i) auf demselben ursprünglichen E. FH33 bleibt in seinem eigenen Tiefen-drei-Scope bestehen.

**Nächstes Einzelgate:** G-B02-DEPTH5-PICARD-NERON: kanonischer–Néron-Kotangentenvergleich des tatsächlichen Tiefen-fünf-Paares, mit sichtbarem Faktor2; im wilden zyklischen C2-Fall ist der entsprechende Niveau-160-Eingang zu isolieren. Für M=1 bleibt der größere Stabilisator gesondert. Erst danach globale Lifts aus dem ursprünglichen q-integralen Gitter und elliptische Schlussannihilation. Für FH34 wurde keine Reparaturrunde begonnen/verbraucht; eine künftige Lockerung eines konkreten unveränderten Blockers muss vorab einmalig gebucht werden, danach bei fortbestehendem Blocker BLOCKED_INPUT und Reranking.

**Grenze:** 23 neue separate Draftclaims (19 PARTIAL_RESULT, 4 SOURCE_REPORTED). Drei interne Endreviews binden denselben vollständig geprüften Endhash. Keine externe Freigabe oder formale PROVED-Promotion, kein ganzer Tiefen-fünf-Annihilator, keine neue absolute Frey-Höhe; das globale abc-Ziel bleibt aktiv.

**Beweiskern:** A=B[u,v]/(u²+Pu−z,v²+Qv−w), zP=wQ=−2; C=A^σ=B[T]/(T²+2T−z³−w³−z³w³) mit T=zwuv−zu−wv. Die Identität zw(2u+P)(2v+Q)=4(T+1) zahlt die tatsächliche Differente. Das positive Vorzeichen ord(f*κ)=e·ord(κ)+δ und Reflexivität liefern die Integralität über alle geschlossenen wilden Punkte. Für h*κ/4 und ρ*ξ/2 sind die beiden äußeren Zielordnungen≥1 notwendig und hinreichend.

[Hauptbeweis](_proof-notes/abc_transfer_2026-11-25/FH34/FH34_DEPTH5_MODEL_AND_DIVIDED_PULLBACK_PROOF.md) · [Routenentscheidung](_proof-notes/abc_transfer_2026-11-25/FH34/ROUTE_UPDATE_FH34_20261125.md) · [Interner Reviewindex](_proof-notes/abc_transfer_2026-11-25/FH34/FH34_INTERNAL_REVIEW_INDEX_20261125.md). Haupt-SHA256: `4f1ce01b758032d48c44a77cd0fdbf1b0bccb1f77c2a7234d1b270af66ade22a`.

> **NACHTRAGS-HINWEIS (Stand 2026-11-25, FH33):** 6 tatsächliche Nachtragsblöcke; schwerste explizite Stufe: ÜBERHOLT. Frühere Kopfstände bleiben historisch.

## FH33 — Vollständiger Kotangentenannihilator auf dem ursprünglichen E

> **NACHTRAG [P 2026-11-25] — PRÄZISIERT**
> Das damals offene Tiefen-fünf-Modell-/Bewertungsgate ist durch FH34 im bezeichneten kanonischen Gitterscope geschlossen. FH33 bleibt als Tiefen-drei-Ergebnis unverändert; sein direkter ursprünglicher Faktor darf nicht auf den neuen étalen Diagonalpfeil übertragen werden, wo tatsächlich 2i=ρ*(ρ_*i) gilt. Offen ist jetzt der konkrete kanonische–Néron-Vergleich, nicht erneut die Modellidentifikation.
> **Beleg:** [FH34 §§1–10](_proof-notes/abc_transfer_2026-11-25/FH34/FH34_DEPTH5_MODEL_AND_DIVIDED_PULLBACK_PROOF.md) und [neues Einzelgate](_proof-notes/abc_transfer_2026-11-25/FH34/ROUTE_UPDATE_FH34_20261125.md).

<!-- ABC-FH33-ACTUAL-COTANGENT-CLOSURE-20261125 -->

**Ergebnis (PARTIAL_RESULT):** Für den ursprünglichen optimalen elliptischen Faktor vom exakten Leiter N=8M, M ungerade, gilt 2i*S⊆Z2 omega_E, äquivalent zu v2(c_E r_E/m_E)≤1. Die gesamte Kette (7.40)–(7.44) ist mit FH29–FH32 zusammengesetzt. Für die Frey-Unterfamilie N=8M0, M0 ungerade quadratfrei, folgt n_f/m_f|2 und nprime_f/m_f|2∏_(q|M0)(q+1).

**Beweiskern:** Der affine Picardkern ist Konstantentorus mal Produkt der positiven Jets. Das tatsächliche G_a-Bild landet im zweiten Faktor. Am trivialen Stabilisator ist [2](a,b,p,q,c)=(0,0,a²,b²,0); Reduziertheit der Quelle erzwingt a=b=0. Ihre Tangenten (0,ps²+cs³,qt²,0) haben gegen das FH32-Profil keine Residuen. Am C3-Punkt trägt das Orbitprodukt die Norm; im wilden Fall wirkt der tatsächliche ursprüngliche E-Faktor mit FH30-Lemma7.2 und grober q-Zweigverschwindung. So gilt i*eta∈2R omega_E; mit i*eta=4i*g folgt der Satz.

**Nächstes Einzelgate:** Tatsächliches normalisiertes feines/grobes X0(32M)-Kettenmodell mit div(2), Komponentenmultiplizitäten und Höhen-eins-Bewertungen. Die Typenformel aus CNS §5.9 ergibt (1,1,2,2,1,1); gleiche reduzierte Restriktionen reichen bei Vielfachheit zwei nicht für Division durch zwei. Nach höchstens einer vorab gebuchten gezielten Reparaturrunde mit unverändertem Blocker neu reranken.

**Grenze:** 20 neue separate Draftclaims (16 PARTIAL_RESULT, 4 SOURCE_REPORTED), drei an den gelesenen Endhash gebundene interne Reviews; keine externe Freigabe und keine PROVED-Promotion. Kein Satz für Tiefe fünf, keine neue absolute Frey-Höhe, abc bleibt aktiv.

[Vollständiger Beweis](_proof-notes/abc_transfer_2026-11-25/FH33/FH33_COTANGENT_ANNIHILATOR_PROOF.md) · [Routenentscheidung](_proof-notes/abc_transfer_2026-11-25/FH33/ROUTE_UPDATE_FH33_20261125.md) · [Interner Reviewindex](_proof-notes/abc_transfer_2026-11-25/FH33/FH33_INTERNAL_REVIEW_INDEX_20261125.md). Haupt-SHA256: `489f00355f220333160c3e758cb80a258973a5a00b344a7a8fdfaff16adb4b38`.

> **NACHTRAGS-HINWEIS (Stand 2026-11-25, FH29–FH32):** 5 tatsächliche Nachtragsblöcke; schwerste explizite Stufe: ÜBERHOLT. Frühere Kopfstände bleiben historisch.

## FH29–FH32 — Register der vier neuen Teilbeweise

> **NACHTRAG [P 2026-11-25] — ÜBERHOLT**
> Der damalige offene geometrische Tiefen-drei-Schluss ist durch FH33 vollständig im bezeichneten Scope rekonstruiert. Historische Beweise und ihre Reviewbindungen bleiben gültige unveränderte Fassungen. Offen bleiben anbieterfremde Prüfung, das tatsächliche Tiefen-fünf-Modell und absolute Höhen/abc.
> **Beleg:** [FH33-Hauptbeweis](_proof-notes/abc_transfer_2026-11-25/FH33/FH33_COTANGENT_ANNIHILATOR_PROOF.md) und [neues Einzelgate](_proof-notes/abc_transfer_2026-11-25/FH33/ROUTE_UPDATE_FH33_20261125.md).

<!-- ABC-FH29-FH32-LAPTOP-SYNC-20261125 -->
**Status der eigenen Ergebnisse: PARTIAL_RESULT mit internen Reviews; Quellenberichte SOURCE_REPORTED.** Details stehen in den Forschungsakten:

| Runde | Abgegrenztes Ergebnis | Beleg |
|---|---|---|
| FH29 | Tatsächliches integrales Quelle–Quotient-Paar und Paartransport hinter (7.30) | [Paarbeweis](_proof-notes/abc_transfer_2026-11-25/FH29/FH29_INTEGRAL_PAIR_PROOF.md) |
| FH30 | Niveau 40, Differentialgitter, Picard–Néron, (7.31) und lokales Lemma 7.2 | [Modell- und Gitterbeweis](_proof-notes/abc_transfer_2026-11-25/FH30/FH30_LEVEL40_PICARD_NERON_PROOF.md) |
| FH31 | Globaler kanonischer Schritt (7.11): 8g, beide integralen Faktoren und grobe Hecke-/Support-Kette | [Höchster Term](_proof-notes/abc_transfer_2026-11-25/FH31/FH31_GLOBAL_HIGHEST_TERM_PROOF.md) |
| FH32 | Alter Lift κ, η=(8g−b₄*κ)/2, vollständiger M₀-Term und Polprofil (7.32)–(7.39) samt Existenzabstieg | [Residuenlift](_proof-notes/abc_transfer_2026-11-25/FH32/FH32_GLOBAL_RESIDUE_LIFT_PROOF.md) |

**Offen:** (7.40)–(7.44), tatsächliche Faktorisierung auf dem ursprünglichen E und die Zusammensetzung mit FH30-Lemma 7.2. Theorem 7.1 bleibt SOURCE_REPORTED; r=5 und allgemeines abc werden nicht abgeschlossen. Die vier separaten Draftregister enthalten **70 Claims = 57 PARTIAL_RESULT + 13 SOURCE_REPORTED**, kein PROVED. [Genaues Folgegate](_proof-notes/abc_transfer_2026-11-25/FH32/ROUTE_UPDATE_FH32_20261125.md).


> **NACHTRAGS-HINWEIS (Stand 2026-11-25, FH28):** 4 tatsächliche Nachtragsblöcke; schwerste explizite Stufe: ÜBERHOLT. Frühere Kopfstände bleiben historisch.


## FH28 — Die geometrische Zielklasse und Frey-Korollare

> **NACHTRAG [P 2026-11-25] — ÜBERHOLT**
> Der damalige FH28-Fortsetzungsstand ist durch die intern ausgearbeiteten FH29–FH32-Teilbeweise bis (7.39) abgelöst. Offen bleiben (7.40)–(7.44), die Zusammensetzung zum ganzen Theorem 7.1 und der vom r=3-Kandidaten nicht erfasste Leiterexponent 5; frühere FH28-Ergebnisse werden dadurch nicht zurückgenommen.
> **Beleg:** [FH32-Routenstand](_proof-notes/abc_transfer_2026-11-25/FH32/ROUTE_UPDATE_FH32_20261125.md).


<!-- ABC-FH28-GEOMETRIC-COROLLARIES-COMPANION-20261125 -->
[FH28: geometrische Korollare und Routenentscheidung](_proof-notes/abc_transfer_2026-11-25/FH28/ROUTE_UPDATE_FH28_20261125.md). [Eigenrekonstruktion](_proof-notes/abc_transfer_2026-11-25/FH28/FH28_GEOMETRIC_COROLLARIES_AUDIT.md) und [Root-Abnahme](_proof-notes/abc_transfer_2026-11-25/FH28/FH28_ROOT_MATHEMATICAL_REVIEW.md).

A⊆S⊆S_End=End_Q(J0(N))∩A_Q⊆O. Die Endomorphismenordnung ist endlich und ganz überZ, weil sie das ganzzahlige Betti-Gitter erhält. ARS Lemma4.2 identifiziert d_SEnd(e_f)=m_f. Daher n/m=ord_SEnd/S([m e_f]) und nprime/m=ord_SEnd/A([m e_f]). Keine Ersetzung durch den Index des ganzen Quotienten.

ARS Theorem2.2 macht n/m auf Frey-Leveln zur Zweierpotenz. FH27 gibt D_N=6^δ∏_(q|M0)(q+1), δ=[v2(N)=1]. Also odd(nprime/m)|3^δ∏odd(q+1). Beiδ=1 ist M0>1: Das einzige positive primitive Tripel mit M0=1 ist1+1=2 und hat v2(j)=6, also keinen multiplikativen Leiterexponenten1. Ein ungerades q0|M0 bezahlt3 durch (q0+1)/(2q0)≤2/3; damit odd(nprime/m)≤2M0=rad(abc).

Fürν=v2(abc)≥4 liefert die standardnormalisierte Gleichung nach x=4X,y=8Y+4X ungeradesc4 und v2Δ=2ν−8. Somit N=M0 beiν=4 und N=2M0 beiν≥5, n=m und nprime/m|D_N. Aus der komplexen FlächeH/c und logD_N≤logN+O(loglog(2N)) folgen die genaue Höhenklammer und lognprime≪N^(1/3)log³(2N). Die Umkehrung aus nprime≪N^C liefert nur im angegebenen Scope c≪R^(C−1)log²(2R).

Auf additiven Frey-Leveln bleibt a_f=min{a:2^a m e_f∈S⊗Z2} offen. Das abstrakte S_k={(x,y):x≡y mod2^k} zeigt, dass Ordnungskette und Primträger allein keine obere Tiefe geben. Der neu berichtete Hexagon-Satz ist wegen der noch ungeprüften Integralkette kein Eingang dieser Beweise.


> **NACHTRAGS-HINWEIS (Stand 2026-11-25, FH27):** 3 tatsächliche Nachtragsblöcke; schwerste explizite Stufe: ÜBERHOLT. Frühere Kopfstände bleiben historisch.


## FH27 — Ganze Spur und gewöhnliche Momente bezahlen n'/n

> **NACHTRAG [P 2026-11-25] — ÜBERHOLT**
> Der FH27-Beweis bleibt gültig; seine dort noch offene anbieterfremde Abnahme liegt jetzt mit33 passenden Dateihashes und76 realen Claims vor. FH28 ergänzt die korrigierten geometrischen Frey-Korollare und integriert den relativen Hauptsatz konkret ins englische Manuskript; der additive geometrische Zweierdefekt bleibt offen.
> **Beleg:** [FH28-Abnahme und genaue Grenze](_proof-notes/abc_transfer_2026-11-25/FH28/FH28_ROOT_MATHEMATICAL_REVIEW.md) §§1–8; [Routenentscheidung](_proof-notes/abc_transfer_2026-11-25/FH28/ROUTE_UPDATE_FH28_20261125.md).


<!-- ABC-FH27-RELATIVE-ANNIHILATOR-COMPANION-20261125 -->
Die [Root-Abnahme](_proof-notes/abc_transfer_2026-11-25/FH27/FH27_ROOT_MATHEMATICAL_REVIEW.md) bindet vier vollständige Fachnoten. C=A[U_q:q∥N], J=(U_p:p²|N)B erfüllen B=C⊕J additiv und B/J≅C als Ringe. Auf jedem primitiven Oldblock liefern die expliziten quadratvollen Nullvektoren den integralen Rückzug; S=B∩A_Q=C∩A_Q.

Ganze simultane Galoisspuren liefern t_q mit Komponenten a_q(g) bzw.(q+1)ε_q(g). Das lineare Funktional L(X_I)=∏t_q/(q+1) tötet den vollständigen rationalen Kernel und fixiert Skalare. Daher annihiliert D_+=∏(q+1) den ganzen Quotienten S/A außerhalb N_sf. Eine halbe Matrixspur wäre ein anderes Funktional.

An p∥N werden nur die Komponenten über der Zielform benutzt. Edixhovens Gewicht-2-Trägheitsspur erzwingt dort Ordinarität auch für p=2. Bei ungeradem p rekonstruiert (c t(σ)−t(τσ))/(c−1) den ganzen Unitroot α; bei 2 gilt für jedes j≥0 die ganze Formel2α^j=t(σ^j)+t(τσ^j). Ein freies Z für U2 und die exakte alte/neue Kernelprüfung halten den Zweierpreis konstant. Daraus folgt r_f|2^[v2(N)=1]D_+.

Die theoretische Grenze liegt jetzt bei n/m und absoluten Höhen, nicht mehr bei der relativen Zielklassentiefe. Keine globale Annihilation aller ziel-fremden S/A-Faktoren an p∥N. [FH27: exakter relativer Preis und Routenentscheidung](_proof-notes/abc_transfer_2026-11-25/FH27/ROUTE_UPDATE_FH27_20261125.md).


> **NACHTRAGS-HINWEIS (Stand 2026-11-25, FH26):** 2 tatsächliche Nachtragsblöcke; schwerste explizite Stufe: ÜBERHOLT. Frühere Kopfstände bleiben historisch.


## FH26 — Präzise kubische Sätze statt globalem No-go

> **NACHTRAG [P 2026-11-25] — ÜBERHOLT**
> Die damalige offene relative B02-Tiefe ist durch FH27 im rationalen Gewicht-2-Scope intern bezahlt: r_f|2^[v2(N)=1]∏_(q∥N)(q+1). n/m und absolute Höhen bleiben getrennt offen. Die freigegebenen C40-/KNS-Inserts sind nun konkret im englischen Hauptmanuskript integriert. Neue offene Rangfolge: Q4-Kostenprofil, CM, C40, geometrisches B02; jeweils neuer Input erforderlich.
> **Beleg:** [FH27-Routenentscheidung](_proof-notes/abc_transfer_2026-11-25/FH27/ROUTE_UPDATE_FH27_20261125.md).


<!-- ABC-FH26-CUBIC-AUDIT-CONSOLIDATION-20261125 -->
Die [Root-Abnahme](_proof-notes/abc_transfer_2026-11-25/FH26/FH26_ROOT_MATHEMATICAL_REVIEW.md) und zwei vollständige Fachnoten enthalten die neuen Beweise. Für festes F∈Z[U,V], über Q irreduzibel vom Grad3, und teilerfremde nichtproportionale homogene ganzzahlige x,y gleichen positiven Grades ist P=F(x,y) zu ab(a+b) teilerfremd. Für primitive positive Tripel gilt gcd(|P(a,b)|,abc)|C_P=|P(0,1)P(1,0)P(1,−1)|. Ein irreduzibler Faktor von P hat mindestens Grad3; Bugeaud–Győry macht alle reinen abc-Primträgerausnahmen effektiv endlich. Der stärkere punktweise Schluss scheitert an F=U³−2V³ und (5,4,9), P=−3.

Bei 0<|disc F|≤D0 sind die markierten Paare (F,z) mit F(z)=1 effektiv endlich modulo GL2(Z). Zusätzliche Reduktionsmatrizen können unbeschränkt hohe Information tragen. F_p=U³−pV³ und c=2^p widerlegen die Ausdehnung des Endlichkeitsschlusses auf log D=o(log c).

Die [kubikfreie Note](_proof-notes/abc_transfer_2026-11-25/FH26/FH26_CUBEFREE_REGIME_AUDIT.md) beweist Zulässigkeit, Dstar=9T²/gcd(3,T)² und volle S-Extraktion. Sie schreibt den vollständigen Preis von Pasten Theorem1.8 mit gleicher äußerer Konstante vor dem Minimum über alle zulässigen Orientierungen und S aus. Der Restfaktor darf keinen Primteiler aus S behalten. Globale Minimalkostenkontrolle bleibt offen; im festen Kern-/Alphabetregime genügt schon Bugeaud–Győry1996 für c≤R^C.

[Konsolidierter Companion-Beweisentwurf](_proof-notes/abc_transfer_2026-11-25/FH26/FH26_COMPANION_RESULT_DRAFT.md): fester Zweiertransfer und abc-Teilerprodukt aus FH25, q-freier C40-Flächenbeweis aus FH24, genauer Gewichtstransfer aus FH22. Kein neuer externer Beweisstatus, keine behauptete Optimalität des Liminf-Werts1, keine variable Zweiertiefe. [FH26: Beweise, Kostenhülle und Routenentscheidung](_proof-notes/abc_transfer_2026-11-25/FH26/ROUTE_UPDATE_FH26_20261125.md).


> **NACHTRAGS-HINWEIS (Stand 2026-11-25, FH25):** 1 tatsächliche Nachtragsblöcke; schwerste explizite Stufe: ÜBERHOLT. Frühere Kopfstände bleiben historisch.


## FH25 — Ausgeschriebener KNS-Anschluss und korrekter Frey-Benchmark

> **NACHTRAG [P 2026-11-25] — ÜBERHOLT**
> Die damalige Priorität „Q4-Kandidatenauswahl noch nicht ausgeführt“ ist durch FH26 überholt. Der kubikfreie Kandidat ist zulässig; globale Kostenkontrolle bleibt BLOCKED_INPUT. Feste Regime sind klassisch stärker beschränkt, und das behauptete Drei-Klassen-No-go ist nicht bewiesen. Neue Reihenfolge: relative B02-Tiefe, Q4-Kostenprofil, CM, C40; KNS im festen Scope geschlossen. Gültige FH25-/FH24-/FH22-Resultate bleiben erhalten.
> **Beleg:** [FH26-Routenentscheidung](_proof-notes/abc_transfer_2026-11-25/FH26/ROUTE_UPDATE_FH26_20261125.md).


<!-- ABC-FH25-FREY-PERIOD-KNS2-20261125 -->
Die [Hauptsynthese](_proof-notes/abc_transfer_2026-11-25/FH25/FH25_KNS_ABC_TRANSFER.md) enthält den vollständigen festen Zweieranschluss: Φ₂=1_(R_r), lokaler Paarungswert1, kontrollierter endlicher Weil-Raum; positive Mittelung der quadrierten Theta-Differenz; Trägerdilation γ↦2^rγ und Anwendung nur der ursprünglichen quadratfreien KNS-Zählung. Die Spektralidentität wird über Adjungiertheit, gewöhnliche/starke Multiplizitäteins und den ersten Whittakerwert vollständig angeschlossen. Mit der allgemeinen arithmetischen Peterssonnorm folgt ||φ||∞≪_(r,ε)N^(1/4+ε), uniform0≤r≤8.

Die vorhandene FH23-Norm-/Zellenmontage liefert damit ∏_(p|D)v_p(Δ)≪εMN^(13/6+ε) für zulässige M mit zwei ungeraden Primstellen. Paar-/Dreierblöcke, Pasten15.1 und15.2 geben **τ(abc)≪εrad(abc)^(13/6+ε) für alle positiven primitiven Tripel**. Das ist der vollständige KNS-basierte Fallback, keine abc-Höhenschranke und keine bereits publizierte neue Erweiterung.

Die [Frey-Höhennote](_proof-notes/abc_transfer_2026-11-25/FH25/FH25_FREY_PERIOD_HEIGHT_AUDIT.md) korrigiert den Gemini-Faktor1/2: komplexe Periodenfläche≈H/c, folglich logm_E=logc+logN−logH+O(loglogN); richtiges abc-Ziel2+ε. [Root-Abnahme](_proof-notes/abc_transfer_2026-11-25/FH25/FH25_ROOT_MATHEMATICAL_REVIEW.md). [FH25: Beweise und Routenentscheidung](_proof-notes/abc_transfer_2026-11-25/FH25/ROUTE_UPDATE_FH25_20261125.md).


## FH24 — Zwei neue ausgeschriebene Fortsetzungen

> **NACHTRAG [P 2026-11-25] — ÜBERHOLT**
> Die damalige FH24-Priorität ist durch die ausgeführte FH25-Prüfung überholt: B02 absolut ohne neuen Frey-Preis; KNS2NEW im festen kompakten Gewicht-2-Scope samt vollständigem13/6-abc-Fallback intern geschlossen. Nächste Auswahl ist Q4. Die gültigen FH24-CM-/C40-Ergebnisse bleiben erhalten; der Frey-Modulargradbenchmark lautet2+ε.
> **Beleg:** [FH25-Routenentscheidung](_proof-notes/abc_transfer_2026-11-25/FH25/ROUTE_UPDATE_FH25_20261125.md).


<!-- ABC-FH24-HOLDER-C40-GATES-20261125 -->
Das [Hölder-Lemma](_proof-notes/abc_transfer_2026-11-25/FH24/FH24_HOLDER_PHASE_AND_SHARPNESS.md) und die [CM-Auswahlnote](_proof-notes/abc_transfer_2026-11-25/FH24/FH24_CM_NONVANISHING_AUDIT.md) geben unter ihren expliziten Hypothesen q_p=1+β+2θ_p+(2/p)max(1−3β/2+σ,2σ). Für p4 gilt der strikte5/3-Gewinn genau bei θ₄+σ/4<1/12−β/8. Der [Quellenaudit](_proof-notes/abc_transfer_2026-11-25/FH24/FH24_LP_SOURCE_AUDIT.md) belegt den fehlenden passenden Eingang im begrenzt geprüften Bestand; bloße Nichtverschwindungsexistenz bezahlt kein kleines Paketmittel. L′/L wird ausdrücklich nur einseitig nach oben benötigt.

Die [C40-Hauptnote](_proof-notes/abc_transfer_2026-11-25/FH24/FH24_C40_FIXED_S_AUDIT.md) und die [unabhängige Gegenanalyse](_proof-notes/abc_transfer_2026-11-25/FH24/FH24_C40_PASTEN_COUNTERANALYSIS.md) beweisen logP_m≥(1−ε)L²/Y schließlich. Der neue q-freie Weg kombiniert Pasten2.1(ii), die verschobene Tailfläche und die archimedische Höhenbilanz mit adaptiver Schwelle. Er ist unabhängig vom5/3-Entwurf; γ bleibt2. Die früheren1/4-/1/2-Konstanten innerhalb der Arbeitsableitung sind ausdrücklich nur schwächere Zwischenresultate.

[Root-Abnahme und vollständige Grenzen](_proof-notes/abc_transfer_2026-11-25/FH24/FH24_ROOT_MATHEMATICAL_REVIEW.md). Alle eigenen neuen Aussagen bleiben PARTIAL_RESULT; keine numerische m-Schwelle, keine optimale-Konstanten- oder Neuheitsbehauptung. [FH24: Beweise, Quellen und Routen](_proof-notes/abc_transfer_2026-11-25/FH24/ROUTE_UPDATE_FH24_20261125.md).


## FH23 — Vier getrennte Beweispakete

<!-- ABC-FH23-GEMINI-KNS-CM-20261124 -->
Die [KNS-Note](_proof-notes/abc_transfer_2026-11-24/FH23/KNS_SUPNORM_AUDIT_FH23.md) beweist den korrekten Einsetzschritt zur inversen Norm M N^(7/6+ε), mit quadratfreiem Level und echter neuer Eigenform. Der [Produkt-Assembler](_proof-notes/abc_transfer_2026-11-24/FH23/FH23_PRODUCT_ASSEMBLER_AND_SCOPE.md) hält verfeinerte Zellen, das gesamte semistabile Produkt und abc-Produkte auseinander:13/6 als KNS-Zelle,19/4 als allgemeiner semistabiler Preis; auf der intern rekonstruierten CM-Strecke5/3 beziehungsweise4.

Der [CM-Audit](_proof-notes/abc_transfer_2026-11-24/FH23/CM_PAIR_PREPRINT_AUDIT_FH23.md) und die [unabhängige arithmetische Gegenprüfung](_proof-notes/abc_transfer_2026-11-24/FH23/FH23_PAIR_ARITHMETIC_COUNTERREVIEW.md) rekonstruieren den öffentlichen Zhang-Entwurf. Der Gesamtpreis5/3 für abc-Bewertungsprodukte bleibt PARTIAL_RESULT. Die zusätzlichen Zweierpotenzen werden dort durch Paarzählung bezahlt, ohne eine neue Eigenform von ihrem Level herunterzustufen.

Die [Scope-/C40-Note](_proof-notes/abc_transfer_2026-11-24/FH23/SCOPE_AND_RADICAL_TRANSFER_FH23.md) beweist den konditionalen γ-Transfer und korrigiert die unzulässige2-adische Ausdehnung der zitierten Eisenstein-Sätze. Alle Geltungsbereiche, Gegenprüfungen und nächsten Gates: [FH23: Belege, Routen und genaue Grenzen](_proof-notes/abc_transfer_2026-11-24/FH23/ROUTE_UPDATE_FH23_20261124.md). Allgemeines abc, H4,W_m und die B-02-Familienhöhe bleiben offen.


## FH22 — Pasten-Radikalbudget, gewichteter 3/2-Endpunkt und begrenzte Routenausschlüsse

<!-- ABC-C40-FH22-NEON-PASTEN-20261124 -->
Die [C40-Hauptnote](_proof-notes/abc_transfer_2026-11-24/FH22/C40_FH22_PASTEN_RADICAL_AND_V_20261124.md) beweist für jedes feste A≥0 und K>51.9 schließlich m^A V_m ≤ P_m^(3/2−1/(KZ)); Grundlage ist log P_m ≫ L²/Y am ursprünglichen primitiven Tripel. K=60 ist konkret zulässig; eine numerische Anfangsschwelle ist nicht bestimmt.

Die [H4-/Frey-Note](_proof-notes/abc_transfer_2026-11-24/FH22/NEON_FH22_H4_Q4_FREY_AUDIT_20261124.md) begrenzt den festen Wronskianmethodenstopp und beweist den direkten Frey-Kubikzerfall. Die [Hecke-Note](_proof-notes/abc_transfer_2026-11-24/FH22/NEON_FH22_GRH_HECKE_AUDIT_20261124.md) lokalisiert den CM-Preis, konkretisiert die bekannte C34-Barriere und beweist D_sat=(H/IH)_tors sowie D_sat↪(H/F)/I(H/F) bei vollem T-flachem F.

Status aller neuen mathematischen Draftclaims: PARTIAL_RESULT. Drei schriftliche hashgebundene Gegenprüfungen desselben Anbieters; 18/18 exakte algebraische Kontrollen. Keine Neuheitsbehauptung und keine PROVED-Promotion. [FH22-Beweise und Routenentscheidung](_proof-notes/abc_transfer_2026-11-24/FH22/ROUTE_UPDATE_FH22_20261124.md); H4, W_m und allgemeines abc bleiben offen.


## Nachtrag C40/FH17 — BT, äußere Rauheit und gemeinsamer Jetzähler (23.11.2026)

<!-- ABC-C40-FH17-COFACTOR-ROUGHNESS-20261123 -->
In der unveränderten FH13-Zerlegung u_q=OJv teilt n=OJ²v den ursprünglichen Wert q−1. Für n≤mathcalX^(3/4) ist der ganze Faserpreis durch min(C OJv,C' mathcalX ell/(OJ²v)) begrenzt, ell=loglogmathcalX/logmathcalX. Die Restordnungszählung N_y(z)≤K_y sqrtz gibt K_y mathcalX^(3/4) ell^(3/4) O^(−1/2)J^(−5/4). Für n>mathcalX^(3/4) kostet die ausdrücklich abgeschnittene J-Summe nur K_y mathcalX^(5/8)logmathcalX O^(−1/2) und ist uniform absorbierbar.

Alle tatsächlichen äußeren Kerne sind y-rau und teilerfremd zu m. Für B≥max(e^2560,y^2560) gilt die ganze Summe≤8sqrtB/(logy C_m(B^(1/2560);y)), einschließlich des niedrigen Bereichs und aller Selbergfehler. Daraus folgt mit y=cY² und c=(c0/64)^2 die explizite Klasse B_*=L^(1/3)ell^(−3/2)(logy)^2exp(c0Y/(2Z)); die verbleibende Stewart-Reserve ist exakt5c0/16 und liefert schließlich W≤Lexp(−c0Y/(4Z)).

Für die ergänzende ursprüngliche Darstellung q=2jO+1 kostet die ganze Kofaktorsumme höchstens2(1+logJ). Der gemeinsame Preis bleibt gegen das eindimensionale Primzahlsieb zu minimieren. Die exakte gekappte Hilfstiefe lautet für N_r=r^(J−d_r)A_hasse(d_r,−5/r)≠0: min(v_q(A(U^m))−d_r e_q,e_q)=min(v_q(N_r),e_q). Somit summiert sich ihre logarithmische Masse über die ganze tatsächliche Zweigfamilie höchstens zu log|N_r|. Kein Bau eines genügend günstigen Zertifikats ist daraus allein abgeleitet.

[FH17-Note](_proof-notes/abc_transfer_2026-11-23/C40_FH17_MOVING_COFACTORS_AND_ROUGHNESS_BUDGETS_20261123.md) · [Audit](_results/C40_FH17_AUDIT_20261123.json) · [Handoff V](_handoffs/STATE-ABC-GPT6-FORTSETZUNG-2026-11-23-V.md)


## Nachtrag C40/FH16 — Gesamter terminaler Siebpreis (23.11.2026)

<!-- ABC-C40-FH16-TERMINAL-PHASE-20261123 -->
Unter den versionsgebundenen FH15-Eingängen besitzt die tatsächliche terminale Familie q=2O+1, y-raues O, gcd(O,m)=1 und e_q=K*. Setze R=mathcalX/2, Q=Q*, Delta=(Q−R)_+ und rho_m=2Delta/mathcalX. Für Q<=R ist die Familie leer. Sonst ist w_q=eta log(Q/q).

Das gemischte Sieb verbietet modulo ungeradem p<=D die Klassen0,1, wenn p<=y oder p|m, sonst nur0; an2 nur0. Sein exakter quadratischer Preis ist
W(T_m) <= eta[Delta−R log(1+Delta/R)]/G_m(D) + eta log(1+Delta/R)D^6.
Der selbständige Eulerprodukt-/Markov-Nachweis gibt G_m(D) >= logD logy B_m(D^(1/64);y)/256. Bei genügend breitem Delta und D=floor(Delta^(1/10)) ist der Fehler vollständig bezahlt. Zusammen mit der elementaren kurzen Fensterhülle folgt für y=c_tarY^5:
W(T_m) << 1+mathcalX*rho_m²/(log(mathcalX)*logy).

Dies bezahlt die ausdrückliche kleine positive Phase, aber nicht das volle terminale oder nichtterminale H4. Zusätzlich sind der verlustfreie Idealtransfer mit groß bleibendem Rest, der Zielquotient Rang2/Index5 und der notwendige rohe Theorem1-Preis G<N sigma/(logU+log5) ausgeschrieben. Der letzte Preis betrifft nur den präzisen natürlichen Anwendungsscope.

[FH16-Note](_proof-notes/abc_transfer_2026-11-23/C40_FH16_TERMINAL_PHASE_SIEVE_AND_HEIGHT_BUDGETS_20261123.md) · [Audit](_results/C40_FH16_AUDIT_20261123.json) · [Handoff U](_handoffs/STATE-ABC-GPT6-FORTSETZUNG-2026-11-23-U.md)


## C40/FH15 — registrierte Teilresultate vom 23.11.2026

<!-- ABC-C40-FH15-QUANTIZED-DEPTHS-20261123 -->
Für die unveränderten Originaldaten H0=91·19²·131^10, U=H0^5, r=2,3 und eta=19/10 liefert FH15 einen strikten quantisierten Primdeckel und im äußeren Streifen q>X_Y/2^(1/b_Y) dieselbe exakte Bewertung e_q=K*=5^s. Die kanonische ursprüngliche Erstlage gilt auf dieser gemeinsamen Tiefe. Ganze zusammengesetzte Kernfasern erhalten den Preis min{bX_Y/(2O), 8bX_Y/[phi(O)log(X_Y/O)]}, zusätzlich zum bestehenden FH13/FH14-Preis. Für O>X_Y/4 bleiben q=2O+1, t in {O,2O} und K_m(u)=1.

Weitere präzise Teilaussagen: synthetischer Nichtimplikationsbeweis trotz voller Stewart-Hülle und FH14-Summierbarkeit; Produktbudget für jeden nichtkollinearen polynomial kurzen gemeinsamen Schatten; Redundanz genau zweier Theorem-2-Einsetzungen von Bugeaud gegenüber bezahlten FH11-Klassen. Die Literaturprinzipien von FH11/FH12 werden nicht als neu gefunden ausgegeben. Sämtliche Beweise, Quantoren, Schwellen und Scope-Grenzen stehen in der [privaten Hauptnote](_proof-notes/abc_transfer_2026-11-23/C40_FH15_QUANTIZED_DEPTHS_AND_SIMULTANEOUS_BUDGETS_20261123.md); dies ist nur der Registereintrag.

[Exakter Prüfer](_scripts/verify_c40_fh15_quantized_depths_20261123.py) · [Ergebnis](_results/C40_FH15_QUANTIZED_DEPTHS_20261123.json) · [Draftclaims](_claims/drafts/c40_fh15_20261123.json) · [Audit](_results/C40_FH15_AUDIT_20261123.json) · [Handoff T](_handoffs/STATE-ABC-GPT6-FORTSETZUNG-2026-11-23-T.md). Die endlichen Strukturmodelle sind keine positiven tiefen H4-Treffer. H4 bleibt offen; keine PROVED-Promotion oder externe Begutachtung.

## 23.11.2026 — FH14, Registrierung des neuen Abschnitts

**Marker:** ABC-C40-FH14-GLOBAL-COLLISIONS-20261123. **Status:** PARTIAL_RESULT. Die vollständigen Beweise stehen ausschließlich in der verlinkten Hauptnote.

- §§3–4: t/gcd(t,m)=u genau dann, wenn t=u K_m(u) h mit h|m und gcd(h,u)=1; F_(m,s)<=E_s R_s D_s. Ganze Kernfaser min(A_Y O^(-s_Y), beta X/(2O)).
- §§5–6: Kanonisches Escape bei h<=q schließt alle kritischen m pro Paar aus. Alle 94 relevanten Paare bis q=251 ausgeschlossen; q>=257 hat T_q(k0)>exp(q). Jede Primzahl hat je Zweig höchstens einen kritischen Index.
- §§7–9: kumulative tatsächliche Masse mit vollem Stewart-Faktor, quantitative Logblock-Ausnahmen und Sum_m W_crit(m)/L_m^(10/9) exp(aY_m/Z_m)<infinity für jedes feste a<1000/42039. Abstrakte Spitzenfolge verhindert den unzulässigen Schluss auf punktweises O(L).
- §§10–11: exaktes Volltiefengitter und Rang-eins-Beschränkung; separater s=1/2-Endpunkt mit bezahlter Klasse O_2<=L^(1/3).

H4/NAV21-(V)/W-beta/HCT-B02-Familienuniformität/abc bleiben offen. Interne Reviews sind keine externe fachliche Freigabe; keine PROVED-Promotion.

[FH14-Hauptnote](_proof-notes/abc_transfer_2026-11-23/C40_FH14_GLOBAL_COLLISION_BUDGET_AND_HENSEL_ESCAPE_20261123.md) · [Übergabe S](_handoffs/STATE-ABC-GPT6-FORTSETZUNG-2026-11-23-S.md) · [Audit](_results/C40_FH14_AUDIT_20261123.json)


## 23. November 2026 · C40/FH13: Absorption und synchronisierte Bewertungen

**ABC-C40-FH13-TARGET-ABSORPTION-20261123 — PARTIAL_RESULT.** Für eta19/10 ist die gesamte tatsächliche Klasse A_(c_tarY^5)(ord_qU)|m durch L*exp[-5Y/(18Z)]=o(L) bezahlt. Entscheidend ist die kanonische Zielordnung u=OJv mit OJ²v|q-1: Neu erzeugte einfache Faktoren J werden vollständig summiert. Übrig bleibt ein explizites Moment der zu m teilerfremden einfachen Kerne O. Das ist ein zusätzlich kontrollierter Bereich neben FH12; die größere ursprüngliche Schwelle Y^10 darf nicht auf den unabsorbierten Faktor übertragen werden. Große Quadratausnahmen und kleine Zielordnungen tragen bezahlte O(L)-Preise. Die lokale gcd-Bewertung ist lambda_q, nicht die ursprüngliche tiefe affine Bewertung. **H4 und abc bleiben offen.** [Beweisentwurf](_proof-notes/abc_transfer_2026-11-23/C40_FH13_TARGET_ORDERS_AND_SYNCHRONIZED_VALUATIONS_20261123.md) · [Prüfer](_scripts/verify_c40_fh13_target_orders_20261123.py) · [Übergabe R](_handoffs/STATE-ABC-GPT6-FORTSETZUNG-2026-11-23-R.md). 13 Draftclaims PASS0/0; finite Reproduktion und interne Gegenprüfung, externe Abnahme offen.


## 23. November 2026 · C40/FH12: einfache Ordnungskerne und direkte Gewichtssummen

**ABC-C40-FH12-SIMPLE-CORES-20261123 — PARTIAL_RESULT.** Die gesamte kritische Originalmasse mit P_1(ord_q U)<=c_etaY^10 ist bei eta19/10 o(L); große Ordnungsprimfaktoren mit Exponent>=2 sind dabei erlaubt. Die direkte Gewichtssummation entfernt den früheren Vorfaktor Y. Kernmoment- und Primfamilienbudgets tragen ihre vollständigen Summenkosten. Exakte Schatten- und gcd-Identitäten bestimmen die durch Hilfszahlen erhaltene Tiefe; die verbleibende Masse mit großem einfachem Ordnungsprimfaktor bleibt offen. **H4 und abc sind nicht geschlossen.** [Beweisentwurf](_proof-notes/abc_transfer_2026-11-23/C40_FH12_SIMPLE_ORDER_CORES_AND_WEIGHTED_FIBERS_20261123.md) · [Prüfer](_scripts/verify_c40_fh12_simple_cores_fibers_20261123.py) · [Übergabe Q](_handoffs/STATE-ABC-GPT6-FORTSETZUNG-2026-11-23-Q.md). Endliche Tests und12 Draftclaims bestanden; interne Gegenprüfung, externe Abnahme offen.


## 23. November 2026 · C40/FH11: glatte Grundperioden und kurze Relationen

**ABC-C40-FH11-ORDER-DIVISORS-20261123 — PARTIAL_RESULT.** Die tatsächliche kritische Teilklasse mit P+(ord_q U)<=Y^9 besitzt bei eta19/10 die punktweise Gewichtsobergrenze L^(80/81+o(1)); die größere Klasse bis c_etaY^10 kostet insgesamt o(L). Der Beweis koppelt Ordnungsindex und gewichtete Divisoren und verwendet für glatte Perioden ein endliches Eulerprodukt direkt über deren Primfaktoren. Ergänzend liefern kurze Relationen zum wirklichen kgV B und die Zielperiodenidentität C=B/gcd(B,m) eigenständige Familienmajoranten. **Die große-Ordnungsprimfaktor-Restmasse, H4 und abc bleiben offen.** [Beweis und Voraussetzungen](_proof-notes/abc_transfer_2026-11-23/C40_FH11_ORDER_DIVISOR_WINDOW_AND_SHORT_RELATIONS_20261123.md) · [Endliche Daten](_results/C40_FH11_ORDER_DIVISORS_RELATIONS_20261123.json) · [Prüfer](_scripts/verify_c40_fh11_order_divisors_relations_20261123.py) · [Übergabe P](_handoffs/STATE-ABC-GPT6-FORTSETZUNG-2026-11-23-P.md). Interne Gegenprüfung und Scope-Linter bestanden; keine anbieterfremde Abnahme.

## 23. November 2026 · C40/FH10: gewichtete Erstindex-Reduktion

**ABC-C40-FH10-FOREST-CRT-20261123 — PARTIAL_RESULT.** Für feste1<eta<2 ist H4 äquivalent bis zum Faktor ceil(1/(eta−1)) zu derselben Summe über echte Primstellen beim selben Index ohne gegenseitige Periodenteilung. Bei eta19/10 liegt eine Waldstruktur vor, Faktor2. Die globale CRT-Zerlegung entscheidet die Verträglichkeit, nicht die Höhe des kanonischen Vertreters. Ein ausdrücklich separates variables-H-Modell erzeugt echte gemeinsame Erstindizes2 mit scharfem notwendigen Basispreis (logH)^(10/29)/loglogH. **H4 für H0 und abc bleiben offen.** [Beweis und Bedingungen](_proof-notes/abc_transfer_2026-11-23/C40_FH10_FOREST_CRT_AND_COLLISION_REDUCTION_20261123.md) · [Endliche Daten](_results/C40_FH10_FOREST_CRT_20261123.json) · [Prüfer](_scripts/verify_c40_fh10_forest_crt_20261123.py). Interne Gegenprüfung erfolgt; anbieterfremde Prüfung offen. FH9-Liminf-Provenienz per NACHTRAG korrigiert.


> Nach der Überlängenregel beginnt hier die aktive Fortsetzung. Der direkte Vorläufer bleibt mit 999 Zeilen als historischer Teil am bisherigen, verlinkten Pfad. Damit bleiben seine Querverweise auf die Beweisakten gültig. [Beweisnotiz 11](ABC_EXPEDITION_PROOFNOTE_11_DERIVATION_AND_SECTOR_ROUTE.md)

## 21. November 2026 · Exponent am festen Normort

Die Faktoren \(sH\pm2u\sqrt{sd}\) der quadratischen Normgleichung liefern nach Reduktion der Exponenten modulo \(2b\) einen kleinen Quotienten am festen Ort über \(p\mid u\). In der \(p\)-adischen Linearform hat die letzte Basis Höhe \(O((\log N)/b)\). Das begrenzt den Exponenten des größten beweglichen Primteilers und ergibt die abc-Schranke für eine Tripelseite im erweiterten Zweiprimfall. Auch eine feste Anzahl kleinerer beweglicher Primteiler ist zulässig. [Beweisakte](_proof-notes/abc_fester_normort_zweiprim_2026-11-21/BEWEIS_FESTER_NORMORT.md) · [Routenkarte](ROUTENKARTE_5.md)

Der nächste offene Bereich beginnt, wenn die logarithmische Größe der kleineren Primteiler oberhalb der in Proposition 2.19 angegebenen Schwelle liegt. [Beweisauftrag](_proof-notes/abc_fester_normort_zweiprim_2026-11-21/ROUTE_UPDATE.md)


## ABC-DISKRIMINANTE-ZWEIPRIM-20261121 · Höhe und Primexponenten

Für jeden Teiler j≥2 des größten Exponenten b gilt W ≪ j²(log(2j)+J_j), wobei nur die kleineren Primzahlen mit j∤a_i in J_j eingehen. Die Schranke liefert eine erweiterte abc-Bedingung und schließt zusammengesetzte b weiter aus. [Beweisakte](_proof-notes/abc_diskriminante_zweiprim_2026-11-21/HOEHE_UND_DISKRIMINANTE.md) · [Nächster Test](_proof-notes/abc_diskriminante_zweiprim_2026-11-21/ROUTE_UPDATE.md)


## ABC-NORMFORM-WURZELKOERPER-20261121 · Primexponent am Nennerort

Proposition 2.21 beseitigt auch den großen Primexponenten im Bereich q≤exp((log(2+log N))^δ) für δ<1/2, bei festem Normprimträger. Die unabhängige stündliche Gegenprüfung soll den Hensel-Schritt und die Trennung der Einheitenfelder kontrollieren. [Beweis](_proof-notes/abc_normform_wurzelkoerper_2026-11-21/NORMFORM_BEWEIS.md) · [Arbeitsanschluss](_proof-notes/abc_normform_wurzelkoerper_2026-11-21/ROUTE_UPDATE.md)


## ABC-RESTTRAEGER-KOPPLUNG-20261121 · Restträger und kubische Identitäten

Die gemeinsame Nennerkorrektur summiert die negativen Bewertungen gegen die Gesamthöhe der Koeffizienten. Das erlaubt die Folgerung v_v(G)=1 unter JQ log(2Q) ≤ η_F W selbst bei wachsender Anzahl weiterer Primzahlen. [Wirksame Abschätzung](_proof-notes/abc_resttraeger_und_kopplung_2026-11-21/RESTTRAEGER.md) · [Kubische Identitäten](_proof-notes/abc_resttraeger_und_kopplung_2026-11-21/KUBISCHE_KOPPLUNG.md)


## ABC-NORMPOTENZEN-RESTKLASSEN-20261121 · Faktorisierung und endlicher Test

Die linearen Faktoren bei Quadraten und die Kreisteilungsfaktoren bei ungeraden Potenzen tragen jeweils eigene bewegliche Primzahlen. Bei höchstens so vielen Primzahlen wie Faktoren werden höhere Bewertungen über den Satz für einen einzigen Primteiler und die superelliptischen Sätze ausgeschlossen. [Beweis und Rechenproben](_proof-notes/abc_normpotenzen_und_restklassen_2026-11-21/NORMPOTENZEN.md)


## ABC-WACHSENDE-NORMPOTENZEN-20261121 · Gleichmäßige Kreisteilungsabschätzung

Für den Kreisteilungsgrad D gelten außerhalb der festen Stellenmenge die Exponentenschranke log b=O(D²) und im geraden Fall W≪D⁵. Für primzahliges m außerhalb der festen Menge tritt m im Kreisteilungsfaktor exakt einmal auf, falls es den linearen Faktor teilt, sonst gar nicht. 10 682 Ganzzahlprüfungen deckten 728 tatsächliche Überlappungen ab. [Beweis mit Bedingungen](_proof-notes/abc_wachsende_normpotenzen_2026-11-21/EINHEITLICHE_KREISTEILUNG.md)

Korollar 2.24 und Proposition 2.25 durch den dritten Astra-Lauf bestätigt. Beide Arbeitsfassungen enthalten den präzisierten Satztext und die Zerlegung nach dem Erstauftreten. Die nach der Prüfung hergeleitete schärfere Exponentenschranke steht in Abschnitt 6 der Beweisnotiz. [Herleitung und Prüfstand](_proof-notes/abc_wachsende_normpotenzen_2026-11-21/ROUTE_UPDATE.md)


## ABC-ZWEIER-DREIERZERLEGUNG-20261121 · Zweier- und Dreieranteile von Normexponenten

Die neue Zählgrenze gilt bei hinreichend großer kleinster Drehungsnorm. Norm 7, m=27 und F={2,3,7} widerlegen eine pauschale Vereinzelung ohne diese Schwelle. Die kleine Drehungsnorm kann über die in Abschnitt 7 beschriebene endliche Zählkorrektur berücksichtigt werden. Die unabhängige Prüfung von Proposition 2.26 ist vorbereitet. [Beweis und Prüfauftrag](_proof-notes/abc_ternare_kreisteilung_2026-11-21/ROUTE_UPDATE.md)


## ABC-KREISTEILUNGS-RESTKLASSEN-20261121 · Restklassen der früheren Kreisteilungsfaktoren

Beide Sprachfassungen enthalten die lokale Kongruenz, die Querbeziehung und die benachbarten Potenzen. Im Beweisentwurf über feste Normprimträger wird die wiederholte Primzahlmasse für q bis H^(2/3) im Mittel durch O(H/log H) beschränkt. Größere q werden getrennt weiter untersucht. [Beweise und Prüfstand](_proof-notes/abc_restklassen_erstbewertungen_2026-11-21/ROUTE_UPDATE.md)


## ABC-RADIKAL-MITTELWERT-GITTER-20261121 · Mittlerer Radikalverlust

Die neue Fassung enthält den Mittelwert ohne Sparsitätsannahme bis zur quadratischen Primzahlschranke einschließlich logarithmischer Faktoren. Im Rang zwei ist die teilerfremde Gitterzählung für den exponentenabhängigen Anteil nötig. Große Primzahlen außerhalb der Schwelle bleiben offen. [Herleitung und Prüfstand](_proof-notes/abc_radikal_mittelwert_2026-11-21/ROUTE_UPDATE.md)

Astra hat 2.26 bis 2.30 sowie die Exponentenschranke bestätigt. Die übernommene Proposition 2.31 gibt log b=O(D log(2D)) und verbessert die Gradbedingung im gewichteten Satz über Normpotenzen. [Gegenprüfung und Arbeitsanschluss](_proof-notes/abc_radikal_mittelwert_2026-11-21/ROUTE_UPDATE.md)


## ABC-QUADRATISCHE-FAKTORZERLEGUNG-20261121 · Kleine Teilkörper

Die Beweisschritte zur quadratischen Zerlegung, zur Bewertungstrennung, zur logarithmischen Form und zur Quadratfreireduktion sind in den beiden Sprachfassungen als 2.32 und 2.33 eingearbeitet. Die rationale Zerlegung steht im Anschluss. PDF-Bau, Seitenkontrolle und symbolische Tests sind abgeschlossen. Die unabhängige mathematische Gegenprüfung steht aus. [Herleitung, Quellen und Prüfstand](_proof-notes/abc_quadratische_faktorzerlegung_2026-11-21/ROUTE_UPDATE.md)


## ABC-GEMISCHTE-ERSTBEWERTUNGEN-20261121 · Gemischte Bewertungen

Proposition 2.34 steht in beiden Arbeitsfassungen. Vier exakte Hensel- und CRT-Beispiele prüfen darunter gruppierte Reste, Bewertungsaufteilung über dem quadratischen Körper und den alten Primteiler fünf. Die unabhängige Kontrolle der analytischen Schlusskette ist offen. [Herleitung und Prüfstand](_proof-notes/abc_gemischte_erstbewertungen_2026-11-21/ROUTE_UPDATE.md)


## ABC-NACHBARBEWERTUNGEN-20261121 · Benachbarte Faktoren

Beide Fassungen enthalten Proposition 2.35 mit der lokalen Serienformel, der gemeinsamen Kongruenz und der Mehrprimzahlvariante. Die erste Rechenrunde bestätigt 110 Nachbarvergleiche und 252 Fälle mit zwei Multiplikatoren. Die unabhängige mathematische Gegenprüfung ist offen. [Herleitung und Prüfstand](_proof-notes/abc_nachbarfolgen_2026-11-21/ROUTE_UPDATE.md)


## ABC-BLOCKQUOTIENTEN-20261121 · Blockquotienten

Das fünfte Stundenreview bestätigte 2.32 bis 2.35. Die redaktionellen Präzisierungen sind zweisprachig eingearbeitet. Proposition 2.36 ist neu und durch 16 exakte Vergleiche gestützt. Ihre unabhängige Prüfung steht aus. [Herleitung und Prüfstand](_proof-notes/abc_blockquotienten_2026-11-21/ROUTE_UPDATE.md)


## ABC-GITTERINDEX-LUCAS-20261121 · Gitterindex und Lucas-Folgen

Proposition 2.37 und der Lucas-Abgleich stehen in beiden Arbeitsfassungen. Quellen geprüft, 224 Gitterindizes und 140 exakte Rang-eins-Summen nachgerechnet. Der vollständige Rang-eins-Mittelwert bleibt eine offene Aufgabe, wenn rationales abc nicht vorausgesetzt wird. [Herleitung und Prüfstand](_proof-notes/abc_gitterindex_lucas_2026-11-21/ROUTE_UPDATE.md)


## ABC-INDEXVIELFACHE-LOKALE-VORGABEN-20261121 · Indexvielfache und lokale Vorgaben

Die zwei neuen Propositionen stehen in beiden Arbeitsfassungen. 107 Teilbarkeiten über Vielfachenüberdeckungen und drei genaue isolierte Treffer wurden nachgerechnet. Die unabhängige mathematische Gegenprüfung ist vorgesehen. [Herleitung und Prüfstand](_proof-notes/abc_indexvielfache_2026-11-21/ROUTE_UPDATE.md)


## ABC-NORMTRIPEL-DICHTE-20261121 · Normtripel und Dichte

Für den vollen Radikalverlust gilt L∞(a) = 𝓛(C₂ₐ) = 𝓛(X₃ₐY₃ₐ) = 𝓛(Y₆ₐ). Proposition 2.40 nutzt Primitivität, logarithmische Abschätzungen bei 2 und 3 und Urbilder von Dichte-eins-Mengen unter festen Streckungen. Die Ganzzahlprobe deckt 1884 Fälle ab. [Beweis und Prüfstand](_proof-notes/abc_normtripel_dichte_2026-11-21/ROUTE_UPDATE.md)


## ABC-KGV-MANUSKRIPT-20261121 · kgV, Erstbewertungen und Hebungen

Proposition 2.41 und die Präzisierungen des sechsten Reviews sind in die geprüften Arbeits-PDFs übernommen. Die ergänzende Herleitung identifiziert einfache Maximalbewertungen, beweist eine Grenzformel für die zusätzlichen Hebungen und führt den Rang-zwei-Auslöschungsfall exakt vor. Die Rang-eins-Probe bestätigt 10800 Präfixmaxima und Zusatzsummen. [Beweisstand und Routenfolge](_proof-notes/abc_kgv_radikal_2026-11-21/ROUTE_UPDATE_MANUSKRIPT.md)


## ABC-ERSTBEWERTUNGEN-IDEEN-START-20261121 · Einmalige Ideenrunde

Begonnen und für die konkrete Blockade verbraucht. Die Rang-eins-Route benötigt eine neue Abschätzung von wiederholten Erstbewertungen w_q≥2. Die Summe der zusätzlichen Hebungen besitzt bereits einen endlichen additiven Mittelwert. [Ziel und Geltungsbereich](_proof-notes/abc_erstbewertungen_ideen_2026-11-21/START.md)


## ABC-ERSTBEWERTUNGEN-STEWART-20261121 · Punktweise Primzahlgrenze im Rang eins

Proposition 2.42 samt Kofaktor-Folgerung steht auf DE Seite 41 und EN Seite 37. Die Ganzzahlprobe bestätigt 105600 lokale Bewertungen und 418 Ordnungsblöcke. Die volle Radikalschranke für große Primzahlen wartet auf einen neuen arithmetischen Eingang und die schriftliche Herleitung auf unabhängige Prüfung. [Beweis und Routenfolge](_proof-notes/abc_erstbewertungen_ideen_2026-11-21/ROUTE_UPDATE.md)


## ABC-QUADRATFREIE-KERNE-20261121 · Quadratfreie Kerne und kubische Normgleichung

Die genaue S-ganze Reduktion hat ein kubisches Polynom mit drei einfachen Wurzeln und gekürzten Nenner v². Der Exponent des S-Norm-Terms ist 432. Die Rechenprobe kontrolliert 7680 Identitäten und 6132 nichttriviale reduzierte Nenner. Die unabhängige Gegenprüfung ist offen. [Beweisstand und Routenfolge](_proof-notes/abc_quadratfreie_kerne_2026-11-21/ROUTE_UPDATE.md)


## ABC-CM-TORSIONSNENNER-20261121 · CM-Torsionsnenner und Potenzreste

Beide Fassungen enthalten die CM- und die Potenzfrei-Proposition. Die Rechenproben bestätigen 3840 Translationen, 5854 lokale Bewertungen und 23040 Potenzidentitäten. Die neuen Aussagen tragen eine eigene Prüfgrundlage und warten auf unabhängige Prüfung. [Routenfolge](_proof-notes/abc_cm_torsionsnenner_2026-11-21/ROUTE_UPDATE.md)


## ABC-ZYKLOTOMISCHE-KERNE-20261121 · Potenzfreie Teile zyklotomischer Faktoren

Proposition 2.46 und Korollar 2.47 stehen in beiden PDF-Fassungen. Die exakte Rechenprobe deckt 7.560 Blockzerlegungen, 32.130 Paarprüfungen, 306 Rotationsgleichungen, 54 Produktidentitäten und 37 Abstiegsprüfungen ab. Der unabhängige Beweisreview steht aus. [Beweisnotiz](_proof-notes/abc_zyklotomische_kerne_2026-11-21/ZYKLOTOMISCHE_KERNE.md) · [Prüfgrundlage](_proof-notes/abc_zyklotomische_kerne_2026-11-21/VORPRUEFUNG.md)


## ABC-PRIMITIVE-BLOECKE-20261121 · Primitive potenzfreie Teile

Korollar 2.48 steht in beiden PDFs. Die Rechenprobe bestätigte 330 Primzahleinsetzungen, 330 Frobenius-Kongruenzen, 51 Einsetzungen mit gleichem Primträger und 142 primitive Bewertungen. Riasats unverändertes arXiv-PDF liegt neben der Beweisnotiz. [Beweis](_proof-notes/abc_primitive_bloecke_2026-11-21/PRIMITIVE_BLOECKE.md) · [Vorprüfung](_proof-notes/abc_primitive_bloecke_2026-11-21/VORPRUEFUNG.md)


## ABC-LUCAS-TRAEGE-UND-ERSTMASS-20261121 · Primitive Erstbewertungen

Beide PDFs enthalten 2.49 bis 2.52. Astra hat 2.49 und 2.50 samt dem Beispiel eines dreifachen Erstteilers unabhängig bestätigt und zwei Beweiswege für die obere Schranke der wiederholten Erstmasse entwickelt. Die Ausarbeitung 2.51 und 2.52 wurde auf Sol in beiden Sprachen gebaut, im PDF nachgelesen und per SHA-256 verifiziert. [Prüfbericht](_proof-notes/abc_stundenreview_9_2026-11-21/PRUEFBERICHT.md) · [Zwei Beweiswege](_proof-notes/abc_traege_primitive_2026-11-21/ASTRA_NEUE_BEWEISWEGE.md)


## ABC-LUCAS-POTENZKLASSEN-SIEB-20261121 · Potenzklassen im Rang eins

Die kanonischen PDFs enthalten Propositionen 2.53 und 2.54. Die Rechenprobe bestätigt 63 symbolische Faktorisierungen und 42.444 Kongruenz- und Charakterprüfungen. Die neue Dichteschranke für überlineare Kofaktoren gilt für feste Eisenstein-Folgen und gerade k im ausgewiesenen Bereich. Mathematische Vorprüfung, PDF-Sichtprüfung und Hashabgleich liegen vor. Die unabhängige Fachprüfung steht aus. [Beweisnotiz](_proof-notes/abc_potenzklassen_2026-11-21/POTENZKLASSEN_UND_SIEB.md)


## ABC-LUCAS-CHARAKTERMOMENTE-20261121 · Feste Kofaktorpotenz im Rang eins

Beide kanonischen PDFs enthalten 2.55. Geprüft sind der Quellenbezug für das gleichmäßige obere Sieb und die lokalen Charakterrechnungen. Die Fachprüfung des endgültigen Beweistexts steht aus. [Herleitung und Prüfstand](_proof-notes/abc_charaktermomente_2026-11-21/CHARAKTERMOMENTE_UND_KOFAKTOREN.md)


## ABC-LUCAS-FRUEHERE-FAKTOREN-20261121 · Frühere Terme und große Primzahlen

Die kanonischen PDFs enthalten 2.56 bis 2.58. Der zehnte Stundenlauf bestätigt 2.51 bis 2.56 unter den im Bericht genannten Hashes und liefert zwei Ansätze für 2.57 und 2.58. Die ausgearbeiteten Verallgemeinerungen sind lokal geprüft und gebaut. [Neue Beweise](_proof-notes/abc_lucas_faktoren_2026-11-21/INDEXQUOTIENT_UND_FORD.md) · [Astra-Prüfbericht](_proof-notes/abc_stundenreview_10_2026-11-21/PRUEFBERICHT.md)


## ABC-LUCAS-RESTORDNUNGEN-20261121 · Gemeinsame Restordnungen

2.59 steht in beiden kanonischen Arbeitsfassungen und wurde lokal nachgerechnet. Die Rechenprobe bestätigt die Primzahlpotenzzerlegung, das Wachstum der kleinsten gemeinsamen Vielfachen und die gemeinsame Restklassenzählung. Der unabhängige Fachabgleich steht aus. [Beweisnotiz](_proof-notes/abc_restordnungen_2026-11-21/GEMEINSAME_RESTORDNUNGEN.md)


## ABC-LUCAS-WACHSENDE-INDEXTEILER-20261121 · Wachsende Teiler und oberes Primzahlfenster

2.60 und 2.61 stehen in den beiden kanonischen Arbeitsfassungen. Die exakten Proben betreffen relative Primidealorbits, Kreisteilungsdiskriminanten, vielfache Erstbewertungen in beiden Folgen und die homogenen Größenabschätzungen. Die lokale Prüfung ist abgeschlossen, der unabhängige Abgleich steht aus. [Beweisnotiz](_proof-notes/abc_wachsende_indexteiler_2026-11-21/INDEXTEILER_UND_EXPONENTIELLE_GRENZE.md)


### 2026-11-21 · ABC-LUCAS-VARIABLE-NORMTRAEGER-20261121

Proposition 2.62 gilt gleichmäßig pro Basis mit log V ≤ (log X)^(1+ν). Der Anteil bleibt an eine kleine gute Potenzrestklasse gebunden. Für zusammengesetzte Normen erfasst ks(1+ω(6V)+ω(s)) die zusätzlichen S-Einheitenklassen. [Routenübergabe](_proof-notes/abc_variable_normtraeger_2026-11-21/ROUTE_UPDATE.md)


### 2026-11-21 · ABC-LUCAS-RESTINDEX-KUMMER-20261121

Die Primzahlmasse in 2.63 folgt aus dem zyklischen Leiterbudget und Chebotarev auf dem reellen Kummer-Fixkörper. Teilerbedingung am Restindex h_q, w_q−1≤(log d)^B und A+B<β<1 gelten weiterhin. Review 11 bestätigte 2.57–2.62. Der neue Leiter-Übergang wartet auf Fachprüfung. [Routenübergabe](_proof-notes/abc_restindex_kummer_2026-11-21/ROUTE_UPDATE.md)


### 2026-11-21 · ABC-LUCAS-RAUE-RESTINDIZES-20261121

In 2.64 werden der raue Faktor b und die Primzahl q=kb±1 gleichzeitig ausgesiebt. Dies ergibt O(D²(log D)^(A+B−1) log log D) im dyadischen Block der angegebenen Teilklasse. Die Erweiterung auf alle Restindizes verwendet GRH für die reellen Kummer-Körper. [Beweisnotiz](_proof-notes/abc_restindex_kummer_2026-11-21/RAUE_RESTINDIZES.md)


### 2026-11-21 · ABC-LUCAS-MITTLERE-RESTINDEXFAKTOREN-20261121

Proposition 2.65 ergänzt 2.64 durch den Faktor L^{1−I(ϑ)} aus dem gewichteten Eulerprodukt. Die Vordergrenze des binären Siebs liegt bei exp(L/(log L)^2). Der Beleg zur Zerlegungsroute ist als hinreichende Reduktion erfasst. [Routenübergabe](_proof-notes/abc_mittlere_restindexfaktoren_2026-11-21/ROUTE_UPDATE.md)


### 2026-11-21 · ABC-LUCAS-DEDEKIND-HALBEBENE-20261121

Die Proposition liefert O(Q log(2J)/J) für J=1+max(0,log(Q/D)). Bei beliebigem w_q≥2 ergibt q(w_q−1)≤d²/(log log d)^(2+ε) einen logarithmisch iterierten Gewinn. Externe formale Quelle und Workflow-Nachweis sind dokumentiert. [Beweisnotiz](_proof-notes/abc_mittlere_restindexfaktoren_2026-11-21/DEDEKIND_HALBEBENE.md)


### 2026-11-21 · ABC-LUCAS-GEMEINSAME-KUMMER-PROGRESSION-20261121

Das stärkere O(Q/J) nahe der linearen Primzahlgrenze und O(Q log log D/log D) in den größeren Primzahlblöcken ergeben zusammen die Produktgrenze von 2.67. Im unteren Primzahlfenster reduziert die punktweise Stewart-Schranke den Verlust weiter auf log log log D. [Beweisnotiz](_proof-notes/abc_mittlere_restindexfaktoren_2026-11-21/KUMMER_UND_PROGRESSION.md)


### 2026-11-21 · ABC-LUCAS-GROSSE-RESTINDIZES-20261121

Neue Teilresultate 2.68–2.70. Verzweigungsnenner über mehreren Stellen, gewichteter Teilerwechsel auch bei großen q und Winkelabstand modulo q² sind in den Beweisnotizen begründet. Der abc-Gesamtbeweis bleibt offen. [Routenübergabe](_proof-notes/abc_grosse_restindizes_2026-11-21/ROUTE_UPDATE.md)


### 2026-11-21 · ABC-LUCAS-PRIMRESTINDEX-20261121

Die absolute Potenzeinsparung für gemeinsame kleine Untergruppen und die algebraische Unabhängigkeit bei festem ℓ stehen in 2.71 und 2.72. Die ergänzende Beweisnotiz behandelt höhere gemeinsame Bewertungen. Der allgemeine abc-Beweis bleibt offen. [Routenübergabe](_proof-notes/abc_primrestindex_2026-11-21/ROUTE_UPDATE.md)


### 2026-11-21 · ABC-LUCAS-PAARFENSTER-20261121

Neue Teilresultate 2.73–2.76 in DE und EN. Die Ausnahmegewichte, lokalen Nullstellen sowie die Quotienten für beide Spaltungsklassen sind in den Beweisnotizen belegt. Die gemeinsame Paarabschätzung und der allgemeine abc-Beweis bleiben offen. [Routenübergabe](_proof-notes/abc_paarfenster_quadratkern_2026-11-21/ROUTE_UPDATE.md)
