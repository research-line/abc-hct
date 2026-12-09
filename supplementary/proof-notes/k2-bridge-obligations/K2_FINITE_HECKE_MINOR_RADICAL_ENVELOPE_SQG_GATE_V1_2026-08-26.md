# K2 — Endliche Hecke-Minor-Radikalhülle des SQG-Gates

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-26 10:55 CEST
**Status:** Endliche Matrix-/Fitting-Hülle des Residualbild-Koranks und ihre monotone Schärfung BEWIESEN; eine familienuniforme kleine Hecke-Matrix bleibt offen.
**Claim-Grenze:** Der Satz macht das offene Residualbild-Gate durch eine endliche ganzzahlige Hecke-Auswertungsmatrix zertifizierbar. Er konstruiert keine tatsächliche Familienmatrix mit sublogarithmischem Minor-Radikalprofil und beweist daher weder SQG noch β, α oder abc. Kein Paper-Build, Upload, Release oder Registerbooking.

## 1. Ausgangspunkt

Für die ausgewählte Away-Hecke-Order und ihre Normalisierung sei

\[
 A=A_{E,Q}\subseteq B=B_{E,Q},\qquad
 R=\operatorname{rank}_{\mathbb Z}B,qquad G=B/A.
\]

Die Residualbild-Vorstufe beweist für jede Primzahl \(q\)

\[
 d_q(G)=R-\rho_E(q),\qquad
 \rho_E(q)=\dim_{\mathbb F_q}\operatorname{im}(A/qA\to B/qB),
\tag{1}
\]

sowie für die tatsächliche Ausnahmezweigmasse

\[
 \operatorname{Mass}_E
 \leq \sum_{q\in Q_\tau(E)}(d_q(G)+1)\log q.
\tag{2}
\]

Offen war ein konkreter endlicher Träger, dessen Modulo-\(q\)-Rang eine
beweisbare Untergrenze für \(\rho_E(q)\) liefert.

## 2. Ausgewählte endliche Hecke-Matrix

Wähle endlich viele Elemente

\[
 a_1,\ldots,a_m\in A
\]

aus dem Bild der zulässigen Away-Hecke-Algebra. Nach Wahl einer
\(\mathbb Z\)-Basis von \(B\) seien ihre Koordinaten die Spalten einer
Matrix

\[
 M=M_E(a_1,\ldots,a_m)\in\operatorname{Mat}_{R\times m}(\mathbb Z).
\]

Es werde nur vorausgesetzt, dass \(M\) über \(\mathbb Q\) vollen Zeilenrang
\(R\) besitzt. Dann ist

\[
 A':=\sum_{j=1}^m\mathbb Za_j\subseteq A
\]

ein Untergitter endlichen Indexes in \(B\), und

\[
 G':=B/A'=\operatorname{coker}(M)
\]

