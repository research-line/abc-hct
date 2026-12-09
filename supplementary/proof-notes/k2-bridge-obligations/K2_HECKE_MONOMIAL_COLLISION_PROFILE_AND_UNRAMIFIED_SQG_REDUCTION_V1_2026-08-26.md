# K2 — Hecke-Monommatrix und unverzweigtes Kollisionsprofil

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-26 12:00 CEST
**Status:** Kanonische beschränktgradige Monommatrix aus jedem rational
erzeugenden Away-Hecke-Tupel und exakte unverzweigte
Kollisionskorankformel BEWIESEN; familienuniforme Kollisions- und
Diskriminantenradikalkontrolle bleibt offen.
**Claim-Grenze:** Die Notiz wählt keine tatsächlichen kleinen Hecke-Primzahlen
familienuniform aus und materialisiert keine Familienmatrix. Sie beweist
weder das benötigte Wachstumsgate noch SQG, β, α oder abc. Kein Paper-Build,
Upload, Release oder Registerbooking.

## 1. Ausgangspunkt

Für ein festes Familienglied sei

\[
 A=A_{E,Q}\subseteq
 B=B_{E,Q}=\mathbb Z\times\prod_g\mathcal O_g,
 \qquad
 R=\operatorname{rank}_{\mathbb Z}B.
\]

Die Vollrangnotiz beweist

\[
 A\otimes\mathbb Q=B\otimes\mathbb Q
\]

als rationale Away-Hecke-Algebra. Daher existiert ein endliches Tupel
integraler Away-Hecke-Elemente

\[
 \boldsymbol\theta=(\theta_1,\ldots,\theta_d)\subset A,
\]

das die endliche étale \(\mathbb Q\)-Algebra
\(B_{\mathbb Q}=B\otimes\mathbb Q\) erzeugt. Die Existenz ist qualitativ;
die Indizes der benötigten Hecke-Operatoren werden hier nicht beschränkt.

Die vorangehende Minor-Radikalnotiz zeigt bereits, dass jede endliche
ganzzahlige Vollrang-Auswertungsmatrix \(M\) die tatsächlichen lokalen
Generatorzahlen durch

\[
 d_q(B/A)\leq
 R-\operatorname{rank}_{\mathbb F_q}(M\bmod q)
\tag{1}
\]

majorisiert. Offen war eine kanonische Vollrangliste und die arithmetische
Bedeutung ihres Modulo-\(q\)-Koranks.

## 2. Universelle Monomliste vom Grad \(R-1\)

Definiere

\[
 \mathcal M_{R,d}
 =\left\{
 \theta_1^{\alpha_1}\cdots\theta_d^{\alpha_d}:
 \alpha_i\geq0,
 \ \sum_i\alpha_i\leq R-1
 \right\}.
\tag{2}
\]

Die Liste besitzt

\[
 \#\mathcal M_{R,d}=\binom{R-1+d}{d}
\tag{3}
\]

Elemente und enthält die Eins. Nach Wahl einer \(\mathbb Z\)-Basis von
\(B\) bilden ihre Koordinaten die Spalten einer ganzzahligen Matrix

\[
 M(\boldsymbol\theta)
 \in\operatorname{Mat}_{R\times\binom{R-1+d}{d}}(\mathbb Z).
\tag{4}
\]

## 3. Rationaler Vollrang durch explizite Interpolation

Nach Basiswechsel zu \(\overline{\mathbb Q}\) zerfällt die endliche étale
Algebra als

\[
 B_{\mathbb Q}\otimes\overline{\mathbb Q}
 \cong\overline{\mathbb Q}^{X},
 \qquad |X|=R.
\]

Jedem geometrischen Punkt \(x\in X\) ist das gemeinsame Wertetupel

\[
 z_x=(\theta_1(x),\ldots,\theta_d(x))
 \in\overline{\mathbb Q}^{,d}
\]

