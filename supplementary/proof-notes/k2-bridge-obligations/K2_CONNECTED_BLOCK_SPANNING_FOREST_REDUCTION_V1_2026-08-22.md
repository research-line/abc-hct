# K2: Zusammenhängende Optimalblöcke und Spannwald-Schnittdarstellung

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 22:26 CEST
**Status:** PARTITIONSMINIMUM AUF ZUSAMMENHÄNGENDE BLÖCKE UND
SPANNWALDSCHNITTE REDUZIERT / UNIFORMES WACHSTUM OFFEN
**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 0. Quellenbindung und Auditstatus

Kanonischer Ausgangspunkt ist

```text
K2_EXCEPTIONAL_ORBIT_OVERLAP_COMPONENT_DECOMPOSITION_V1_2026-08-22.md
SHA-256 375c1f81338706c2b338dd8d2ae97aa6629568d108f474f18c8f54f0f7648b51
```

sowie das zweisprachige Quellenpaar v0.22:

```text
K2_Bridge_Obligations_v0_en.tex
SHA-256 ce0109548114b44e26730370647c7ff1d9bbd93e5b0402f22bd58f0a45c70781

K2_Bridge_Obligations_v0_ger.tex
SHA-256 6d55947bf676159109e1f3aef4c7a3b0573ea81628d3ba8a0671ffbb87b6596d
```

Ein direkter, strikt lesender Auditauftrag an `independent-review-pass` wurde vor
jeder Modellverarbeitung durch das belegte Nutzungslimit abgewiesen
(Sitzung `a6716c6b-ba73-4410-a12b-831d22a365ac`, API-Status 429,
null Eingabe- und Ausgabetoken). Daher wird kein Review-Verdikt verbucht.
Die Graphargumente wurden unabhängig gegen leere, isolierte, getrennte,
baumförmige und zyklische Randfälle gelesen.

## 1. Importierte Blockdaten

Fixiere `E`, setze `Q=Q_tau(E)` und behalte die tatsächlichen nichtleeren
Zweigträger `O_q`, ihre Vereinigungen `O_B`, die gewichteten Orbitgrade

```text
r_B=sum_([g] in O_B)[K_g:Q]>=1                    (1)
```

sowie die unter Inklusion monotonen Ersttrennradien `Xi_B>=2` bei. Die
Blockkosten lauten

```text
F_E(B):=2r_B log(4r_B^2 sqrt(Xi_B)).               (2)
```

Der Überlappungsgraph `Gamma_E` besitzt Knotenmenge `Q` und die Kante

```text
q--q'  genau dann, wenn  O_q intersection O_q' nichtleer ist. (3)
```

Das importierte Partitionsminimum ist

```text
U_E^part:=min_P sum_(B in P)F_E(B),                (4)
```

mit Wert null für `Q=emptyset`.

## 2. Jeder Optimalblock ist induziert zusammenhängend

Sei `B` nichtleer und sei der induzierte Graph `Gamma_E[B]`
unzusammenhängend. Schreibe seine nichtleeren Zusammenhangskomponenten als

```text
B_1,...,B_k,  k>=2.                               (5)
```

Die Orbitmengen `O_(B_i)` sind paarweise disjunkt. Ein gemeinsamer Orbit
läge in `O_q` und `O_q'` für geeignete Knoten aus zwei verschiedenen
`B_i`; (3) gäbe dann eine Kante zwischen diesen induzierten Komponenten.
Folglich gilt exakt

```text
r_B=sum_i r_(B_i).                                (6)
```

Aus `B_i subset B` folgt `Xi_(B_i)<=Xi_B`. Wie in der
Komponenten-Vorgängernotiz ergibt die Entwicklung

```text
F_E(B)=2r_B log 4+4r_B log r_B+r_B log Xi_B       (7)
```

nach Kürzung des linearen Terms, Radiusmonotonie und strikter
Superadditivität von `r log r`

```text
F_E(B)>sum_i F_E(B_i).                             (8)
```

Jeder Partitionsblock mit unzusammenhängendem induziertem Graphen kann also
echt verbilligt werden. Damit besitzt jeder Minimierer ausschließlich
`Gamma_E`-zusammenhängende Blöcke, und sogar

```text
U_E^part
 =min_{P: jeder Block induziert zusammenhängend}
    sum_(B in P)F_E(B).                            (9)
```

Dies verschärft die bloße Aussage, dass kein Block zwei globale
Zusammenhangskomponenten kreuzt: Auch innerhalb einer globalen Komponente
sind unzusammenhängende Blöcke ausgeschlossen.

## 3. Obergrenze aus einem festen Spannwald

Ein Spannwald `T` von `Gamma_E` bedeutet hier: Auf derselben Knotenmenge wird
in jeder nichttrivialen Zusammenhangskomponente von `Gamma_E` ein Spannbaum
gewählt; isolierte Knoten bleiben einzelne Bäume. Für `Q=emptyset` gibt es
den leeren Spannwald.

Für `S subset E(T)` setze `P(T,S)` gleich der Knotenpartition in die
Zusammenhangskomponenten von `T-S`, und definiere

