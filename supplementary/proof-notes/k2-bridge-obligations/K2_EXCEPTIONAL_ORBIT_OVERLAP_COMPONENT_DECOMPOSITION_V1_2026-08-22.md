# K2: Exakte Komponentenzerlegung des Partitionsminimums

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 21:45 CEST
**Status:** ÜBERLAPPUNGSKOMPONENTEN-ZERLEGUNG BEWIESEN / UNIFORME
KOMPONENTENRADII OFFEN
**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 0. Quellenbindung und unabhängiger Audit

Kanonischer Ausgangspunkt ist

```text
K2_PARTITION_OPTIMIZED_EXCEPTIONAL_CARRIER_MAJORANT_V1_2026-08-22.md
SHA-256 505c74570c6595b502dc5a1279b72db0f5f5a9ea84d6aed85c69fc52617f2240
```

sowie das zweisprachige Quellenpaar v0.21:

```text
K2_Bridge_Obligations_v0_en.tex
SHA-256 8eab98cd9de925059e6b29965abb8a4859480dee01c518e59c5000c8393d17b8

K2_Bridge_Obligations_v0_ger.tex
SHA-256 79bc9153bebe74d83edfa4d145b9034d73804d507cd94e09f97f1cbac0b9ff81
```

independent-review-pass prüfte das Argument auf Nutzerwunsch direkt als
`independent-review-pass`, strikt lesend und ohne Tools, Websuche, Subagenten, Writes,
Builds oder Compute. Sitzung
`3b3b9ff7-cb45-4ffc-9d54-54b018d65e5c`; Verdikt
`PASS_WITH_REPAIR`. Eingearbeitet sind die Non-Frey-Definiertheit, die
unendliche Strong-Multiplicity-One-Trennermenge, der `k>=2`-Rand, die leere
Konvention und die Bindung des strikten Vollzellenvergleichs an mindestens
zwei Komponenten.

## 1. Monotone Blockdaten

Fixiere `E` und schreibe

```text
Q := Q_tau(E).
```

Für jedes `q in Q` sei `O_q=O_br(E,q)` der nichtleere tatsächliche
Ausnahmezweigträger. Vorausgesetzt wird explizit, dass jeder Orbit aus `O_q`
mindestens eine nicht-freysche Hecke-Einbettung enthält und dass
„nicht-freysch“ Hecke-Verschiedenheit vom festen rationalen Frey-System
bedeutet. Dann liefert starke Multiplizität eins unendlich viele trennende
gute Hecke-Primstellen; nach Entfernung jeder endlichen Vermeidungsmenge
bleibt daher ein erster Trenner.

Für `emptyset != B subset Q` setze wie zuvor

```text
O_B := union_(q in B) O_q,
r_B := sum_([g] in O_B)[K_g:Q] >= 1,               (1)
```

und sei `Xi_B` das Maximum der ersten Trenner aller nicht-freyschen
Einbettungen aus `O_B` unter

```text
ell does not divide N_E * product_(q in B)q.       (2)
```

Für `emptyset != B subset C subset Q` gilt

```text
r_B <= r_C,  Xi_B <= Xi_C.                         (3)
```

Die erste Monotonie folgt aus `O_B subset O_C`. Für jede gemeinsame
Einbettung schrumpft in (2) die zulässige Primzahlmenge beim Übergang von
`B` zu `C`; ihr erster Trenner kann daher nur wachsen. Zusätzlich wächst die
Menge der Einbettungen, über die das Maximum gebildet wird. Gemeinsame
Einbettungen werden dabei als dieselben Hecke-Charaktere relativ zum festen
Frey-System identifiziert.

## 2. Ausnahmeorbit-Überlappungsgraph

Definiere den endlichen Graphen `Gamma_E` mit Knotenmenge `Q` und Kante

```text
q -- q'  iff  O_q intersection O_q' != emptyset.  (4)
```

Seien `C_1,...,C_m` seine Zusammenhangskomponenten. Für `Q=emptyset` wird
`m=0` gesetzt.

Betrachte einen nichtleeren Block `B`, der `k>=2` Komponenten trifft, und
setze für die nichtleeren Schnitte

```text
B_i := B intersection C_i.                         (5)
```

Die Mengen `O_(B_i)` sind paarweise disjunkt: Ein gemeinsamer Orbit würde
bereits eine Kante zwischen Knoten verschiedener Zusammenhangskomponenten
erzeugen. Daher

```text
r_B = sum_i r_(B_i).                               (6)
```

## 3. Striktes Splitting

Schreibe die Blockkosten der Vorgängernotiz als

