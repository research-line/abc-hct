# Korpusmanifest — K2 Bridge Obligations

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Stand:** 2026-08-22
**Status:** eingefrorener lokaler Auditkorpus v22 mit neun referenzgebundenen
Ergänzungen und aktueller interner α0-/Zweigdefekt-/Drei-Faktor-/
Skalenhüllen-/Separationsradius-/logarithmischer-Trenner-/
Dichte-Onset-/Dimensions-Radius-/Frey-Ersttrenner-/
q-lokaler-Ausnahmezweig-/Partitionsmajoranten-/
Überlappungskomponenten-Evidenz
**Claim-Grenze:** Das Manifest dokumentiert die tatsächlich geprüften Quellen.
Es behauptet keine Vollständigkeit der Shimura-Literatur und keinen α-, β-,
abc-, JBOUND- oder FAQS-Schluss.

**Paperartefakt-Status:** Die EN-/DE-Quellen stehen auf v0.22 und enthalten
Proposition 21. Ihre SHA-256 sind
ce0109548114b44e26730370647c7ff1d9bbd93e5b0402f22bd58f0a45c70781
beziehungsweise
6d55947bf676159109e1f3aef4c7a3b0573ea81628d3ba8a0671ffbb87b6596d.
Die letzten gebauten PDFs bleiben v0.17, weil der Compute-Server-Check weder
TeX Live/MacTeX noch Tectonic fand und deshalb vor dem Build stoppte. Kein
Runtime wurde installiert und kein Laptop-Build ausgeführt.
Der v0.22-Quellen-Hashreadback auf dem Studio war bytegleich; es wurde kein
Build versucht. Maschinenlesbare Belege:
`_results/STUDIO_LATEX_RUNTIME_CHECK_2026-08-22.json` und
`_results/STUDIO_SOURCE_HASH_READBACK_V022_2026-08-22.json`.

## Lokal archivierte Primärquellen

Alle sechs Dateien wurden am 2026-08-22 als echte PDF-Dateien (`%PDF-`) geprüft; `pdfinfo` meldete die unten angegebenen Seitenzahlen.

| Kürzel | Projekt-relativer Pfad | Seiten | SHA-256 |
|---|---|---:|---|
| K2-HAMIDI | `../_sources/K2_B2_2026-08-15/Hamidi_2026_Dnew_Modular_Degree_vs_Shimura_Degree_arxiv2607.23244.pdf` | 35 | `960fc0429bcba4b0c91126b1d560b2f6c1951f32f919fe862421f0555c9f201b` |
| K2-HUWANG | `../_sources/K2_B2_2026-08-15/Hu_Wang_2017_Multiplicity_One_mod_p_Shimura_Curves_Tame_arxiv1608.07992.pdf` | 21 | `c57ebfb3329acc829fc1442aaf733e2df9631bad1429a150b295ae7dbfd4481c` |
| K2-MAZUR | `../_sources/K2_B2_2026-08-15/Mazur_1977_Modular_Curves_Eisenstein_Ideal_PMIHES47.pdf` | 155 | `c20c7e73be20d6cc961127504b6be019f7707e0ee6154ba1fac0bbfd5973be8a` |
| K2-BKM | `../_sources/K2_B2_2026-08-15/Wiles_Defect_Hecke_Algebras_Not_Complete_Intersections_arxiv1910.08507.pdf` | 39 | `0ef4068e7778f58a9114dd6b1ed32d6b9d6602310a775d6f46f61fae88227b8a` |
| G1-PASTEN-ABC | `../_sources/2026-06-02_forschungsstand/pasten_shimura_curves_abc_petersson_lower_bounds_1705.09251.pdf` | 88 | `1afc32e9e58bff6be0d381fbb1c11c410f68c92adf78cc1e44c2bcdb198ebf9d` |
| G1-PASTEN-J | `../_sources/ABC_PASTEN_SHIMURA_JBOUND_FEASIBILITY_V1_2026-08-13/arxiv_2312.03566v1.pdf` | 10 | `7060cd7468344cc2dfdcf496b1f00d08b8a77c9e87dbf92f7f2135c466eab770` |

