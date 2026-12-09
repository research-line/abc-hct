# BCM-G3 — Evaluationsprotokoll V1 (EINGEFROREN 2026-08-15)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21960476` · Version v0.3 DOI: `10.5281/zenodo.23095881`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-15 · **Bearbeiter:** LG (Operator-Session, independent-review-pass)
**Status:** EINGEFROREN vor jeder Fall-Lektüre. Änderungen nach diesem Zeitpunkt nur
als datierte NACHTRÄGE mit Begründung; jede Änderung wird im Paper offengelegt und
zählt im Methodenbericht als Protokollabweichung.
**Zweck:** P0-Gate BCM-G3 — Fallauswahl, Kodierhandbuch, Verdiktgrammatik, Konfidenz,
Zweitcheck/Dissens und Revisionsregeln VOR der Auswertung festlegen (TODO Z. 18–20).

---

## 1. Geltungsbereich und Fallauswahl (fixiert durch BCM-G4)

Das Protokoll gilt für genau zwei historische Fall-Audits:

- **F (erwarteter FAIL-Fall):** Wiles 1993, Fermat-Beweisversuch erster Fassung —
  auditiert über Rubin–Silverberg, „A report on Wiles' Cambridge lectures",
  BAMS 31 (1994) / arXiv:math/9407220 (frei; die Lücke wurde vom Autor selbst
  angezeigt — historische Ground Truth).
- **P (erwarteter PASS-Fall):** Prasad, „Volumes of S-arithmetic quotients of
  semi-simple groups", Publ. Math. IHÉS 69 (1989), via Numdam (frei). Der
  Rahmen-Vorbehalt (Audit über einen Transport-/Summationsschritt eines
  akzeptierten Beweises) wird ehrlich benannt.

Begründung der Auswahl: `BCM_G4_TESTFALL_AUSWAHL_2026-08-15.md`. Das kontrollierte
Paar F1↔P2 (Wiles 1993 vs. Wiles–Taylor 1995) ist Ausblick, NICHT Teil dieses
Protokolls.

## 2. Einheit der Analyse und Zeilen-Instanziierung (Hindsight-Kontrolle)

Auditiert wird je Fall der **zentrale Transport-/Brückenschritt**, instanziiert
über die R-Ledger-Zeilen des Br$_\xi$-Zertifikats (mit den Teil-4-Splits R2a/R2b,
R4a/R4b; Zeilensemantik wie in Teil 3/4 publiziert):

| Zeile | Frage (fallneutral) |
|---|---|
| R2a | Ist das Transport-/Übertragungsgesetz explizit ausgeschrieben (Formel/Satz mit Adresse)? |
| R2b | Werden die transportierten Größen mit sichtbarem Umrechnungsfaktor geführt? |
| R4a | Ist der Kompensations-/Normalisierungsmechanismus benannt und lokalisiert? |
| R4b | Ist seine Existenz/Wohldefiniertheit im Text bewiesen (nicht nur behauptet)? |
| R6 | Werden Zweitmodi/Fallunterscheidungen ausgewiesen und symmetrisch behandelt? |
| R8 | Ist die kettenschließende Kompatibilität hergeleitet (nicht gesetzt), und auf welcher Ebene (lokal/global summiert)? |

**Hindsight-Bias-Kontrolle (verbindlich):**
1. Die Instanziierung der Zeilen auf den konkreten Fall (welcher Satz, welches
   Kapitel der Quelle die jeweilige Zeile adressieren müsste) wird VOR der
   Detaillektüre aus Sekundärwissen notiert (G4-Note) und erst danach am Text geprüft.
2. Der Auditor dokumentiert je Zeile, welche Textstelle er ERWARTET zu brauchen,
   bevor er sie sucht.
3. Der PASS-Fall läuft mit identischem Zeilensatz und identischem Verfahren.

## 3. Kodierhandbuch

**Beleg-Standard:** Jede Kodierung braucht ein wörtliches Zitat mit Seiten-/
Abschnittsanker aus der benannten Ausgabe. Paraphrasen sind als solche zu markieren.

**Kodierungen je Zeile (abschließende Liste):**

| Code | Bedeutung |
|---|---|
| `E+` | EXPLIZIT ENTLADEN — der Text erfüllt die Zeile ausdrücklich (Zitat) |
| `E−` | EXPLIZIT NICHT ENTLADBAR — der Text zeigt selbst an, dass die Zeile offen ist |
| `I` | IMPLIZIT — entladbar nur über eine dokumentierte eigene Rekonstruktion (als solche markiert, mit Prämissen) |
| `N` | NICHT ADRESSIERT — der Text behandelt die Zeile nicht |
| `X` | AUSSERHALB SCOPE — Zeile für diesen Fall gegenstandslos (mit Begründung) |

