# K2: H1--H4 trennen lokale Zweigzahl nicht vom globalen Orbitgrad

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-26 06:34 CEST
**Status:** ABSTRAKTE UNABHÄNGIGKEITSBARRIERE BEWIESEN / DIREKTE KONGRUENZMODUL-ROUTE ALS NÄCHSTES GATE ISOLIERT
**Scope:** Der ringtheoretische H1--H4-Kern der Frey--HCT-Zweigzerlegung und die Gradkosten in der Idealnormmajorante.
**Claim-Grenze:** Die Konstruktion ist ein abstraktes Ordnungsmodell, keine tatsächlich aus Neuformen stammende Hecke-Algebra. Sie widerlegt weder eine modulare Gradschranke noch β oder abc. Kein unbedingter oder GRH-bedingter β-Schluss; kein Paper-Build, Upload, Release oder Registerbooking.

## 1. Ausgangsfrage

Die Idealnormnotiz

```text
K2_HECKE_DIFFERENCE_IDEAL_NORM_GRH_BETA_GATE_V1_2026-08-26.md
```

beweist für einen Block `B`

```text
sum_(q in B) b(E,q) log q
 <= 2 sum_([g] in O_B) log N(I_(g,B))
 <= 2 r_B log(4 sqrt(Xi_B)),                         (1)
```

mit

```text
r_B=sum_([g] in O_B)[K_g:Q].                         (2)
```

Die `q`-adische Untergrenze für `N(I_(g,B))` zählt dagegen nur die
tatsächlich über dem festen maximalen Ideal liegenden Primstellen mit ihren
lokalen Restgraden. Es liegt daher nahe, in der archimedischen Obergrenze den
globalen Grad `[K_g:Q]` durch diese lokale Zweigmasse zu ersetzen.

Die folgende Konstruktion zeigt scharf, was aus H1--H4 allein möglich ist:
Selbst bei festem `q=5`, exakt einem nicht-freyschen lokalen Zweig und
Restgrad eins kann der globale Koeffizientenkörpergrad beliebig groß sein.

## 2. Satz: lokale Daten und globaler Grad sind unter H1--H4 unabhängig

### Satz 1

Für jedes `k>=1` gibt es eine endliche torsionsfreie kommutative
`Z`-Algebra `A_k`, zwei generische Faktoren `Q` und `K_k`, ein maximales
Ideal `m_k` über `5` und zwei vollständige residual gleiche Charaktere, so
dass

```text
A_k tensor Q = Q x K_k,
[K_k:Q]=2^k,                                        (3)

completion((A_k)_(m_k))[1/5]
  = Q_5 x (K_k)_(lambda_k)
  = Q_5 x Q_5.                                     (4)
```

Damit besitzt der lokale Faktor genau

```text
b_k=2,
w_k=1,
f_(lambda_k)=1,                                    (5)
```

während der Grad des einzigen nicht-rationalen globalen Faktors gleich
`2^k` ist. Insbesondere gibt es unter dem ringtheoretischen Inhalt von
H1--H4 keine Schranke

```text
[K_g:Q] <= F(q,b,w)                                 (6)
```

für eine feste Funktion `F`, selbst wenn `q=5`, `b=2` und `w=1` festgehalten
werden.

## 3. Konstruktion des Koeffizientenkörpers

Wähle nach Dirichlets Satz paarweise verschiedene Primzahlen

```text
ell_1,...,ell_k = 1 (mod 20)
```

und setze

```text
K_k=Q(sqrt(ell_1),...,sqrt(ell_k)).                 (7)
```

Die Quadratklassen der `ell_i` sind unabhängig: Ein nichtleeres Produkt
verschiedener `ell_i` besitzt jede beteiligte Primzahl mit ungerader
Bewertung und ist daher kein Quadrat in `Q`. Folglich

```text
[K_k:Q]=2^k.                                        (8)
```

Alle `ell_i` sind positiv, also ist `K_k` total reell. Ferner ist `5` in
jedem quadratischen Faktor unverzweigt und zerfällt, denn
`ell_i=1 (mod 5)` ist ein Quadrat modulo `5`. Der Frobenius von `5` ist
daher in jedem Faktor und somit im gesamten multiquadratischen Galoiskörper
trivial. Also zerfällt `5` vollständig in `K_k`. Wähle eine Primstelle
`lambda_k|5`; dann gilt

