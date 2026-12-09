# K2: Frey-einfache Charakteristikableitung und Ersttrenner-Gate

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 18:36 CEST
**Status:** EIN EINZIGER FREY-SEPARIERENDER TRÄGER UND JEWEILS DER ERSTE PAARTRENNER GENÜGEN FÜR EINE EXPLIZITE β-MAJORANTE / UNIFORMES WACHSTUM OFFEN
**Claim-Grenze:** Keine uniforme Dimensions- oder Ersttrenner-Schranke,
kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder abc-Beweis. Kein Build,
Upload, Release oder Registerbooking.

## 0. Unabhängiger Advisor-Audit und Kontextauflösung

independent-review-pass wurde auf ausdrücklichen Nutzerwunsch über die direkte
independent-review-pass als `independent-review-pass` in der Sitzung
`a467aac2-b52c-436f-9b1d-040a8830c3b1` strikt lesend und ohne Websuche,
Subagenten, Writes oder Builds als adversarialer Auditor eingesetzt. Sein
Rohverdikt war `PASS_WITH_REPAIR`: Der Kern von `(1)` bis `(14)` wurde
bestätigt; drei Voraussetzungen sollten gegen die Vorgängernotizen
abgesichert werden.

Der anschließende kanonische Readback löst alle drei Punkte:

1. Die Trennerfolge `S_(sigma,rho;E)` wurde bereits **nach** Entfernung von
   `Q_tau(E)` definiert, und `Omega_E=Pi_E^log` wird aus genau deren
   Zählfunktion gebildet. Deshalb verwenden `(15)` und `(16)` denselben
   sicheren Primzahlpool; ein zusätzlicher Term `|Q_tau(E)|` wäre falsch.
2. Für jedes `q in Q_tau(E)` liefert die Definition des Ausnahmeprims das
   rationale Frey-Paar und mindestens ein außergewöhnliches Paar, also
   `b(E,q)>=2`. Damit ist der in Abschnitt 5 importierte Sandwich
   `M_E<=2log B_E^br` anwendbar.
3. Die generische Faser `K_E` ist im Standard-Frey--HCT-Vertrag als étale
   gebunden, und sämtliche hier gewählten Trägerprimzahlen sind gut,
   away-vom-Level und außerhalb von `Q_tau(E)`.

Damit lautet das kontextvollständige Auditverdikt `PASS`. Die Ergänzungen
präzisieren Voraussetzungen; sie verändern keine Formel der neuen
Reduktion.

## 1. Ausgangspunkt

Fixiere `E in F_tau`. Sei

```text
T_E subset End_Z(mathcal M_E)
```

die im Standard-Frey--HCT-Vertrag festgelegte endliche torsionsfreie
Away-Hecke-Algebra und

```text
K_E=T_E tensor Q,
d_E=dim_Q K_E.
```

Die generische Faser ist étale. Ihre `Qbar`-Einbettungen entsprechen der
rationalen Frey-Einbettung `theta_0` und den nicht-freyschen
Neuformeinbettungen in der ausgewählten Same-Level-Zelle.

Die bisherigen Resultantenpropositionen verlangten ein primitives
Hecke-Element, das **alle** Einbettungspaare trennt, und konstruierten zwei
disjunkte Träger. Für die intrinsische Zweigmasse ist beides stärker als
nötig. Es genügt, dass ein einziges Element den Frey-Wert von jeder anderen
Einbettung trennt und dass sein Träger die bereits feststehende endliche
Menge `Q_tau(E)` vermeidet.

## 2. Frey-einfache Charakteristikableitung

Nenne ein integrales Hecke-Element

```text
Theta=sum_(ell in S)c_ell T_ell
```

**Frey-separierend**, wenn

```text
theta_0(Theta)!=sigma(Theta)
```

für jede generische Einbettung `sigma!=theta_0` gilt. Kollisionen zwischen
zwei nicht-freyschen Einbettungen sind erlaubt.

