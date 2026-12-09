# K2: Exakte Orbitgrad- und Schnittgesetze im Waldfall

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 23:00 CEST
**Status:** GEWICHTETE ORBIT-INKLUSION--EXKLUSION UND SCHNITTDUPLIKATION
IM WALDFALL EXAKT / UNIFORMES WACHSTUM OFFEN
**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 0. Importierter Ausgangspunkt

Gebunden sind

```text
K2_CONNECTED_BLOCK_SPANNING_FOREST_REDUCTION_V1_2026-08-22.md
SHA-256 01b1bfbfc9af11f90a0af2199e1070aa24fe46ae598e479e232555a114d02bfb

K2_Bridge_Obligations_v0_en.tex v0.23
SHA-256 21c5cc42c503e8cef2a7b75dc5178dfc0d9278a90cc0e68eac9228811d2e508f

K2_Bridge_Obligations_v0_ger.tex v0.23
SHA-256 a5ea09c3d213f04f9a09caa8dd2142ce770b8c5d6d7e8259cc5bd10ab213f005
```

Fixiere `E`, setze `Q=Q_tau(E)` und schreibe `O_q` für den tatsächlichen
nichtleeren Ausnahmeorbitträger von `q`. Für einen Orbit `o=[g]` sei

```text
d_o:=[K_g:Q]>0.                                   (1)
```

Für `B subset Q` gelten

```text
O_B=union_(q in B)O_q,
r_B=sum_(o in O_B)d_o,
r_q:=r_{ {q} }.                                   (2)
```

Der Überlappungsgraph `Gamma_E` hat genau dann die Kante `e={q,q'}`, wenn
`O_q intersection O_q'` nichtleer ist. Definiere ihren gewichteten
Überlappungsgrad

```text
a_e:=sum_(o in O_q intersection O_q')d_o>0.       (3)
```

Im Folgenden werde vorausgesetzt, dass `Gamma_E` ein Wald ist.

## 1. Kein Orbit liegt auf drei Waldknoten

Gehörte ein Orbit `o` zu drei verschiedenen Trägern
`O_(q_1),O_(q_2),O_(q_3)`, so hätten alle drei Knoten paarweise einen
gemeinsamen Orbit. Nach Definition von `Gamma_E` entstünde das Dreieck

```text
q_1--q_2--q_3--q_1,
```

im Widerspruch zur Waldhypothese. Daher besitzt jeder Orbit im gesamten
Wald Knotenmultiplizität höchstens zwei. Bei Multiplizität zwei bestimmt er
eine eindeutige Kante.

## 2. Gewichtete Inklusions--Exklusion

Für `B subset Q` sei

```text
m_o(B):=#{q in B:o in O_q}.                       (4)
```

Nach Abschnitt 1 gilt `m_o(B) in {0,1,2}`. Somit ist

```text
sum_(q in B)r_q
 =sum_o m_o(B)d_o
 =sum_(o in O_B)d_o
   +sum_(o:m_o(B)=2)d_o.                          (5)
```

Der letzte Summand ist genau die Summe der `a_e` über die in `B`
induzierten Waldkanten. Daher gilt für jede, auch unzusammenhängende Menge
`B` exakt

```text
r_B
 =sum_(q in B)r_q
  -sum_(e in E(Gamma_E[B]))a_e.                   (6)
```

Dies ist keine Abschätzung und enthält keine höheren
Inklusions--Exklusionsglieder: Die Waldhypothese verbietet genau die dafür
nötigen Dreifachmultiplizitäten.

## 3. Exaktes Schnittduplikationsgesetz

Sei `S subset E(Gamma_E)` eine Menge geschnittener Kanten und
`P(Gamma_E,S)` die Komponentenpartition von `Gamma_E-S`. Summiert man (6)
über ihre Blöcke `D`, so trennt jede Kante aus `S` ihre Endpunkte: Der
eindeutige `Gamma_E`-Weg zwischen ihnen ist im Wald gerade diese Kante.
Daher ist `E(Gamma_E)` die disjunkte Vereinigung von `S` und den inneren
Kantenmengen `E(Gamma_E[D])`. Folglich

```text
sum_(D in P(Gamma_E,S))r_D
 =sum_(q in Q)r_q-sum_(e notin S)a_e
 =r_Q+sum_(e in S)a_e.                            (7)
```

Jeder Schnitt erhöht also die Summe der Blockgrade exakt um den
gewichteten Orbitüberlappungsgrad der geschnittenen Kante. Anschaulich wird
der gemeinsame Orbitträger nach der Trennung in beiden Bildordern geführt;
(7) quantifiziert diese Duplikation ohne Überzählung.

Für `Q=emptyset` sind beide Seiten null. Isolierte Knoten tragen nur ihren
Vertexgrad und erzeugen keinen Kantenterm.

## 4. Explizite Kostenform des exakten Waldfalls

Mit den importierten Blockkosten