```text
U_E^T
 :=min_(S subset E(T))
    sum_(D in P(T,S))F_E(D).                       (10)
```

Jeder Block `D` aus `P(T,S)` ist in `T` und damit in `Gamma_E`
zusammenhängend. (9) liefert deshalb

```text
U_E^part<=U_E^T.                                  (11)
```

Die Wahl `S=emptyset` erzeugt genau die globalen Graphkomponenten; das
Schneiden aller Waldkanten erzeugt die Singletonpartition. Daher

```text
U_E^T<=min(U_E^cc,U_E^loc),                        (12)
```

wobei `U_E^cc=sum_C F_E(C)` und
`U_E^loc=sum_(q in Q)F_E({q})`. Somit liefert jeder beliebig gewählte
Spannwald eine mitgliedsweise Majorante, die automatisch mindestens beide
Extremwahlen zulässt. Eine Aussage über familienuniforme Güte folgt daraus
nicht.

## 4. Exakte Minimierung über Spannwälder

Sei `P` eine Partition mit ausschließlich induziert zusammenhängenden
Blöcken. Sie verfeinert automatisch die globalen Komponenten. Fixiere eine
solche Komponente `C`.

1. Wähle in jedem Block `B subset C` einen Spannbaum von `Gamma_E[B]`.
2. Kontrahiere jeden Block zu einem Knoten. Der entstehende Quotient ist
   verbunden, weil `Gamma_E[C]` verbunden ist. Schleifen werden verworfen;
   parallele Kanten stören die Wahl eines Spannbaums nicht.
3. Wähle einen Spannbaum des Quotienten und je Quotientenkante eine
   repräsentierende ursprüngliche Kante zwischen den betreffenden Blöcken.

Die Vereinigung der inneren Blockbäume und dieser Verbindungskanten ist
zusammenhängend und besitzt

```text
sum_B(|B|-1)+(|P|_C-1)=|C|-1                      (13)
```

Kanten. Sie ist daher ein Spannbaum von `Gamma_E[C]`. Nach dem Schnitt genau
der gewählten Kanten zwischen verschiedenen Blöcken entstehen exakt die
Blöcke von `P`. Komponentenweise vereinigt erhält man einen Spannwald `T`
und eine Schnittmenge `S` mit

```text
P=P(T,S).                                          (14)
```

Zusammen mit (9)--(11) folgt die exakte Darstellung

```text
U_E^part=min_(T Spannwald von Gamma_E) U_E^T.      (15)
```

## 5. Exakter Baumfall und Suchraumgröße

Ist `Gamma_E` selbst ein Wald, ist sein einziger Spannwald im obigen Sinn
`T=Gamma_E`. Jede zusammenhängende Partition entsteht dann durch das
Schneiden genau der Kanten zwischen verschiedenen Blöcken. Diese
Schnittmenge ist eindeutig: Eine innere Baumkante darf nicht fehlen, ohne
ihren Block zu zerlegen, und jede Kante zwischen zwei Blöcken muss fehlen.
Deshalb gilt

```text
U_E^part=U_E^(Gamma_E).                            (16)
```

Hat der Wald `n=|Q|` Knoten und `m` Zusammenhangskomponenten einschließlich
isolierter Knoten, besitzt er `n-m` Kanten. Die Abbildung

```text
S subset E(Gamma_E) -> P(Gamma_E,S)
```

ist injektiv und surjektiv auf die zusammenhängenden Partitionen. Der exakte
Suchraum hat daher

```text
2^(n-m)                                            (17)
```

Schnittwahlen. Für `Q=emptyset` gilt `n=m=0`, also genau die leere Wahl und
Wert null.

## 6. Fortschritt und Restpflicht

```text
beliebige Partitionen
 -> nur induziert zusammenhängende Optimalblöcke;

zusammenhängende Partitionen
 -> exakt Schnitte geeigneter Spannwälder;

jeder feste Spannwald
 -> explizite obere Majorante zwischen Partitionsminimum und beiden
    Extremmajoranten;

Wald-Inzidenz
 -> exakt 2^(|Q|-m) Schnittwahlen;

familienuniforme Grade und Ersttrennradien
 -> weiterhin offen.
```

Die Reduktion ist kombinatorisch exakt und kann eine endliche Suche
beschleunigen. Sie begrenzt weder die Graphgröße noch `r_B` oder `Xi_B` auf
der HCT-Familie und beweist daher kein Wachstumsgate.

## 7. Verdikt

```text
EVERY_OPTIMAL_BLOCK_INDUCES_A_CONNECTED_OVERLAP_SUBGRAPH;
PARTITION_MINIMUM_EQUALS_MINIMUM_OVER_SPANNING_FOREST_CUTS;
EVERY_FIXED_SPANNING_FOREST_GIVES_A_MEMBERWISE_UPPER_MAJORANT;
FOREST_CASE_HAS_EXACT_TWO_POWER_CUT_SEARCH;
UNIFORM_DEGREE_AND_SEPARATOR_GROWTH_OPEN;
ALPHA_BETA_AND_ABC_OPEN
```
