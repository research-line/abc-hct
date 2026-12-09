# BEWEISNOTIZ — Forensik abc Rücktransfer & Arithmetic Mining (`abc_forensik`)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.19960781` · Version v6.4 DOI: `10.5281/zenodo.23081604` · Lean 4 Supplement DOI: `10.5281/zenodo.24985036`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **📐 BEWEISNOTIZ-KONVENTION (Pipeline-Standard, .RESEARCH).** Diese Datei ist ein **Register mit Zusammenfassung**, kein Volltext-Speicher für jeden Test.
> 1. **Einzelne Tests / Verfahren / Detailrechnungen → `_proof-notes/`.** In der BEWEISNOTIZ bleibt pro Schritt/Test nur: **Status** (bewiesen / offen / conditional / widerlegt), **1–3 Sätze Kernergebnis** und ein **Pfad-Verweis** auf die ausführliche Notiz in `_proof-notes/`. Keine vollständigen Herleitungen, Logs oder Rohdaten hier.
> 3. Template/Vorbild dieser Datei: `_templates/BEWEISNOTIZ_TEMPLATE.md` (`Version 1.2`).

> **📌 NACHTRÄGE (Pipeline-Standard, Spec: `NACHTRAG-SYSTEM.md`).** Erweist sich ein Eintrag später als falsch, irreführend oder überholt, wird er **nicht gelöscht und nicht umgeschrieben**. Stattdessen unmittelbar darunter:
> `> **NACHTRAG [<Kürzel> <YYYY-MM-DD>] — <WIDERLEGT|IRREFÜHREND|ÜBERHOLT|PRÄZISIERT>**`
> plus 1–3 Sätze Begründung plus `**Beleg:** _proof-notes/<datei>.md §<abschnitt>`.
> **NACHTRAGS-HINWEIS (Stand 2026-11-24):** 1 formaler `NACHTRAG [`-Block, Schwerste Stufe: `PRÄZISIERT` (ergänzend zur Sol/R23-Statuskorrektur vom `2026-09-24`), Suche nach `NACHTRAG [`.


**Projekt:** `.LAB/.HCT/abc_forensik` (migriert aus `.LAB/.ZETA-ZOO/FST_MATHEMATICS/abc_forensik` -> `.LAB/.HCT/abc_forensik`)
**Stand:** `2026-11-24` (letzte fachliche Detailnotiz: `2026-11-22`, Taskplan `#181` in `_proof-notes/K3_T2_QUELLEN_UND_PROJEKTION_2026-11-22.md`)
**Status:** `ACTIVE / DIAGNOSTIC` — Hauptpaper `paper/` als Zenodo `v6.4` (`10.5281/zenodo.23081604`) live (`13 PARTIAL_RESULT`, `8 SOURCE_REPORTED`, `0 PROVED`); Bridge-Paper `paper_bridge_certificate/` als `v0.3` (`10.5281/zenodo.23090371`) live; Root-Rechenkern: Rohrest-Implikation widerlegt (`AF-R23-004`, JSON-Status `PARTIAL_RESULT`), `K4`-Rigidity inhaltlich offen (`AF-R23-002`, JSON-Status `SOURCE_REPORTED`).
**Aktive Datei:** `BEWEISNOTIZ.md` · **Ausgelagerte aktuelle Prüfnotiz:** [_proof-notes/K3_T2_QUELLEN_UND_PROJEKTION_2026-11-22.md](_proof-notes/K3_T2_QUELLEN_UND_PROJEKTION_2026-11-22.md)
**Claim-Register (`_claims/*.json`):** [_claims/r23_inventory_2026-09-25.json](_claims/r23_inventory_2026-09-25.json) (`21 Claims`, `proof_linter.py` `PASS`) · **Glossar:** [GLOSSAR.md](GLOSSAR.md)

> **NACHTRAG [G 2026-11-24] — PRÄZISIERT**
> 1. **Pfad- & Publikationsstand:** Der unten in Abschnitt `## Projekt` genannte Altpfad `.LAB/.ZETA-ZOO/FST_MATHEMATICS/abc_forensik` ist durch die `.HCT`-Konsolidierung nach `.LAB/.HCT/abc_forensik` überholt; das Diagnosepaper ist am `2026-10-01` in korrigierter Fassung `v6.4` (*„The Comparison in IUTchIII, Corollary 3.12: From Attempted Repair to Structural Diagnosis“*, DOI `10.5281/zenodo.23081604`) erschienen.
> 2. **Präzisierung zum Kurzstand (`2026-04-24` / `R23` / Taskplan `#181` vom `2026-11-22`):** Die in den historischen Abschnitten genannte Nicht-Archimedik-Negativität gilt oberhalb von $l$ nur unter der expliziten Bewertungsvoraussetzung $v_v(q)\ge 1$ (Gegenbeispiel $l=5, v_v(q)=1/8$ in `v6.4`), `M4b` (globale Arakelov-Gradidentifikation samt Maßen/Gewichten) bleibt im Paper als offene Anforderung markiert, und der Skalierungsvergleich gilt für getrennt fixierte Parameter (kein uniformes No-Go). Für Taskplan `#181` beweist `_proof-notes/K3_T2_QUELLEN_UND_PROJEKTION_2026-11-22.md`: (a) die geprüften `IUTchIII`-Stellen liefern keinen Original-`T2`-Zeugen, (b) $A(d-Pd)=0 \iff A\circ P = A$ (bei gewichteter orthogonaler Projektion $P_M$ äquivalent zu $\mathbf{1}\in M$, ohne $M=\operatorname{span}(\mathbf{1})$ zu erzwingen), (c) die normierte Zweiblock-Kopplung lautet $D(d)=A_1(d)/a - A_2(d)/b = 0$, und (d) in $R_{\mathrm{Ind3}}(d)-R_{\mathrm{Ind3}}(d-Pd)=A(Pd)$ bleibt der unnormierte Resttransfer offen. **Beleg:** `_claims/r23_inventory_2026-09-25.json`, `_proof-notes/K3_T2_QUELLEN_UND_PROJEKTION_2026-11-22.md`.

---

> **[P 2026-09-24, Sol/R23, Statuskorrektur zur Rechenkern-Hauptspur]** Die unten in den historischen Punkten 30, 90 und 92 als direkter Schluss geführte Kante `A(d^ess)=0 => R_Ind3 <= 0` ist **offen**. `SATZSCHEMA_RECHENKERN.md` definiert den unnormierten Rest mit `A(d)`, ersetzt ihn im Beweis aber ohne nachgewiesene Gauge-/Kompensationsbrücke durch `A(d^ess)=0`; siehe den dortigen K4-Prüfstop und `ABC_KERNBEWEIS_SPEKTRAL.md`. Die Zentrierungsidentität bleibt gültig, doch weder `RK-pro` noch der davon abhängige `abc`-Schluss sind damit bewiesen. Dies betrifft die spätere Root-Route, nicht die ausdrücklich konditionalen Aussagen des Diagnosepapers. Fachliche Fremdprüfung und Astra-Endabnahme stehen aus.

> **📐 BEWEISNOTIZ-KONVENTION (Pipeline-Standard, .RESEARCH).** Diese Datei ist ein **Register mit Zusammenfassung**, kein Volltext-Speicher für jeden Test.
> 1. **Einzelne Tests / Verfahren / Detailrechnungen → `_proof-notes/`.** In der BEWEISNOTIZ bleibt pro Schritt/Test nur: **Status** (bewiesen / offen / conditional / widerlegt), **1–3 Sätze Kernergebnis** und ein **Pfad-Verweis** auf die ausführliche Notiz in `_proof-notes/`. Keine vollständigen Herleitungen, Logs oder Rohdaten hier.
> 3. Template/Vorbild: `_templates/BEWEISNOTIZ_TEMPLATE.md`.


## Projekt

Reparaturversuch der reduzierten IUT-zu-`abc`-Beweisfolge im Ordner
`<research-root>/.LAB/.ZETA-ZOO/FST_MATHEMATICS/abc_forensik`
(migriert aus `.FORENSIK/abc/` am 2026-04-26, weil aus der Forensik ein eigenständiges Paper geworden ist).

Leitdokumente:

- `BEWEISFOLGEN-REDUKTION.md`
- `MIRA_REPARATURVERSUCH.md`
- `gpt-review.md`
- `IUTchIII.pdf`, speziell S. 174-184 und die Vorstruktur in S. 139-144, 153-160

## Kurzstand

Stand 2026-04-24 (aktualisiert mit j-vs-j²-Analyse):

- Es gibt **keine** vollständige Reparatur von `IUTchIII`, `Corollary 3.12`.
- Der offene Kern wurde auf **ein einziges Axiom (M3)** reduziert.
- IUT-Abhängigkeit: M1, M2, M4, M5 haben im **Ersatz-Zweig** klassische Realisierungen; die Rückbindung an den ursprünglichen IUT-Zweig bleibt über Normalisierung, M3 und arithmetische Übersetzung bedingt.
- M4 wurde in v2_en in seinem klassischen Ersatz-Zweig-Gehalt durch zwei eigenständige Propositionen reduziert:
  - M4a: F_l^×-invariante Mittelung (Orbit-Averaging, elementar)
  - M4b: log-volume = Arakelov-Grad (bestätigt durch Prop. 3.9(iii) Primärtext)
- Die engste Lücke sitzt in `Step (xi-d)` bis `Step (xi-f)` (erweitert ggü. Scholze-Stix).
- Strukturdiagnose:
  - `Ind1`, `Ind2` sind log-volume-invariant (Step (x), Zeile 10670 im Primärtext).
  - `Ind3` ist der irreduzible Restspalt; der Primärtext behauptet die Konversion
    in eine Ungleichung „from above" (Step (x), Zeile 10671), aber die Aggregation
    lokal→global ist nicht selbstständig begründet.
  - `Remark 1.2.2(iv)` bestätigt explizit: es gibt keine „lower semi-commutativity" —
    der bound ist notwendigerweise einseitig.
- Primärtext-Prüfung (2026-04-24): Prop. 3.9, Thm. 3.11, Cor. 3.12 Steps (x)-(xi-g)
  vollständig gelesen. M3 **kann nicht** unabhängig aus dem IUT-Primärtext abgeleitet werden;
  M3 **ist** der bestrittene Kern von Corollary 3.12.
- **j-vs-j²-Analyse (2026-04-24):**
  - IUT-Theta-Werte sind q^{j²} (Remark 3.11.1(i), Zeile 9507-9510): |q^{j²}|_v = |q|_v^{j²} < 1 an nicht-arch. Stellen.
  - Paper-Theta-Werte Θ_tors haben |Θ_tors|_v = 1 an nicht-arch. Stellen (Lemma Np) — grundlegend verschieden.
  - Nicht-arch. Residuen: Paper: j·log|q| < 0 (trivial negativ). IUT: j(1−j)·log|q| ≥ 0 (positiv für j≥2).
  - **Skalierungsobstruktion:** Archimedischer Beitrag ~ O(l), nicht-arch. Beitrag ~ O(l²). Verhältnis → 0 für l→∞.
  - **Konsequenz:** Kein klassischer Theta-Ansatz an l-Torsion kann die IUT-core-inequality reproduzieren.
  - **Theta-Eta-Produktidentität** verifiziert: Π_{j=1}^{l-1} θ₁(j/l|τ) = l · η(τ)^{l-3} · η(lτ)². Neue Sektion VII im Paper.
    - **Audit-Note 2026-05-29:** Identität unabhängig numerisch bestätigt (Schwesterprojekt `abc/_proof-notes/theta_eta_identity_numeric_audit_2026-05-28.md`, mpmath dps=50, l=5,7, ratio=1.0). Notation θ₁(j/l|τ) ist korrekt, sofern Section VII θ₁ wie das abc-Paper mit sin(πz) definiert (Reproduktion in mpmath: `jtheta(1, π·j/l, e^{iπτ})` — bares Argument π·z). Bitte Konvention in Section VII gegen diese Definition gegenprüfen.
  - **Neustart-Diagnose:** Ein rein klassischer Beweis via Tate-Kurve/Residualvergleich ist strukturell obstruiert. Das multiradiale Vergleichsschema von IUT hat keinen klassischen Gegenpart.

## Zielbehauptung

Zu retten wäre die Schlüsselaussage

`-|log(Theta)| >= -|log(q)|`

aus `IUTchIII`, `Corollary 3.12`.

In reduzierter Form heißt das:

1. Die Theta-Seite wird durch die multiradiale Maschine in die `1-column`
   transportiert.
2. Über Hüllen, Determinanten/Tensorpotenzen und log-volumes entstehen
   vergleichbare Größen.
3. Der verbleibende Defekt aus `Ind3` muss lokal kontrolliert und global
   neutralisiert werden.
4. Erst dann folgt `Step (xi-f)` legitim.

## Primärstellen im Text

### A. Vorstruktur des Reparaturorts

`IUTchIII`, S. 139-144:

- `(sQ3)` = Hüllen + Determinanten/Tensorpotenzen
- `(sQ4)` = vertikale Shift-Anpassung via log-Kummer
- `(sQ5)` = Übergang zu log-volumes

Wichtige Metaaussage:

- `(sQ3)` und `(sQ4)` sind noch kompatibel mit Prime-Strip-/log-Kummer-Daten.
- `(sQ5)` vergisst genau diese arithmetisch-holomorphe Struktur.
- Der Text sagt selbst, dass man durch `(sQ3)` und `(sQ4)` gehen muss, bevor
  `(sQ5)` angewandt wird, sonst gibt es keinen geschlossenen Loop und keine
  nichttrivialen Folgerungen.

### B. Theorem-Block

`IUTchIII`, S. 153-160:

- `Theorem 3.11` liefert die multiradiale Repräsentation.
- `Ind1`, `Ind2` treten schon in Theorem 3.11 (i) auf.
- `Ind3` wird in Theorem 3.11 (ii) explizit als Folge der
  `upper semi-compatibility` der log-Kummer-Korrespondenz eingeführt.
- `Remark 3.11.1` macht klar:
  - das q-pilot input data wird als "fixed/coric" behandelt,
  - die Outputdaten sind via `(IPL)` mit diesem Input verlinkt,
  - die Theorie soll am Ende eine geschlossene Vergleichsschleife liefern.

### C. Kritische Stelle

`IUTchIII`, S. 181-184:

- `Step (xi-d)` produziert vergleichbare Objekte auf log-volume-Ebene.
- `Step (xi-e)` bindet die Konstruktion an die feste q-seitige
  `1-column`-Struktur.
- `Step (xi-f)` schließt daraus

  `- |log(q)| in R_{<= -|log(Theta)|}`

  und damit

  `- |log(q)| <= -|log(Theta)|`.

Genau dieser Übergang ist aktuell nicht quantitativ abgesichert.

### D. Enge Abhängigkeitskarte für `xi-e/f`

Die Stelle `xi-e/f` hängt nach aktuellem Stand nur an wenigen wirklichen
Primärblöcken:

- `Theorem 3.11 (i)`, S. 153-155:
  Quelle der multiradialen Repräsentation selbst.
- `Theorem 3.11 (ii) (a)`, S. 155-156:
  Kummer-Isomorphismen der lokalen mono-analytischen Pakete.
- `Theorem 3.11 (ii), (Ind3)`, S. 156:
  eigentliche Quelle des Restspalts durch bloße `upper semi-compatibility`.
- `Theorem 3.11 (iii)`, S. 156-159:
  horizontale `Θ×μ_LGP`-Link-Kompatibilität.
- `Proposition 3.9 (ii)`, S. 116-117:
  packet-/procession-normalisierte log-volumes.
- `Proposition 3.9 (iii)`, S. 117:
  globale log-volumes als arithmetische Grade.
- `Proposition 3.9 (iv)`, S. 117-118:
  log-link-Kompatibilität der log-volumes.
- `Remark 3.11.1 (ii)-(iii)`, S. 159 ff.:
  `q`-pilot input als `coric/fixed`; dazu `IPL`, `SHE`, `APT`.
- `Remark 3.12.2`, besonders S. 188-195:
  komprimierte Explikation des Schlussmusters und Toy-Modell.

Damit reduziert sich die Abhängigkeit von `xi-e/f` effektiv auf drei
Mechanismen:

1. `Theorem 3.11` liefert den Transportapparat.
2. `Proposition 3.9` liefert die quantitative Sprache der log-volumes.
3. `Remark 3.11.1` + `Remark 3.12.2` formulieren den kritischen Schluss
   `IPL + SHE + fester q-Input -> formale Inklusion`.

Genau in diesem dritten Schritt fehlt die kontrollierte `Ind3`-Aussage.

## Aktuelle Beweiskette mit Status

### Schritt 1. Reduktion auf die Spine

Behauptung:
Die tragende Kette läuft über

- `Theorem 3.11`
- `Corollary 3.12`
- danach `IUTchIV`, `Theorem 1.10`, `Cor. 2.2`, `Cor. 2.3`

Status: `getragen`

Grundlage:
`BEWEISFOLGEN-REDUKTION.md`

### Schritt 2. Theorem 3.11 liefert nur eine Darstellung bis auf Indeterminacies

Behauptung:
Die multiradiale Repräsentation ist nicht exakt, sondern nur bis auf
`Ind1`, `Ind2`, `Ind3` verfügbar.

Status: `getragen`

Primärstelle:
`IUTchIII`, S. 154-156

### Schritt 3. Die echte qualitative Trennlinie ist `(sQ3),(sQ4)` versus `(sQ5)`

Behauptung:
Vor dem Übergang zu log-volumes gibt es noch genug Prime-Strip- und
log-Kummer-Struktur; nach `(sQ5)` wird diese Struktur vergessen.

Status: `getragen`

Primärstelle:
`IUTchIII`, S. 141-144

Folgerung:
Jede echte Reparatur muss **vor** oder **zwischen** `(sQ4)` und `(sQ5)` ansetzen.

### Schritt 4. `Ind1` und `Ind2` sind nicht der Kernrestspalt

Behauptung:
`Ind1` und `Ind2` sind auf log-volume-Niveau Symmetrie-/Normalisierungsphänomene.

Status: `BEWIESEN (durch Primärtext-Analyse 2026-04-24)`

Textbasis (exakte Stellen im searchable IUTchIII.txt):

- Step (x), Zeile 10669-10670: „the resulting log-volumes ∈ R are **invariant**
  with respect to the indeterminacies (Ind1), (Ind2)"
- Prop. 3.9(ii), Zeile 6998-7006: procession-normalized log-volumes kompatibel
  mit mono-analytischen poly-Isomorphismen (= Ind2-Invarianz)
- Theorem 3.11(i), Zeile 9182-9194: Ind1 aus Prozessions-Automorphismen,
  Ind2 aus Ism-Aktionen — beides Symmetriegruppen

### Schritt 5. `Ind3` ist der irreduzible Restspalt

Behauptung:
`Ind3` ist qualitativ anders als `Ind1/2`, weil es nicht aus Symmetrie,
sondern aus einseitiger `upper semi-compatibility` stammt.

Status: `BEWIESEN (durch Primärtext-Analyse 2026-04-24)`

Primärstellen:

- Theorem 3.11(ii), Zeile 9322-9329: Ind3 = „upper semi-compatible" mit
  Inklusionen ⊆ bei v_Q ∈ V^non und Surjektionen ↠ bei v_Q ∈ V^arc.
  Referenz auf Proposition 3.5(ii)(a),(b).
- Proposition 3.5(ii)(a), Zeile 6141-6163: log-shell ENTHÄLT Bilder der
  Galois-invarianten Einheitengruppen (nicht-archimedisch).
- Proposition 3.5(ii)(b), Zeile 6164-6189: abgeschlossene Einheitskugel
  enthält Bilder UND surjiziert via log-link-Iteraten (archimedisch).
- Remark 1.2.2(iv), Zeile 2298-2307: Mochizuki bestätigt explizit, dass es
  KEINE „lower semi-commutativity" gibt — der bound ist notwendig einseitig.
- Step (x), Zeile 10671: „have the effect of converting the indeterminacy
  (Ind3) into an inequality [from above]" — dies ist genau die Behauptung M3.

### Schritt 6. Vergleichbare Größen sind in `Step (xi-d)` wirklich vorhanden

Behauptung:
Nach Hüllenbildung, Determinanten/Tensorpotenzen und Anwendung des log-volume
liegen zwei vergleichbare Größen vor:

- `-|log(Theta)|`
- `-|log(q)|`

Status: `getragen`

Primärstelle:
`IUTchIII`, S. 183, `Step (xi-d)`

### Schritt 7. Der Schluss `xi-e -> xi-f` braucht eine zusätzliche Kontrolle

Behauptung:
Aus

- "Konstruktion relativ zur festen q-seitigen Struktur"

folgt nicht rein formal

- "`-|log(q)|` liegt in der Menge der möglichen Theta-seitigen
  Output-log-volumes".

Status: `offen`

Dies ist die derzeit engste Beweislücke.

## Minimaler Reparaturansatz

### Arbeitsvermutung

Die Reparatur reduziert sich auf ein einziges lokales-globales Lemma
für den `Ind3`-Defekt.

### Vorläufiges Minimallemma

Für feste Daten aus `Theorem 3.11`, für jeden Platz-/Label-Index `(v_Q, j)` und
für den vertikalen log-Kummer-Transport `T_m` existiert eine lokale Defektgröße

`delta_{v_Q,j,m} >= 0`

so dass:

1. `delta_{v_Q,j,m}` genau die Vergrößerung misst, die aus der bloß
   upper-semi-compatible Natur von `Ind3` entsteht;
2. lokal gilt eine Abschätzung der Form

   `mu_{v_Q,j}(Hull(T_m(U^Theta_{v_Q,j}))) <= mu_{v_Q,j}(Q_{v_Q,j}) + delta_{v_Q,j,m}`;

3. die global gewichtete Defektsumme nach Mittelung über `j` nicht positiv ist,
   idealerweise verschwindet.

Wenn dieses Lemma stimmt, wird `xi-f` plausibel tragfähig.
Wenn nicht, scheitert die Reparatur genau dort.

## Strukturelle Lehren aus Zookeeper

Die RH-/Zookeeper-Route ist nicht nur lose Analogie, sondern liefert inzwischen
konkrete Negativ- und Positivmuster, die für den IUT-Fall heuristisch sehr ernst
zu nehmen sind.

### Z1. Die grobe uniforme Massenschranke war der falsche Weg

Im Zookeeper-Pfad war das direkte Kriterium

`|delta_m| <= M_off * d_m / g_min`

formal korrekt, aber **zu grob**:

- der Bound divergierte mit der Skala,
- obwohl der echte Fehler klein blieb,
- weil die Grobschranke die interne Cancellation zerstörte.

Lehre für IUT:

- Ein direktes globales Bounding der gesamten `Ind3`-Defektsumme könnte
  denselben Fehler machen.
- Ein erfolgreicher IUT-Ansatz darf nicht auf einer einzigen uniformen
  Grobschranke für alle lokalen `delta_{v_Q,j,m}` beruhen, wenn diese die
  interne Sign-/Struktur-Cancellation auslöscht.

### Z2. Die reine Geometrie-Route kann formal plausibel und trotzdem falsch sein

