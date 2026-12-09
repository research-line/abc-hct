# BEWEISNOTIZ — Paper A (`PAPER_A__abc_landscape`)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21916900` · Version v2.1 DOI: `10.5281/zenodo.24978074`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **BEWEISNOTIZ-KONVENTION (.RESEARCH):** Diese Datei ist ein **Register mit Zusammenfassung**, kein Volltext-Speicher. Sämtliche Detailberichte, Textlayer-Validierungen, Stilprüfungen, GitHub-Checks und Zweitgutachten liegen in `_results/`, `_review/`, `_sources/` und `_claims/`.
> **Normativer Statusrahmen:** Maßgeblich ist `_claims/paper_ABCA_2026-09-24.json` (D1-Vokabular: `PROVED`, `PARTIAL_RESULT`, `OPEN`, `REFUTED`, `CONDITIONAL`, `SOURCE_REPORTED`, `UNINVENTORIED`) sowie `FORSCHUNGSSTAND.md` und `GAPS.md`.
> **Template/Vorbild:** `_templates/BEWEISNOTIZ_TEMPLATE.md`

- **Projekt:** `PAPER_A__abc_landscape` (`.LAB/.HCT/abc/PAPER_A__abc_landscape`)
- **Erstellt:** 2026-11-16
- **Letzte Aktualisierung:** 2026-11-16
- **Status:** `PREPRINT` (Zenodo `v1.2` live; `v2.0`-Teile im Entwurf)
- **Zugehöriges Konzept:** [KONZEPT.md](KONZEPT.md)
- **Zugehöriger Projektplan:** [PROJEKTPLAN.md](PROJEKTPLAN.md)
- **Claim-Register:** [_claims/paper_ABCA_2026-09-24.json](_claims/paper_ABCA_2026-09-24.json)
- **Glossar:** [../GLOSSAR.md](../GLOSSAR.md)

---

## 1. Kernbefund und Beweisstand (Atlas-Synthese)

| Kernsatz / Route | Inhaltliches Ergebnis | Status (`D1`) | Beleg / Fundstelle |
|---|---|---|---|
| Lokale $\theta$- und $\eta$-Wege (`P-ABCA-O001`) | Lokale $p$-adische $\theta$-Route ist bewertungstrivial; archimedischer $\eta$-Faktor nach $\mathrm{SL}_2(\mathbb{Z})$-Reduktion gleichmäßig beschränkt | `PARTIAL_RESULT` (im Text als `SOURCE_REPORTED` + Luna-Precheck) | `_claims/paper_ABCA_2026-09-24.json#P-ABCA-O001`, `abc_landscape_EN.tex` |
| Geschlossene / unzureichende Kanäle (`P-ABCA-O002`) | Tamagawa-/Komponentenbudgets, Wurzelzahltests, gewöhnliches Level-Lowering und Standard-Mittelwerte liefern keine Frey-Periodenschranke | `SOURCE_REPORTED` (Routenbegrenzung, kein Gesamt-No-Go gegen $abc$) | `_claims/paper_ABCA_2026-09-24.json#P-ABCA-O002`, `FORSCHUNGSSTAND.md` |
| Harter Kernrest auf $M^*$ | Nicht abgeschlossener Kern bleibt Frey-spezifische New-Level-Hecke-/Kongruenz-Sparsity bzw. Perioden-Anti-Konzentration | `OPEN` | `FORSCHUNGSSTAND.md`, `GAPS.md`, `KONZEPT.md` |
| Brückentriage `K1–K5` & FAQS/Reyssat | Isolierung der fünf Brückenpflichten (`K1–K5`) und der drei Barrieren im Reyssat-3863-Korb (inkl. Vojta-Trunkierungslücke) | `PARTIAL_RESULT` / Diagnostik | `_results/DATEN_STRUKTURDESIGN_2026-10-03.md` (Fig. 2 & 3) |
| Externe SOTA-Abgrenzung (2024–2026) | Pasten (`arXiv:2609.17390`, $\log\Delta \ll N\log\log N$ / semistabil $N$), Chocian (`arXiv:2609.26996`, Signatur $(3,5,7)$), Pasten (`2608.23559`), Sahoo (`2608.28117`), Cazorla García et al. (`2605.02632`), Koymans et al. (`2501.17619`) per Volltext-PDF verifiziert; unauffindbare Altzeilen bereinigt | Verifiziert (`PASS`) | `FORSCHUNGSSTAND.md`, `_sources/2026-10-01_forschungsstand/PDF_VALIDATION_2026-10-01.json`, `_sources/CROSSCHECK.md` |

