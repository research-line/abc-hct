# BEWEISNOTIZ — Bridge Certificate (`paper_bridge_certificate`)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21925803` · Version v0.3 DOI: `10.5281/zenodo.23090371`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **BEWEISNOTIZ-KONVENTION (.RESEARCH):** Diese Datei ist ein **Register mit Zusammenfassung**, kein Volltext-Speicher. Einzelne Gutachten, Build-Logs, Delta-Prüfungen und JSON-Protokolle liegen in `_results/`, `_review/` und `_claims/`.
> **Normativer Statusrahmen:** Maßgeblich für alle mathematischen und methodischen Aussagen ist das Claim-Register (`_claims/r20_bcert_core_2026-09-24.json`) im strikten D1-Vokabular (`PROVED`, `PARTIAL_RESULT`, `OPEN`, `REFUTED`, `CONDITIONAL`, `SOURCE_REPORTED`, `UNINVENTORIED`).
> **Template/Vorbild:** `_templates/BEWEISNOTIZ_TEMPLATE.md`

- **Projekt:** `.LAB/.HCT/abc_forensik/paper_bridge_certificate` (`N013` / `R20`)
- **Erstellt:** 2026-11-16
- **Letzte Aktualisierung:** 2026-11-16
- **Status:** `PREPRINT` (`v0.3` Zenodo `23090371`, `0 PROVED` / `19 SOURCE_REPORTED` / `1 UNINVENTORIED`)
- **Zugehöriges Konzept:** [KONZEPT.md](KONZEPT.md)
- **Zugehöriger Projektplan:** [PROJEKTPLAN.md](PROJEKTPLAN.md)
- **Claim-Register:** [_claims/r20_bcert_core_2026-09-24.json](_claims/r20_bcert_core_2026-09-24.json)
- **Glossar:** [../GLOSSAR.md](../GLOSSAR.md)

---

## 1. Gesamtlage und Claim-Bilanz

| Kennzahl / Aspekt | Befund | Status (`D1`) | Beleg / Fundstelle |
|---|---|---|---|
| Gesamtanspruch des Papers | Form- und Spezifikationsaudit ($\mathrm{Br}_\xi$), ausdrücklich kein $abc$-Beweis/-Gegenbeweis (`BCERT-001`) | `SOURCE_REPORTED` | `_claims/r20_bcert_core_2026-09-24.json`, `FORSCHUNGSSTAND.md` |
| Sieben Brückenpflichten (`C1–C7`) | Getypte Pflichten inkl. kompatibler Auswertung (`C6`) und Zielhalbgerade (`C7`) ohne Vollständigkeitsbeweis (`BCERT-002`) | `SOURCE_REPORTED` | `BRIDGE_CERTIFICATE_v0_3_{en,ger}.tex`, `_claims/r20_bcert_core_2026-09-24.json` |
| Auditzeilen `R0–R8` + Erweiterung `E8` | Neun Zeilen getrennt von `C1–C7`; `E8` ist getriggerte Erweiterung (`BCERT-003`) | `SOURCE_REPORTED` | `_claims/r20_bcert_core_2026-09-24.json` |
| Chronologie & Rezeptausführung (Case A) | Case A enthält fünf offene Zeilen; Hygiene-vor-R6-Regel nachträglich formuliert (`BCERT-015A`/`B`) | `SOURCE_REPORTED` | `_claims/r20_bcert_core_2026-09-24.json` |
| Gesamtbestand Claim-Register | `19 SOURCE_REPORTED`, `1 UNINVENTORIED` (`BCERT-013`), `0 PROVED` | `UNINVENTORIED` (Restbestand `BCERT-013`) | `TODO.md`, `_claims/r20_bcert_core_2026-09-24.json` |
| Historischer `FORSCHUNGSSTAND`-Consumer | Starke PASS-/Widerlegungsclaims historisch isoliert, nicht als aktuelles Ergebnis freigegeben (`BCERT-016`) | `SOURCE_REPORTED` | `_archive/N013_PRE_INVENTURERNTE_2026-10-01/`, `FORSCHUNGSSTAND.md` |

---

## 2. Abgeschlossene Teilnachweise und Delta-Prüfungen (`v0.3`)

| Schritt / Artefakt | Status | Kernergebnis (1–2 Sätze) | Fundstelle |
|---|---|---|---|
| R20 Q2 Atomar-Review (`independent-review-pass`) | `SOURCE_REPORTED` / Abgenommen als gestufter Q2-Review | Bestätigt Textbindung und Grenzen von `BCERT-001`–`BCERT-016`; erteilt keine mathematische Zertifizierung des Gesamtpapiers. | `FORSCHUNGSSTAND.md`, `_claims/r20_bcert_core_2026-09-24.json` |
| R20-Korrekturdelta `E06`, `E10`, `E11` | Synchronisiert in `v0.3` | Korrigiert Rezept-/Ausführungsformulierung (`E06`), ATS-Anker (`E10`) und $\eta$-Notation (`E11`) bilingual in EN (35 S.) und DE (37 S.). | `_results/INVENTUR_ERNTE_N013_V0_3_SOURCE_DELTA_2026-10-01.json` |
| Technische Schluss- & PDF-QA (`v0.3`) | Verifiziert | Sechs finale Compilerläufe, visuelle Prüfung aller 72 Seiten, hashgleiche Zenodo-Downloads (`23090371`) und offener GitHub PR `#1` belegt. | `TODO.md`, `_results/INVENTUR_ERNTE_N013_V0_3_FINAL_CHECK_2026-10-01.json` |
| DE-EN Sync & Stilchecks (Aug/Sep 2026) | Verifiziert | Zweisprachige Parität, Zitationscheck und Stilprüfung dokumentiert. | `_results/DE_EN_SYNCHRONISATION_2026-08-22.md`, `_review/STILCHECK_GER_2026-09-07.md`, `_review/STILCHECK_EN_2026-09-09.md` |

---

## 3. Offene Beweis-, Spezifikations- und Inventurlücken

1. **`BCERT-013` (`UNINVENTORIED`):** Ein einzelner Claim des R20-Kernregisters steht weiter ohne abgeschlossene Inventurverifikation (`TODO.md`).
2. **Getypte Brückenausarbeitung:** LANA-Objekt-, Repräsentanten-, Auswertungs-, Orientierungs- und Halbgeradenbrücke bleiben als konzeptueller Anschluss offen.
3. **Unabhängige Kontrollen:** Keine `C7`-Positivkontrolle, kein universeller Notwendigkeitsbeweis, keine vollständige Kontrollstudie zu Cases A–D und keine fallweise vollständigen Hygiene-/Suchnachweise.
4. **Abhängigkeitsabgrenzung (Case D):** Der in Case D dokumentierte gerichtete Importweg belegt keinen logischen Abhängigkeitszyklus (`FORSCHUNGSSTAND.md`).
