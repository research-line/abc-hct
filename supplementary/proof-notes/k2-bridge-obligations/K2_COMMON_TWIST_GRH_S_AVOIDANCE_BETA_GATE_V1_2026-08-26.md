# K2: Gemeinsamer Charaktertwist, GRH-S-Vermeidung und konditionales β-Gate

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS [P11, 2026-09-06]:** 1 neuer Nachtrag (K-509), Stufe PRÄZISIERT; frühere Hinweise bleiben historisch erhalten.

**Datum:** 2026-08-26 05:25 CEST
**Status:** GRH-BEDINGTE S-EFFEKTIVE POLYLOGARITHMISCHE ERSTTRENNERHÜLLE BEWIESEN / β AUF EIN VERSTÄRKTES PARTITIONSGATE REDUZIERT
**Scope:** Frey-vs.-Vergleichspaare im festgelegten Gewicht-2-Same-Level-Block des Standard-Frey--HCT-Familienvertrags.
**Claim-Grenze:** Rankin--Selberg-GRH wird vorausgesetzt, nicht bewiesen. Das arithmetische Partitionsgate wird nicht bewiesen. Kein unbedingter α-, β-, FAQS-, JBOUND-, L3-, abc- oder RH-Beweis; kein Paper-Build, Upload, Release oder Registerbooking.

## 1. Ausgangspunkt

Für `E in F_tau` und einen Block `B subseteq Q_tau(E)` schreibe

```text
m_B = product_(q in B) q,
M_E = sum_(q in Q_tau(E)) b(E,q) log q.
```

Nach dem Familienvertrag gilt für jedes `q in Q_tau(E)`:

```text
q >= 5,  q does not divide N_E,  b(E,q) >= 2.      (1)
```

Die bisherige Song-Wang-Hülle vermeidet `B` unbedingt, ist aber polynomial im analytischen Leiter. Die Goldfeld--Hoffstein-Hülle ist unter RH polylogarithmisch, ihr gedruckter Beweis beginnt jedoch mit einer Quadratfreiheitsannahme und liefert nicht unmittelbar die benötigte dynamische `B`-Vermeidung. Der folgende Weg benutzt deshalb nicht Goldfeld--Hoffsteins explizite Konstante, sondern die allgemeine GRH-effektive starke Multiplizität eins an **unramifizierten** Primstellen.

Humphries--Thorner, Abschnitt 2.2, halten unter Verweis auf Iwaniec--Kowalski, Proposition 5.22, fest: Für zwei cuspidale Darstellungen von `GL_n` mit analytischem Leiter höchstens `Q`, Rankin--Selberg-GRH und Temperiertheit an den Primstellen ihrer Leiter genügt die Übereinstimmung aller unramifizierten lokalen Komponenten bis

```text
Y = (log Q)^2                                             (2)
```

bis auf eine nur von `n` und dem Grundkörper abhängige Konstante, um Gleichheit der Darstellungen zu erzwingen. Kontrapositiv existiert für zwei verschiedene Darstellungen eine unramifizierte trennende Primstelle

```text
p <= C_MO (log Q)^2.                                     (3)
```

Im vorliegenden Fall sind `n=2`, der Grundkörper `Q` und das archimedische Gewicht fest. Daher ist `C_MO` familien-, block- und paarunabhängig. Es wird hier keine numerische Größe für `C_MO` gebucht.

## 2. Ein gemeinsamer primitiver Twist ramifiziert genau den verbotenen Block

Für jedes `q in B` wähle einen nichttrivialen Dirichlet-Charakter `chi_q` modulo `q`. Da `q` prim ist, ist `chi_q` primitiv vom Leiter `q`. Das chinesische Restklassentheorem liefert den primitiven Produktcharakter

```text
chi_B = product_(q in B) chi_q,
cond(chi_B) = m_B.                                      (4)
```

Für `B=emptyset` sei `chi_B` der triviale Charakter vom Leiter `1`. Wegen (1) gilt

```text
gcd(m_B,N_E)=1.                                         (5)
```