ist endlich. Aus \(A'\subseteq A\) folgt die kanonische Surjektion

\[
 G'\twoheadrightarrow G.
\tag{3}
\]

Tensorieren von (3) mit \(\mathbb F_q\) bleibt rechtsexakt. Daher gilt

\[
 d_q(G)\leq d_q(G')
 =R-\operatorname{rank}_{\mathbb F_q}(M\bmod q).
\tag{4}
\]

Definiere den endlichen Rangverlustträger

\[
 \delta_q(M):=R-\operatorname{rank}_{\mathbb F_q}(M\bmod q).
\tag{5}
\]

Dann ist die gesuchte Residualbild-Untergrenze konkret

\[
 \boxed{\rho_E(q)\geq\operatorname{rank}_{\mathbb F_q}(M\bmod q)},
\qquad
 \boxed{d_q(G)\leq\delta_q(M)}.
\tag{6}
\]

Dieser Satz benutzt keine Behauptung, dass die ausgewählten Spalten bereits
ganz \(A\) erzeugen. Ein unvollständiges Vollrang-Untergitter liefert eine
gerichtete **Oberhülle**, nie eine zu optimistische Unterschätzung.

## 3. Smith-, Minor- und Fitting-Beschreibung

Seien

\[
 s_1\mid s_2\mid\cdots\mid s_R,qquad s_i>0,
\]

die nichtverschwindenden Smith-Faktoren von \(M\). Dann gilt

\[
 G'\cong\bigoplus_{i=1}^R\mathbb Z/s_i\mathbb Z
\]

und somit exakt

\[
 \delta_q(M)=\#\{i:q\mid s_i\}.
\tag{7}
\]

Für den größten gemeinsamen Teiler \(\Delta_k(M)\) aller
\(k\times k\)-Minoren, mit \(\Delta_0=1\), gilt

\[
 \Delta_k(M)=s_1\cdots s_k,
 \qquad s_k=\frac{\Delta_k(M)}{\Delta_{k-1}(M)}.
\tag{8}
\]

Die Minoren sind zugleich die Fitting-Schichten des endlichen Moduls
\(G'=\operatorname{coker}(M)\): \(\operatorname{Fit}_k(G')\) wird von den
\((R-k)\times(R-k)\)-Minoren erzeugt. Nach der Fitting-/Nakayama-
Charakterisierung ist \(\delta_q(M)\) die minimale Generatorzahl von
\(G'\otimes\mathbb F_q\). Die Präsentationsunabhängigkeit, das Verhalten
unter Surjektionen und die Faserkriterium-Form dieser Aussage stehen im
[Stacks Project, Tag 07Z6](https://stacks.math.columbia.edu/tag/07Z6),
insbesondere Lemmas 15.8.2, 15.8.4(5) und 15.8.7.

Definiere das **Minor-Radikalprofil**

\[
 \operatorname{mrad}(M)
 :=\prod_q q^{\delta_q(M)}.
\tag{9}
\]

Aus (7) folgt die endliche Identität

\[
 \boxed{
 \operatorname{mrad}(M)
 =\prod_{i=1}^R\operatorname{rad}(s_i).
 }
\tag{10}
\]

Wichtig ist die Multiplizität der Rangverlustschichten: Für
\(M=5I_2\) ist \(\operatorname{mrad}(M)=5^2\), nicht nur
\(\operatorname{rad}(\det M)=5\). Dagegen ändern höhere reine Tiefen in
einem bereits vorhandenen Smith-Faktor dessen Beitrag nicht.

## 4. Endliche Zweigmassenhülle

Setze

\[
 \Gamma_Q(M)
 :=\sum_{q\in Q_\tau(E)}\delta_q(M)\log q.
\tag{11}
\]

Aus den Vorstufen und (4) folgt koeffizientenweise

\[
 b(E,q)-1\leq w_E(q)\leq d_q(G)\leq\delta_q(M).
\tag{12}
\]

Damit gilt

\[
 \boxed{
 \operatorname{Mass}_E
 \leq \Gamma_Q(M)
 +\log\operatorname{rad}(Q_\tau(E)).
 }
\tag{13}
\]

Für jedes tatsächliche \(q\in Q_\tau(E)\) ist \(d_q(G)\geq1\), also auch
\(\delta_q(M)\geq1\). Folglich

\[
 \log\operatorname{rad}(Q_\tau(E))\leq\Gamma_Q(M)
\]

und daher

\[
 \boxed{
 \operatorname{Mass}_E
 \leq2\Gamma_Q(M)
 \leq2\log\operatorname{mrad}(M).
 }
\tag{14}
\]

Ein hinreichendes, vollständig endliches Restgate lautet somit

\[
 (\mathrm{FMR})\qquad
 \log\operatorname{mrad}(M_E)=o(\log N_E).
\tag{15}
\]

Existiert entlang der Familie eine solche Auswahl zulässiger
Away-Hecke-Elemente, dann folgt β aus (14). Die Existenz einer Auswahl mit
diesem **Wachstum** wird hier nicht bewiesen.

## 5. Monotone Schärfung und exakter Endpunkt

Werden weitere ausgewählte Hecke-Elemente als Spalten angefügt, kann der
Rang modulo \(q\) nur steigen. Deshalb ist

\[
 \delta_q(M_{m+1})\leq\delta_q(M_m)
\tag{16}
\]

für jede Primzahl. Jede erweiterte Matrix liefert also eine mindestens so
gute zertifizierte Oberhülle.

Die bereits bewiesene Vollrangigkeit der ausgewählten Away-Hecke-Algebra
garantiert memberweise eine endliche rationale Vollrangliste. Da \(A\) als
\(\mathbb Z\)-Modul endlich erzeugt ist, existiert sogar eine endliche Liste,
die ganz \(A\) erzeugt. Für eine solche Liste gilt \(A'=A\), also Gleichheit
in (4) und

\[
 \operatorname{mrad}(M)=\operatorname{radgen}(B/A).
\tag{17}
\]

Dieser Existenzsatz liefert keine Kontrolle der benötigten Hecke-Indizes,
der Größe der Matrixeinträge oder des Wachstums von (10). Sein Nutzen ist
operativ: Jede konkrete endliche Liste ist bereits ein fail-closed
Zertifikat; durch Spaltenanfügung nähert sie sich monoton dem exakten
SQG-Profil.

## 6. Was tatsächlich offen bleibt

Der abstrakte Korank \(\rho_E(q)\) ist damit nicht mehr der einzige
auswertbare Gegenstand. Offen ist nun die arithmetisch schärfere Aufgabe:

1. eine kanonische endliche Familie von Away-Hecke-Monomialen oder
   -Operatoren mit rationalem Vollrang anzugeben;
2. ihre ganzzahlige Auswertungsmatrix in einer kontrollierten Basis von
   \(B_E\) zu materialisieren;
3. das Produkt der **Radikale ihrer Smith-Faktoren**, nicht den ganzen
   Determinantenindex, familienuniform subpolynomiell zu kontrollieren;
4. alternativ die auf \(Q_\tau(E)\) beschränkte Größe
   \(\Gamma_Q(M_E)\) direkt als \(o(\log N_E)\) zu beweisen.

Starke Multiplizität eins liefert qualitative Separatoren und damit
Vollrang, aber keine kleine Minor-Radikalhülle. Eine Schranke nur für
\(|\det M_E|\) fällt wieder auf das zu starke Tiefengate zurück.

## 7. Exakter Prüfer und Beweisgrenze

Der Prüfer rekonstruiert ganzzahlig:

- Smith-Faktoren und alle Determinantenteiler für fünf Vollrang-Fixtures;
- die Modulo-\(q\)-Korankformel und beide Definitionen von
  \(\operatorname{mrad}\);
- Surjektionsmonotonie an \(A'\subset A\);
- monotone Rangverbesserung durch zusätzliche Spalten;
- die scharfe additive \(+\log\operatorname{rad}Q\)-Komponente;
- zehn Rückbaumutationen, darunter die falsche Ersetzung von
  \(\prod_i\operatorname{rad}(s_i)\) durch
  \(\operatorname{rad}(\det M)\).

Ergebnis: **8/8 Sachchecks und 10/10 Mutationsverwerfungen PASS**.

**Prüfer:**
`_scripts/verify_k2_finite_hecke_minor_radical_envelope.py`
SHA-256:
`82779b853364a967aacf7c4ca2fb2dfd1c9e15061dc97d8408f560a255f11e3e`

**Ergebnis:**
`_results/k2_finite_hecke_minor_radical_envelope_verify_2026-08-26.json`
SHA-256:
`e7b4a7af03edc676909c944eb48e65188e5afe2053a962a18af5816f9f411308`

Der Prüfer liest keine tatsächliche Hecke-Algebra. Er ersetzt weder den
allgemeinen Modulbeweis noch den offenen familienuniformen Wachstumssatz.

Der Academic-Writing-Toolkit-Vollmarkdownlauf meldete 28 ausschließlich
formatbedingte Kurzabsatzhinweise an Überschriften und Displayformeln. Der
separate Review des zusammenhängenden Prosagangs meldete `issue_count=0` und
keinen Argumentlogikfehler.

## 8. Verdikt

    FINITE_SELECTED_HECKE_MATRIX_GIVES_A_CERTIFIED_RESIDUAL_RANK_LOWER_BOUND;
    NORMALIZATION_GENERATOR_PROFILE_IS_BOUNDED_BY_MOD_Q_MATRIX_CORANKS;
    MINOR_RADICAL_PROFILE_EQUALS_PRODUCT_OF_RADICALS_OF_SMITH_FACTORS;
    ADDING_HECKE_COLUMNS_MONOTONICALLY_SHARPENS_THE_ENVELOPE;
    MASS_E_LE_GAMMA_Q_M_PLUS_LOG_RAD_Q_LE_2_LOG_MRAD_M;
    FMR_IMPLIES_BETA;
    ACTUAL_UNIFORM_SMALL_HECKE_MATRIX_OPEN;
    SQG, β, α und abc bleiben offen
