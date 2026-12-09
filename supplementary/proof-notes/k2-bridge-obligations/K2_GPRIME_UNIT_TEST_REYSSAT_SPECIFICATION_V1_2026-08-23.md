# K2: (G')-Unit-Test am Reyssat-Anker — Trägerauswertung und Reichweite

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-08-24):** Dieses Dokument enthält 2 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: PRÄZISIERT (Abschnitte 1 und 2).

**Datum:** 2026-08-23 (Session ox-alpha/Hermes, Loop #7)
**Status:** UNIT-TEST DEFINIERT UND AN DEN VORHANDENEN ARTEFAKTEN
AUSGERICHTET / AUSWERTUNG SELBST OFFEN (DATEN LIEGEN NICHT IN DIESEM
ORDNER, SONDERN IN DEN REFERENZIERTEN PROJEKTARTEFAKTEN) / α, β, abc
UNVERÄNDERT OFFEN
**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking. Keine
neue Messung; reine Definition der Auswertung gegen eingefrorene Daten.

## 0. Importierter Ausgangspunkt

```text
K2_SUPPORT_DISJOINTNESS_LEMMA_AND_M_E_AS_CLIQUE_PARAMETER_V1_2026-08-23.md
```

dort Frage (G'): Wie groß ist `sup_E max_o|supp(o)|` über die
Vertragsmitglieder? Diese Note definiert den Unit-Test am Reyssat-Anker
und prüft, welche der benötigten Größen aus den bereits eingefrorenen
Artefakten lesbar sind.

## 1. Der Anker und die auszuwertende Größe

Eingefrorener Anker (aus der α0-Instanziierung):

```text
E_R : y² = x(x-2)(x+3^10·109),
N = 240672,  q = 3863,
Zelle: Index 6, Dimension 288; Frey-Faktor Dimension 1.
```

Auszuwerten ist für jeden außergewöhnlichen Orbit `([g],λ)` mit
Unterstützung an `m_R=(3863, T_l-a_l(E_R))`:

```text
supp([g],λ) := {p in Q_tau(E_R): der Orbit ([g],λ) trägt an p},   (7)
M_(E_R) = max |supp([g],λ)|.
```

Wichtig: `Q_tau(E_R)` ist hier die Menge der Ausnahmeprimzahlen des
ANKERS selbst. Für den Unit-Test von (G') genügt zunächst die
Einzelprimzahl-Ausnahme `q=3863`: Dann ist jeder Träger entweder
`{3863}` oder leer, also trivialerweise

```text
|Q_tau(E_R)|=1  =>  M_(E_R) <= 1 <= 2.                      (8)
```

> **NACHTRAG [P 2026-08-24] — PRÄZISIERT**
> Die vorhandenen Artefakte dokumentieren nur den ausgewerteten
> Ausnahmefall `q=3863`; sie belegen nicht, dass die vollständige Menge
> `Q_tau(E_R)` exakt ein Element hat. (8) ist nur konditional zu lesen.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.6

Das ist korrekt, aber inhaltlich leer: Der Einknoten-Fall kann das
Verhältnis-Gate niemals testen, denn Hochkerne brauchen mindestens
drei Trägerknoten.

## 2. Was der Unit-Test tatsächlich braucht

Damit (G') am Anker nicht-trivial wird, muss `Q_tau(E)` als
**mehr-Primzahlen-Menge** instanziiert werden — etwa als
Ausnahmemengen über mehrere q gleichzeitig (q=3863 plus weitere
Same-Level-Trenner-Primzahlen) oder über eine Familie verwandter
Anker mit gemeinsamen Orbits. Genau das liegt NICHT in den
eingefrorenen Artefakten:

> **NACHTRAG [P 2026-08-24] — PRÄZISIERT**
> Zusätzliche Same-Level-Trenner dürfen nicht bloß zu `Q_tau(E_R)`
> hinzugefügt werden; sie müssen zuerst nach der Vertragsdefinition als
> tatsächliche Ausnahmeprimzahlen verifiziert sein. Benötigt werden also
> verifizierte Mehr-Primzahlen-Ausnahmedaten, nicht nur beliebige Trenner.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.6

- Die Projektartefakte (`abc_reyssat_frey_exact_alcell_sage_2026-
  07-13.json` u.a.) belegen Zelle, Dimension und Paartiefe bei
  `q=3863` — sie listen keine Mehr-Primzahlen-Trägerrelationen.
- Eine Erweiterung auf `Q_tau(E_R)` mit mehreren Primzahlen erfordert
  neue Hecke-Daten (Trenner-Primzahlen, deren Orbitträger) und damit
  Compute — der nach Uservorgabe nicht auf dem Laptop laufen darf.

## 3. Ergebnis der Iteration

Der Unit-Test ist jetzt exakt spezifiziert (Größen (7), Kriterium
(8)), aber seine nicht-triviale Instanziierung ist ein Compute-Posten,
kein Beweis-Posten. Gebucht wird daher nur:

(a) **Definition** des Tests inklusive des Trivialitäts-Hinweises:
Der Einfachanker kann (G') weder bejahen noch verneinen; er testet
nur die Konsistenz der Definitionen.

(b) **Compute-Vormerkung** (ohne Autorisierung): Instanziiere
`Q_tau(E_R)` mit mindestens drei Ausnahmeprimzahlen (z.B. 3863 plus
zwei Same-Level-Trennern) und lies `max_o|supp(o)|` aus der
Hecke-Diagonalisierung ab. Erst dieses Datum würde zwischen G-ja und
G-nein am Einzelfall unterscheiden.

(c) **Reichweiten-Grenze:** Auch ein nicht-triviales Ergebnis am
EINZELANKER wäre nur ein Datenpunkt, kein Familienrecht — der
Falsifikationspfad für G-nein braucht eine FAMILIE mit wachsendem
Träger (Loop #5), für G-ja einen uniformen Satz.

## 4. Fortschritt und Restpflicht

Neu gebucht:
- Exakte Spezifikation des (G')-Unit-Tests am Reyssat-Anker inklusive
  des Befunds, dass der Einknoten-Anker die Frage strukturell nicht
  entscheiden kann ((8), inhaltlich leer).
- Identifikation des fehlenden Datums (Mehr-Primzahlen-Orbitträger)
  und Einordnung als Compute-Posten ohne Autorisierung.

Offen unverändert: Entscheidung von (G'), alle übrigen Gates
(Ersttrennradien, β-Wachstumsgate, α, FAQS, JBOUND, abc). Meilenstein
`23/36`, TOTALSPERRE.
