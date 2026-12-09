# K2 — Eine relative Tangentialrichtung bei beliebig großem SQG-Kopf: Vandermonde-Barriere

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-26 09:15 CEST
**Status:** Abstrakte Tangentialraum-/Complete-Intersection-/Gorenstein-Barriere für das SQG-Gate BEWIESEN; SQG für die tatsächliche HCT-Familie bleibt offen.
**Claim-Grenze:** Der Satz erweitert das bereits registrierte Sockel-Gegenmodell um die exakte Rechnung des Kopfes des Normalisierungsquotienten. Er ist kein Hecke-Algebra-Gegenbeispiel und beweist weder SQG für die tatsächliche Familie noch β, α oder abc. Kein Paper-Build, Upload, Release oder Registerbooking.

## 1. Frage nach dem neuen SQG-Gate

Die vorangehende Notiz
K2_SQUAREFREE_NORMALIZATION_GENERATOR_PROFILE_BETA_GATE_V1_2026-08-26.md
hat für die ausgewählte Away-Hecke-Order \(A_{E,Q}\) mit Normalisierung
\(B_{E,Q}\) das hinreichende Gate

\[
 \Gamma(B_{E,Q}/A_{E,Q})
 =\sum_q d_q(B_{E,Q}/A_{E,Q})\log q
 =o(\log N_E)
 \tag{SQG}
\]

isoliert. Dabei ist

\[
 d_q(G)=\dim_{\mathbb F_q}(G/qG).
\]

Die nächste natürliche Hoffnung wäre, \(d_q(B/A)\) durch eine kleine
Tangential- oder Kotangentialdimension der lokalen Order oder durch
qualitative Hecke-typische Eigenschaften wie Complete Intersection oder
Gorensteinheit zu kontrollieren. Der folgende Satz schließt diese rein
formale Route.

Die verwendete Familie ist nicht neu: Sie wurde im Register
BEWEISNOTIZ.md, Nachtrag vom 2026-08-17, bereits eingesetzt, um den
unzulässigen Schluss vom eindimensionalen Spezialfasersockel auf die Zahl
generischer Zweige zurückzunehmen. Neu ist die genaue Normalisierung sowie
die Berechnung von \(d_q(B/A)\), also genau der für SQG relevanten Größe.

## 2. Die lokale Familie

Sei \(q\) eine Primzahl, \(r\geq2\), \(R=\mathbb Z_q\), und setze

\[
 f_{q,r}(X)=\prod_{i=0}^{r-1}(X-iq),
 \qquad
 A_{q,r}=\mathbb Z_q[X]/(f_{q,r}).
 \tag{1}
\]

Die Klasse von \(X\) werde mit \(x\) bezeichnet. Weil \(f_{q,r}\) monisch
vom Grad \(r\) ist, ist \(A_{q,r}\) als \(R\)-Modul frei vom Rang \(r\), mit
Basis \(1,x,\ldots,x^{r-1}\).

Modulo \(q\) fallen sämtliche Nullstellen zusammen, und es gilt

\[
 A_{q,r}/qA_{q,r}\cong\mathbb F_q[X]/(X^r).
 \tag{2}
\]

Jedes maximale Ideal von \(A_{q,r}\) kontrahiert wegen der Endlichkeit über
dem lokalen Ring \(R\) auf \((q)\). Die Spezialfaser in (2) besitzt nur das
maximale Ideal \((x)\). Somit ist \(A_{q,r}\) lokal, mit

\[
 \mathfrak m=(q,x).
 \tag{3}
\]

## 3. Feste Tangentialdimension und starke qualitative Eigenschaften

Aus (2) und (3) folgt

\[
 \frac{\mathfrak m}{\mathfrak m^2+qA_{q,r}}
 \cong
 \frac{(x)}{(x^2)}
\]

und daher

\[
 \dim_{\mathbb F_q}\mathfrak m/(\mathfrak m^2+qA_{q,r})=1.
 \tag{4}
\]

Dies ist die relative Tangentialdimension über \(\mathbb Z_q\). Auch die
absolute Kotangentialdimension bleibt unabhängig von \(r\). Jeder Faktor
\(X-iq\) liegt in \((q,X)\); daher liegt \(f_{q,r}\) für \(r\geq2\) in
\((q,X)^r\subseteq(q,X)^2\). Die einzige definierende Relation erzeugt
also keine lineare Relation zwischen den Klassen von \(q\) und \(X\).
Beide Klassen sind unabhängig: Reduktion modulo \(x\) zeigt, dass
\(q\notin\mathfrak m^2\), und Reduktion modulo \(q\) zeigt, dass
\(x\notin\mathfrak m^2\). Folglich

