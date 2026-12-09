# K2: kanonische Drei-Faktor-Zerlegung und α/β-Skalengate

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 12:00 CEST
**Status:** RESULTANTENEXZESS EXAKT IN RESTKLASSENGRAD UND KONGRUENZTIEFE ZERLEGT
**Claim-Grenze:** Kein Beweis von α, β, FAQS, JBOUND, CR-2b-b, L3 oder abc.
Keine familienuniforme Wachstumsschranke, kein Registerbooking und kein
Upload.

## 1. Lokale Größen

Fixiere `E` im Standard-Frey--HCT-Vertrag und `q in Q_tau(E)`. Schreibe

```text
b_q = b(E,q),
w_q = sum_(nicht-freysche Zweige ([g],lambda|q)) f_lambda,
c_q = c_E(q).
```

Dabei ist `f_lambda=[O_g/lambda:F_q]`, und `c_q` ist die minimale
`q`-Bewertung des Frey-Komplement-Resultanten über alle zulässigen
primitiven Hecke-Elemente. Aus der vorangehenden Note ist

```text
b_q-1 <= w_q <= c_q.
```

Sei `d_E=d_cell(E,tau)` die Dimension der gewählten neuen Zelle.

## 2. Lemma: Restklassengradbudget der Zelle

Es gilt

```text
b_q-1 <= w_q <= d_E-1.
```

### Beweis

Die generische reduzierte Away-Hecke-Algebra der Zelle zerfällt über
`Q` als Produkt der Koeffizientenfelder der in der Zelle liegenden
Galois-Orbits. Ein Orbit `[g]` trägt `[K_g:Q]` zur Zelldimension bei. Für
ein festes `q` gilt im Koeffizientenfeld

```text
sum_(lambda|q) e_lambda f_lambda = [K_g:Q].
```

Die über dem gewählten maximalen Ideal liegenden Primstellen bilden nur
eine Teilmenge der Primstellen über `q`; daher ist die Summe ihrer
Restklassengrade höchstens `[K_g:Q]`. Summation über die nicht-freyschen
Orbits gibt höchstens `d_E-1`, weil der rationale Frey-Orbit genau eine
Dimension belegt. Die untere Schranke folgt aus `f_lambda>=1` für jedes der
`b_q-1` nicht-freyschen Zweigpaare. □

## 3. Satz: exakte Drei-Faktor-Zerlegung

Definiere die beiden kanonischen Exzessfaktoren

```text
X_E^fd
  = product_q q^(w_q-(b_q-1)),

X_E^dep
  = product_q q^(c_q-w_q),
```

wobei über `q in Q_tau(E)` multipliziert und im leeren Fall der Wert eins
genommen wird. Dann sind beide Faktoren positive ganze Zahlen und

```text
G_E^opt = C_E^sep
          = B_E^br * X_E^fd * X_E^dep.
```

Lokal gelten

```text
0 <= v_q(X_E^fd) <= d_E-b_q,
0 <= v_q(X_E^dep).
```

Damit ist das stärkere Gate

```text
G_E^opt=N_E^o(1)
```

genau die Konjunktion aus

```text
B_E^br=N_E^o(1),
X_E^fd=N_E^o(1),
X_E^dep=N_E^o(1).
```

Der erste Faktor ist exakt β. Der zweite misst ausschließlich den Mehrpreis
der Restklassengrade gegenüber ungegewichteter Zweigzahl. Der dritte misst
den verbleibenden Mehrpreis höherer lokaler Kongruenztiefen.

### Beweis

Alle Exponenten sind wegen Abschnitt 1 nichtnegative ganze Zahlen. Auf jeder
Ausnahmeprimzahl zerfällt der Exponent tautologisch, aber kanonisch als

```text
c_q = (b_q-1) + (w_q-(b_q-1)) + (c_q-w_q).
```

Multiplikation über `q` und die bereits bewiesene Gleichheit
`G_E^opt=C_E^sep` liefern die Faktorzerlegung. Die lokale Obergrenze für
den Restklassengradexzess folgt aus Abschnitt 2. Weil alle drei Faktoren
mindestens eins sind, ist das Produkt genau dann subpolynomiell, wenn jeder
Faktor subpolynomiell ist. □

