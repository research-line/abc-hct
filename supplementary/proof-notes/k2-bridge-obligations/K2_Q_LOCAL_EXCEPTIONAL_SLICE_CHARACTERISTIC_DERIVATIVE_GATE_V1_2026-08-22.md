# K2: q-lokaler Ausnahmeausschnitt und Charakteristikableitungs-Gate

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 19:49 CEST
**Status:** MITGLIEDSWEISE LOKALE MAJORANTE BEWIESEN / UNIFORMES
WACHSTUM OFFEN
**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 0. Quellbindung und unabhängiger Audit

Ausgangspunkt ist die kanonische Vorgängernotiz

```text
K2_FREY_SIMPLE_CHARACTERISTIC_DERIVATIVE_AND_FIRST_SEPARATOR_GATE_V1_2026-08-22.md
SHA-256 97e30cf19d3bebf8670653c6b0ac325c079a9b06c939a5897ef8ef0b485ad23a
```

independent-review-pass wurde auf Nutzerwunsch direkt als `independent-review-pass`, strikt
lesend und ohne Websuche, Subagenten, Writes, Builds oder numerische Läufe
eingesetzt. Sitzung:
`95af9ee1-cb18-462c-9e67-3435e5dd199a`. Das Rohverdikt lautete
`PASS_WITH_REPAIR`. Bestätigt wurden Bildorder, Gitterargument,
Normbewertung, Deligne-Konstante, lokale Summation und Gate-Spaltung. Die
tragende Reparatur besteht darin, den projizierten Orbitträger durch die
tatsächlich über dem festen maximalen Ideal liegenden Zweige zu definieren
und seine Gleichheit mit der residual definierten Ausnahmemenge ausdrücklich
zu begründen. Für die RH-Nebenprüfung bestätigte independent-review-pass die Energieidentität
faktor- und vorzeichengenau.

## 1. Exakter lokaler Orbitträger

Fixiere `tau`, `E in F_tau` und `q in Q_tau(E)`. Sei `m(E,q)` das im
Standard-Frey--HCT-Vertrag festgelegte maximale Ideal der integralen
Away-Hecke-Order `T_E`. Definiere zunächst intrinsisch

```text
O_br(E,q)
 := { [g] != [f_E] : es gibt lambda|q mit m_(g,lambda)=m(E,q) }.
```

Die generische Zweigzerlegung aus der α0-Notiz liefert exakt die Paare
`([g],lambda|q)` mit dieser Kontraktion. Im Standardvertrag gilt außerdem

```text
O_br(E,q)=O_exc(E,q).                              (1)
```

Eine Inklusion ist bereits H4: Eine residuale Galois-Isomorphie liefert die
Gleichheit aller Away-Hecke-Werte modulo `lambda`. Für die Gegenrichtung
impliziert `m_(g,lambda)=m(E,q)` dieselbe Spurengleichheit an allen
`ell` außerhalb von `N_E q`. Die Gewicht-2-Neuzelle hat den gemeinsamen
trivialen Nebentyp, also stimmen auch die Determinanten überein;
Tschebotarew und Brauer--Nesbitt geben die Isomorphie der
Semisimplifizierungen. Damit werden weder zusätzliche noch zu wenige
Koeffizientenkörper projiziert.

Setze

```text
r_(E,q)=sum_([g] in O_br(E,q))[K_g:Q].             (2)
```

Da `q in Q_tau(E)`, ist `O_exc(E,q)` nichtleer; folglich `r_(E,q)>=1`.
Mehrere Primstellen desselben `K_g` werden in `(2)` nicht mehrfach als
Feld gezählt, erscheinen aber später sämtlich in der Normbewertung.

## 2. Die lokale Bildorder

Projiziere die feste Order auf den rationalen Frey-Faktor und genau die
Felder aus `(1)`:

```text
pi_(E,q): T_E -> Q x product_([g] in O_br(E,q)) K_g,
T_(E,q)^loc := image(pi_(E,q)).                    (3)
```

Das Bild ist ein endlicher torsionsfreier `Z`-Modul und daher frei. Weil
Tensorieren mit `Q` rechtsexakt ist und die generische Faser von `T_E` das
volle Produkt ihrer Neuformfelder ist, gilt

