# K2: Hecke-Differenzidealnorm beseitigt den Blockrang-Höhenverlust

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-26 06:04 CEST
**Status:** BLOCKWEISE ZWEIGMASSE DURCH IDEALNORM OHNE r_B-log-r_B-TERM MAJORISIERT / GRH-BEDINGTES β-GATE AUF GESAMTEN AUSNAHMEORBITGRAD REDUZIERT
**Scope:** Standard-Frey--HCT-Familienvertrag, tatsächliche Ausnahmeorbitträger, block-sichere Away-Hecke-Differenzen und die bereits bewiesene gemeinsame GRH-Twist-Hülle.
**Claim-Grenze:** Rankin--Selberg-GRH wird vorausgesetzt, nicht bewiesen. Das benötigte Wachstum des gesamten Ausnahmeorbitgrads wird nicht bewiesen. Kein unbedingter α-, β-, FAQS-, JBOUND-, L3-, abc- oder RH-Beweis; kein Paper-Build, Upload, Release oder Registerbooking.

## 1. Ausgangspunkt

Fixiere `E in F_tau` und schreibe

```text
Q = Q_tau(E),
Mass_E = sum_(q in Q) b(E,q) log q,
L_E = log N_E.
```

Für einen nichtleeren Block `B subseteq Q` seien

```text
m_B = product_(q in B) q,
O_B = union_(q in B) O_br(E,q),
r_B = sum_([g] in O_B) [K_g:Q].
```

Die bisherige Charakteristikableitungsroute konstruiert ein einziges Hecke-Element, das die Frey-Einbettung von allen `r_B` nicht-freyschen Einbettungen trennt. Das dafür verwendete Gitter erzeugt den Höhenfaktor `r_B^2` und damit den Summanden `r_B log r_B`.

Für die benötigte q-Teilbarkeit ist ein gemeinsames primitives Element jedoch stärker als nötig. Es genügt, pro Koeffizientenkörper das von allen sicheren Hecke-Differenzen erzeugte Ideal zu betrachten.

## 2. Das block-sichere Hecke-Differenzideal

Für jeden Orbit `[g] in O_B` mit Koeffizientenkörper `K_g` und Ganzheitsring `O_(K_g)` definiere

```text
I_(g,B)
 := ( a_p(g)-a_p(f_E) :
      p prim, p does not divide N_E m_B ) O_(K_g).    (1)
```

Alle Erzeuger sind algebraische Ganzzahlen. Das Ideal ist von null verschieden.

**Begründung der Nichtnullheit.** Wähle eine Einbettung
`sigma:K_g -> C`. Die zugehörige cuspidale Darstellung ist vom rationalen Frey-System verschieden. Starke Multiplizität eins bleibt nach Entfernung der endlichen Primmenge über `N_E m_B` gültig. Daher existiert eine Primzahl `p` außerhalb dieser Menge mit

```text
sigma(a_p(g)) != a_p(f_E).
```

Dann ist das algebraische Element `a_p(g)-a_p(f_E)` selbst ungleich null, denn eine Körperinjektion kann kein von null verschiedenes Element auf null abbilden. Somit enthält (1) einen nichtnullen Erzeuger.

Das Ideal ist intrinsisch für den Orbit und den verbotenen Block. Es hängt nicht von einer Wahl ganzzahliger Linearkombinationskoeffizienten ab und besitzt daher nicht die Skalierungsfreiheit der früheren Resultantenmajoranten.

## 3. Jede tatsächliche Zweigprimstelle teilt das Ideal

Fixiere `q in B` und ein tatsächliches Zweigpaar `([g],lambda|q)`. Nach dem Familienvertrag gilt für jede Primzahl `p` mit `p` teilerfremd zu `N_E q`:

```text
a_p(g)-a_p(f_E) lies in lambda.                     (2)
```

Jeder Erzeuger von `I_(g,B)` vermeidet wegen `q in B` insbesondere `N_E q`. Daher liegen alle Erzeuger in `lambda` und

```text
I_(g,B) subseteq lambda,
v_lambda(I_(g,B)) >= 1.                             (3)
```

Mehrere passende Primstellen desselben Koeffizientenkörpers werden gleichzeitig erfasst.

Für ein von null verschiedenes Ideal `I subset O_(K_g)` sei

```text
N(I) = # (O_(K_g)/I)
```

seine absolute Idealnorm. Die eindeutige Primidealzerlegung im Dedekindring gibt

```text
v_q(N(I))
 = sum_(lambda|q) f_lambda v_lambda(I).             (4)
```

Insbesondere folgt aus (3)