## Referenzgebundene Ergänzungen

Diese Quellen wurden am 2026-08-22 an ihren Primärfundstellen geprüft, aber in diesem Projektlauf nicht als neue Binärdateien archiviert. Sie erweitern die Satzbindung, nicht den lokal hashgebundenen Korpus.

| Kürzel | Exakte Bindung | Primärfundstelle | Lokaler Binärstatus |
|---|---|---|---|
| S2-PRASANNA | Kartik Prasanna, *Integrality of a ratio of Petersson norms and level-lowering congruences*, Ann. Math. 163 (2006), Theorem 2.4, S. 912–913; Theorem 3.2, S. 940–941 | `https://annals.math.princeton.edu/2006/163-3/p04` und offizielles Annals-PDF | URL-gebunden; nicht lokal hashgebunden |
| S5-YZZ | Xinyi Yuan, Shou-Wu Zhang, Wei Zhang, *The Gross-Zagier Formula on Shimura Curves*, Annals of Mathematics Studies 184 (2013), Theorem 1.2, Kapitel 1, S. 6–9 | `https://doi.org/10.1515/9781400845644`; Verlags-/JSTOR-Eintrag `https://www.jstor.org/stable/j.cttq94r3` | Metadaten und Satzbindung geprüft; Volltext nicht neu lokal archiviert |
| ALPHA0-RIBET | Kenneth A. Ribet, *Toward Ogg's Conjecture for J0(N)*, Vortragsfolien, S. 21: rationale Hecke-Algebra als Produkt von Zahlkörpern; lokaler p-adischer Faktor als Ordnung in einem Produkt p-adischer Ganzheitsringe | `https://math.mit.edu/~drew/vantage/RibetSlides.pdf` | URL- und seitengebunden; nicht lokal hashgebunden |
| ALPHA0-STACKS | Stacks Project, Lemma 10.97.8, Tag `0BNH`: Produktzerlegung der Vervollständigung bei einer endlichen Ringabbildung | `https://stacks.math.columbia.edu/tag/0BNH` | URL- und taggebunden; keine neue Binärdatei |
| ALPHA0-COLEMAN-EDIXHOVEN | Robert Coleman, Bas Edixhoven, *On the semi-simplicity of the U_p-operator on modular forms*, Korollar 4.3, PDF S. 6: Reduziertheit im dortigen Gewichts-2-/kubikfreien Geltungsbereich | `https://arxiv.org/pdf/alg-geom/9611013` | URL-, korollar- und seitengebunden; ausdrücklich kein H2-Nachweis für die HCT-Zelle |
| ALPHA0-STEIN-NEWFORMS | William Stein, *Modular Forms: A Computational Approach*, Kapitel „Computing with Newforms“: Neuformraum als Summe einfacher Away-Hecke-Moduln; Diagonalisierung und Erzeugung der Hecke-Algebra durch Operatoren außerhalb des Levels | `https://wstein.org/books/modform/modform/newforms.html` | URL- und kapitelgebunden; keine neue Binärdatei |
| K2-WONG-SMO | Peng-Jie Wong, *Refinements of strong multiplicity one for GL(2)*, positive untere Dirichlet-Dichte trennender Primstellen für verschiedene kuspidale GL(2)-Darstellungen | `https://arxiv.org/abs/2203.10436` | URL- und aussagengebunden; keine neue Binärdatei |
| K2-DELIGNE-RP | Pierre Deligne, *Formes modulaires et représentations l-adiques*, Séminaire Bourbaki 355 (1969), Gewichts-2-Ramanujan--Petersson-Schranke für Hecke-Eigenwerte | `https://publications.ias.edu/sites/default/files/5_FormesModulaires.pdf` | URL- und aussagengebunden; keine neue Binärdatei |
| K2-MILNE-MINKOWSKI | J. S. Milne, *Algebraic Number Theory*, Version 3.08 (2020), Theorem 4.3: Minkowski-Schranke; daraus wird die explizite Diskriminanten-Rangbarriere hergeleitet | `https://www.jmilne.org/math/CourseNotes/ANT300.pdf` | URL-, versions- und theoremgebunden; keine neue Binärdatei |

