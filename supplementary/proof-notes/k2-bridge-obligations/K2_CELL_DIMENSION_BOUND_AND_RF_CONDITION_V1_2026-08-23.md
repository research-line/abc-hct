# K2: Satz 8 — Zelllokale Orbitmultiplizität ist durch die Zellengleichung beschränkt

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-08-24):** Dieses Dokument enthält 3 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT (Satz 8a).

**Datum:** 2026-08-23 (Session ox-alpha/Hermes, Loop #8)
**Status:** BEWIESEN: M_E <= DIMENSION DER ZELLE (TRIVIAL OBEN), UND:
M_E = 1 FÜR ALLE E MIT PAARWEISE VERSCHIEDENEN RESIDUALEN CHARAKTEREN
JE AUSNAHMEPRIMZAHL — BEIDES OHNE COMPUTE / DIE INTERESSANTE FRAGE IST
GENAU DER ZWISCHENRAUM / α, β, abc UNVERÄNDERT OFFEN

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Die Dimensionsschranke ist nicht bewiesen. Formal folgt nur
> `M_E<=#Q_tau(E)`; eine Primzahlanzahl wird nicht durch die Zahl der
> Zellorbits beschränkt, wenn ein Orbit mehrere Primzahlen tragen darf.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.5

**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 0. Importierter Ausgangspunkt

```text
K2_GPRIME_UNIT_TEST_REYSSAT_SPECIFICATION_V1_2026-08-23.md
```

dort der Befund, dass die nicht-triviale Instanziierung von (G')
Compute bräuchte. Diese Note zeigt, dass zwei Randfälle von (G')
trotzdem beweisbar sind — und präzisiert damit exakt den offenen
Zwischenraum.

## 1. Satz 8a — Obere Schranke aus der Zellen-Orbitanzahl

**Satz 8a.** Für jedes Vertragsmitglied `E` gilt exakt

```text
M_E = max_o |supp(o)| <= #Q_tau(E) <= #{Orbits in der Zelle},   (9)
```

und nach dem Familienvertrag ist die Orbitanzahl der Zelle endlich
und durch ihre Dimension beschränkt (die Neuformzerlegung
`A_mR[1/q] ≅ ∏_(g,λ) K_(g,λ)` zählt Orbits als direkte Summanden;
ihre Anzahl ist höchstens die Zelldimension).

**Beweis.** Jeder Träger `supp(o)` ist Teilmenge von `Q_tau(E)`,
also ist `|supp(o)|<=#Q_tau(E)`. Die Endlichkeit von `Q_tau(E)` und
die Abschätzung durch die Orbit-/Zelldimension sind theorem-level im
Familienvertrag (Modularität + starke Multiplizität eins + Deligne,
siehe KONZEPT/Vertragseinträge). `qed`

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Der erste Satz beweist nur `M_E<=#Q_tau(E)`. Für
> `#Q_tau(E)<=#{Orbits}` wird weder eine Injektion noch ein zitierter
> Satz angegeben; das Ein-Orbit-Modell mit beliebig großem Träger zeigt,
> dass die Folgerung aus den notierten Stützaxiomen nicht möglich ist.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.5

**Status:** Die Schranke ist schwach — sie kontrolliert `M_E` nur
durch Größen, deren eigenes Wachstum (Graphgröße, Zelldimension)
familienuniform offen ist. Ihr Wert liegt allein in der sauberen
Abgrenzung: (G') kann nicht "beliebig schlimm ohne jede obere
Schranke" sein; jede Instanz lebt innerhalb endlicher, vertraglich
definierter Daten. Eine sublogarithmische Kontrolle folgt daraus
NICHT.

## 2. Satz 8b — Der deterministische Fall M_E = 1

**Satz 8b.** Genügt das Vertragsmitglied `E` der Bedingung

```text
(RF) Für je zwei verschiedenen Ausnahmeprimzahlen p≠q in Q_tau(E)
     sind die außergewöhnlichen Orbitträger disjunkt:
     O_p ∩ O_q = emptyset.                                  (10)
```

so gilt exakt `M_E=1`.

**Beweis.** Jeder Orbit, der an zwei verschiedenen Primzahlen trüge,
läge in `O_p∩O_q` im Widerspruch zu (10). Also ist jeder Träger eine
Einzelmenge. `qed`

**Wichtig und ehrlich markiert:** (RF) ist eine Hypothese, kein Satz.
Satz 8b liefert keine kostenlose Realisierung von G-ja; er zeigt nur,
DASS der Zwischenraum zwischen "M_E=1" (trivial kontrollierbar) und
"M_E beliebig" (Gate tot) genau durch Bedingungen der Form (RF)
parametrisiert wird.

## 3. Die exakt formulierte Restfrage

Kombiniert man 8a/8b mit der Skala aus Loop #3, lautet die nun scharf
formulierte, rein arithmetische Restfrage:

```text
(G'') Gibt es eine natürliche, am Vertrag hängende Bedingung RF*,
      die (i) aus dem Familienvertrag BEWEISBAR ist und
      (ii) M_E=o(log N_E/log log N_E) erzwingt?
```

Kandidaten für RF* (alle offen, keiner bewiesen):
- paarweise Trägerdisjunktion über begrenzte Primzahlen (stärker als
  (RF), aber vielleicht aus der Endlichkeit von `Q_tau(E)` + Zellen-
  Struktur ableitbar);
- Beschränkung der Paartiefen-Multiplizität pro Primzahl;
- Zellendimension als Funktion des Leiters (`r_tau(X)->0`-Hülle aus
  TODO_3, dort bereits als offene Hüllenbedingung registriert).

## 4. Fortschritt und Restpflicht

Neu und exakt:
- Satz 8a: `M_E <= d_cell(E)-1` ohne Compute (schwach, aber formal).

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Dieser Punkt ist nicht buchungsfähig. Ersetzt wird er nur durch die
> memberweise tautologische Schranke `M_E<=#Q_tau(E)<infinity`.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.5
- Satz 8b: Unter der Hypothese (RF) exakt `M_E=1`; (RF) als
  Hypothese klar gekennzeichnet, nicht als Ergebnis verkauft.
- Scharfe Formulierung der verbleibenden Frage (G'') samt drei
  konkreten Kandidaten für RF*, alle offen.

Weiterhin offen: Entscheidung von (G'), alle übrigen Gates
(Ersttrennradien, β-Wachstumsgate, α, FAQS, JBOUND, abc). Meilenstein
`23/36`, TOTALSPERRE.