Seien `f` und `g` zwei verschiedene normalisierte Gewicht-2-Neuformen aus der festgelegten Same-Level-Zelle des Levels `N_E`. Die klassische Twist-Theorie von Atkin--Li, äquivalent zur lokalen Leiterrechnung für `GL_2`, gibt unter (5):

```text
f_B = f tensor chi_B,
g_B = g tensor chi_B
```

sind normalisierte Gewicht-2-Neuformen mit gemeinsamem Zentralcharakter und arithmetischem Leiter

```text
q(f_B)=q(g_B)=N_E m_B^2.                                (6)
```

Lokal ist (6) direkt sichtbar. An `q in B` ist die ursprüngliche Darstellung unramifiziert; der Twist mit einem Charakter vom Leiterexponenten `1` hat Leiterexponenten `2`. An `p divides N_E` ist `chi_B` unramifiziert und ändert den Leiterexponenten nicht.

Der gemeinsame Twist erhält Verschiedenheit:

```text
f_B = g_B  implies  f = g
```

durch Rücktwist mit `chi_B^(-1)`. Er erzeugt auch keine zusätzlichen GRH-Hypothesen. Für die vollständigen Rankin--Selberg-Faktoren gilt exakt

```text
L(s,(pi_f tensor chi_B) x dual(pi_g tensor chi_B))
 = L(s,pi_f x dual(pi_g)),                              (7)
```

und ebenso für die beiden diagonalen Faktoren, weil `chi_B chi_B^(-1)=1`. Daher ist die im Folgenden vorausgesetzte Rankin--Selberg-GRH dieselbe für das untwisted Paar und für jeden Blocktwist.

Die Temperiertheitsbedingung an den ramifizierten Primstellen ist in dieser klassischen Gewicht-2-Situation erfüllt: die ursprünglichen endlichen lokalen Komponenten sind temperiert, und ein unitärer endlicher Charaktertwist erhält Temperiertheit. Insbesondere sind die neu ramifizierten Komponenten an `q in B` unitäre Twists unramifizierter temperierter Komponenten.

## 3. S-vermeidende polylogarithmische Ersttrennerhülle

Regularisiere den individuellen analytischen Leiter durch

```text
Q_(E,B)=max(e^e,C_0 N_E m_B^2),                         (8)
```

wobei `C_0` nur von der festen Gewicht-2-Archimedeskomponente und der gewählten Leiterkonvention abhängt.

### Proposition 1

Angenommen, die Rankin--Selberg-GRH gilt für die diagonalen und gemischten Rankin--Selberg-L-Funktionen jedes relevanten verschiedenen Frey-vs.-Vergleichspaares. Dann existiert eine absolute, für den Familienvertrag uniforme Konstante `C_1` mit

```text
Xi_B
 <= C_1 [log Q_(E,B)]^2
 <= C_1 [log(C_0 N_E m_B^2)]^2                         (9)
```

nach unschädlicher Vergrößerung der Regularisierungskonstante.

**Beweis.** Wende (3) auf die verschiedenen Twists `f_B,g_B` an. Die gefundene Primzahl `p` teilt nach Definition der effektiven Multiplizität-eins-Aussage keinen der beiden Leiter. Wegen (6) gilt daher

```text
p does not divide N_E m_B,
```

also `p notin B` und `p does not divide N_E`.

An einer solchen Primzahl sind beide ursprünglichen Darstellungen unramifiziert. Die getwisteten Darstellungen haben denselben Zentralcharakter; somit bestimmt ihr Hecke-Trace zusammen mit der gemeinsamen Determinante die unramifizierte lokale Komponente. Nichtisomorphie der lokalen Komponenten erzwingt deshalb

```text
chi_B(p) a_p(f) != chi_B(p) a_p(g).
```

Da `p does not divide m_B`, ist `chi_B(p) != 0`, folglich `a_p(f) != a_p(g)`. Dies ist ein zulässiger `B`-vermeidender Hecke-Trenner. Die rechte Seite hängt nur von `N_E` und `B` ab, nicht vom einzelnen Paar; Maximieren über die endlich vielen Frey-vs.-Vergleichspaare ändert sie nicht. Quadrat.

### Reichweite der Proposition

