# K2 — Ein beschränkter generischer Trenner kontrolliert den Frey-lokalen Kopf nicht

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-27 01:07 CEST
**Status:** Abstrakte Barriere gegen den Schluss „kleiner GRH-Trenner ⇒ kleiner lokaler Nakayama-Kopf“ BEWIESEN; die konditionale GRH-/Partitionsgradroute bleibt korrekt, `(LSQG)` für die tatsächliche HCT-Familie bleibt offen.
**Scope:** Der rein ringtheoretische Anschluss der gemeinsamen Twist-/GRH-Trennerroute an den lokalisierten Nakayama-Kopf `μ_(E,q)`.
**Claim-Grenze:** Die Konstruktion ist eine Familie endlicher Ordnungen mit einem beschränkten generischen Erzeuger, keine Familie tatsächlicher Hecke-Algebren oder Neuformen. Sie widerlegt weder effektive starke Multiplizität eins unter Rankin--Selberg-GRH noch einen zusätzlichen modularen lokalen Multiplizitätssatz. Kein β-, α- oder abc-Beweis; kein Paper-Build, Upload, Release oder Registerbooking.

## 1. Die offene Anschlussfrage von Route 3

Die gemeinsame primitive Twistkonstruktion liefert unter den relevanten
Rankin--Selberg-GRHs für jeden verbotenen Primblock einen unramifizierten,
blockvermeidenden Hecke-Trenner in polylogarithmischer Entfernung. Nach der
neuen lokalen Reduktion wäre es besonders günstig, aus einem solchen kleinen
Trenner unmittelbar eine Schranke für

\[
 \mu_{E,q}
 =\dim_{\mathbf F_q}
   (G_E)_{\mathfrak m_{E,q}}/
   \mathfrak m_{E,q}(G_E)_{\mathfrak m_{E,q}}
\]

abzuleiten. Der folgende Satz zeigt, dass diese Folgerung aus H1--H4, einem
festen Restgrad und sogar einem einzigen gemeinsamen generischen Trenner mit
uniform beschränkten Konjugierten nicht formal möglich ist.

## 2. Reelle zyklotomische Faktoren mit fester Restklasse

Für `k≥1` sei `ζ_k` eine primitive `5^k`-te Einheitswurzel und

\[
 K_k=\mathbf Q(\alpha_k),
 \qquad
 \alpha_k=\zeta_k+\zeta_k^{-1}.
 \tag{1}
\]

Dies ist der maximale reelle Teilkörper von
`Q(ζ_k)`, also

\[
 [K_k:\mathbf Q]
 =\frac{\varphi(5^k)}2
 =2\cdot5^{k-1}.
 \tag{2}
\]

Jede reelle Einbettung sendet `α_k` auf
`2cos(2πa/5^k)` für eine zu `5` prime Restklasse `a`. Daher gilt die
uniforme archimedische Schranke

\[
 |\sigma(\alpha_k)|\leq2
 \tag{3}
\]

für alle `k` und alle Einbettungen `σ`.

Das Polynom `Φ_(5^k)(1+Y)` ist bei `5` Eisenstein. Folglich ist `5` im
vollen zyklotomischen Körper total verzweigt; auch in `K_k` liegt genau eine
Primstelle `λ_k` über `5`, und ihr Restkörper ist `F_5`. Aus

\[
 \alpha_k-2
 =\frac{(\zeta_k-1)^2}{\zeta_k}
\]

folgt insbesondere

\[
 \alpha_k\equiv2\pmod{\lambda_k}.
 \tag{4}
\]

Die Grade in (2) wachsen unbeschränkt, während sowohl die Schranke (3) als
auch der ausgewählte Restgrad
`[O_(K_k)/λ_k:F_5]=1` fest bleiben.

## 3. Diagonale Faserproduktordnung mit beliebig großem lokalen Kopf

Fixiere `r≥1` und setze

\[
 B_r=\mathbf Z\times\prod_{k=1}^r\mathcal O_{K_k}.
\]

Definiere die Unterordnung

\[
 A_r=
 \left\{
 (n,x_1,\ldots,x_r)\in B_r:
 n\bmod5=x_k\bmod\lambda_k\text{ für alle }k
 \right\}.
 \tag{5}
\]

Die Differenz der `r` Ausnahme-Restklassen zur rationalen Restklasse gibt
eine exakte Folge

\[
 0\longrightarrow A_r\longrightarrow B_r
 \longrightarrow\mathbf F_5^r\longrightarrow0.
 \tag{6}
\]

Somit ist `A_r` eine endliche torsionsfreie Ordnung mit

