# K2 — tatsächliche residuale Hecke-Charaktere und Nilpotentenkorrektur

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS [P12, 2026-09-06]:** 3 neue kommentierte Nachträge (K-518, K-519, K-520), Stufe PRÄZISIERT; frühere Hinweise bleiben historisch erhalten.

**Datum:** 2026-08-26 12:59 CEST
**Status:** Das Quadratfrei-Generatorprofil der tatsächlichen
Away-Hecke-Order ist an jeder Primzahl exakt als geometrischer
Residualcharakterdefekt minus erfasste nilpotente Richtungen IDENTIFIZIERT.
Die beschränktgradige Monommatrix erhält dadurch auch an ramifizierten
Primzahlen eine exakte Charakter-Nilpotenten-Interpretation.
**Claim-Grenze:** Es wurden keine tatsächlichen Familien-Hecke-Daten
materialisiert und keine familienuniforme Schranke für die
Residualcharaktermultiplizitäten oder Nilpotentenprofile bewiesen. Daher
folgen weder SQG noch β, α oder abc. Kein Build, Upload, Release und keine
Registerbuchung.

## 1. Ausgangspunkt

Seien

\[
A\subseteq B,\qquad
R=\operatorname{rank}_{\mathbb Z}B,
\qquad
G=B/A
\]

eine unitale Inklusion kommutativer freier \(\mathbb Z\)-Ordnungen gleichen
Ranges und ihr endlicher Quotient. Die Kommutativität ist Teil des
beanspruchten Hecke-Kontexts; eine nichtkommutative Standalone-Fassung wird
nicht behauptet. Die bereits bewiesene Residualbildformel lautet für jede
Primzahl \(q\)

\[
d_q(G)
=R-
\dim_{\mathbb F_q}
\operatorname{im}(A/qA\longrightarrow B/qB).
\tag{1}
\]

Diese Formel ist exakt, benennt aber noch nicht die Hecke-eigenwerttheoretische
Bedeutung der Bilddimension. Die frühere Monomnotiz identifizierte sie nur
außerhalb des Diskriminantenträgers mit der Zahl verschiedener gemeinsamer
Eigenwerttupel. Der folgende Satz schließt die Interpretation an jeder
Primzahl.

## 2. Tatsächliche residuale Bildalgebra

Setze

\[
C_q
:=
\operatorname{im}(A/qA\longrightarrow B/qB)
\]

und \(\overline k=\overline{\mathbb F}_q\). Nach Basiswechsel sei

\[
\overline C_q=C_q\otimes_{\mathbb F_q}\overline k.
\]

Definiere

\[
c_q(A)
:=
\#\operatorname{Hom}_{\overline k\text{-Alg}}
(\overline C_q,\overline k)
\tag{2}
\]

und

\[
\nu_q(A)
:=
\dim_{\overline k}
\operatorname{Nil}(\overline C_q).
\tag{3}
\]

Hier zählt \(c_q(A)\) die **geometrischen** residualen Hecke-Charaktere.
Es ist im Allgemeinen nicht die Zahl der bereits über \(\mathbb F_q\)
rationalen Charaktere. Die Größe \(\nu_q(A)\) zählt nur die nilpotenten
Richtungen, die das tatsächliche Bild \(C_q\) erfasst; die Nilradikaldimension
der gesamten Umgebungsfaser \(B/qB\) darf nicht eingesetzt werden.

## 3. Artin-Zerlegung und exakte Formel

Die kommutative Algebra \(\overline C_q\) ist endlichdimensional über einem
Körper und daher artinsch. Ihr Nilradikal

\[
N_q=\operatorname{Nil}(\overline C_q)
\]

ist ein nilpotentes Ideal, und der Quotient
\(\overline C_q/N_q\) ist endlichdimensional und reduziert. Über dem
algebraisch abgeschlossenen Körper \(\overline k\) zerfällt dieser Quotient
als Produkt von Kopien des Grundkörpers:

\[
\overline C_q/N_q\cong\overline k^{c_q(A)}.
\tag{4}
\]

Die Faktoren in (4) entsprechen genau den Algebraabbildungen nach
\(\overline k\). Aus der kurzen exakten Folge

\[
0\longrightarrow N_q
\longrightarrow\overline C_q
\longrightarrow\overline k^{c_q(A)}
\longrightarrow0
\]

folgt

\[
\dim_{\mathbb F_q}C_q
=\dim_{\overline k}\overline C_q
=c_q(A)+\nu_q(A).
\tag{5}
\]

