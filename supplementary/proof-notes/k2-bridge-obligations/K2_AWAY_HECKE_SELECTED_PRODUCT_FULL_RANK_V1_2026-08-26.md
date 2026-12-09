# K2 — Vollrang des ausgewählten Away-Hecke-Produktquotienten

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Inventurhinweis P13 (2026-09-06): Ein neuer kommentierter Nachtrag K-534; ursprüngliche Aussagen nur mit dessen Präzisierung lesen.**

**Datum:** 2026-08-26 07:24 CEST
**Status:** Vollrang-/Produktstruktur unter dem Standard-Frey--HCT-Vertrag BEWIESEN; Normalisierungsindexwachstum OFFEN.
**Claim-Grenze:** Kein Beweis von `(NCI)`, `(CID)`, β, α oder abc. Kein Paper-Build, Upload, Release oder Registerbooking.

## 1. Geschlossener Strukturpunkt

Die Vorgängernotiz
`K2_CONGRUENCE_INDEX_QUOTIENT_AND_NORMALIZATION_SPLIT_V1_2026-08-26.md`
bewies

~~~text
sum_[g] log N(I_(g,Q)) <= log[B_(E,Q):A_(E,Q)],
~~~

hatte für die konkrete Hecke-Anwendung aber noch als Strukturhypothese
offengelassen, dass der ausgewählte rationale Away-Hecke-Quotient das volle
Produkt der verschiedenen Eigenkomponenten ist. Dieser Vollrangpunkt wird
hier geschlossen.

## 2. Setup und notwendige Deduplizierung

Fixiere ein Familienglied `E`. Sei `S_E` die endliche Menge der
Level-, Ausnahme- und anderweitig gesperrten Primzahlen. Im
Standard-Frey--HCT-Vertrag seien

~~~text
f_0=f_E, g_1,...,g_r
~~~

normalisierte cuspidale Eigenformen von Gewicht `2` und trivialem
Nebentypus. `f_0` ist rational. Die `g_i` repräsentieren verschiedene
Galoisorbits tatsächlicher Ausnahmeformen.

Entscheidend ist eine kanonische Vorverarbeitung: Mehrfachvorkommen derselben
cuspidalen automorphen Darstellung, etwa durch alte Kopien auf höherem Level,
werden nach ihrem Away-Eigencharakter dedupliziert. Danach sind sämtliche
ausgewählten Darstellungen paarweise nicht isomorph.

> **NACHTRAG [P 2026-09-06] — KORRIGIERT; K-534**
> Die folgende Vollrangbehauptung mit K_i=Q(aller Fourierkoeffizienten)
> braucht
> kanonische Newforms am exakten Leiter oder eine gesonderte
> Gleichheit mit dem Away-Koeffizientenkörper. Deduplizierung
> automorpher Darstellungen allein reicht bei alten/stabilisierten
> Eigenformen nicht: Die 2-Stabilisierung der rationalen Level-11-Form
> hat U_2=-1±i und Körper Q(i), aber nur rationale Away-Eigenwerte.
> Die Zwei-Einbettungsbehauptung in §3 und Folgerung §4 sind in
> dieser allgemeinen Form falsch. Gültig bleibt Vollrang im Produkt
> der nach Away-Galoisorbits deduplizierten Away-Körper beziehungsweise
> unter dem präzisierten Newformvertrag.
> Keine Widerlegung der tatsächlichen, passend gebundenen New-Zelle
> und keine neue quantitative Index- oder Familienschranke.
> **Beleg:** [P13-Detailreview](../../../../.RH/ROUTENINVENTUR_P13_DETAILREVIEW_2026-09-06.md).


Für `K_i=Q(a_n(g_i):n>=1)` und seinen Ganzheitsring `O_i` sei
`T_Z^(S_E)` die von Eins und den guten `T_p`, `p notin S_E`,
erzeugte integrale Hecke-Algebra auf der direkten Summe der ausgewählten
Eigenkomponenten. Die Auswertung ist

~~~text
ev_Z:T_Z^(S_E) -> Z x product_i O_i,
T |-> (a_T(f_0),(a_T(g_i))_i).
~~~

Bezeichne ihr Bild mit `A_(E,Q)`.

## 3. Produktsatz

**Satz.** Unter den Voraussetzungen aus Abschnitt 2 ist

~~~text
ev_Q=ev_Z tensor Q:
T_Q^(S_E) -> Q x product_i K_i
~~~

surjektiv. Folglich ist `A_(E,Q)` eine Order vollen Ranges in

~~~text
B_(E,Q)=Z x product_i O_i.
~~~

**Beweis.** Basiswechsle nach `Qbar`. Die Koordinatenmenge `X`
besteht aus dem rationalen Frey-Charakter und aus allen komplexen
Einbettungen `tau:K_i->Qbar`. Ein Punkt `(i,tau)` wertet einen guten
Operator durch `tau(a_p(g_i))` aus.

Zwei verschiedene Punkte von `X` liefern verschiedene normalisierte
cuspidale Darstellungen. Für Punkte aus verschiedenen Galoisorbits oder für
den Frey-Punkt folgt dies aus der Auswahl. Für zwei verschiedene
Einbettungen desselben `K_i` wären die zugehörigen konjugierten Formen bei
Gleichheit identisch auf allen Fourierkoeffizienten; da diese
Koeffizienten `K_i` erzeugen, müssten die Einbettungen gleich sein.