\[
 A_r\otimes\mathbf Q
 =\mathbf Q\times\prod_{k=1}^rK_k,
 \qquad
 G_r:=B_r/A_r\cong\mathbf F_5^r.
 \tag{7}
\]

Sei `θ_r:A_r→F_5` die gemeinsame Restklasse und
`𝔪_r=ker(θ_r)`. Die `A_r`-Wirkung auf `G_r` faktorisiert durch `θ_r`:
Multiplikation mit einem Tupel aus `A_r` multipliziert jede
Restklassendifferenz mit demselben Skalar. Daher tötet `𝔪_r` den ganzen
Quotienten, während jedes Element außerhalb von `𝔪_r` bereits invertierbar
wirkt. Es folgt exakt

\[
 (G_r)_{\mathfrak m_r}=G_r,
 \qquad
 \mu_r
 =\dim_{\mathbf F_5}
   (G_r)_{\mathfrak m_r}/\mathfrak m_r(G_r)_{\mathfrak m_r}
 =r.
 \tag{8}
\]

Äquivalent ist

\[
 (B_r)_{\mathfrak m_r}/
 \mathfrak m_r(B_r)_{\mathfrak m_r}
 \cong\mathbf F_5^{r+1};
\]

die skalare Diagonale hat Dimension eins, sodass die lokale Faserformel
erneut `μ_r=(r+1)-1=r` liefert. Alle `r` Ausnahmezweige besitzen dabei
Restgrad eins und keine zusätzliche nilpotente Faserlänge.

## 4. Ein einziger gleichmäßig beschränkter Trenner erzeugt alle Faktoren

Betrachte

\[
 T_r=(2,\alpha_1,\ldots,\alpha_r)\in A_r.
 \tag{9}
\]

Die Zugehörigkeit zu `A_r` folgt aus (4). Das Minimalpolynom von `α_k` ist
irreduzibel vom Grad `2·5^(k-1)`; für verschiedene `k` sind diese Polynome
wegen ihrer verschiedenen Grade verschieden und damit teilerfremd. Keines
hat `2` als Nullstelle. Der chinesische Restsatz in `Q[X]` ergibt deshalb

\[
 \mathbf Q[T_r]
 =\mathbf Q\times\prod_{k=1}^rK_k.
 \tag{10}
\]

Somit trennt und erzeugt ein einziger Operator sämtliche generischen
Faktoren. Gleichzeitig sind nach (3) alle seine archimedischen
Koordinatenwerte durch `2` beschränkt und nach (4) alle ausgewählten lokalen
Werte modulo `5` gleich. Dennoch wächst der Frey-lokale Kopf nach (8) wie
`r`.

### Satz 1

Es gibt keine universelle Schranke für `μ_r`, die nur von der Zahl der
generisch trennenden Operatoren, einer uniformen archimedischen Schranke für
deren sämtliche Konjugierten und den ausgewählten lokalen Restgraden
abhängt. Dies gilt bereits bei einem Operator, Schranke `2`, festem `q=5`
und lauter Restgraden eins.

**Beweis.** In der Familie (5) bleiben alle genannten Eingabedaten konstant,
während (8) den Wert `μ_r=r` liefert. `□`

## 5. Konsequenz für die GRH-Route

Effektive starke Multiplizität eins liefert unter GRH für jedes verschiedene
Formpaar die Existenz eines kleinen trennenden Hecke-Operators. Das Modell
liefert abstrakt sogar die stärkere Information, dass ein einziger
gleichmäßig beschränkter Operator alle Faktoren gleichzeitig trennt. Wenn
bereits diese stärkere Information den lokalen Kopf nicht beschränkt, kann
die bloße Trennerradius-Aussage ohne zusätzliche modulare Struktur
`(LSQG)` nicht implizieren.

Der positive Teil von Route 3 bleibt unverändert: Der gemeinsame primitive
Twist ramifiziert den verbotenen Block, und Rankin--Selberg-GRH liefert den
polylogarithmischen `S`-vermeidenden Trenner. Für den bisherigen
konditionalen β-Schluss wird aber weiterhin das zusätzliche
Partitionsgrad-Gate

\[
 D_E(\mathcal P_E)\log(3+\log N_E)=o(\log N_E)
\]

benötigt. Alternativ könnte ein neuer modularer Satz den Frey-lokalen Kopf
direkt kontrollieren. Der kleine Trenner selbst liefert weder dieses lokale
Multiplizitätsgate noch eine obere Schranke für die Zahl oder
Gesamtrestfaserlänge der Frey-kongruenten charakteristisch-nulligen Lifts.

