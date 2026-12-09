# K2: Optimaler Resultanteninhalt und Restklassengradbarriere

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 10:45 CEST
**Status:** OPTIMIERTEN RESULTANTEN-GGT EXAKT KANONISIERT / RÜCKVERGLEICH AUS DEN BISHERIGEN HYPOTHESEN WIDERLEGT
**Claim-Grenze:** Kein Beweis von α, β, FAQS, JBOUND oder abc. Keine
familienuniforme Wachstumsschranke, kein Registerbooking und kein Upload.

## 1. Zulässigkeitsklasse und Separationsinhalt

Fixiere `E` und die endliche Menge `Q_τ(E)`. Sei `A_E` die nichtleere Klasse
aller primitiven Hecke-Elemente

```text
Theta = sum_{ell in S} c_ell T_ell
```

mit endlichem gutem Primträger `S`, der `Q_τ(E)` vermeidet. Primitiv bedeutet
hier, dass `Theta` sämtliche Einbettungen der generischen étalen Hecke-Algebra
trennt. Für die Frey-Einbettung `theta_0` setze wie bisher

```text
delta_E(Theta) = H_Theta(theta_0(Theta)),
D_E(Theta) = |delta_E(Theta)| > 0.
```

Für `q in Q_τ(E)` definiere den lokalen Separationsinhalt

```text
c_E(q) = min_{Theta in A_E} v_q(D_E(Theta))
```

und seinen ausnahmeprimären Integer

```text
C_E^sep = product_{q in Q_τ(E)} q^c_E(q).
```

Das Minimum existiert, weil `A_E` nicht leer ist und die Bewertungen
nichtnegative ganze Zahlen sind. Bei leerem `Q_τ(E)` gilt per Konvention
`C_E^sep=1`.

## 2. Satz: simultane lokale Minimalität

Es gibt ein einziges `Theta_* in A_E` mit

```text
v_q(D_E(Theta_*)) = c_E(q)     für alle q in Q_τ(E).
```

### Beweis

Der leere Fall ist trivial. Andernfalls wähle für jedes `q` ein primitives
`Theta_q`, das `c_E(q)` annimmt, und vereinige die endlich vielen Träger zu
einem endlichen Träger `S`, der weiterhin `Q_τ(E)` vermeidet. Nach Auffüllen
mit Nullkoeffizienten liegen alle `Theta_q` im Koeffizientengitter `Z^S`.

Der vorzeichenbehaftete Frey-Komplement-Resultant `delta_E` ist auf diesem
Gitter ein ganzzahliges Normpolynom. Insbesondere gilt für
Koeffizientenvektoren `x,y`

```text
x = y mod q^k  =>  delta_E(x) = delta_E(y) mod q^k.
```

Wähle durch den chinesischen Restsatz einen Vektor `x_0` mit

```text
x_0 = x_q mod q^(c_E(q)+1)     für alle q in Q_τ(E),
```

und setze `M=product_q q^(c_E(q)+1)`. Jeder Vektor in der vollen
Gitternebenklasse `x_0+M Z^S` besitzt deshalb an jedem Ausnahmeprim genau die
Minimalbewertung `c_E(q)`.

Es bleibt nur die Primitivität. Für zwei verschiedene Einbettungen `sigma`
und `tau` ist die Gleichung

```text
sigma(Theta_x)=tau(Theta_x)
```

eine echte affine Hyperebene in der Variablen `x` (über einem gemeinsamen
Zahlkörper der Einbettungswerte). Sie ist echt,
weil `S` bereits mindestens einen primitiven Vektor enthält. Endlich viele
echte affine Hyperebenen überdecken keine volle Gitternebenklasse. Daher kann
man `x_* in x_0+M Z^S` außerhalb aller dieser Hyperebenen wählen. Das
zugehörige `Theta_*` ist primitiv, weiterhin auf einem von `Q_τ(E)` disjunkten
Träger getragen und nimmt alle lokalen Minima gleichzeitig an. □

## 3. Korollar: exakte Bedeutung von `G_E^opt`

Entferne aus den unendlich vielen guten Trennprimzahlen zusätzlich den
endlichen Träger von `Theta_*` und `Q_τ(E)`. Das bereits bewiesene
Zwei-Träger-Argument konstruiert daraus ein zweites primitives Element
`Theta_2` mit disjunktem Träger. Für jedes Ausnahmeprim gilt nach Definition

```text
v_q(D_E(Theta_2)) >= c_E(q).
```

Somit ist das Paar zulässig und erfüllt

```text
G_E^exc(Theta_*,Theta_2) = C_E^sep.
```