```text
O_(K_k)/lambda_k = F_5,
(K_k)_(lambda_k) = Q_5.                            (9)
```

## 4. Faserproduktordnung

Verwende die beiden surjektiven Reduktionsabbildungen

```text
Z -> F_5,
O_(K_k) -> O_(K_k)/lambda_k = F_5
```

und definiere das Faserprodukt

```text
A_k
 := Z x_(F_5) O_(K_k)
  = {(n,x) in Z x O_(K_k) : n mod 5 = x mod lambda_k}.  (10)
```

Die Differenzabbildung liefert eine exakte Folge additiver Gruppen

```text
0 -> A_k -> Z x O_(K_k) -> F_5 -> 0.              (11)
```

Somit hat `A_k` Index `5` in `Z x O_(K_k)`. Insbesondere ist `A_k` endlich,
torsionsfrei und daher frei über `Z`; außerdem gibt das Invertieren von `5`

```text
A_k tensor Q = Q x K_k.                            (12)
```

Dies ist genau der ringtheoretische Inhalt von H1--H2: eine endliche
torsionsfreie Order mit reduzierter, in zwei Zahlkörperfaktoren getrennter
generischer Faser.

Die beiden Projektionen seien

```text
theta_0:A_k -> Z,
theta_k:A_k -> O_(K_k).                            (13)
```

Nach Definition von `A_k` stimmen ihre Reduktionen modulo `5` und
`lambda_k` auf jedem Element der Algebra überein. Ihr gemeinsamer Kern ist

```text
m_k=theta_0^(-1)(5Z)=theta_k^(-1)(lambda_k),        (14)
```

ein maximales Ideal mit Restkörper `F_5`. Damit stimmen die vollständigen
residualen Charaktere auf jeder beliebigen endlichen Erzeugermenge von
`A_k` überein; dies realisiert den ringtheoretischen H3--H4-Kern.

## 5. Exakt zwei Zweige über dem gewählten maximalen Ideal

Setze

```text
B_k=Z x O_(K_k).
```

Die endliche Erweiterung `A_k subset B_k` hat über `m_k` genau zwei
Primideale:

1. den rationalen Faktor über `(5)`;
2. den ausgewählten `K_k`-Faktor über `lambda_k`.

Keine andere Primstelle `lambda'|5` kontrahiert auf `m_k`. Für
`lambda'!=lambda_k` liefert der chinesische Restsatz ein `x in O_(K_k)` mit

```text
x=1 (mod lambda_k),
x=0 (mod lambda').                                 (15)
```

Dann liegt `(1,x)` in `A_k`; sein `K_k`-Wert liegt in `lambda'`, sein
rationaler Wert aber nicht in `(5)`. Die beiden Kontraktionen sind also
verschieden.

Da der Kokern in (11) von `5` getötet wird, wird `A_k subset B_k` nach
Vervollständigung bei `m_k` und Invertieren von `5` zum Isomorphismus. Die
Produktzerlegung endlicher Vervollständigungen gibt deshalb

```text
completion((A_k)_(m_k))[1/5]
 = Q_5 x (K_k)_(lambda_k)
 = Q_5 x Q_5.                                     (16)
```

Der erste Faktor ist der rationale Referenzzweig, der zweite der einzige
nicht-rationale lokale Zweig. Daher gelten (5), während (8) beliebig wächst.
Satz 1 ist bewiesen.

## 6. Konsequenz für die Idealnormroute

Die Konstruktion ist kein Gegenbeispiel zu einer zusätzlichen modularen
Strukturtheorie. Sie beweist jedoch eine echte logische Trennung:

```text
lokale Zweigzahl + lokale Restgrade + H1--H4
  does not imply
Kontrolle des globalen Koeffizientenkörpergrads.   (17)
```

In der Idealnormabschätzung erfüllen die beiden Seiten verschiedene
Aufgaben:

- `v_q(N(I))=sum_(lambda|q) f_lambda v_lambda(I)` zählt nur die tatsächlichen
  `q`-adischen Primstellen;
- `|Norm_(K/Q)(alpha)|=product_sigma |sigma(alpha)|` multipliziert über alle
  archimedischen Einbettungen des globalen Feldes.

Aus der ersten Identität folgt ohne weitere Arithmetik keine Verkürzung des
zweiten Produkts. Deshalb darf in (1) der Exponent `[K_g:Q]` nicht allein
aufgrund von H1--H4 oder α0 durch `sum f_lambda` ersetzt werden.