Im Zookeeper-Pfad waren mehrere Geometrie-/Gap-Routen instruktiv, aber am Ende
falsch oder richtungsverkehrt:

- `C2al`: Richtungsfehler,
- `C2am`: nur teilweise korrekt,
- `C2an`: explizites Post-Mortem der gescheiterten Geometrie-Route.

Lehre für IUT:

- Auch im IUT-Fall ist Vorsicht geboten, wenn der Reparaturpfad nur über
  Hüllenvergrößerung, lokale Gap-Geometrie oder bloße Containergrößen laufen
  soll.
- Die Hülle ist wahrscheinlich nötig, aber nicht selbst die Wendung.

### Z3. Die Wendung kam über einen einseitigen Kanal

Die eigentliche Wendung im Zookeeper-Pfad war:

- nicht symmetrische Gesamtkontrolle,
- sondern `Off-Cluster One-Sided Abel Closure`,
- also die Kontrolle genau des richtigen einseitigen Kanals.

Lehre für IUT:

- `Ind3` ist selbst ein **einseitiger** Defekt
  (`upper semi-compatibility`, Inklusionen/Surjektionen).
- Das spricht stark dafür, dass auch die gesuchte Reparatur **einseitig**
  formuliert werden muss.
- Ein zweiseitiger oder absolutwertiger Globalbound könnte wieder zu grob sein.

### Z4. Die entscheidende Hilfe kam aus einer exakten Identität

Im Zookeeper-Fall war die entscheidende Wende nicht bloß "bessere Abschätzung",
sondern eine strukturelle Identität:

- Secular-Gleichung,
- Rang-1-Null-Identität,
- kanonische Koeffizientenstruktur,
- danach erst ein passender Transfer.

Lehre für IUT:

- Die wahrscheinlich richtige IUT-Wendung ist nicht eine numerische Kleinheit
  "per se", sondern eine **exakte oder fast-exakte Identität**, die die
  `Ind3`-Defekte in eine cancellationsichtige Form bringt.
- Kandidaten für solche Identitäten müssen im IUT-Fall bei den Stellen gesucht
  werden, an denen schon exakte Struktur vorliegt:
  - `procession-normalized` Mittelung über `j`,
  - Produktformel-/Gradinterpretation der log-volumes,
  - geschlossener Loop vor `(sQ5)`,
  - feste q-Rigidifizierung der `1-column`.

### Z5. Kanonische Profile und reale Defekte müssen getrennt werden

Im Zookeeper-Pfad war ein weiterer wichtiger Schritt:

- kanonischer Hauptterm ≠ realer Fehlerterm,
- erst ein Transferlemma verband beide sinnvoll.

Lehre für IUT:

- Auch im IUT-Fall sollte man unterscheiden zwischen
  1. einem **kanonischen** Defektprofil, das aus der formalen multiradialen
     Maschine und den Hüllen stammt,
  2. dem **realen** log-volume-Defekt, der nach fester q-Rigidifizierung in
     `xi-e/f` tatsächlich relevant ist.

Das spricht dafür, dass wir zusätzlich zum `Ind3`-Cancellation-Lemma
wahrscheinlich ein Transferlemma brauchen:

`kanonisches Ind3-Profil -> realer q-vs-Theta Defekt`.

### Z6. Die gefährliche Seite muss mit kleiner Masse gepaart sein

Die reifste Zookeeper-Intuition am Ende war:

- die "gefährliche Seite" (kleiner Gap) wird immer mit kleiner Seitenmasse
  gepaart,
- nicht durch uniforme Geometrie,
- sondern durch eine bewegliche Massenverteilung.

Lehre für IUT:

Eine mögliche IUT-Analogie wäre:

- die gefährlichen vertikalen `Ind3`-Shifts sind nicht global groß,
  sondern koppeln sich nach `j`-Mittelung / packet- / procession-normalization
  an relativ kleine lokale Hüllenbeiträge.

Das ist noch keine bewiesene Aussage, aber ein sehr plausibler
Strukturkandidat für das gesuchte Lemma.

## Präziser Transfer aus Zookeeper

Die wichtigste methodische Schaerfung aus den Zookeeper-Fehlschlaegen lautet:

- Nicht fragen: "Warum ist der ganze Restdefekt klein?"
- Sondern fragen: "Welcher eine einseitige Kanal ist wirklich gefaehrlich, und
  warum bleibt genau dieser Kanal klein?"

Im Zookeeper-Pfad war die falsche Frage:

- warum `d/g` klein sei,
- oder warum die gesamte Off-Cluster-Masse klein sei.

Die richtige Endfrage war stattdessen:

- warum die **relevanten einseitigen Abel-Partialsummen**
  `B_{m-1}^{off}`, `C_m^{off}` klein bleiben.

Für IUT legt der Primärtext jetzt eine direkte Übersetzung dieser Wendung nahe.

### T1. Die falsche IUT-Frage

Eine zu grobe IUT-Frage waere:

- warum die gesamten `Ind1/Ind2/Ind3` "harmlos" seien,
- oder warum der volle Theta-seitige Hülleffekt global klein sei.

Das ist sehr wahrscheinlich dieselbe Sackgasse wie Zookeeper `C2ak`:

- zu global,
- zu symmetrisch,
- Cancellation-unsichtbar.

### T2. Die richtigere IUT-Frage

Der Text von `Cor. 3.12`, `xi-e/f`, legt eine viel engere Frage nahe:

- Die `1-column`-arithmetische Struktur haelt den q-seitigen Input fest.
- `Ind3` wirkt nur einseitig, weil aus ihm nach `Proposition 3.9` und
  `Theorem 3.11 (ii)` nur eine **Ungleichung von oben** wird.
- Also ist nicht der gesamte Defekt gefaehrlich, sondern nur der Teil des
  Theta-seitigen Output-Kanals, der die Einbettung des festen
  `- |log(q)|` in `R_{<= -|log(Theta)|}` bedroht.

Damit ist das IUT-Analogon der Zookeeper-Endfrage:

> Warum bleibt der wirklich gefaehrliche einseitige `Ind3`-Kanal klein genug,
> damit der feste q-Wert noch in der Theta-seitigen Möglichkeitsmenge liegt?

### T3. Kanonischer Kanal versus realer Defekt

Die Zookeeper-Wende benoetigte die Trennung

- kanonisches Seitenmassen-Profil
- versus reale Partialsummen

plus Transferlemma.

Für IUT ergibt sich eine sehr ?hnliche Trennung:

1. **Kanonisches Ind3-Profil**
   Der formale multiradiale/Hüllen-Output vor dem letzten q-Vergleich, also die
   Theta-seitige Familie möglicher Ausgaenge nach
   `(sQ3) -> (sQ4) -> hull -> det/tensor -> log-volume`.

2. **Realer q-vs-Theta Defekt**
   Die konkrete Frage, ob der feste q-Wert `- |log(q)|` wirklich als Element der
   so konstruierten Theta-seitigen Möglichkeitsmenge gelesen werden darf.

Die Rolle von `C2ar` im IUT-Fall waere daher ein Lemma der Form:

`reale q-vs-Theta Einbettungsfrage = kanonisches Ind3-Profil + kleiner Rest`

Der Rest kann hier nicht frei erfunden werden; er muss aus den exakt
verfügbaren Strukturen stammen:

- `procession-normalized` Mittelung über `j`,
- `global degrees = log-volumes` aus `Proposition 3.9 (iii)`,
- `log-link compatibility` aus `Proposition 3.9 (iv)`,
- feste `1-column`-Rigidifizierung des q-Inputs aus `Remark 3.11.1 (ii), (iii)`.

### T4. Einseitiger Kanal statt symmetrischer Defekt

Im Primärtext steht explizit:

- `Ind3` kommt aus `upper semi-compatibility` mit Inklusionen/Surjektionen;
- die log-volumes "convert the indeterminacy (Ind3) into an inequality from above"
  (`Cor. 3.12`, p. 181).

Das ist genau die Art von Daten, aus der man einen einseitigen Kanal lesen darf.

Arbeitsvermutung:

- Es gibt kein brauchbares zweiseitiges `Ind3`-Bounding.
- Es gibt aber möglicherweise eine brauchbare **einseitige**
  `Ind3`-Kontrolle, weil nur die obere Seite für `xi-e -> xi-f`
  mathematisch relevant ist.

### T5. Vermutete exakte IUT-Identitaet

Die Zookeeper-Wende kam nicht aus besserer Geometrie, sondern aus einer exakten
Identitaet. Im IUT-Fall kommen derzeit vier Kandidaten in Frage:

1. `procession-normalized` Mittelung über `j`;
2. die exakte Identifikation globaler log-volumes mit arithmetischen Graden
   (`Proposition 3.9 (iii)`);
3. die exakte `log-link compatibility` entlang der vertikalen Richtung
   (`Proposition 3.9 (iv)`);
4. die "two tautologically equivalent ways" aus `xi-g`.

Die heuristisch staerkste Vermutung lautet im Moment:

- Die entscheidende Wende wird nicht auf reiner lokaler Hüllebene liegen.
- Sie wird eher aus einer geschlossenen globalen Grad-/Logvolume-Identitaet
  kommen, die den lokalen `Ind3`-Beitrag nur noch als einseitigen Rest stehen
  lässt.

### T6. Konkrete neue Minimalform des Reparaturproblems

Damit reduziert sich die Reparatursuche jetzt nicht mehr nur auf
"Ind3-Cancellation irgendwie", sondern auf eine dreistufige Struktur:

1. Konstruiere ein **kanonisches einseitiges Ind3-Profil**
   auf lokalem Niveau `(v_Q, j, m)`.
2. Zeige ein **Transferlemma**
   `kanonisches Profil -> reale q-vs-Theta Einbettungsfrage`.
3. Finde die **exakte oder fast-exakte Identitaet**, welche nach Mittelung und
   globalem Gradvergleich den gefaehrlichen Kanal klein macht.

Erst diese Dreiheit waere das echte IUT-Analogon zur Zookeeper-Wende.

## Zerlegung in Sublemmata

### Sublemma A: Lokale Hüllenkontrolle

Fixiere `(v_Q, j)`.

Zeige:
Die lokale Theta-Bildmenge besitzt nach Hüllenbildung eine kontrollierte
Darstellung, die mit dem q-seitigen Referenzobjekt überhaupt auf derselben
Vergleichsskala liegt.

Status: `offen`

### Sublemma B: Vertikal-Shift-Defektformel

Fixiere `(v_Q, j, m)`.

Zeige:
Der durch `T_m` induzierte zusätzliche Fehlerterm lässt sich als expliziter
einseitiger Defekt `delta_{v_Q,j,m}` schreiben.

Status: `offen`

Dies ist vermutlich der härteste lokale Schritt.

### Sublemma C: Produktformel-/Normalisierungs-Cancellation

Zeige:
Nach Mittelung über `j` und Summation über `v_Q` canceln die lokalen
`delta_{v_Q,j,m}`-Terme oder bleiben wenigstens global nicht positiv.

Status: `offen`

Das ist der eigentliche Übergang von lokaler zu globaler Kontrolle.

### Sublemma D: Rückschluss auf `xi-f`

Zeige:
Aus A-C folgt tatsächlich

`-|log(q)| in R_{<= -|log(Theta)|}`.

Status: `offen, aber rein formal sobald A-C vorliegen`

## Falsifikationskriterien

Die Reparatur wäre ernsthaft gefährdet oder widerlegt, wenn eines der folgenden
Szenarien eintritt:

1. **Lokaler Blow-up**
   Ein fixes `(v_Q, j)` erzeugt unter `T_m` einen positiven Defekt, der nicht auf
   Hüllen-/Determinantenebene absorbiert werden kann.

2. **Fehlende globale Cancellation**
   Die gewichtete Summe der `delta_{v_Q,j,m}` bleibt in zulässigen Situationen
   echt positiv.

3. **Falscher geschlossener Loop**
   Der in `Remark 3.9.5` behauptete geschlossene Loop trägt nur kategorial,
   aber nicht auf log-volume-Niveau.

4. **Verdeckte Re-Infektion durch `Ind1/2`**
   Bei schärferer Analyse tauchen `Ind1` oder `Ind2` doch wieder als quantitative
   Fehlerterme auf und nicht nur als Invarianzen.

## Nächste konkrete Arbeitsschritte

1. `Proposition 3.9` punktweise gegen `Ind1/2` auswerten:
   - Welche Invarianz ist wirklich bewiesen?
   - Wo ist nur heuristische Redeweise?

2. Ein einziges lokalisiertes Modell fixieren:
   - ein Platz `v_Q`,
   - ein Label `j`,
   - ein vertikaler Shift-Parameter `m`.

3. Die lokale Hülle ausdrücklich in einer einfachen Form notieren
   (Arbeitsbild: `lambda * O` oder äquivalente lokale Containerbeschreibung).

4. Den `Ind3`-Transport entlang `T_m` auf dieser lokalen Beschreibung explizit
   verfolgen.

5. Prüfen, ob Produktformel + Procession-Normalisierung eine echte Cancellation
   erzwingen oder ob an diesem Punkt ein Gegenbeispiel konstruiert werden kann.

6. Explizit **keine** voreilige uniforme Grobschranke über alle lokalen Defekte
   erzwingen, bevor klar ist, ob dadurch strukturelle Cancellation verloren geht
   (Zookeeper-Lektion `C2ak`).

7. Nach einem möglichen **einseitigen** IUT-Kanal suchen:
   - Welche Richtung des `Ind3`-Defekts ist mathematisch wirklich gefährlich?
   - Muss nur diese eine Seite kontrolliert werden?

8. Nach einer exakten oder fast-exakten Identität suchen, die im IUT-Fall die
   Rolle der secular identity / rank-one zero identity spielen könnte.

9. Die archimedische Restfrage nicht mehr monolithisch behandeln, sondern in
   zwei kleinere Soll-Lemmata zerlegen:
   - skalarisierte archimedische Distortion-Control nach
     `Determinante/Tensor`,
   - bereinigte Hüllen-Majorisierung auf der von absorbierbaren
     Konventionstermen befreiten Vergleichsskala.

   Der aktuelle Arbeitsort dafür ist:
   `BEREINIGTES_ARCHIMEDISCHES_NICHTVERGROESSERUNGSLEMMA.md`.

10. Den ersten archimedischen Teilhebel nicht vorschnell als nackte lokale
    Quotienten-Monotonie lesen. Die neue primärtextnaehere Vermutung lautet
    stattdessen:
    - gesucht ist eher eine skalarisierte archimedische Distortion-Control nach
      `Determinante/Tensor`,
    - eventuell nur bis auf absorbierbare uniforme metrische Konventionsterme.

    Der aktuelle Arbeitsort dafür ist:
    `PRIMAERTEXTTEST_A_CLEAN_1.md`.

11. Die neue kleinste lokale Zielgröße für diesen ersten archimedischen
    Teilhebel ist jetzt:
    - nicht absorbierbare skalarisierte archimedische Distortion
      `dist^{arc,ess}_{v_Q,j,m} <= 0`.

    Der aktuelle Arbeitsort dafür ist:
    `SKALARISIERTE_ARCHIMEDISCHE_DISTORTION.md`.

12. Die zugehörige globale archimedische Restform lautet jetzt:
    - `R_arc^ess = R_arc^dist + R_arc^hull`
    - mit `R_arc^dist` als Distortion-Rest und `R_arc^hull` als bereinigtem
      Hüllenrest.

    Der aktuelle Arbeitsort dafür ist:
    `R_ARC_ESS_DIST_HUELLE_ZERLEGUNG.md`.

13. Die beiden globalen Vorzeichenfragen dieser Zerlegung werden nun getrennt
    getestet:
    - `R_arc^dist <= 0`
    - `R_arc^hull <= 0`

    Aktueller Zwischenbefund:
    - die Hüllenseite wirkt textlich plausibler,
    - die Distortion-Seite bleibt der wahrscheinlich härtere Restkern.

    Die aktuellen Arbeitsorte dafür sind:
    `R_ARC_DIST_NICHTPOSITIVITAET.md`
    `R_ARC_HULL_NICHTPOSITIVITAET.md`

14. Für die Intuition und mögliche spätere Testfunktionale gibt es jetzt eine
    geometrische Spur über Gerade- und Dreiecksbilder in einer sternförmigen
    Ballon-Geometrie um einen inneren Fixpunkt.

    Die aktuellen Arbeitsorte dafür sind:
    `INTUITION_DREIECK_GERADE_IM_BALLON.md`
    `MATHEMATISCHE_UEBERSETZUNG_DREIECK_GERADE.md`

15. Die nächste Übersetzungsstufe dieser geometrischen Spur lautet jetzt:
    - Gerade- und Dreieckstests werden als kleine Toy-Versionen von
      logarithmischen Volumenfunktionalen mit Mittelung gelesen.

    Der aktuelle Arbeitsort dafür ist:
    `LOGVOLUME_BRUECKE_GERADE_DREIECK.md`

16. Aus der Mehrpunkt-Intuition ergibt sich jetzt ein erstes
    Toy-Konfigurationslemma:
    - mehrere kohärente Testregionen können Distortion strenger binden als
      ein einzelner Punkt,
    - weil nicht nur Lage, sondern auch Richtungs- und
      Flächenkohärenz mitgetestet wird.

    Der aktuelle Arbeitsort dafür ist:
    `KONFIGURATIONSLEMMA_TOY.md`

17. Die erste textnahe Kandidatenspur für die Rolle der Toy-Konfiguration
    `Sigma` ist jetzt:
    - nicht freie Geometrie,
    - sondern die kanonische `j`-Familie mit ihrer Mittelung.

    Der aktuelle Arbeitsort dafür ist:
    `J_FAMILIE_ALS_TESTKONFIGURATION.md`

18. Ein direkter Primärtexttest dieser `j`-Spur ergibt jetzt:
    - `j` ist auf p. 181 nicht blosses Averaging,
    - sondern coarse-space-Bildung des formalen Quotienten plus
      `F_l^x`-Symmetrie plus teilweise Tensor-Kopplung der Label-Skalen.

    Das ist eine diskrete Vor-Rigiditaet, aber noch kein fertiges
    archimedisches Cancellation-Lemma.

    Der aktuelle Arbeitsort dafür ist:
    `J_MITTELUNG_RIGIDITAETSTEST.md`

19. Die nächste Zuspitzung dieser Spur ergibt jetzt:
    - Tensor-Kopplung der `j`-Labels plus `Proposition 3.9 (iii),(iv)`
      schliessen positiven archimedischen Distortion-Rest noch nicht direkt aus,
    - reduzieren ihn aber sehr wahrscheinlich auf die Form eines globalen,
      kohÃ¤renten, degree-tragenden Restes.

    Damit ist die offene Frage enger:
    - nicht mehr lokaler positiver Ausreisser,
    - sondern möglicher globaler Degree-Rest trotz doppelter q-Identifikation.

    Der aktuelle Arbeitsort dafür ist:
    `TENSORKOPPLUNG_UND_DEGREE_CLOSURE.md`

20. Der letzte verbleibende Gegner ist jetzt als eigenes Soll-Lemma
    isoliert:
    - nicht mehr lokaler positiver Distortion-Rest,
    - sondern positiver globaler Degree-Rest trotz doppelter
      q-Identifikation aus `xi-e`, `xi-g`.

    Der aktuelle Arbeitsort dafür ist:
    `GLOBALER_DEGREE_REST_VS_Q_IDENTIFIKATION.md`

21. Die vier möglichen Ausweichstellen dieses letzten Soll-Lemmas sind jetzt
    erstmals gerankt:
    - `1-column`-Rigidifizierung und doppelte q-Berechnung wirken fast dicht,
    - die weichste Stelle bleibt derzeit die saubere Entfernung absorbierbarer
      archimedischer Konventionsterme,
    - daneben bleibt noch die vollständige Überführung auf dieselbe
      Degree-Bühne etwas offener.

    Der aktuelle Arbeitsort dafür ist:
    `W_Q_DEG_STARK_AUSWEICHSTELLEN.md`

22. Für die aktuelle Tragfähigkeitsprobe wird der Primärtext nun vorläufig
    ausgeblendet und nur der algebraische Rechenkern betrachtet.

    Der neue Fixversuch lautet:
    - Distortion nicht direkt nichtpositiv machen,
    - sondern in absorbierbaren Mittelwertmodus plus gewichteten
      Nullmittelrest zerlegen,
    - so dass nur noch der HÃ¼llenrest nichtpositiv sein muss.

    Der aktuelle Arbeitsort dafür ist:
    `RECHENKERN_FIXVERSUCH.md`

23. Die Rueckrechnung dieses Rechenkern-Fixes ergibt jetzt:
    - der Fix braucht kanonische Gewichte, additive Restform,
      einen mathematisch ausgezeichneten absorbierbaren Modusraum,
      HÃ¼llen-Nichtpositivitaet und `R_non <= 0`;
    - die staerkste Form `A = span(1)` ist noch nicht bewiesen;
    - realistisch muss eventuell ein Projektionslemma auf einen größeren
      absorbierbaren Modusraum formuliert werden.

    Der aktuelle Arbeitsort dafür ist:
    `RECHENKERN_BEDINGUNGEN_UND_NATUERLICHKEIT.md`

24. Der direkte Vergleich dieser Rechenkern-Bedingungen zwischen
    unserer Gabel und dem Ursprungsbeweis ergibt jetzt:
    - in der Gabel liegt die eigentliche Staerke bei additiver Restform und
      Modusraum-Frage,
    - im Ursprung liegen Staerken bei Gewichten, HÃ¼llen-Absorption und
      nichtarchimedischer Richtung,
    - der operative Schluss lautet derzeit:
      in der Gabel bleiben, aber gezielt Material aus dem Ursprung transferieren.

    Der aktuelle Arbeitsort dafür ist:
    `VERGLEICH_GABEL_VS_URSPRUNG_RECHENKERN.md`

25. Die Minimalübernahme aus dem Ursprung ist jetzt weiter komprimiert:
    - `K1` nur noch als kanonischer Mitteloperator,
    - `K4` und `K5` können für den Rechenkern sogar zu einer einzigen
      Basisungleichung zusammengezogen werden.

    Damit bleibt als eigentliche neue Gabel-Aufgabe fast nur noch:
    - der richtige absorbierbare Modusraum für die Distortion.

    Der aktuelle Arbeitsort dafür ist:
    `MINIMALTRANSFER_K1_K4_K5.md`

26. Ab jetzt gelten `K1`, `K4`, `K5` in dieser Minimalform als gegebener
    Sockel.

    Die offene Hauptarbeit liegt nur noch bei:
    - `K2` additive Restform
    - `K3` absorbierbarer Modusraum / Projektionslemma

    Der aktuelle Arbeitsort dafür ist:
    `K2_K3_KERNPROGRAMM.md`

27. Der erste direkte Test von `K2` ergibt jetzt:
    - die additive Restform ist roh bereits eine exakte Teleskop-Identitaet,
    - nach Bereinigung scheitert sie nur bei inkohÃ¤renter Buchhaltung,
      nicht an einem tiefen Strukturproblem.

    Damit ist `K2` wahrscheinlich fast erfuellt; der eigentliche harte Rest
    sitzt noch klarer in `K3`.

    Der aktuelle Arbeitsort dafür ist:
    `K2_ADDITIVITAETSTEST.md`