Einsetzen in (1) liefert ohne Étale-, Glattheits- oder
Gorensteinvoraussetzung den exakten Satz

\[
\boxed{
d_q(B/A)=R-c_q(A)-\nu_q(A)
\qquad\text{für jede Primzahl }q.
}
\tag{6}
\]

Die Nilpotentenkorrektur besitzt ein Minuszeichen: Eine im Hecke-Bild
enthaltene nilpotente Richtung erhöht dessen Dimension und vermindert den
Korank. Geometrische Punkte allein sehen diese Richtung nicht.

## 4. Unverzweigte Spezialisierung

Ist \(B/qB\) étale, dann ist

\[
B/qB\otimes\overline k\cong\overline k^X,
\qquad |X|=R.
\]

Jede Unteralgebra eines reduzierten Rings ist reduziert. Deshalb gilt
\(\nu_q(A)=0\). Zwei Punkte \(x,y\in X\) seien äquivalent, wenn alle
Elemente der tatsächlichen Bildalgebra auf ihnen denselben Wert besitzen:

\[
x\sim_A y
\quad\Longleftrightarrow\quad
a(x)=a(y)
\text{ für jedes }a\in A.
\tag{7}
\]

Die Äquivalenzklassen sind genau die verschiedenen Einschränkungen der
Koordinatencharaktere auf \(C_q\). Sind ihre Größen
\(n_1,\ldots,n_{c_q}\), so folgt aus (6)

\[
\boxed{
d_q(B/A)
=R-c_q(A)
=\sum_{i=1}^{c_q(A)}(n_i-1).
}
\tag{8}
\]

Damit ist der tatsächliche unverzweigte SQG-Kopf exakt der
Multiplizitätsüberschuss residualer Away-Hecke-Eigensysteme. Eine
Kollisionsklasse der Größe \(n\) trägt \(n-1\), nicht
\(\binom n2\).

## 5. Warum die Nilpotentenkorrektur notwendig ist

Betrachte \(B=\mathbb Z[i]\) bei \(q=2\). Mit
\(\varepsilon=i+1\) gilt

\[
B/2B\cong
\mathbb F_2[\varepsilon]/(\varepsilon^2).
\]

Für \(A=B\) besitzt die Spezialfaser nur einen geometrischen Charakter,
aber eine nilpotente Richtung:

\[
R=2,\qquad c_2(A)=1,qquad\nu_2(A)=1.
\]

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-518**
> Reine TeX-Korrektur: Beim zweiten „qquad“ beziehungsweise beim
> unmarkierten „qquad“ fehlt der Backslash. Gemeint ist:
> R=2, c_2(A)=1 und ν_2(A)=1.
> Die Formel und ihre mathematische Aussage ändern sich nicht.
> **Beleg:** [P12-Detailreview](../../../../.RH/ROUTENINVENTUR_P12_DETAILREVIEW_2026-09-06.md).


Formel (6) gibt korrekt

\[
d_2(B/A)=2-1-1=0.
\]

Die unramifizierte Formel ohne \(\nu_2\) würde fälschlich den Korank eins
melden.

Nun sei

\[
A' = \mathbb Z+2\mathbb Zi\subset B.
\]