Sei `P_Theta^char(X)` das charakteristische Polynom der Multiplikation mit
`Theta` auf der endlichen freien Algebra `T_E`; endlich erzeugt und
torsionsfrei über `Z` impliziert hier frei. Dann liegt
`P_Theta^char` in `Z[X]`. Mit

```text
t=theta_0(Theta) in Z
```

gilt

```text
P_Theta^char(X)=(X-t)H_Theta^F(X),
H_Theta^F in Z[X].                                (1)
```

Weil `Theta` Frey-separierend ist, ist `t` eine einfache Nullstelle des
charakteristischen Polynoms, auch wenn andere Wurzeln untereinander
zusammenfallen. Daher ist

```text
D_E^F(Theta)
 :=|H_Theta^F(t)|
  =|(P_Theta^char)'(t)|
  =product_(sigma!=theta_0)|t-sigma(Theta)|       (2)
```

ein positiver ganzer Integer.

Die volle Primitivität von `Theta` wird für `(1)` und `(2)` nicht benötigt.
Entscheidend ist nur die Einfachheit der ausgezeichneten rationalen
Frey-Wurzel.

## 3. Lokale Zweigbewertung ohne Primitivität

Nehme an, der gute Primträger `S` vermeide `Q_tau(E)`. Fixiere
`q in Q_tau(E)`. Für jeden nicht-freyschen generischen Zweig
`([g],lambda|q)` über dem festen residualen Charakter gilt auf sämtlichen
Away-Hecke-Erzeugern des Trägers

```text
a_ell(g)-a_ell(E) in lambda.
```

Folglich ist

```text
Theta(g)-t in lambda.                              (3)
```

Gruppiert man das Produkt `(2)` nach den Koeffizientenkörpern `K_g`, so
ist es bis auf das Vorzeichen das Produkt der Normen

```text
Norm_(K_g/Q)(Theta(g)-t).
```

Für jeden Zweig liefert daher

```text
v_q(Norm_(K_g/Q)(Theta(g)-t))
 =sum_(lambda|q)f_lambda v_lambda(Theta(g)-t),     (4)
```

und `(3)` trägt mindestens `f_lambda>=1` bei. Mit den bereits definierten
Größen

```text
w_E(q)=sum_(non-Frey branches)f_lambda,
B_E^fd=product_q q^w_E(q),
B_E^br=product_q q^(b(E,q)-1)
```

folgt für **jedes** Frey-separierende `Theta` mit sicherem Träger

```text
v_q(D_E^F(Theta))>=w_E(q)>=b(E,q)-1,
B_E^br divides B_E^fd divides D_E^F(Theta).        (5)
```

Damit genügt ein einziger sicherer Träger. Die frühere zweite, disjunkte
Wahl war nötig, solange ein gewählter Support eine Ausnahmeprimzahl
enthalten durfte. Hier wird `Q_tau(E)` vor der Supportwahl vollständig
entfernt, also ist jedes `q in Q_tau(E)` gleichzeitig sicher für das eine
Element.

## 4. Konstruktion aus jeweils dem ersten Frey-Trenner

Für `d_E>=2` ordne für jede Einbettung `sigma!=theta_0` die guten,
`Q_tau(E)` vermeidenden Primzahlen mit

```text
theta_0(T_ell)!=sigma(T_ell)
```

aufsteigend und bezeichne die erste mit `ell_(theta_0,sigma)^(1)`. Starke
Multiplizität eins, oder stärker die bereits gebundene Wong-Schranke der
unteren Dirichlet-Dichte `1/8`, macht jede dieser Primzahlen endlich.
Definiere den Frey-Ersttrenner-Radius

```text
Xi_E=max_(sigma!=theta_0)ell_(theta_0,sigma)^(1). (6)
```

Für `d_E=1` setze `Xi_E=1`.

Wähle für jede nicht-freysche Einbettung einen solchen ersten Trenner und
vereinige die Wahlen zu `S_E`. Dann gilt