zugeordnet. Weil das Tupel \(B_{\mathbb Q}\) als Algebra erzeugt, sind die
\(z_x\) paarweise verschieden.

Fixiere \(x\). Für jedes \(y\neq x\) wähle eine Koordinate \(j(y)\) mit
\(\theta_{j(y)}(x)\neq\theta_{j(y)}(y)\). Dann ist

\[
 P_x(T_1,\ldots,T_d)
 =\prod_{y\neq x}
 \frac{T_{j(y)}-\theta_{j(y)}(y)}
 {\theta_{j(y)}(x)-\theta_{j(y)}(y)}
\tag{5}
\]

vom Gesamtgrad höchstens \(R-1\), bei \(x\) gleich eins und bei allen
anderen Punkten gleich null. Die Monome aus (2) spannen somit sämtliche
Koordinatenidempotenten. Folglich hat (4) über \(\mathbb Q\) vollen
Zeilenrang \(R\).

Der Grad \(R-1\) ist universell scharf: Schon für \(R\) verschiedene Punkte
auf einer Geraden kann eine Monomliste nur bis Grad \(R-2\) höchstens Rang
\(R-1\) besitzen.

## 4. Unverzweigte Spezialfaser

Sei \(D_B\neq0\) die Trace-Diskriminante der freien
\(\mathbb Z\)-Algebra \(B\). Für eine Primzahl \(q\nmid D_B\) ist

\[
 B_q=B\otimes\mathbb F_q
\]

eine endliche étale \(\mathbb F_q\)-Algebra vom Rang \(R\). Nach
Basiswechsel zu \(\overline{\mathbb F}_q\) gilt

\[
 B_q\otimes\overline{\mathbb F}_q
 \cong\overline{\mathbb F}_q^{X_q},
 \qquad |X_q|=R.
\]

Definiere \(c_q(\boldsymbol\theta)\) als die Zahl verschiedener gemeinsamer
Restwerttupel

\[
 \bigl(\bar\theta_1(x),\ldots,\bar\theta_d(x)\bigr),
 \qquad x\in X_q.
\tag{6}
\]

Punkte mit demselben Tupel geben identische Zeilen in jeder
Monomauswertung. Daher ist der Rang von \(M\bmod q\) höchstens \(c_q\).

Umgekehrt wende (5) auf die \(c_q\) verschiedenen Tupel an. Für jedes Tupel
entsteht ein Indikatorpolynom vom Gesamtgrad höchstens
\(c_q-1\leq R-1\). Somit enthält die Spanne der registrierten Monome alle
Funktionen auf der Menge der verschiedenen Tupel. Rang ist unter
Körpererweiterung invariant, also folgt exakt

\[
 \boxed{
 \operatorname{rank}_{\mathbb F_q}(M\bmod q)
 =c_q(\boldsymbol\theta)
 \qquad(q\nmid D_B).
 }
\tag{7}
\]

Mit

\[
 \delta_q(M)=R-\operatorname{rank}_{\mathbb F_q}(M\bmod q)
\]

lautet die unverzweigte Korankformel

\[
 \boxed{
 \delta_q(M)=R-c_q(\boldsymbol\theta).
 }
\tag{8}
\]

Zusammen mit (1) erhält man die konkrete Hecke-Kollisionshülle

\[
 \boxed{
 d_q(B/A)\leq R-c_q(\boldsymbol\theta)
 \qquad(q\nmid D_B).
 }
\tag{9}
\]

## 5. Bedeutung der Kollisionen

Zwei geometrische Spezialfaserpunkte kollidieren genau dann im gemeinsamen
Tupel, wenn alle ausgewählten Away-Hecke-Differenzen zwischen ihnen modulo
der betreffenden geometrischen Primstelle verschwinden. Das verbindet (8)
mit den bereits definierten Hecke-Differenzidealen.

Entscheidend ist jedoch die richtige Multiplizität. Sind die
Kollisionsklassen von Größen \(n_1,\ldots,n_c\), so ist

