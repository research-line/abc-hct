# K2: Ausnahmeprimträger vermeiden und Resultanten-gcd isolieren

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 08:40 CEST
**Status:** MITGLIEDSWEISE GESCHLOSSEN / UNIFORMES WACHSTUM OFFEN
**Claim-Grenze:** Kein Beweis von α, β, FAQS, JBOUND oder abc. Keine
Familienuniformität, keine effektive Größenschranke für die gewählten
Hecke-Operatoren und kein Upload-/Registerclaim.

## 1. Ausgangspunkt

Für jedes feste `E` ist die Menge `Q_τ(E)` bereits vor der Wahl der zwei
monogenen Hecke-Ordern als endlich bewiesen. Die bisherige Konstruktion wählt
zwei disjunkte endliche Mengen guter Hecke-Primzahlen `S_{E,1},S_{E,2}`, von
denen jede sämtliche Paare verschiedener Einbettungen der generischen
Hecke-Algebra trennt.

Für jedes feste Einbettungspaar liefert starke Multiplizität eins sogar
unendlich viele gute trennende Primzahlen. Der im Manuskript gebundene Satz
von Wong gibt hierfür eine positive untere Dirichlet-Dichte. Das Entfernen
der endlichen Menge `Q_τ(E)` lässt deshalb weiterhin unendlich viele
trennende Primzahlen übrig.

## 2. Satz

Die zwei Träger können mitgliedsweise so gewählt werden, dass

```text
S_{E,1} intersection S_{E,2} = empty,
(S_{E,1} union S_{E,2}) intersection Q_τ(E) = empty.
```

Für die zugehörigen primitiven Elemente `Theta_{E,i}`, ihre
Frey-Komplement-Resultanten `D_{E,i}` und

```text
G_E^exc
  = product_{q in Q_τ(E)} q^min(v_q(D_{E,1}),v_q(D_{E,2}))
```

gilt dann

```text
G_E^exc = J_E^safe
        = Q_τ(E)-primary part of gcd(D_{E,1},D_{E,2}),

L_new^exc(E,q) <= b(E,q)-1
                   <= min(v_q(D_{E,1}),v_q(D_{E,2})),

sum_q L_new^exc(E,q) log q <= log G_E^exc,
sum_q b(E,q) log q <= 2 log G_E^exc.
```

## 3. Beweis

1. `Q_τ(E)` ist endlich und hängt weder von `S_{E,i}` noch von
   `Theta_{E,i}` ab.
2. Für jedes der endlich vielen Paare verschiedener Einbettungen gibt es
   unendlich viele gute Hecke-Primzahlen, an denen ihre Eigenwerte
   verschieden sind.
3. Entferne zuerst `Q_τ(E)`. Wähle anschließend für jedes Einbettungspaar
   eine trennende Primzahl; das ergibt `S_{E,1}`. Entferne zusätzlich
   `S_{E,1}` und wiederhole die endliche Auswahl für `S_{E,2}`. Beide Mengen
   sind endlich, disjunkt und vermeiden den gesamten Ausnahmesupport.
4. Für jeden Index liegt eine ganzzahlige Koeffizientenwahl außerhalb der
   endlich vielen Trennhyperflächen. Das zugehörige `Theta_{E,i}` trennt alle
   Einbettungen und erzeugt daher die volle generische Hecke-Algebra.
5. Für jedes `q in Q_τ(E)` gilt nun gleichzeitig
   `q notin S_{E,1}` und `q notin S_{E,2}`. Das bereits bewiesene lokale
   Normargument kann deshalb auf beide Resultanten angewendet werden und
   liefert
   `b(E,q)-1 <= v_q(D_{E,i})` für `i=1,2`.
6. Minimumsbildung und Summation ergeben die angezeigten Schranken. Die
   Primzahlbewertung des größten gemeinsamen Teilers ist das Minimum der
   beiden Bewertungen; damit ist `G_E^exc` exakt dessen
   `Q_τ(E)`-primärer Teil.

## 4. Adversariale Grenzprüfung

- **Keine Zirkularität:** `Q_τ(E)` wird im Familienvertrag definiert und als
  endlich bewiesen, bevor die Träger gewählt werden.
- **Keine schlechte Hecke-Primzahl:** Alle ausgewählten Primzahlen bleiben
  gut, also außerhalb `N_E`; zusätzlich werden die Koeffizientenprimzahlen
  aus `Q_τ(E)` entfernt.
- **Keine versteckte Uniformität:** Träger und Koeffizienten dürfen von `E`
  und von der endlichen Menge `Q_τ(E)` abhängen. Der Satz gibt weder ihre
  Größe noch die Höhe von `Theta_{E,i}` uniform vor.
- **Kein β-Schluss:** Auch ein gcd kann groß sein. Offen bleibt genau das
  familienuniforme Wachstum
  `G_E^exc=N_E^{o(1)}`.
- **Kein α-Schluss:** Die lokale subpolynomielle Schranke für `b(E,q)` bleibt
  logisch getrennt.

## 5. Fortschritt und nächstes Gate

Die bisherige Safe-Min-Definition musste pro Primzahl noch jene Resultanten
ausblenden, deren Erzeugerträger `q` enthielt. Nach der zulässigen
Trägervermeidung sind beide Resultanten an jeder Ausnahmeprimzahl sicher.
Damit ist das β-Ziel nicht mehr nur auf einen supportabhängigen
Minimaldefekt, sondern auf ein kanonisch lesbares Objekt reduziert:
den `Q_τ(E)`-primären Teil von `gcd(D_{E,1},D_{E,2})` für zwei
mitgliedsweise gewählte primitive Hecke-Elemente.

Das nächste echte Gate ist eine familienuniforme obere Schranke für diesen
gemeinsamen Resultantenfaktor. Die vorliegende Existenzwahl allein liefert
keine solche Schranke.

## 6. Verdikt

```text
EXCEPTIONAL_PRIME_SUPPORTS_CAN_BE_AVOIDED_MEMBERWISE;
SAFE_MIN_EQUALS_Q_PRIMARY_RESULTANT_GCD;
ALPHA_AND_UNIFORM_GCD_GROWTH_REMAIN_OPEN
```