---

## 2. Verifizierte Prüfläufe (`_results/` & `_review/`)

| Check / Lauf | Datum | Ergebnis | Kernnachweis | Bericht |
|---|---|---|---|---|
| LaTeX & PDF Design-Check | 2026-09-26 | `PASS` | EN (29 S.) / DE (32 S.), Kombi (61 S.), 0 Errors/Warnings/Bad-Boxes, 0 `\ufffd` | `_results/LATEX_PDF_DESIGN_CHECK_2026-09-26.md` |
| Stilcheck DE Fachsprache | 2026-09-28 | `PASS` | Genus-/Kasus-Normierung (`Träger`, `Kongruenzmodul`), 1.082 echte UTF-8-Umlaute | `_results/STILCHECK_FACHSPRACHE_DE_2026-09-28.md` |
| Forschungsstand & Quellen-Rektifikation | 2026-10-01 | `PASS` | 7 Open-Access-PDFs (159 S., 2,98 MB) im Textlayer + SHA-256; Heilung `[audit-ticket]` | `_results/FORSCHUNGSSTAND_CHECK_2026-10-01.md` |
| English Style & Academic Register Check | 2026-10-02 | `PASS` | US-Orthographie, Title Casing (22 Überschriften), UTF-8-Diakritika | `_results/STYLECHECK_EN_2026-10-02.md` |
| Daten- & Strukturdesign-Check | 2026-10-03 | `PASS` | Fig. 2 (`fig:shimura_bridge_triage_flowchart`) & Fig. 3 (`fig:faqs_reyssat_corridor`), EN 30 / DE 33 / Kombi 63 S. | `_results/DATEN_STRUKTURDESIGN_2026-10-03.md` |
| DE-EN Synchronisationscheck | 2026-10-03 | `PASS` | 34/34 Abschnitte, 6/6 Tabellen, 3/3 Abbildungen, 48/48 Labels, 33/33 Zitate, 1.147 Umlaute | `_results/DE_EN_SYNCHRONISATIONSCHECK_2026-10-03.md` |
| Research GitHub Check (`abc-hct`) | 2026-10-03 | `PASS` | 1.061 getrackte Pfade sauber (0 interne Leaks), 58/58 Pytest, Ruff 0 Fehler, CI grün | `_review/GITHUB_CHECK_2026-10-03.md` |
| LLM-Muster-Check + Zweitgutachten | 2026-11-01 | `PASS` | 0 Chat-/Rollenmarker, sprachreine `ai_disclosure_STANDARD_{en,de}`, 0 `\ufffd` in 63 S. | `_results/LLM_MUSTER_CHECK_2026-11-01.md`, `_review/ZWEITGUTACHTEN_LLM_MUSTER_CHECK_2026-11-01.md` |

---

## 3. Offene Befunde und vorbereitete `v2.0`-Bausteine

1. **Lesebefund Grafiken/Tabelle (`[C 2026-11-10]`):** Sieben Abweichungen zwischen Abbildungen/`tab:obstruction_taxonomy` und korrektem Fließtext dokumentiert in `_review/BEFUNDE_ABBILDUNGEN_v1.3_2026-11-10.md`; kein Satz- oder Routenstatus betroffen.
2. **Entwurfsblöcke `_v2_sections/` (`2026-11-07`, noch nicht gemergt):**
   - `n1_data_{EN,DE}.tex` (`subsec:n1_data`, `tab:n1_data`)
   - `obstruction_pencil_nef_{EN,DE}.tex` (Parshin–Moret-Bailly / Pencil-Nef-No-Go + Zeile VI in `tab:obstruction_taxonomy`)
   - `direction_lesson_{EN,DE}.tex` (`rem:direction_lesson`, Richtungslehre `P16`)
   - `route_consolidation_{EN,DE}.tex` (**VORLÄUFIG**, enthält offenen `\todo{…}`-Block vor endgültiger Freigabe)
   - `bib_additions.tex` (16 neue `\bibitem`s)
3. **Verknüpfte Dokumentation in `GAPS.md`:** Insbesondere `GAPs 05–08` aus der Oktober-SOTA-Prüfung bleiben für `v2.0` präsent.
