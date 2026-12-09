# K2: Zwei Resultanten kontrollieren die Zweigmasse

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22
**Status:** DIREKTE RESULTANTENREDUKTION UND DISKRIMINANTEN-RANGBARRIERE BEWIESEN / UNIFORMES RESULTANTENWACHSTUM OFFEN
**Claim-Grenze:** Kein Beweis von `beta`, `alpha`, FAQS, JBOUND, CR-2b-b oder
`abc`; kein Registerbooking, Upload oder Release.

## 1. Vorarbeit und Quelle

- `_proof-notes/K2_TWO_MONOGENIC_ORDER_DISCRIMINANT_COLLAPSE_V1_2026-08-22.md`:
  zwei disjunkte trennende Primträger `S_{E,1},S_{E,2}`, primitive Elemente
  `Theta_{E,i}`, volle monogene Ordern `R_{E,i}=Z[Theta_{E,i}]` und
  Faktorisierungen

  ```text
  P_{E,i}(X)=(X-t_{E,i})H_{E,i}(X),
  D_{E,i}=|H_{E,i}(t_{E,i})|>0.
  ```

- J. S. Milne, *Algebraic Number Theory*, Theorem 4.3, zur
  Minkowski-Schranke:
  <https://www.jmilne.org/math/CourseNotes/ANT300.pdf>.

## 2. Direkte lokale Resultantenbewertung

Partitioniere wie in der Vorarbeit

```text
Q_1={q∈Q_tau(E):q∉S_{E,1}},
Q_2=Q_tau(E)∩S_{E,1}.
```

Dann gilt `q∉S_{E,i}` für jedes `q∈Q_i`. Sei `P_m` die Menge der
Orbit-/Primstellenpaare des lokalen Away-Faktors. Der rationale Frey-Faktor
trägt genau ein Paar. Für jedes andere Paar `([g],lambda)` in `P_m` liefern
die residualen Away-Kongruenzen auf dem Träger von `Theta_{E,i}`

```text
Theta_{E,i}(g)-t_{E,i} ∈ lambda.
```

Für ein algebraisches Integer `x∈K_g` gilt

```text
v_q Norm_{K_g/Q}(x)
  = sum_{lambda|q} f_lambda v_lambda(x).
```

Jedes nicht-freysche Zweigpaar über dem gewählten maximalen Ideal trägt
daher mindestens `1` zur `q`-Bewertung des entsprechenden Normfaktors bei.
Da `D_{E,i}` das Produkt dieser Normfaktoren über sämtliche nicht-freyschen
Einbettungsorbits ist, folgt die stärkere lokale Schranke

```text
b(E,q)-1 <= v_q(D_{E,i}),             q∈Q_i.
```

Sie benutzt nicht `disc H_{E,i}`. Zugleich ist `b(E,q)>=1` und wegen der
Definition von `Q_tau(E)` sogar `q|D_{E,i}`. Somit

```text
b(E,q) <= 1+v_q(D_{E,i}) <= 2v_q(D_{E,i}).
```

## 3. Satz: q-primäre Zwei-Resultanten-Schranke

Definiere mit dem leeren Produkt gleich `1`

```text
D_{E,i,Q_i}=product_{q∈Q_i} q^{v_q(D_{E,i})},
rad_{Q_i}(D_{E,i})=product_{q∈Q_i} q.
```

Dann gilt für jedes feste `E∈F_tau`

```text
sum_{q∈Q_i} b(E,q)log q
 <= log rad_{Q_i}(D_{E,i}) + log D_{E,i,Q_i}
 <= 2 log D_{E,i,Q_i}
```

und daher

```text
sum_{q∈Q_tau(E)} b(E,q)log q
 <= sum_{i=1}^2 [log rad_{Q_i}(D_{E,i})+log D_{E,i,Q_i}]
 <= 2 sum_{i=1}^2 log D_{E,i,Q_i}.
```