28. Der erste direkte Test von `K3` ergibt jetzt:
    - auf dem bereits stark komprimierten Rechenkern ist
      `A = span(1)` der natürliche Default-Kandidat,
    - ein größerer absorbierbarer Modusraum würde nun eine zusätzliche
      kanonische Mehrfachstruktur verlangen.

    Damit ist `K3` jetzt schÃ¤rfer:
    - nicht mehr "welcher Modusraum irgendwie?",
    - sondern "gibt es zwingend mehr als den konstanten Modus?".

    Der aktuelle Arbeitsort dafür ist:
    `K3_MODUSRAUMTEST.md`

29. Der nächste Ausschlusstest für `K3` ergibt jetzt:
    - ein größerer absorbierbarer Modusraum hätte im komprimierten Kern nur
      dann Platz, wenn wieder zusätzliche Basisskalen oder kanonische
      Mehrfachstruktur eintreten;
    - solange das nicht geschieht, kann `K3` provisorisch als fast geschlossen
      behandelt werden.

    Der aktuelle Arbeitsort dafür ist:
    `K3_MEHRFACHTRUKTUR_AUSSCHLUSS.md`

30. Der aktuelle Rechenkern ist jetzt erstmals als provisorisch geschlossenes
    Satzschema ausgeschrieben:
    - `S1` kanonischer Mitteloperator,
    - `S2` Basisungleichung,
    - `K2` kohärente additive Restform,
    - `K3` absorbierbarer Modusraum `span(1)`,
    - daraus folgt direkt `R_Ind3 <= 0`.

    Die kleinste verbleibende ehrliche Sollbruchstelle ist jetzt nur noch:
    - ob spätere konkrete Modellierung doch eine unvermeidbare kanonische
      Mehrfachstruktur in den komprimierten Kern zurückbringt.

    Der aktuelle Arbeitsort dafür ist:
    `SATZSCHEMA_RECHENKERN.md`

31. Der nächste Gegentest gegen den Rechenkern ist jetzt explizit als
    Inkompatibilitaetstest formuliert:
    - gesucht wird nicht mehr eine weitere positive Stuetze,
      sondern eine Struktur, die den komprimierten Kern selbst verbietet;
    - echte Restgefahr besteht danach fast nur noch in
      unvermeidbarer Mehrskaligkeit oder kanonischer Block-/Orbitstruktur;
    - lokale Vorzeichenfragen wirken dagegen nicht mehr wie der eigentliche
      Gegner.

    Der aktuelle Arbeitsort dafür ist:
    `INKOMPATIBILITAETSTEST_RECHENKERN.md`

32. Die einzig ernste Restgefahr des aktuellen Kerns ist jetzt weiter
    konkretisiert:
    - gesucht wird eine zweite unvermeidbare kanonische Richtung,
      nicht irgendeine lineare Freiheit;
    - diese könnte nur auftreten als
      zweites skalares Funktional,
      kanonische Blockstruktur,
      oder kanonische nichtkonstante Nullmode.

    Der aktuelle Arbeitsort dafür ist:
    `ZWEITE_RICHTUNG_TEST.md`

33. Die Frage, gegen welche Instanz der aktuelle Kern getestet werden soll,
    ist jetzt explizit entschieden:
    - nicht nur gegen den Ursprung,
      und nicht nur gegen die Zielaussage,
      sondern gegen beides;
    - die Reihenfolge ist asymmetrisch:
      zuerst gegen `abc` als Wahrheitsprobe,
      danach gegen den Ursprung als Abstammungsprobe.

    Der aktuelle Arbeitsort dafür ist:
    `TESTMATRIX_ABC_VS_URSPRUNG.md`

34. Die erste Wahrheitsprobe gegen die `abc`-Aussage selbst ist jetzt
    ausgearbeitet:
    - `A1` Überstärke wirkt derzeit nicht wie der Hauptgegner,
    - `A2` Blindheit gegen unvermeidbare Mehrstruktur bleibt die eigentliche
      Restgefahr,
    - `A3` Symmetriekompression wirkt momentan eher pro Kern;
    - vorläufig wirkt der neue Kern für die Zielaussage selbst eher
      natürlich und möglicherweise sogar passender als der lange
      Ursprungsweg.

    Der aktuelle Arbeitsort dafür ist:
    `ABC_WAHRHEITSPROBE.md`

35. Der erste konkrete Suchtest nach einer zweiten kanonischen Richtung gegen
    die `abc`-Aussage selbst ist jetzt ausgearbeitet:
    - `N1` gleiches Mittel, anderer Schluss wirkt derzeit eher schwach,
    - `N3` blockempfindlicher Schluss wirkt gegen `abc` eher sekundaer,
    - `N2` kanonische nichtkonstante Nullmode bleibt die eigentliche offene
      Restgefahr.

    Der aktuelle Arbeitsort dafür ist:
    `ABC_ZWEITE_RICHTUNG_SUCHTEST.md`

36. Der lange Ursprungsbeweis ist jetzt explizit in
    Umweg und Restkern zerlegt:
    - er baut mehr als nur den Schlusskern,
      naemlich Transportmaschine, Vergleichsbühne und globale Absicherung;
    - für den kurzen Kern wirken nur wenige Teile wirklich unverzichtbar,
      vor allem
      `1-column`,
      Mittelung/log-volume,
      `Proposition 3.9`,
      und die Trennung
      `Ind1/Ind2` vs. `Ind3`;
    - der Rest wirkt derzeit eher ersetzbar oder Ballast für den
      nackten Schlussauftrag.

    Der aktuelle Arbeitsort dafür ist:
    `URSPRUNGSBEWEIS_UMWEG_UND_RESTKERN.md`

37. Der nicht eliminierbare Rest des Umwegs ist jetzt noch enger
    herausgezogen:
    - als kleinster harter Erbrest erscheinen derzeit nur noch
      `R1` bis `R5`:
      fester q-Anker,
      gemeinsame skalare Vergleichssprache,
      genug Theta-Profil,
      Trennung Invarianz vs. echter Rest,
      exakte globale Closure;
    - alles Weitere wirkt im Moment nur dann unverzichtbar,
      wenn es sich später nicht auf dieses Paket zurückführen lässt.

    Der aktuelle Arbeitsort dafür ist:
    `NICHT_ELIMINIERBARER_REST_DES_UMWEGS.md`

38. Der erste konkrete Ursprungstest auf einen möglichen sechsten
    nicht reduzierbaren Baustein ist jetzt ausgearbeitet:
    - ein klarer sechster Baustein ist bislang nicht sichtbar;
    - der staerkste Restverdacht liegt derzeit bei
      kanonischer Block-/Orbitstruktur
      oder archimedischer Distortion-Control;
    - letztere wirkt im Moment aber noch eher wie eine Ausfaltung von
      `R4 + R5` als wie ein echter neuer Grundbaustein.

    Der aktuelle Arbeitsort dafür ist:
    `SECHSTER_BAUSTEIN_URSPRUNGSTEST.md`

39. Die Folgen eines erfolgreichen Patches für den Ursprungsbeweis sind jetzt
    explizit in einer Wenn-dann-Matrix festgehalten:
    - Tragfähigkeit des neuen Kerns allein validiert den Ursprungsbeweis
      noch nicht automatisch;
    - erst die Rueckbindungsphase entscheidet,
      ob Gap-Fueller,
      echter Patch
      oder abstammende Gabel vorliegt.

    Der aktuelle Arbeitsort dafür ist:
    `PATCH_FOLGEN_FUER_URSPRUNG.md`

40. Der direkte Reduktionstest für den staerksten Restverdacht `S6-K4`
    ist jetzt ausgearbeitet:
    - archimedische Distortion-Control wirkt bislang eher als haerteste
      konkrete Ausfaltung von `R4 + R5`
      denn als eigener neuer Grundbaustein;
    - wenn diese Reduktion später scheitert,
      dann sehr wahrscheinlich nur,
      weil dort bereits bekannte Mehrstruktur
      (zweite Skala / Blockstruktur / Nullmode)
      wirklich materialisiert.

    Der aktuelle Arbeitsort dafür ist:
    `S6K4_REDUKTION_AUF_R4_R5.md`

41. Der direkte Materialisierungstest für den letzten grossen
    Ursprungssprengsatz `S6-K2` ist jetzt ausgearbeitet:
    - die `j`-/Orbitwelt traegt stark strukturierte Mittelung,
      Symmetrie und Vor-Rigiditaet;
    - aber bisher ist noch keine echte nicht eliminierbare
      Block-/Orbitstruktur materialisiert;
    - die staerkste Restgefahr bleibt eine mögliche kanonische
      nichtkonstante Orbit-Nullmode.

    Der aktuelle Arbeitsort dafür ist:
    `S6K2_BLOCK_ORBIT_MATERIALISIERUNGSTEST.md`

42. Der erste konkrete Konstruktionsversuch für die staerkste Restgefahr
    `B2` ist jetzt ausgearbeitet:
    - Charaktermoden sind nicht kanonisch genug,
    - Orbitblock-Moden setzen die Blockstruktur schon voraus,
    - Tensor-Reaktionsmoden wirken bislang eher bindend als modenerzeugend,
    - paarweise Antisymmetriemoden verlassen die bisherige Kernarchitektur;
    - damit bleibt auch `B2` nach Konstruktionsversuch unmaterialisiert.

    Der aktuelle Arbeitsort dafür ist:
    `B2_ORBIT_NULLMODE_KONSTRUKTIONSVERSUCH.md`

43. Die Modusraumfrage wird jetzt nicht mehr nur abstrakt diskutiert,
    sondern in expliziten endlichen Spielzeugmodellen getestet:
    - transitive Einskalen-Welt,
    - nichtkanonische Zweiblock-Welt,
    - echte kanonische Zweiblock-Welt,
    - gekoppelte Zweiblock-Welt,
    - Charakter- und `m`-Drift-Modelle.
    Der Kernbefund lautet:
    - ein zweiter Modus überlebt nur in einer echten `T2`-Situation,
      also bei kanonischer Blockstruktur plus zweiter skalarer Sichtbarkeit.

    Der aktuelle Arbeitsort dafür ist:
    `MODELLTHEORIE_D_ESS_SPIELZEUGMODELLE.md`

44. Aus diesen Modellen ist jetzt ein erstes präzises Rigidity-Schema
    formuliert:
    - unter Einskaligkeit,
      fehlender kanonischer Blockzerlegung
      und Absorbierbarkeit als reiner Renormierung
      folgt notwendig
      `A(d^ess) = 0`;
    - die eigentliche Restfrage ist damit nicht mehr der letzte Mittelwert,
      sondern ob eines der Axiome `X,Y,Z` im IUT-Kern wirklich scheitert.

    Der aktuelle Arbeitsort dafür ist:
    `RIGIDITY_LEMMA_D_ESS.md`

45. Die Suche nach einem zweiten Modus ist jetzt als systematische Matrix
    organisiert:
    - Charaktermodus,
      Blockkontrast,
      `m`-Drift,
      Ortsmodus,
      Tensor-Reaktionsmodus,
      Paarmodus
      werden jeweils gegen Kanonizitaet,
      Einskalen-Closure,
      Blockbedarf,
      Kopplungsnivellierung
      und Absorbierbarkeit getestet.

    Aktueller Kernbefund:
    - der einzige wirklich gefaehrliche Suchkorridor ist derzeit
      `kanonische Blockstruktur + zweite Skala + degree-tragender Kontrast`.

    Der aktuelle Arbeitsort dafür ist:
    `ZWEITER_MODUS_SYSTEMATISCHE_SUCHE.md`

46. Der einzig wirklich gefaehrliche Spielzeugtyp `T2` ist jetzt direkt auf
    den komprimierten IUT-Kern rueckgemappt:
    - noetig waeren zugleich
      kanonische Blockstruktur,
      zweite skalar sichtbare Richtung
      und blockempfindliche Closure;
    - bisher ist keiner dieser drei Traeger im IUT-Kern klar materialisiert,
      mehrere prominente Mechanismen wirken sogar eher anti-`T2`
      (`xi-g`, globale Degree-Closure, Tensor-Kopplung).

    Der aktuelle Arbeitsort dafür ist:
    `T2_MODELL_AUF_IUT_KERN.md`

47. Der staerkste `T2`-Verdachtsort, naemlich eine mögliche echte
    Endblock-Struktur der `j`-Welt, ist jetzt gesondert getestet:
    - die `j`-Welt traegt klar mehr als blosses Mitteln,
      naemlich Symmetrie, coarse-space-Bildung und Vor-Rigiditaet;
    - aber bisher keine kanonische Endblock-Zerlegung, die auf der globalen
      Schlussbühne erhalten bleibt.

    Der aktuelle Arbeitsort dafür ist:
    `J_WELT_ENDBLOCKTEST.md`

48. Die zweite mögliche `T2`-Quelle, naemlich eine zweite globale
    degree-tragende Skala, ist jetzt ebenfalls separat getestet:
    - aktuell ist kein zweiter kanonischer Funktional neben der globalen
      Degree-/Logvolume-Bühne materialisiert;
    - `Proposition 3.9 (iii),(iv)` sowie `xi-g` wirken derzeit eher als
      Identifikations- und Kohärenzmechanismen denn als zweite Skala.

    Der aktuelle Arbeitsort dafür ist:
    `ZWEITE_SKALA_DEGREE_TEST.md`

49. Das Rigidity-Axiom `X` ist jetzt als eigener Primärtexttest gefasst:
    - `Proposition 3.9 (iii)` stuetzt die Lesart einer einzigen globalen
      Degree-Bühne,
    - `(iv)` und `xi-g` wirken eher als Kohärenz- und
      Identifikationsmechanismen denn als zweite Skalenquelle;
    - damit ist `X` derzeit `plausibel bis stark plausibel`.

    Der aktuelle Arbeitsort dafür ist:
    `X_EINSKALIGKEIT_PRIMAERTEXTTEST.md`

50. Das Rigidity-Axiom `Y` ist jetzt ebenfalls als eigener Primärtexttest
    gefasst:
    - die `j`-Welt traegt Symmetrie, coarse-space-Bildung und Vor-Rigiditaet,
      aber noch keine kanonische Schluss-Blockwelt;
    - damit ist `Y` derzeit `stark plausibel`.

    Der aktuelle Arbeitsort dafür ist:
    `Y_BLOCKFREIHEIT_PRIMAERTEXTTEST.md`

51. Das Rigidity-Axiom `Z` ist jetzt als eigener Primärtexttest gefasst:
    - absorbierbare Freiheitsgrade sind durch Normalisierung,
      Konvention und globale Buchhaltung real motiviert,
    - aber der Primärtext fixiert den absorbierbaren Raum noch nicht fein
      genug, um schon `span(1)` zu erzwingen;
    - damit ist `Z` in schwacher Form plausibel, in starker Form aber offen.

    Der aktuelle Arbeitsort dafür ist:
    `Z_ABSORBIERBARKEIT_PRIMAERTEXTTEST.md`

52. Die weiche Stelle `Z` ist jetzt noch feiner in konkrete Projektorkandidaten
    zerlegt:
    - Konstantenprojektor `P_const(d) = A(d)*1`,
    - Blockprojektor,
    - Orts-/`m`-Projektor,
    - kleiner kanonischer Profilprojektor.
    Der aktuelle Befund lautet:
    - `P_const` ist der klare primärtextnahe Default,
    - ein größerer Projektorraum bleibt nur als Ersatzform plausibel,
      wenn später positive Zusatzstruktur auftaucht.

    Der aktuelle Arbeitsort dafür ist:
    `Z_PROJEKTORKANDIDATEN_TEST.md`

53. Die Vergleichsfrage
    `span(1)` versus größerer kanonischer Modusraum
    ist jetzt als eigene Entscheidungslage ausgearbeitet:
    - `span(1)` ist die natürlichere Hauptspur,
    - ein größerer Raum bleibt die kontrollierte Fallback-Option,
      aber nicht die derzeit primärtextnahe Default-Lesart.

    Der aktuelle Arbeitsort dafür ist:
    `SPAN1_VS_GROESSERER_MODUSRAUM.md`

54. Die letzte weichere Ausweichform gegen `span(1)`,
    naemlich ein kleiner kanonischer Profilraum `P_prof`,
    ist jetzt als eigene Suchmatrix getestet:
    - mögliche Quellen waeren
      feinere Normalisierung,
      kanonische Symmetrieprofile,
      Tensor-/Link-Restprofile
      oder metrische Konventionsprofile;
    - keine dieser Quellen liefert bisher eine konkret ausgezeichnete
      nichtkonstante Profilfamilie.

    Aktueller Befund:
    - `P_prof` bleibt logisch möglich,
      aber nicht positiv gestuetzt;
    - `span(1)` bleibt damit weiter der Default,
      `P_prof` nur die letzte theoretische Ersatzform.

    Der aktuelle Arbeitsort dafür ist:
    `KLEINER_KANONISCHER_PROFILRAUM_TEST.md`

55. Die scharfste verbleibende Restfrage gegen `span(1)` ist jetzt als
    positiver Auszeichnungstest formuliert:
    - gesucht wurde, ob irgendwo im komprimierten Kern ein
      nichtkonstanter absorbierbarer Profilmodus aktiv ausgezeichnet wird;
    - getestet wurden als mögliche Herkunftsorte:
      packet-/procession-normalization,
      `j`-Symmetrie,
      Tensor-/Link-Kopplung,
      archimedische Konventionsterme,
      globale Degree-Closure;
    - keiner dieser Orte liefert bisher eine positive Auszeichnung eines
      nichtkonstanten absorbierbaren Profils.

    Aktueller Befund:
    - `span(1)` ist damit nicht nur der sparsamste,
      sondern der einzige aktuell positiv verankerte Projektorkandidat.

    Der aktuelle Arbeitsort dafür ist:
    `POSITIV_AUSGEZEICHNETER_PROFILMODUS_TEST.md`

56. Der gesamte aktuelle K3-Befund ist jetzt als fast beweisfaehige
    Kernproposition verdichtet:
    - unter Einskaligkeit,
      fehlender Schluss-Blockwelt,
      Absorbierbarkeit nur als Renormierung
      und fehlender positiver Auszeichnung eines nichtkonstanten
      Profilmodus
      ist `P_const(d)=A(d)*1` die einzige aktuell positiv verankerte
      Hauptspur;
    - damit folgt auf der Hauptspur
      `A(d^ess)=0`;
    - die einzige ehrliche Restoffenheit ist nun ein später doch noch
      materialisierter kleiner kanonischer Profilraum.

    Der aktuelle Arbeitsort dafür ist:
    `KERNPROPOSITION_RIGIDITY.md`

57. Die Rigidity-Hauptspur ist jetzt direkt mit dem Rechenkern verheiratet:
    - unter dem aktuellen Hauptpfad
      `M_abs = span(1)` und damit `A(d^ess)=0`
      schliesst sich der algebraische Kern sofort zu
      `R_Ind3 <= 0`;
    - die algebraische Schlussrechnung ist damit nicht mehr der eigentliche
      Engpass;
    - die ehrliche Restoffenheit sitzt jetzt fast nur noch in der Frage,
      ob später doch ein positiv materialisierter kleiner kanonischer
      Profilraum `span(1)` ersetzt.

    Der aktuelle Arbeitsort dafür ist:
    `KERNPROPOSITION_PLUS_RECHENKERN.md`

58. Der fast geschlossene Rechenkern ist jetzt erstmals direkt nach vorne auf
    die eigentliche Engstelle `xi-e -> xi-f` gespiegelt:
    - wenn der primärtextliche Obstruktionsterm wirklich mit
      `O = L_q - L_Theta` identisch ist
      und dieser über die globale Closure-Normalform genau zu
      `R_Ind3` wird,
      dann traegt bereits
      `R_Ind3 <= 0`
      den skalaren Kern von `xi-f`;
    - die algebraische Nichtpositivitaet ist damit nicht mehr die größte
      Restkante;
    - die neue Engstelle ist jetzt vor allem die semantische Rueckbindung:
      ob die primärtextliche `xi-e/f`-Obstruktion wirklich exakt
      unser globales `R_Ind3` ist.

    Der aktuelle Arbeitsort dafür ist:
    `R_IND3_KERNSCHLUSS_AUF_XI_E_F.md`

59. Die neue semantische Rueckbindungskante von `xi-e`, `xi-f`, `xi-g`
    ist jetzt als eigener Identifikationstest ausgearbeitet:
    - `xi-e` liest sich derzeit am natürlichsten als
      `L_q = G_dir`;
    - `xi-g` liest sich derzeit am natürlichsten als
      `G_dir = G_trans`;
    - `xi-f` liest sich prima facie bereits als reine skalare
      Ordnungsablesung
      `L_q <= L_Theta`;
    - damit bleibt als letzter möglicher semantischer Gegner nur noch
      ein Zusatzrest `S_sem`,
      also die Frage, ob zwischen textlicher Inklusionssprache und unserer
      skalaren Closure-Normalform noch irgendein eigenstaendiger Rest steht;
    - aktuell ist ein solcher `S_sem` logisch noch denkbar,
      aber nicht positiv materialisiert.

    Der aktuelle Arbeitsort dafür ist:
    `XI_E_F_G_DIR_G_TRANS_IDENTIFIKATION.md`

60. Der letzte mögliche semantische Zusatzrest `S_sem` ist jetzt als
    direkter Negativtest gegen seine drei möglichen Quellen zerlegt:
    - `S1` Inklusions-zu-Skalar-Umsatzrest wirkt derzeit formal schwach;
    - `S3` verdeckter Ordnungsrest wirkt ebenfalls formal schwach;
    - wenn `S_sem > 0` überhaupt noch existiert,
      dann fast nur noch über `S2`,
      also als Frage,
      ob `G_trans` wirklich exakt dieselbe Endgröße trifft wie die
      primärtextlich relevante Theta-Schwelle;
    - damit ist die semantische Restkante erneut geschrumpft:
      von allgemeinem Bedeutungsrest
      auf eine einzige Endgrößen-Identifikationsfrage.

    Der aktuelle Arbeitsort dafür ist:
    `S_SEM_NEGATIVTEST.md`

61. Der letzte verbleibende semantische Restkorridor `S2`
    ist jetzt noch einmal intern zerlegt:
    - `T1` falsche Zielbühne wirkt derzeit schwach;
    - `T3` doppelte Theta-Endgröße wirkt derzeit schwach;
    - wenn `S2 > 0` überhaupt noch existiert,
      dann fast nur noch über `T2`,
      also über einen möglichen versteckten Endprojektionsrest
      zwischen `G_trans` und `L_Theta`;
    - damit ist die semantische Kante weiter geschrumpft:
      von einem allgemeinen Endgrößen-Zweifel
      auf einen einzigen möglichen letzten Projektionsrest.

    Der aktuelle Arbeitsort dafür ist:
    `S2_ENDGROESSEN_IDENTIFIKATIONSTEST.md`

