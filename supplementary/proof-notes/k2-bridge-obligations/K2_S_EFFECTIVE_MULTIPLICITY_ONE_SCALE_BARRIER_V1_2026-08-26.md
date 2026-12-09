# K2: S-effektive Multiplizität Eins und die Skalenbarriere des Ersttrenner-Gates

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-26 01:18 CEST
**Status:** UNBEDINGTE S-VERMEIDENDE ERSTTRENNERHÜLLE ABGELEITET / FÜR BETA SKALENMÄSSIG ZU GROB
**Scope:** Standard-Frey--HCT-Familienvertrag, globale Frey-Ersttrenner `Xi_E` und blockweise Ersttrenner `Xi_B`.
**Claim-Grenze:** Kein familienuniformes subpolynomielles Radiuswachstum, kein α-, β-, FAQS-, JBOUND-, L3-, abc- oder RH-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 1. Ziel und Notation

Fixiere `E in F_tau`. Alle Vergleichsformen liegen im bereits
festgelegten Gewicht-2-Same-Level-Block mit gemeinsamem Zentralcharakter.
Schreibe

```text
C_E^an
 = maximum of the extended analytic conductors
   of the Frey representation and all comparison representations.
```

Bei festem Gewicht und Level `N_E` gilt im vorliegenden Vertrag

```text
log C_E^an = log N_E + O_tau(1).                   (1)
```

Für einen Block `B subseteq Q_tau(E)` sei

```text
S_(E,B)
 = {p : p divides N_E} union B,
N_(E,B)^S = product_(p in S_(E,B)) p.              (2)
```

Damit ist jeder Platz außerhalb `S_(E,B)` für alle Same-Level-Faktoren
gut und vermeidet alle Restcharakteristiken des Blocks. Außerdem

```text
N_(E,B)^S
 <= rad(N_E) product_(q in B) q.                   (3)
```

Die Größen `r_B`, `Xi_B`, `M_E` und `U_E(P)` werden wie in der
partitionsoptimierten Vorgängernotiz verwendet:

```text
M_E = sum_(q in Q_tau(E)) b(E,q) log q,

U_E(P)
 = 2 sum_(B in P) r_B log(4 r_B^2 sqrt(Xi_B)).     (4)
```

## 2. Unbedingte S-effektive Ersttrennerhülle

Song Wangs Satz 3 über die S-effektive Multiplizität Eins besagt für zwei
verschiedene cuspidale Darstellungen von `GL_d`, dass ein Platz außerhalb
einer vorgegebenen endlichen Menge `S` die lokalen Komponenten
unterscheidet. Unter Ramanujan `R=0` lautet der günstigere Endpunkt

```text
Norm(v)
 <<_epsilon
 Q^(d^2+epsilon) N_S^epsilon,                      (5)
```

wobei `Q` das Maximum der erweiterten analytischen Leiter ist und die
Konstante nur von `epsilon`, dem Grundkörper und `d` abhängt.

Im vorliegenden Gewicht-2-Fall ist der automorphe Rang `d=2`; dieser
Buchstabe ist nicht mit der Hecke-Algebradimension `d_E` zu verwechseln.
Delignes Ramanujan-Schranke liefert `R=0`. Wegen des gemeinsamen
Zentralcharakters bestimmt an guten Primzahlen der Hecke-Trace zusammen mit
der festen Determinante die unramifizierte lokale Komponente. Daher liefert
(5) für jedes Frey-vs.-Nicht-Frey-Paar einen zulässigen Hecke-Trenner.

**Proposition.** Für jedes feste `epsilon>0` existiert eine von `E`,
`B` und der Vergleichseinbettung unabhängige Konstante `C_epsilon` mit

```text
Xi_B
 <= C_epsilon (C_E^an)^(4+epsilon)
                  (N_(E,B)^S)^epsilon.             (6)
```

Für den globalen Radius `Xi_E` gilt dieselbe Aussage mit
`B=Q_tau(E)`.

