# K2: uniforme Leiter-/Zellenhülle und quantitatives Exzessgate

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 13:21 CEST
**Status:** BEDINGTE TRANSFERSÄTZE EXAKT BEWIESEN
**Claim-Grenze:** Weder `alpha` noch `beta` wird bewiesen. Die Notiz
identifiziert zwei zusätzliche uniforme Skalenhypothesen, unter denen bereits
bewiesene memberweise Schranken übertragen werden können. Kein abc-, JBOUND-,
FAQS- oder Nichtexistenzclaim.

## 1. Notation

Fixiere einen zulässigen lokalen Typ `tau` und ein
`E in F_tau`. Schreibe wie in Proposition 12

```text
d_E = d_cell(E,tau),
M_E = sum_q b(E,q) log q,
s_E = sum_q log q,
m_E = max_q b(E,q),
B_E^br  = product_q q^(b(E,q)-1),
G_E^opt = B_E^br X_E^fd X_E^dep.
```

Weiter seien

```text
w_E(q) = Summe der Restklassengrade der nicht-freyschen Zweige,
c_E(q) = v_q(G_E^opt),
delta_E = max_q (c_E(q)-w_E(q)).
```

Bei leerem `Q_tau(E)` setzen wir `s_E=delta_E=0` und `m_E=1`. Alle Produkte
und Summen laufen über `q in Q_tau(E)`.

## 2. Proposition: explizite globale Exzessschranke

Es gilt exakt

```text
log B_E^br = M_E-s_E,
0 <= log X_E^fd  <= (d_E-2)s_E,
0 <= log X_E^dep <= delta_E s_E.
```

Für nichtleeres `Q_tau(E)` ist `d_E>=2`, so dass der mittlere Oberrand
nichtnegativ ist. Insbesondere

```text
0 <= log(G_E^opt/B_E^br)
   <= (d_E-2+delta_E)s_E.
```

Folglich impliziert `beta` zusammen mit der uniformen Zusatzbedingung

```text
((d_E+delta_E)s_E)/log N_E -> 0
```

für `N_E->infinity` die stärkere Aussage

```text
G_E^opt=N_E^{o(1)}
```

uniform in `E in F_tau`.

### Beweis

Die erste Identität ist unmittelbar:

```text
log B_E^br
 = sum_q (b(E,q)-1)log q
 = M_E-s_E.
```

Proposition 12 liefert

```text
0 <= w_E(q)-(b(E,q)-1) <= d_E-b(E,q).
```

Da jedes Ausnahmeprim `b(E,q)>=2` erfüllt, ist der rechte Rand höchstens
`d_E-2`. Nach Multiplikation mit `log q` und Summation folgt die Schranke für
`X_E^fd`. Per Definition gilt

```text
0 <= c_E(q)-w_E(q) <= delta_E,
```

und damit die Schranke für `X_E^dep`. Addition beweist die globale
Exzessschranke.

Unter `beta` gilt bereits äquivalent
`log B_E^br=o(log N_E)` uniform. Die Zusatzbedingung macht auch den rechten
Rand der Exzessschranke zu `o(log N_E)`. Somit ist
`log G_E^opt=o(log N_E)`. □

## 3. Proposition: uniformer Transfer von beta nach alpha

Für die standardmäßige Same-Level-Zelle gilt die elementare
Beschränkt-Leiter-Eigenschaft

```text
D_tau(Y):=sup{d_E : E in F_tau, N_E<=Y}<infinity
```

für jedes feste `Y`: Bei beschränktem ganzzahligem Leiter treten nur endlich
viele Level auf, und jede zugehörige Gewicht-2-Zelle liegt in einem
endlichdimensionalen Spitzenformenraum.

Definiere für `X>=2`, mit Supremum `0` über der leeren Menge,

```text
r_tau(X)
 = sup { log(2+log N_E)/log d_E : E in F_tau, d_E>=X }.
```

Gilt die zusätzliche uniforme Leiter-/Zellenhülle

