# BEWEISNOTIZ — Global_Normalization_Contract_Lemma

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21924253` · Version v1.2 DOI: `10.5281/zenodo.23092166`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-11-18): 6 Nachträge, Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT (R-E2-Hull).**


> **📐 BEWEISNOTIZ-KONVENTION (Pipeline-Standard, .RESEARCH).** Diese Datei ist ein **Register mit Zusammenfassung**, kein Volltext-Speicher für jeden Test.
> 1. **Einzelne Tests / Verfahren / Detailrechnungen → `_proof-notes/`.** In der BEWEISNOTIZ bleibt pro Schritt/Test nur: **Status** (bewiesen / offen / conditional / widerlegt), **1–3 Sätze Kernergebnis** und ein **Pfad-Verweis** auf die ausführliche Notiz in `_proof-notes/`. Keine vollständigen Herleitungen, Logs oder Rohdaten hier.
> 3. Template/Vorbild dieser Datei: `_templates/BEWEISNOTIZ_TEMPLATE.md` (`v1.2`).

> **📌 NACHTRÄGE (Pipeline-Standard, Spec: `NACHTRAG-SYSTEM.md`).** Erweist sich ein
> Eintrag später als falsch, irreführend oder überholt, wird er **nicht gelöscht und nicht
> umgeschrieben**. Stattdessen unmittelbar darunter:
> `> **NACHTRAG [<Kürzel> <YYYY-MM-DD>] — <WIDERLEGT|IRREFÜHREND|ÜBERHOLT|PRÄZISIERT>**`
> plus 1–3 Sätze Begründung plus `**Beleg:** _proof-notes/<datei>.md §<abschnitt>`.
> Sobald ein Nachtrag im Dokument steht, gehört unter die Titelzeile ein Kopf-Hinweis
> (`NACHTRAGS-HINWEIS (Stand …): N Nachträge, Suche nach NACHTRAG [`). Nachträge sind
> **append-only**; entfernen darf sie nur der User. Besonders beachten: die Stufe
> `IRREFÜHREND` für Zahlen, die stimmen, aber falsch gedeutet wurden — sie sehen bei jeder
> Nachprüfung wieder korrekt aus.

> `BEWEISNOTIZEN/` und `_proof-notes/` bleiben gemäß
> auf ausdrücklichen Nutzerwunsch oder nach tatsächlicher Veröffentlichung in
> einer wissenschaftlichen Zeitschrift repo-fähig (bzw. solange keine aktive Forschung mehr daran läuft, `CLAUDE.md` § 55). Zenodo/DOI, Journal-Einreichung und Annahme allein sind keine Freigabe.

**Projekt:** `.LAB/.HCT/DRAFT__Global_Normalization_Contract_Lemma` (*Supplement S / Tool Supplement* der `abc` Gap-Serie; Inventur-Einheit Nr. 16 / `R21`)
**Stand:** `2026-11-18`
**Status:** `VERIFIED_PUBLISHED` (`v1.2`, Zenodo Record `23092166`, DOI `10.5281/zenodo.23092166`; lokaler Layout-/Paritätsstand `2026-11-14` für optionales `v1.3` vorbereitet) — **diagnostisches Landkarten-Paper mit engem klassischem Zahlkörperlemma (Lemma 1); kein Beweisclaim zu `E2`, ATS/IUT-Gesamtkette oder `abc`.**
**Aktive Datei (kein Split):** `BEWEISNOTIZ.md`
**Claim-Register (`_claims/*.json`):** [`_claims/r21_gnc_core_2026-09-24.json`](_claims/r21_gnc_core_2026-09-24.json) (`14/14 PASS`, `12 SOURCE_REPORTED`, `2 PARTIAL_RESULT`, `0 PROVED`, `0 FAIL`, `0 WARN`, `0 stale`, gemessen am `2026-11-18` per `_tools/proof_linter.py`) · **Glossar:** [GLOSSAR.md](GLOSSAR.md) & Dachglossar [../GLOSSAR.md](../GLOSSAR.md)

---

## 5-Block-Kurzübersicht (Kanonischer Kopfsnapshot)

1. **Letzter verifizierter Stand (`2026-11-18`):** Reparaturfassung `v1.2` seit `2026-10-02` öffentlich verifiziert (`Record 23092166`, `25/25` Postflight-Gates `PASS`); bilingualer Manuskriptsatz am `2026-11-14` auf `100 %` 1:1-Struktur-, Formel-, Tabellen-, TikZ- und Zitatparität (`26` S. EN / `28` S. GER) synchronisiert; alle `7` `protected_baseline`-Dateien (`GNC_Assessment_v1_*`, `_claims/r21_gnc_core_2026-09-24.json`, `R21_ASTRA_SOURCE_CORRECTIONS_2026-09-24.md`) bit-identisch.
2. **Tragende / gestützte Bausteine (`PARTIAL_RESULT` & `SOURCE_REPORTED`):**
   - **Lemma 1 (`GNC-002`, `GNC-003`):** Unter der gewählten Artin–Whaples-Standardnormierung bestimmt die Produktformel ihren reellen Multiplikator auf festem $L$ bis auf einen globalen Skalar $\mu_v \equiv c$ ($c > 0$ unter positiven Bewertungsexponenten).
   - **Lokales Hüllen-Gegenbeispiel (`GNC-013`, `PARTIAL_RESULT`):** In unverzweigtem quadratischem $E/\mathbb{Q}_p$ gilt $\operatorname{conv}_{\mathbb{Q}_p}(\mathbb{Z}_p \cdot 1) = \mathbb{Z}_p \cdot 1 \subsetneq \operatorname{Hull}_{\mathrm{alg}}(\mathbb{Z}_p \cdot 1)$.
   - **Quellengebundene Diagnose (`GNC-001`, `GNC-004`–`GNC-012`, `GNC-014`):** Nicht erschöpfendes Trilemma `(a)/(b)/(c)`, `D-1` bedingt unter `(F1)/(F2)`, ATS-IV-Domäne $\overline{L}^*$ vs. ATS-II½-Domäne $L^*$, beidseitige äußere Betragsstriche in `E1` und `E2` auf ATS IV S. 66, strikte Trennung von $m(p\mathbb{Z}_p)=p^{-1}$ und $\lvert p\rvert_p^c=p^{-c}$.
3. **Widerlegte eigene Paraphrasen (`COUNTEREXAMPLE_TARGET`):** Die in der August-2026-Fassung angenommene generische Gleichsetzung „algebraischer/holomorpher Hull = $\mathbb{Q}_p$-konvexe Hülle“ ist durch `GNC-013` widerlegt; der daraus abgeleitete pauschal positive Klasse-`T`-/Maßpinnungsschluss für `E2` wurde in `v1.2` vollständig zurückgenommen (spezielle Tensorregion in ATS III Prop. 9.10.8.1(3) bleibt davon unberührt).
4. **Offene Beweis- und Prüfziele (`0` offene P0-Lücken im publizierten diagnostischen `v1.2`-Scope; Phase-2-Beweisversuch gesperrt):** Auswahlregel für $\lambda_y$ (`GAP-GNC-01`), indizierter `E2`- und Maßtransport / Funktor $A_{10}$ (`GAP-GNC-02`, `GAP-GNC-08`, `GNC-005`, `GNC-010`, `GNC-014`), Ordnungskompatibilität nach Summation `L-stark` (`GNC-009`), Höhenkorrespondenz `F-NEU-1` (`GAP-GNC-03`, `GNC-007`) und B2-Weil-Positivitätsvergleich (`TASK-2065`).
5. **Nächster sinnvoller Prüfschritt:** Zeilenweiser Abgleich von ATS IV v2 (`arXiv:2403.10430v2`) auf die vier Kompatibilitätsforderungen von $A_{10}$ (`[GNC-SOTA-20261108-03]` / `[GNC-OPEN-R21-RE2]`) in `_proof-notes/` ohne Claim-Upgrade im Manuskript.

---

## Register

| Schritt | Status | Kernergebnis | Verweis |
|---|---|---|---|
| Lemma-Frage adressiert | offen (Formulierungsphase) | Adresse: ATS IV Thm 6.10.1/(1.5.1) mittlere Gleichheit; stellenweises Verbot Z. 772ff | Teil-3-Ledger-Test |
> **NACHTRAG [G 2026-11-18] — ÜBERHOLT** Der Eintrag „offen (Formulierungsphase)“ spiegelt den Anlagestand vom `2026-08-12`. Die Formulierungs- und R21-Quellenkorrekturphase ist mit Veröffentlichung von `v1.2` (`Record 23092166`, `2026-10-02`) als diagnostisches Werkzeug-Supplement (`Supplement S`) abgeschlossen; offen und explizit durch Nutzer-Gate gesperrt bleibt allein eine etwaige Phase-2-Beweisversuchsphase zu `E2`/`A10`/`L-stark`.
> **Beleg:** `_results/INVENTUR_ERNTE_N016_COMPLETED_2026-10-02.json`; `PROJEKTPLAN.md` §§ 4–7.
| Phase 1 — Formulierung | ABGESCHLOSSEN 2026-08-12 (abgenommen: Struktur a-f vollständig, 0 Beweisclaims) | **Kernpräzisierung: Äquivarianz statt Invarianz** (beide Argumente bewegen sich — die Aussage lautet „phi wirkt für F isometrisch"; dadurch weder automatisch trivial noch automatisch inhaltsleer). Kriteriums-Kandidat K (Faktorisierung über phi-feste Daten vs. direktes Lesen der Bewertungsskala) trennt **innerhalb von Thm 6.10.1** die Gleichungen E1 (q_l, über ord_w/log w) und E2 (log Vol, liest die Skala direkt) — der Ledger-Test hatte nur E2 isoliert. 4 Invarianzklassen T/B/F/N inkl. Gegenbeispielfeld; Obstruktionen O-1..O-4 | `_proof-notes/LEMMA_FORMULIERUNG_V1_2026-08-12.md` |
| B2-Strukturparallele (Weil nur-global) | vorgemerkt | Summation-über-alle-Stellen-Struktur = Weil-Form-Struktur | Synthese M2, Kandidatenregister |
| P1 — Quellenprüfung Normierung | ABGESCHLOSSEN 2026-08-12 (Erfolgskriterium erfüllt; Abbruchzweig = Ergebnis greift) | **M-1 entschieden: N1′ (definitorisch).** `arith(L)^nor` ist pro y **eindeutig** (2023a (5.3.3): λ_v pinnt kanonische Untilt-Skala an Artin–Whaples-Standard; keine Restfreiheit → N3 gegenstandslos). „Same global normalization" = beide Kopien in ^nor-Form → Zahlkörper-Elemente in beiden Kopien standard-bewertet → **Skalenidentifikation auf L-Ebene definitorisch, das Vertragslemma löst sich in seiner ursprünglichen Form auf.** N2 (gleiche Hyperebene) **widerlegt** via D-1: λ ↦ p_v·λ unter φ (10.20.1(3) + Rem 5.9.2), kein gemeinsamer Skalar → H_{φ(y)} ≠ H_y. Auf **Untilt-Ebene identifiziert die Normierung nichts** (kanonische Bewertungen differieren auf Q_p, Rem 10.20.5; Kummer-p-Multiple 10.20.1(2)) — dort behauptet die Quelle auch keine Invarianz, sondern braucht die Differenz (Mittelung). Interpretation (A) bestätigt; Beweislast wandert vollständig zu P2 (Term-Klassifikation in Thm 6.10.1). **Neu: F-NEU-1** — interne Spannung 2023a § 5.3/§ 8.2 (normierte Höhen, auf P^n(L) y-unabhängig) vs. § 8.3 (behauptete Nicht-Trivialität via un-normiertem \|p\|_{K_y}); drei Lesarten dokumentiert, Kernbefund in allen stabil. P3 dadurch weitgehend gegenstandslos (beide Ebenen quellenseitig beantwortet), P4 entlastet. | `_proof-notes/P1_QUELLENPRUEFUNG_NORMIERUNG_2026-08-12.md`; Quellen: `_sources/2026-08-12_p1_joshi_quellen/` |
> **NACHTRAG [P 2026-09-24] — IRREFÜHREND** Die P1-Zeile schließt N2/N3 und den F-NEU-1-Kern zu weit: D-1 gilt nur unter F1/F2; ATS IV S. 13 hat `x∈\overline L^*` statt des im EN/GER-Manuskript verwendeten `L^*`. ATS II½ Thm. 8.7.1 liefert separat ein `L^*`-Indiz, sodass F-NEU-1 eine offene Korrespondenzfrage bleibt, nicht „in allen Lesarten stabil“ erledigt ist.
> **Beleg:** `_proof-notes/R21_ASTRA_SOURCE_CORRECTIONS_2026-09-24.md` §§R21-E01/E04; `_inventur/global/berichte/R21-ASTRA-ENDBEFUND-1-2026-09-24.md` §§1/4.
| P2 — Term-Klassifikation Thm 6.10.1 | ABGESCHLOSSEN 2026-08-13 (Erfolgskriterium erfüllt; Abbruchfall tritt nicht ein) | **`q_ℓ` = Klasse T, E1 definitorisch (mod M-3):** Def 4.4.2 erklärt ord_w(q_w) zur wohldefinierten klassischen Invariante („up to … its order"), Beweis 4.4.4 ist y-frei — M-2 entschieden: die Tate-y-Abhängigkeit schlägt NICHT auf den §4.4-q-Divisor durch; sie lebt im **Tate-Idele** (Prop 4.5.12: nicht-konstant **sogar normiert**) und Kummer-Level (10.20.1(2)) — der scheinbare Widerspruch „Tate-Parameter steigen" vs. E1-Gleichheit war eine Objektverwechslung. **E2 = Set-Stabilität + Skalen-Definitorik:** Θ̃ ist „by construction" φ-stabil (kollationiert die ganze Familie = R8) und die Skala ist per N1′ gepinnt; lokal ist Vergleich per **Rem 6.10.2** („precludes direct comparison of various local quantities") ausdrücklich ausgeschlossen — wörtliche Bestätigung von Br_xi-Punkt 7 am Theorem. Übrig bleibt die enge Restfrage **R-E2 „Maßpinnung"** ([2024c § 9.11]-Maßkonventionen, ungelesen). Kriterium K an beiden Instanzen bestätigt. Netto: Interpretation (A) weiter gestärkt; Teil-3-R6 präzisierbar. | `_proof-notes/P2_TERM_KLASSIFIKATION_THM6101_2026-08-13.md` |
> **NACHTRAG [P 2026-09-24] — IRREFÜHREND** Die E2-Quelle ATS IV S. 66 schreibt Beträge um beide logVol-Terme; das aktuelle EN/GER-Paper lässt sie weg und formuliert damit ohne Vorzeichenbeleg eine stärkere Gleichheit. Kollationierte Set-Stabilität, indizierte Hulls und Maßvertrag bleiben getrennt; A10 ist nur eine mögliche hinreichende Transportroute.
> **Beleg:** `_proof-notes/R21_ASTRA_SOURCE_CORRECTIONS_2026-09-24.md` §R21-E02; `_inventur/global/berichte/R21-ASTRA-ENDBEFUND-1-2026-09-24.md` §2.
| R-E2 — Maßpinnung | ENTSCHIEDEN 2026-08-13 (positiv) | **Alle Maßkonventionen der logVol-Rechnung faktorisieren über Zahlkörper-intrinsische bzw. N1′-gepinnte Daten:** Haar-Maß normiert durch Vol(O_{L′_w})=1 (§ 9.10.2); Volumina der relevanten Mengen = Absolutbeträge von L′_w-Elementen (Lemma 9.10.2.2, § 9.10.4); Gewichte Γ_p = reziproke Lokalgrade (§ 9.10.5, = Mochizuki Rem 3.1.1); Hull = konvexe Hülle, zerlegungsunabhängig (Prop 9.10.8.1). Keine Untilt-Bewertung in § 9.10–9.11. **Damit ist das ursprüngliche Vertragslemma vollständig aufgelöst** (Skala definitorisch [P1], E1 klassisch [P2], E2 = Set-Stabilität [R8] + gepinntes Maß [diese Zeile]). Nicht geprüft: Korrektheit der Schätzung Thm 9.11.1 selbst; M-4-Rest (Mengengleichheit im Ambient) als Notationspunkt. | `_proof-notes/R-E2_MASSPINNUNG_2026-08-13.md` |
> **NACHTRAG [P 2026-09-24] — WIDERLEGT** Der hier positiv übernommene Baustein „Hull = konvexe Hülle, zerlegungsunabhängig“ ist im behaupteten allgemeinen Scope falsch (quadratische Lokalerweiterung, U=Z_p·1). Deshalb tragen weder die pauschal positive Klasse-T-/Maßpinnung noch „vollständig aufgelöst“ ohne neue getypte Abbildung, Integral-/Gewichts- und Maßbelege. Die frühere August-Präzisierung über nur offenen indizierten Transport war zu schwach; sie bleibt historische Zwischenstufe, nicht heutiger PASS.
> **Beleg:** `_proof-notes/R21_ASTRA_SOURCE_CORRECTIONS_2026-09-24.md` §§R21-E02/E03/E04; `_inventur/global/berichte/R21-ASTRA-ENDBEFUND-1-2026-09-24.md` §§3–4.
| N016 — R21-Reparatur & `v1.2`-Release | VERIFIED_PUBLISHED 2026-10-02 (`Record 23092166`, `14/14` Claims `PASS`, `0 PROVED`) | Überstrichene ATS-IV-Domäne $\overline{L}^*$ (`GNC-011`), beidseitige äußere Betragsstriche um `E2` (`GNC-012`), Rücknahme der generischen `Hull = conv`-Gleichsetzung inkl. lokalem Gegenbeispiel (`GNC-013`) und Öffnung des Maßvergleichs in allen drei Zweigen (`GNC-014`) in `paper/GNC_Assessment_v1_2_{en,ger}.tex` umgesetzt und zweisprachig synchronisiert (`2026-11-14`: `26/28` S., `100 %` 1:1-Parität). | `_results/INVENTUR_ERNTE_N016_COMPLETED_2026-10-02.json`; `_results/DE_EN_SYNCHRONISATIONSCHECK_2026-11-14.md` |

> **NACHTRAG [GPT 2026-08-24] — PRÄZISIERT.** Der P2-Klammerzusatz
> „mod M-3“ ist geschlossen: Die visuell geprüfte ATS-IV-Quell-PDF, S. 66, zeigt
> E1 mit Betragsstrichen auf beiden Seiten. Die einseitige Fassung im Extrakt war
> ein Textextraktionsartefakt; offen bleibt nur die bereits deklarierte
> Identifikation von q_ℓ mit dem §4.4-q-Divisor.
> **Beleg:** _review/A5_A8_SOURCE_HARDENING_2026-08-24.md §3.

> **NACHTRAG [GPT 2026-08-24] — PRÄZISIERT.** Das positive R-E2-Ergebnis
> zur Maßpinnung bleibt bestehen. Zu stark sind jedoch „vollständig aufgelöst“
> und die Herabstufung von M-4 zum bloßen Notationspunkt: Der Transport von der
> Stabilität der Gesamtfamilie zu den beiden exakt indizierten Hull-Auswertungen
> wurde nicht zeilengenau nachgezeichnet und bleibt offen. Die strukturelle
> Auflösung ist deshalb von diesem Transport abhängig.
> **Beleg:** _review/A5_A8_SOURCE_HARDENING_2026-08-24.md §§3–4;
> _proof-notes/R-E2_MASSPINNUNG_2026-08-13.md §2.

---

## Offene Lücken (außerhalb des publizierten diagnostischen `v1.2`-Umfangs)

- **L1 (`GAP-GNC-01` / `GNC-006`) — Auswahlregel für $\lambda_y$:** Keine explizite Konstruktionsregel in den geprüften ATS-Passagen lokalisiert · Status: `OFFEN` (quellenseitig) · Nächster Schritt: Korrespondenzfrage bzw. ATS-IV-v2-Nachprüfung (`[GNC-SOTA-20261108-03]`).
- **L2 (`GAP-GNC-02` & `GAP-GNC-08` / `GNC-005`, `GNC-010`, `GNC-014`) — Indizierter `E2`- und Maßtransport ($A_{10}$):** Getypte Bindung von Algebra-Isomorphie, Ganzheitsringen, Theta-Bild, Hülle auf der konkreten Tensorregion, Gewichten und normiertem Haar-Maß · Status: `OFFEN` · Detail: `_proof-notes/R21_ASTRA_SOURCE_CORRECTIONS_2026-09-24.md`.
- **L3 (`GNC-009`) — Ordnungskompatibilität nach Summation (`L-stark`):** Übergang von globaler Summengleichheit zu gerichteten Ungleichungen ohne lokalen Vergleich · Status: `OFFEN` · Detail: `_proof-notes/LEMMA_FORMULIERUNG_V1_2026-08-12.md`.
- **L4 (`GAP-GNC-03` / `GNC-007`, `GNC-011`) — Höhenpassage `F-NEU-1`:** Korrespondenz zwischen ATS II½ §§ 5.3/8.2 ($L^*$-Höhen), Prop. 8.3.1 ($\|p\|_{K_y}$) und ATS IV § 1.13 ($\overline{L}^*$) · Status: `OFFEN` (`[TASK-2064]`).
- **L5 (`GAP-GNC-04`) — Lean-4-Formalisierung von Lemma 1:** Formale Implementierung des klassischen Artin–Whaples-Multiplikatorlemmas in Lean 4 / `mathlib` · Status: `VORGEMERKT` (`[GNC-SOTA-20261108-02]`).

---

## Erledigte / widerlegte Ansätze (Routenprogramm-Taxonomie)

- **`N2` (identische Produktformel-Hyperebene $\mathcal{H}_{\varphi(y)} = \mathcal{H}_y$) — `CONDITIONAL_EXCLUSION` unter `(F1)–(F2)` (`D-1`, `GNC-004`):** Unter den expliziten Leseannahmen `(F1)` und `(F2)` verschiebt $\lambda_v \mapsto p_v \lambda_v$ die Hyperebene; außerhalb von `(F1)–(F2)` textlich unbelegt, aber offen — Detail: `_proof-notes/P1_QUELLENPRUEFUNG_NORMIERUNG_2026-08-12.md`.
- **Stellenselektive Normierungsregel aus der Produktformel allein — `PROOFED_LOCAL_MODEL` (Ausschluss auf festem $L$ via Lemma 1, `GNC-002`/`003`):** Auf festem $L$ erzwingt die Standard-Produktformel $\mu_v \equiv c$; schließt weder $c_y \neq c_{y'}$ noch produktformelfremde Auswahlregeln aus — Detail: `paper/GNC_Assessment_v1_2_en.tex` § 3.6.
- **Generische Paraphrase „algebraischer/holomorpher Hull = $\mathbb{Q}_p$-konvexe Hülle“ (`R-E2` v1) — `COUNTEREXAMPLE_TARGET` (`WIDERLEGT`, `GNC-013`):** Widerlegt auf allgemeinem kompaktem $U = \mathbb{Z}_p \cdot 1$ in unverzweigter quadratischer Erweiterung $E/\mathbb{Q}_p$; spezielle Tensorprodukt-Region in ATS III Prop. 9.10.8.1(3) bleibt davon unberührt — Detail: `_proof-notes/R21_ASTRA_SOURCE_CORRECTIONS_2026-09-24.md` § R21-E03.

---

REMEMBER: ENDUSERTEXTE BEKOMMEN ECHTE UMLAUTE Ü Ö Ä
*Template-Version: 1.2 · Stand: 2026-11-18 (Claim-Register D1, 5-Block-Kopf & Routenprogramm-Verdikte verankert).*
