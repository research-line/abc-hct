# K2: effektiver Hecke-Separationsradius und explizites Beta-Gate

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 14:05 CEST
**Status:** MEMBERWEISER HÖHENMAJORANT UND BEDINGTER UNIFORMER TRANSFER BEWIESEN
**Claim-Grenze:** Weder die erforderliche uniforme Separationsradius-Schranke
noch `alpha`, `beta`, FAQS, JBOUND, CR-2b-b, L3 oder abc wird bewiesen.
Kein Compute, Registerbooking, Upload oder Release.

## 1. Ausgangspunkt und neue Zielgröße

Fixiere `E in F_tau`. Sei `K_E=T_(E,Q)` die generische étale Hecke-Algebra
der standardmäßigen Same-Level-Zelle und

```text
d_E=dim_Q K_E.
```

Für `d_E>=2` setze `h_E=binom(d_E,2)`. Definiere den zweifachen
Hecke-Separationsradius `Lambda_E` als das kleinste `L>=2`, für das zwei
disjunkte Mengen `S_(E,1),S_(E,2)` guter rationaler Hecke-Primzahlen
existieren mit

```text
ell<=L,
ell does not divide N_E,
ell not in Q_tau(E),
S_(E,1) intersection S_(E,2)=empty,
```

und jede der beiden Mengen sämtliche verschiedenen `Qbar`-Einbettungen von
`K_E` trennt.

Mitgliedsweise ist `Lambda_E` endlich. Für jedes Einbettungspaar liefert
starke Multiplizität eins unendlich viele gute trennende Primzahlen; das
Entfernen der endlichen Mengen `Q_tau(E)` und des zuerst gewählten Trägers
lässt genügend Primzahlen für den zweiten Träger übrig. Diese Existenz ist
noch keine uniforme Größenschranke für `Lambda_E`.

## 2. Lemma: kleine trennende Linearkombination

Jeder trennende Primträger kann auf höchstens `d_E-1` Primzahlen ausgedünnt
werden, ohne seine Trenneigenschaft zu verlieren.

### Beweis

Starte mit der einen Partition aller `d_E` Einbettungen. Solange ein Block
mindestens zwei Einbettungen enthält, wähle ein Paar in diesem Block und
eine Trägerprimzahl, die das Paar trennt. Die zugehörige Eigenwertkoordinate
verfeinert die Partition strikt. Nach höchstens `d_E-1` Schritten sind alle
Blöcke einelementig. □

Sei nun `S={ell_1,...,ell_m}` ein solcher Träger mit `m<=d_E-1`. Für jedes
Einbettungspaar ist

```text
sum_j c_j(sigma(T_(ell_j))-rho(T_(ell_j)))=0
```

eine echte lineare Hyperebene im Koeffizientenraum. Es gibt höchstens
`h_E` dieser Hyperebenen. Das Gitterwürfelchen

```text
{0,1,...,h_E}^m
```

enthält `(h_E+1)^m` Punkte, während jede echte Hyperebene höchstens
`(h_E+1)^(m-1)` davon enthält. Ihre Vereinigung enthält daher höchstens
`h_E(h_E+1)^(m-1)<(h_E+1)^m` Punkte. Folglich existieren ganze Koeffizienten

```text
0<=c_j<=h_E
```

außerhalb aller Trennhyperebenen. Das Element

```text
Theta=sum_j c_j T_(ell_j)
```

trennt alle Einbettungen und ist ein Primitivelement der vollen generischen
Hecke-Algebra.

## 3. Proposition: expliziter Resultantenmajorant

Für jedes `E` mit nichtleerer Ausnahmemenge existiert ein zulässiges Paar
primitiver Hecke-Elemente auf disjunkten, `Q_tau(E)` vermeidenden Trägern,
dessen Frey-Komplement-Resultanten `D_(E,i)` die Schranke

```text
D_(E,i)
 <= [4 h_E (d_E-1) sqrt(Lambda_E)]^(d_E-1)
```

erfüllen. Daher gilt

```text
G_E^opt
 <= [4 h_E (d_E-1) sqrt(Lambda_E)]^(d_E-1),
```

und für die zweiggewichtete Masse

```text
M_E=sum_(q in Q_tau(E)) b(E,q)log q

M_E
 <= 2(d_E-1)
    log(4 h_E (d_E-1) sqrt(Lambda_E)).
```

### Beweis

Wende das Lemma auf beide Träger in der Definition von `Lambda_E` an und
wähle auf jedem Träger Koeffizienten im Intervall `[0,h_E]` außerhalb aller
Trennhyperebenen. Für jede gute Primzahl liefert Delignes Gewicht-2-Schranke
für jede Galois-Einbettung

