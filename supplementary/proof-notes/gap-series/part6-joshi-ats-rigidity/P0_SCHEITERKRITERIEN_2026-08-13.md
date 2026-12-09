# P0 — Scheiterkriterien je Reparatur-Position (vor erstem Dispatch)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21952486` · Version v0.3 DOI: `10.5281/zenodo.23093243`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Autor:** independent-review-pass (Operator), 2026-08-13 · **Zweck:** Widerlegungsoffenheit (QUALITY_RULES
G1–G3 sinngemäß): Für jede Position steht VOR der Arbeit fest, was als Scheitern zählt —
damit ein Worker nicht „irgendetwas Plausibles" liefert, sondern gegen ein benanntes
Kill-Kriterium anarbeitet. Zulässige Ausgänge je Position: **(A) beweisfertige eigene
Schließung** (Lemma + Beweis, Import-Ledger), **(B) belegte Zurückführung** auf ein
zitierfähiges klassisches Resultat (exakte Referenz + Passungsnachweis), **(C) dokumentiertes
Scheitern** mit typisierter Restlücke (G/Z/D/N). „Kein Ergebnis" ist KEIN zulässiger Ausgang.

## R6-1 — S8/B-4-Ersatzargument (O-Box-Enthaltensein, Thm 9.11.1)

**Zu zeigen (eine der zwei Routen):**
(i) *Direktroute:* Ein Argument, das aus der Hull-/Log-Shell-Konstruktion (ATS III § 9.10,
Z_p-Modul-Seite) das Enthaltensein einer vollen O_E-Box der Form Ξ = [z] + O_E·t
(III:2270–2275, Bildseite von log_BK) in der unteren Schranken-Menge liefert — mit
expliziter Behandlung des log_BK-Übergangs (wo genau wird die Z_p-Struktur zur
O_E-Struktur, und welcher Satz erlaubt das?).
(ii) *Abschwächungsroute:* Nachweis, dass die Schranken-Kette (9.11.1 → Cor 9.11.1.1 →
6.10.1 → 6.1.1 → Vojta) statt der vollen Box-Maß-Aussage mit einer schwächeren Aussage
auskommt (z. B. Supremum + Volumennormierung), UND dass diese schwächere Aussage aus dem
Text oder elementar folgt.

**Scheiterkriterien (Ausgang C, wenn eines eintritt und nicht behebbar ist):**
- S1.1: Jeder Kandidat für den log_BK-Übergang benötigt eine Stellenselektivität, die
  äquivalent zur offenen λ_y-Auswahlregel (R6-4) ist → Zirkel; als D-Typ dokumentieren.
- S1.2: Die Abschwächungsroute reißt die Kette an einer benannten Stelle (welcher Folgesatz
  braucht wirklich Maß > 0 einer Box statt Nichtleere/Supremum? Zeilengenau belegen).
- S1.3: Ein Gegenbeispiel auf Modellniveau (kleines p, explizites E/Q_p): Hull enthält
  KEINE volle O_E-Box, obwohl alle Textvoraussetzungen erfüllt sind → stärkster Ausgang,
  sofort melden (wäre erster echter Fehler-Nachweis, nicht nur Lücke).

## R6-2 — S17-Restriktionsschritt (Thm 4.6.1, Restriktion auf Σ̃_L′)

**Zu zeigen:** Die R-4-Route aus Teil 5 (P2_SOCKEL § 5) als vollständiger Beweis: Die
Restriktion der Konstruktion auf die Teilmenge Σ̃_L′ erhält die in 4.6.1(1)–(4) behaupteten
Eigenschaften (insb. Verträglichkeit mit der j²-Skalierung und der Produktformel-Nebenbedingung).

**Scheiterkriterien:**
- S2.1: Die Restriktion erzwingt eine Wahl, die im Text nicht getroffen wird und nicht
  kanonisch ist (→ neue D-Lücke, dokumentieren).
- S2.2: R-4 benötigt eine Eigenschaft von Σ̃_L′, die nur per Zitat auf 2023a/2023b gestützt
  werden kann, dort aber nicht bewiesen ist (→ Z-Lücke mit exakter Fundstelle).

## R6-3 — S16-Tiefenreparatur (Cor 4.2.2.4, erzwungene Renormierung)

**Zu zeigen (Stufen):** (1) IL-2 schließen: Die klassischen Starrheitsresultate, auf denen
„forces a suitable (re)normalization" ruhen muss, exakt benennen (Kandidaten: Artin–Whaples-
Approximation/Eindeutigkeit der Bewertungsnormierung, Fortsetzungssatz für Bewertungen,
Produktformel-Starrheit à la Artin–Whaples 1945). (2) Existenz UND Eindeutigkeit der
Renormierung als Lemma mit Beweis. (3) D-3-Verortung: An welchem Objekt (arith(L), Σ_L,
einzelne Stelle) operiert die Renormierung — konsistent über III und IV.

**Scheiterkriterien:**
- S3.1: Existenz beweisbar, Eindeutigkeit NICHT (freier Parameter bleibt) → das Trilemma
  bleibt offen, Zweig (b) bestätigt sich; als D-Typ mit Parameterraum dokumentieren.
- S3.2: Die Starrheitsliteratur erzwingt λ_v-Werte, die dem Gebrauch in § 8 widersprechen
  (h_y würde y-unabhängig) → Zweig (a) bestätigt; Konflikt zeilengenau belegen.
- S3.3: Joshis Antwort (Korrespondenz versandt 13.08.) benennt eine Textstelle, die wir
  übersehen haben → NACHTRAG-Kaskade in Teil 4/5/6, Position ggf. als B-Ausgang schließen.

## R6-4 — λ_y-Auswahlregel (Trilemma-Auflösung)

**Zu zeigen:** Eine präzise Definition der stellenselektiven Auswahlregel + Beweis der
Verträglichkeit mit (i) Produktformel, (ii) R-3-Starrheit, (iii) dem Gebrauch in § 8 /
IV § 1.5 (nicht-triviale y-Abhängigkeit von h_y). Nur sinnvoll NACH R6-3-Ausgang.

**Scheiterkriterien:**
- S4.1: Jede Regel, die (iii) erfüllt, verletzt (i) oder (ii) → die Lücke ist an dieser
  Stelle strukturell (nicht nur textuell); das wäre das zentrale Negativresultat des
  Programms und MUSS als eigenes Resultat ausgearbeitet werden (kein stilles Scheitern).
- S4.2: Regel existiert, ist aber nicht kanonisch (Wahlabhängigkeit der abc-Konstante) →
  dokumentieren, welche Größen der Kette wahlabhängig werden.

## Verfahrensregeln für alle Dispatches

1. Worker erhalten diese Datei als Pflichtlektüre im Auftrag.
2. Jede behauptete Fundstelle wörtlich mit Zeilennummer aus den txt-Quellen zitieren
   (Pfade: `_sources/QUELLEN-VERWEISE.md`).
3. Eigene Beweisschritte elementar halten und jeden Import in den Import-Ledger
   (Typologie G/Z/D/N) eintragen.
4. Kein Ausgang ohne explizite Prüfung der zugehörigen Scheiterkriterien — „Kriterium
   geprüft, tritt nicht ein" ist Teil des Deliverables.
