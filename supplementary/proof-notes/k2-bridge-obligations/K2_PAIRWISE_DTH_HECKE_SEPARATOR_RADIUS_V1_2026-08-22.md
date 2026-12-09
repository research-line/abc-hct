# K2: paarweiser d-ter Hecke-Trenner kontrolliert den doppelten Separationsradius

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 15:00 CEST
**Status:** MITGLIEDSWEISE KOMBINATORISCHE REDUKTION BEWIESEN / UNIFORMES WACHSTUM OFFEN
**Claim-Grenze:** Keine uniforme Schranke für die neuen Trenner,
kein `alpha`-, `beta`-, FAQS-, JBOUND-, CR-2b-b-, L3- oder abc-Beweis.
Kein Compute, Registerbooking, Upload oder Release.

## 1. Ausgangspunkt

Fixiere `E in F_tau`. Sei

~~~text
K_E=T_(E,Q),
d_E=dim_Q K_E
~~~

die generische étale Hecke-Algebra der standardmäßigen Same-Level-Zelle.
Die Vorarbeit definiert den doppelten Separationsradius `Lambda_E` als den
kleinsten Radius, bis zu dem zwei disjunkte, `Q_tau(E)` vermeidende
Primträger existieren, von denen jeder alle verschiedenen Einbettungen von
`K_E` trennt.

Diese globale Optimierungsgröße lässt sich auf ein paarweises
Ordnungsstatistik-Gate zurückführen.

## 2. Paarweise Trennerfolge

Nehme `d_E>=2` an und schreibe `Omega_E` für die Menge der
`Qbar`-Einbettungen von `K_E`. Für jedes ungeordnete Paar
`{sigma,rho} subset Omega_E` liste aufsteigend alle rationalen Primzahlen

~~~text
ell_(sigma,rho)^(1)<ell_(sigma,rho)^(2)<...
~~~

mit

~~~text
ell does not divide N_E,
ell not in Q_tau(E),
sigma(T_ell) != rho(T_ell).
~~~

Starkes Multiplizitätseins macht jede dieser Folgen unendlich: Wären die
Hecke-Eigenwerte zweier verschiedener Einbettungen nur an endlich vielen
guten Primzahlen verschieden, stimmten die zugehörigen Systeme außerhalb
einer endlichen Menge überein.

Definiere den paarweisen `d_E`-ten Trenneradius

~~~text
Pi_E
 =max_({sigma,rho} subset Omega_E)
    ell_(sigma,rho)^(d_E).
~~~

Für `d_E=1` setze `Pi_E=Lambda_E=1`; dann gibt es kein zu trennendes
Einbettungspaar.

## 3. Proposition: Lambda_E <= Pi_E

Für jedes Mitglied der Familie gilt

~~~text
Lambda_E<=Pi_E.
~~~

Genauer existieren zwei disjunkte Träger `S_(E,1),S_(E,2)` mit

~~~text
|S_(E,i)|<=d_E-1,
ell<=Pi_E für ell in S_(E,i),
~~~

die beide alle Einbettungen trennen und nur gute Primzahlen außerhalb von
`Q_tau(E)` enthalten.

### Beweis

Sei `P_E` die endliche Menge aller zulässigen Primzahlen bis `Pi_E`. Nach
Definition von `Pi_E` besitzt jedes Einbettungspaar mindestens `d_E`
verschiedene Trenner in `P_E`.

Konstruiere `S_(E,1)` durch Partitionverfeinerung. Starte mit der
Einblockpartition von `Omega_E`. Solange ein Block mindestens zwei
Einbettungen enthält, wähle ein Paar in diesem Block und einen seiner
Trenner aus `P_E`. Die zugehörige Hecke-Koordinate verfeinert die Partition
strikt. Nach höchstens `d_E-1` Schritten ist die Partition diskret. Also
trennt `S_(E,1)` alle Paare und hat höchstens `d_E-1` Elemente.

Entferne nun `S_(E,1)` aus `P_E`. Für jedes feste Einbettungspaar können
dadurch höchstens `|S_(E,1)|<=d_E-1` seiner mindestens `d_E` Trenner
verloren gehen. Mindestens ein Trenner dieses Paares verbleibt. Folglich
trennt `P_E setminus S_(E,1)` weiterhin alle Einbettungspaare.

Wende dieselbe Partitionverfeinerung innerhalb dieser Restmenge an. Sie
liefert einen zweiten Träger `S_(E,2)` mit höchstens `d_E-1` Primzahlen.
Er ist konstruktionsgemäß von `S_(E,1)` disjunkt. Beide Träger liegen bis
`Pi_E`, sind gut und vermeiden `Q_tau(E)`. Damit erfüllt `Pi_E` den
Definitionsvertrag von `Lambda_E`. □

