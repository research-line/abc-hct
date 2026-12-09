# K2 — Quadratfreies Generatorprofil des Normalisierungsquotienten als β-Gate

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS [P12, 2026-09-06]:** 2 neue kommentierte Nachträge (K-516, K-517), Stufe PRÄZISIERT; frühere Hinweise bleiben historisch erhalten.

**Datum:** 2026-08-26 08:33 CEST
**Status:** Exakte Zweigmassenmajorante und die Implikation (SQG) ⇒ β BEWIESEN; (SQG) für die tatsächliche HCT-Familie OFFEN.
**Claim-Grenze:** Der Satz ersetzt das zu starke Normalisierungsindex-Gate (NCI) durch ein tiefenunempfindliches Quotientengate. Er beweist (SQG) nicht und damit weder ein unbedingtes β noch α oder abc. Kein Paper-Build, Upload, Release oder Registerbooking.

## 1. Ausgangspunkt und Definition

Fixiere ein Vertragsmitglied \(E\), die endliche Menge
\(Q=Q_\tau(E)\) und alle tatsächlich ausgewählten Ausnahmeorbits. Wie im
bewiesenen Differenzideal-Quotientenlemma seien

\[
 A=A_{E,Q}\subseteq
 B=B_{E,Q}=\mathbb Z\times\prod_{g\in\mathcal G_E}\mathcal O_g
\]

die Away-Hecke-Order und ihre Normalisierung. Der Quotient

\[
 G_E:=B/A
\]

ist eine endliche abelsche Gruppe. Für jede Primzahl \(q\) definiere

\[
 d_q(G_E)=\dim_{\mathbb F_q}(G_E/qG_E)
\]

und

\[
 \Gamma(G_E)=\sum_q d_q(G_E)\log q.
\]

Die Summe ist endlich. Äquivalent ist

\[
 \operatorname{radgen}(G_E)
 :=\prod_q q^{d_q(G_E)},\qquad
 \Gamma(G_E)=\log\operatorname{radgen}(G_E).
\]

\(\operatorname{radgen}(G_E)\) heißt hier das **quadratfreie
Normalisierungs-Generatorprofil**. Es zählt für jede Primzahl die Zahl
unabhängiger \(q\)-primärer Kleberichtungen, nicht deren Exponenten oder
Kongruenztiefen.

## 2. Quotient auf alle tatsächlichen Ausnahmezweige

Für \(g\in\mathcal G_E\) sei

\[
 I_g=I_{g,Q}
 =(a_p(g)-a_p(f_E):p\nmid N_EQ)\mathcal O_g.
\]

Das bereits bewiesene Quotientenlemma liefert eine Surjektion

\[
 G_E\twoheadrightarrow\bigoplus_g\mathcal O_g/I_g.
 \tag{1}
\]

Fixiere \(q\in Q\). Reduktion einer Surjektion modulo \(q\) ist wieder
surjektiv, also folgt aus (1)

\[
 G_E/qG_E\twoheadrightarrow
 \bigoplus_g\mathcal O_g/(I_g+q\mathcal O_g).
 \tag{2}
\]

Sei \(\Lambda_g(q)\) die Menge der Primstellen \(\lambda\mid q\), für die
\(([g],\lambda)\) ein tatsächliches Ausnahmezweigpaar ist. Nach dem
Frey-HCT-Familienvertrag gilt für alle verwendeten Away-Operatoren

\[
 a_p(g)-a_p(f_E)\in\lambda.
\]

Daher liegt \(I_g+q\mathcal O_g\) in jeder
\(\lambda\in\Lambda_g(q)\). Verschiedene Primideale sind paarweise
teilerfremd; der chinesische Restsatz gibt eine Surjektion

\[
 \mathcal O_g\longrightarrow
 \bigoplus_{\lambda\in\Lambda_g(q)}
 k_\lambda,\qquad k_\lambda=\mathcal O_g/\lambda,
\]

die über \(\mathcal O_g/(I_g+q\mathcal O_g)\) faktorisiert. Zusammengesetzt
mit (2) entsteht deshalb die kanonisch benötigte Quotientenabbildung

\[
 G_E/qG_E\twoheadrightarrow
 \bigoplus_{([g],\lambda)\in P_q^{\mathrm{exc}}}k_\lambda.
 \tag{3}
\]

Alle Gruppen in (3) sind \(\mathbb F_q\)-Vektorräume.

## 3. Satz: Das Generatorprofil majorisiert die Zweigmasse

Setze wie in der Idealnorm-Massenreduktion

