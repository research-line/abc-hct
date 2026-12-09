# BEWEISNOTIZ — Teil 5: Substanzprüfung Joshi-ATS

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21956398` · Version v0.3 DOI: `10.5281/zenodo.23094093`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-09-23):** Dieses Dokument enthält 5 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT; historische und neue Nachträge sind mitgezählt, P07-Gesamtabnahme und Consumer-Sweep bleiben offen.


> **📐 BEWEISNOTIZ-KONVENTION (Pipeline-Standard, .RESEARCH).** Diese Datei ist ein **Register mit Zusammenfassung**, kein Volltext-Speicher für jeden Test.
> 1. **Einzelne Tests / Verfahren / Detailrechnungen → `_proof-notes/`.** In der BEWEISNOTIZ bleibt pro Schritt/Test nur: **Status** (bewiesen / offen / conditional / widerlegt), **1–3 Sätze Kernergebnis** und ein **Pfad-Verweis** auf die ausführliche Notiz in `_proof-notes/`. Keine vollständigen Herleitungen, Logs oder Rohdaten hier.
> 3. Template/Vorbild dieser Datei: `_templates/BEWEISNOTIZ_TEMPLATE.md`.

> **📌 NACHTRÄGE (Pipeline-Standard, Spec: `NACHTRAG-SYSTEM.md`).** Erweist sich ein
> Eintrag später als falsch, irreführend oder überholt, wird er **nicht gelöscht und nicht
> umgeschrieben**. Stattdessen unmittelbar darunter:
> `> **NACHTRAG [<Kürzel> <YYYY-MM-DD>] — <WIDERLEGT|IRREFÜHREND|ÜBERHOLT|PRÄZISIERT>**`
> plus 1–3 Sätze Begründung plus `**Beleg:** _proof-notes/<datei>.md §<abschnitt>`.
> Sobald ein Nachtrag im Dokument steht, gehört unter die Titelzeile ein Kopf-Hinweis.
> Nachträge sind **append-only**; entfernen darf sie nur der User.

## Register

| Schritt | Status | Kernergebnis | Verweis |
|---|---|---|---|
| Vorlauf: Pretest bestanden | ABGESCHLOSSEN (extern) | Vertragsform trägt: T-Serie + Teil 4 (P1/P2/R-E2); Fehlstelle des Originals vierfach trianguliert; Joshi einziger Text mit Satz an der kritischen Adresse. Beweislast → Substanz. | abc_forensik-Testdokumente 2026-08-12/13; Teil-4-BEWEISNOTIZ |
| Phase 0 — Spine | ABGESCHLOSSEN 2026-08-13 | Spine vollständig (abc ← 7.2.1 ← 7.1.1 ← 6.1.1 ← 6.10.1 ← [Mittelgleichung S5] ← 9.11.1/Cor 9.11.1.1 ← 4.6.1 ← 4.2.2.x ← 5.10.1 ← Existenz), Import-Triage, Ein-Satz-Beweis-Liste. **Top-6:** S5, S18 (5.10.1), S17 (4.6.1), S7 (Cor 9.11.1.1 ohne eigenen Beweis), S16 (4.2.2.4), S8 (9.11.1-Kern). **Auffälligstes Muster: Die tragendsten Joshi-eigenen Sätze haben 2–5-Zeilen-„clear"-Beweise**; S6-IUT-Zitatpropositionen = maximale Traglast, null Neuheit (Prüflauf dort wäre ein IUT-4-Lauf). Phase-2-Zuschnitt: S18+S16+S17 Sockel-Paket; Phase 3: S8+S7; S5 durch Teil 4 definitorisch aufgelöst (Querverweis). Abnahme: 2 Anker wörtlich verifiziert. | `_proof-notes/SPINE_V1_2026-08-13.md` |
| Phase 1 — F-NEU-1 Volltext | ABGESCHLOSSEN 2026-08-13 (Worker + Abnahme, Anker verifiziert) | **Auftragsfrage ENTSCHIEDEN: keine der drei Lesarten trägt**; operativ gilt (iv): ^nor = Produktformel-Nebenbedingung, hergestellt durch Renormierung an anderen Stellen (Cor 4.2.2.4). **Freigelegtes Trilemma (D-Lücke):** keine Auswahlregel für λ_y im Text — (a) AW-Bindung ⇒ h_y y-unabhängig auf P^n(L) ⇒ § 8-Apparat + abc-Heuristik IV § 1.5(6) gegenstandslos; (b) freie PF-Lösung ⇒ nur globaler Skalar (D-2, L=Q bewiesen) ⇒ nicht stellenselektiv; (c) stellenselektive Regel = was der GEBRAUCH verlangt, aber im Text fehlt und von R-3-Starrheit gesperrt wird. **Konvergenz auf S16** (Abnahme-Vermerk § 9): P2-Lücke, Trilemma-Zweig (c) und R-3 treffen sich in derselben Stelle — S16 ist die zentrale unerklärte Operation des Sockels. Teil-4-P1-Einstufungen zweigabhängig → NACHTRAG dort + Draft-v1-Revisionspflicht. Finale Korrespondenzfrage EN liegt vor (§ 7). | `_proof-notes/P1_FNEU1_VOLLTEXT_2026-08-13.md` (inkl. § 9) |
| Phase 2 — Sockel (S18/5.10.1 + S16/4.2.2.4 + S17/4.6.1) | ABGESCHLOSSEN 2026-08-13 (Worker + Abnahme mit G-1-Reichweiten-Präzisierung) | **Gesamtbild: „Der Sockel hält, wo er rein formal ist, und gibt nach, wo er arithmetisch etwas leisten soll."** Buchführungs-Teilaussagen tragen (tw. rekonstruierbar); typisierte Lücken: **T18-7 Nicht-Konstanz** = G-Lücke in Joshis Beweistext (Skaleninvarianz-Schritt fehlt), aber per Abnahme-Vermerk **rekonstruierbar geschlossen** via R-1 + 2023b-Thm 10.20.1(3) (voller Beweisblock Z. 2220–2241; G-1 damit Zitierdisziplin-, keine Substanzlücke; D-1 ruht auf der bewiesenen Aussage). **Schärfste verbliebene Substanzstelle: S16** — Verortungs-Spannung (D-3) + Existenz/Eindeutigkeit der erzwungenen Renormierung nur über unzitierte klassische Starrheit (R-3, IL-2). S17: Restriktionsschritt auf Σ̃_L′ fehlt (R-4 eigene Route). 4 eigene Rekonstruktionen R-1..R-4 sauber als solche markiert; keine Fehlerbehauptung — „die Beweise zeigen es nicht" ≠ „es ist falsch". | `_proof-notes/P2_SOCKEL_S18_S16_S17_2026-08-13.md` (inkl. § 7 Abnahme-Vermerk) |
| Phase 3 — S8 (9.11.1-Kern) + S7 (Cor-Übersetzung) | ABGESCHLOSSEN 2026-08-13 (Worker + Abnahme: 5/5 Anker wörtlich verifiziert) | **Kernbefund: S8/B-4 (Box-Enthaltensein der unteren Schranke) TRÄGT NICHT** — Thm 9.9.1 (Vorbild) ist Supremum-Aussage (ein Element genügt), Thm 9.11.1 ist Maß-Aussage (ein Element hat Maß null); gebraucht wird Enthaltensein einer vollen O-Box, „clear from the construction" (III:6840) liefert es nicht: Hull/Log-Shell sind Z_p-Moduln, die O_E-Struktur (Ξ = [z]+O_E·t) lebt auf der anderen Seite von log_BK (III:2270–2275). Exponentenarithmetik überträgt sich sauber (eigene Nachrechnung PASS). **S7:** Richtung der Ungleichung hängt an einer in Prosa angekündigten, drei Absätze später gegenläufig formalisierten Konvention; ATS IV importiert die tragfähige Lesart. **Symmetrie-Befund (Abnahme-Vermerk § 7):** Mochizuki „follows formally" ↔ Joshi „clear from the construction" — beide Kernschritte typisiert offen; Formunterschied bleibt, Substanzvorsprung schrumpft; NACHTRÄGE in beiden Ledger-Tests gesetzt. Beide Befunde reparabel benannt; keine Widerlegung. | `_proof-notes/P3_SCHRANKE_S8_S7_2026-08-13.md` (inkl. § 7) |
| Phase 4 — Synthese | ABGESCHLOSSEN 2026-08-13 (selbst verfasst) | **Aktualisiertes Verdikt: im vorliegenden Textzustand nicht tragfähig — mit präzise benannten, teils rekonstruierbar schließbaren Pflichten; kein Fehler nachgewiesen.** Drei Kernresultate: (1) **S16-Zentrum** (Dreifach-Konvergenz P2-Lücke + Trilemma-Zweig c + R-3-Sperre — die zentrale unerklärte Operation des Sockels); (2) **Symmetrie-Befund** (Mochizuki „follows formally" / Joshi „clear from the construction" — beide Kernschritte typisiert offen; Formunterschied bleibt, Substanzvorsprung geschrumpft); (3) **Trilemma** macht die Teil-4-Auflösung zweigabhängig. Reparatur-Agenda 4 Punkte; Eigenbeitrag R-1..R-4/D-1/D-2 als dokumentierte Teilreparaturen. User-Entscheide gebündelt (Korrespondenz, T4-Revision, T5-Paper, Backlog-Priorisierung). | `_proof-notes/P4_SYNTHESE_V1_2026-08-13.md` |

> **NACHTRAG [P 2026-09-23] — IRREFÜHREND**
> Zur Phase-2-Zeile: Die lokale Nichtkonstanz von Normwerten aus ATS II, Thm. 10.20.1(3), schließt T18-7 nicht ohne Koordinatenvertrag. ATS II½ v12, Thm. 5.10.1, setzt für normierte Koordinaten `z_v=α_v log|x_v|` und `deg=Σz_v`, bezeichnet aber zugleich `ker(Σα_v z_v)` als Hyperebene; für `α=(2,1), z=(1,−1)` unterscheiden sich die Kerne. Eine Lesart in rohen Koordinaten und die Wohldefiniertheit der Symmetrieaktion auf dem Periodenbild sind getrennt zu belegen; „rekonstruierbar geschlossen“ gilt nicht als unbedingter S18-Status.
> **Beleg:** ATS II½ v12 §5.10.1; `.LAB/.RH/ROUTENINVENTUR_P06_DETAILREVIEW_2026-09-05.md` §5; `_proof-notes/P2_SOCKEL_S18_S16_S17_2026-08-13.md` §7 (historische Abnahme) und globaler `INVENTUR-RESEARCH-JOSHI-SUB-R17-2026-09-23.md` §„Astra-6-Endprüfung, Runde 1“ (STOP 2026-09-23).

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Zur Registerzeile Phase 1: Voll-Stellen-PF liefert zunächst ortskonstante effektive Gewichte c_y, nicht deren Unabhängigkeit von y. Erst die zusätzliche feste beziehungsweise punktweise Normierung liefert die klassische y-unabhängige Höhe; ein Schluss auf den ganzen §8-Apparat oder auf Haar-/Hüllenvolumina ist damit nicht bewiesen.
> **Beleg:** [P07-Detailreview §A1–A2](../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-403.

> **NACHTRAG [P 2026-09-06] — WIDERLEGT**
> Zur Registerzeile Phase 3: Die behauptete atomare Entlastung des Korollars durch ATS IV beruht auf einer fehlerhaften Zeichenrekonstruktion. ATS III v4 hat bereits Betragsstriche um LogVol und bei nichtleerer Tate-Stellenmenge eine nichtpositive linke sowie positive rechte Seite; der lokale Boxtransport bleibt hiervon getrennt und liefert noch keinen vollständigen Volumenbeweis.
> **Beleg:** [P07-Detailreview §A3–A8](../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-404.

> **NACHTRAG [P 2026-09-06] — ÜBERHOLT**
> Die Phasen-3/4-Abnahme und „kein Fehler nachgewiesen“ sind historische Prüfstände, keine Freigabe der heute korrigierten Schlussketten. INV-124 hält die konkrete Zeichen-, Volumen- und Anwendbarkeitsprüfung offen; die Anzahl früher verifizierter Wortlautanker ersetzt sie nicht.
> **Beleg:** [P07-Detailreview §A8](../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-405.

## 2026-08-15 — NACHTRAG-Kaskade aus Teil 6: Trilemma joshi-unabhaengig entschieden

**Status:** Verdikt praezisiert (kein neuer eigener Befund dieses Teils; Uebernahme aus Teil 6).
**Kernergebnis:** Zweig (c) des P4-Trilemmas ist durch die Teil-6-Dreistufen-Pruefung TERMINAL
geschlossen (Starrheitssatz; ATS III Par. 4 = Potenzklasse; ATS II-1/2 Par. 5.3/5.10 liefert
keinen Traeger — Nichtkonstanz y auf H_y ist Koordinatenaussage ohne metrischen Gehalt).
Es verbleibt Zweig (b): Hoehe klassisch bis auf globalen Skalar; der von der Kette benoetigte
ortsselektive y-Beitrag hat in der publizierten Konstruktion keinen Traeger (Befundtyp D-Luecke,
kein Fehler-Claim). Die Korrespondenzfrage (P1_FNEU1 Par. 7) selektiert nur noch; NACHTRAEGE
in P4_SYNTHESE_V1 (3 Stellen) und P1_FNEU1 (Par. 7) gesetzt. Naechster Schritt dieses Teils:
Paper-Schnitt als Fallunterscheidungs-Papier (Verdikt je Zweig), Schnittvorschlag an den User.
Detail: Teil 6 _proof-notes/R6_4B_STUFE{1,2,3}*_2026-08-15.md

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Das terminale Urteil gilt nur für die nachweislich über effektive PF-Gewichte faktorisierende Klasse G_eff unter H-PLACES. Ein globaler Faktor c_y kann weiterhin von y abhängen, und Maße, Hüllen sowie Logvolumina sind durch den Starrheitssatz nicht automatisch erfasst; die spätere konditionale Paperklassifikation hebt diese älteren Sätze nicht stillschweigend auf.
> **Beleg:** [P07-Detailreview §A1–A2](../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-406.

## 2026-08-15 — Teil 5 LIVE auf Zenodo (v0.2, Erstupload, kombi-frei)

Record 21956399, DOI 10.5281/zenodo.21956399, Concept 10.5281/zenodo.21956398. Titel:
"The Joshi ATS Series under the Bridge-Certificate Standard: A Targeted Substance Audit
and an All-Place Rigidity Classification of Effective Normalization Weights (DRAFT)".
Weg: EN-Manuskript (Worker-Drafts S2/S3 + Operator S1/S4-S6) -> 3-Agenten-Review:
Widerleger ABLEHNEN (5 P0 gegen Schlussarchitektur) -> Heiler-Bauplan (Hypothesenetiketten
H-PLACES..H-SIGN, Applicability Gate Stellenbereich, konditionale Klassifikation statt
Trilemma-Restfall, Bridge Table, Entscheidungsbaum) -> Richter uebernimmt -> v0.2 ->
Retest1 0 P0 (3 P1) -> v0.2.1 -> Retest2 (2 Restpunkte, inkl. vorgerechneter
c_j=j^2*c_1-Formel) -> v0.2.2 -> Retest3 DOPPELT unabhaengig BESTANDEN. DE abgenommen
(29/29 Sections, 14/14 Bibitems). ERSTER Upload nach neuer Kombi-Konvention (nur EN+DE).
Wichtiger Serien-Nebenertrag: P0-3 (V_L-Stellenbereichskonflikt) betrifft auch Teil 6 ->
NACHTRAG dort + v0.3-Vormerkung. Verkettung + Konvention-7-Rollout in 6 Live-Records je
VERIFIED. Reports: _results/3agenten_review/ (6 Dateien). Rename DRAFT->PP ausstehend
(workspace-Lock).


## NACHTRAG [Codex / Sol medium 2026-10-02] — N019 v0.3 tatsächlich veröffentlicht

Veröffentlichung v0.3 tatsächlich verifiziert: Record 23094093, DOI 10.5281/zenodo.23094093, Concept 21956398; Postflight 20/20 PASS. EN/DE 16/17 Seiten, alle 33 Seiten und fünf Tabellen je Sprache visuell geprüft. Wissenschaftliche und zweisprachige Abnahme gilt nur dem begrenzten R17-Delta; keine Gesamt-ATS-/abc-/IUT-Abnahme. Keine neue Berechnung, kein Lean-Beweis. Die alten fünf Dateien einschließlich Kombi bleiben bytegleich erhalten.

Inventurdelta: S18-Koordinaten/Periodenaktion; S16-Standardmodul-/Feld-/Freeze-Verträge und zulässige globale j²-Skalierung; S8 tatsächliche Modulhüllenstabilität und Haar-Normdefinition; S7 Rücknahme atomarer Alternativlesart nach eng geprüften echten Betragsstrichen; Teil-6-Consumer als globale lineare Familie mit definierter Referenz/Konvergenz. Offen bleiben H-REC und archimedische Reichweite; tatsächliche fixierte Koordinaten/Koeffizienten und Periodenbildaktion einschließlich H-FROB; S16-Feld-/Stellenabstieg und Freeze-Identifikationen; ATS-Logbild-, Haargrad-, Tensor-/Gamma-/Balance-/Kollations-/Index- und Zielvolumenbrücken; Größenklassen-Mitgliedschaft und Nichtmitgliedschaft von Maß/Log-Volumen. Punktweise (5.3.3) ist auf L× und P^n(L) begrenzt.

Gesendete kanonische Beschreibung SHA8052abeabd6d98e140b33a39bdfad6a7aeb3884687d7e6f46e83f7c44d0de30f; tatsächliche öffentliche Beschreibung SHA8fdef16155decd350e8af02853e1ff1a1433c5705ddec3dded636f2827ac15b8 (genau ein Apostroph normalisiert, Root ausdrücklich gebunden). Erster Artefaktcommit25c9b3f88cebda99bb55f74397e235a180e8b81a; tatsächlicher Zenodo-Metadaten-Gitpin35b764786e8f97302e1762c54787c373e0f0653b. Keine erneute Veröffentlichung und keine kanonische Main-Änderung.