```text
T_(E,q)^loc tensor Q
  = Q x product_([g] in O_br(E,q)) K_g,
rank_Z T_(E,q)^loc=1+r_(E,q).                      (4)
```

Insbesondere ist die generische Faser étale. Ihre Einbettungen sind die
rationale Frey-Einbettung `theta_0` und genau `r_(E,q)` nicht-freysche
Einbettungen.

## 3. Lokaler Ersttrenner und Gittervermeidung

Für jede nicht-freysche Einbettung `sigma` der Faser `(4)` ordne die guten
Primzahlen `ell` mit

```text
ell does not divide N_E q,
theta_0(T_ell) != sigma(T_ell)
```

aufsteigend und bezeichne die erste mit `ell_(sigma,q)^(1)`. Starke
Multiplizität eins macht sie für das feste Paar endlich, auch nach Entfernung
der endlichen Menge der Primzahlen über `N_E q`. Definiere

```text
Xi_(E,q)^loc=max_sigma ell_(sigma,q)^(1).          (5)
```

Die Vereinigung der gewählten Trenner hat höchstens `r=r_(E,q)` Elemente.
Für jede der `r` Einbettungen ist die Kollisionsgleichung auf dem
Koeffizientengitter eine echte Hyperebene. Im Würfel
`{0,...,r}^|S|` enthält jede solche Hyperebene höchstens
`(r+1)^(|S|-1)` Punkte. Daher ist ihre Vereinigung mit höchstens
`r(r+1)^(|S|-1)` Punkten echt kleiner als der Würfel. Es existieren also
ganze Koeffizienten

```text
0<=c_ell<=r
```

so dass

```text
Theta_(E,q)=sum_(ell in S)c_ell T_ell             (6)
```

die Frey-Einbettung von jeder anderen Einbettung der lokalen Bildorder
trennt. Für `r=1` ist dies das Gitter `{0,1}`; ein `r=0`-Randfall tritt bei
`q in Q_tau(E)` nicht auf.

## 4. Charakteristikableitung und q-Teilbarkeit

Sei `P_(E,q)(X)` das charakteristische Polynom der Multiplikation mit
`Theta_(E,q)` auf der freien Order `(3)` und
`t_(E,q)=theta_0(Theta_(E,q)) in Z`. Dann

```text
P_(E,q)(X)=(X-t_(E,q))H_(E,q)(X),
D_(E,q)^loc
 :=|H_(E,q)(t_(E,q))|
  =|P_(E,q)'(t_(E,q))|
  =product_(sigma!=theta_0)|t_(E,q)-sigma(Theta_(E,q))|
  in Z_(>0).                                      (7)
```

Kollisionen zwischen nicht-freyschen Werten sind unschädlich; nur die
Frey-Wurzel muss einfach sein. Für jedes Zweigpaar
`([g],lambda|q)` liegt wegen des `q`-sicheren Trägers
`Theta_(E,q)(g)-t_(E,q)` in `lambda`. Gruppieren nach
Koeffizientenkörpern gibt

```text
v_q(D_(E,q)^loc)
 >=sum_(([g],lambda) non-Frey branch) f_lambda
 =w_E(q)>=b(E,q)-1.                               (8)
```

Dies zählt auch mehrere passende Primstellen desselben Feldes, denn

```text
v_q(Norm_(K_g/Q)(x))
 =sum_(lambda|q)f_lambda v_lambda(x).
```

Somit gilt lokal

```text
q^w_E(q) divides D_(E,q)^loc.                     (9)
```

Es wird ausdrücklich **kein** einzelnes Element behauptet, dessen Ableitung
gleichzeitig alle Ausnahmeprimzahlen enthält.

## 5. Höhe und lokale Massenmajorante

Delignes Gewicht-2-Schranke liefert an jedem gewählten guten Prim
`|a_ell(E)|,|sigma(a_ell(g))|<=2sqrt(ell)`. Aus
`|S|<=r`, `c_ell<=r` und `ell<=Xi_(E,q)^loc` folgt