- CM-Paare, Dirichlet-Twist-Paare und Galois-Konjugationspaare benötigen keine Sonderbehandlung: effektive starke Multiplizität eins gilt für alle verschiedenen cuspidalen Darstellungen im Vertrag.
- Das gefundene `p` ist eine Primzahl, nicht bloß ein Primteiler eines möglicherweise an einer ramifizierten Stelle erzeugten Koeffizientenindex.
- Die Vermeidung ist echt dynamisch: jeder Block `B` wird durch seinen eigenen gemeinsamen Charaktertwist in den Leiter verschoben.
- (9) ist konditional auf Rankin--Selberg-GRH, aber nicht konditional auf einen noch unbewiesenen separaten Forbidden-Budget-PNT-Satz.

## 4. Kopplung an die Ausnahmeprimmasse

Aus `b(E,q)>=2` folgt

```text
log m_B
 = sum_(q in B) log q
 <= M_E/2.                                             (10)
```

Mit `L_E=log N_E` ergibt (9)

```text
log Xi_B
 <= C_2 [1+log(2+L_E+M_E)]                            (11)
```

für eine uniforme Konstante `C_2`.

Für eine Partition `P` der Ausnahmeprimmenge seien wie bisher

```text
R_E(P)=sum_(B in P) r_B
      =r_Q+sum_o d_o(kappa_P(S_o)-1),                 (12)

D_E(P)=sum_(B in P) r_B log(2+r_B).                   (13)
```

Die exakte partitionsoptimierte Resultantenmajorante lautet

```text
M_E
 <= U_E(P)
 =2(log 4)R_E(P)
  +4 sum_(B in P) r_B log r_B
  +sum_(B in P) r_B log Xi_B.                         (14)
```

Da jeder nichtleere Block `r_B>=1` erfüllt, kontrolliert `D_E(P)` sowohl `R_E(P)` als auch `sum_B r_B log r_B`. Aus (11)--(14) folgt die selbstbezügliche, aber nur noch logarithmische Hülle

```text
M_E
 <= C_3 D_E(P)[1+log(2+L_E+M_E)].                     (15)
```

Der frühere positive Hauptterm `R_E(P)L_E` ist verschwunden.

## 5. Selbstschluss und konditionales β-Gate

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-509**
> Der D_E(P)-Schluss ist eine gültige ältere hinreichende Reduktion,
> aber nicht mehr der schärfste aktuelle Rankenträger. Die Note
> K2_HECKE_DIFFERENCE_IDEAL_NORM_GRH_BETA_GATE_V1_2026-08-26.md
> entfernt den r log r-Verlust und verwendet R_E(P); im Einblockfall
> genügt bedingt r_Q log(3+log N_E)=o(log N_E).
> Die S-vermeidende Ersttrennerhülle bleibt auf die genannten
> Rankin–Selberg-GRHs konditional. P11 bestätigt die passende
> unramifizierte Primstellenfassung in Humphries–Thorner §2.2;
> weder GRH noch der reale uniforme Orbitgradinput ist bewiesen.
> **Beleg:** [P11-Detailreview](../../../../.RH/ROUTENINVENTUR_P11_DETAILREVIEW_2026-09-06.md).

### Lemma 2

Seien `L_j -> infinity`, `M_j>=0` und `D_j>=0`. Gelte für ein festes `C>0`

```text
M_j <= C D_j[1+log(2+L_j+M_j)]                        (16)
```

und

```text
D_j log(3+L_j)=o(L_j).                                (17)
```

Dann gilt `M_j=o(L_j)`.

**Beweis.** Falls `M_j<=L_j`, ist der Logarithmus in (16) `O(log(3+L_j))`, und (17) liefert sofort `M_j=o(L_j)`.

Nehme andernfalls entlang einer Teilfolge `M_j>L_j` an. Dann folgt aus (16)

```text
M_j <= C' D_j log(3M_j).                              (18)
```

Die elementare Inversionsabschätzung

```text
x <= a log(3x)  implies  x <= C'' a log(3+a)           (19)
```

für `x,a>=1` gibt

```text
M_j <= C''' D_j log(3+D_j).                           (20)
```