```text
|sigma(a_ell)|<=2sqrt(ell).
```

Ist `theta_0` die rationale Frey-Einbettung, so gilt für jede andere
Einbettung `sigma`

```text
|theta_0(Theta)-sigma(Theta)|
 <= sum_(ell in S) c_ell
       (|theta_0(T_ell)|+|sigma(T_ell)|)
 <= 4 h_E (d_E-1)sqrt(Lambda_E).
```

Der Frey-Komplement-Resultant ist das Produkt dieser `d_E-1` von null
verschiedenen Differenzen. Das beweist die Schranke für beide `D_(E,i)`.
Ihr `Q_tau(E)`-primärer ggT ist ein zulässiger Majorant, also ist das
wahlfreie Minimum `G_E^opt` nicht größer.

Aus den bereits bewiesenen Relationen

```text
B_E^br divides G_E^opt,
log B_E^br<=M_E<=2log B_E^br
```

folgt die letzte Schranke. Bei leerer Ausnahmemenge sind alle drei Größen
gleich null beziehungsweise eins und die Aussage ist trivial. □

## 4. Korollar: neues hinreichendes uniformes Beta-Gate

Für einen festen lokalen Typ `tau` genügt die uniforme Bedingung

```text
(d_E-1)
 log(4 binom(d_E,2)(d_E-1)sqrt(Lambda_E))
   = o(log N_E)
```

entlang `N_E->infinity`, um gleichzeitig

```text
G_E^opt=N_E^{o(1)}
```

und damit `beta` zu beweisen. Insbesondere reicht die gröbere, leichter
lesbare Hülle

```text
d_E[log(2+d_E)+log(2+Lambda_E)]=o(log N_E).
```

Dies ist stärker als das exakte Zweigdefekt-Gate, aber es ersetzt den bisher
opaque Resultantenhöhenwunsch durch zwei konkrete arithmetische Größen:
Zelldimension und ersten zweifach verfügbaren Hecke-Separationsradius.

## 5. Adversariale Grenzprüfung

- **Keine Effektivität aus bloßer Dichte:** Positive untere Dichte der
  trennenden Primzahlen garantiert Mitglieds-Endlichkeit, aber ohne einen
  uniformen Beginn der Dichteabschätzung keine familienuniforme obere
  Schranke für `Lambda_E`.
- **Ausnahmeprimvermeidung kostet Radius:** Die endliche Menge
  `Q_tau(E)` darf alle kleinen trennenden Primzahlen enthalten. Ihre bloße
  Endlichkeit kontrolliert den ersten danach verfügbaren Trenner nicht.
- **Die Koeffizientenhöhe ist jetzt kontrolliert:** Die frühere
  Hyperebenenvermeidung war rein existenziell. Der Gitterzählbeweis liefert
  explizit `0<=c_j<=binom(d_E,2)`; die einzige unkontrollierte Höhe steckt
  damit in `Lambda_E` und `d_E`.
- **Keine Umkehrung:** Ein kleiner kanonischer Zweigdefekt erzwingt keinen
  kleinen Separationsradius. Das neue Gate ist hinreichend, nicht äquivalent
  zu `beta`.
- **Keine Alpha-Aussage:** Die lokale Schranke
  `b(E,q)<=d_E^{o(1)}` bleibt von dieser globalen Höhenabschätzung logisch
  getrennt.

## 6. Quellenbindung

- P.-J. Wong, *Refinements of strong multiplicity one for GL(2)*,
  arXiv:2203.10436. Die hier benötigte Mitglieds-Existenz folgt bereits aus
  starker Multiplizität eins; die Dichteverfeinerung wird nicht als uniforme
  Erstprimzahlschranke gelesen.
- P. Deligne, *Formes modulaires et représentations l-adiques*, Séminaire
  Bourbaki 355. Verwendet wird nur die Gewicht-2-Schranke
  `|a_ell|<=2sqrt(ell)` an guten Primzahlen.

## 7. Fortschritt und Restgate

Das optimale Resultantengate besitzt jetzt einen expliziten memberweisen
Höhenmajoranten. Offen bleibt der eigentliche HCT-spezifische Satz

```text
d_E[log(2+d_E)+log(2+Lambda_E)]=o(log N_E)
```

oder eine schwächere direkte Kontrolle von `B_E^br`. Ohne eine solche
uniforme Aussage folgt weder `beta` noch abc.

## 8. Verdikt

```text
HECKE_SEPARATION_RADIUS_FINITE_MEMBERWISE;
SMALL_PRIMITIVE_COEFFICIENTS_AND_EXPLICIT_RESULTANT_MAJORANT_PROVED;
UNIFORM_SEPARATION_RADIUS_GROWTH_BETA_ALPHA_AND_ABC_OPEN
```