```text
|S_E|<=d_E-1,
ell<=Xi_E für ell in S_E,
S_E intersection Q_tau(E)=empty.                 (7)
```

Auf dem Koeffizientengitter zu `S_E` ist die Gleichung

```text
sum_(ell in S_E)c_ell
 (theta_0(T_ell)-sigma(T_ell))=0                  (8)
```

für jedes `sigma!=theta_0` eine echte lineare Hyperebene. Es gibt höchstens
`d_E-1` solcher Hyperebenen. Im Würfel

```text
{0,1,...,d_E-1}^|S_E|
```

enthält jede echte Hyperebene höchstens
`d_E^(|S_E|-1)` Gitterpunkte: Nach Fixierung aller anderen Koordinaten gibt
es für eine Koordinate mit von null verschiedenem Koeffizienten höchstens
eine Lösung. Die Vereinigung enthält somit höchstens

```text
(d_E-1)d_E^(|S_E|-1)<d_E^|S_E|
```

Punkte. Es existiert daher eine Koeffizientenwahl

```text
0<=c_ell<=d_E-1                                  (9)
```

außerhalb aller Hyperebenen. Das zugehörige `Theta_E^F` ist
Frey-separierend, integral und auf dem sicheren Träger `S_E` getragen.

## 5. Explizite Höhe und direkter β-Transfer

Für jede Einbettung `sigma!=theta_0` gibt Delignes Gewicht-2-Schranke an
den guten Primzahlen

```text
|theta_0(T_ell)|<=2sqrt(ell),
|sigma(T_ell)|<=2sqrt(ell).
```

Aus `(7)` und `(9)` folgt deshalb

```text
|theta_0(Theta_E^F)-sigma(Theta_E^F)|
 <=4(d_E-1)^2 sqrt(Xi_E).                         (10)
```

Das Produkt über die `d_E-1` nicht-freyschen Einbettungen ergibt

```text
D_E^F(Theta_E^F)
 <=[4(d_E-1)^2 sqrt(Xi_E)]^(d_E-1).               (11)
```

Die exakte Zweigdefektabschätzung lautet

```text
log B_E^br
 <=M_E:=sum_(q in Q_tau(E))b(E,q)log q
 <=2log B_E^br
```

Hier wird ausdrücklich der bereits bewiesene Definitionsfakt benutzt:
Jedes `q in Q_tau(E)` besitzt neben dem rationalen Frey-Paar mindestens ein
außergewöhnliches Paar, also `b(E,q)>=2`.

Zusammen mit `(5)` folgt unmittelbar

```text
M_E
 <=2(d_E-1)log(4(d_E-1)^2 sqrt(Xi_E)).            (12)
```

Dies ist eine direkte Majorante für die intrinsische β-Masse. Sie benötigt
weder den optimierten primitiven Resultanteninhalt `G_E^opt` noch zwei
disjunkte globale Träger noch den logarithmisch-ten paarweisen Onset
`Pi_E^log`.

## 6. Exaktes neues Restgate

Für `d_E>=2` setze

```text
Psi_E^F(X)
 =(d_E-1)log(4(d_E-1)^2 sqrt(X)).                 (13)
```

Entlang `N_E->infinity` gilt genau wie in der früheren Spaltungsrechnung

```text
Psi_E^F(X_E)=o(log N_E)
```

genau dann, wenn

```text
(DIM) (d_E-1)log d_E=o(log N_E),
(RAD-F) (d_E-1)log X_E=o(log N_E).                (14)
```

Mit `X_E=Xi_E` ist `(14)` nach `(12)` ein hinreichendes Gate für β.
Für `d_E>=2` ist `Xi_E` eine Primzahl und insbesondere `Xi_E>=2`; zusammen
mit dem konstanten `log 4`-Term deckt dies auch die Rückrichtung der
Äquivalenz in `(14)` ab.
Beispielsweise genügen weiterhin

```text
d_E=o(log N_E/log log N_E),
Xi_E<=(log N_E)^C
```

für eine feste Konstante `C`.

