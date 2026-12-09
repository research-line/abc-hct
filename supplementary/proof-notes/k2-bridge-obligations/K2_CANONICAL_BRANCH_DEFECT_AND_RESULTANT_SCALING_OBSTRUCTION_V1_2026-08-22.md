# K2: Kanonischer Zweigdefekt und Skalierungsobstruktion des Resultanten-ggT

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 09:36 CEST
**Status:** EXAKTES β-GATE ISOLIERT / RESULTANTEN-MAJORANTE ALS WAHLABHÄNGIG REPARIERT
**Claim-Grenze:** Kein Beweis von α, β, FAQS, JBOUND oder abc. Keine
familienuniforme Wachstumsschranke und kein Upload-/Registerclaim.

## 1. Ausgangspunkt

Für ein festes `E` sei `Q_τ(E)` die endliche Ausnahmeprimmenge und
`b(E,q)` die Zahl der generischen Zweige über dem festen residualen
Hecke-Charakter. Der Familienvertrag und die Orbit-/Primstellenzerlegung
liefern für jedes `q in Q_τ(E)` das rationale Frey-Paar sowie mindestens ein
außergewöhnliches Paar. Daher gilt `b(E,q) >= 2`.

Für zwei zulässig gewählte primitive Hecke-Elemente mit Trägern außerhalb
`Q_τ(E)` definierte die vorige Notiz

```text
G_E^exc(Theta_1,Theta_2)
  = product_{q in Q_τ(E)} q^min(v_q(D_{E,1}),v_q(D_{E,2})).
```

Die lokale Normrechnung bleibt richtig. Zu reparieren ist die Interpretation
dieses Integers als kanonisches oder exaktes β-Gate.

## 2. Der intrinsische Zweigdefekt

Definiere

```text
B_E^br = product_{q in Q_τ(E)} q^(b(E,q)-1).
```

Dann gilt exakt

```text
log B_E^br = sum_q (b(E,q)-1) log q,
log B_E^br <= sum_q b(E,q) log q <= 2 log B_E^br.
```

Für die zweite Ungleichung benutzt man `b(E,q)-1 >= 1`, also
`sum_q log q <= log B_E^br`, und zerlegt `b=1+(b-1)`. Damit ist β in der
üblichen uniformen ε-Formulierung äquivalent zu `B_E^br=N_E^o(1)`; für die
Rückrichtung wendet man die Schranke mit `ε/2` an. Dies ist das exakte und
wahlunabhängige β-Gate. β selbst bleibt unbewiesen.

## 3. Skalierungslemma

Sei `d_E=dim_Q T_{E,Q}` und `Theta` zulässig primitiv. Mit Frey-Wert
`t=theta_0(Theta)` schreibe

```text
P_Theta(X)=(X-t)H_Theta(X),  D_Theta=|H_Theta(t)|.
```

Für jedes `m in Z`, `m != 0`, ist auch `m Theta` im hier verwendeten
algebraischen Sinn primitiv, denn `Q[m Theta]=Q[Theta]`; sein
Hecke-Primträger ändert sich nicht. Das skalierte Element bleibt daher
zulässig. Alle
Nicht-Frey-Einbettungsdifferenzen werden mit `m` multipliziert. Folglich

```text
D_{m Theta}=|m|^(d_E-1) D_Theta.
```

Skaliert man beide Elemente mit demselben positiven, nur auf `Q_τ(E)`
getragenen Integer `m`, so bleibt die Zweiggeometrie unverändert, aber

```text
G_E^exc(m Theta_1,m Theta_2)
  = m^(d_E-1) G_E^exc(Theta_1,Theta_2).
```

Ist `Q_τ(E)` nicht leer, so erzwingt `b(E,q)>=2` auch `d_E>=2`. Für ein
festes `q_0 in Q_τ(E)` und `m=q_0^k` kann der Majorant deshalb beliebig
aufgebläht werden. Für leeres `Q_τ(E)` sind `B_E^br=G_E^exc=1` und die
Aggregationsmasse null. Eine Wachstumspflicht für jedes beliebige zulässige
Paar wäre im nichttrivialen Fall daher nicht invariant und als β-Gate falsch
quantifiziert.

## 4. Reparierte Resultantenroute

Das bewiesene lokale Normargument ergibt für jedes zulässige Paar

```text
b(E,q)-1 <= min(v_q(D_{E,1}),v_q(D_{E,2})),
B_E^br divides G_E^exc(Theta_1,Theta_2).
```

Die Resultanten bleiben also korrekte hinreichende Majoranten. Wahlfrei kann
man relativ zur festgelegten Hecke-Algebra und Zulässigkeitsklasse definieren

```text
G_E^opt = min over admissible pairs G_E^exc(Theta_1,Theta_2).
```

Das Minimum existiert durch Existenz zulässiger Paare und Wohlordnung der
positiven ganzen Zahlen. Es gilt `B_E^br | G_E^opt`; somit wäre
`G_E^opt=N_E^o(1)` hinreichend für β. Weder diese Wachstumsaussage noch ein
Rückvergleich `G_E^opt <= (B_E^br)^{O(1)}` ist bewiesen.

## 5. Fortschritt und nächstes Gate

β ist nun exakt auf den kanonischen Zweigdefekt reduziert. Die
Resultantenroute ist zugleich logisch korrigiert: Ein beliebiges Paar liefert
nur eine wahlabhängige Majorante; die optimierte Version ist wahlfrei, aber
weiterhin bloß hinreichend. Das nächste echte Gate ist eine direkte uniforme
Schranke für `B_E^br` oder eine uniforme Schranke für `G_E^opt`.

## 6. Verdikt

```text
BETA_EQUIVALENT_TO_CANONICAL_BRANCH_DEFECT_SUBPOLYNOMIALITY;
RESULTANT_GCD_MAJORANT_IS_CHOICE_DEPENDENT;
OPTIMIZED_RESULTANT_GROWTH_SUFFICIENT_NOT_PROVED
```