Song Wangs S-Version der starken Multiplizität eins besagt: Für zwei
nichtisomorphe unitäre cuspidale Darstellungen existiert auch außerhalb der
vorgegebenen endlichen Menge `S_E` ein unramifizierter Ort, an dem die
lokalen Darstellungen verschieden sind. Im vorliegenden Gewicht-2-Fall mit
trivialem Nebentypus lautet das gute Satake-Polynom

~~~text
X^2-a_p(g)X+p.
~~~

Sein Determinantenterm ist für alle ausgewählten Formen gleich. Lokale
Verschiedenheit erzwingt deshalb verschiedene Spuren `a_p(g)`. Somit trennt
das Bild der Away-Hecke-Algebra je zwei Punkte von `X`.

Es bleibt ein endliches Algebraargument. Sei `C` eine Unteralgebra von
`Qbar^X`, die die Konstanten enthält und die Punkte von `X` trennt. Für
festes `x in X` und jedes `y != x` wähle `f_y in C` mit
`f_y(x)!=f_y(y)` und normiere

~~~text
h_y=(f_y-f_y(y))/(f_y(x)-f_y(y)).
~~~

Dann ist

~~~text
e_x=product_(y!=x) h_y
~~~

bei `x` gleich `1` und bei jedem anderen Punkt gleich `0`. Also
enthält `C` alle Koordinatenidempotenten und ist gleich `Qbar^X`.
Damit ist `ev_Q tensor Qbar` surjektiv. Treue Flachheit beziehungsweise
das Verschwinden des basisgewechselten Kokerns liefert die Surjektivität
bereits über `Q`.

Alle guten Hecke-Eigenwerte sind algebraische Ganzzahlen. Das integrale Bild
`A_(E,Q)` liegt daher in `B_(E,Q)`, enthält Eins und spannt nach
Tensorieren mit `Q` den gesamten Produktraum auf. Es ist folglich eine
Unterorder endlichen Indexes, also eine Order vollen Ranges. ∎

## 4. Away-Erzeugung der Koeffizientenkörper

Als direkte Folgerung ist für jeden ausgewählten Orbit

~~~text
K_i=Q(a_p(g_i):p notin S_E).
~~~

Ein eigener Beweis ergibt sich auch durch Einbettungen: Wäre der von den
Away-Koeffizienten erzeugte Unterkörper echt kleiner als `K_i`, gäbe es
wegen Separabilität zwei verschiedene Einbettungen von `K_i` in
`Qbar`, die auf diesem Unterkörper übereinstimmen. Die zugehörigen
konjugierten Eigenformen wären an allen guten Orten außerhalb `S_E`
gleich und deshalb nach S-Multiplizität eins identisch, im Widerspruch zur
Verschiedenheit der Einbettungen.

Damit ist außerdem die Identifikation der Koordinatendifferenzideale exakt:

~~~text
I_(g,Q)
=(a_p(g)-a_p(f_E):p notin S_E) O_g
=(theta_g(a)-theta_0(a):a in A_(E,Q)) O_g.
~~~

Die Polynom-Teleskopidentität zeigt, dass weitere Elemente der erzeugten
Hecke-Algebra kein größeres Differenzideal erzeugen.

## 5. Auswirkung auf die Normalisierungsindexroute

Die bisherige Strukturbedingung „Vollrang des konkreten ausgewählten
Quotienten prüfen“ entfällt unter dem ausdrücklich genannten Vertrag.
Unbedingt gilt nun

~~~text
sum_[g] log N(I_(g,Q))
<= log[B_(E,Q):A_(E,Q)].
~~~

Der offene Teil der Route ist damit rein quantitativ:

~~~text
log[B_(E,Q):A_(E,Q)]
 = sum_g log[O_g:R_g]
   + log[(Z x product_g R_g):A_(E,Q)]
 = o(log N_E) ?.
~~~

Wangs Satz liefert einen Away-Separator und damit die qualitative
Produktstruktur. Seine effektive Schranke ist polynomial in analytischem
Leiter und Sperrprimprodukt; sie beweist keine sublogarithmische
Normalisierungsindexschranke. Der Vollrangschluss darf deshalb nicht als
`(NCI)`-, β- oder abc-Schluss hochgestuft werden.

## 6. Genaue Gültigkeitsgrenze

1. Bei nichttrivialem oder zwischen den Formen wechselndem Nebentypus muss
   die volle unramifizierte lokale Hecke-Algebra einschließlich
   Determinanten-/Diamantdaten verwendet werden. `T_p` allein trennt dann
   nicht notwendig verschiedene Satake-Polynome.
2. Alte Kopien derselben automorphen Darstellung sind vorab zu
   deduplizieren; lineare Mehrfachheit ist keine neue Produktkomponente.
3. Die Formen müssen cuspidal und die ausgewählten Away-Eigencharaktere
   tatsächlich verschieden sein.
4. Der Satz kontrolliert den Rang und die Endlichkeit des Indexes, nicht
   dessen familienuniforme Größe.

## Quellen

- Song Wang, *Multiplicity One Theorems, S-Version*,
  arXiv:1401.0390v1 (2014), insbesondere Theorem 3,
  https://arxiv.org/abs/1401.0390.
- Lokale, bereits hashgebundene Kopie:
  `_sources/2026-08-26_creative_innovation/Wang_2014_S_multiplicity_one.pdf`,
  SHA-256
  `93c583f9fd47af6b99d13f369d67e97ada2c3909bea08dd79c1a734172d7b038`.
- Interne Vorstufe:
  `K2_CONGRUENCE_INDEX_QUOTIENT_AND_NORMALIZATION_SPLIT_V1_2026-08-26.md`.