```text
v_q(N(I_(g,B)))
 >= sum_(lambda|q, ([g],lambda) branch) f_lambda.   (5)
```

## 4. Ein positiver ganzzahliger Blockträger

Definiere

```text
D_B^id
 := product_([g] in O_B) N(I_(g,B))
 in Z_(>0).                                         (6)
```

Mit

```text
w_E(q)
 := sum_(([g],lambda|q) actual non-Frey branch) f_lambda
 >= b(E,q)-1
```

liefern (5) und die endliche Orbitmenge für jedes `q in B`

```text
v_q(D_B^id) >= w_E(q).                              (7)
```

Also gilt gleichzeitig

```text
product_(q in B) q^w_E(q) divides D_B^id.           (8)
```

Dies ist genau die zuvor über eine Charakteristikableitung gewonnene Blockteilbarkeit, nun aber ohne ein gemeinsames primitives Hecke-Element. Es wird keine Gleichheit mit dem intrinsischen Zweigdefekt behauptet; `D_B^id` darf zusätzliche Primfaktoren und höhere Bewertungen enthalten.

## 5. Idealnormhöhe ohne Blockrangfaktor

Für `[g] in O_B` wähle eine block-sichere Primzahl `p_(g,B)`, an der eine feste Einbettung von `g` vom Frey-System getrennt wird. Nach Definition des blockweisen Ersttrennradius kann dies mit

```text
p_(g,B) <= Xi_B                                    (9)
```

geschehen. Setze

```text
alpha_(g,B)
 = a_(p_(g,B))(g)-a_(p_(g,B))(f_E) != 0.
```

Da `alpha_(g,B)` ein Erzeuger des Ideals ist, gilt die Idealinklusion

```text
(alpha_(g,B)) subseteq I_(g,B).
```

Absolute Idealnormen kehren Inklusion um. Deshalb

```text
N(I_(g,B))
 <= |Norm_(K_g/Q)(alpha_(g,B))|.                   (10)
```

Delignes Gewicht-2-Schranke gibt für jede archimedische Einbettung

```text
|sigma(alpha_(g,B))|
 <= 4 sqrt(p_(g,B))
 <= 4 sqrt(Xi_B).
```

Folglich

```text
N(I_(g,B))
 <= [4 sqrt(Xi_B)]^[K_g:Q].                        (11)
```

Multiplikation über die Orbits liefert die entscheidende neue Hülle

```text
D_B^id
 <= [4 sqrt(Xi_B)]^r_B.                            (12)
```

Der frühere Faktor `r_B^2` ist vollständig verschwunden.

Wegen `b(E,q)>=2` gilt `b(E,q)<=2[b(E,q)-1]<=2w_E(q)`. Aus (8) und (12) folgt daher blockweise

```text
sum_(q in B) b(E,q) log q
 <= 2 log D_B^id
 <= 2 r_B log(4 sqrt(Xi_B)).                       (13)
```

## 6. Partitionsmajorante ohne nichtlineare Rangkosten

Für jede Partition `P` von `Q` summiert (13) zu

```text
Mass_E
 <= V_E^id(P)
 := 2 sum_(B in P) r_B log(4 sqrt(Xi_B))            (14)

 = 2(log 4) R_E(P)
   + sum_(B in P) r_B log Xi_B,
```

wobei

```text
R_E(P)
 = sum_(B in P) r_B
 = r_Q + Delta_E(P),
Delta_E(P) >= 0.                                   (15)
```

Damit entfallen sowohl `sum_B r_B log r_B` als auch das bisherige
`D_E(P)=sum_B r_B log(2+r_B)`-Gate. Hypergraphisches Schneiden kann nur noch den additiven Rang durch `Delta_E(P)` erhöhen; für das asymptotische Konditionalgate ist die Einblockpartition bereits optimal in dieser Achse.

## 7. Gemeinsamer Twist und neuer Selbstschluss

Die gemeinsame Twistnotiz beweist unter den dort präzisierten Rankin--Selberg-GRH-Hypothesen

```text
Xi_B
 <= C_1 [log(C_0 N_E m_B^2)]^2.                   (16)
```

Ferner folgt aus `b(E,q)>=2`

```text
log m_B
 <= Mass_E/2.                                      (17)
```

Daher gilt uniform

```text
log Xi_B
 <= C_2 [1+log(2+L_E+Mass_E)].                     (18)
```

Aus (14), (15) und (18) entsteht für jede Partition

```text
Mass_E
 <= C_3 R_E(P)
    [1+log(2+L_E+Mass_E)].                         (19)
```

Das bereits bewiesene elementare Inversionslemma gilt unverändert mit `R_E(P)` anstelle von `D_E(P)`:

```text
R_E(P_E) log(3+L_E)=o(L_E)
  implies
Mass_E=o(L_E).                                     (20)
```

## 8. Konditionaler β-Schluss nur aus dem Gesamtorbitgrad

Wähle die Einblockpartition `P={Q}`. Für sie gilt exakt

```text
R_E(P)=r_Q,
Delta_E(P)=0.                                      (21)
```

### Satz 1

Entlang einer Folge mit `N_E` gegen unendlich gelte

1. die relevante Rankin--Selberg-GRH für alle verschiedenen Frey-vs.-Vergleichspaare;
2. der gesamte tatsächliche Ausnahmeorbitgrad erfüllt
   ```text
   r_Q log(3+log N_E)=o(log N_E).                  (22)
   ```

Dann gilt

```text
Mass_E=o(log N_E),                                 (23)
```

also β entlang dieser Folge.

Da `r_Q<=d_E-1`, genügt gröber

```text
(d_E-1) log(3+log N_E)=o(log N_E).                 (24)
```

Weder (22) noch (24) wird für die HCT-Familie bewiesen. Für Folgen mit beschränktem `N_E` wird kein asymptotischer Schluss gebucht.

## 9. Verhältnis zu den bisherigen Partitionsgates

Die Notizen

- `K2_COMMON_TWIST_GRH_S_AVOIDANCE_BETA_GATE_V1_2026-08-26.md`;
- `K2_GRH_BALANCED_PARTITION_COMPONENT_RANK_BETA_GATE_V1_2026-08-26.md`

bleiben mathematisch korrekt, benutzen aber die stärkere als nötige Charakteristikableitungsmajorante. Ihr `D_E(P)`- beziehungsweise Komponentenrang-Gate ist durch (14) und Satz 1 als hinreichendes Konditionalgate echt verbessert.

Die Hypergraphformeln bleiben für exakte Blockrangbuchhaltung, numerische Optimierung und mögliche unbedingte Routen relevant. Für den jetzigen GRH-bedingten asymptotischen β-Schluss wird keine Kontrolle des maximalen Block- oder Komponentenrangs mehr benötigt.

Song Wangs unbedingte polynomielle S-effektive Multiplizität-eins-Hülle bleibt trotz der Idealnormverbesserung zu grob: Ihr `log Xi_B` enthält weiterhin einen positiven Term proportional zu `log N_E`. Die neue Note beweist daher keinen unbedingten β-Schluss.

## 10. Quellenbindung

- Standard-Frey--HCT-Familienvertrag:
  `K2_FREY_HCT_FAMILY_CONTRACT_ALPHA0_V1_2026-08-22.md`.
- Tatsächlicher lokaler Zweigträger und Normbewertung:
  `K2_Q_LOCAL_EXCEPTIONAL_SLICE_CHARACTERISTIC_DERIVATIVE_GATE_V1_2026-08-22.md`.
- Gemeinsamer Twist und GRH-effektive starke Multiplizität eins:
  `K2_COMMON_TWIST_GRH_S_AVOIDANCE_BETA_GATE_V1_2026-08-26.md`.
- Stacks Project, eindeutige Primidealzerlegung in Dedekindringen:
  https://stacks.math.columbia.edu/tag/034W
- Stacks Project, Normabbildungen:
  https://stacks.math.columbia.edu/tag/0BCX
- Peter Humphries und Jesse Thorner, *Zeros of Rankin--Selberg L-functions in families*, Abschnitt 2.2:
  https://arxiv.org/abs/2103.05634
- A. O. L. Atkin und W.-C. W. Li, *Twists of newforms and pseudo-eigenvalues of W-operators*:
  https://doi.org/10.1007/BF01390245

## 11. Verdikt

```text
BLOCK_SAFE_HECKE_DIFFERENCE_IDEALS_NONZERO;
EVERY_ACTUAL_BRANCH_PRIME_DIVIDES_ITS_ORBIT_DIFFERENCE_IDEAL;
IDEAL_NORM_COUNTS_ALL_BRANCH_RESIDUE_DEGREES;
IDEAL_NORM_HEIGHT_HAS_NO_R_B_LOG_R_B_LOSS;
GRH_PARTITION_MAJORANT_DEPENDS_ONLY_ON_ADDITIVE_BLOCK_RANK;
ONE_BLOCK_REDUCES_CONDITIONAL_BETA_TO_TOTAL_EXCEPTIONAL_ORBIT_DEGREE;
RANKIN_SELBURG_GRH_AND_TOTAL_ORBIT_DEGREE_GROWTH_OPEN;
UNCONDITIONAL_ALPHA_BETA_ABC_AND_RH_OPEN
```