```text
F(B)
 := 2r_B log(4r_B^2 sqrt(Xi_B))
  = 2r_B log 4 + 4r_B log r_B + r_B log Xi_B.      (7)
```

Wegen (3) und (6) kürzen sich beim Vergleich mit den `B_i` die
`2r log 4`-Terme exakt, und

```text
r_B log Xi_B - sum_i r_(B_i)log Xi_(B_i) >= 0.    (8)
```

Ferner ist bei `k>=2` und allen `r_(B_i)>0`

```text
r_B log r_B - sum_i r_(B_i)log r_(B_i)
 = sum_i r_(B_i)log(r_B/r_(B_i)) > 0.              (9)
```

Somit gilt strikt

```text
F(B) > sum_i F(B_i).                               (10)
```

Jeder komponentenübergreifende Block wird also durch seine nichtleeren
Komponentenschnitte echt verbilligt.

## 4. Exakte Zerlegung des Partitionsminimums

Es gibt endlich viele Partitionen von `Q`, also besitzt

```text
U_E^part(Q) := min_P sum_(B in P)F(B)              (11)
```

einen Minimierer. Nach (10) kann kein minimierender Block zwei
Zusammenhangskomponenten treffen. Umgekehrt lassen sich minimierende
Partitionen der einzelnen Komponenten vereinigen. Daher gilt exakt

```text
U_E^part(Q) = sum_(i=1)^m U_E^part(C_i).           (12)
```

Für `Q=emptyset` sind beide Seiten durch die leere Partition und leere Summe
gleich `0`.

Die explizite Zusammenhangskomponenten-Majorante

```text
U_E^cc := sum_(i=1)^m F(C_i)                       (13)
```

erfüllt aufgrund der importierten Partitionsmajorante

```text
Mass_E <= U_E^part <= U_E^cc.                      (14)
```

Falls `m>=2`, liefert (10) für `B=Q`

```text
U_E^cc < F(Q).                                     (15)
```

`F(Q)` ist die tatsächliche Einblock-Ausnahmezweigträger-Majorante. Aus der
Vorgängernotiz wird außerdem `F(Q)` höchstens durch die frühere
Vollzellenmajorante beschränkt. Nur unter dem ausdrücklich festgehaltenen
Rand `m>=2` ist daher auch `U_E^cc` strikt kleiner als jene frühere
Vollzellenmajorante. Für `m=1` gilt lediglich `U_E^cc=F(Q)`.

## 5. Explizites Komponentengate

Da `r_(C_i)>=1` und `Xi_(C_i)>=2`, ist (13) bis auf absolute, von `E` und
`m` unabhängige Konstanten äquivalent zur Summe

```text
sum_i r_(C_i)log(2+r_(C_i))
+ sum_i r_(C_i)log Xi_(C_i).                       (16)
```

Entlang einer Familie mit `N_E->infinity` gilt deshalb

```text
U_E^cc=o(log N_E)                                  (17)
```

genau dann, wenn gleichzeitig

```text
(CCDIM) sum_i r_(C_i)log(2+r_(C_i))=o(log N_E),
(CCRAD) sum_i r_(C_i)log Xi_(C_i)=o(log N_E).      (18)
```

Wegen (14) sind (18) hinreichend für `beta`. Sie werden weder als notwendig
für `beta` noch als notwendig für das feinere Minimum `U_E^part` behauptet.
Insbesondere beweist die qualitative Strong-Multiplicity-One-Aussage keine
familienuniforme Schranke für die Komponentenradien.

## 6. Fortschritt und Restpflicht

```text
tatsächliche Ausnahmeorbitinzidenz
 -> Überlappungsgraph auf Q
 -> striktes Aufspalten jedes komponentenübergreifenden Blocks
 -> exakte unabhängige Optimierung pro Komponente
 -> explizites CCDIM-/CCRAD-Gate.
```

Die kombinatorische Suche ist damit auf die einzelnen
Überlappungskomponenten reduziert. Das arithmetische Hauptproblem bleibt:
Weder Größe und Gradstruktur dieser Komponenten noch die ersten
ausnahmemengenvermeidenden Trenner sind familienuniform kontrolliert.

## 7. Verdikt

```text
BLOCK_DEGREE_AND_FIRST_SEPARATOR_RADIUS_MONOTONE;
CROSS_COMPONENT_BLOCKS_STRICTLY_SUBOPTIMAL;
PARTITION_MINIMUM_DECOMPOSES_EXACTLY_OVER_OVERLAP_COMPONENTS;
EXPLICIT_COMPONENT_MAJORANT_AND_GROWTH_GATE_PROVED;
UNIFORM_COMPONENT_DEGREES_AND_RADII_OPEN;
ALPHA_BETA_AND_ABC_OPEN
```