```text
F_E(D)=2r_D log(4r_D^2 sqrt(Xi_D))                (8)
```

und Proposition 22 wird das Partitionsminimum im Waldfall zu

```text
U_E^part
 =min_(S subset E(Gamma_E))
   sum_(D in P(Gamma_E,S))
    2r_D log(4r_D^2 sqrt(Xi_D)),                  (9)

r_D
 =sum_(q in D)r_q-sum_(e in E(Gamma_E[D]))a_e.   (10)
```

Damit sind sämtliche Blockgrade in (9) durch Vertexgrade und gewichtete
Kantenüberlappungen bestimmt. Nur die blockabhängigen Ersttrennradien
`Xi_D` bleiben als nichtadditive arithmetische Daten bestehen.

## 5. Notwendige Kantenstabilität eines Optimums

Sei `e` eine innere Kante eines Blocks `D` einer optimalen Partition. Das
Entfernen von `e` zerlegt den Baum `D` in nichtleere Mengen `A` und `C`.
Aus (6) folgt

```text
r_D=r_A+r_C-a_e.                                  (11)
```

Optimalität verlangt notwendig

```text
F_E(D)<=F_E(A)+F_E(C);                            (12)
```

andernfalls würde der zusätzliche Schnitt die Gesamtkosten strikt senken.
Ist umgekehrt `e` zwischen zwei benachbarten Optimalblöcken `A,C`
geschnitten, verlangt Optimalität notwendig

```text
F_E(A)+F_E(C)<=F_E(A union C),                    (13)
```

denn ihre Vereinigung ist zusammenhängend und daher eine zulässige
Verschmelzung. Diese lokalen Ungleichungen sind notwendig, wegen möglicher
Mehrkantenschnitte und der nichtadditiven Radien aber nicht als hinreichend
für globale Optimalität behauptet.

Eine explizite notwendige Überlappungsschwelle folgt aus (12). Setze

```text
X:=Xi_D,
G_X(r):=2r log(4r^2 sqrt(X)),  r>=1.              (14)
```

`G_X` ist streng wachsend. Wegen `Xi_A,Xi_C<=X` gilt

```text
G_X(r_A+r_C-a_e)
 =F_E(D)
 <=F_E(A)+F_E(C)
 <=G_X(r_A)+G_X(r_C).                             (15)
```

Somit muss jede in einem Optimalblock beibehaltene Kante erfüllen

```text
a_e
 >=r_A+r_C
   -G_X^(-1)(G_X(r_A)+G_X(r_C)).                 (16)
```

Die rechte Seite ist strikt positiv, weil `G_X` auf positiven Rängen
streng superadditiv ist. Eine Kante mit kleinerem gewichteten
Orbitüberlappungsgrad muss in jeder optimalen Partition geschnitten werden.
Die Schwelle hängt jedoch selbst von den Teilbaumgraden und `Xi_D` ab und
liefert daher noch keine familienuniforme Schranke.

## 6. Fortschritt und Restpflicht

```text
Waldbedingung
 -> Orbitmultiplizität höchstens zwei;

Blockgrad
 -> exakte Vertex-minus-Kanten-Formel;

Kantenschnitt
 -> exakte Duplikation um a_e;

Optimalblock
 -> notwendige Kantenstabilität und positive Überlappungsschwelle;

Ersttrennradien, Graphgröße und familienuniformes Wachstum
 -> weiterhin offen.
```

Die Formeln verfeinern die endliche Waldroutenoptimierung und zeigen exakt,
welche gemeinsame Orbitdimension durch einen Schnitt erneut bezahlt wird.
Sie beweisen weder, dass die HCT-Überlappungsgraphen Wälder sind, noch ein
sublogarithmisches Grad-/Radiusgate.

## 7. Advisor-Audit

independent-review-pass prüfte Multiplizität, Inklusions--Exklusion, Leer- und
Isoliertfälle, Schnittgesetz, lokale Optimalität, Monotonie,
Umkehrfunktionsbereich und strikte Positivität direkt als
`independent-review-pass` in Sitzung `265eac46-9746-459e-b6ba-d90dc6475a62`,
strikt lesend und ohne Tools, Websuche, Subagenten, Writes, Builds oder
Compute. Verdikt: `PASS`. Die empfohlene explizite Waldwegbegründung im
Schnittgesetz ist oben ergänzt.

## 8. Verdikt

```text
FOREST_ORBIT_MULTIPLICITY_AT_MOST_TWO;
FOREST_BLOCK_RANK_VERTEX_EDGE_FORMULA_PROVED;
CUT_RANK_DUPLICATION_LAW_PROVED;
OPTIMAL_EDGE_STABILITY_NECESSARY_NOT_SUFFICIENT;
UNIFORM_GRAPH_DEGREE_AND_SEPARATOR_CONTROL_OPEN;
ALPHA_BETA_AND_ABC_OPEN
```