Der bereits gebundene Wong-Eintrag wurde nun präzisiert: Theorem 1.1
liefert bei alpha=0 die untere Dirichlet-Dichte 1/8. Daraus wurde weder
eine natürliche Dichte noch ein effektiver familienuniformer Onset
abgeleitet.

Der direkte `independent-review-pass`-Advisor-Audit ist keine zusätzliche
Literaturquelle. Er wurde ausschließlich als read-only adversariale
Qualitätssicherung eingesetzt; seine Korrekturen wurden unabhängig aus den
gebundenen internen Formeln hergeleitet. Neu ist dadurch die exakte
Spaltung des hinreichenden Resultantengates in Dimensions- und
Radiuswachstum sowie die präzisierte Logik des natürlichen Zähldefizits.
Ein zweiter direkter Audit bestätigte die Frey-einfache
Charakteristikableitung und das Ersttrenner-Gate. Seine drei
Kontextvorbehalte wurden durch Readback des bereits
`Q_τ(E)`-vermeidenden Zählpools und der bewiesenen Bedingung
`b(E,q)≥2` aufgelöst.
Ein dritter direkter Audit prüfte die q-lokale Bildorder,
Charakteristikableitung, Normbewertung und Summengates. Sein
`PASS_WITH_REPAIR` verlangte die intrinsische Definition des tatsächlich
über `m(E,q)` liegenden Zweigträgers und die explizite Rückbindung an die
residual definierte Ausnahmemenge; diese Reparatur ist in Proposition 19
enthalten.
Ein vierter direkter Audit prüfte die blockweisen Bildordern, die
gleichzeitige Produktteilbarkeit, Höhe, Faktor zwei, Exponent,
Vorgängervergleiche und die Äquivalenz der Partitionssummengates. Sein
`PASS_WITH_REPAIR` führte insbesondere zum Absolutbetrag
`D_B=|P_B'(t_B)|`, zur expliziten gemeinsamen Good-prime-Menge, zur
Ganzheitsbegründung und zu den engen Leerheitsrändern in Proposition 20.
Ein fünfter direkter Audit prüfte Radiusmonotonie, striktes Aufspalten
komponentenübergreifender Blöcke, die exakte Zerlegung des
Partitionsminimums, Leerheitsränder und das Komponentenwachstumsgate. Sein
`PASS_WITH_REPAIR` führte zur expliziten Non-Frey-Definiertheit, zur
unendlichen Strong-Multiplicity-One-Trennermenge und zur Bindung des strikten
Vollzellenvergleichs an mindestens zwei Zusammenhangskomponenten in
Proposition 21.

## Eingeschlossene interne Evidenz