\[
 \dim_{\mathbb F_q}\mathfrak m/\mathfrak m^2=2.
 \tag{5}
\]

Der lokale Ring \(\mathbb Z_q[X]_{(q,X)}\) ist regulär. Das monische
Polynom \(f_{q,r}\) ist ein Nichtnullteiler, und wegen der Eindeutigkeit des
maximalen Ideals ist \(A_{q,r}\) sein lokaler Hypersurface-Quotient.
Damit ist \(A_{q,r}\) ein vollständiger Durchschnitt und Gorenstein.

Die verwendete allgemeine Referenz ist das Stacks Project: Tag
[09PY](https://stacks.math.columbia.edu/tag/09PY) definiert lokale
vollständige Durchschnitte über reguläre lokale Präsentationen; Tag
[0BJJ](https://stacks.math.columbia.edu/tag/0BJJ) besagt für einen
Nichtnullteiler \(f\), dass der Quotient eines noetherschen lokalen
Gorensteinrings wieder Gorenstein ist; Tag
[0DWA](https://stacks.math.columbia.edu/tag/0DWA) formuliert die
entsprechende Erhaltung unter lokalen Complete-Intersection-Morphismen.
Kurz: Verwendet werden die Tags 09PY, 0BJJ und 0DWA.

Zusätzlich besitzt die Spezialfaser
\(\mathbb F_q[X]/(X^r)\) weiterhin den eindimensionalen Sockel
\((X^{r-1})\). Damit bleiben relative Tangentialdimension,
Spezialfasersockel und absolute Kotangentialdimension gleich \(1,1,2\),
obwohl \(r\) wächst.

## 4. Generische Faser und Normalisierung

Die Elemente \(0,q,2q,\ldots,(r-1)q\) sind in \(\mathbb Q_q\) paarweise
verschieden. Der chinesische Restsatz über \(\mathbb Q_q\) liefert daher

\[
 A_{q,r}\otimes_{\mathbb Z_q}\mathbb Q_q
 \cong \mathbb Q_q^r.
 \tag{6}
\]

Setze

\[
 B_{q,r}=\mathbb Z_q^r.
 \tag{7}
\]

Die Auswertung an den \(r\) Nullstellen gibt eine Injektion

\[
 \iota:A_{q,r}\hookrightarrow B_{q,r},
 \qquad
 p(x)\longmapsto
 \bigl(p(0),p(q),\ldots,p((r-1)q)\bigr).
 \tag{8}
\]

In den Basen \(1,x,\ldots,x^{r-1}\) und der Standardbasis von
\(B_{q,r}\) besitzt \(\iota\) die Vandermonde-Matrix
\(V_{q,r}=((iq)^j)_{0\leq i,j<r}\). Ihre Determinante ist

\[
 \det V_{q,r}
 =
 \prod_{0\leq i<j\leq r-1}(jq-iq)
 =
 q^{r(r-1)/2}
 \prod_{0\leq i<j\leq r-1}(j-i)
 \neq0.
 \tag{9}
\]

Somit ist \(B_{q,r}/A_{q,r}\) endlich. Ferner ist \(B_{q,r}\) als endlicher
\(A_{q,r}\)-Modul integral über \(A_{q,r}\). Umgekehrt ist jedes Element
von \(\mathbb Q_q^r\), das über \(A_{q,r}\) integral ist, wegen der
Endlichkeit von \(A_{q,r}\) über \(\mathbb Z_q\) auch über
\(\mathbb Z_q\) integral. Seine Koordinaten liegen daher in
\(\mathbb Z_q\). Also ist \(B_{q,r}\) genau die Normalisierung von
\(A_{q,r}\) in (6).

Die \(q\)-adische Indexlänge ist aus (9) ebenfalls explizit:

\[
 \operatorname{length}_{\mathbb Z_q}(B_{q,r}/A_{q,r})
 =
 \frac{r(r-1)}2+
 \sum_{0\leq i<j\leq r-1}v_q(j-i).
 \tag{10}
\]

Diese Tiefeninformation wird für den SQG-Kopf jedoch nicht benötigt.

## 5. Exakte Rechnung des SQG-Kopfes

Aus der exakten Folge

\[
 A_{q,r}\longrightarrow B_{q,r}
 \longrightarrow B_{q,r}/A_{q,r}\longrightarrow0
\]

entsteht nach Tensorieren mit \(\mathbb F_q\) die rechtsexakte Folge

\[
 A_{q,r}/qA_{q,r}
 \longrightarrow
 B_{q,r}/qB_{q,r}
 \longrightarrow
 \frac{B_{q,r}/A_{q,r}}
      {q(B_{q,r}/A_{q,r})}
 \longrightarrow0.
 \tag{11}
\]

Alle Auswertungspunkte \(iq\) sind modulo \(q\) gleich \(0\). Das Bild der
ersten Abbildung in \(B_{q,r}/qB_{q,r}\cong\mathbb F_q^r\) ist deshalb
genau die diagonale Konstantengerade
\(\{(c,\ldots,c):c\in\mathbb F_q\}\). Sie hat Dimension \(1\). Aus (11)
folgt somit exakt

\[
 d_q(B_{q,r}/A_{q,r})=r-1.
 \tag{12}
\]

Der lokale Beitrag zum Generatorprofil ist also \((r-1)\log q\). Er wächst
unbeschränkt mit \(r\), während die relative Tangentialdimension \(1\), die
absolute Kotangentialdimension \(2\), der Spezialfasersockel \(1\) sowie
die Eigenschaften lokal, hypersurface, vollständiger Durchschnitt und
Gorenstein unverändert bleiben.

## 6. Satz und Routenkontraktion

**Satz.** Es existiert keine universelle obere Schranke für \(d_q(B/A)\),
die nur von der relativen Tangentialdimension, der absoluten
Kotangentialdimension, der Spezialfasersockeldimension und den
Ja/Nein-Eigenschaften „lokal“, „Hypersurface“, „Complete Intersection“ und
„Gorenstein“ abhängt.

**Beweis.** In der Familie (1) sind sämtliche genannten Daten unabhängig
von \(r\), während (12) den Wert \(r-1\) liefert. \(\square\)

Damit ist die rein qualitative Tangentialraum-/CI-/Gorenstein-Route zum
SQG-Gate geschlossen. Ein künftiger Hecke-spezifischer Satz muss
zusätzliche quantitative Information verwenden, die durch diese Familie
nicht festgelegt wird. Natürliche Kandidaten sind ein kontrollierter
finite-flat Rang, die Spezialfaserlänge, eine gebundene Zahl
charakteristisch-nulliger Lifts oder ein echtes modular-geometrisches
Multiplizitätsprofil. Welche dieser Größen für die tatsächliche HCT-Familie
sublogarithmisch aggregierbar ist, bleibt offen.

Wichtig ist die Richtung: Das Gegenmodell widerlegt nur eine universelle
formale Ableitung aus den aufgezählten Daten. Es widerlegt keine
zusätzliche Hecke-Strukturtheorie und nicht das Gate (SQG) selbst.

## 7. Prüfer und Review

Der Academic-Writing-Toolkit-Review des vollständigen Argumentgangs meldete
issue_count=0 und damit keinen Absatzlogikfehler.

**Exakter Prüfer:**
_scripts/verify_k2_one_relative_tangent_direction_arbitrary_sqg_head_vandermonde.py
SHA-256:
b0f8fbe0d5b12af6940ab381528170a969cb906cd664743ee6ca4205e3c3b554

Der Prüfer kontrolliert für sieben \((q,r)\)-Fixtures ohne
Gleitkommaarithmetik:

- Monizität, Spezialfaser und homogene \((q,X)\)-Ordnung der Relation;
- paarweise verschiedene generische Nullstellen;
- die Vandermonde-Determinante und ihre \(q\)-adische Bewertung;
- den Rang \(1\) der residualen Auswertungsabbildung;
- die relativen und absoluten Kotangentialprofile;
- \(d_q(B/A)=r-1\) sowie das unbeschränkte Wachstumsprofil;
- zehn gezielte Rückbaumutationstypen.

Der Prüfer ersetzt nicht den mathematischen Normalisierungs-,
Complete-Intersection- oder Gorenstein-Beweis und realisiert keine
Hecke-Algebra.

## 8. Verdikt

    PREVIOUS_S6_SOCKEL_COUNTERMODEL_EXTENDED_TO_THE_SQG_HEAD;
    LOCAL_GORENSTEIN_HYPERSURFACE_WITH_ONE_RELATIVE_TANGENT_DIRECTION;
    NORMALIZATION_IS_Z_Q_POWER_R;
    D_Q_OF_NORMALIZATION_QUOTIENT_EQUALS_R_MINUS_ONE;
    TANGENT_CI_GORENSTEIN_ONLY_ROUTE_TO_SQG_CLOSED;
    ADDITIONAL_QUANTITATIVE_HECKE_INPUT_REQUIRED;
    SQG_FOR_ACTUAL_HCT_FAMILY_OPEN;
    β, α und abc bleiben offen