\[
 R-c=\sum_{i=1}^c(n_i-1).
\tag{10}
\]

Dies ist die Zahl der verlorenen Funktionsrichtungen, nicht die Zahl aller
kollidierenden Paare. Eine Klasse der Größe \(n\) trägt \(n-1\), nicht
\(\binom n2\).

Wird ein weiterer Hecke-Generator angefügt, können gemeinsame Tupel nur
verfeinert werden. Daher wächst \(c_q\) monoton und der unverzweigte Korank
\(R-c_q\) kann nur sinken. Die Monomkonstruktion macht damit die monotone
Spaltenschärfung der Vorstufe eigenwerttheoretisch sichtbar.

## 6. Ramifizierte Primzahlen und exakte Profilzerlegung

Für \(q\mid D_B\) kann \(B_q\) nilpotente Richtungen besitzen. Dann zählt
die Menge geometrischer Punkte die Moduldimension nicht. Das einfachste
Gegenmodell ist

\[
 \mathbb F_q[\varepsilon]/(\varepsilon^2):
\]

Es besitzt nur einen geometrischen Punkt, während die Monome
\(1,\varepsilon\) einen zweidimensionalen Modulraum aufspannen. Die
Étale-Hypothese in (7) ist daher notwendig.

Da (2) die Eins enthält, gilt für jede Primzahl wenigstens Rang eins und

\[
 0\leq\delta_q(M)\leq R-1.
\tag{11}
\]

Das Minor-Radikalprofil zerfällt exakt als

\[
 \operatorname{mrad}(M)
 =
 \prod_{q\nmid D_B}q^{R-c_q(\boldsymbol\theta)}
 \prod_{q\mid D_B}q^{\delta_q(M)}.
\tag{12}
\]

Insbesondere ist der ramifizierte Faktor durch

\[
 \prod_{q\mid D_B}q^{\delta_q(M)}
 \leq\operatorname{rad}(D_B)^{R-1}
\tag{13}
\]

beschränkt. Dies ist nur eine Trägerhülle; ihr Wachstum ist für die
tatsächliche Familie noch unkontrolliert.

## 7. Geschärftes endliches β-Gate

Beschränke wieder auf die tatsächliche Ausnahmeprimmenge
\(Q=Q_\tau(E)\) und setze \(m_Q=\prod_{q\in Q}q\). Aus der
Minor-Radikalvorstufe folgt

\[
 \operatorname{Mass}_E
 \leq\Gamma_Q(M)+\log\operatorname{rad}(Q),
\]

wobei

\[
 \Gamma_Q(M)
 =\sum_{q\in Q}\delta_q(M)\log q.
\]

Mit (8) und (11) ergibt sich die konkrete Hülle

\[
 \boxed{
 \begin{aligned}
 \operatorname{Mass}_E
 \leq{}&
 \sum_{\substack{q\in Q\\q\nmid D_B}}
 (R-c_q(\boldsymbol\theta))\log q\\
 &+(R-1)\log\operatorname{rad}(\gcd(m_Q,D_B))
 +\log\operatorname{rad}(Q).
 \end{aligned}
 }
\tag{14}
\]

Ein hinreichendes Restgate ist, dass die rechte Seite von (14)
\(o(\log N_E)\) ist. Damit ist die abstrakte Matrixpflicht in zwei konkrete
arithmetische Aufgaben zerlegt:

1. gewichtete gemeinsame Hecke-Eigenwertkollisionen an unverzweigten
   Ausnahmeprimzahlen kontrollieren;
2. den mit den Ausnahmeprimzahlen gemeinsamen Diskriminantenradikalträger
   kontrollieren.

Keine dieser familienuniformen Aufgaben wird hier gelöst.

## 8. Vorregistrierter Prüfer

Der vor dem Lauf hashgebundene Prüfer kontrolliert:

- 703 exhaustive split-étale Auswertungsfälle;
- die Gleichheit von Monomrang und Zahl verschiedener gemeinsamer Tupel;
- die universelle Gradgrenze und ein scharfes Grad-\(R-1\)-Fixture;
- Monotonie bei Generatoranfügung und Basisinvarianz;
- ein ganzzahliges Smith-Fixture mit Punkten
  \((0,0),(6,0),(0,10),(6,10)\).

Im Smith-Fixture sind die Faktoren

\[
 1,\ 2,\ 30,\ 60.
\]

Die einzigen Kollisionsprimzahlen sind \(2,3,5\) mit Defiziten
\(3,2,2\). Deshalb stimmen beide Seiten exakt:

\[
 \operatorname{mrad}=2^3 3^2 5^2=1800.
\]

Das Dualzahlen-Fixture verwirft die unzulässige Anwendung ohne
Étale-Hypothese. Ergebnis: 12/12 Sachchecks und 10/10 Mutationen PASS. Der
Prüfer liest keine tatsächliche Hecke-Algebra und beweist keinen
familienuniformen Wachstumssatz.

**Vertrag:**
_compute-contracts/K2_HECKE_MONOMIAL_COLLISION_PROFILE_V1_2026-08-26.json
SHA-256:
8b3166ffd96f3411062bbf9f05c40ee7888ad1cf52ebee2c27beeffee02485a2

**Prüfer:**
_scripts/verify_k2_hecke_monomial_collision_profile.py
SHA-256:
c257d4950d382609a645d31558c0adb2315f8a17c7a4826098e73ed9dfc4996c

**Prüfergebnis:**
_results/k2_hecke_monomial_collision_profile_verify_2026-08-26.json
SHA-256:
e734a14250d718e59c1d449873f7aea61240d1bdecbc5b4622f620a9dd977127

## 9. Primärquellen und Gültigkeitsgrenze

Die verwendete Struktur endlicher étaler Algebren über einem Körper als
Produkte endlicher separabler Körpererweiterungen steht im Stacks Project,
[Tag 00U0](https://stacks.math.columbia.edu/tag/00U0), insbesondere Lemma
10.143.4. Die Äquivalenz zwischen Étaleheit einer endlichen lokal freien
Algebra und dem Nichtverschwinden ihrer Diskriminante steht in
[Tag 0BVH](https://stacks.math.columbia.edu/tag/0BVH), Lemma 49.3.1.

Die Interpolation (5) und die Kollisionsrangformel (7) sind im Text direkt
bewiesen. Die Quellen ersetzen weder die tatsächliche Hecke-Generatorwahl
noch die offene familienuniforme Arithmetik.

## 10. Textprüfung

Der Academic-Writing-Toolkit-Lauf über das vollständige Markdown meldet 27
Kurzabsatzhinweise. Sie betreffen die durch Überschriften, Displayformeln und
Artefaktzeilen bedingte Dokumentstruktur. Der getrennte Review des
zusammenhängenden Prosagangs meldet `issue_count=0`; insbesondere wurde kein
Absatzlogikfehler gefunden. Diese Textprüfung erweitert die mathematische
Evidenz nicht.

## 11. Verdikt

    BOUNDED_DEGREE_HECKE_MONOMIAL_MATRIX_HAS_FULL_RATIONAL_RANK;
    UNRAMIFIED_MOD_Q_RANK_EQUALS_DISTINCT_JOINT_EIGENVALUE_TUPLE_COUNT;
    UNRAMIFIED_CORANK_EQUALS_COLLISION_DEFICIT_R_MINUS_C_Q;
    ADDING_HECKE_GENERATORS_MONOTONICALLY_REFINES_THE_PROFILE;
    RAMIFIED_PRIMES_REQUIRE_A_DISCRIMINANT_RADICAL_TERM;
    FAMILY_UNIFORM_COLLISION_AND_DISCRIMINANT_GROWTH_OPEN;
    SQG_BETA_ALPHA_AND_ABC_OPEN