Modulo zwei trifft \(A'\) nur die Konstantengerade. Das tatsächliche Bild
hat daher

\[
c_2(A')=1,qquad\nu_2(A')=0,
\]

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-519**
> Reine TeX-Korrektur: Beim zweiten „qquad“ beziehungsweise beim
> unmarkierten „qquad“ fehlt der Backslash. Gemeint ist:
> c_2(A')=1 und ν_2(A')=0.
> Die Formel und ihre mathematische Aussage ändern sich nicht.
> **Beleg:** [P12-Detailreview](../../../../.RH/ROUTENINVENTUR_P12_DETAILREVIEW_2026-09-06.md).


obwohl die Umgebungsfaser weiterhin eine nilpotente Richtung besitzt. Somit

\[
d_2(B/A')=2-1-0=1.
\]

Dieses Paar beweist zugleich, dass in (6) weder der Nilradikal des
Umgebungsrings noch die abstrakte Dimension von \(A'/2A'\) an die Stelle
des tatsächlichen Bildes treten darf.

Bei \(q=3\) ist

\[
\mathbb Z[i]/3\mathbb Z[i]\cong\mathbb F_9.
\]

Über \(\mathbb F_3\) besitzt diese Algebra keinen Charakter nach
\(\mathbb F_3\), nach Basiswechsel aber zwei geometrische Charaktere.
Deshalb ist die algebraische Abschließung in (2) wesentlich.

## 6. Erweiterung der beschränktgradigen Monommatrix

Sei

\[
\boldsymbol\theta=(\theta_1,\ldots,\theta_d)\subset A
\]

ein endliches integrales Hecke-Tupel und
\(C_q(\boldsymbol\theta)\subseteq B/qB\) die von seinen Reduktionen
erzeugte unitale Unteralgebra. Bezeichne ihre geometrische Charakterzahl und
Nilradikaldimension mit
\(c_q(\boldsymbol\theta)\) beziehungsweise
\(\nu_q(\boldsymbol\theta)\).

Sei \(V_j\) die Spanne aller Monome in den \(\theta_i\) vom Gesamtgrad
höchstens \(j\). Die Kette

\[
V_0\subseteq V_1\subseteq\cdots
\]

beginnt eindimensional. Sobald \(V_j=V_{j+1}\) gilt, ist \(V_j\) unter
Multiplikation mit jedem Generator stabil und daher bereits die gesamte
erzeugte Algebra. In einer Umgebungsalgebra der Dimension \(R\) können
höchstens \(R-1\) strikte Dimensionssprünge auftreten. Folglich spannen die
Monome vom Gesamtgrad höchstens \(R-1\) die Algebra
\(C_q(\boldsymbol\theta)\) auch dann, wenn sie nicht reduziert ist.

Für die frühere ganzzahlige Monommatrix
\(M(\boldsymbol\theta)\) gilt deshalb an **jeder** Primzahl

\[
\boxed{
\delta_q(M)
=R-\operatorname{rank}_{\mathbb F_q}(M\bmod q)
=R-c_q(\boldsymbol\theta)-\nu_q(\boldsymbol\theta).
}
\tag{9}
\]

Da \(\mathbb Z[\boldsymbol\theta]\subseteq A\), bleibt

\[
d_q(B/A)\leq\delta_q(M).
\tag{10}
\]

Gleichheit in (10) darf nur gebucht werden, wenn das ausgewählte Tupel die
tatsächliche integrale Bildalgebra modulo \(q\) erzeugt. Rationale
Erzeugung in Charakteristik null genügt dafür nicht. Der Prüfer enthält ein
striktes Fixture mit drei rational verschiedenen skalaren Punkten, deren
Monomtupel modulo zwei vollständig kollidiert, während die volle
Produktorder Korank null besitzt.

## 7. Konsequenz für das tatsächliche HCT-SQG-Profil

Für die ausgewählte HCT-Hecke-Order

\[
A_E\subseteq B_E,qquad
R_E=\operatorname{rank}_{\mathbb Z}B_E
\]

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-520**
> Reine TeX-Korrektur: Beim zweiten „qquad“ beziehungsweise beim
> unmarkierten „qquad“ fehlt der Backslash. Gemeint ist:
> A_E⊆B_E und R_E=rank_Z B_E.
> Die Formel und ihre mathematische Aussage ändern sich nicht.
> **Beleg:** [P12-Detailreview](../../../../.RH/ROUTENINVENTUR_P12_DETAILREVIEW_2026-09-06.md).


definiere \(c_{E,q}\) und \(\nu_{E,q}\) aus dem tatsächlichen
Residualbild. Dann gilt für jede Ausnahmeprimzahl exakt

\[
d_q(B_E/A_E)
=R_E-c_{E,q}-\nu_{E,q}.
\tag{11}
\]

Mit der bereits bewiesenen Zweiggewichtskette

\[
b(E,q)-1\leq w_E(q)\leq d_q(B_E/A_E)
\]

folgt

\[
\boxed{
\operatorname{Mass}_E
\leq
\sum_{q\in Q_\tau(E)}
\bigl(R_E-c_{E,q}-\nu_{E,q}+1\bigr)\log q.
}
\tag{12}
\]

Die frühere unverzweigte Kollisionssumme und die grobe
Diskriminantenträgerhülle werden damit durch ein einziges all-prime Profil
ersetzt. An unverzweigten Primzahlen ist \(\nu_{E,q}=0\); an ramifizierten
Primzahlen werden tatsächlich erfasste nilpotente Richtungen exakt
gutgeschrieben.

Ein hinreichendes Restgate für β ist nun

\[
\sum_{q\in Q_\tau(E)}
\bigl(R_E-c_{E,q}-\nu_{E,q}+1\bigr)\log q
=o(\log N_E).
\tag{RCP}
\]

Dieser Satz beweist (RCP) nicht. Er lokalisiert die offene
Hecke-spezifische Pflicht genauer: Zu kontrollieren ist die gewichtete
Multiplizität geometrischer residualer Hecke-Charaktere **nach Abzug** der
im Bild vorhandenen nilpotenten Richtungen. Weder qualitative
Vollrangigkeit noch die endliche Fixtureprüfung liefert eine
familienuniforme Schranke.

## 8. Vertrag, Lauf und Wiederholung

**Vertrag:**
`_compute-contracts/K2_RESIDUAL_HECKE_CHARACTER_NILPOTENT_PROFILE_V1_2026-08-26.json`
SHA-256:
`5adad1211b23241619eebb965e5b3df64949a410e483f01a6173da88179dd4d2`

**Prüfer:**
`_scripts/verify_k2_residual_hecke_character_nilpotent_profile.py`
SHA-256:
`96d6d2b16ce799dc2686c5ad9e8d3f264fbf6f54a75ae2060789e560d92b1383`

**Ergebnis:**
`_results/k2_residual_hecke_character_nilpotent_profile_verify_2026-08-26.json`
SHA-256:
`b21d5f3684da6a8a2ae034c3e4541f1602feb3a2b449bd069902cc0221f97b00`

Der erste hashgebundene Lauf bestand ohne Reparatur 14/14 Sachchecks und
12/12 gezielte Rückbaumutationen. Er umfasste 703 exhaustive split-étale
Fälle, 30 Trunkierungspolynomfälle, die Fasern von \(\mathbb Z[i]\) bei
\(q=2,3,5\), die Unterordnung \(\mathbb Z+2\mathbb Zi\), ein gemischtes
Artin-Produkt sowie zwei Schärfefixtures. Der unveränderte Wiederholungslauf
erzeugte byteidentisch denselben Ergebnis-Hash.

## 9. Primärquellen und Textgrenze

Dass eine endlichdimensionale Algebra über einem Körper artinsch ist, steht
im Stacks Project, [Tag 00J6](https://stacks.math.columbia.edu/tag/00J6).
Die Produktzerlegung artinscher Ringe ist in
[Section 10.53, Tag 00J4](https://stacks.math.columbia.edu/tag/00J4)
zusammengefasst. Die Produktbeschreibung endlicher étaler Algebren durch
separable Körpererweiterungen steht in
[Tag 00U3](https://stacks.math.columbia.edu/tag/00U3); reduzierte Algebren
bleiben unter separablem Basiswechsel reduziert, siehe
[Tag 030U](https://stacks.math.columbia.edu/tag/030U).

Der allgemeine Beweis von (4)--(6) steht vollständig in dieser Notiz; die
Primärquellen ersetzen weder das tatsächliche HCT-Wachstumsgate noch die
fehlenden Familien-Hecke-Daten.

Das Academic-Writing-Toolkit meldete im vollständigen Markdown 29 Hinweise,
sämtlich vom Typ `short-paragraph`; sie betreffen die durch Formeln, Pfade und
Verdiktzeilen bedingte Absatzstruktur. Ein getrennt geprüfter
zusammenhängender Prosagang der Argumentkette erhielt `issue_count=0`.
Diese Textprüfung erweitert die mathematische Evidenz nicht.

## 10. Verdikt

    ACTUAL_RESIDUAL_IMAGE_DIMENSION_EQUALS_GEOMETRIC_CHARACTERS_PLUS_NILPOTENT_DIRECTIONS;
    D_Q_EQUALS_R_MINUS_C_Q_MINUS_NU_Q_AT_EVERY_PRIME;
    UNRAMIFIED_D_Q_IS_EXACT_RESIDUAL_HECKE_CHARACTER_COLLISION_EXCESS;
    RAMIFIED_NILPOTENT_DIRECTIONS_ENTER_WITH_A_MINUS_SIGN;
    ACTUAL_IMAGE_NILRADICAL_NOT_AMBIENT_NILRADICAL_IS_REQUIRED;
    BOUNDED_DEGREE_MONOMIAL_PROFILE_EXTENDS_TO_ALL_PRIMES;
    FAMILY_UNIFORM_RESIDUAL_CHARACTER_AND_NILPOTENT_GROWTH_OPEN;
    SQG_BETA_ALPHA_AND_ABC_OPEN