Der neue Radius ist schwächer als die bisherigen simultanen Größen:

```text
Xi_E<=Omega_E=Pi_E^log.                           (15)
```

Falls für ein festes `0<delta<1/8` der bereits definierte natürliche
Zähldefekt `A_E(delta)` endlich ist, liefert dieselbe Zählung nun schon mit
einem Trenner pro Frey-Paar

```text
Xi_E
 <=p_(ceil((A_E(delta)+1)/delta)).                (16)
```

Weder `(DIM)` noch das Wachstum von `Xi_E` oder `A_E(delta)` ist für die
Standard-Frey--HCT-Familie bewiesen.

## 7. Adversariale Grenzprüfung

- **Keine versteckte Primitivität:** Nicht-freysche Wurzeln des
  charakteristischen Polynoms dürfen kollidieren. Das Produkt `(2)` bleibt
  positiv, weil nur die Frey-Wurzel von allen anderen getrennt wird.
- **Charakteristisches statt minimales Polynom:** Die Ganzzahligkeit folgt
  aus der Multiplikation auf der endlichen freien Hecke-Order; ein
  monogener Vollrang-Unterring wird nicht vorausgesetzt.
- **Ein Träger ist wirklich sicher:** `Q_tau(E)` steht vor der Auswahl fest
  und wird vollständig entfernt. Deshalb ist `(3)` für jedes Ausnahmeprim
  gleichzeitig verfügbar.
- **Restklassengrade werden nicht ignoriert:** Sie stehen in `(4)` und
  verstärken nur die Teilbarkeit in `(5)`.
- **Kein Rückvergleich:** Ein kleiner Zweigdefekt erzwingt weder einen
  kleinen `Xi_E` noch eine kleine Charakteristikableitung. `(12)` ist eine
  hinreichende Richtung.
- **Kein α-Schluss:** Die lokale subpolynomielle Kontrolle von `b(E,q)` auf
  der Zellskala bleibt getrennt.
- **Keine uniforme Effektivität aus Dichte:** Wong garantiert die
  memberweise Endlichkeit von `(6)`, nicht sein familienuniformes Wachstum.
- **Rang-eins-Randfall:** Für `d_E=1` gibt es keinen nicht-freyschen Zweig;
  `Q_tau(E)` und die Zweigmasse sind leer beziehungsweise null, und die
  Majorante ist trivial.

## 8. Fortschritt und nächste Pflicht

Die explizite Resultantenroute verkürzt sich auf

```text
erster Frey-vs.-sigma-Trenner Xi_E
 -> ein sicherer Träger mit höchstens d_E-1 Primzahlen
 -> Frey-separierendes, nicht notwendig primitives Theta_E^F
 -> ganzzahlige Charakteristikableitung D_E^F
 -> B_E^br | D_E^F
 -> direkte Majorante (12)
 -> bedingtes β-Gate (14).
```

Die verbleibende arithmetische Kernfrage ist damit kleiner als zuvor:
Benötigt wird eine familienuniforme Kontrolle der Zelldimension und des
**ersten** guten Frey-Trenners, nicht mehr zweier globaler Träger oder des
logarithmisch-ten Trenners für jedes beliebige Einbettungspaar.

## 9. Verdikt

```text
FREY_SEPARATION_NOT_FULL_PRIMITIVITY_SUFFICES_FOR_BRANCH_MASS_MAJORANT;
ONE_Q_SAFE_SUPPORT_AND_FIRST_FREY_PAIR_SEPARATOR_SUFFICE;
CHARACTERISTIC_DERIVATIVE_IS_A_POSITIVE_INTEGER_AND_MAJORISES_BRANCH_DEFECT;
DIRECT_BOUND_M_E_AT_MOST_2_D_MINUS_1_LOG_4_D_MINUS_1_SQUARED_SQRT_XI_PROVED;
UNIFORM_DIMENSION_AND_FIRST_SEPARATOR_GROWTH_OPEN;
ALPHA_BETA_AND_ABC_OPEN
```
