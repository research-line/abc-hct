# BCM — Operator-Synthese der Fall-Audits (V1)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21960476` · Version v0.3 DOI: `10.5281/zenodo.23095881`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-15 · **Verfasser:** LG (Operator-Session, independent-review-pass)
**Grundlage:** Eingefrorenes Protokoll `BCM_G3_EVALUATIONSPROTOKOLL_V1_2026-08-15.md`;
vier Audit-Notes (Erstaudit + unabhängiger Zweitcheck je Fall, Nichtlese-Abgrenzung
je bestätigt): `BCM_AUDIT_F_WILES93_V1_2026-08-15{,_ZWEITCHECK}.md`,
`BCM_AUDIT_P_PRASAD_V1_2026-08-15{,_ZWEITCHECK}.md`.
**Rolle dieser Note:** Einzige Stelle des Methodentest-Verdikts (Protokoll §8).

---

## 1. Zeilenweiser Dissensvergleich (Protokoll §6)

**Fall F (Wiles 1993 via Rubin–Silverberg):**

| Zeile | Erstaudit | Zweitcheck | Dissens | Konservativ zählt |
|---|:--:|:--:|:--:|:--:|
| R2a | E+ | E+ | — | E+ |
| R2b | E+ | E+ | — | E+ |
| R4a | E+ | E+ | — | E+ |
| **R4b** | **E−** | **E−** | — | **E−** |
| R6 | E+ | E+ | — | E+ |
| R8 | E− | I | **ja** | I |

**Fall P (Prasad, Publ. IHÉS 69):**

| Zeile | Erstaudit | Zweitcheck | Dissens | Konservativ zählt |
|---|:--:|:--:|:--:|:--:|
| R2a | E+ | E+ | — | E+ |
| R2b | E+ | E+ | — | E+ |
| R4a | E+ | E+ | — | E+ |
| R4b | E+ | E+ | — | E+ |
| R6 | I | E+ | **ja** | I |
| R8 | E+ | E+ | — | E+ |

Konkordanz 5/6 je Fall; beide Dissense betreffen Randzeilen und werden — der
Dissensregel folgend — NICHT harmonisiert, sondern hier ausgewiesen; für das
Verdikt zählt je die für das Zertifikat ungünstigere Kodierung (F/R8: I, also
keine zweite Feuerung; P/R6: I statt E+). Bemerkenswert: Der F/R8-Dissens
trifft exakt die Zeile, die das Erstaudit selbst als abgeleitete Folge von R4b
(nicht als unabhängige Feuerung) markiert hatte — der Dissens bestätigt diese
Selbst-Einschränkung.

## 2. Prüfung der präregistrierten Kriterien (Protokoll §4)

**Kriterium (a) — FAIL-Fall:** „mindestens eine Zeile E−/N, UND diese Zeile
entspricht der historisch dokumentierten Lücke (Euler-System-/Kap.-3-Bindung)."
→ **ERFÜLLT, konkordant über beide Prüfer:** R4b ist in beiden Audits E−, mit
derselben Belegstelle („his construction of a suitable Euler system … not yet
complete"). Die Adresse sitzt an der Naht R4a(E+)/R4b(E−): Mechanismus benannt,
Existenz offen — exakt die Stelle der historischen Reparatur 1994/95.

**Kriterium (b) — Kontrollfall:** „keine Zeile E−/N (I ist unkritisch;
Rahmen-Vorbehalt als X zulässig)." → **ERFÜLLT, konkordant:** 0× E−, 0× N in
beiden Audits; der Rahmen-Vorbehalt musste nicht in Anspruch genommen werden.
Keine Überempfindlichkeit (das präregistrierte Falsifikationskriterium griff
nicht).

**Trennschärfe-Befund (über die Kriterien hinaus, aus beiden F-Audits):** Die
Feuerung ist eng (eine unabhängige Zeile plus abgeleitete Folge), nicht diffus;
vier Zeilen entladen explizit. Im Kontrollfall zeigt der Text an R2b und R8
positiv genau das Verhalten (sichtbarer Faktor; adressierte Gleichungskette
statt „folgt formal"), dessen Fehlen die Zeilen andernorts anzeigen.

## 3. Methodentest-Verdikt

**Das Br$_\xi$-Zertifikat BESTEHT den präregistrierten Methodentest:** In der
Retrodiktion lokalisiert es die vom Autor bestätigte Lücke des 1993er-Beweisstands
als einzige unabhängig feuernde Zeile (R4b), und in der Kontrolle erzeugt es
keinen Fehlalarm. Ergebnisformel für das Paper (präregistrierte
Formulierungsgrenze, Protokoll §4): *„consistent with the certificate's design
intent"* — NICHT „validated". Zwei Fälle sind eine Illustration mit einer
Retrodiktion und einer Kontrolle, keine Validierungsstatistik.

## 4. Reichweitengrenzen (aus den Audits übernommen, im Paper auszuweisen)

1. **Berichtsebene (F):** Auditiert wurde der 1993er-Beweisstand, wie von
   Rubin–Silverberg berichtet — nicht das unveröffentlichte Originalmanuskript.
   Der Bericht erschien nach Bekanntwerden der Lücke; der Wert der Retrodiktion
   hängt an der VOR der Lektüre fixierten Zeilen-Zuordnung (beide Audits haben
   Vorregistrierung, das Erstaudit zusätzlich eine Codevorhersage, der
   P-Erstaudit einen mtime-Nachweis).
2. **Retrodiktion, keine Vorhersage:** Der historische Ausgang war beiden
   Prüfern bekannt; die Falsifizierbarkeit lag in der Adresswahl (benannter
   Zweitkandidat R2a feuerte nicht; diffuses Feuern trat nicht ein).
3. **Kontrollfall-Asymmetrie:** Prasad ist ein akzeptierter Beweis mit vom
   Autor deklarierter Funktionenkörper-Asymmetrie (Grund des konservativen I
   bei R6); das Audit betrifft den Transportschritt, nicht das ganze Paper.
4. **Interrater-Reliabilität:** 10/12 Zeilen konkordant; die zwei Dissense sind
   dokumentiert und verdiktsneutral.

## 5. Konsequenzen

- **Teil-2-Paper:** Sektion 4 (Fallstudien) kann jetzt aus den vier Notes +
  dieser Synthese geschrieben werden; Verdikts-Wortlaut ausschließlich aus §3.
- Das kontrollierte Paar F1↔P2 (Wiles 1993 vs. Wiles–Taylor 1995) bleibt
  Ausblick (G4-Entscheid).
- Offen vor Manuskript: BCM-G5 (RH/Tomograph-Gate) und die G6–G8-Schemaarbeit.
