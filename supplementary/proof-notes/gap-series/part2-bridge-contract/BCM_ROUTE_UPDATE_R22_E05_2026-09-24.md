# BCM-Routen-Nachtrag R22-E05 (2026-09-24)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21960476` · Version v0.3 DOI: `10.5281/zenodo.23095881`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

MARKER: BCM-R22-E05-ROUTE-20260924
ASSESSMENT_VERSION: 2
SCOPE: Teil 2 BridgeContract Method, C7-Abbildungsast und BCM-G6–G11; kein abc-/IUT-Beweisreview
RANKING_SCOPE: Die sechs offenen BCM-Methodenrouten G6–G11 werden neu bewertet; RH/abc/Zookeeper, fremder Teil-6-Beweis, Paperreparatur und Publikation bleiben außerhalb der Phase-1-Arbeit. Der C7-Abbildungsast ist kein aktiver positiver Beweiszweig mehr.
GLOBAL_GOAL: active
EVENT: COUNTEREXAMPLE_TARGET
EVIDENCE: `R22-FINAL-AUDIT-20260924-01.md` §E05 und EN-TeX Z. 319–320 / DE-TeX Z. 361–362: Identitätsmodell auf `R`, `x=y=1`, Residual `0`, `τ=0`, Ziel `(-∞,0]` erfüllt die im Bild genannten Voraussetzungen und verletzt dessen Schluss. Nur die H1–H3/umbenannte-H4-Implikation ist widerlegt; Definition 2.1 mit H1–H5 nicht.
PROOF_PROXIMITY: Weder die bedingte H1–H5-Definition noch ein BCM-Routen-Gate beweist einen abc-/IUT-Satz. Für einen belastbaren BCM-Methodenanspruch fehlen konsistente Bild-/Text-Hypothesen, versionsgetreue Zeilen, unabhängige Quellen-/Kodierprüfung und eine breitere Fallbasis.
SUCCESS_OUTLOOK: Die Phase-2-Korrektur des Bildschlusses ist lokal klar prüfbar, aber ohne Freigabe derzeit gesperrt. G11-Objektvergleich und G7-Fixture sind lokal gut prüfbar; allgemeine mathematische oder empirische Validität bleibt ungewiss (niedrige Konfidenz).
INNOVATION: Der Gegenmodelltest ist elementare logische Gegenprüfung, kein neues Prinzip. G7/G8 verbinden bekannte Versions- und DAG-/Schemaideen; G11 ist eine neue Anwendung auf den LANA-Zwischenbericht, keine bewiesene Konvergenz.
IDEA_REVIEW: 2026-09-24 `IDEENSPEICHER.md`, `ROUTENKARTE.md`, F/P-Audits, Synthese, EN/DE-Bild und Review-Report abgeglichen. Keine neue mathematische Idee in dieser Etappe; `BCM-I22-01` bleibt eine versionsbewusste Fixture-Idee. Das E05-Gegenmodell wird ihr Negativtest für ausgelassene Zielschranken.
ROUTE_LINKS: G7/G8 teilen die Version/Provenienz-Struktur, erben aber keinen C7-PASS; ihre offene Brücke ist die objekt-, quantor- und richtungstreue T/F-Zuordnung. G11↔C7 verlangt erst den (9-1)-Objekt-/Domänen-/Quantorenvergleich ohne zirkulären Import. Keine neue bewiesene Verknüpfung.

## Neue operative Rangfolge

1. C7-Integritätsgate als **Projekt-/Release-Sperre**, nicht als in Phase 1 ausführbare Beweisroute: Abb. 1 und Verbraucher dürfen keinen positiven H1–H5-Schluss aus H1–H3/Restlast übernehmen.
2. G11 bleibt innerhalb der aktuell erlaubten BCM-Forschungsrouten operativer Rang 1, danach G7, G9, G8, G6, G10. Das E05-Ereignis verändert die Sperr- und Prüfpriorität, nicht die Evidenz für LANA.

