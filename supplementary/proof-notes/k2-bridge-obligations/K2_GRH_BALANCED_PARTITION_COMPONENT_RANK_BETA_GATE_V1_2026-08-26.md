# K2: GRH-bedingtes Balance- und Komponentenrang-Gate für β

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-26 05:51 CEST
**Status:** ABSTRAKTES PARTITIONSGATE AUF SCHNITTDUPLIKATION UND MAXIMALEN BLOCKRANG REDUZIERT / KOMPONENTENKOROLLAR BEWIESEN
**Scope:** Standard-Frey--HCT-Familienvertrag, importierte Rankin--Selberg-GRH-Twist-Hülle und exakte Hypergraph-Partitionsidentität.
**Claim-Grenze:** Rankin--Selberg-GRH wird vorausgesetzt, nicht bewiesen. Die benötigten arithmetischen Rangwachstumsschranken werden nicht bewiesen. Kein unbedingter β-, α-, FAQS-, JBOUND-, L3-, abc- oder RH-Beweis; kein Paper-Build, Upload, Release oder Registerbooking.

## 1. Importierte Sätze und kollisionsfreie Notation

Fixiere `E` im Standard-Frey--HCT-Familienvertrag und setze

```text
L_E = log N_E,
Mass_E = sum_(q in Q_tau(E)) b(E,q) log q.
```

Die Notiz
`K2_COMMON_TWIST_GRH_S_AVOIDANCE_BETA_GATE_V1_2026-08-26.md`
beweist unter den dort präzisierten Rankin--Selberg-GRH-Hypothesen für jede Partition `P` von `Q_tau(E)` eine uniforme Selbsthülle

```text
Mass_E
 <= C_3 D_E(P) [1+log(2+L_E+Mass_E)],              (1)

D_E(P)
 := sum_(B in P) r_B log(2+r_B).                    (2)
```

Ihr elementares Selbstschlusslemma zeigt

```text
D_E(P_E) log(3+L_E)=o(L_E)
  implies
Mass_E=o(L_E).                                     (3)
```

Die reparierte Hypergraphnotiz
`K2_HYPERGRAPH_PARTITION_CONNECTIVITY_EXACT_REPAIR_V1_2026-08-26.md`
liefert gleichzeitig

```text
R_E(P)
 := sum_(B in P) r_B
  = r_Q + Delta_E(P),                              (4)

Delta_E(P)
 = sum_o d_o (kappa_P(S_o)-1) >= 0.                (5)
```

Hier bezeichnet `Mass_E` stets die Ausnahmeprimmasse. Die maximale Orbitträgergröße wird nur als `m_E^supp` bezeichnet; damit wird die frühere projektinterne Doppelbelegung von `M_E` vermieden.

## 2. Balanceparameter einer Partition

Für `Q_tau(E)` nichtleer definiere

```text
rho_E(P) = max_(B in P) r_B,                        (6)

G_E^bal(P)
 = [r_Q+Delta_E(P)] log(2+rho_E(P)).                (7)
```

Für die leere Ausnahmemenge seien alle Größen null. Der Parameter `rho_E(P)` misst den größten Blockrang. `Delta_E(P)` misst exakt die durch den Hypergraphschnitt duplizierte Orbitmasse. Beide Größen reagieren gegenläufig auf Verfeinerung: Kleinere Blöcke können `rho_E(P)` senken, aber Orbitträger über mehrere Blöcke erhöhen `Delta_E(P)`.

### Lemma 1: elementare Balancehülle

Für jede Partition gilt

```text
D_E(P)
 <= G_E^bal(P).                                    (8)
```

**Beweis.** Für jeden Block ist `r_B<=rho_E(P)`. Daher

```text
D_E(P)
 = sum_B r_B log(2+r_B)
 <= log(2+rho_E(P)) sum_B r_B.
```

Mit (4) ist die rechte Seite genau (7).

Zusätzlich gilt bei nichtleerer Ausnahmemenge

```text
(log 3)[r_Q+Delta_E(P)]
 <= D_E(P)
 <= G_E^bal(P).                                    (9)
```

Die linke Ungleichung folgt aus `r_B>=1`. Bei uniform beschränktem Blockrang ist `D_E(P)` deshalb bis auf feste Konstanten genau die additive Rangsumme einschließlich Schnittduplikation.

## 3. GRH-bedingter Balance-Schluss

### Satz 2

Es gelte die in der gemeinsamen Twistnotiz festgehaltene Rankin--Selberg-GRH für alle relevanten verschiedenen Frey-vs.-Vergleichspaare. Entlang einer Folge mit `N_E` gegen unendlich existieren Partitionen `P_E` mit

```text
[r_Q+Delta_E(P_E)]
 log(2+rho_E(P_E))
 log(3+log N_E)
 = o(log N_E).                                    (10)
```

Dann gilt

```text
Mass_E=o(log N_E),                                 (11)
```

also β entlang dieser Folge.

**Beweis.** Nach Lemma 1 impliziert (10)

```text
D_E(P_E) log(3+L_E)=o(L_E).
```

Der importierte Selbstschluss (3) liefert (11).

Satz 2 ersetzt das abstrakte `D_E`-Gate nicht durch eine automatisch erfüllte Schranke. Er zerlegt es aber in zwei getrennt angreifbare arithmetisch-hypergraphische Größen:

1. den maximalen tatsächlichen Blockrang `rho_E(P_E)`;
2. die exakt positive Schnittduplikation `Delta_E(P_E)`.

## 4. Zusammenhangskomponenten ohne Schnittduplikation

Sei `Gamma_E` der Ausnahmeorbit-Überlappungsgraph auf `Q_tau(E)`:

```text
q -- q'
 genau dann, wenn O_(E,q)^br intersection O_(E,q')^br
 nichtleer ist.
```

Seien `C` seine Zusammenhangskomponenten und setze

```text
rho_E^cc = max_C r_C.                              (12)
```

Jeder Orbitträger `S_o` liegt vollständig in genau einer Komponente. Enthielte er zwei Knoten verschiedener Komponenten, erzeugte der gemeinsame Orbit bereits eine Kante zwischen ihnen. Für die Komponentenpartition `P_E^cc` gilt deshalb

```text
kappa_(P_E^cc)(S_o)=1 für jedes o,
Delta_E(P_E^cc)=0,
sum_C r_C=r_Q.                                     (13)
```

Aus Lemma 1 folgt die explizite Komponentenhülle

```text
D_E(P_E^cc)
 <= r_Q log(2+rho_E^cc).                           (14)
```

### Korollar 3: Komponentenrang-Gate

Unter derselben Rankin--Selberg-GRH impliziert

```text
r_Q log(2+rho_E^cc)
    log(3+log N_E)
 = o(log N_E)                                      (15)
```

die Vermutung β.

Dieses Gate ist besonders transparent:

- Sind die Zusammenhangskomponentenränge uniform beschränkt, genügt
  `r_Q log(3+log N_E)=o(log N_E)`.
- Viele orbitdisjunkte Komponenten verursachen keine Rangduplikation.
- Große verbundene Komponenten bleiben ein echter arithmetischer Engpass; ihre Kleinheit folgt nicht aus der bloßen Hypergraphidentität.

## 5. Grobes dimensionsgebundenes Korollar

Die Einblockpartition hat

```text
Delta_E=0,
rho_E=r_Q.
```

Da der tatsächliche nicht-freysche Ausnahmeorbitträger in der Same-Level-Zelle liegt, gilt `r_Q<=d_E-1`. Somit folgt aus Satz 2 das einfach prüfbare, aber gröbere Korollar:

### Korollar 4

Unter der relevanten Rankin--Selberg-GRH genügt

```text
(d_E-1) log(2+d_E)
        log(3+log N_E)
 = o(log N_E)                                      (16)
```

für β.

Korollar 4 beweist keine solche Dimensionshülle für die HCT-Familie. Es zeigt nur, dass die neue GRH-S-Vermeidung das zuvor getrennte Radiusgate durch einen einzelnen iterierten Logarithmus ersetzt. Korollar 3 ist stärker, sobald die größten Überlappungskomponenten deutlich kleineren Rang als die volle Zelle haben.

## 6. Verhältnis zu den früheren Gates

Vor der gemeinsamen Twistnotiz zerfiel die partitionsoptimierte Majorante in

```text
PDIM: sum_B r_B log(2+r_B)=o(log N_E),
PRAD: sum_B r_B log Xi_B=o(log N_E).
```

Die GRH-Twist-Hülle kontrolliert `Xi_B` dynamisch trotz der im Block verbotenen Primzahlen. Nach dem Selbstschluss bleiben nicht zwei unabhängige Gates, sondern die verstärkte Rangbedingung

```text
D_E(P_E) log(3+log N_E)=o(log N_E).
```

Satz 2 und Korollar 3 übersetzen diese Bedingung jetzt in Schnittduplikation und maximalen Block- beziehungsweise Komponentenrang. Weder die Rankin--Selberg-GRH noch das resultierende Rangwachstum wird hier bewiesen.

## 7. Quellenbindung

- Lokale GRH-Twistnotiz:
  `K2_COMMON_TWIST_GRH_S_AVOIDANCE_BETA_GATE_V1_2026-08-26.md`.
- Reparierte Hypergraphnotiz:
  `K2_HYPERGRAPH_PARTITION_CONNECTIVITY_EXACT_REPAIR_V1_2026-08-26.md`.
- Peter Humphries und Jesse Thorner, *Zeros of Rankin--Selberg L-functions in families*, Abschnitt 2.2:
  https://arxiv.org/abs/2103.05634
- A. O. L. Atkin und W.-C. W. Li, *Twists of newforms and pseudo-eigenvalues of W-operators*:
  https://doi.org/10.1007/BF01390245

## 8. Verdikt

```text
PARTITION_DIMENSION_GATE_FACTORED_INTO_CUT_DUPLICATION_AND_MAX_BLOCK_RANK;
EXACT_HYPERGRAPH_DELTA_USED_WITHOUT_PAIRWISE_OVERCOUNT;
OVERLAP_COMPONENT_PARTITION_HAS_ZERO_DUPLICATION;
GRH_COMPONENT_RANK_GATE_IMPLIES_BETA;
COARSE_CELL_DIMENSION_COROLLARY_PROVED;
RANKIN_SELBURG_GRH_AND_ARITHMETIC_RANK_GROWTH_OPEN;
UNCONDITIONAL_ALPHA_BETA_ABC_AND_RH_OPEN
```