- `../_proof-notes/G1_ABC_PASTEN_SHIMURA_JBOUND_FEASIBILITY_V1_OUTCOME_2026-08-13.md`
- `../_proof-notes/K2_SHIMURA_BRIDGE_CANDIDATE_TRIAGE_V1_2026-08-15.md`
- `../_proof-notes/K2_B2_SOCKEL_SCHRANKEN_AUDIT_V1_2026-08-15.md`
- `../_proof-notes/F1_TYPISIERUNG_INSTANZIIERUNG_2026-08-14.md`
- `_proof-notes/K2_ALPHA0_GENERIC_BRANCH_DECOMPOSITION_V1_2026-08-22.md`
- `_proof-notes/K2_ALPHA0_REYSSAT_ANCHOR_INSTANTIATION_V1_2026-08-22.md`
- `_proof-notes/K2_FREY_HCT_FAMILY_CONTRACT_ALPHA0_V1_2026-08-22.md`
- `_proof-notes/K2_TRACE_DISCRIMINANT_BRANCH_MASS_REDUCTION_V1_2026-08-22.md`
- `_proof-notes/K2_TWO_MONOGENIC_ORDER_DISCRIMINANT_COLLAPSE_V1_2026-08-22.md`
- `_proof-notes/K2_TWO_RESULTANT_BRANCH_MASS_AND_DISCRIMINANT_RANK_BARRIER_V1_2026-08-22.md`
- `_proof-notes/K2_SAFE_MIN_RESULTANT_AND_ALPHA0_MINUS_ONE_V1_2026-08-22.md`
- `_proof-notes/K2_EXCEPTIONAL_SUPPORT_AVOIDANCE_AND_RESULTANT_GCD_V1_2026-08-22.md`
- `_proof-notes/K2_CANONICAL_BRANCH_DEFECT_AND_RESULTANT_SCALING_OBSTRUCTION_V1_2026-08-22.md`
- `_proof-notes/K2_OPTIMAL_RESULTANT_CONTENT_AND_RESIDUE_DEGREE_BARRIER_V1_2026-08-22.md`
- `_proof-notes/K2_THREE_FACTOR_DEFECT_AND_ALPHA_BETA_SCALE_GATE_V1_2026-08-22.md`
- `_proof-notes/K2_UNIFORM_CONDUCTOR_CELL_ENVELOPE_AND_EXCESS_GATE_V1_2026-08-22.md`
- `_proof-notes/K2_EFFECTIVE_HECKE_SEPARATION_RADIUS_AND_BETA_GATE_V1_2026-08-22.md`
- `_proof-notes/K2_PAIRWISE_DTH_HECKE_SEPARATOR_RADIUS_V1_2026-08-22.md`
- `_proof-notes/K2_LOGARITHMIC_PAIRWISE_SEPARATOR_MULTIPLICITY_V1_2026-08-22.md`
- `../PAPER_A__abc_landscape/abc_landscape_EN.tex`
- `../PAPER_A__abc_landscape/abc_landscape_DE.tex`

- _proof-notes/K2_SEPARATOR_COUNTING_ONSET_MODULUS_AND_EFFECTIVE_DENSITY_GATE_V1_2026-08-22.md
- `_proof-notes/K2_SPLIT_DIMENSION_RADIUS_AND_DENSITY_DEFICIT_GATE_V1_2026-08-22.md`
- `_proof-notes/K2_FREY_SIMPLE_CHARACTERISTIC_DERIVATIVE_AND_FIRST_SEPARATOR_GATE_V1_2026-08-22.md`
- `_proof-notes/K2_Q_LOCAL_EXCEPTIONAL_SLICE_CHARACTERISTIC_DERIVATIVE_GATE_V1_2026-08-22.md`
- `_proof-notes/K2_PARTITION_OPTIMIZED_EXCEPTIONAL_CARRIER_MAJORANT_V1_2026-08-22.md`
- `_proof-notes/K2_EXCEPTIONAL_ORBIT_OVERLAP_COMPONENT_DECOMPOSITION_V1_2026-08-22.md`

## Ausgeschlossen oder nicht beansprucht

- keine Volltextsuche durch sämtliche Varianten von Theta-Lifts, Spezialzyklen oder integralen Modellen;
- keine unabhängige Neubeweisführung der zitierten Primärsätze;
- keine Erweiterung des explizit definierten Standard-Frey--HCT-Vertrags auf
  andere Frey-Familien oder lokale Typregeln;