## 4. Zweiparametriges Gegenmodell: beide Exzessachsen sind echt

Fixiere `q>=5`, `d>=2` und `h>=1`. Wähle eine monogene Order
`O=Z[alpha]` mit

```text
O/qO = F_(q^d)
```

und bilde

```text
T_(d,h) = {(a,b) in Z x O : b-a in q^h O}.
```

Dies ist eine endliche torsionsfreie kommutative Order mit generischer Faser
`Q x Q(alpha)`. Über dem durch `a mod q` ausgezeichneten maximalen Ideal
liegen genau der rationale und der `Q(alpha)`-Zweig. Folglich gilt

```text
b=2,        w=d.
```

Für jedes primitive Element ist `b-a in q^h O`, also besitzt sein
Frey-Komplement-Norm mindestens die Bewertung `hd`. Das Element

```text
(0,q^h alpha)
```

ist primitiv und nimmt diese Bewertung an. Somit

```text
c=hd,
B^br=q,
X^fd=q^(d-1),
X^dep=q^((h-1)d),
C^sep=q^(hd).
```

Bereits `h=1` isoliert einen beliebig großen Restklassengradexzess bei nur
zwei Zweigen. Bei festem `d` und wachsendem `h` wächst zusätzlich der reine
Kongruenztiefenexzess beliebig. Das Modell besitzt keine
Hecke-Primträgerstruktur und ist kein HCT-Hecke-Gegenbeispiel. Es beweist
nur, dass die bisherigen abstrakten Branch-Hypothesen keine der beiden
Exzessachsen kontrollieren.

## 5. Quantitative Beziehung zwischen β und α

Setze bei nichtleerem Ausnahmesupport

```text
M_E = sum_q b_q log q,
s_E = sum_q log q,
m_E = max_q b_q.
```

Da `q>=5` und `b_q>=2`, gilt

```text
2s_E <= M_E,
m_E log 5 <= M_E,
M_E = log B_E^br+s_E.
```

Folglich erzwingt β

```text
s_E=o(log N_E),
m_E=o(log N_E).
```

Das ist eine echte per-prime Folgerung auf der Leiterskala, aber noch nicht
α, denn α misst `m_E` auf der Skala `d_E`. Entlang jeder Folge mit

```text
d_E -> infinity,
log log N_E = o(log d_E)
```

folgt aus β dagegen

```text
log m_E <= log log N_E+O(1)=o(log d_E),
```

also `m_E=d_E^o(1)`. Eine familienuniforme Fassung dieser Zell-/Leiterskalen-
brücke würde β daher in α überführen. Ohne sie besteht keine formale
Implikation: Die abstrakten Skalen `d_n=n`, `log N_n=n^3`, ein einzelnes
`q=5` und `b_n=n` erfüllen `M_n=o(log N_n)`, aber nicht
`b_n=d_n^o(1)`.

## 6. Fortschritt und Restgate

Die stärkere Resultantenroute ist nun nicht mehr nur als „möglicherweise
teurer“ beschrieben. Ihr Mehrpreis ist exakt und kanonisch in zwei
voneinander verschiedene Faktoren zerlegt. Ein HCT-spezifischer
Rückvergleich muss daher getrennt

1. Restklassengradexzess,
2. höhere Kongruenztiefe

an den Leiter binden. Alternativ bleibt der direkte Beweis
`B_E^br=N_E^o(1)` das exakte β-Ziel. Für α ist zusätzlich entweder ein
direkter Zweigabstoßungssatz oder eine uniforme Zell-/Leiterskalenbrücke
nötig.

## 7. Verdikt

```text
OPTIMAL_RESULTANT_DEFECT_FACTORS_EXACTLY_INTO_BRANCH_RESIDUE_DEGREE_AND_DEPTH;
BARE_BRANCH_HYPOTHESES_CONTROL_NEITHER_EXCESS_FACTOR;
BETA_GIVES_LOG_N_PER_PRIME_CONTROL_ALPHA_NEEDS_A_CELL_SCALE_BRIDGE
```