Dies ist ausdrücklich keine Unmöglichkeitsaussage für die tatsächlichen
Neuformfelder. Ein solcher Ersatz müsste einen neuen modularen Satz benutzen,
der die nicht ausgewählten Konjugierten oder unmittelbar die Größe des
Hecke-Differenzideals kontrolliert.

## 7. Die nun aussichtsreichere direkte Route

Die Gradroute lässt sich ohne falsche lokale Ersetzung umgehen, wenn die
Idealnorm selbst kontrolliert wird. Für den Einblock `Q=Q_tau(E)` genügt
bereits das exakt typisierte Gate

```text
(CID)
sum_([g] in O_Q) log N(I_(g,Q)) = o(log N_E).       (18)
```

Denn die schon bewiesene Teilbarkeit liefert unmittelbar

```text
Mass_E
 <= 2 sum_([g] in O_Q) log N(I_(g,Q))
 = o(log N_E).                                     (19)
```

`(CID)` ist hier nur als neues hinreichendes Gate isoliert, nicht bewiesen.
Sein Vorteil gegenüber dem Gradgate ist konzeptionell: Es fragt nach dem
tatsächlichen Kongruenzideal statt nach allen archimedischen Einbettungen
eines möglicherweise großen Feldes.

Berger--Klosin--Kramer beweisen in einem allgemeinen automorphen Rahmen eine
Beziehung zwischen der Ordnung eines Kongruenzmoduls und der Summe lokaler
Kongruenztiefen; im prinzipalen Fall wird daraus eine exakte Gleichheit. Für
die Frey--HCT-Zelle wäre daher als nächster theorem-level Schritt zu prüfen:

1. Identifikation von `product_g I_(g,Q)` mit einem Referenzform-
   Kongruenzmodul oder einer kontrollierten Fitting-Ideal-Variante;
2. Richtung der daraus folgenden Bewertungsungleichung im nicht-prinzipalen
   Fall;
3. eine familienuniforme **obere** Schranke `o(log N_E)` für dessen Ordnung.

Ohne Punkt 3 liefert die Kongruenzmodultechnik nur eine Umparametrisierung,
keinen β-Schluss. Insbesondere wird aus einer bekannten unteren Schranke auf
Kongruenztiefen keine brauchbare obere Massenmajorante.

## 8. Quellenbindung

- Standard-Frey--HCT-Vertrag und H1--H4:
  `K2_FREY_HCT_FAMILY_CONTRACT_ALPHA0_V1_2026-08-22.md`;
- lokale Zweigzerlegung:
  `K2_ALPHA0_GENERIC_BRANCH_DECOMPOSITION_V1_2026-08-22.md`;
- Idealnormmajorante:
  `K2_HECKE_DIFFERENCE_IDEAL_NORM_GRH_BETA_GATE_V1_2026-08-26.md`;
- Stacks Project, Faserprodukte von Ringen, Tag `08KG`:
  https://stacks.math.columbia.edu/tag/08KG
- Stacks Project, Produktzerlegung bei Vervollständigung endlicher
  Ringabbildungen, Tag `0BNH`, Lemma 10.97.8:
  https://stacks.math.columbia.edu/tag/0BNH
- Tobias Berger, Krzysztof Klosin und Kenneth Kramer,
  *On higher congruences between automorphic forms*:
  https://arxiv.org/abs/1302.2381

## 9. Verdikt

```text
ABSTRACT_H1_H4_MODEL_WITH_Q_FIXED_AT_5_CONSTRUCTED;
ONE_EXCEPTIONAL_LOCAL_BRANCH_OF_RESIDUE_DEGREE_ONE_COEXISTS_WITH_UNBOUNDED_GLOBAL_ORBIT_DEGREE;
LOCAL_BRANCH_STATISTICS_DO_NOT_CONTROL_GLOBAL_COEFFICIENT_DEGREE;
DEGREE_EXPONENT_IN_THE_CURRENT_ARCHIMEDEAN_NORM_BOUND_CANNOT_BE_REPLACED_FROM_H1_H4_ALONE;
DIRECT_CONGRUENCE_IDEAL_NORM_GATE_CID_IS_SUFFICIENT_BUT_OPEN;
ACTUAL_MODULAR_DEGREE_BOUNDS_ALPHA_BETA_ABC_AND_RH_REMAIN_OPEN
```