`I` und `N` sind KEINE Fehlerbefunde, sondern Form-/Auditierbarkeitsbefunde
(Teil-4-Disziplin: „the proof as written does not show" wird nie zu „is false").

## 4. Präregistrierte Kernfragen und Erfolgs-/Falsifikationskriterien

**Kernfrage F:** Hätte das Br$_\xi$-Zertifikat, angewandt auf den 1993er Text
(wie von Rubin–Silverberg berichtet), die später vom Autor bestätigte Lücke als
nicht-entladbare Zeile lokalisiert — und welche Zeile?

**Kernfrage P:** Entlädt der publizierte Prasad-Text alle instanziierten Zeilen?

**Das Zertifikat BESTEHT den Methodentest, wenn:**
(a) in F mindestens eine Zeile `E−`/`N` kodiert wird UND diese Zeile der
historisch dokumentierten Lücke entspricht (Euler-System-/Kap.-3-Bindung laut
Rubin–Silverberg); UND
(b) in P keine Zeile `E−`/`N` kodiert wird (zulässige Ausnahme: der in §1
benannte Rahmen-Vorbehalt, sofern als `X` mit Begründung geführt).

**Das Zertifikat SCHEITERT (Methoden-Falsifikation), wenn:**
in F keine Zeile anschlägt; oder die anschlagende F-Zeile die historische Lücke
verfehlt (falsche Adresse); oder in P Zeilen als `E−`/`N` anschlagen, die der
akzeptierte Beweis nach Fachkonsens entlädt (Überempfindlichkeit).

**Präregistrierte Formulierungsgrenze:** Zwei Fälle sind eine Illustration mit
einer Retrodiktion und einer Kontrolle — KEINE Validierungsstatistik. Der
Ergebnisbericht darf „consistent with / inconsistent with the certificate's
design intent" sagen, nicht „validated".

## 5. Konfidenz-Schema (aus Teil 4 übernommen)

Je Zeile drei Achsen, je `hoch/mittel/niedrig`:
- **Q** (Quellenbindung): Zitatqualität, Ausgaben-/Ankergenauigkeit.
- **K** (Kriterienpassung): Wie eindeutig fällt die Textstelle unter die Zeilendefinition?
- **S** (Substanzstatus): Wie sicher ist die Kodierung gegen alternative Lesarten?

## 6. Unabhängiger Zweitcheck und Dissensregel

1. Jedes Fall-Audit wird von einem unabhängigen Zweitprüfer wiederholt, der NUR
   die Quelle + dieses eingefrorene Protokoll erhält (nicht die Erstkodierung).
2. Der Operator vergleicht beide Kodierungen zeilenweise.
3. **Dissensregel:** Zeilendissens wird NICHT harmonisiert, sondern berichtet;
   für das Verdikt zählt die für das Zertifikat UNGÜNSTIGERE Kodierung
   (konservatives Prinzip). Beide Kodierungen erscheinen in der Ergebnistabelle.

## 7. Revisionsregeln

- Nach Einfrieren: keine Änderung an Zeilensatz, Codes, Kernfragen oder
  Erfolgskriterien. Notwendige Präzisierungen nur als NACHTRAG (Datum, Grund,
  Wortlaut alt/neu) — und im Paper als Abweichung offengelegt.
- Verboten ist insbesondere: Neuformulierung der Kernfragen oder der
  Erfolgskriterien NACH Beginn der Quellenlektüre; nachträgliches Hinzufügen
  von Zeilen, die nur einen Fall betreffen.
- Die Reihenfolge der Audits ist festgelegt: erst F, dann P (beide Worker
  starten unabhängig; die Reihenfolge betrifft nur die Operator-Abnahme).

## 8. Ablageplan

- Erstaudit F: `_proof-notes/BCM_AUDIT_F_WILES93_V1_<datum>.md`
- Erstaudit P: `_proof-notes/BCM_AUDIT_P_PRASAD_V1_<datum>.md`
- Zweitchecks: gleiche Namen mit Suffix `_ZWEITCHECK`.
- Ergebnissynthese (Operator): `_proof-notes/BCM_AUDIT_SYNTHESE_V1_<datum>.md`;
  Verdikt-Wortlaut ausschließlich dort und im Paper.