62. Der letzte verbleibende semantische Restkorridor `T2`
    ist jetzt selbst nochmals zerlegt:
    - `P1` globale Zusatzauswahl nach Closure wirkt derzeit schwach;
    - `P3` finale Rang-/Determinanten-Projektion wirkt derzeit schwach;
    - wenn `T2 > 0` überhaupt noch existiert,
      dann fast nur noch über `P2`,
      also über eine mögliche letzte Zusatzauswertung der Theta-Hülle;
    - damit ist die gesamte semantische Rueckbindungskante fast auf einen
      einzigen letzten Hülle-Restpunkt zusammengeschoben.

    Der aktuelle Arbeitsort dafür ist:
    `T2_ENDPROJEKTIONSREST_TEST.md`

63. Der letzte verbleibende semantische Restpunkt `P2`
    ist jetzt selbst nochmals zerlegt:
    - `H1` Zwischenhülle statt Endhülle wirkt derzeit schwach;
    - `H3` anderes finales Endfunktional wirkt derzeit schwach;
    - wenn `P2 > 0` überhaupt noch existiert,
      dann fast nur noch über `H2`,
      also über eine mögliche mehrstufige Endablesung der Theta-Hülle;
    - damit ist die Rueckbindungskante jetzt fast auf einen einzigen
      möglichen Hullen-Lesefehler zusammengedrueckt.

    Der aktuelle Arbeitsort dafür ist:
    `P2_HUELLENSCHWELLE_TEST.md`

64. Der letzte verbleibende semantische Restkorridor `H2`
    ist jetzt selbst nochmals zerlegt:
    - `E1` die Halbgerade sei noch nicht Endaussage wirkt derzeit schwach;
    - `E3` die Hülle werde erst durch Schlusslesen vollendet wirkt derzeit
      schwach;
    - wenn `H2 > 0` überhaupt noch existiert,
      dann fast nur noch über `E2`,
      also über eine mögliche letzte versteckte semantische Umschaltung
      zwischen Halbgeradenform und skalarer Auslesung;
    - damit ist die gesamte Rueckbindungskante fast bis auf einen einzigen
      möglichen Umschaltungsrest abgeschmolzen.

    Der aktuelle Arbeitsort dafür ist:
    `H2_ENDABLESUNG_DER_HUELLE_TEST.md`

65. Der letzte verbleibende semantische Restkorridor `E2`
    ist jetzt selbst nochmals zerlegt:
    - `U1` Typwechsel mit Mehrinformation wirkt derzeit schwach;
    - `U3` nicht triviale Leseregel wirkt derzeit schwach;
    - wenn `E2 > 0` überhaupt noch existiert,
      dann fast nur noch über `U2`,
      also über eine mögliche letzte verdeckte Quantifizierung
      in der Lesart von `xi-f`;
    - damit ist die gesamte Rueckbindungskante jetzt praktisch auf einen
      einzigen letzten Quantifizierungsrest reduziert.

    Der aktuelle Arbeitsort dafür ist:
    `E2_UMSCHALTUNGSREST_TEST.md`

66. Der letzte verbleibende semantische Restkorridor `U2`
    ist jetzt selbst nochmals zerlegt:
    - `Q1` Familienquantifizierung wirkt derzeit schwach;
    - `Q3` Auswahlquantifizierung wirkt derzeit schwach;
    - wenn `U2 > 0` überhaupt noch existiert,
      dann fast nur noch über `Q2`,
      also über eine mögliche letzte Uniformitaetsquantifizierung
      in der Lesart von `xi-f`;
    - damit ist die gesamte Rueckbindungskante jetzt praktisch auf einen
      einzigen letzten Uniformitaetsrest reduziert.

    Der aktuelle Arbeitsort dafür ist:
    `U2_VERDECKTE_QUANTIFIZIERUNG_TEST.md`

67. Der Gesamtstand ist jetzt in einer eigenen Bilanz zusammengezogen:
    - der algebraische Kern wirkt fast geschlossen,
    - die semantische Rueckbindung ist praktisch nur noch auf `Q2`
      reduziert,
    - der Status ist derzeit am ehesten
      `stark verdichteter Patch-Kandidat`,
      aber noch nicht fertige Reparatur;
    - der beste kurze Projektstatus lautet:
      kein fertiger Beweis, aber auch kein blosser forensischer Nebel mehr.

    Der aktuelle Arbeitsort dafür ist:
    `WO_STEHEN_WIR_JETZT.md`

68. Die Publikationslage ist jetzt explizit in Status und Zieltitel getrennt:
    - aktueller ehrlicher Status:
      `Patch-Kandidat mit offener Rueckbindung`;
    - aktuelle Tendenz:
      naeher bei `Patch` als bei `Gabel`,
      aber noch nicht `Gap-Fueller`;
    - empfohlener Zieltitel:
      `A Patch of the IUT Core Inequality for abc`.

    Der aktuelle Arbeitsort dafür ist:
    `TITELSTRATEGIE_UND_STATUS.md`

69. Die Übergeordnete Projektlogik der aktuellen Gabel ist jetzt explizit
    fixiert:
    - zuerst Tragfähigkeitsprobe des neuen Kerns,
    - erst danach Rueckbindung an den Ursprungsbeweis,
    - erst danach Entscheidung zwischen
      Gap-Fueller, Patch oder eigener abstammender Gabel.

    Der aktuelle Arbeitsort dafür ist:
    `GABEL_LOGIK.md`

70. Die Rueckbindung an den Ursprung ist jetzt als eigener Statusblock
    zusammengezogen:
    - stabil rueckgebunden wirken derzeit
      die Lokalisierung auf `xi-e -> xi-f`,
      die skalare Lesart
      `xi-e => L_q = G_dir`,
      `xi-g => G_dir = G_trans`,
      `xi-f => L_q <= L_Theta`,
      sowie das Ausbleiben eines materialisierten sechsten Bausteins;
    - gegen eine echte Gabel spricht aktuell,
      dass weder zweite Skala noch Schluss-Blockwelt
      noch ein eigenstaendiger semantischer Endrest
      positiv materialisiert sind;
    - gegen einen reinen Gap-Fueller spricht aktuell noch,
      dass der letzte Uniformitaets-/Variationsrest,
      die exakte Identifikation des Originalobstruktionsrestes mit
      `R_Ind3`,
      und mögliche Folgekorrekturen
      noch nicht vollends abgeschlossen sind;
    - die beste aktuelle Typformel lautet daher:
      `stark rueckgebundener Patch-Kandidat`,
      naeher bei `Patch` als bei `Gabel`,
      aber noch nicht `Gap-Fueller`.

    Der aktuelle Arbeitsort dafür ist:
    `RUECKBINDUNG_AN_DEN_URSPRUNG_AKTUELL.md`

71. Der letzte Uniformitaetsrest ist jetzt als eigene Stufe
    `Q2` explizit ausgezogen und direkt weiter reduziert:
    - `Q2 > 0` fast nur noch über `R2`,
      also über einen möglichen Variationsrest;
    - innerhalb von `R2` wirken `V1` lokaler Paketrest
      und `V3` Endlese-Robustheitsrest derzeit schwach;
    - wenn `R2 > 0` überhaupt noch existiert,
      dann fast nur noch über `V2`,
      also über einen letzten möglichen vertikalen
      Mehrrealisierungs-Robustheitsrest;
    - damit ist die semantische Rueckbindung jetzt praktisch
      auf einen einzigen letzten halbwegs ernsten Unterkandidaten
      zusammengeschoben.

    Die aktuellen Arbeitsorte dafür sind:
    `Q2_UNIFORMITAETSREST_TEST.md`
    und
    `R2_VARIATIONSREST_TEST.md`

72. Der letzte verbleibende halbwegs ernste Unterkandidat `V2`
    ist jetzt als eigenes Blatt direkt angegriffen:
    - `W1` mehrere gleichberechtigte vertikale Endpfade
      wirkt derzeit schwach;
    - `W2` vertikale Wahl vor der Endablesung
      wirkt derzeit schwach;
    - wenn `V2 > 0` überhaupt noch existiert,
      dann fast nur noch über `W3`,
      also über eine mögliche letzte vertikale
      Stabilisierungsklausel;
    - damit ist die gesamte semantische Rueckbindung jetzt
      praktisch auf einen einzigen mikrostrukturellen Restkandidaten
      zusammengeschoben.

    Der aktuelle Arbeitsort dafür ist:
    `V2_VERTIKALER_REALISIERUNGSREST_TEST.md`

73. Der letzte mikrostrukturelle Restkandidat `W3`
    ist jetzt direkt angegriffen:
    - `Z1` Invarianzforderung vor der Endablesung
      wirkt derzeit schwach;
    - `Z2` verdeckte Robustheit der Theta-Schwelle
      wirkt derzeit schwach;
    - wenn `W3 > 0` überhaupt noch existiert,
      dann fast nur noch über `Z3`,
      also über eine mögliche Lesart von `xi-f`
      nur modulo kleiner vertikaler Variationen;
    - damit ist die gesamte semantische Rueckbindung jetzt
      praktisch auf einen einzigen Minimalrest ohne positiven Anker
      zusammengeschoben.

    Der aktuelle Arbeitsort dafür ist:
    `W3_VERTIKALE_STABILISIERUNGSKLAUSEL_TEST.md`

74. Die Typfrage ist nach der maximalen semantischen Verdichtung
    neu bilanziert:
    - `Gabel` ist jetzt die klar schwaechste Option;
    - konservativ bleibt die beste Gesamtklassifikation
      `Patch-Kandidat mit fast geschlossener Rueckbindung`;
    - schaerfer lautet die neue Arbeitsformel:
      `semantisch beinahe Gap-Fueller`,
      weil der semantische Rest praktisch nur noch ein Minimalrest
      ohne positiven Anker ist;
    - für einen voll etablierten `Gap-Fueller`
      bleiben aber noch offen:
      formale Nullsetzung des letzten Minimalrests,
      strengste Identifikation mit `R_Ind3`,
      und die Folgekorrekturfrage.

    Der aktuelle Arbeitsort dafür ist:
    `TYPFRAGE_NEUBILANZ.md`

75. Der letzte semantische Minimalrest `Z3`
    ist jetzt direkt angegriffen:
    - `M1` schwache Endordnung wirkt derzeit schwach;
    - `M2` implizite Asymptotik wirkt derzeit schwach;
    - wenn `Z3 > 0` überhaupt noch existiert,
      dann fast nur noch über `M3`,
      also über einen möglichen verdeckten metrischen Lesepuffer;
    - damit ist die semantische Rueckbindung jetzt praktisch
      bis auf einen einzigen letzten Pufferrest ohne positiven Anker
      geführt.

    Der aktuelle Arbeitsort dafür ist:
    `Z3_MODULO_VARIATIONEN_TEST.md`

76. Eine formale Schluss- und Testbilanz ist jetzt explizit fixiert:
    - Frage A (`Beweist unser Kern schon abc?`):
      derzeit noch `Nein, noch nicht formal`,
      aber sehr nahe am geschlossenen Kernschluss;
    - Frage B (`Hat der Originalbeweis eine Gap?`):
      derzeit `Ja, sehr wahrscheinlich`
      in der vorliegenden Textform an `xi-e -> xi-f`;
    - Frage C (`Ist unser Kern reduzierte Form / Patch / Gabel?`):
      noch keine voll bewiesene Identitaet,
      konservativ
      `Patch-Kandidat mit fast geschlossener Rueckbindung`,
      schaerfer
      `semantisch beinahe Gap-Fueller`,
      deutlich eher das als `Gabel`;
    - die direktesten Endtests sind jetzt:
      `span(1)` haerten,
      `Originalrest = R_Ind3` textnah beweisen,
      letzten Minimalrest explizit zu Null machen,
      und danach die Folgekorrekturfrage prüfen.

    Der aktuelle Arbeitsort dafür ist:
    `FORMALER_SCHLUSS_UND_TESTKRITERIEN.md`

77. Die zwei direkten Endtests sind jetzt als eigene Blaetter
    explizit formuliert:
    - `ORIGINALREST = R_Ind3` ist derzeit
      stark plausibel und nahe an verifiziert,
      aber noch nicht in haertester Form geschlossen;
    - `span(1)` ist derzeit
      die einzig prima facie tragfähige absorbierbare Hauptspur,
      stark plausibel und nahe an verifiziert,
      aber noch nicht als voller Rigidity-Satz abgeschlossen;
    - damit sind die kuerzesten direkten
      Verifikations-/Falsifikationsachsen jetzt sauber benannt.

    Die aktuellen Arbeitsorte dafür sind:
    `ORIGINALREST_GLEICH_R_IND3_HARTTEST.md`
    und
    `SPAN1_HARTTEST.md`

78. Die in der formalen Endbilanz benannten Restpunkte sind jetzt
    direkt auf Schliessbarkeit getestet:
    - `M3` konnte nicht voll formal geschlossen werden,
      bleibt aber bestätigt als Minimalrest ohne positiven Anker;
    - `Originalrest = R_Ind3` wurde weiter verhaertet
      und ist jetzt praktisch auf die Nullsetzung von `M3` reduziert;
    - die Folgekorrekturfrage konnte mit dem aktuellen Material
      noch nicht geschlossen werden;
    - damit bleibt die staerkste neue Formel:
      semantisch nahezu gap-filling,
      konservativ aber weiterhin
      `Patch-Kandidat mit fast geschlossener Rueckbindung`.

    Die aktuellen Arbeitsorte dafür sind:
    `M3_METRISCHER_LESEPUFFER_TEST.md`,
    `ORIGINALREST_R_IND3_STRENGETEST.md`
    und
    `FOLGEKORREKTURFRAGE_TEST.md`

79. Die Folgekorrekturfrage ist jetzt downstream nochmals gehaertet:
    - ein breiter downstream Sprengsatz ist derzeit nicht sichtbar;
    - der restliche Weg wirkt prima facie eher
      black-box-abhaengig von `Cor. 3.12`
      als formabhaengig von der alten Innenmechanik von
      `xi-e -> xi-f`;
    - damit ist die Folgekorrekturfrage nicht voll geschlossen,
      aber deutlich verengt auf die Frage,
      ob später doch noch eine versteckte Formabhaengigkeit
      oder zweite Engstelle materialisiert.

    Der aktuelle Arbeitsort dafür ist:
    `FOLGEKORREKTUR_DOWNSTREAM_HARTTEST.md`

80. Der letzte semantische Mikrorest `M3` ist jetzt primärtextnah
    als **eigener** Endpuffer angegriffen worden:
    - S. 181 bindet die Nichtgleichheit bereits explizit an
      `Ind3 -> inequality from above`;
    - `(xi-e)` fixiert den q-seitigen pilot-object log-volume
      als festen skalareren Wert `-|log(q)|`;
    - die `approximation`-Sprache von `(xi-f)` ist am natürlichsten
      als Verweis auf diese schon benannte `Ind3`-Einseitigkeit zu lesen,
      nicht als neuer metrischer Zusatzrest;
    - damit kollabiert `M3` prima facie als **eigener** semantischer
      Rest und bleibt hoechstens noch als verbale Beschreibung
      derselben bereits modellierten `Ind3`-Mechanik.

    Der aktuelle Arbeitsort dafür ist:
    `M3_PRIMAERTEXT_HARTTEST.md`

81. Die Rueckbindung `Originalrest = R_Ind3`
    liegt jetzt in expliziter Diagrammform vor:
    - `L_q - L_Theta
       = (L_q - G_dir) + (G_dir - G_trans) + (G_trans - L_Theta)`;
    - `xi-e` fixiert die linke Differenz zu `0`;
    - `xi-g` fixiert die mittlere Differenz zu `0`;
    - der verbleibende Summand ist genau `R_Ind3`;
    - damit liegt die Identifikation nicht mehr nur als Plausibilitaet,
      sondern als natürliche primärtextnahe Restdiagrammform vor.

    Der aktuelle Arbeitsort dafür ist:
    `ORIGINALREST_R_IND3_DIAGRAMMFORM.md`

82. Die Hauptspur `span(1)` ist jetzt als expliziter Rigidity-Satz
    unter Minimalaxiomen formuliert:
    - `K1` einzige globale Skala,
    - `K2` additive Buchhaltung,
    - `K3` Absorbierbarkeit = Informationsblindheit,
    - `K4` kein positiv ausgezeichneter nichtkonstanter Modus;
    - daraus folgt:
      jede absorbierbare Richtung ist proportional zu `1`,
      also `M_abs = span(1)` und `A(d^ess)=0`.

    Der aktuelle Arbeitsort dafür ist:
    `SPAN1_RIGIDITY_SATZ.md`

83. Der Einskaligkeitsbefund ist jetzt als explizites
    No-Go-Theorem für zweite globale Skalen ausgearbeitet:
    - jede zweite kanonische globale Skala `S`
      müsste unter den Kernaxiomen affine-linear in `A` sein;
    - damit gibt es keine neue unabhängige globale Obstruktionsachse;
    - das haertet sowohl die Rueckbindung
      `Originalrest = R_Ind3`
      als auch die Rigidity-Hauptspur `span(1)`.

    Der aktuelle Arbeitsort dafür ist:
    `NO_GO_ZWEITE_GLOBALE_SKALA.md`

84. Eine zweite, möglichst unabhängige Haertungsachse ist jetzt
    als spektraler/graphischer Ansatz für die `j`-Welt formuliert:
    - `j`-Labels werden als Knoten einer gekoppelten Graphstruktur gelesen;
    - Tensor-Kopplung und log-link compatibility liefern die Kandidaten
      für positive Kanten;
    - absorbierbare Moden sollen als Nullenergie-Moden eines Operators `T`
      erscheinen;
    - Zielbild: `ker(T) = span(1)`.

    Der aktuelle Arbeitsort dafür ist:
    `SPEKTRAL_GRAPH_ANSATZ_J_WELT.md`

85. Die `j`-Kantenstruktur ist jetzt primärtextnah konkretisiert:
    - aus dem bisherigen Befund ergeben sich vier Kantenfamilien:
      `E_sym`, `E_proc`, `E_tensor`, `E_link`;
    - `F_l^x`-Symmetrie liefert die Orbitorganisation,
      procession-normalization die coarse-space-Bühne,
      Tensor-Kopplung die staerkste bindende Kopplung
      und log-link compatibility die globale Kohärenz;
    - zusammen ergibt das prima facie einen verbundenen Mehrkanten-Graphen,
      nicht eine blockdiagonale Endwelt;
    - damit ist der spektrale/graphische Ansatz für `ker(T)=span(1)`
      deutlich realistischer geworden.

    Der aktuelle Arbeitsort dafür ist:
    `SG_PRIMAERTEXT_KANTENSTRUKTUR.md`

86. Die `j`-Welt ist jetzt in eine erste semiformale Energieform gezogen:
    - `E_J = E_sym + E_proc + E_tensor + E_link`;
    - Zielbild ist eine diskrete Poincare-/spectral-gap-Aussage
      `E_J(f) >= lambda_1 ||f - A(f)1||^2`;
    - dann waere `ker(T_J)=span(1)` und damit
      der absorbierbare Modusraum positiv statt nur negativ gehaertet;
    - die staerkste offene Stelle liegt nun in der kanonischen und positiv
      bindenden Realisierung der Gewichte sowie in der exakten Identifikation
      "absorbierbar = Nullenergie".

    Der aktuelle Arbeitsort dafür ist:
    `SG_ENERGIEFORM_J_WELT.md`

87. Die Identifikation
    `absorbierbar = Nullenergie`
    ist jetzt als eigener HÃ¤rtungstest getrennt:
    - `absorbierbar => Nullenergie` wirkt im Kern nahezu direkt,
      weil positive Kantenenergie reale Konflikte mit Symmetrie,
      coarse-space, Tensor-Kopplung oder log-link-Kohärenz bedeuten würde;
    - `Nullenergie => absorbierbar` wirkt stark,
      sobald der Mehrkanten-Graph wirklich verbunden ist
      und der konstante Modus als Renormierung feststeht;
    - die verbleibende Restkante liegt damit vor allem
      in der positiven Verbundenheit des Systems,
      nicht mehr in der Begriffsaequivalenz selbst.

    Der aktuelle Arbeitsort dafür ist:
    `ABSORBIERBAR_GLEICH_NULLENERGIE_TEST.md`

88. Die Tensor-Kopplung ist jetzt als positiv bindende Kantenfamilie
    separat gehaertet:
    - p. 181 wird so gelesen,
      dass identifizierte Multiplikationswirkungen auf derselben
      log-volume-Sprache keine kostenfreien nichtkonstanten Reaktionsmoden
      zulassen;
    - dafür braucht es keine voll explizite Tensor-Metrik,
      sondern nur die minimale Positivitaet
      `nichtkonstanter Tensor-Kontrast => positive Energie`;
    - die staerkste Restoffenheit liegt damit weniger in der Tensor-Kante
      selbst als in der globalen Verbundenheit
      von `E_tensor + E_proc + E_link`.

    Der aktuelle Arbeitsort dafür ist:
    `TENSOR_KANTEN_POSITIVITAET_TEST.md`

89. Die globale Restkante des spektralen Ansatzes ist jetzt als
    Mehrkanten-Verbundenheitstest getrennt:
    - gebraucht wird keine vollständige Vollvernetzung,
      sondern eine kooperative Verbundenheit von
      `E_tensor + E_proc + E_link`;
    - Tensor liefert die schärfste lokale positive Bindung,
      Procession die gemeinsame coarse-space-Bühne,
      log-links die vertikale Kohärenz;
    - eine echte blockdiagonale Hybridwelt ist derzeit in keiner der drei
      Einzelfamilien und auch nicht in ihrer Überlagerung positiv materialisiert;
    - damit wirkt `ker(T_J)=span(1)` jetzt deutlich realistischer,
      auch wenn der volle formale Verbundenheitssatz noch fehlt.

    Der aktuelle Arbeitsort dafür ist:
    `J_MEHRKANTEN_VERBUNDENHEIT_TEST.md`

90. Die spektrale Achse ist jetzt als eigenes Kernlemma verdichtet:
    - unter der aktuellen Mehrkanten-Hauptspur
      impliziert `E_J(f)=0` globale Konstanz;
    - damit wird `ker(T_J)=span(1)` zur positiven Kernform
      des bisherigen `span(1)`-Rigidity-Befunds;
    - zusammen mit dem Rechenkern ergibt das direkt wieder
      `A(d^ess)=0` und danach `R_Ind3 <= 0`.

    Der aktuelle Arbeitsort dafür ist:
    `J_SPEKTRAL_KERNLEMMA.md`

91. Die Projektmethodik ist jetzt ausdrücklich `abc-first` korrigiert:
    - zuerst tragfähigen neuen `abc`-Kernbeweis bauen,
      erst danach Rückbindung an den Ursprungsbeweis;
    - der spätere Vergleich soll dann als Überlagerung
      "funktionierender neuer Beweis" gegen "alten Beweis"
      ein Differenzmuster liefern;
    - erst aus diesem Differenzmuster folgt sauber die Typfrage
      `Gap-Fueller / Patch / Gabel`.

    Der aktuelle Arbeitsort dafür ist:
    `ABC_FIRST_METHODIK.md`