Die globale Gradroute ist daher nicht falsch, aber strukturell teurer als
der lokalisierte Weg. Das zyklotomische Modell erklärt zugleich, warum der
Grad in archimedischen Normabschätzungen wieder auftaucht: Gleichmäßig
kleine algebraische Zahlen können bei unbeschränktem Grad beliebig viele
verschiedene Konjugiertenpakete tragen.

## 6. Endliche Verifikation

Der vorregistrierte Prüfer konstruiert rekursiv die Minimalpolynome

\[
 P_1(X)=X^2+X-1,
 \qquad
 P_k(X)=P_{k-1}(X^5-5X^3+5X),
\]

für `k≤4`. Er prüft die Grade `2·5^(k-1)`, `P_k(2)=5`, die vollständige
Restklassenkollision

\[
 P_k(X)\equiv(X-2)^{2\cdot5^{k-1}}\pmod5,
\]

modulare Teilerfremdheitszeugen, die archimedische Schranke und die exakten
Faserdimensionen für `1≤r≤12`. Zwei unmittelbare Läufe auf dem local compute server
waren byteidentisch grün:

- `90/90` Fixture- und Bindungschecks PASS;
- `8/8` vorregistrierte Fehlmutationen verworfen;
- Payload-SHA-256
  `aa72e83b3bcb9f305a4d833fe4a3ce36807a06153dc19378bcfc83f1ba643953`;
- Ergebnis-SHA-256
  `5866aa32fb03a324122a86e765857051cab6d274a61bb4261a1efd8fd4ab5783`.

Die endlichen Rechnungen belegen die konkrete Schnittstelle und schützen
gegen Rückbaumutationen. Satz 1 folgt aus der allgemeinen zyklotomischen
Konstruktion und der Faserproduktrechnung, nicht aus dem endlichen Bereich.

Der deterministische Academic-Writing-Toolkit-Review des siebenabsätzigen
Prosakerns meldete `issue_count=0`; er ist keine mathematische Evidenz.

**Vertrag:**
`_compute-contracts/K2_BOUNDED_SEPARATOR_LOCAL_HEAD_BARRIER_V1_2026-08-27.json`
SHA-256:
`b42e7af48301305c6f585224fb2965229f09106fa8c4c17ba453c935d30bace3`

**Prüfer:**
`_scripts/verify_k2_bounded_separator_local_head_barrier.py`
SHA-256:
`c6917d87ac99e3b7a23552810e5a1fa15f6b856f2c147a5854fbc81ed880c027`

**Ergebnis:**
`_results/k2_bounded_separator_local_head_barrier_verify_2026-08-27.json`
SHA-256:
`5866aa32fb03a324122a86e765857051cab6d274a61bb4261a1efd8fd4ab5783`

## 7. Quellen- und Vorstufenbindung

- Keith Conrad, *Cyclotomic Extensions*:
  https://kconrad.math.uconn.edu/math5211s13/handouts/cyclotomic.pdf
- Keith Conrad, *Totally Ramified Primes and Eisenstein Polynomials*:
  https://kconrad.math.uconn.edu/blurbs/gradnumthy/totram.pdf
- `_proof-notes/K2_COMMON_TWIST_GRH_S_AVOIDANCE_BETA_GATE_V1_2026-08-26.md`;
- `_proof-notes/K2_LOCALIZED_NAKAYAMA_SQG_GATE_AND_GLOBAL_DEGREE_BYPASS_V1_2026-08-27.md`;
- `_proof-notes/K2_H1_H4_LOCAL_BRANCH_GLOBAL_DEGREE_INDEPENDENCE_BARRIER_V1_2026-08-26.md`.

## 8. Verdikt

```text
REAL_CYCLOTOMIC_FACTORS_HAVE_UNBOUNDED_DEGREE_AND_UNIFORMLY_BOUNDED_GENERATORS;
ALL_SELECTED_VALUES_COLLIDE_WITH_THE_RATIONAL_VALUE_TWO_MODULO_FIVE;
ONE_BOUNDED_ELEMENT_GENERATES_AND_SEPARATES_EVERY_GENERIC_FACTOR;
THE_FREY_LOCAL_NAKAYAMA_HEAD_EQUALS_THE_ARBITRARY_BRANCH_PARAMETER_R;
SMALL_SEPARATOR_RADIUS_ALONE_DOES_NOT_CONTROL_THE_LOCAL_HEAD;
GRH_S_AVOIDANCE_REMAINS_CORRECT_BUT_REQUIRES_A_DEGREE_OR_LOCAL_MULTIPLICITY_GATE;
THE_MODEL_IS_NOT_AN_ACTUAL_MODULAR_HECKE_FAMILY;
FAMILY_UNIFORM_LSQG_BETA_ALPHA_ABC_AND_RH_REMAIN_OPEN
```
