# K2: Exakte Hypergraph-Partitionskonnektivität als Reparatur der Hochkernbilanz

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-26
**Artefaktreparatur:** 2026-08-26 05:49 CEST
**Status:** RANGAUFSPALTUNG EXAKT POSITIV KOLLABIERT / RADIUS- UND UNIFORMITÄTSGATES OFFEN
**Scope:** Endliche Kombinatorik der Ausnahmeorbit-Träger im bestehenden Frey--HCT-Familienvertrag.
**Claim-Grenze:** Kein arithmetischer Realisierbarkeitssatz, keine familienuniforme Schranke für Trägergröße, Rang oder Ersttrennradius, kein α-, β-, FAQS-, JBOUND-, L3-, abc- oder RH-Beweis. Kein Build, Upload, Release oder Registerbooking.

Die erste Dateifassung enthielt durch Escape-Auswertung beschädigte Formeln und zehn eingebettete Steuerzeichen. Diese Fassung schreibt denselben bereits verifizierten Satz vollständig in robustem Reintext neu. Die mathematische Aussage, der Verifier und die Paperquellen werden dadurch nicht erweitert.

## 1. Ausgangslage

Das Review
`K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md`
hat drei Kurzschlüsse gesperrt:

1. Der isolierte Dreierkern kontrolliert nicht die vollständige alternierende Hochkernsumme.
2. Eine entfernte, aber nicht komponententrennende Kante erzeugt keine Rangaufspaltung.
3. Abstrakte Trägermodelle beweisen keine arithmetische Realisierbarkeit.

Die weiterhin gültige Inklusions--Exklusionsformel ist korrekt, aber für die Partitionsbilanz unnötig indirekt. Die folgende orbitweise Formel summiert alle Kernordnungen exakt und ohne Vorzeichenproblem.

## 2. Trägerhypergraph und Blocktrefferzahl

Fixiere `E` und setze

```text
Q = Q_tau(E),
O_Q = union_(q in Q) O_(E,q)^br.
```

Für jeden tatsächlichen nicht-freyschen Orbit `o in O_Q` definiere

```text
d_o = [K_o:Q] > 0,
S_o = {q in Q : o in O_(E,q)^br}.
```

Jedes `S_o` ist nichtleer. Für eine Partition `P` von `Q` sei

```text
kappa_P(S)
 = #{B in P : B intersection S is nonempty}.
```

Die Blockränge und der Gesamtrang sind

```text
r_B = sum_(o : S_o intersection B is nonempty) d_o,
r_Q = sum_(o in O_Q) d_o.
```

Zur Vermeidung einer projektinternen Notationskollision bezeichnet im Folgenden

```text
m_E^supp = max_o |S_o|
```

die maximale Orbitträgergröße. Das in der GRH-Twistnotiz verwendete `M_E` bezeichnet dagegen die gewichtete Ausnahmeprimmasse.

## 3. Exakte positive Kollapsformel

**Satz 1.** Für jede Partition `P` von `Q` gilt exakt

```text
sum_(B in P) r_B
 = r_Q + Delta_E(P),

Delta_E(P)
 = sum_(o in O_Q) d_o (kappa_P(S_o)-1).
```

Insbesondere ist `Delta_E(P) >= 0`.

**Beweis.** Ein fester Orbit `o` wird in genau denjenigen Blockrängen gezählt, deren Block seinen Träger `S_o` trifft, also genau `kappa_P(S_o)`-mal. Vertauschen der beiden endlichen Summen gibt

```text
sum_(B in P) r_B
 = sum_o d_o kappa_P(S_o).
```

Nach Abzug von `r_Q=sum_o d_o` folgt die Behauptung.

Damit ist die vollständige Rangaufspaltung ein gewichteter Hypergraphschnitt: Ein Orbit kostet genau seinen Grad mal die Zahl der zusätzlich getroffenen Partitionsblöcke.

## 4. Kollaps aller alternierenden Hochkerne

Für `A subseteq Q` setze

```text
w(A) = sum_(o : A subseteq S_o) d_o.
```

Definiere

```text
sigma_k^split(P)
 = sum_(A subseteq Q, |A|=k,
        A liegt in keinem einzelnen Block von P) w(A).
```

Dann gilt exakt

```text
Delta_E(P)
 = sum_(k>=2) (-1)^k sigma_k^split(P).
```

Zum orbitweisen Beweis schreibe `m=|S_o|` und
`m_j=|S_o intersection B_j|>0` für die `kappa` getroffenen Blöcke.
Der Beitrag dieses Orbits zur rechten Seite ist

```text
d_o sum_(k>=2) (-1)^k
    [binom(m,k) - sum_(j=1)^kappa binom(m_j,k)].
```

Die elementare Identität

```text
sum_(k>=2) (-1)^k binom(n,k) = n-1   für n>=1
```

reduziert den Beitrag auf

```text
d_o [(m-1) - sum_j(m_j-1)]
 = d_o (kappa-1).
```

Summation über `o` ergibt die Formel.