92. Die neue `abc-first`-Hauptspur liegt jetzt als zusammenhängendes
    Kernbeweisblatt vor:
    - `j`-Mehrkantenstruktur
      `=>` spektrales Kernlemma
      `=> ker(T_J)=span(1)`
      `=> M_abs=span(1)`
      `=> A(d^ess)=0`
      `=> R_Ind3 <= 0`
      `=> L_q <= L_Theta`;
    - damit gibt es erstmals einen eigenständigen positiven
      Kernbeweispfad und nicht nur viele gute Teiltests;
    - die Restoffenheit sitzt jetzt konzentriert in
      Spektralhärtung,
      `absorbierbar = ker(T_J)`,
      und letzter Diagramm-Eindeutigkeit.

    Der aktuelle Arbeitsort dafür ist:
    `ABC_KERNBEWEIS_SPEKTRAL.md`

93. Das `J`-Spektral-Kernlemma ist jetzt selbst einem Harttest unterzogen:
    - mögliche Minimalgegenstrukturen wurden isoliert als
      Hybridblockwelt,
      Pseudonullmode,
      falsche Energieinterpretation
      und absorbierbare Nichtkonstanz;
    - keine dieser vier Gegenwelten ist derzeit positiv materialisiert;
    - die verbleibende Restkante liegt damit eher in der letzten
      Formalisierung der Mehrkanten-Objektrealisierung
      als in einer substantiellen Gegenstruktur.

    Der aktuelle Arbeitsort dafür ist:
    `J_SPEKTRAL_KERNLEMMA_HARTTEST.md`

94. Der neue `abc-first`-Kernstatus ist jetzt gesondert bilanziert:
    - der aktuelle Kern ist noch kein fertiger formaler `abc`-Beweis,
      aber ein zusammenhängender positiver Hauptpfad;
    - fast tragend wirken inzwischen:
      Spektral-Modusraum,
      Rigidity,
      Rechenkern
      und skalare Restdiagrammform;
    - die schärfste Restoffenheit liegt weniger in materialisierten
      Gegenwelten als in der letzten IUT-Objektrealisierung des
      Spektral-Kerns und der letzten Eindeutigkeitsform.

    Der aktuelle Arbeitsort dafür ist:
    `ABC_KERNSTATUS_NACH_SPEKTRAL_HARTTEST.md`

95. Die qualitative Operatorform von `T_J` ist jetzt als eigener
    Verifikationstest ausgearbeitet:
    - `T_J` wird nicht als freie Wunschmatrix,
      sondern als Bündelung von vier realen Strukturträgern gelesen:
      `T_sym`, `T_proc`, `T_tensor`, `T_link`;
    - die stärkste offene Stelle liegt nicht mehr im bloßen Vorhandensein
      dieses Operators,
      sondern in Gewichten, exakter Domäne und letzter Objektsummation;
    - damit ist die spektrale Hauptspur objektseitig stärker legitimiert
      als zuvor.

    Der aktuelle Arbeitsort dafür ist:
    `T_J_OPERATORFORM_TEST.md`

96. Die Domäne von `T_J` ist jetzt als eigene Engstelle getestet:
    - die naive Kurzschreibweise `f : J -> R` ist für den Endstand zu grob;
    - der stärkste aktuelle Kandidat ist stattdessen ein kanonischer
      Profilraum `P_J^{can}` aus
      procession-normalized,
      tensor-kompatiblen
      und log-link-kohärenten `j`-Profilen;
    - damit verschiebt sich die Restoffenheit weiter
      von möglicher Gegenstruktur
      zu sauberer IUT-Objektdefinition.

    Der aktuelle Arbeitsort dafür ist:
    `T_J_DOMAENENTEST.md`

97. Der kanonische Profilraum `P_J^{can}` ist jetzt expliziter gefasst:
    - nicht als voller Raum `R^J`,
      sondern als Schnitt aus
      procession-normalized Herkunft,
      coarse-space-Sichtbarkeit,
      Tensor-Kompatibilität
      und log-link-Kohärenz;
    - damit ist `P_J^{can}` noch nicht als endgültiger IUT-Bild-/Quotientenraum
      definiert,
      aber als deutlich explizitere Arbeitsdomäne des Spektralkerns;
    - die nächste scharfe Frage lautet nun,
      ob auf `P_J^{can}` überhaupt noch ein kleiner nichtkonstanter
      Restprofilraum plausibel bleibt.

    Der aktuelle Arbeitsort dafür ist:
    `P_J_CAN_EXPLIZIT_TEST.md`

98. Der Restprofilraum-Test auf `P_J^{can}` fällt derzeit negativ aus:
    - weder Symmetrie- noch Tensor-/Link- noch coarse-space-
      noch metrische Restprofile sind dort positiv materialisiert;
    - gerade auf dem engeren kanonischen Profilraum wirkt die Gefahr eines
      kleinen nichtkonstanten Restprofilraums nochmals schwächer
      als im früheren großen Suchraum;
    - die verbleibende Restoffenheit wirkt dadurch weiter wie letzte
      Formhärtung statt substantieller Gegenmodus.

    Der aktuelle Arbeitsort dafür ist:
    `P_J_CAN_RESTPROFILRAUM_TEST.md`

99. Das externe Claude-Review vom `2026-04-23` ist jetzt als eigener
    Gegencheck verarbeitet:
    - die stärkste inhaltliche Kritik betrifft nicht mehr breite
      Gegenwelten, sondern die Gefahr von Überclaiming im Paper;
    - besonders markiert wurden:
      fehlender numerischer Fingerabdruck,
      die alte zu starke Form von `Lemma III.2`,
      die unzureichend explizite Operatorgestalt von `T_J`,
      und die Gefahr, aus scharf lokalisierter Offenheit schon fast
      Verifikation zu machen;
    - diese Kritik ist überwiegend akzeptiert und in Draft und
      Arbeitsstatus zurückgezogen.

    Der aktuelle Arbeitsort dafür ist:
    `REVIEW_CLAUDE_VERARBEITUNG.md`

100. Die methodische Hauptkorrektur nach dem Review lautet jetzt:
     - das Paper ist vorerst nicht als beinahe geschlossener Patch,
       sondern als komprimiertes `abc-first`-Forschungsprogramm zu lesen;
     - `Lemma III.2` gilt aktuell nur noch als Arbeitsprinzip,
       nicht als mathematischer Satz;
     - die nächste positive Zielstruktur ist klarer geworden:
       nicht Fünf-Annahmen dauerhaft verteidigen,
       sondern auf
       skalares `Ind3`-Cancellation-Lemma,
       archimedisches Quasimode-/Randlemma
       und Spektral-Gap-Lemma hinarbeiten;
     - die derzeit stärksten technischen Aufgaben sind:
       explizites `T_J`,
       positive one-sidedness von `Ind3`,
       strikte Diagrammidentifikation,
       positiver Ersatz für das zweite-Skala-No-Go,
       und ein erster numerischer oder Toy-Fingerprint.

101. Eine neue positive Hauptspur für den Modusraumschritt ist jetzt als
     Rang-1-Secular-Route formuliert:
     - Ansatz:
       `T_J = T_0 + c * |qhat><qhat|`
       mit intrinsischem Theta-Operator `T_0`
       und zentriertem `q`-Anker `qhat`;
     - daraus folgt algebraisch:
       `span(1) subset ker(T_J)`,
       und jede weitere Nullmode müsste die Secular-Bedingung
       `1 + c <qhat, T_0^{-1} qhat> = 0`
       auf `span(1)^\perp` erfuellen;
     - wenn diese Zahl nicht verschwindet,
       folgt bereits
       `ker(T_J)=span(1)`;
     - die offene Last sitzt jetzt klar an:
       `T_0 1 = 0`,
       `<qhat,1> = 0`,
       und Spektralluecke/Positivitaet von `T_0|_{span(1)^\perp}`.

    Der aktuelle Arbeitsort dafür ist:
    `RANG1_SECULAR_ROUTE.md`

102. Der erste Rang-1-Unterpunkt `T_0 1 = 0` ist jetzt separat getestet:
     - alle vier intrinsischen Strukturteile
       `T_sym`, `T_proc`, `T_tensor`, `T_link`
       lesen in der aktuellen Hauptspur Unterschiede bzw. Kontraste,
       nicht absolute Pegel;
     - damit ist der konstante Modus `1` prima facie die natürliche
       Nullmode von `T_0`;
     - Gegenwelten waeren nur denkbar, wenn einer dieser Operatoren doch
       auf absolute Pegel reagiert; genau das ist bisher nicht positiv
       materialisiert.

    Der aktuelle Arbeitsort dafür ist:
    `T0_EINS_NULLMODE_TEST.md`

103. Der zweite Rang-1-Unterpunkt,
     Spektralluecke/Positivitaet von `T_0` auf `span(1)^\perp`,
     ist jetzt als der schaerfste technische Restpunkt isoliert:
     - Tensor-Kopplung bleibt der staerkste Positivitaetstraeger;
     - Procession und Log-link wirken vor allem anti-degenerierend gegen
       Hybridblock- und Ausweichmoden;
     - die frueheren Negativtests gegen Pseudonullmoden und kleine
       Restprofilraeume stuetzen diese Richtung;
     - dennoch ist hier die eigentliche quantitative Luecke noch offen:
       eine explizite Komplementluecke `lambda_0 > 0` ist noch nicht
       konstruiert.

    Der aktuelle Arbeitsort dafür ist:
    `T0_KOMPLEMENTLUECKE_TEST.md`

104. Mit `T0_MATRIX_EXPLIZIT.md` ist diese Komplementluecke jetzt
     deutlich verstaerkt:
     - im endlichen Modell ist `T_proc` bereits selbst positiv definit,
       weil die Procession-/Prefix-Vektoren den ganzen Profilraum spannen;
     - zusammen mit `T_link >= g_* I_H` und `T_tensor >= 0`
       ergibt das bereits formal
       `T_0|_H > 0`;
     - dadurch wird die Secular-Nichtresonanz
       `1 + c <qhat, T_0^{-1} qhat> > 0`
       im Modell direkt aus Positivitaet gewonnen;
     - die eigentliche Restlast verschiebt sich damit
       von "gibt es eine Komplementluecke?"
       zu "heben wir diese Matrix-Positivitaet als echten IUT-Satz an?"

    Der aktuelle Arbeitsort dafür ist:
    `T0_MATRIX_EXPLIZIT.md`

## Vorläufiges Gesamturteil

Die Lage ist jetzt besser als eine bloße Globaldiagnose, aber noch nicht in der
Nähe eines abgeschlossenen Beweises.

Der aktuelle beste Arbeitsstand lautet:

- Die Lücke ist scharf lokalisiert.
- Die RH-Analogie über sukzessive Lokalisation ist plausibel.
- Die Reparatur hängt an einem einzigen fehlenden
  `Ind3`-Cancellation-Lemma.

Damit ist das Projekt in einer guten forensischen Phase:
nicht "Beweis gerettet", aber erstmals in eine Form gebracht, in der
ein echter Nachweis **oder** ein echter Gegenbeweis möglich wird.
## Nachtrag 2026-04-23

105. Der log-link-Beitrag ist jetzt als Laplacian-artige Hauptlesart
     explizit formuliert:
     - log-link-Kohärenz wird am natürlichsten als Differenzenergie
       `sum a_{jk}(f_j-f_k)^2` gelesen;
     - dadurch annihiliert `T_link` den Konstantenmodus automatisch;
     - bei zusammenhaengendem `j`-Graphen entsteht genau die benoetigte
       Fiedler-artige Spektralluecke auf `span(1)^perp`;
     - damit ist `T_link = Graph-Laplacian`
       noch nicht bewiesen, aber jetzt die klare kanonische Hauptlesart.

    Der aktuelle Arbeitsort dafür ist:
    `TLINK_GRAPH_LAPLACIAN_TEST.md`

106. Die Zentrierung des `q`-Ankers ist jetzt als eigener
     Übersetzungsschritt formalisiert:
     - gebraucht wird nicht das rohe q-Profil,
       sondern seine gegen die kanonische Mittelung zentrierte Form;
     - damit gilt prima facie
       `qhat in span(1)^perp`
       und also
       `<qhat,1> = 0`;
     - diese Aussage ist jetzt weniger eine neue Hypothese
       als die algebraische Form der bereits verwendeten
       Procession-/Averaging-Normalisierung.

    Der aktuelle Arbeitsort dafür ist:
    `QHAT_ZENTRIERUNG_TEST.md`

107. Der Schritt `T_0 1 = 0` ist jetzt konsistent formalisiert:
     - die rohe Matrixintuition aus `T0_MATRIX_EXPLIZIT.md`
       kann nicht direkt auf dem Vollraum der endgueltige intrinsische
       Operator sein, weil sonst die Nullmode `1` verloren ginge;
     - die richtige Lesart ist der zentrierte/quotientierte
       Kontrastoperator auf `span(1)^perp`;
     - in dieser Lesart annihilieren
       `T_sym`, `T_proc`, `T_tensor`, `T_link`
       alle den Konstantenmodus,
       während die positive Matrixstruktur auf dem Komplement erhalten bleibt;
     - damit verschiebt sich die Restlast jetzt noch klarer auf die
       IUT-Notation der Zentrierung,
       nicht mehr auf das Grundprinzip selbst.

    Der aktuelle Arbeitsort dafür ist:
    `T0_EINS_NULLMODE_FORMALISIERUNG.md`

108. Die Procession-Lesart ist jetzt nochmals deutlich verschaerft:
     - `P_J^can` wird nicht nur heuristisch als zentrierter Profilraum
       gelesen, sondern direkt als
       `Bild(pi_proc) = H = span(1)^perp`;
     - damit ist `T_0 1 = 0` nicht mehr einmal ein echtes Lemma,
       sondern auf der kanonischen Quotientenbühne tautologisch;
     - zugleich ist damit auch
       `qhat in H` und also `<qhat,1> = 0`
       formal in derselben Konstruktion enthalten.

    Der aktuelle Arbeitsort dafür ist:
    `T0_PROCESSION_NULLMODE_FORMAL.md`

109. Der Modusraumschritt ist damit unter der Procession-Quotientenlesart
     praktisch formal geschlossen:
     - korrigiertes `T_sym = I - (1/d)J_d`;
     - `T_link` als `K_d`-Laplacian liefert auf `H`
       die explizite Luecke `d * I_H`;
     - zusammen mit der positiven Procession- und nichtnegativen
       Tensor-Komponente folgt
       `T_0 >= (d+1) I_H`;
     - damit ist die Secular-Nichtresonanz und danach
       `ker(T_J)=span(1)`
       formal auf dieser Lesart fixiert.

    Der aktuelle Arbeitsort dafür ist:
    `T0_DREI_LASTEN_FORMALISIERUNG.md`

110. Die Hauptlast des `abc`-Kerns verschiebt sich damit ein weiteres Mal:
     - nicht mehr primär auf den Modusraumschritt,
     - sondern auf die Basisungleichung
       `R_base = R_non + A(h) <= 0`;
     - genauer:
       nonarchimedische Richtung plus gemittelte Hülle
       sind jetzt der letzte ernsthafte mathematische Stein
       innerhalb der aktuellen Hauptspur.

    Der aktuelle Arbeitsort dafür ist:
    `T0_DREI_LASTEN_FORMALISIERUNG.md`

111. Der erste direkte Beweisversuch für `R_base <= 0` ist jetzt
     strukturell vollständig durchgeführt:
     - die Zerlegung `R_base = R_non + A(h)` ist formal per Definition
       (strukturelle Reduktion, keine offene Frage);
     - die nichtarchimedische Seite `R_non <= 0` ist konditional formal
       unter drei Hypothesen N1 (Container-Erhalt), N2 (Monotonie),
       N3 (keine Ind1/2-Reinfektion);
     - die archimedische Seite `A(h) <= 0` ist konditional unter
       H-A1 (keine positive essentielle skalarisierte Distortion nach
       Det/Tensor) und H-A2 (bereinigte Hüllenmajorisierung);
     - das Gesamtresultat `O <= 0` bleibt damit KONDITIONAL, nicht formal;
     - der primärtextnahe Anker für H-A1 ist vorhanden
       (Cor. 3.12 "inequality from above", Rmk. 3.12.3 Distortion-Control),
       aber die direkte lokale Richtungsaussage nach Det/Tensor
       ist im Primärtext noch nicht geschlossen.

    Der aktuelle Arbeitsort dafür ist:
    `R_BASE_BEWEISVERSUCH.md`

112. Die eigentliche verbleibende Engstelle des gesamten Programms
     ist jetzt so präzise wie noch nie benannt:
     - nicht mehr ein breiter semantischer Rest,
     - nicht mehr ein zweiter Modus,
     - sondern genau eine Bruecke:
       ob die archimedische Ind3-Surjektion nach Det/Tensor-Skalarisierung
       keinen positiven nicht absorbierbaren Distortionsrest traegt;
     - der Primärtext stuetzt dies global (Einseitigkeit, Distortion-Control),
       aber bisher nicht direkt als lokale Nicht-Vergrößerungsaussage;
     - mögliche Wege: globale Mittelung, Procession-Absorption des
       span(1)-Anteils, J-Symmetriebindung der archimedischen Distortion.

    Der aktuelle Arbeitsort dafür ist:
    `R_BASE_BEWEISVERSUCH.md`, Abschnitt 5.

113. Der Manuskriptkern ist jetzt auf diese neue Front umgestellt:
     - die Basisungleichung `R_base = R_non + A(h) <= 0`
       wird im Draft nicht mehr nur allgemein als "letzter Stein"
       bezeichnet, sondern in ihrer internen Asymmetrie gelesen;
     - `R_base = R_non + A(h)` wird als formale Buchhaltung behandelt;
     - die nichtarchimedische Seite wirkt derzeit konditional stabiler;
     - der scharfste verbleibende Brueckenpunkt ist explizit
       H-A1: keine positive nicht absorbierbare archimedische Distortion
       nach Det/Tensor-Skalarisierung;
     - damit ist die Hauptoffenheit des Papers jetzt nicht mehr diffus,
       sondern als eine einzelne präzise archimedische Bruecke formuliert.

    Der aktuelle Arbeitsort dafür ist:
    `paper/IUT_Core_Inequality_Patch_v1_en.tex`
    zusammen mit
    `R_BASE_BEWEISVERSUCH.md`.

114. Methodische Reorientierung: abc-first für R_base.
     Der Primärtext-Anker-Ansatz (Eintrag 111-113) wird durch einen
     rein mathematischen Zugang ohne IUT-Zitate ersetzt.
     Erster abc-first-Versuch (`R_BASE_ABC_FIRST.md`):
     - Nichtarchimedisch: r_j^p < 0 für alle j bei |q|_p < 1
       direkt beweisbar aus Ultrametrik + Theta-Reihe:
       |Theta(q, zeta_l^j)|_p = 1 (ultrametrisches Maximum bei n=0,1),
       |q^j|_p < 1 (wegen v_p(q) > 0) -- vollständig ohne IUT. ✓
     - Nichtarchimedisch gute Stellen: r_j^p = 0 -- trivial. ✓
     - Archimedisch |q| <= 1/2: r_j^infty < 0
       aus |Theta| >= 1 - 4|q| >= 1/2 >= |q|^j. ✓
     - Archimedisch |q| > 1/2: offen,
       klassische Theta-Absolutwertschranke ausstehend.
     Erste saubere Trennlinie im Gesamtprogramm:
     Der nichtarchimedische Teil von R_base <= 0 ist vollständig
     mathematisch bewiesen, ohne Primärtextimport.
     Der archimedische Rest ist ein klassisches analytisches Problem,
     formulierbar ohne IUT.
     Schablonen-Diff gegen IUT kommt danach.

    Der aktuelle Arbeitsort dafür ist:
    `R_BASE_ABC_FIRST.md`

115. Kritische Prüfung von `R_BASE_ABC_FIRST.md`:
     - der methodische Wechsel zu `abc-first` wird bestätigt;
     - die aktuelle Ausführung ist aber noch nicht tragfähig;
     - Hauptfehler 1: bei der verwendeten Theta-Normierung ist der
       Klein-q-Hauptterm `1 - z`, nicht `1`;
     - Hauptfehler 2: der nichtarchimedische Schluss
       `|Theta(q, zeta_l^j)|_p = 1` ist in der vorliegenden Form
       nur plausibel für `p ∤ l`, nicht für `p = l`;
     - Hauptfehler 3: der Schritt für gute Stellen `|q|_p = 1`
       ist über die rohe p-adische Reihenentwicklung so nicht gedeckt;
     - Hauptfehler 4: auch archimedisch ist die aktuelle
       `|Theta - 1|`-Abschätzung falsch, weil der `n=1`-Term nicht klein ist;
     - der positive Kern bleibt trotzdem:
       die Restfrage ist jetzt als klassisches Theta-/Absolutwertproblem
       sauberer sichtbar als zuvor;
     - nächste Reparaturroute:
       getrennte Lemmata für `p ∤ l`, `p = l` und den archimedischen
       Klein-q-Bereich.

    Der aktuelle Arbeitsort dafür ist:
    `R_BASE_ABC_FIRST_PRUEFUNG.md`
    zusammen mit
    `R_BASE_ABC_FIRST.md`.

116. Die abc-first-Reparatur ist jetzt in drei getrennte Lemmas zerlegt:
     - `LEMMA_N_P.md`:
       für `p ∤ l` und `|q|_p < 1` gilt per Jacobi-Produktdarstellung
       `|Theta(q, zeta_l^j)|_p = 1`, also `r_j^p < 0`;
     - `LEMMA_N_L.md`:
       für `p = l` ist der führende Term nicht `1`, sondern
       `1 - zeta_l^j`; unter der sauberen Bedingung
       `|q|_l < |1-zeta_l^j|_l` folgt
       `|Theta(q, zeta_l^j)|_l = |1-zeta_l^j|_l`, und bei
       `v_l(q) >= 1` dann `r_j^l < 0`;
     - `LEMMA_A_SMALL.md`:
       archimedisch gilt für
       `|q| <= q_0(l) = min(1/2, (1/3) sin(pi/l))`
       die Untergrenze
       `|Theta(q, zeta_l^j)| >= sin(pi/l) >= |q|^j`,
       also `r_j^infty <= 0`.

     Damit ist die abc-first-Front jetzt sauberer:
     - `p ∤ l`: formal erledigt;
     - `p = l`: lokal fast geschlossen, aber noch an die genaue
       `l`-adische Vergleichsbühne gebunden;
     - archimedisch: Klein-`q` formal erledigt;
     - offen bleibt vor allem der archimedische Bereich
       `q_0(l) < |q| < 1`.

    Der aktuelle Arbeitsort dafür ist:
    `LEMMA_N_P.md`,
    `LEMMA_N_L.md`,
    `LEMMA_A_SMALL.md`.

117. Der verbleibende archimedische Globalansatz ist jetzt negativ getestet:
     - die starke punktweise Form
       `|Theta(q, zeta_l^j)| >= |q|^j` für alle `|q|<1`
       scheitert numerisch bereits für kleine `l` und moderates/grosses `q`;
     - auch die naive Produkt-/Summenform über alle `j`
       haelt in roher Form nicht global durch;
     - damit ist klar:
       die offene archimedische Restlast kann nicht durch bloßes globales
       Hochziehen von `LEMMA_A_SMALL` erledigt werden;
     - die richtige Frage lautet jetzt wieder:
       welche schwaechere gemittelte, gewichtete oder hull-basierte Aussage
       genuegt wirklich für `A(h) <= 0`?

    Der aktuelle Arbeitsort dafür ist:
    `ARCHIMEDISCHER_POINTWISE_GLOBALTEST.md`.