Umgekehrt ist bei jedem zulässigen Paar jede der zwei Bewertungen mindestens
`c_E(q)`. Folglich gilt exakt

```text
G_E^opt = C_E^sep.
```

Das frühere Wohlordnungsminimum ist also nicht nur abstrakt wahlfrei: Es ist
der `Q_τ(E)`-primäre Inhalt des Frey-Komplement-Normpolynoms auf der
zulässigen Hecke-Koeffizientenklasse.

## 4. Restklassengrad-Untergrenze

Für einen nicht-freyschen generischen Zweig `([g],lambda|q)` schreibe

```text
f_lambda = [O_g/lambda : F_q].
```

Da der Träger eines zulässigen `Theta` das Primzahlideal `q` vermeidet,
liefert die Gleichheit des vollständigen residualen Hecke-Charakters

```text
Theta(g)-theta_0(Theta) in lambda.
```

In der Normbewertung trägt dieser Zweig mindestens `f_lambda` bei. Daher gilt
für jedes zulässige `Theta`

```text
v_q(D_E(Theta))
  >= w_E(q)
  := sum_{([g],lambda|q) nicht-freyscher Zweig} f_lambda
  >= b(E,q)-1.
```

Mit

```text
B_E^fd = product_q q^w_E(q)
```

folgt die kanonische Teilbarkeitskette

```text
B_E^br | B_E^fd | C_E^sep = G_E^opt.
```

Die bisherige Schranke `B_E^br|G_E^opt` verliert also genau jene
Restklassengrad- und möglichen höheren Kongruenztiefenkosten, die der
Resultant notwendigerweise mitzählt.

## 5. Gegenmodell gegen einen formalen Rückvergleich

Fixiere eine Primzahl `q>=5` und einen Grad `d>=2`. Wähle ein monisches
irreduzibles Polynom vom Grad `d` über `F_q`, einen monischen ganzzahligen
Lift und `K=Q(alpha)`, `O=Z[alpha]`. Dann ist

```text
O/qO = F_(q^d).
```

Definiere die Faserproduktorder

```text
T_d = { (a,b) in Z x O : b mod qO = a mod q },
m_d = ker(T_d -> F_q),  (a,b) |-> a mod q.
```

`T_d` ist endlich, torsionsfrei und kommutativ über `Z`, und

```text
T_d tensor Q = Q x K.
```

Über `m_d` liegen genau der rationale Zweig und ein `K`-Zweig; somit ist
`b=2` und der kanonische Zweigdefekt gleich `q`. Für jedes
`Theta=(a,b) in T_d` gilt aber `b-a in qO`, also

```text
v_q(|Norm_{K/Q}(b-a)|) >= d.
```

Da `alpha` ein `q`-Einheit ist, ist `Theta_*=(0,q alpha)` primitiv und nimmt
die Bewertung `d` an. Daher gilt in diesem Modell exakt

```text
B^br = q,        C^sep = q^d.
```

Mit wachsendem `d` existiert also aus den bloßen endlichen,
torsionsfreien, generisch semisimplen Branch-Hypothesen kein rangunabhängiger
Rückvergleich `C^sep <= (B^br)^C`. Das abstrakte Modell besitzt keine
Hecke-Primträger und behauptet daher nicht die dort zusätzlich definierte
Größe `G^opt`. Für die wirkliche HCT-Klasse wurde oben separat, unter der
verfügbaren Disjoint-Support-Konstruktion, `G_E^opt=C_E^sep` bewiesen. Das
Modell ist kein behauptetes HCT-Hecke-Beispiel; es zeigt präzise, welche
zusätzliche HCT-spezifische Information ein Rückvergleich kontrollieren
müsste.

## 6. Fortschritt und Restgate

`G_E^opt` ist nun exakt als Separationsinhalt identifiziert. Sein Wachstum ist
jedoch weiterhin nur ein hinreichendes, möglicherweise wesentlich stärkeres
Gate als β. Ein HCT-spezifischer Rückvergleich müsste mindestens die
Restklassengrade und die lokalen Kongruenztiefen uniform an den Leiter binden.
Alternativ bleibt der direkte Weg über
`B_E^br=N_E^o(1)` das exakte β-Ziel.

## 7. Verdikt

```text
OPTIMIZED_RESULTANT_EQUALS_Q_PRIMARY_FREY_SEPARATION_CONTENT;
RESIDUE_DEGREES_FORCE_A_CANONICAL_WEIGHTED_LOWER_BOUND;
CURRENT_BRANCH_HYPOTHESES_DO_NOT_IMPLY_REVERSE_COMPARISON_OR_BETA
```