```text
r_tau(X) -> 0    für X->infinity,
```

so impliziert `beta` die Vermutung `alpha` für diesen festen Typ `tau`.

### Beweis

Wende `beta` mit `epsilon=1` an. Es gibt Konstanten `C_tau` und `N_tau`, so
dass für `N_E>=N_tau`

```text
M_E <= log N_E+C_tau.
```

Aus Proposition 12 folgt `m_E log 5<=M_E`. Für nichtleere
Ausnahmeprimmenge ist daher

```text
log m_E <= log(2+log N_E)+O_tau(1).
```

Die Beschränkt-Leiter-Eigenschaft zeigt, dass `d_E->infinity` uniform auch
`N_E->infinity` erzwingt; die vorige Abschätzung gilt also für alle genügend
großen `d_E`. Somit

```text
sup_(d_E>=X) log m_E/log d_E
 <= r_tau(X)+O_tau(1/log X) -> 0.
```

Definiere für große `X` die nichtwachsende obere Hülle

```text
eta_tau(X)=sup_(d_E>=X) log m_E/log d_E
```

und setze sie für die endlich vielen kleineren Dimensionen gleich `1`.
Dann gilt `eta_tau(X)->0`. Da aus Proposition 12 bereits
`b(E,q)<=d_E` folgt, erhält man für jedes `E` und jedes Ausnahmeprim

```text
b(E,q) <= d_E^(eta_tau(d_E)).
```

Dies ist `alpha` mit einer zulässigen Konstante, sogar mit `C_tau=1` nach der
beschriebenen Erweiterung von `eta_tau`. □

## 4. Schärfekontrollen

### 4.1 beta allein impliziert alpha nicht formal

Betrachte abstrakte Daten mit einem Ausnahmeprim `q=5` und

```text
d_n=n,    b_n=n,    N_n=ceil(exp(n^3)).
```

Dann ist

```text
M_n=n log 5=o(log N_n),
```

also erfüllt die Folge das `beta`-Skalengate. Dagegen ist `b_n=d_n` und
nicht `d_n^{o(1)}`. Genau die neue Hüllenbedingung scheitert, denn
`log log N_n/log d_n -> 3`.

Dieses Zahlenmodell wird nicht als HCT-Familie behauptet. Es zeigt nur, dass
die Leiter-/Zellenhülle eine echte zusätzliche Prämisse ist.

### 4.2 Beide Exzessterme sind echt

Die bereits konstruierte abstrakte Order

```text
T_(d,h)={(a,b) in Z x O : b-a in q^h O}
```

hat

```text
B^br=q,
X^fd=q^(d-1),
X^dep=q^((h-1)d),
G^opt=q^(hd).
```

Damit können Restklassengrad- und Tiefenexzess unabhängig wachsen. Die
Zusatzgröße `(d_E+delta_E)s_E` darf aus dem abstrakten Zweigvertrag nicht
gestrichen werden. Auch dieses Modell ist kein behauptetes HCT-Hecke-Beispiel.

## 5. Beweisfortschritt und offene Pflicht

Die beiden bisher qualitativen Lücken besitzen jetzt explizite skalare
Zielgrößen:

```text
beta + ((d_E+delta_E)s_E)=o(log N_E)
    ==> G_E^opt=N_E^{o(1)},

beta + r_tau(X)->0
    ==> alpha.
```

Offen ist, eine dieser Hüllen aus HCT-spezifischer Arithmetik tatsächlich
uniform zu beweisen. Die Propositionen sind daher echte Reduktionssätze,
aber weder `alpha` noch `beta` und erst recht kein abc-Beweis.

## 6. Verdikt

```text
UNIFORM_SCALE_TRANSFERS_EXACT;
EXCESS_AND_CONDUCTOR_CELL_ENVELOPES_EXPLICIT;
HCT_SPECIFIC_ENVELOPE_BOUNDS_ALPHA_BETA_AND_ABC_OPEN
```