**Beweis.** Wende Satz 3 paarweise mit `K=Q`, automorphem Rang `2`,
`R=0` und `S=S_(E,B)` an. Die Konstante des Satzes ist für diese festen
Parameter uniform in den Darstellungen. Das Maximum über die endlich vielen
Einbettungen vergrößert die rechte Seite deshalb nicht. Der gefundene Platz
liegt außerhalb des Levels und außerhalb von `B`; im Same-Level-Block
liefert die verschiedene lokale Komponente den benötigten Hecke-Trace-
Trenner. □

Falls ein künftiger Familienvertrag wechselnde Zentralcharaktere zulässt,
muss der letzte Schritt mit dem vollen unramifizierten Hecke-Polynom statt
nur mit `T_p` formuliert werden. Eine solche Erweiterung wird hier nicht
gebucht.

## 3. Transfer auf die Partitionskosten

Aus (3) und (6) folgt

```text
log Xi_B
 <= log C_epsilon
    +(4+epsilon)log C_E^an
    +epsilon log rad(N_E)
    +epsilon sum_(q in B)log q.                    (7)
```

Setze für eine Partition `P`

```text
R_E(P)=sum_(B in P)r_B,
r_max(P)=max_(B in P)r_B.
```

Die exakte Hypergraph-Kollapsformel der Vorarbeit gibt

```text
R_E(P)
 = r_Q + Delta_E(P)
 = r_Q + sum_o d_o(kappa_P(S_o)-1).                (8)
```

Multiplikation von (7) mit `r_B` und Summation über die Blöcke liefert

```text
sum_(B in P) r_B log Xi_B
 <= R_E(P)[log C_epsilon
           +(4+epsilon)log C_E^an
           +epsilon log rad(N_E)]
    +epsilon r_max(P)
       sum_(q in Q_tau(E))log q.                   (9)
```

Für jedes Ausnahmeprim gilt `b(E,q)>=2`; daher ist

```text
sum_q log q <= M_E/2.                              (10)
```

Zusammen mit

```text
U_E(P)
 =2(log 4)R_E(P)
  +4 sum_(B in P)r_B log r_B
  +sum_(B in P)r_B log Xi_B                        (11)
```

entsteht die explizite, aber selbstbezügliche Hülle

```text
M_E <= U_E(P)
 <=2(log 4)R_E(P)
   +4 sum_B r_B log r_B
   +R_E(P)[log C_epsilon
           +(4+epsilon)log C_E^an
           +epsilon log rad(N_E)]
   +(epsilon/2)r_max(P)M_E.                        (12)
```

Damit sind die beiden bislang offenen Achsen erstmals in einer
quellengebundenen Formel gekoppelt: Die Orbitträger wirken über
`R_E(P)=r_Q+Delta_E(P)`, die S-Vermeidung über `N_(E,B)^S`.

## 4. Skalenbarriere

Die Hülle (6) ist unbedingte, echte S-Vermeidung; sie ist aber für das
β-Gate skalenmäßig zu grob. Aus (1) enthält (12), selbst nach möglicher
Absorption des letzten Terms bei zusätzlich beschränktem `r_max(P)`, den
Term

```text
(4+epsilon)R_E(P) log N_E.                         (13)
```

Sobald die Ausnahmefaser nichtleer ist, gilt `R_E(P)>=1`. Daher liefert
diese Majorante allein nur eine `O(log N_E)`-Kontrolle mit positivem
Hauptkoeffizienten, nicht das benötigte

```text
M_E=o(log N_E).
```

Dies ist keine untere Schranke für den tatsächlichen Ersttrenner und kein
No-go-Satz für β. Es ist die präzise Aussage, dass eine polynomielle
Leiterhülle beim Einsetzen in das bestehende Resultanten-/Partitionsgate
die erforderliche kleine-o-Skala nicht beweisen kann.