- kein Nachweis von `α`, `β`, FAQS, JBOUND oder abc; für den festgelegten
  Standard-Frey--HCT-Vertrag sind `F_τ`, die endliche Menge `Q_τ(E)`,
  H1--H4 und α0 mit der geschärften Schranke `L_new^exc≤b-1`
  mitgliedsweise bewiesen. Beide trennenden Supports können die bereits
  endliche Menge `Q_τ(E)` vermeiden; für ein solches gewähltes Paar ist der
  Safe-Min-Defekt exakt der `Q_τ(E)`-primäre Teil `G_E^exc` von
  `gcd(D_{E,1},D_{E,2})`. Bei nichtleerem `Q_τ(E)` ist dieser Integer durch
  gemeinsame Skalierung der primitiven Elemente wahlabhängig; bei leerer
  Ausnahmemenge sind Defekt und Masse trivial. Er ist daher nicht das exakte
  β-Gate. Exakt
  ist der kanonische Zweigdefekt `B_E^br=∏q^{b(E,q)-1}` mit
  `log B_E^br≤Σb(E,q)log q≤2log B_E^br`; β ist äquivalent zu
  `B_E^br=N_E^{o(1)}`. Jeder zulässige ggT majorisiert `B_E^br`; das
  wahlfreie Minimum ist exakt
  `G_E^opt=C_E^sep=∏q^{min_Θ v_q(D_E(Θ))}` und liefert nur ein offenes
  hinreichendes Gate. Restklassengrade ergeben zusätzlich
  `B_E^br|B_E^fd|C_E^sep`. Exakt ist
  `G_E^opt=B_E^br X_E^fd X_E^dep`; die beiden Exzessfaktoren messen
  Restklassengrade beziehungsweise zusätzliche Kongruenztiefe. Ein
  rangunabhängiger Rückvergleich und eine Zell-/Leiterskalenbrücke von β zu
  α folgen nicht aus den bloßen algebraischen Zweighypothesen. Quantitativ
  gilt mit `δ_E=max_q(c_E(q)-w_E(q))` die bedingte Reduktion
  `β+(d_E+δ_E)s_E=o(log N_E)⇒G_E^opt=N_E^{o(1)}`. Die explizite
  Leiter-/Zellenhülle `r_τ(X)→0` würde β uniform auf α übertragen. Beide
  HCT-spezifischen Zusatzschranken bleiben offen. Zusätzlich ist der
  mitgliedsweise endliche Hecke-Separationsradius `Λ_E` isoliert und liefert
  die explizite Majorante
  `G_E^opt≤[4*binom(d_E,2)*(d_E-1)*sqrt(Λ_E)]^(d_E-1)`; die für β
  benötigte uniforme Wachstumskontrolle von `Λ_E` ist ebenfalls offen.
  Für `Π_E` als Maximum der paarweisen `d_E`-ten guten,
  `Q_τ(E)` vermeidenden Trenner gilt `Λ_E≤Π_E` und somit dieselbe
  Majorante mit `Π_E`. Mit `h_E=binom(d_E,2)`,
  `k_E=2+floor(log_2 h_E)` und dem maximalen paarweisen `k_E`-ten
  Trenner `Π_E^log` gilt schärfer `Λ_E≤Π_E^log≤Π_E`; auch dessen
  uniforme Wachstumskontrolle bleibt offen. Das daraus gewonnene
  hinreichende Resultantengate zerfällt exakt in die beiden offenen
  Bedingungen `(d_E-1)log d_E=o(log N_E)` und
  `(d_E-1)log X_E=o(log N_E)` für den jeweils eingesetzten Radius
  `X_E`; qualitative Trennerdichte allein schließt keine davon.
  Für die direkte Zweigmassenschranke genügt nun ein einziges sicheres,
  Frey-trennendes Element. Seine positive ganzzahlige
  Charakteristikableitung erfüllt
  `B_E^br|B_E^fd|D_E^F` und wird durch
  `[4(d_E-1)^2sqrt(Xi_E)]^(d_E-1)` majorisiert. Hier ist `Xi_E` nur der
  maximale erste Frey-Paar-Trenner und erfüllt `Xi_E≤Omega_E`. Auch die
  daraus entstehende kleinere Dimensions-/Ersttrenner-Wachstumspflicht ist
  offen; sie beweist weder β noch α.
  Die partitionierte Zwei-Resultanten- und die Voll-Diskriminantenroute sind
  nur als stärkere Zwischenrouten dokumentiert;
- keine Publikation, Registry-Buchung oder Freigabe.