**Beweis.** Summiere die lokale Ungleichung
`b(E,q)<=1+v_q(D_{E,i})` mit Gewicht `log q`. Der erste Summand ist der
Logarithmus des eingeschränkten Radikals, der zweite der Logarithmus des
`Q_i`-primären Teils. Weil jedes `q∈Q_i` den Integer `D_{E,i}` teilt, ist
das Radikal ein Teiler des primären Teils. □

Damit genügt für `beta` die schmalere Familienpflicht

```text
D_{E,1,Q_1} D_{E,2,Q_2} = N_E^{o(1)}.
```

Sie ignoriert alle Primfaktoren außerhalb des tatsächlichen
Ausnahmesupports und die innere Diskriminante `disc H_{E,i}`. `alpha` bleibt
getrennt offen und würde eine uniforme Kontrolle der einzelnen Bewertungen
`v_q(D_{E,i})` verlangen.

## 4. Satz: Voll-Diskriminantenwachstum erzwingt Rangsublinearität

Sei allgemein `R=Z[Theta]` eine monogene volle Order vom Rang `d>=2` in
einer endlichen étalen `Q`-Algebra. Faktorisiere das monische separable
charakteristische Polynom in paarweise verschiedene irreduzible Faktoren.
Seien darunter `r` lineare Faktoren. Ihre Nullstellen sind verschiedene
ganze Zahlen.

Für einen Zahlkörperfaktor vom Grad `n>=2` liefert Minkowski

```text
|D_K| >= (pi/4)^{2r_2} n^{2n}/(n!)^2.
```

Aus `2r_2<=n`, `n!<=((n+1)/2)^n` und `n>=2` folgt mit

```text
c_0=4pi/9>1
```

die Schranke `|D_K|>=c_0^n`. Die Diskriminante der zugehörigen
monogenen Order ist mindestens so groß. Zwischen verschiedenen
irreduziblen Faktoren sind die Resultanten von null verschiedene ganze
Zahlen und haben Betrag mindestens `1`. Für `r>=2` liefert bereits das
Produkt der Abstände von je zwei um zwei Stellen getrennten sortierten
ganzzahligen Nullstellen

```text
Vandermonde^2 >= 4^{r-2}.
```

Die Diskriminanten-/Resultantenidentität ergibt daher in allen Fällen

```text
log|disc R| >= (d-2)log(4pi/9).
```

Für die zwei vollen Ordern der Vorarbeit, beide vom Rang `d_E`, folgt

```text
log|Delta_{E,1}|+log|Delta_{E,2}|
 >= 2(d_E-2)log(4pi/9).
```

Entlang jeder Folge mit `N_E→infinity` würde die alte, für jedes
`epsilon>0` verlangte Voll-Diskriminantenschranke deshalb notwendig

```text
d_E=o(log N_E)
```

erzwingen. Das ist eine notwendige Bedingung, kein behauptetes Wachstum der
tatsächlichen HCT-Zellränge. Sie zeigt, warum die Voll-Diskriminantenroute
wesentlich stärker ist als die nun isolierte q-primäre Resultantenpflicht.

## 5. Exakte Restpflicht

Bewiesen ist eine memberweise Schranke, die nur noch die tatsächlichen
Frey-zu-Nicht-Frey-Kollisionen an `Q_tau(E)` misst. Offen bleibt eine
familienuniforme Abschätzung

```text
2[log D_{E,1,Q_1}+log D_{E,2,Q_2}]
 <= epsilon log N_E + C_{tau,epsilon}.
```

Ohne diese Abschätzung ist `beta` nicht bewiesen. Ohne die separate lokale
Bewertungskontrolle ist `alpha` nicht bewiesen.

## 6. Verdikt

```text
BRANCH_MASS_CONTROLLED_BY_TWO_Q_PRIMARY_FREY_COMPLEMENT_RESULTANTS;
FULL_DISCRIMINANT_ROUTE_FORCES_d_E=o(log N_E);
UNIFORM_RESULTANT_GROWTH_ALPHA_BETA_OPEN
```
