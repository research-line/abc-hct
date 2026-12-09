# R6-Zweiganalyse V1 — korrespondenzunabhängige Fallunterscheidung über die λ_y-Frage

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21952486` · Version v0.3 DOI: `10.5281/zenodo.23093243`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-09-06):** Dieses Dokument enthält 6 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT; historische und neue Nachträge sind mitgezählt, P07-Gesamtabnahme und Consumer-Sweep bleiben offen.

**Datum:** 2026-08-15
**Bearbeiter:** LG (Operator-Session, Fable)
**Anlass:** User-Direktive 2026-08-15 (D-20260815-003, Nachtrag): Eine Joshi-Antwort
erscheint unwahrscheinlich; das Vorgehen wird unabhängig gemacht, indem alle möglichen
Antwortzweige vorab durchgearbeitet werden, sodass jede spätere Antwort nur noch den
Zweig selektiert.
**Grundlage:** Teil-5-Trilemma (`../DRAFT__Joshi_ATS_Substance_Verification/_proof-notes/
P4_SYNTHESE_V1_2026-08-13.md` §2.3) und die versandte Korrespondenzfrage
(`P1_FNEU1_VOLLTEXT_2026-08-13.md` §7). **Typ:** Programm-/Strukturnote; kein
Paper-Schnitt, kein Claim-Upgrade, keine Fehlerbehauptung gegen die Quelle.

---

## 0. Die Frage und ihre Zweige

Die Korrespondenzfrage stellt die λ_y-Auswahlregel für bewegte Arithmeticoids zur
Entscheidung. Die möglichen Antworten sind vollständig durch das Teil-5-Trilemma
plus zwei Meta-Ausgänge abgedeckt:

| Zweig | Inhalt | Quelle der Lesart |
|---|---|---|
| (a) | Keine Freiheit: λ_v ortsweise eindeutig durch Artin–Whaples-Standard (ATS II(½) §5.3.3 als Definition; „A-N") | §5.3-Wortlaut „*the* normalization coordinate" |
| (b) | Produktformel fixiert nur einen globalen Skalar; keine ortsselektive Freiheit (D-2) | eigene Ableitung D-2 (für L=ℚ vollständig) |
| (c) | Residuale, ortsselektive Freiheit; `^nor` ist Constraint auf eine Wahl („A-F") | Joshis GEBRAUCH (Cor 4.2.2.4, Thm 4.6.1(4), Prop 8.3.1, Thm 8.7.1) |
| (M) | Verweis auf eine übersehene Textstelle mit expliziter Auswahlregel | möglich per §8.1-Ehrlichkeitsblock |
| (S) | Keine Antwort | Default (User-Einschätzung) |

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> In Zweig (b) ist der aus voller PF folgende Faktor zunächst c_y: konstant in der Stelle, nicht automatisch in y. Die Fallliste ist eine damalige Auswahlhilfe, kein Beweis, dass jede Maß-/Hüllenkonstruktion auf diese Gewichtsfälle reduziert ist.
> **Beleg:** [P07-Detailreview §A1–A2](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-444.

## 1. Zweig (a) — A-N gilt

**Konsequenzkette (aus D-1/D-2, Teil 5):** Die induzierten Beträge sind die
Standardbeträge ⟹ `h_{arith(L)^nor_y}` = klassische Bombieri–Gubler-Höhe,
**unabhängig von y** ⟹ Prop 8.3.1 / Thm 8.7.1 / Ex 8.8.1 verlieren die von ihnen
benötigte nichttriviale y-Abhängigkeit ⟹ die Höhenmechanik der abc-Anwendung
trägt in der Textform nicht.
**R6-Konsequenz:** Eine Reparatur bräuchte eine y-abhängige Höhenquelle
AUSSERHALB der Normierung; der Text liefert dafür nach Teil-5-Kartierung
(S16-Zentrum: „Text liefert weder Regel noch Existenz/Eindeutigkeit") keinen
Kandidaten. **Teil-6-Ausgang unter (a):** dokumentiertes, präzises Negativresultat
(„unter Lesart (a) ist die Kette mit Textmitteln nicht reparierbar").
**Schatzbewertung: kein Beweisweg.**

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Die klassische y-unabhängige Höhe folgt unter punktweise festgelegten Standardbeträgen beziehungsweise a_(y,v)λ_(y,v)=1. Nur für die so identifizierte Höhenklasse gilt der negative Befund; er schließt nicht ohne eigene Brücke alle weiteren §8-, Maß- oder Hüllengrößen aus.
> **Beleg:** [P07-Detailreview §A1–A2](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-445.

## 2. Zweig (b) — nur globaler Skalar

**Konsequenzkette:** λ bis auf EINEN globalen Faktor fixiert ⟹ keine
ortsselektive Umverteilung ⟹ das j²-Scaling an V_odd,ss kann nicht durch
Normierung an den Komplementstellen kompensiert werden (die Kompensation ist
per Konstruktion ortsselektiv) ⟹ praktisch dieselbe Blockade wie (a), mit dem
Zusatzresultat, dass auch ein „globaler" Reparaturversuch scheitert.
**R6-Konsequenz:** kurze eigene Prüfnotiz, dass ein globaler Skalar für die
Produktformel-Erhaltung von arith(L)^nor nicht genügt (folgt aus der
Ortsselektivität der j²-Forderung; als kleines Lemma mit P0-Scheiterkriterien
ausformulierbar). **Schatzbewertung: kein Beweisweg, aber sauberes
Abgrenzungslemma** (stärkt Teil 5).

> **NACHTRAG [P 2026-09-06] — WIDERLEGT**
> Die pauschale Unmöglichkeit einer Komplementergänzung ist falsch: Werden auf S gleiche Gewichte j² vorgeschrieben, erfüllt λ_v=j² an sämtlichen Stellen die Produktformel. Unmöglich sind unter Voll-Stellen-PF ungleiche endgültige Gewichte, nicht die konstante globale Fortsetzung; das geplante Abgrenzungslemma muss diese Zusatzforderung ausdrücklich führen.
> **Beleg:** [P07-Detailreview §A1](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-446.

## 3. Zweig (c) — A-F gilt (ortsselektive Freiheit)

**Konsequenzkette:** Die D-Lücke ist real — der Text setzt eine Auswahlregel
voraus, die er nicht angibt. Die Reparatur wird zur Konstruktionsaufgabe:

- **F1 (Konstruktionsversuch, das Kernpaket):** Definiere λ_y durch die zwei
  Forderungen (i) j²-Scaling an den Stellen von V_odd,ss (Vorgabe der Quelle),
  (ii) Produktformel-Erhaltung durch Renormierung ausschließlich an den
  Komplementstellen. Zu beweisen wären **Existenz** und **Eindeutigkeit**
  (bzw. eine kanonische Auswahl bei Nichteindeutigkeit) sowie anschließend,
  dass die so definierte Höhe die tatsächlich benutzten Aussagen
  (Prop 8.3.1, Thm 8.7.1, §1.5 ATS IV) trägt. Scheiterkriterien nach
  P0-Katalog; harte Vorab-Hürde: die **D-2-Konsistenz für L=ℚ** (§5).

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Die beiden hier ausgeschriebenen Existenzforderungen allein schließen eine konstante j²-Fortsetzung nicht aus. Soll F1 echte Ortsselektivität oder ungleiche Endgewichte verlangen, gehört genau das in seinen Zielvertrag; erst dieser stärkere Zielumfang trifft den Starrheitsausschluss.
> **Beleg:** [P07-Detailreview §A1](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-447.
- **F2 (Axiom-Route):** λ_y als zusätzliches Datum axiomatisieren. Ergebnis
  wäre bestenfalls eine KONDITIONALE Kette („abc modulo Auswahlaxiom") — kein
  unkonditionaler Beweis, aber eine ehrliche Strukturklärung.

**Schatzbewertung: (c)+F1-Erfolg ist der einzige Beweisweg-Kandidat der
gesamten Reparatur** („Schatz" im Sinne des User-Auftrags → Paper B). Das
Risiko ist hoch: Es ist exakt die von Teil 5 als „zentrale unerklärte
Operation" identifizierte Stelle (S16). Realistisches Nahziel ist ein
Existenz-/Eindeutigkeits-Verdikt für F1 — auch ein Negativausgang wäre
terminale Klärung des Trilemmas.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> „Einziger Beweisweg“ und terminale Klärung beziehen sich höchstens auf dieses eingeschränkte Gewichtsschema unter H-PLACES. Maß-/Hüllenrouten ohne bewiesene G_eff-Faktorisierung erben weder diesen Ausschluss noch einen positiven Beweisstatus.
> **Beleg:** [P07-Detailreview §A1–A5](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-448.

## 4. Zweig (M) — übersehene Textstelle

Jede benannte Regel wird durch die **Antwort-Verifikationsschablone** (§5)
geprüft, bevor NACHTRAG-Kaskaden in Teil 4/5 ausgelöst werden. Danach R6-3-Rest
und P4 gemäß dem selektierten Unterfall ((a)-artig, (c)-artig oder neu).

## 5. Antwort-Verifikationsschablone (gilt für JEDE spätere Antwort)

Eine behauptete Auswahlregel R ist nur dann zweigentscheidend, wenn sie alle
drei Prüfungen besteht:

1. **L=ℚ-Konsistenz (D-2-Test):** Für L=ℚ ist D-2 vollständig hergeleitet;
   R muss den dortigen Befund reproduzieren oder explizit erklären, warum
   L=ℚ ein Sonderfall ist. Scheitert R hier, ist die Antwort keine Auflösung.
2. **Ortsselektivität:** R muss angeben, AN WELCHEN Stellen renormiert wird
   und warum genau dort (die j²-Forderung ist ortsselektiv).
3. **Höhen-Tragfähigkeit:** R muss die tatsächlich benutzten Aussagen
   (Prop 8.3.1, Thm 8.7.1, Ex 8.8.1, §1.5 ATS IV) tragen, nicht nur die
   Produktformel.

## 6. Sofort ausführbare, korrespondenzunabhängige Pakete (ersetzt das Warte-Gate)

- **R6-4a:** Diese Schablone (§5) als eigenständige Prüfnotiz fixieren — mit
  dieser Note ERLEDIGT.
- **R6-4b:** Konstruktionsversuch F1 (Existenz/Eindeutigkeit der
  λ_y-Auswahlregel) mit P0-Scheiterkriterien — das nächste harte Theoriepaket.
- **R6-4c:** Abgrenzungslemma zu Zweig (b) (globaler Skalar genügt nicht)
  ausformulieren — kleines Paket, stärkt Teil 5.
- **Teil-5-Schnitt:** als Fallunterscheidungs-Papier strukturieren (Verdikt je
  Zweig statt eines wartenden Gesamtverdikts) — Schnittvorschlag an den User.
- **P5/Schattentomograph:** unverändert erst nach einem zulässigen P4-Ausgang
  je Zweig.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> R6-4c darf nicht als pauschaler Satz „globaler Skalar genügt nicht“ ausgeführt werden: Die konstante Fortsetzung ist PF-konform. Das nächste Informationsgate muss die zusätzlich verlangte Selektivität oder konkrete metrische Tragfähigkeit testen; eine neue Rechnung oder Paperfreigabe folgt daraus nicht automatisch.
> **Beleg:** [P07-Detailreview §A1–A2](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-449.

## 7. Claim-Grenzen

Keine Fehlerbehauptung gegen Joshi oder Mochizuki; kein abc-/IUT-/
Publikationsclaim; das Teil-5-Verdikt („im vorliegenden Textzustand nicht
tragfähig; kein Fehler nachgewiesen") bleibt unverändert. Diese Note ordnet
nur die Ausgänge und entblockt die autonome Arbeit.