## 4. Korollar: expliziter Resultanten- und Beta-Transfer

Setze `h_E=binom(d_E,2)`. Proposition 14 der Vorarbeit und
`Lambda_E<=Pi_E` geben unmittelbar

~~~text
D_(E,i)
 <=[4 h_E(d_E-1)sqrt(Pi_E)]^(d_E-1),

G_E^opt
 <=[4 h_E(d_E-1)sqrt(Pi_E)]^(d_E-1),

M_E=sum_(q in Q_tau(E)) b(E,q)log q
 <=2(d_E-1)
   log(4 h_E(d_E-1)sqrt(Pi_E)).
~~~

Für einen festen lokalen Typ `tau` ist daher

~~~text
(d_E-1)
 log(4 binom(d_E,2)(d_E-1)sqrt(Pi_E))
   =o(log N_E)                                      (P)
~~~

ein hinreichendes Wachstumsgate für `beta`. Gröber genügt

~~~text
d_E[log(2+d_E)+log(2+Pi_E)]=o(log N_E).
~~~

Die neue Aussage beweist (P) nicht. Sie ersetzt aber die simultane Suche
nach zwei global trennenden Trägern durch die klarere paarweise Frage:
Wie groß kann die `d_E`-te gute, ausnahmevermeidende Primzahl werden, an
der zwei verschiedene Einbettungen unterschiedliche Hecke-Spuren besitzen?

## 5. Adversariale Grenzprüfung

- **Warum der d-te und nicht nur der erste Trenner?** Der erste Träger darf
  im schlimmsten Fall `d_E-1` Primzahlen verbrauchen. `d_E` paarweise
  verfügbare Trenner garantieren danach noch mindestens einen. Dies
  behauptet keine Optimalität der Zahl `d_E`; sie ist die sichere Schwelle
  für dieses Argument.
- **Ausnahmevermeidung ist eingebaut.** Die Folgen werden erst nach
  Entfernung der Primteiler von `N_E` und der endlichen Menge
  `Q_tau(E)` gebildet. Eine spätere Subtraktion ihrer Kardinalität ist
  deshalb weder nötig noch zulässig.
- **Mitgliedsweise Endlichkeit ist keine uniforme Effektivität.** Starkes
  Multiplizitätseins beweist, dass jede Folge unendlich ist, gibt in der
  verwendeten Form aber keine familienuniforme obere Schranke für ihr
  `d_E`-tes Element.
- **Keine Umkehrung.** Ein kleiner doppelter Separationsradius kann aus
  glücklicher simultaner Trennung entstehen, obwohl einzelne paarweise
  `d_E`-te Trenner groß sind. `Lambda_E<=Pi_E` ist nur die für das
  Beta-Gate benötigte Richtung.
- **Rang-eins-Randfall.** Bei `d_E=1` fehlen außergewöhnliche
  Einbettungspaare; alle Separationsaussagen sind leer und die
  Zweigmasse ist trivial.

## 6. Quellenbindung

- P.-J. Wong, *Refinements of strong multiplicity one for GL(2)*,
  arXiv:2203.10436. Verwendet wird weiterhin nur die qualitative
  Mitglieds-Existenz unendlich vieler trennender guter Primzahlen.
- P. Deligne, *Formes modulaires et représentations l-adiques*,
  Séminaire Bourbaki 355. Die Gewicht-2-Schranke wird ausschließlich über
  die bereits bewiesene Proposition 14 importiert.

## 7. Fortschritt und Restgate

Die bisherige Komplexitätskette lautet nun

~~~text
paarweiser d_E-ter Hecke-Trenner Pi_E
  => doppelter Separationsradius Lambda_E<=Pi_E
  => expliziter Resultantenmajorant
  => bedingtes Beta-Gate.
~~~

Offen bleibt ein HCT-spezifischer uniformer Satz der Form (P) oder eine
schwächere direkte Kontrolle des kanonischen Zweigdefekts
`B_E^br=N_E^{o(1)}`. Ohne ihn folgt weder `beta` noch abc.

## 8. Verdikt

~~~text
PAIRWISE_DTH_HECKE_SEPARATOR_CONTROLS_DOUBLE_SEPARATION_RADIUS;
EXPLICIT_RESULTANT_AND_BETA_TRANSFER_PROVED;
UNIFORM_PAIRWISE_SEPARATOR_GROWTH_BETA_ALPHA_AND_ABC_OPEN
~~~