Folglich dürfen einzelne Hochkernordnungen nicht isoliert interpretiert werden. Ihre vollständige alternierende Summe ist dennoch immer nichtnegativ, weil sie exakt `Delta_E(P)` ist. Ein Orbit auf drei Singleton-Blöcken trägt `2d_o`, nicht `3d_o`. Bleibt ein Dreieck nach Entfernung einer redundanten Kante in einem Block, ist sein Beitrag null.

## 5. Exakte orbitweise Baumdarstellung

Für jeden Orbit `o` sei `Trees(S_o)` die Menge aller Spannbäume auf dem vollständigen Graphen mit Knotenmenge `S_o`. Für `T in Trees(S_o)` bezeichne `delta_P(T)` die Baumkanten mit Endpunkten in verschiedenen Partitionsblöcken. Dann

```text
kappa_P(S_o)-1
 = min_(T in Trees(S_o)) |delta_P(T)|.
```

Nach Kontraktion der getroffenen Blöcke benötigt jeder Baum mindestens `kappa-1` Kreuzkanten. Gleichheit entsteht, indem man innerhalb jedes nichtleeren Schnitts `S_o intersection B` einen Baum wählt und die `kappa` Teilbäume mit `kappa-1` Kanten verbindet.

Daher gilt

```text
Delta_E(P)
 = min_((T_o)_o) sum_o d_o |delta_P(T_o)|.
```

Dies ist eine orbitweise adaptive Baumdarstellung. Sie ist nicht mit der Wahl eines einzigen festen Spannwalds des paarweisen Überlappungsgraphen zu verwechseln.

## 6. Scharfe elementare Schranken

Aus der positiven Formel folgt unmittelbar

```text
0 <= Delta_E(P) <= (m_E^supp-1) r_Q,
Delta_E(P) <= (|P|-1) r_Q.
```

Die erste Schranke ist beim einzelnen Orbit mit Trägergröße `m_E^supp` und der Singleton-Partition scharf.

Für `m_E^supp<=2` reduziert sich `Delta_E(P)` exakt auf die Summe der Gewichte jener Zweipunkt-Orbits, deren Knoten in verschiedenen Blöcken liegen. Das ist eine Partitionsschnittformel, keine Formel über beliebig entfernte Graphkanten.

Diese Schranken reparieren nur die additive Blockrangsumme. Aus `m_E^supp` allein folgt keine Kontrolle der nichtlinearen Kosten

```text
U_E(P)
 = 2 sum_(B in P) r_B log(4 r_B^2 sqrt(Xi_B)),
```

weil Blockverteilung und Ersttrennradien `Xi_B` zusätzlich eingehen.

## 7. Endlicher unabhängiger Verifier

Der Verifier
`_scripts/verify_k2_hypergraph_partition_connectivity.py`
prüft für `1<=|Q|<=5` alle Mengenpartitionen, jeden nichtleeren Einzelträger, einen vollständigen gewichteten Trägerkorpus, die direkte Rangformel, die Inklusions--Exklusionsformel, die orbitweise Baumminimumformel und beide Schranken.

Die belegten Zählwerte sind

```text
partition identities                  1954 PASS
block inclusion-exclusion identities  5518 PASS
per-orbit tree minima                 3758 PASS
bounds                                3908 PASS
adversarial shortcut mutations           3/3 rejected
```

Verifier-SHA-256:

```text
16767b1ea02df5dbead5cfe4261c68b3415a7527b1b08bc82c2a74a9a0eac7ff
```

Maschinenlesbarer Ergebnisbeleg:

```text
_results/k2_hypergraph_partition_connectivity_verify_2026-08-26.json
SHA-256 9c971c9b1ad50c576b7266fec47abce4a6850f7c073f7e381254c56a43c87143
```

## 8. Wissenschaftliche Konsequenz und Restgate

Die reine Hochkernbuchhaltung ist ohne Wald-, K4-Freiheits- oder Multiplizitätsannahme geschlossen. Für die aussichtsreichste Fortsetzung bleiben zwei arithmetische Datenachsen:

1. familienuniforme Kontrolle der tatsächlichen Orbitträger beziehungsweise ihrer Blocktreffer;
2. familienuniforme Kontrolle der blockweisen Ersttrennradien.

Erst eine gemeinsame Schranke für beide Achsen kontrolliert die nichtlineare Majorante und kann β beeinflussen. Die Notiz beweist weder diese Schranke noch die Realisierbarkeit abstrakter Extremträger.

## 9. Verdikt

```text
HYPERGRAPH_PARTITION_RANK_IDENTITY_PROVED;
ALL_HIGH_CORE_ORDERS_COLLAPSE_TO_NONNEGATIVE_ORBIT_CONNECTIVITY;
PER_ORBIT_ADAPTIVE_TREE_REPRESENTATION_PROVED;
RANK_SPLIT_BOUNDS_SHARP;
CONTROL_CHARACTER_CORRUPTION_REMOVED;
ARITHMETIC_SUPPORT_AND_SEPARATOR_RADIUS_UNIFORMITY_OPEN;
ALPHA_BETA_FAQS_JBOUND_L3_ABC_RH_OPEN
```