Aus (17) folgt schließlich `D_j=o(L_j/log(3+L_j))`; insbesondere ist für große `j` auch `log(3+D_j)=O(log(3+L_j))`. Also ist die rechte Seite von (20) `o(L_j)`, im Widerspruch zu `M_j>L_j`. Dieser Fall kann daher nicht unendlich oft auftreten; der erste Fall schließt den Beweis. Quadrat.

### Korollar 3: konditionaler β-Schluss

Entlang jeder unbeschränkten Folge `E` im Familienvertrag gelte:

1. die oben genannte Rankin--Selberg-GRH für alle relevanten Frey-vs.-Vergleichspaare;
2. es existieren Partitionen `P_E` mit
   ```text
   D_E(P_E) log(3+log N_E)=o(log N_E).                (21)
   ```

Dann folgt aus (15) und Lemma 2

```text
M_E
 =sum_(q in Q_tau(E)) b(E,q) log q
 =o(log N_E),                                         (22)
```

also die Vermutung `beta` für diese Folge.

Bedingung (21) ist stärker als das bisherige reine Dimensionsgate um genau einen iterierten Logarithmus. Sie ist jetzt der verbleibende arithmetisch-hypergraphische Engpass der konditionalen Route. Weder (21) noch die Rankin--Selberg-GRH selbst wird in dieser Notiz bewiesen.

Für Folgen mit beschränktem `N_E` ist keine asymptotische β-Aussage zu buchen; der Familienvertrag liefert dort nur die bereits bekannte mitgliedsweise Endlichkeit.

## 6. Verhältnis zur Forbidden-Budget-Reduktion

Die Notiz `K2_FORBIDDEN_BUDGET_CONTRAST_REDUCTION_V1_2026-08-26.md` bleibt als korrekte abstrakte Reduktion bestehen. Ihr dort offener leiteruniformer Kontrastsatz ist für die **Existenz eines S-vermeidenden Ersttrenners** jedoch nicht mehr nötig: Der gemeinsame Twist plus effektive starke Multiplizität eins liefert (9) direkt.

Die Kontrastsumme kann weiterhin nützlich sein, wenn später Abundanz, Dichte oder explizite numerische Konstanten benötigt werden. Für das aktuelle `Xi_B`-Gate ist sie nicht die kürzeste Beweiskette.

## 7. Quellenbindung

- Peter Humphries und Jesse Thorner, *Zeros of Rankin--Selberg L-functions in families*, Compositio Mathematica 160 (2024), 1041--1072, besonders Abschnitt 2.2 und der dortige Verweis auf Iwaniec--Kowalski, Proposition 5.22:
  https://arxiv.org/abs/2103.05634
  https://doi.org/10.1112/S0010437X24007085
- Henryk Iwaniec und Emmanuel Kowalski, *Analytic Number Theory*, AMS Colloquium Publications 53 (2004), Proposition 5.22.
- A. O. L. Atkin und W.-C. W. Li, *Twists of newforms and pseudo-eigenvalues of W-operators*, Inventiones Mathematicae 48 (1978), 221--243, insbesondere die coprime-Leiter-Twistregel:
  https://doi.org/10.1007/BF01390245
- Song Wang, *Multiplicity One Theorems, S-version*, zur unbedingten polynomialen Vergleichshülle:
  https://arxiv.org/abs/1401.0390
- Dorian Goldfeld und Jeffrey Hoffstein, *On the Number of Fourier Coefficients that Determine a Modular Form*, nur zum Skalenvergleich, nicht als Beweis von (9):
  https://www.math.columbia.edu/~goldfeld/FourierCoeff1993.pdf

## 8. Verdikt

```text
COMMON_PRIMITIVE_TWIST_RAMIFIES_EVERY_BLOCK_PRIME;
GRH_EFFECTIVE_MULTIPLICITY_ONE_GIVES_S_AVOIDING_POLYLOG_SEPARATOR;
CM_TWIST_AND_GALOIS_CONJUGATE_CASES_INCLUDED;
BETA_FOLLOWS_CONDITIONALLY_FROM_D_E_TIMES_LOGLOG_N_E_SMALL_O_LOG_N_E;
RANKIN_SELBURG_GRH_PARTITION_GATE_ALPHA_AND_UNCONDITIONAL_ABC_OPEN
```