| Route | Beweisnähe | Erfolgsaussicht lokal / global | Innovation | Evidenz / Unsicherheit | nächstes Minimalgate | Sprungbedingung |
|---|---|---|---|---|---|---|
| G11 LANA-Crosswalk | Nahe an einem derzeit überdehnten Anwendungssatz; (9-1) offen | Objektvergleich gut prüfbar / Beweisbrücke ungewiss | Anwendung, kein neues Prinzip | GAPS-G11, LANA §§9–10; geringe globale Konfidenz | Für (9-1) versus C7 Objekte, Domänen, Quantoren, Richtung und fehlende Prämissen in einer Quellentabelle fixieren | Nicht quellengedecktes Feld: G11 offen lassen, zu G7 wechseln |
| G7 Versions-DAG | Nah an Dokument-/Abhängigkeitskonsistenz, fern von Wahrheit | Fixture lokal testbar / allgemeine Robustheit offen | Bekannte Kombination | v1-T/v1-F-Crosswalk; E05 zeigt Hypothesendrift | Fixture für T-R6→F-R8, T-R8→F-R6a/b, T-R4b→kein direktes Äquivalent plus H5-Verlust prüfen | Nicht erkannte Fehlübertragung: G7 als Designblockade, kein Import |
| G9 Fallbasis | Nötig für Reliabilität; N=2 unzureichend | Dritter Fall möglich / Provenienz und Textsortenvergleich offen | Bekannte Erweiterung | F-Audit §5/L10: F Survey, P Primärtext | Vor einer dritten Kodierung Quellenart, Codierregeln, unabhängigen Prüfer und externen Zeitanker festlegen | Fehlt eine dieser Bindungen, keine Rate schätzen; zu G7 |
| G8 DSL | Nah an maschinenlesbarer Struktur, fern von mathematischer Wahrheit | Schema lokal machbar / fachliche Validität offen | Versionsbewusste Kombination | GAPS-G8, G7-Vorbedingung | Minimales Schema einer Zeile mit Version, Quelle, Hypothesen und expliziter Nicht-Äquivalenz gegen E05-Fixture validieren | Setzt Schema H5 implizit voraus oder gleich, zurück zu G7 |
| G6 Semantikcheck | Wichtig für Text/Form-Treue | Einzelpaar prüfbar / Generalisierung offen | Bekannte Anwendung | GAPS-G6, E05 als Negativfall | Eine natürliche C7-Bildbehauptung gegen vollständige H1–H5-Form mit Gegenmodell prüfen | Semantische Drift: manuelle Quelle/Version statt PASS |
| G10 Checkliste | Nachrangig; selbst kein Beweis | Redaktionell leicht / Wirksamkeit unbekannt | Bekannter Prozesstransfer | GAPS-G10 | Ein-Seiten-Liste an E05 und einem Kontrollfall auf unterscheidbare Meldungen testen | Nur generische Hinweise: G10 zurückstellen |

RANK_1: G11 innerhalb der Forschungsrouten; vorgelagert C7-Integritäts-/Release-Sperre
NEXT_GATE: (9-1)-zu-C7-Quellentabelle für Objekte, Domänen, Quantoren, Schlussrichtung und fehlende Voraussetzungen; erst nach separater Phase-2-Freigabe C7-Bildreparatur testen
JUMP_IF: Sobald ein (9-1)-Zuordnungsfeld unbelegt bleibt, G11 offen halten und zum G7-Fixture-Gate wechseln; niemals aus Analogie einen IUT-/BCM-PASS ableiten
CLAIM_BOUNDARY: Widerlegt ist der abgebildete Schluss ohne H5, nicht Definition 2.1 mit H1–H5 und nicht die allgemeine Möglichkeit eines C7-Lemmas. F/P-Codes sind wegen Survey-/Primärtext-Asymmetrie keine gleichartigen statistischen Beobachtungen.
GUARD_READBACK: Eigener `<concurrency-guard>` mit Fence `1790248888532696` am 2026-09-24 während R22-Nacharbeit gelesen; bleibt bis Review-Endabnahme/administrativem Readback, noch nicht freigegeben.
DOCUMENTATION: `TODO.md` R22-S1–S5, `GAPS.md` G4, `FORSCHUNGSSTAND.md`, `ROUTENKARTE.md` (historische Vor-E05-Wasserlinie) und dieser append-only Nachtrag; Paper/TeX/PDF unverändert.

## Nicht ausgeführt / nicht beansprucht

- Keine Paper-/PDF-Reparatur, Build-, Upload-, Outreach-, Git- oder fremde Projektänderung.
- Kein mathematischer BCM-/abc-/IUT-PASS und kein Review-Endvotum aus diesem Routen-Nachtrag.