```text
|t_(E,q)-sigma(Theta_(E,q))|
 <=4r^2 sqrt(Xi_(E,q)^loc),
D_(E,q)^loc
 <=[4r^2 sqrt(Xi_(E,q)^loc)]^r.                  (10)
```

Jedes `q in Q_tau(E)` besitzt den Frey-Zweig und mindestens einen
nicht-freyschen Zweig, also `b(E,q)>=2`. Daher ist

```text
b(E,q)log q
 <=2(b(E,q)-1)log q
 <=2w_E(q)log q
 <=2r_(E,q)log(4r_(E,q)^2 sqrt(Xi_(E,q)^loc)).   (11)
```

Die endliche Summation der reellen Ungleichungen `(11)` ist unabhängig
davon zulässig, dass `Theta_(E,q)` und `D_(E,q)^loc` mit `q` wechseln:

```text
Mass_E:=sum_(q in Q_tau(E))b(E,q)log q
 <=U_E^loc
 :=2sum_q r_(E,q)
       log(4r_(E,q)^2 sqrt(Xi_(E,q)^loc)).        (12)
```

## 6. Exaktes lokale-Summen-Gate

Entlang der Familie mit `N_E->infinity` gilt

```text
U_E^loc=o(log N_E)                                (13)
```

genau dann, wenn beide nichtnegativen Summenbedingungen gelten:

```text
(LDIM) sum_q r_(E,q)log(2+r_(E,q))=o(log N_E),
(LRAD) sum_q r_(E,q)log Xi_(E,q)^loc=o(log N_E). (14)
```

Für `r>=1` kontrolliert `log(2+r)` sowohl den konstanten Term als auch
`log r`; umgekehrt gilt `log(2+r)<=log 3+log r`. Damit ist `(13)` exakt
äquivalent zu `(14)`. Diese Äquivalenz betrifft nur die explizite
Majorante. Wegen `(12)` ist `(14)` hinreichend für β, aber nicht als
notwendig für β bewiesen.

Mitgliedsweise gelten

```text
r_(E,q)<=d_E-1,
Xi_(E,q)^loc<=Xi_E<=Omega_E.                      (15)
```

Die lokale Route verwendet weniger Feldfaktoren und muss nur `q` statt der
ganzen Menge `Q_tau(E)` aus dem Träger entfernen. Dafür summiert sie
separate Kosten über alle `q`. Deshalb dominiert `(12)` die globale
Majorante der Vorgängernotiz im Allgemeinen weder nach oben noch nach
unten.

## 7. Fortschritt und Restpflicht

Die bisherige globale Dimensionspflicht wird durch eine alternative,
feiner typisierte Route ergänzt:

```text
q-lokaler tatsächlicher Zweigträger
 -> Bildorder vom Rang 1+r_(E,q)
 -> lokaler erster Frey-Trenner Xi_(E,q)^loc
 -> positive ganzzahlige Charakteristikableitung
 -> q^w_E(q) | D_(E,q)^loc
 -> lokale Massenmajorante
 -> Summengates (LDIM)+(LRAD).
```

Offen bleibt die familienuniforme Kontrolle genau dieser lokalen
Koeffizientenkörpergrade und Ersttrenner. Auch eine kleine lokale Majorante
beweist keine Rückrichtung und keine α-Schranke auf der Zellskala.

## 8. Verdikt

```text
Q_LOCAL_BRANCH_CARRIER_EQUALS_EXCEPTIONAL_ORBIT_CARRIER_IN_STANDARD_CONTRACT;
Q_LOCAL_IMAGE_ORDER_AND_CHARACTERISTIC_DERIVATIVE_PROVED;
Q_POWER_DIVISIBILITY_AND_LOCAL_HEIGHT_MAJORANT_PROVED;
SUMMED_LOCAL_DIMENSION_RADIUS_GATE_SUFFICIENT_FOR_BETA;
NO_SINGLE_GLOBAL_D_FROM_LOCAL_ROUTE;
UNIFORM_LOCAL_DEGREE_AND_SEPARATOR_GROWTH_OPEN;
ALPHA_BETA_AND_ABC_OPEN
```
