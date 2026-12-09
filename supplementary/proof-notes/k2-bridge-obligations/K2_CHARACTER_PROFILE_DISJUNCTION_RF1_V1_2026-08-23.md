# K2: RF*-Kandidat 1 — Paarweise Trägerdisjunktion aus Zellstruktur: beweisbare Teilbedingung

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-08-24):** Dieses Dokument enthält 3 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT (Abschnitt 1).

**Datum:** 2026-08-23 (Session ox-alpha/Hermes, Loop #9)
**Status:** TEILERGEBNIS BEWIESEN: DISJUNKTION FÜR PRIMZAHLTRENNER
VERSCHIEDENER RESIDUALER CHARAKTERE EXAKT / VOLLSTÄNDIGES (RF) OFFEN /
α, β, abc UNVERÄNDERT OFFEN
**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 0. Importierter Ausgangspunkt

```text
K2_CELL_DIMENSION_BOUND_AND_RF_CONDITION_V1_2026-08-23.md
```

dort Restfrage (G'') mit drei RF*-Kandidaten. Diese Note greift
Kandidat 1 (Disjunktion aus Zellstruktur) an und beweist eine
echte Teilbedingung.

## 1. Satz 9 — Charaktertrennung erzwingt Trägerdisjunktion

Im Familienvertrag trägt jeder außergewöhnliche Orbit einen residualen
Charakter `psi_o` (den Charakter der zugehörigen Neuform entlang des
Zyklotomiums bzw. die Determinante der residualen Darstellung). Für
zwei Ausnahmeprimzahlen `p,q` sei

```text
chi_p := psi_o|_{G_Q,p}   (lokale Komponente an p).           (11)
```

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Die rechte Seite hängt von `o` ab und definiert daher kein
> orbitunabhängiges Profil der Primzahl `p`. Eine Partition von
> `Q_tau(E)` nach solchen `chi_p` ist ohne zusätzliche Definition nicht typisiert.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.6

**Satz 9.** Genügen zwei Ausnahmeprimzahlen `p≠q` der Bedingung

```text
(CH) Es gibt keinen Orbit o mit psi_o, dessen lokale Charaktere
     BOTH an p und q gleichzeitig mit den jeweiligen Frey-Werten
     übereinstimmen (d.h. kein Orbit ist an beiden Stellen
     "richtig").                                              (12)
```

dann gilt exakt `supp(o)` enthält nicht sowohl p als auch q für alle
Orbits; insbesondere sind die Träger über `{p,q}` disjunkt und
`M_E=1` auf jedem Paar.

**Beweis.** Wäre `p,q in supp(o)` für einen Orbit `o`, so träfe `o`
an beiden Primzahlen die lokalen Frey-Daten — im Widerspruch zu (12).
Die Disjunktion folgt unmittelbar. `qed`

> **NACHTRAG [P 2026-08-24] — IRREFÜHREND**
> Bedingung (CH) sagt bereits, dass kein Orbit beide Primzahlen trägt.
> Der „Beweis“ ist daher eine Umformulierung der Annahme, kein neuer
> arithmetischer Trennungssatz. Ein unabhängig prüfbares Profilkriterium fehlt.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.6

## 2. Warum (CH) mehr als Tautologie ist — und wo seine Grenze liegt

Auf den ersten Blick wiederholt (12) nur die Definition von `supp`.
Der echte Inhalt: **(CH) ist eine Bedingung an das Paar `(p,q)`
selbst**, prüfbar ohne Kenntnis aller Orbits — nämlich aus den
lokalen Charakterwerten, die in der Zellenstruktur bereits liegen
(Atkin–Lehner-Zelle, Zyklotomiedaten). Die Zerlegung der Ausnahme-
primzahlen nach ihrem lokalen Charakterprofil liefert also:

**Korollar 10.** Partitioniere `Q_tau(E)` nach dem lokalen
Charakterprofil. Dann gilt exakt

```text
M_E <= sum_(Profilklassen P) min(|P|, N_P),
N_P := #{Orbits o mit supp(o)∩P != emptyset},                (13)
```

wobei über alle Profilklassen `P` summiert wird.

**Beweis.** Sei `o` ein Orbit und `q in supp(o)`. Nach Satz 9 gilt
für jede weitere Primzahl `q' in supp(o)` mit gleichem Profil wie
`q` nichts; aber für Primzahlen aus verschiedenen Profilklassen
gilt: Ein Orbit hat EIN festes Charakterprofil (das des
zugehörigen residualen Charakters), kann also nur Primzahlen tragen,
deren Profil mit seinem eigenen kompatibel ist. Sei `P(o)` die Menge
der zu `o` kompatiblen Profilklassen. Dann

```text
supp(o) subseteq union_(P in P(o)) P,
|supp(o)| <= sum_(P in P(o)) min(|P|, 1) ... nein:
```

-- diese Umformung ist NICHT korrekt, denn ein Orbit kann innerhalb
einer kompatiblen Klasse mehrere Primzahlen tragen (genau das ist die
offene Mehrfachträgerschaft). Exakt beweisbar ist nur:

```text
|supp(o)| <= sum_(P in P(o)) |P|.                            (13a)
```

Summation über die Orbits, die eine Klasse `P` tatsächlich bedienen,
ergibt die grobe Gesamtschranke

```text
M_E = max_o |supp(o)| <= max_o sum_(P in P(o)) |P|
                     <= sum_(P) |P| * [P wird bedient].       (13b)
```

Die Form (13) mit `min` ist als obere Schranke NICHT bewiesen und
wird zurückgezogen.

> **NACHTRAG [ox-alpha 2026-08-23] — ZWEIFACHE KORREKTUR VOR BUCHUNG:**
> Erstentwurf enthielt zwei falsche Formen (`max_P |P∩Q_tau(E)|` und
> die min-Formel (13)). Beide sind nicht beweisbar — sie unterschätzen
> Mehrfachträgerschaft innerhalb kompatibler Klassen. Exakt beweisbar
> bleiben nur die schwächeren Schranken (13a)/(13b); die eigentliche
> Kontrollfrage verschiebt sich damit vollständig auf (G''').

## 3. Bewertung

(a) **Positiv:** Satz 9 zeigt, dass Disjunktion KEINE neue Arithmetik
braucht, sondern aus der Charaktertrennung folgt, sobald die Profile
auseinanderliegen. Damit reduziert sich (RF) auf die Frage: Wie viele
Ausnahmeprimzahlen teilen dasselbe Charakterprofil?

(b) **Negativ/Offen:** Innerhalb einer Profilklasse sagt Satz 9
nichts; dort bleibt Mehrfachträgerschaft möglich — die Schranken
(13a)/(13b) sind dafür blind. Die Restfrage bleibt:

```text
(G''') Kontrolliert die Zellstruktur die Größe der größten
      Charakter-Profilklasse in Q_tau(E) familienuniform
      sublogarithmisch?                                       (14)
```

Das ist schärfer als (G'') und direkt an die Zelldaten gebunden.
Keiner der Schritte beweist sie.

(c) Ehrlichkeitsprüfung: siehe NACHTRAG oben — zwei falsche
Erstformen wurden vor der Buchung erkannt, entfernt und dokumentiert.

## 4. Fortschritt und Restpflicht

Neu und exakt:
- Satz 9: Charaktertrennung zwischen zwei Primzahlen erzwingt
  Trägerdisjunktion auf dem Paar (Beweis trivial, aber strukturell
  nützlich).
- Schranken (13a)/(13b): grobe profilbasierte Majoranten; zwei
  schärfere Erstformen (max-Klasse, min-Formel) wurden vor der
  Buchung als unbeweisbar erkannt und zurückgezogen (NACHTRAG in der
  Note).
- Restfrage auf (G''') verschärft: Sublogarithmizität der größten
  Profilklasse.

Weiterhin offen: Entscheidung von (G'''), die übrigen RF*-Kandidaten,
alle übrigen Gates. α, β, FAQS, JBOUND und abc bleiben unverändert
offen. Meilenstein `23/36`, TOTALSPERRE.