118. Die minimale sinnvolle archimedische Zielaussage ist jetzt explizit
     extrahiert:
     - für den Kernschluss braucht es nicht `r_j^infty <= 0` punktweise;
     - gebraucht wird nur Nichtpositivitaet der gemittelten archimedischen
       Endlast auf derselben Skalar- und Mittelbühne wie `R_non`;
     - schwächste Form:
       `A(h^{arc,ess}) <= 0`;
     - noch robuster:
       `A(dist^{arc,ess}) + A(h^{arc,ess}) <= 0`;
     - damit ist die richtige Restfrage nicht mehr eine globale
       Theta-Punktweise-Ungleichung, sondern eine gemittelte,
       gewichtete oder hull-basierte archimedische Endaussage.

    Der aktuelle Arbeitsort dafür ist:
    `MINIMALE_ARCHIMEDISCHE_ZIELAUSSAGE_AH.md`.

119. Die derzeit beste archimedische Restbruecke ist jetzt als gemeinsame
     Mittelaussage aus `j`-Mittelung, Procession und J-Symmetrie formuliert:
     - J-symmetrische archimedische Restprofile liegen in `span(1)` und sind
       damit auf der Procession-Bühne absorbierbar;
     - nichtkonstante sichtbare Restprofile liegen auf der zentrierten
       Bühne `H = span(1)^perp`;
     - die realistische Zielaussage ist daher nicht punktweise Kontrolle,
       sondern:
       kein positiv mittelwerttragender archimedischer Rest überlebt nach
       J-Symmetrie + Procession + Mittelung;
     - in Formeln:
       `h^{arc,ess} = c*1 + eta` mit absorbierbarem `c*1` und
       `eta in H`, so dass auf der Endbühne
       `A(h^{arc,ess}) <= 0`
       bzw. im kombinierten Fall
       `A(dist^{arc,ess}) + A(h^{arc,ess}) <= 0`.

    Der aktuelle Arbeitsort dafür ist:
    `ARCHIMEDISCHE_MITTELAUSSAGE_J_PROC.md`.

120. Die archimedische Minimalbruecke ist jetzt in zwei explizite
     Soll-Lemmata zerlegt:
     - `ARCH_RESTPROFIL_LEMMA.md`:
       jeder coarse-space-sichtbare archimedische essentielle Rest soll die
       Form `c*1 + eta` mit `eta in H = span(1)^perp` haben;
     - `ARCH_MITTELWERTLEMMA.md`:
       aus dieser Profilform folgt auf der bereinigten Endbühne direkt
       `A(u^{arc,ess}) = 0`, also insbesondere `<= 0`;
     - damit sitzt die eigentliche Restlast jetzt fast nur noch im
       **Profilform-Lemma**, während der Mittelwertschluss selbst nahezu
       reine Algebra ist.

    Der aktuelle Arbeitsort dafür ist:
    `ARCH_RESTPROFIL_LEMMA.md`
    und
    `ARCH_MITTELWERTLEMMA.md`.

121. Die vermeintliche "dritte Komponente" des archimedischen Restes ist jetzt
     strukturell neu bewertet:
     - sobald der archimedische Rest wirklich auf derselben affinen
       Endbühne wie `A` und `pi_proc` lebt, ist die Zerlegung
       `u = c*1 + eta` mit `eta in H`
       fast tautologisch;
     - eine echte dritte lineare Komponente gibt es dann nicht mehr, weil
       der Profilraum bereits als `span(1) ⊕ H` zerfällt;
     - die eigentliche Restlast verschiebt sich dadurch von der Profilform
       zu einer schaerferen Frage:
       lebt der archimedische essentielle Rest bereits auf derselben
       kanonischen Endbühne wie die Procession-Mittelung?
     - die offene Stelle ist damit noch weniger "verborgener Modus" und
       noch mehr eine Endbühnen-/Lesefrage.

    Der aktuelle Arbeitsort dafür ist:
    `DRITTE_KOMPONENTE_AUSSCHLUSS.md`.

122. Die Endbühnenfrage für den archimedischen Rest ist im komprimierten
     Kern jetzt weitgehend geklaert:
     - bereits in `R_BASE_BEWEISVERSUCH.md` werden
       `r_{v_Q,j,m}`, `dist^{arc,ess}` und `h^{arc,ess}`
       mit demselben packet-normalisierten log-volume-Funktor `μ_{v_Q,j}`
       gelesen;
     - damit leben die archimedischen Restgrößen schon auf derselben
       `μ`-Skalarbühne wie `A(h)` und `R_base`;
     - die Endbühnen-Identifikation ist daher nicht mehr die eigentliche
       Restlast;
     - die archimedische Offenheit reduziert sich noch weiter auf die reine
       Vorzeichenfrage:
       warum traegt der essentielle archimedische Mittelrest auf dieser
       bereits gemeinsamen Bühne keinen positiven Mittelwert?

    Der aktuelle Arbeitsort dafür ist:
    `ARCH_ENDBUEHNEN_IDENTIFIKATION.md`.

123. Die archimedische Offenheit ist jetzt fast vollständig auf eine einzige
     skalare Soll-Aussage reduziert:
     - mit
       `u^{arc,ess} := dist^{arc,ess} + h^{arc,ess}`
       lautet die schärfste Restfrage jetzt nur noch:
       `A(u^{arc,ess}) <= 0`;
     - ein positiver Wert `A(u^{arc,ess}) > 0` würde einen coarse-space-
       sichtbaren positiven archimedischen Mehrbeitrag auf der bereits
       gemeinsamen `μ`-Skalarbühne bedeuten;
     - genau ein solcher Beitrag wäre mit der aktuellen Hauptlesart der
       globalen `inequality from above` nur schwer verträglich;
     - damit ist `H-A1` jetzt praktisch identisch mit der Frage nach dem
       Vorzeichen dieses einen archimedischen Mittelrests.

    Der aktuelle Arbeitsort dafür ist:
    `ARCH_MITTELREST_VORZEICHEN.md`.

124. Der letzte archimedische Rest liegt jetzt als explizite
     Bedingungsmatrix vor:
     - hinreichend für `A(u^{arc,ess}) <= 0` sind:
       gemeinsame `μ`-Endbühne,
       Procession = zentrierte Bühne,
       absorbierbarer Symmetriemodus,
       keine dritte coarse-space-sichtbare Restkomponente,
       und echte Vorzeichenkraft der globalen `inequality from above`;
     - eine positive archimedische Mittelmasse wäre nur möglich, wenn
       mindestens eine dieser Bedingungen ausfällt;
     - fast alles davon wirkt derzeit bereits gesetzt oder stark plausibel;
     - als wirklich offener Prüfstein bleibt praktisch nur noch:
       trägt die globale obere Einseitigkeit genug Vorzeichengehalt, um
       einen positiven archimedischen Mittelrest auszuschließen?

    Der aktuelle Arbeitsort dafür ist:
    `ARCH_MITTELREST_BEDINGUNGSMATRIX.md`.

125. Unabhängige Kreuzvalidierung der drei Lemmata via Reihenansatz
     (Claude, 2026-04-23):
     `R_BASE_LEMMA_KETTE.md` beweist N-p, N-l, A-small über die
     Reihenentwicklung (ergaenzend zur Produktform-Strategie):
     - N-p: n=0+n=1 = (1-ζ_l^j) mit Betrag 1 (p ∤ l), alle weiteren
       Terme ≤ |q|_p < 1; Ultrametrik → |Θ|_p = 1. ✓
     - N-l: explizite Formel r_j^l = log(l)·(1/(l-1) - j·v_l(q)) < 0
       für alle j ≥ 1, v_l(q) ≥ 1, l ≥ 3; gibt Maximalwert
       r_j^l ≤ log(l)·(2-l)/(l-1) (für l=3: ≈ -0.55). ✓
     - A-small: bestätigt LEMMA_A_SMALL.md, δ_l < q_0(l) des Users. ✓
     - Analytische Gegenprobe für Soll-Lemma A1-scalar: das Produkt
       ∏_j |Θ(q, ζ_l^j)| = √l · (q;q)_∞^{d-1} · (q^l;q^l)_∞ (reelles q).
       Für l=5, q=0.7: ∏|Θ| ≈ 0.074, q^{d(d+1)/2} = 0.7^3 = 0.343,
       also A(u) ≈ 0.77 > 0 — die A1-scalar-Aussage ist damit in der
       aktuellen Vergleichsstruktur (E_j = j·log|q|) nicht immer erfuellt.
     - Diagnose: das grosse-q-archimedische Problem könnte an der
       Vergleichsstruktur selbst haengen (Fehler-3 aus R_BASE_ABC_FIRST.md);
       für den IUT-konformen Vergleich (mit j^2/(2l)-Exponent o.ae.)
       könnte das Vorzeichenverhalten anders sein.

    Der aktuelle Arbeitsort dafür ist:
    `R_BASE_LEMMA_KETTE.md`.

126. Die Vorzeichenkraft der globalen `inequality from above` ist jetzt
     einem echten Negativtest unterzogen:
     - `INEQUALITY_FROM_ABOVE_VORZEICHENKRAFT_TEST.md` vergleicht die
       starke Soll-Lesart
       `A(u^{arc,ess}) <= 0`
       mit dem neuen Gegenbefund aus `R_BASE_LEMMA_KETTE.md`;
     - Ergebnis: die **starke naive Form** von `F5` ist nicht mehr
       haltbar;
     - insbesondere reicht die rohe archimedische Theta-
       Absolutwertstruktur auf der naheliegenden Skalarbühne nicht aus,
       um einen positiven archimedischen Mittelrest auszuschliessen;
     - damit ist die Restfrage jetzt schaerfer:
       Nicht allgemeines Vorzeichengehalt-Hoffen, sondern die Differenz
       zwischen
       `naiver Theta-Mittelstruktur`
       und
       `IUT-konformer packet-/det-/tensor-/mu-Endstruktur`
       entscheidet;
     - der Beweisweg kann nur noch tragen, wenn die eigentliche
       Endskalarisierung strenger ist als die rohe Vergleichsstruktur.

    Der aktuelle Arbeitsort dafür ist:
    `INEQUALITY_FROM_ABOVE_VORZEICHENKRAFT_TEST.md`.

127. Die archimedische Restfrage ist jetzt als explizite Differenzdiagnose
     zwischen naiver Theta-Mittelstruktur und IUT-konformer Endablesung
     formuliert:
     - `IUT_ENDSKALARISIERUNG_VS_NAIVE_THETA_STRUKTUR.md` trennt
       `u^{naiv}` von `u^{IUT}`;
     - der Gegenbefund gegen `F5-strong` widerlegt nur die naive
       Vergleichsstruktur, nicht automatisch die IUT-Endstruktur;
     - die möglichen Differenzquellen sind jetzt explizit:
       `D1` andere Exponenten / andere q-Skala,
       `D2` andere Gewichte,
       `D3` Hüllen-/Distortion-Kompensation,
       `D4` quotientierte / zentrierte Bühne;
     - die wichtigste neue Front ist nicht mehr
       "großes q irgendwie kontrollieren",
       sondern die Frage, welche dieser Differenzquellen die tatsächliche
       IUT-Endskalarisierung vom naiven Theta-Mittel trennt;
     - als schärfste Unterfrage bleibt derzeit `D1`, also ob die
       IUT-Endgröße eine andere Exponenten- oder q-Skala trägt als
       `j * log|q|`.

    Der aktuelle Arbeitsort dafür ist:
    `IUT_ENDSKALARISIERUNG_VS_NAIVE_THETA_STRUKTUR.md`.

128. Die schärfste verbleibende Differenzquelle `D1` ist jetzt separat
     getestet:
     - `D1_ANDERE_EXPONENTEN_Q_SKALA_TEST.md` untersucht, ob die
       IUT-Endgröße archimedisch eine andere Exponenten- oder q-Skala
       trägt als das naive `j * log|q|`;
     - plausible Kandidaten sind vor allem:
       `D1-B` quadratische Profilgeometrie (`j^2/l`-Typ)
       und `D1-D` nichtlineare packet-/det-/tensor-seitige Zusatzterme;
     - eine bloß lineare Reskalierung wirkt dagegen zu schwach, um den
       großen-q-Gegenbefund ernsthaft zu neutralisieren;
     - Urteil: `D1` bleibt die stärkste verbliebene archimedische
       Rettungsoption, ist aber derzeit noch **nicht materialisiert**;
     - die nächste präzise Testfrage lautet daher:
       gibt es im komprimierten IUT-Kern irgendeinen Zwang zu einer
       nichtlinearen `j`-Geometrie der Endgröße?

    Der aktuelle Arbeitsort dafür ist:
    `D1_ANDERE_EXPONENTEN_Q_SKALA_TEST.md`.

129. Der Kern von `D1` ist jetzt als echte Belastungsprobe geprüft:
     - `D1_CORE_NICHTLINEARE_J_GEOMETRIE_TEST.md` fragt nicht mehr,
       ob eine nichtlineare `j`-Geometrie möglich ist, sondern ob sie
       im komprimierten IUT-Kern **erzwungen** wird;
     - Ergebnis: derzeit **kein positiver Zwang** materialisiert;
     - weder die No-Go-Struktur gegen zweite globale Skalen,
       noch die gekoppelte `j`-Graphwelt,
       noch der kanonische Profilraum erzwingen bislang
       eine nichtlineare Endskala vom Typ `j^2/l`;
     - damit bleibt `D1` möglich, aber nicht gewonnen;
     - als konkrete archimedische Differenzquellen rücken dadurch
       `D3` Hüllen-/Distortion-Kompensation und
       `D4` quotientierte / zentrierte Bühne wieder auf dieselbe Höhe
       oder sogar vor `D1`.

    Der aktuelle Arbeitsort dafür ist:
    `D1_CORE_NICHTLINEARE_J_GEOMETRIE_TEST.md`.

130. Die drei verbliebenen archimedischen Differenzquellen sind jetzt
     direkt gegeneinander priorisiert:
     - `D3_D4_VS_D1_VERGLEICH.md` vergleicht
       `D1` andere Exponenten / q-Skala,
       `D3` Hüllen-/Distortion-Kompensation,
       `D4` quotientierte / zentrierte Bühne;
     - Ergebnis:
       nach aktuellem Arbeitswert ist die Reihenfolge
       `D3 > D4 > D1`;
     - `D4` ist stark als bereits mitgetragene Bereinigung der Bühne,
       aber wahrscheinlich nicht allein hinreichend;
     - `D3` ist die am stärksten materialisierte positive Rettungsspur,
       weil sie direkt an `dist^{arc,ess} + h^{arc,ess}` und damit am
       echten archimedischen Vorzeichenproblem sitzt;
     - `D1` bleibt Reserve-/Eskalationsspur, falls `D3` nicht trägt.

    Der aktuelle Arbeitsort dafür ist:
    `D3_D4_VS_D1_VERGLEICH.md`.

131. Die neue archimedische Hauptspur `D3` ist jetzt als explizites
     Neutralisierungsschema formuliert:
     - `D3_NEUTRALISIERUNGSSCHEMA_ARCH_REST.md` beschreibt, wie die
       naive positive Theta-Mittelmasse auf der IUT-Endbühne durch
       `dist^{arc,ess} + h^{arc,ess}` neutralisiert werden müsste;
     - die drei präzisen Mechanismen sind:
       `M1` Distortion-Abzug,
       `M2` Hüllen-Überdeckung,
       `M3` Endbühnen-Zentrierung;
     - `M3` wirkt derzeit am stärksten getragen,
       `M1` plausibel bis stark plausibel,
       `M2` plausibel, aber weicher;
     - die eigentliche offene D3-Last lautet jetzt:
       ob Distortion-Control plus bereinigte Hüllenmajorisierung
       stark genug sind, um jede positive naive Theta-Mittelmasse in
       einen nichtpositiven Endrest umzuschreiben.

    Der aktuelle Arbeitsort dafür ist:
    `D3_NEUTRALISIERUNGSSCHEMA_ARCH_REST.md`.

132. Die beiden inneren Hauptmechanismen der `D3`-Spur sind jetzt separat
     gehärtet:
     - `M1_DISTORTION_ABZUG_HARTTEST.md`:
       `M1` trägt derzeit qualitativ stark, aber noch nicht quantitativ;
       lokale Nichtpositivität von `dist^{arc,ess}` ist nicht gewonnen,
       aber der Distortion-Kanal bleibt der stärkste plausible erste
       Abzug der naiven Positivmasse;
     - `M2_HUELLEN_UEBERDECKUNG_TEST.md`:
       `M2` ist schwächer textgetragen als `M1`, aber sehr wahrscheinlich
       der notwendige Deckungsmechanismus für die von `M1` nicht schon
       beseitigte Restmasse;
     - Gesamtbild:
       `M1` bricht die naive Positivmasse an,
       `M2` deckt den verbleibenden Rest,
       `M3` sorgt auf der quotientierten Endbühne für den Mittelwertschluss.

    Der aktuelle Arbeitsort dafür ist:
    `M1_DISTORTION_ABZUG_HARTTEST.md`
    und
    `M2_HUELLEN_UEBERDECKUNG_TEST.md`.

133. Das archimedische Vorzeichenproblem für großes |q| ist jetzt vollständig
     analytisch gelöst — unter Torsion-Normalisierung (Claude, 2026-04-23):
     - Diagnose: (q;q)_∞ → 0 für q → 1 macht alle |Θ(q, ζ_l^j)| gleichmäßig
       klein; das ungewichtete Mittel A(u^{arc,ess}) auf der naiven Skala
       E_j = j·log|q| wird dadurch positiv (numerisch bestätigt für l=5, q=0.7).
     - Produktidentität (bewiesen):
       ∏_{j=1}^d |Θ(q, ζ_l^j)| = √l · (q;q)_∞^{d-1} · (q^l;q^l)_∞.
       Beweis: Schritt 1 ∏_j|1-ζ_l^j| = √l (aus Φ_l(1)=l, Galois j↔l-j),
       Schritt 2 zykotomisches Produkt ∏_j|1-ζ_l^j q^m|·|1-ζ_l^{-j}q^m|
       = (1-q^{ml})/(1-q^m), Schritt 3 Zusammenfügen.
     - Torsion-Normalisierung:
       Θ_tors(q,z) := Θ(q,z)/(q;q)_∞ (Faltings-/Arakelov-Metrik auf Tate-Kurve).
       Normiertes Produkt: ∏_j|Θ_tors| = √l · (q^l;q^l)_∞/(q;q)_∞.
     - Lemma A-avg (BEWIESEN):
       A^{tors} := (1/d)·Σ_j [j·log(q) - log|Θ_tors(q, ζ_l^j)|] < 0
       für alle q ∈ (0,1), l ≥ 3.
       Drei-Term-Zerlegung, alle strikt negativ:
       Term I = log(q)·(d+1)/2 < 0,
       Term II = -log(l)/(2d) < 0,
       Term III = -(1/d)·log[(q^l;q^l)_∞/(q;q)_∞] < 0
         (weil (q;q)_∞ = (q^l;q^l)_∞ · ∏_{l∤m}(1-q^m) < (q^l;q^l)_∞).
     - Damit gilt R_base^{tors} = R_non + A^{tors} < 0 + 0 = 0 (BEWIESEN).
     - Verbindung zu D3 (M1): die Torsion-Normalisierung durch (q;q)_∞ ist genau
       die Absorption, die in D3_NEUTRALISIERUNGSSCHEMA_ARCH_REST.md als
       Distortion-Abzug M1 beschrieben wird; die Faltings-Metrik-Normierung
       ist der analytisch greifbare Kern des Neutralisierungsmechanismus.
     - Offene Frage: formale Herleitung, dass der abc-Vergleich die
       torsion-normierte Θ_tors verwendet (nicht die rohe Θ); Primärtextbindung
       an Faltings-Metrik / dist^{arc,ess} / Rmk. 3.9.1 (ii)(a) ist strukturell
       vorhanden, aber als expliziter Ableitungsschritt noch ausstehend.

    Der aktuelle Arbeitsort dafür ist:
    `LEMMA_A_AVG.md`.

134. Die neue torsion-normalisierte Lösung ist jetzt explizit als Brücke
     zur D3-Hauptspur verarbeitet:
     - `M1_TORSION_NORMALISIERUNG_BRUECKE.md` fixiert den Befund,
       dass `Theta_tors = Theta/(q;q)_∞` der bislang klarste analytische
       Kandidat für den in `M1` gesuchten Distortion-Abzug ist;
     - `M1_DISTORTION_ABZUG_HARTTEST.md` ist entsprechend verschärft:
       `M1` trägt nun analytisch stark, aber noch nicht vollständig
       IUT-formal;
     - `R_BASE_LEMMA_KETTE.md` ist nachgezogen:
       die frühere Diagnose
       "großes q für rohe Theta bleibt offen"
       gilt jetzt nur noch für die naive Skala;
     - die Hauptlast verschiebt sich damit nochmals:
       nicht mehr das archimedische Vorzeichenproblem selbst,
       sondern die formale Identifikation
       `IUT-Endablesung = torsion-/Faltings-normierte Theta-Seite`.

    Der aktuelle Arbeitsort dafür ist:
    `M1_TORSION_NORMALISIERUNG_BRUECKE.md`.

135. Neuer Schablonen-Check `(xi-d)` gegen `Lemma A-avg` zieht die
     Einpassungsfrage deutlich enger:
     - `XI_D_LEMMA_A_AVG_SCHABLONENCHECK.md` liest `(xi-d)` jetzt als
       starke strukturelle Stuetze dafür, dass die Vergleichsobjekte
       bereits auf der Faltings-/Arakelov-seitigen Bühne liegen;
       `determinant of the localizations of arithmetic vector bundles`
       plus `suitably normalized log-volume` passt prima facie genau zur
       torsion-normalisierten Theta-Seite
       `Theta_tors = Theta/(q;q)_infty`;
     - die explizite `j`-Normalisierung im Text passt zugleich zu unserer
       Mittelbühne `A^{tors}`;
     - `(xi-f)` mit `follows formally` markiert damit noch schaerfer die
       eigentliche Luecke: die quantitative Ungleichung wird behauptet,
       nicht hergeleitet;
     - die nichtarchimedisch/archimedische Spaltung aus `Ind3`
       (Inklusionen in `V^non`, Surjektionen in `V^arc`) passt
       präzise zu unserer Kette
       `R_non < 0` plus `A^{tors} < 0`;
     - die Statusformel verschiebt sich dadurch von
       `Gap-Filler unter offener Normierungsbedingung`
       zu
       `Gap-Filler mit stark strukturell bestätigter impliziter
       Torsions-/Faltings-Normierung`;
     - offen bleibt jetzt fast nur noch die explizite
       Primärtext-Ableitung dieser impliziten Normierung.

    Der aktuelle Arbeitsort dafür ist:
    `XI_D_LEMMA_A_AVG_SCHABLONENCHECK.md`.