Dasselbe Problem betrifft die no-S-Sätze von Brumley sowie Liu--Wang:
Sie machen starke Multiplizität Eins effektiv, bleiben aber polynomial im
analytischen Leiter. Nur Song Wangs S-Version erfüllt zusätzlich die hier
unverzichtbare Blockvermeidung.

## 5. Bedingter polylogarithmischer Vergleich

Goldfeld--Hoffstein beweisen unter der Riemann-Hypothese für die relevanten
Rankin--Selberg-Zetafunktionen: Zwei verschiedene holomorphe Neuformen
gleichen Levels `N` und Gewichts `2` unterscheiden sich für
`N>e^15` in einem Koeffizienten mit

```text
n < 16 (log N)^2 (log log N)^4.                   (14)
```

Ein Primteiler des ersten unterschiedlichen Koeffizienten trägt
verschiedene lokale Daten. Ohne Vermeidungsforderung entspricht dies
maßstäblich

```text
log Xi_B^free = O(log log N_E),                    (15)
```

und würde den Radiusanteil auf

```text
R_E(P) log log N_E=o(log N_E)                      (16)
```

reduzieren.

(14) garantiert jedoch nicht, dass der trennende Primteiler außerhalb
`S_(E,B)` liegt. Insbesondere darf der gefundene Primteiler im Level oder
im Ausnahmeblock `B` liegen. Deshalb darf `Xi_B^free` nicht durch
`Xi_B` ersetzt werden. Der bedingte polylogarithmische Satz schließt das
projektinterne Radiusgate nicht.

## 6. Präzises neues Restziel

Die aussichtsreichste arithmetische Fortsetzung ist nun eindeutig:

1. eine GRH-bedingte S-effektive Variante von (14) mit expliziter Abhängigkeit
   von `N_(E,B)^S` beweisen oder eine HCT-spezifische Ersatzschranke für
   die zulässigen `Xi_B` herleiten;
2. diese Abhängigkeit gemeinsam mit (8), also der tatsächlichen
   Orbitträger-Hypergraphik, kontrollieren;
3. erst danach die exakten Partitionsgates
   `sum_B r_B log(2+r_B)=o(log N_E)` und
   `sum_B r_B log Xi_B=o(log N_E)` prüfen.

Eine bloße no-S-polylogarithmische Aussage oder eine bloße
S-vermeidende polynomielle Aussage reicht jeweils nicht. Benötigt wird die
Schnittmenge beider Eigenschaften.

## 7. Quellenbindung

- Song Wang, *Multiplicity One Theorems, S-version*, arXiv:1401.0390v1,
  Satz 3 und der Ramanujan-Endpunkt:
  https://arxiv.org/html/1401.0390v1
- Dorian Goldfeld und Jeffrey Hoffstein,
  *On the Number of Fourier Coefficients that Determine a Modular Form*,
  Contemporary Mathematics 143 (1993), Satz 2:
  https://www.math.columbia.edu/~goldfeld/FourierCoeff1993.pdf
- Farrell Brumley, *Effective Multiplicity One for GL(n)*,
  arXiv:math/0306052:
  https://arxiv.org/abs/math/0306052
- Jianya Liu und Yonghui Wang,
  *A Theorem on Analytic Strong Multiplicity One*,
  arXiv:0812.1969:
  https://arxiv.org/abs/0812.1969

## 8. Verdikt

```text
UNCONDITIONAL_S_AVOIDING_FIRST_SEPARATOR_BOUND_DERIVED;
HYPERGRAPH_SUPPORT_AND_S_AVOIDANCE_COUPLED_EXPLICITLY;
POLYNOMIAL_ANALYTIC_CONDUCTOR_SCALE_INSUFFICIENT_FOR_BETA_GATE;
GRH_POLYLOG_SCALE_COMPATIBLE_BUT_S_AVOIDANCE_NOT_PROVED;
UNIFORM_SUPPORT_RADIUS_GROWTH_ALPHA_BETA_AND_ABC_OPEN
```