\[
 w_E(q)
 =\sum_{([g],\lambda)\in P_q^{\mathrm{exc}}}
   f_\lambda,\qquad
 f_\lambda=[k_\lambda:\mathbb F_q].
\]

Die Zieldimension in (3) ist \(w_E(q)\). Daher gilt

\[
 d_q(G_E)\geq w_E(q)\geq b(E,q)-1.
 \tag{4}
\]

Die zweite Ungleichung ist genau die bereits bewiesene Zählung aller
nicht-Freyschen Zweigpaare mit ihren Restgraden; der rationale Frey-Zweig
liefert den möglichen Summanden \(1\). Für \(q\in Q\) existiert mindestens
ein Ausnahmezweig, also \(d_q(G_E)\geq1\) und \(b(E,q)\geq2\). Aus (4) folgt

\[
 b(E,q)\leq d_q(G_E)+1\leq2d_q(G_E).
 \tag{5}
\]

Mit
\(\operatorname{Mass}_E=\sum_{q\in Q}b(E,q)\log q\)
ergibt Summation von (5)

\[
 \operatorname{Mass}_E
 \leq2\sum_{q\in Q}d_q(G_E)\log q
 \leq 2\Gamma(G_E).
 \tag{6}
\]

Insbesondere gilt \(\operatorname{Mass}_E\leq 2\Gamma(G_E)\).

Damit ist das neue hinreichende Gate

\[
 (SQG)\qquad
 \Gamma(G_E)=o(\log N_E).
\]

**Folgerung.** Gilt (SQG) entlang einer Folge von Vertragsmitgliedern mit
\(N_E\to\infty\), dann folgt aus (6)

\[
 \operatorname{Mass}_E=o(\log N_E),
\]

also β entlang dieser Folge. Es wird nicht behauptet, dass (SQG) für die
tatsächlichen Hecke-Orders bereits bewiesen ist.

## 4. Verhältnis zum früheren Normalisierungsindex-Gate

Schreibe eine endliche abelsche Gruppe in Invariantfaktoren

\[
 G\cong\bigoplus_{i=1}^r\mathbb Z/n_i\mathbb Z.
\]

Dann gilt elementar

\[
 d_q(G)=\#\{i:q\mid n_i\}
\]

und folglich

\[
 \operatorname{radgen}(G)
 =\prod_q q^{d_q(G)}
 =\prod_i\operatorname{rad}(n_i)
 \mid\prod_i n_i
 =|G|.
 \tag{7}
\]

Somit

\[
 \Gamma(G_E)\leq\log|G_E|
 =\log[B_{E,Q}:A_{E,Q}].
 \tag{8}
\]

Das alte Gate

\[
 (NCI)\qquad
 \log[B_{E,Q}:A_{E,Q}]=o(\log N_E)
\]

impliziert daher (SQG). Der neue Satz verliert keine für die Zweigzahl
relevante Information, entfernt aber sämtliche bloße \(q\)-adische Tiefe.

## 5. Strikte Verbesserung am Tiefen-Gegenmodell

Für

\[
 A_{5^k}
 =\{(x,y)\in\mathbb Z^2:y\equiv x\pmod{5^k}\}
 \subset B=\mathbb Z^2
\]

gilt nach dem bewiesenen Normalisierungsindex-Gegenmodell

\[
 B/A_{5^k}\cong\mathbb Z/5^k\mathbb Z.
\]

Daher

\[
 d_5(B/A_{5^k})=1,\qquad
 \Gamma(B/A_{5^k})=\log5,
\]

während

\[
 \log[B:A_{5^k}]=k\log5.
\]

Bei der abstrakten Skala \(X_k=5^k\) gilt somit

\[
 \frac{\Gamma(B/A_{5^k})}{\log X_k}=\frac1k\to0,
 \qquad
 \frac{\log[B:A_{5^k}]}{\log X_k}=1.
\]

Das Modell erfüllt also das Profilgate, aber nicht NCI. Es ist keine
modulare Realisierung und beweist (SQG) nicht für die HCT-Familie. Es
beweist die logische Strenge der Verbesserung: Beliebige reine
Kongruenztiefe kann den Normalisierungsindex aufblasen, ohne neue
\(q\)-primäre Kleberichtungen und damit ohne zusätzliche Zweige zu erzeugen.

## 6. Neue verbleibende Forschungsfrage

Die offene β-Pflicht lautet nun präziser:

\[
 \sum_q
 \dim_{\mathbb F_q}
 \left(
   \frac{B_{E,Q}/A_{E,Q}}{q(B_{E,Q}/A_{E,Q})}
 \right)\log q
 =o(\log N_E).
\]

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-516**
> Die angegebene all-prime SQG-Bedingung ist ein hinreichendes Gate,
> keine notwendige oder zu β äquivalente Pflicht. Setzt man
> Γ_Q=Σ_{q∈Q} d_q log q, gilt unter dem Ausnahmevertrag d_q≥1:
> Γ_Q ≤ Σ_{q∈Q}(d_q+1)log q ≤ 2Γ_Q.
> Das spätere RCP ist somit zum Q-restringierten Profil äquivalent,
> nicht zur Summe über alle Primzahlen. Die bewiesene Massenmajorante bleibt.
> **Beleg:** [P12-Detailreview](../../../../.RH/ROUTENINVENTUR_P12_DETAILREVIEW_2026-09-06.md).


Gesucht wird also keine Schranke für die ganze Länge des
Kongruenzmoduls, sondern für seine semisimplifizierte, nach Primzahlen
gewichtete Generatorzahl. Mögliche Hecke-spezifische Werkzeuge sind eine
Kontrolle des Kopfes des Kongruenzmoduls, seiner minimalen Generatorzahl
oder eines entsprechenden Fitting-/Nakayama-Profils. Eine bloße Schranke
der Kongruenztiefe ist weder nötig noch aus den bisherigen qualitativen
Daten ableitbar.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-517**
> Der Grundring ist entscheidend: G/qG zählt hier Generatoren über
> Z_q beziehungsweise als abelsche Gruppe, nicht automatisch den
> Hecke-Modulkopf G/m_A G. Analytische Begriffsgegenprobe:
> O=Z_q, α^5=q, B=O[α], A=O[α²] liefert G=B/A≅k²,
> aber dim_k(G/m_A G)=1, denn α²[α]=[α³] und α²[α³]=0.
> Ein Austausch der Köpfe verlangt einen gerichteten Vergleichssatz.
> Kein tatsächlicher HCT-Gegenbeweis und keine Modellneuheit beansprucht.
> **Beleg:** [P12-Detailreview](../../../../.RH/ROUTENINVENTUR_P12_DETAILREVIEW_2026-09-06.md).


## 7. Belegkette und Review

Verwendete interne Vorstufen:

- _proof-notes/K2_FREY_HCT_FAMILY_CONTRACT_ALPHA0_V1_2026-08-22.md;
- _proof-notes/K2_HECKE_DIFFERENCE_IDEAL_NORM_GRH_BETA_GATE_V1_2026-08-26.md;
- _proof-notes/K2_CONGRUENCE_INDEX_QUOTIENT_AND_NORMALIZATION_SPLIT_V1_2026-08-26.md;
- _proof-notes/K2_NORMALIZATION_GLUE_INDEX_INDEPENDENCE_COUNTERMODEL_V1_2026-08-26.md.

Der Academic-Writing-Toolkit-Review meldete nur den isolierten Titel als
kurzen Absatz; die Satz- und Folgerungslogik erhielt keinen inhaltlichen
Hinweis.

**Exakter Prüfer:**
_scripts/verify_k2_squarefree_normalization_generator_profile.py
SHA-256:
1530fa83c2a6f8e1d0f7a7ff26d2aee43ac3aeb7c7b9d6fe0e473e884fec6ef1

**Ergebnisdatei:**
_results/k2_squarefree_normalization_generator_profile_verify_2026-08-26.json

Der Prüfer kontrolliert die endlichen Gruppenidentitäten, die
Zweigdimen­sionskette, das reine Tiefenmodell, Quellmarker und gezielte
Rückbaumutationen. Er ersetzt nicht den mathematischen Beweis und prüft
keine tatsächliche Hecke-Familie.

## 8. Verdikt

    ACTUAL_EXCEPTIONAL_BRANCH_RESIDUE_SPACES_ARE_QUOTIENTS_OF_G_E_MOD_Q;
    D_Q_OF_NORMALIZATION_QUOTIENT_MAJORIZES_NON_FREY_BRANCH_WEIGHT;
    MASS_E_LE_2_GAMMA_G_E;
    SQG_IMPLIES_BETA;
    NCI_IMPLIES_SQG_BUT_NOT_CONVERSE;
    PURE_CONGRUENCE_DEPTH_IS_IRRELEVANT_TO_THE_BRANCH_COUNT;
    SQG_FOR_ACTUAL_HCT_HECKE_ORDERS_OPEN;
    β, α und abc bleiben offen