136. Rücktransfer aus Beal/abc-Provenienz-Entropie und Arithmetic Mining
     ergänzt (GPT, 2026-04-25):
     - Die IUT-Forensik bekommt dadurch eine schärfere Lesart:
       Die bekannte Skalierungsobstruktion
       `archimedische Kompensation O(l)` gegen
       `nichtarchimedische q^{j^2}-Last O(l^2)`
       ist nicht nur ein technischer Theta-Fehler, sondern eine
       Entropie-/Kapazitätsbarriere.
     - In der Mining-Sprache:
       `klassischer Theta-Kanal` hat nur lineare Kompensationskapazität,
       während die IUT-Zielbedingung quadratisch wachsende Difficulty
       erzeugt.
     - In der Provenienz-Sprache:
       torsion-normalisierte Theta-Werte erhalten eine klassische
       Torsions-Provenienz; die IUT-Werte `q^{j^2}` verlangen jedoch eine
       andere, stärker gekrümmte Provenienzlinie. Der Übergang `j -> j^2`
       ist daher kein harmloser Indexwechsel, sondern ein Wechsel des
       Informationskanals.
     - Konsequenz für das Paper-Framing:
       Die aktuelle Klassifikation als "forensische Analyse, nicht
       Gap-Filler" wird gestärkt. Die neue Sprache lautet:
       `classical theta capacity is below IUT core-inequality difficulty`.
     - Signalentdeckungstheoretische Lesart:
       Ein vermeintlicher Gap-Filler muss zeigen, dass er echtes Signal
       oberhalb des Theta-Rauschens transportiert. Klassische
       Torsions-/Jacobi-Produkte liefern nach der aktuellen Diagnose nur
       False-alarm-nahe Evidenz: sie lösen archimedische Teilprobleme,
       aber nicht den quadratischen nichtarchimedischen Zielraum.
     - Sättigung:
       Für kleine `l` können Einzelfälle kompensiert wirken; im Grenzregime
       `l -> infinity` sättigt die klassische Theta-Kapazität nicht schnell
       genug. Genau diese asymptotische Nicht-Sättigung ist die strukturelle
       Obstruktion.

    Merksatz:
    `The IUT forensic gap is a channel-capacity gap: O(l) theta information
    cannot pay O(l^2) core-inequality difficulty.`

    Der aktuelle Arbeitsort dafür ist:
    `TODO.md` und bei Paper-Revision ggf.
    `paper/IUT_Core_Inequality_Patch_v3_en.tex`.


===============================================================================
## Creative-Innovation-Lauf 2026-05-01: Skalengrad-Asymmetrie / Falaise und Pumpwerk
===============================================================================

### Status

Heuristische Linse, kein Beweisfortschritt. Schaerft die Channel-capacity-Sprache
aus Punkt 136 in eine **rigoros definierte Limes-Aussage** mit numerischer
Bestätigung. Die Forensik-Hauptdiagnose (klassischer Theta-Kanal reicht nicht
für die IUT-Kerngleichung) bleibt unverändert; neu ist die Sprache.

### Ausgangsfrage

Punkt 136 formuliert: `O(l) theta information cannot pay O(l^2) core-inequality
difficulty`. Diese Aussage ist suggestiv, aber nicht limesgenau definiert: was
genau ist der "Kanal", was misst `O(l)` versus `O(l^2)`, und ist die Asymmetrie
ein Limesphaenomen oder ein konstantenabhaengiges Argument?

Ohne präzise Definition bleibt die Diagnose Diagnosesprache. Mit einer
präzisen Definition wird sie ein Falsifikationskandidat für jeden klassischen
Reparaturversuch.

### Kreative Techniken

1. **Kommt mir das bekannt vor?** Ja: Das Muster
   `linearer Wachstumsoutput vs. quadratischer/kubischer Lastbedarf` ist klassisch
   aus der **Skalengrad-Analyse** in der Spektral-/Renormierungstheorie und in
   der **Polynomial-Growth-Theorie diskreter Gruppen** (Gromov, Wolf). Die
   richtige Frage ist nicht "ist die Konstante gross genug?", sondern "haben
   beide Seiten denselben Polynomial-Grad?".

2. **Ferne Disziplin.** In der Signalverarbeitung gibt es exakt diese Asymmetrie
   bei **Squeezing in Gabor-/Heisenberg-Familien**: ein klassischer kohärenter
   Zustand traegt linearen Phasenraum-Output, ein gequetschter Zustand traegt
   quadratischen. Theta-Funktionen sind die arithmetischen Analoga zu
   kohärenten Zuständen auf dem Heisenberg-Knoten über `Z/lZ`. IUT hätte
   damit die Form einer "arithmetischen Squeezing"-Operation, die klassische
   Theta nicht reproduzieren können, weil sie im Limes über `l` keine
   gequetschte Phasenraum-Komponente erzeugen.

3. **Allegorie eines Nebenagenten: Falaise und Pumpwerk.** An der Steilkueste
   stürzt Geroell linear in der Tiefe `O(l)` herab; das ist die klassische
   Theta-Information, die mit jedem zusätzlichen Galois-Ort `j` einen
   konstanten Tropfen Last traegt. Daneben steht ein **Pumpwerk** (IUT), das
   tiefer sitzendes Wasser nach oben pumpt; die Pumparbeit gegen den Druck
   skaliert quadratisch in der Tiefe, also `O(l^2)`. Solange die Falaise nur
   linear faellt, kann sie das Pumpwerk im Grenzfall `l -> infinity` niemals
   antreiben. Es gibt drei Auswege: (a) das Pumpwerk faelscht seinen Bedarf,
   (b) die Falaise hat einen versteckten Wasserfall höherer Ordnung,
   (c) das Pumpwerk arbeitet auf einer anderen, klassisch nicht zugaenglichen
   Energie-Quelle.

4. **Was stört?** Hässlich am derzeitigen Stand ist, dass die Worte `O(l)`
   und `O(l^2)` keinen wohldefinierten Operatoren-Bezug haben. Sie sind in der
   bisherigen Notiz **mengenmoralisch** formuliert: "klassische Kapazitaet zu
   klein". Schön würde es, wenn man für jede Operation einen einzigen
   Skalengrad `p in N` ausweisen könnte, der den asymptotischen Limes
   `log|F_l| ~ C * l^p` exakt fixiert. Dann wird aus der Diagnose eine
   testbare Skaleninvariante.

5. **Maerchen.** Im Reich Q gibt es zwei Stroeme: den **Plattbach** der
   klassischen Theta-Identitaeten (Skalengrad 1) und den **Spiralstrom** der
   IUT-Kerngleichung (Skalengrad 3). Der Held ist der Mueller, der den
   Spiralstrom mit dem Plattbach antreiben will. Die Boesewichte sind nicht
   einzelne Konstanten, sondern die **Skalengrad-Schere** selbst: jeder
   Versuch, mehr Plattbach-Wasser zu sammeln, vergrößert nur die Konstante
   `C_1`, nicht den Skalengrad. Die Helfer sind die **Skalengrad-Hexen**:
   Renormierungsgruppen-Iteration, Cumulanten-Hierarchie, Squeezing-Operatoren
   -- alle bekannt aus fernen Disziplinen, aber nicht klassisch arithmetisch.
   Das gute Ende ist nicht, dass der Mueller siegt, sondern dass er klar
   erkennt, **welche Skalengrad-Operation** ihm fehlt -- und dass die Frage
   "hat sie einen klassischen Ersatz?" rigoros entschieden werden kann.

### Drei geprueefte Ideen

**Idee A: Skalengrad-Funktional.**
Definiere für eine `l`-indizierte arithmetische Operation `F_l` die
positive Log-Masse

  `M_l(F) := |log|F_l||`

und den Skalengrad

  `deg_sc(F) := lim sup_{l -> infinity} log M_l(F) / log l`.

Im regulären Fall ist `deg_sc(F)=p` genau dann, wenn
`M_l(F)=Theta(l^p)`, also `|log|F_l|| / l^p` einen endlichen,
nichttrivialen Limes hat.

Klassische Theta-Eta-Produkte: `deg_sc = 1`.
IUT-q^{j^2}-Produktlast: `deg_sc = 3`.
Pro-Term-Maximum: `deg_sc(klassisch) = 0`, `deg_sc(IUT) = 2`.
Die im Paper verwendete `j`-gemittelte Residuenform ist der abgeleitete
Vergleich `A_vartheta = O(l)` gegen `R_non = O(l^2)`: Die
Produktebenen-Lücke bleibt dieselbe Ursache, aber nach Mittelung ist die
sichtbare Residuenordnung um eine Potenz abgesenkt.

**Idee B: Renormierungsfluss als Skalengrad-Lift.**
Ein `l`-Iterationsprozess auf Theta-Werten, der nach `l` Schritten den
Skalengrad von 1 auf 3 anhebt. Strukturell denkbar (jede Iteration addiert
einen linearen Beitrag, kumulativ kubisch), aber jede klassische Konstruktion
müsste die `l` Iterationsstufen aus klassisch verfügbarer Information
finanzieren -- was am ursprunglichen Skalengrad-Defizit nichts ?ndert.

**Idee C: Cumulanten-Hierarchie / Higher Moments.**
Die `j`-indizierte Familie der Theta-Werte als Zufallsvariable lesen; klassische
Mittelwert-Aussagen geben Skalengrad 1, Varianz und höhere Cumulanten geben
Skalengrad 2 und mehr. Im Prinzip kann man so quadratisch viel Information
extrahieren -- aber nur, wenn die zweite Cumulante eine **arithmetische
Provenienz** hat, die im IUT-Sinne **multiradial** ist. Das ist die offene
Stelle, an der Mochizukis Maschine eingreifen muss.

### Entscheidung

**Idee A** als rigorose Sprache für die existierende Channel-Capacity-Diagnose;
**Ideen B und C** als bewusst markierte Kandidaten für mathematisch denkbare
Skalengrad-Lifts (ohne Anspruch, dass sie klassisch durchführbar sind).

### Numerische Bestätigung (compute_cap_quad.py)

Skript: `compute_cap_quad.py` (selber Ordner). Für `q in {0.05, 0.1, 0.3, 0.5,
0.7}` und `l in {5, 11, 23, 47, 97, 199, 401}` bestätigt sich:

- `log|F_classical_l| / l` konvergiert gegen eine endliche Konstante `c_1(q)`
  (über alle getesteten `q`).
- `log|F_IUT_l| / l^3` konvergiert gegen `(1/3) log q`, exakt wie die
  geschlossene Form `sum_{j=1}^{l-1} j^2 = (l-1) l (2l-1) / 6` vorhersagt.
  Numerisch für `l = 401`:
  - `q = 0.05`: erwartet `-0.9986`, gemessen `-0.9948`.
  - `q = 0.30`: erwartet `-0.4013`, gemessen `-0.3998`.
  - `q = 0.70`: erwartet `-0.1189`, gemessen `-0.1184`.

Damit ist `deg_sc(F_classical) = 1` und `deg_sc(F_IUT) = 3` numerisch fixiert.
Die Differenz `2` ist die Produktebenen-/Max-Pro-Term-Asymmetrie; die im
Paper verwendete Durchschnittsform erscheint entsprechend als
`O(l)` gegen `O(l^2)`.

### Konsequenz für die Forensik

Zwei rigorose Folgesätze:

1. **(Klassisches No-Go, heuristisch).** Eine klassische arithmetische
   Operation, die nur aus Theta-Eta-Produkten über `l`-Torsion und
   Galois-/F_l^x-Mittelung gebildet wird, hat auf Produktebene
   Skalengrad <= 1. Sie kann
   asymptotisch keinen Beitrag liefern, der in einer Skalengrad-3-Bilanz
   nichttrivial ist.

2. **(Falsifikationskriterium für Gap-Filler).** Jeder vorgeschlagene
   klassische Reparaturversuch für `xi-e -> xi-f` muss explizit ausweisen,
   wie er einen Skalengrad-Lift von 1 auf 3 erreicht, ohne IUT-spezifische
   multiradiale Maschinerie zu importieren. Andernfalls ist er als
   `O(l^2)`-Schuldner enttarnt.

Diese Sätze beweisen nichts über IUT selbst; sie liefern nur eine **Pflicht**
für jeden klassischen Patchversuch. Insbesondere passt das zur in BEWEISNOTIZ
Punkt 136 formulierten "False-alarm-nahen Teilkompensation" der klassischen
Torsions-/Jacobi-Produkte: solche Loesungen sitzen auf Skalengrad 1, decken
den korrekt diagnostizierten archimedischen Teil ab, können aber den
Skalengrad-3-Anteil der Kerngleichung nicht berühren.

### Verhältnis zu vorhandenen Bausteinen

- **Lemma A-avg (Punkt 133, BEWIESEN):** klassische Identitaet auf Skalengrad 1.
  Ihre Arbeit ist die korrekte archimedische Niederziehung; sie kann den
  nichtarchimedischen Skalengrad-3-Anteil nicht ersetzen, was mit der bisherigen
  Diagnose `R_base^{tors} < 0` voll vertraeglich ist.
- **Theta-Eta-Produktidentitaet (Punkt 7, BEWIESEN):** Skalengrad 1. Erklaert
  präzise, warum sie als Gap-Filler nicht ausreicht.
- **Channel-Capacity-Sprache (Punkt 136):** wird durch die Skalengrad-Definition
  konkret messbar.
- **Zookeeper-Lehre Z6 / T4 (einseitiger Kanal, kleine Seitenmasse):** bleibt
  unabhängig wahr; die Skalengrad-Sprache betrifft die globale Skalierung,
  nicht die Vorzeichen-/Massenverteilung. Beide Lesarten ergaenzen einander.

### Verhältnis zu existierender Literatur

Skalengrad-Sprache ist Standard in Polynomial-Growth-Theorie (Gromov 1981,
Wolf 1968). Die Anwendung **auf arithmetische Theta-/IUT-Skalen** als
Forensik-Werkzeug ist innerhalb dieses Projekts neu; ob sie in der externen
Literatur in dieser Form bereits formuliert wurde, ist nicht ??überprüft. Die
Squeezing-/Cumulanten-Analogien sind dagegen klassische Heuristik aus der
mathematischen Physik und werden hier nur als Orientierung genannt, nicht als
Beweisbaustein.

### Falsifikationskriterien dieser Linse selbst

Die Skalengrad-Lesart waere ernsthaft gefaehrdet, wenn:

1. ein klassisches Theta-/Eta-/Jacobi-Argument konstruiert wird, das
   `log|F_l| ~ C * l^3` erfuellt, ohne IUT zu importieren;
2. die IUT-Skalierung tatsaechlich nur Skalengrad 1 oder 2 hat (Mochizukis
   Argument liefert die quadratische Skala nicht intrinsisch, sondern nur
   durch Buchhaltungsdoppelung);
3. die Aussage `deg_sc(F_classical) <= 1` durch eine bisher übersehene
   nichtklassische Mittelung gebrochen wird, die strukturell aber doch
   klassisch zugaenglich ist (z.B. via spezieller Mahler-Maass-Identitaet
   oder p-adischer L-Wert-Verbindung).

Punkt (2) waere besonders wichtig für das Paper-Framing, weil er das
Mochizuki-Programm strukturell trifft. Punkt (1) waere ein direkter
Reparaturpfad und sollte bei Auftauchen sofort verifiziert werden.

### Literatur-Scan Falsifikationskriterium (1) -- Stand 2026-05-02

Scheduled-Run `research-health` 2026-05-02. WebSearch zu vier Kandidat-Familien
für eine klassische `l`-Torsions-Operation mit `log|F_l| ~ C * l^3`:

1. **Higher Mahler measure `m_k(P)`** (Quellen, die der WebSearch direkt
   gestuetzt hat: arXiv 1406.5135 "Asymptotic nature of higher Mahler
   measure"; Smyth-Survey "The Mahler measure of algebraic numbers").
   Wachstumsregime ist faktoriell **in `k`** (Ordnung des Logarithmus), nicht
   polynomiell in `l`. Für `P(x) = x + r` mit `|r| = 1` gilt `|m_k|/k! -> 1/pi`.
   Skalengrad-Definition aus diesem Lauf greift hier nicht direkt; falsche
   Skala. *Status:* keine Falsifikation.

2. **Rankin-Selberg-Sonderwerte `L(1/2, f x g)`** (Quellen, die der WebSearch
   direkt gestuetzt hat: ETH-Manuskript "Rankin-Selberg L-functions in the
   level aspect"; arXiv 2509.02223 "Subconvexity for Rankin Selberg
   L-Functions at Special Points"; Pollack "The Rankin-Selberg method").
   Subkonvexitaet und Momenten-Asymptotik existieren im Niveau-/Konduktor-
   Aspekt; Wachstum ist *subkonvex*, nicht polynomiell vom Typ `l^3`. In der
   spezifischen `l`-Torsions-Indizierung (Hauptindex der IUT-Bilanz) ist
   keine Standard-Konstruktion mit `deg = 3` dokumentiert.
   *Status:* Quellenlage zur `l`-Torsions-Variante unklar; Domain-Experte
   noetig (Klassische Stichworte: Bessel-Perioden, Ichino-Ikeda; nicht
   eigenstaendig per WebSearch verifiziert).

3. **Periodenpolynome (Eichler-Shimura-Manin)** (Quellen, die der WebSearch
   direkt gestuetzt hat: arXiv 1202.5802 "Modular forms and period
   polynomials"; PNAS 2016 "Riemann hypothesis for period polynomials of
   modular forms"). Polynom-Grad `<= k - 2` in der Variablen, also linear im
   Modulgewicht `k`. Nicht in `l`-Torsion. *Status:* keine Falsifikation,
   falsche Skala. (Klassische Manin-Zuschreibung 1973 vor Search nicht
   eigenstaendig verifiziert; sollte vor Paper-Eingang gegengeprüft werden.)

4. **Siegel-Theta-Reihen / Jacobi-Formen höheren Genus** (Quellen, die der
   WebSearch direkt gestuetzt hat: arXiv 2405.17205 "An asymptotic expansion
   for a Lambert series associated to Siegel cusp forms"; Wikipedia-Stub
   "Siegel theta series"). Indizierung läuft über Genus und
   Fourier-Jacobi-Koeffizienten, nicht über `l`-Torsion mit `l^3`-Limes.
   *Status:* keine Falsifikation in der relevanten Skala.

**Bilanz.** Keine der vier Standardfamilien liefert einen klassischen
`l`-Torsions-Apparat mit `deg = 3` im Sinne der Skalengrad-Definition. Das
Falsifikationskriterium (1) ist nach diesem Scan **nicht ausgelöst**, aber
auch **nicht erschoepfend negiert**: spezialisierte Konstruktionen (p-adische
L-Werte über CM-Feldern, höhere Heegner-Zyklen, Bessel-Perioden) wurden nicht
detailliert geprüft. Die Skalengrad-Linse bleibt damit heuristisch tragfähig,
darf aber im Paper weiterhin **nur als Heuristik**, nicht als Theorem,
auftreten.

**Falsifikationsstatus pro Kandidat:**

| Kandidat | Wachstumsskala | Falsifiziert Skalengrad-Linse? |
|----------|----------------|--------------------------------|
| Higher Mahler `m_k` | `k!` (Ordnung k) | nein, falsche Skala |
| Rankin-Selberg `L(1/2, f x g)` | subkonvex in Konduktor | unklar in `l`-Torsion |
| Periodenpolynome | linear in Gewicht `k` | nein, falsche Skala |
| Siegel-Theta höheren Genus | Fourier-Jacobi, kein `l^3`-Limes | nein |

**Caveat.** Wenn ein Reviewer auf eine spezielle `l`-Torsions-Konstruktion mit
dokumentiertem `log|F_l| ~ C * l^3` verweist, ist die Wachstumsformel selbst zu
verifizieren -- nicht nur der Titel. Sonst riskiert die BEWEISNOTIZ einen
halluzinierten Falsifikationsbefund. (Hinweis aus Memory `feedback_status_labels`:
NUM. BESTÄTIGT vs. BEWIESEN.)

### Proof/Paper-Sync Skalengrad-Linse (Stand 2026-05-18)

Aktiver Paper-Stand: `paper/IUT_Cor312_Forensic_Diagnosis_v6_en.tex` und
`paper/IUT_Cor312_Forensic_Diagnosis_v6_ger.tex`. Der Creative Run vom
2026-05-01 ist durch den Proof/Paper-Math-Check vom 2026-05-18 in beiden
Sprachfassungen nachgeführt.

**Was das Paper bereits vor dem Sync hatte (`\subsection{Scaling obstruction}`):**

- Konkrete `O(l)/O(l^2)`-Diagnose für `Theta-Eta`-Asymptotik auf der Tate-Kurve
  (`Proposition: Scaling mismatch`).
- Numerische Tabelle des Verhältnisses `|A_vartheta|/R_non` für `l in {5, 7,
  13, 43, 97}` (`Remark: Numerical illustration`).
- Diagnostischer Wert: warum `R_base^{tors} < 0` universell gilt und warum
  klassischer Ersatz strukturell obstruiert ist (`Remark: Diagnostic value`).
- Scope-Klausel: keine No-Go-Aussage für Riemann-Theta höheren Genus oder
  Siegel-Theta.

**Was jetzt ergänzt ist:**

1. **Definition `deg_sc(F)`.** Das Paper führt jetzt
   `M_l(F)=|log|F_l||` und
   `deg_sc(F) := limsup_{l -> infinity} log M_l(F) / log l` ein. Die alte
   Kurzform `log log|F_l| / log l` bleibt nur als heuristische Motivation
   verständlich; die synchronisierte Fassung verwendet die positive Log-Masse,
   damit Vorzeichen und Nullfälle sauber getrennt sind.
2. **Produktebenen-Grade.** Klassische Theta-Eta-Produkte haben
   `deg_sc = 1`; die IUT-Produktlast `prod q^{j^2}` hat `deg_sc = 3`, da
   `sum_{j=1}^{l-1} j^2 = (l-1)l(2l-1)/6`.
3. **Durchschnittsform im Paper.** Die Paper-Proposition arbeitet mit
   `j`-gemittelten Residuen. Deshalb erscheint dieselbe Produktebenen-Lücke
   dort als `A_vartheta = O(l)` gegen `R_non = O(l^2)`, nicht als direkte
   `O(l)`-gegen-`O(l^3)`-Aussage.
4. **Numerische Bestätigung `c_3 = (1/3) log q`.** `compute_cap_quad.py`
   ist als Auxiliary-Skript genannt und prüft
   `log|F_IUT,l|/l^3 -> (1/3) log q`.
5. **Falsifikationskriterium.** Das Paper formuliert nun knapp:
   Ein klassischer Gap-Filler müsste einen klassisch zugänglichen
   `l`-Torsions-Mechanismus mit Skalengrad mindestens `3` ausweisen, ohne die
   multiradiale IUT-Vergleichsstruktur zu importieren.

**Status 2026-05-18:** ERLEDIGT durch Proof/Paper-Math-Check. Das aktive
v6-Paper enthält jetzt in EN/GER einen `Scale-degree reading`-/
`Skalengrad-Lesart`-Remark nach der numerischen Skalierungsillustration.
Der Block führt `M_l(F)=|log|F_l||`, `deg_sc`, die Produktgrade `1` versus
`3`, die abgeleitete `j`-gemittelte Residuenform `O(l)` versus `O(l^2)` sowie
den Auxiliary-Hinweis auf `compute_cap_quad.py` ein. Die Skalengrad-Sprache
ist im Paper ausdrücklich diagnostisch markiert, nicht als zusätzlicher
Beweiseingang oder universeller No-Go-Satz.

## Creative-Innovation-Lauf 2026-05-20: Xi-Bridge statt nur Skalengrad

Automation: `research-creative-innovations`
Projekt: `abc_forensik`
Prime-Wahl: `Xi-Bridge-Existence Certificate` plus `Pilot-Branch Drift Ledger`.

### Ausgangspunkt

Der Lauf vom 2026-05-01 hatte die Skalengrad-Asymmetrie geklärt: klassische Theta-/Eta-Produkte tragen auf Produktebene `deg_sc = 1`, die IUT-Produktlast `prod q^{j^2}` trägt `deg_sc = 3`; in der Paper-Durchschnittsform erscheint dies als `O(l)` gegen `O(l^2)`. Diese Idee ist erledigt und wurde aus dem neuen Ideenspeicher herausgefiltert.

Die offene Frage liegt enger bei `K3`: Ist der absorbierbare Modusraum nur `span(1)`, oder gibt es einen kanonischen zweiten Modus beziehungsweise eine zweite Skala, die den Übergang `(xi-e)->(xi-f)` legitim numerisch trägt?

### Neue Idee

Der neue Prüfrahmen fragt nicht zuerst nach weiterer Kapazität, sondern nach einem Brückenvertrag:

> Welche zusätzlichen Daten erzwingen aus q-Pilot, Theta-Pilot, gemeinsamen Labels, algorithmischem Transport und Common Container die numerische Inklusion `-|log(q)| in R_{<= -|log(Theta)|}`?

Ein zulässiges `Br_xi` muss mindestens die q-seitige numerische Auswertung, die Theta-seitige Zielhalbgerade, typisierte Einbettungen in den Common Container, getrennte Indeterminacy-Budgets und Ordnungserhaltung dokumentieren. Andernfalls bleibt Common-Container-Kohabitation qualitative Nähe, nicht die Aussage von `(xi-f)`.

### Quellenimpuls

Unter `_sources/2026-05-20_creative_innovation/` wurden Scholze-Stix, Mochizuki 2025, Joshi/ATS III/IV, Joshi/Mochizuki FAQ und Zhou/Frey-Kani I/II gesichert und extrahiert. Ein ResearchGate-Preprint von Reizi/Joaquim Higuchi vom März 2026 passt formal zur Bridge-Frage, ist aber nicht peer-reviewed und wegen ResearchGate-HTTP-1020 lokal nicht als PDF gesichert. Er wird nur als Stress-Test, nicht als Autoritätsquelle geführt.

### Ergebnis

Neue Arbeitsnotizen:

- `IDEENSPEICHER.md`: vollständige A1-A8-Ideensammlung.
- `IDEENSPEICHER_FILTERED.md`: Filter gegen erledigte Skalengrad- und T2-Vorarbeiten.
- `XI_BRIDGE_LEDGER_2026-05-20.md`: Prime-Idee als Ledger mit Zeilen R0-R8.
- `_sources/2026-05-20_creative_innovation/README.md`: Quellenablage, Hashes und kritischer Quellenstatus.

Arbeitslemma:

**Bridge-Contract-Arbeitslemma.** Für die forensische Lesart von Corollary 3.12 genügt es nicht, eine qualitative Relation zwischen q-Pilot und Theta-Pilot in einem Common Container zu zeigen. Erforderlich ist ein expliziter, labelverträglicher, skalenbewahrender und ordnungskompatibler numerischer Auswertungsvertrag `Br_xi`. Jeder Kandidat für einen zweiten Modus `T2` muss entweder in diesem Vertrag sichtbar sein oder als unzulässige versteckte Hilfsskala verbucht werden.

Status: Arbeitslemma und Prüfprogramm, kein Beweisclaim. Der nächste harte Test ist, die Ledger-Zeilen R2/R4/R6 direkt gegen die relevanten Primärtextstellen von Step `(xi-e)->(xi-f)` und gegen Joshi/ATS als Positivkontrolle auszufüllen.

## Strict-Research-Reviewer 2026-05-24: Claim-Hygiene und Bridge-Contract

Automation: `research-reviewer`

### Auswahlgrund

IUT-Forensik hatte nach v6 zwar Quellencheck, Zitationscleanup und Proof/Paper-Math-Sync, aber keinen eigenen dokumentierten Lauf dieser strengen Widerlegungs-Automation. Das Projekt ist live publiziert und besitzt zugleich einen lokalen post-v6-Kandidaten mit BEWEISNOTIZ-/Paper-Sync; dadurch war ein erneuter adversarialer Claim-Check sinnvoller als ein weiterer Check auf bereits frisch streng geprüften Projekten.

### Strenger Befund

Der forensische Hauptbefund bleibt tragfähig: Das Paper beweist keine Reparatur von `Corollary 3.12`, sondern isoliert die offene Rückbindung `xi-e -> xi-f`, die Skalengrad-Asymmetrie und den fehlenden numerischen Bridge-Contract. Drei Framing-Punkte mussten aber gehärtet werden:

1. **M4 war stellenweise zu stark formuliert.** Die klassische Einzigkeit des uniformen `j`-Durchschnitts und die Arakelov-Grad-Identität sind bewiesen. Nicht bewiesen ist dadurch die Identifikation mit der ursprünglichen IUT-Prozessionsnormalisierung. M4 ist daher nur im Ersatz-Zweig unabhängig bewiesen; im ursprünglichen IUT-Zweig bleibt es Teil des Normalisierungs- und Rückbindungsproblems.
2. **Das No-go war stellenweise zu breit formuliert.** Proposition `prop:scaling` trägt ein No-go für direkte Tate-Kurven-Theta-/Eta-/Jacobi-Torsionsprodukte mit Eta-Produkt-Asymptotik, nicht für beliebige klassische oder höhergenusige modulare Konstruktionen.
3. **Die KI-Offenlegung war formal zu schwach.** Die aktiven TeX-Dateien enthielten keine eigene AI-/KI-Offenlegung, und `AKTIONSPLAN.md`/`ZENODO_CREDENTIALS.md` standen noch auf L3. Für dieses mathematische, review- und skriptgestützte Paper gilt nach aktueller Pipeline-Konvention L5+.

### Gegenkritik und konstruktiver Review

Die Gegenkritik konnte die Punkte nicht ausräumen. Sie bestätigte, dass das Paper bereits wichtige Caveats enthält, aber dass die starken Kurzformulierungen im Abstract, Intro, M4-Abschnitt, Classification und Conclusion zu weit gingen. Der konstruktive Review empfahl zusätzlich, die `Br_xi`-Sprache aus dem Creative-Innovation-Lauf in das Paper zu ziehen und Annahme (iv) der bedingten Kern-Reduktion ausdrücklich als Bridge-Contract-Bedingung zu markieren.

### Eingearbeitete Änderungen

- EN/GER-Paper: M1/M2/M4/M5 als klassische **Ersatz-Zweig-Realisierungen** formuliert; originale IUT-Rückbindung separat über Normalisierung, M3 und arithmetische Übersetzung markiert.
- EN/GER-Paper: M3 um Bridge-Contract-Sprache ergänzt: q-seitige numerische Auswertung, Theta-Halbgerade, typisierte Common-Container-Einbettungen, getrennte Indeterminacy-Budgets und Ordnungserhaltung.
- EN/GER-Paper: No-go-Sprache auf direkte Tate-Kurven-Theta-/Eta-/Jacobi-Torsionsprodukt-Ersatzansätze der betrachteten Klasse eingeengt.
- EN/GER-Paper: L5+-konforme AI-/KI-Offenlegung vor der Bibliographie eingefügt.
- Projektpläne/Credentials/TODOs: L5+-Status und v6.1/v7-Mitnahme des Strict-Review-Guardrails dokumentieren.

### Status

Kein Gegenbeweis gegen die forensische Diagnose, aber der lokale post-v6-Kandidat ist jetzt claim-seitig präziser: Bridge-Contract offen, M4 nur ersatz-zweigig unabhängig, No-go nur für die getestete direkte Theta-/Eta-/Jacobi-Klasse. Kein Zenodo-Upload in diesem Lauf.

## Proof/Paper-Math-Check 2026-06-20: v6.2-Postcheck

- Auswahlgrund: Der letzte dedizierte Proof/Paper-Math-Check lag am 2026-05-18; danach wurde die v6/v6.2-Fassung weitergeführt und veröffentlicht. Ein Postcheck war daher älter als die inzwischen aktive Paperstufe.
- Synchronstand: `BEWEISNOTIZ.md` und die aktiven Paperquellen `paper/IUT_Cor312_Forensic_Diagnosis_v6_en.tex` / `_ger.tex` sind inhaltlich auf derselben Stufe: Skalengrad-Linse, Theta/Eta-Produktdiagnose, Bridge-Contract-Sprache und Strict-Reviewer-Schranken stehen in beiden Oberflächen nur als methodische Diagnose, nicht als neuer IUT-Beweisclaim.
- Mathematische Korrekturen im Paper: Die nicht-archimedische Zusammenfassung trennt jetzt den Fall `v\nmid l` mit `|\Theta^{\mathrm{tors}}|_v=1` vom l-adischen Fall `v\mid l` mit fester Korrektur `\log l/(l-1)`; daraus folgt weiterhin Negativität unter `v_l(q)\ge 1`, aber kein diskriminantenproportionaler Term.
- Mathematische Korrekturen im Paper: Die M4-Kanonizität des gleichmäßigen Durchschnitts ist jetzt als Invarianz unter der gepaarten Wirkung `\mathbb{F}_l^\times/\{\pm1\}` auf Konjugationsklassen formuliert, nicht mehr als wörtliche volle `\mathbb{F}_l^\times`-Wirkung auf der Halbindizesmenge.
- Mathematische Korrekturen im Paper: Die Skalierungssektion fixiert explizit `l^*:=(l-1)/2`; die Formeln `\sum_{j=1}^{l^*}j(1-j)=-l^*(l^*+1)(l^*-1)/3` und der Vergleich `O(l)` gegen `O(l^2)` bleiben unverändert.
- Gegenprüfung: Die Theta/Eta-Identität und die halbierte Torsionsproduktform bleiben konsistent mit der im Paper verwendeten `\theta_1(z|\tau)`-Konvention mit `\sin(\pi z)`. Der frühere numerische Audit wird dadurch nicht relativiert.
- Nächster sinnvoller Schritt: Kein neuer Claim und kein sofortiger v6.3/v7-Upload nur wegen dieser Formelhygiene. Für eine echte nächste Fassung zuerst `XI_BRIDGE_LEDGER_2026-05-20.md` mit R2/R4/R6 gegen IUT-II/IUT-III/Joshi ATS füllen; danach die korrigierte Paperfassung bauen und, falls gewünscht, als kleine Korrekturversion veröffentlichen.

## Joshi-Ledger-Test (Br_xi-Positivkontrolle) 2026-08-12

Ausführung: independent-review-pass/Fable (Operator-Loop, betreuter independent-review-pass, Abnahme
mit wörtlicher Fundstellen-Verifikation an ATS-IV-Quelle). Ergebnisnotiz:
`JOSHI_ATS_BR_XI_LEDGER_TEST_2026-08-12.md`.

### Ergebnis

Erste Ausführung des seit 2026-05-20 definierten Tests (Joshi/ATS als
Positivkontrolle des Bridge-Contract-Lemmas). Verdikt: **TEILWEISE — 3 von 4
Zeilen liefern** (R2 Θ-Link-Readout mit j²-Mitführung: liefert/hoch; R4
j²-Buchung über Produktformel-Zwang: liefert/hoch-mittel; R8 zweiter Modus
SICHTBAR gemacht statt versteckt: liefert/hoch — stärkstes Ergebnis). **R6
teilweise:** Die Ungleichung ist bewiesen (ATS IV Thm 9.11.1), aber die
tragende Identifikation der beiden Arithmeticoide ist eine vom Autor selbst
als „tautology" deklarierte identische Normierung (ATS IV Z. 3272–3273,
wörtlich verifiziert), bei ausdrücklich ausgeschlossener stellenweiser
Vergleichbarkeit (Z. 772–775, verifiziert); Ordnungskompatibilität (Br_xi
Punkt 7) nur nach Summation über alle Stellen.

### Präzisester offener Punkt

Ein Br_xi in Ledger-Strenge verlangt an der mittleren Gleichheit von
ATS IV Thm 6.10.1/(1.5.1) ein **Vertragslemma** (welche Größenklasse ist
unter identischer globaler Normierung invariant und warum genügt globale
Invarianz, wo stellenweise Vergleichbarkeit verboten ist). Damit ist die
Bewertungsfrage „Joshis Reparatur erfolgreich?" auf EINE adressierte
Lemma-Frage reduziert — weder pauschal bestätigt noch verworfen.

### Konsequenz

Kein Claim-Upgrade. Publikationspfad (User-Entscheid ausstehend): Stufe 1 =
Sektion im Forensik-Paper v7 (Anschluss an das Verdikt „mechanism not made
explicit"); Stufe 2 optional = fokussiertes Kind-Paper (Br_xi-Kriterium als
Methode, angewandt auf Mochizuki+Joshi) gemäß Beweis-Extraktions-Regel.

## Mochizuki-Ledger-Test T1 (Br_xi-Gegentest am Original) 2026-08-13

Ausführung: independent-review-pass/Fable (Operator-Loop, betreuter independent-review-pass, Abnahme
mit wörtlicher Fundstellen-Verifikation an frisch beschaffter IUT-III-Quelle
RIMS-Fassung Mai 2020, `_sources/2026-08-13_t1_mochizuki/`). Ergebnisnotiz:
`MOCHIZUKI_IUT_BR_XI_LEDGER_TEST_T1_2026-08-13.md`.

### Ergebnis

Zweite Ausführung des seit 2026-05-20 definierten Tests — jetzt am
Prüfgegenstand selbst (IUT III, Beweis von Cor 3.12, Steps (xi-e)→(xi-f)).
Verdikt: **TEILWEISE — die Randzeilen tragen, die Kernzeile trägt nicht.**
R2 liefert (hoch; Readout erhalten, weil KEIN Transport stattfindet —
q-Pilot „coric"/„fixed", Z. 9120; APT Z. 9212–9219). R4 teilweise (hoch;
Ort der j²-Last benannt: Prozessions-Mittelung über j ∈ F_l^*, Z. 10261–
10283; Last NICHT beziffert, Quantifizierung nach IUTchIV § 1 verlagert).
**R6 liefert nicht (hoch):** Die Membership −|log(q)| ∈ R_{≤−|log(Θ)|}
wird nicht abgeleitet, sondern „**then follows formally**" aus (IPL)∧(SHE)
(Substep (xi-f), Z. 10437–10451); im Toy-Modell steht die Einlösung als
Supposition („Now suppose that one verifies…", Z. 10778). R8 teilweise
(hoch; zwei Intertwinings und Ind3 benannt/bepreist, aber an der Brücke
via (HIS) suspendiert). **Br_xi-Bilanz: Punkt 6 (nu_C) erfüllt, Punkt 7
(Ordnungskompatibilität als abgeleitetes Lemma) fehlt — exakt die vom
Arbeitslemma vorhergesagte Fehlstellen-Adresse.** Direktvergleich: Bei
Joshi steht an der R6-Stelle ein bewiesener Satz (ATS IV Thm 9.11.1 via
ATS III), bei Mochizuki „follows formally". Kein Claim über IUT-Wahrheit;
IUTchIV § 1 wurde nicht geöffnet (Abgrenzung im Testdokument).

## LANA-Konvergenz (extern) 2026-08-13

Bei der T3-Recherche (Higuchi: nicht auffindbar) wurde der **Project-LANA-
Interimsbericht (17. Juli 2026)** beschafft und am Original verifiziert
(`_sources/2026-08-13_t1_mochizuki/LANA_interim_report_2026-07.*`). Kernbefund:
LANA isoliert als einzige verbleibende Fehlstelle eine unbewiesene
„compatibility (9-1)" im Übergang Thm 3.11 → Cor 3.12 („not manifestly false…
we do not have a proof"), mit der Fokussierungsfrage „which structure … the
same … merely an isomorphism or a stronger sameness … what is preserved when
indeterminacies are allowed" und der „identification of copies of R". Das
konvergiert strukturell mit Br_xi-Punkt 7 (Ledger 2026-05-20), dem T1-Befund
(„follows formally", (xi-f)) und der Teil-4-Trichotomie/Äquivarianz-Fassung.
Details + Abbildungstabelle + Grenzen: `LANA_KONVERGENZ_T1_2026-08-13.md`.
Offen: LANAs § 9 zeilengenau lesen, bevor (9-1) ≡ Punkt 7 behauptet werden
darf; Mochizukis Formalisierungsnote (2026-04) gesichert, ungelesen.

## T1b — IUTchIV § 1 geöffnet 2026-08-13

Ausführung: betreuter independent-review-pass, Abnahme mit 3 wörtlich verifizierten
Fundstellen (`_sources/2026-08-13_t1_mochizuki/mochizuki_iut_IV.txt`).
Ergebnisnotiz: `MOCHIZUKI_IUT_IV_S1_QUANTIFIZIERUNG_T1B_2026-08-13.md`.
**F1 BEZIFFERT (hoch):** j²-Last in IUT-IV § 1 explizit gerechnet
(λ = ord(q^{j²}) Z. 1594; j²/(2l) Z. 1669; (E2) → (l+1)/24 Z. 1681–1684;
Endterm −1/6·(1−12/l²)·log(q) Z. 1775–1776) — die von IUT-III angekündigte
Auslagerung trägt; Ledger-Sorge „Rückkehr ohne Monodromie" für den Verbund
III+IV entkräftet. **F2 SETZT VORAUS (hoch):** Thm 1.10 verwendet „C ≥ −1"
aus [IUTchIII, Cor 3.12] als Eingabe (Z. 1354); § 1 liefert die obere
Schranke, die untere wird importiert; (IPL)/(SHE)/(APT)/(HIS)/intertwining
kommen in IUT-IV nicht vor. **Konsequenz: T1-R6 unverändert („liefert
nicht"), Reichweite auf IUT-IV erweitert; einzige verbliebene Adresse für
ein Vertragslemma ist IUT-III/II. R4-Split-Empfehlung: R4a ja / R4b nein.**

## T4 — Zhou-Anwendungspapers geledgert 2026-08-13

Ausführung: betreuter independent-review-pass, Abnahme mit wörtlicher Verifikation
(Autor-Korrektur inklusive: die Mai-Dateien `frey_kani_iut_…_{I,II}` enthalten
tatsächlich die Papers von **Zhong-Peng Zhou**, arXiv:2503.14510 /
2510.05448v1 — Dateinamen-Fehlbeschriftung vom 2026-05-20, Dateien unverändert
belassen). Ergebnisnotiz: `FREY_KANI_BR_XI_T4_2026-08-13.md`.
**Gesamtverdikt: beide SETZEN Br_xi VORAUS.** Zhou I erbt die strittige
Ungleichung als Prop 1.9 mit Ein-Satz-Beweis („follows from the µ6-version of
[37], Corollary 3.12", I Z. 732), verbraucht sie genau einmal und arbeitet
danach ausschließlich Θ-seitig (eigener Readout = Beitrag zu Br_xi-Punkt 6;
Punkt 7 unbesehen geerbt). Zhou II nennt Cor 3.12 nie, erbt über „[38],
Prop 1.9" und dehnt das Geerbte auf 2-Torsion-Θ-Daten aus, ohne (xi-e)→(xi-f)
zu berühren; die Fassung erklärt sich selbst für veraltet (II Z. 10).
**Damit sind T1/T1b/T3(LANA)/T4 komplett: Die R6-Fehlstelle wird stromauf
nicht geliefert (T1), stromab nicht geschlossen (T1b), extern konvergent
bestätigt (LANA) und in Anwendungen unbesehen vererbt (T4).**

## LANA § 9 zeilengenau 2026-08-13

Selbst ausgeführt (Fable, keine Delegation). (9-1) liegt exakt vor: ∃S ⊂
VC(I_v) mit ψ_q = ψ_S^anab (zwei typisierte Isomorphismen R^val → R^ss;
R^ss = Volumen-Auswertungsquotient; Ind1/2 auf der anabelischen Aktion, Ind3
= S-Wahl-Ambiguität). **Punkt-für-Punkt-Abbildung auf Br_xi 3–7 jetzt
zeilengenau belegt; (9-1) ist die IUT-konkrete Existenzform des
Vertragslemmas und prima facie STÄRKER als Punkt 7** ((9-1) ⇒ Membership).
Bonus: LANAs SS-Diagnose (Kompression auf „trivialized real lines" VOR dem
Konstruktionsvergleich) und Hull-Lokalitätsbefund (Ind-Effekte lokal nicht
detektierbar → konsistent mit R-E2/Rem 6.10.2). Keine formale
Äquivalenzbehauptung. Details: `LANA_KONVERGENZ_T1_2026-08-13.md` § 5.

## Creative-Innovation-Check 2026-08-14 — unabhängige Retraktion

Ausführung des ursprünglichen Ideenlaufs: Gemini/Antigravity.
Unabhängige Prüfung und Bereinigung: Codex.
Review: `_review/GEMINI_SYMPLECTIC_REVIEW_2026-08-14.md`.

### Ergebnis

Die als „Theorem 1“ und „Theorem 2“ bezeichneten Entwürfe sind retrahiert.
Sie liefern weder ein Theorem noch einen IUT- oder abc-Beweis:

1. Die Mittelung identischer konvexer Mengen ist idempotent. Aus der im
   Entwurf verwendeten Minkowski-Konstruktion folgt keine
   `O(l^2)`-Volumenaufblähung.
2. Im eigenen All-Eins-Kreuztermmodell beträgt die Legendre-gewichtete
   Kreuzsumme für `l=5` genau `-2` bei statischer Summe `2`; die Dämpfung ist
   `1.00`. Bei 22 von 23 getesteten Primzahlen ist die Kreuzsumme ungleich
   null. Damit ist die behauptete universelle exakte Auslöschung im eigenen
   Modell widerlegt.
3. Das Skript prüft keine typisierte IUT-/LANA-Abbildung, symplektische
   Zwei-Form oder abc-Schlusskette. Der zugehörige neue Quellenordner ist
   leer.

### Claim-Grenze

LANA (9-1) formuliert das offene Existenzziel
`exists S subset VC(I_v): psi_q = psi_S^anab`. Weder diese Gleichheit noch
ihre Negation ist durch den Lauf bewiesen. Aus dem fehlenden Beweis darf daher
keine „bestätigte Nicht-Kompatibilität“ abgeleitet werden.

Verwertbar bleibt nur eine konditionale Charaktersummen-Testfrage für einen
erst noch unabhängig vom Ziel abzuleitenden, typisierten endlichen Gram-Kern.
