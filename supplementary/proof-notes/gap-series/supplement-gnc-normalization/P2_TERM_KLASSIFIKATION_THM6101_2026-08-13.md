# P2 — E1/E2-Trennung und Klassifikation der Terme von Thm 6.10.1

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21924253` · Version v1.2 DOI: `10.5281/zenodo.23092166`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-09-24): 5 Nachträge, Suche nach NACHTRAG [. Schwerste Stufe: WIDERLEGT (§1 E2-Quellformel).**

**Datum:** 2026-08-13 (00:20–00:45 CEST)
**Bearbeiter:** independent-review-pass (independent-review-pass), Session AUDIT-PLAN-SESSION, Host <compute-host>
**Auftrag:** Arbeitspaket P2 aus `LEMMA_FORMULIERUNG_V1_2026-08-12.md` (e): entscheiden, ob
`log(q)` eine Größe der Klasse T/B oder der Klasse N ist; E1 unabhängig von E2 beurteilbar
machen; M-2 (`y`-Abhängigkeit von `ord_w(q_w)`) klären.
**Voraussetzung:** P1-Ergebnis (`P1_QUELLENPRUEFUNG_NORMIERUNG_2026-08-12.md`): N1′ —
„same global normalization" ist definitorisch; Normierung pinnt Zahlkörper-Elemente in beiden
Kopien auf die Standardskala; auf Untilt-Ebene identifiziert sie nichts.
**Status:** ERFOLG im Sinne des P2-Erfolgskriteriums — `q_ℓ` ist eindeutig zugeordnet
(Klasse T auf Definitionsebene), E1 und E2 sind unabhängig beurteilbar, und der
Abbruch-Fall („ord_w φ-variabel UND E1 gültig, Kompensationsmechanismus unbenennbar")
tritt nicht ein, weil er auf einer Objektverwechslung beruhte.

Quellen: ATS IV = 2403.10430-Extrakt (abc_forensik `_sources/2026-05-20_creative_innovation/`),
Joshi 2023a/b = `_sources/2026-08-12_p1_joshi_quellen/`. Zeilenangaben je Extrakt.

---

## 1. Der volle Wortlaut von Thm 6.10.1 (ATS IV Z. 3180–3205)

Kette (Notation vereinfacht):

- **E1:** `−log(q_ℓ^{φ(y0)}) = −|log(q_ℓ^{y0})|`
- **Kette/E2:** `−|log(q_ℓ^{y0})| ≤ −(1/ℓ*)·logVol(hull(Θ̃^{I_M,φ(y0)})) =
  −(1/ℓ*)·logVol(hull(Θ̃^{I,y0})) ≤ C_Θ·|log(q_ℓ^{y0})|`

> **NACHTRAG [P 2026-09-24] — WIDERLEGT** Die hier aus dem Extrakt übernommene E2-Gleichheit ohne äußere Beträge ist nicht die Formel von ATS IV Thm. 6.10.1. Die visuell geprüfte PDF S. 66 setzt Beträge um beide `logVol(hull(...))`-Terme; ohne gemeinsame Vorzeichenbindung ist die oben notierte Gleichheit strikt stärker. E1s frühere Betragskorrektur gilt separat und verdeckte diesen zweiten Extraktionsfehler nicht.
> **Beleg:** `R21_PRIMARY_SOURCE_CORRECTIONS_2026-09-24.md` §R21-E02; `../../../../_inventur/global/berichte/R21-FINAL-AUDIT-1-2026-09-24.md` §2.
- „where the first inequality is given by [Mochizuki, 2021c, Corollary 3.12] via
  [Joshi, 2024c, Corollary 9.11.1.1]"

Direkt darunter **Remark 6.10.2** (Z. 3207–3211) — von Phase 1 noch nicht erfasst, für die
gesamte Einordnung zentral:

> „as arithmeticoids y0′ ≠ y0 as they differ by Frobenius at each prime v ∈ V_L and this,
> together with choice of concurrent global normalization for the copy of the (same) number
> field they provide **precludes direct comparison of various local quantities**."

Das ist Joshis eigene Bestätigung des Br_xi-Punkt-7-Vorbehalts (nur global, stellenweise
kein Vergleich) — am Theorem selbst.

## 2. E1: `q_ℓ` ist Klasse T (Entscheidung von M-2)

**Def 4.4.2 (Z. 1831–1846):** „let q_w at C_{M_w} be a Tate parameter (**well defined up to
multiplication by a local unit and its order at w**). … q_M = Σ_{w∈V^{odd,ss}_M} ord_w(q_w)·w"
— `ord_w(q_w)` ist die klassische DVR-Ordnung im lokalen Körper M_w; die Klammer erklärt
sie ausdrücklich zur wohldefinierten Invariante der Definition.

**Beweis von Prop 4.4.4 (Z. 1852–1876):** vollständig klassisch — Uniformisierer π_w, π_v,
`q_v = π_v^α`, `ord_w(q_w) = e_{w|v}·ord_v(q_v)`, `log w = f_{w|v}·log v`. **Kein y, kein
Untilt, kein Holomorphoid tritt auf.** Der q-Divisor des §4.4 ist ein y-freies, klassisches
Objekt des Paars (C_M, M).

**Folgerung mit P1/N1′:** Da beide normierten Kopien Zahlkörper-Elemente (und die
DVR-Strukturen der M_w) in derselben Standardskala lesen, berechnen `q_ℓ^{y0}` und
`q_ℓ^{φ(y0)}` **dieselbe klassische Zahl**; der Superskript protokolliert den Rechenrahmen
(§4.1: der Arithmeticoid liefert algebraischen Abschluss und Rechenumgebung), ändert aber
den Wert nicht. **E1 ist damit definitorisch wahr modulo der Vorzeichen-/Betragskonvention
M-3** (Joshi: „I will simply pretend that log Vol(…) > 0", Z. 721–722; M-3 bleibt als
Notationspunkt offen, trägt aber keine Substanz).

> **NACHTRAG [external-review 2026-08-24] — WIDERLEGT.** Die hier aus dem Textextrakt
> übernommene einseitige Betragsfassung ist nicht die Quellformel. Die visuell
> geprüfte ATS-IV-PDF, S. 66, schreibt E1 als
> −|log(q_ℓ^{φ(y0)})| = −|log(q_ℓ^{y0})|; das linke Strichpaar ging bei
> pdftotext verloren. M-3 ist damit als Extraktionsartefakt geschlossen, und
> E1 benötigt keine zusätzliche Annahme log(q_ℓ) ≥ 0.
> **Beleg:** ../_review/A5_A8_SOURCE_HARDENING_2026-08-24.md §3.

**Damit ist M-2 entschieden:** Die für `Tate(C/M)_y` belegte y-Abhängigkeit (Z. 681–684)
schlägt **nicht** auf den §4.4-q-Divisor durch — nicht weil ein Kompensationsmechanismus
wirkt, sondern weil die y-Abhängigkeit in einer **anderen Formalisierung** lebt:

**Prop 4.5.12 (Z. 2055–2075):** „Let arith(L)^nor_z be the **normalized** arithmeticoid …
the normalized arithmetic degree log(TI_{C/arith(L)_z}) **is a function of z** … one obtains
a **non-constant** function ‚normalized degree of the Tate divisor' Y_L → R" — die
Nicht-Konstanz gilt für das **Tate-Idele** (Holomorphoid-/Untilt-Level), ausdrücklich auch
normiert. Dazu 2023b Thm 10.20.1(2,5): Kummer-Einbettungen differieren um p-Multiple,
Bewertungen der Untilt-Tate-Parameter wachsen entlang der Faser.

**Auflösung des scheinbaren Widerspruchs** („absolute values of Tate parameters rise under
φ" [ATS IV § 1.4(2)] vs. E1-Gleichheit): Es sind **zwei verschiedene Objekte** —
(i) der klassische q-Divisor (ord_w-Kombination, y-frei, Klasse T; hiervon spricht E1) und
(ii) das Tate-Idele bzw. die Untilt-Tate-Parameter (z-abhängig, Klasse N; hiervon sprechen
§ 1.4(2), Prop 4.5.12, 10.20.1). Der P2-Abbruchfall (φ-variables ord_w bei dennoch gültigem
E1) tritt nicht ein.

## 3. E2: Zusammensetzung aus Set-Stabilität und Skalen-Definitorik

**Die Konstruktion von Θ̃ (Z. 506–515):** „an adelic set … which **collates the tuples of
Tate parameters arising from holomorphoids** given by points of Mochizuki's Adelic Ansatz …
**By construction, this set is stable under the iterates of the global Frobenius** φ."

**§ 1.5 (Z. 733–742):** „by the virtue of stability under the global Frobenius morphism, one
has the freedom of the choice of an arithmeticoid in the computing the **lower bound** …
[it] is **independent of the choice** … the lower bound will be computed using y0′ = φ(y0)
while the upper bound will be computed using y0 (**the upper bound is not independent of
this choice**)."

**Klassifikation von E2:** Die mittlere Gleichheit ist **weder** eine reine
Normierungs-Tautologie **noch** ein unbelegtes Vertragslemma, sondern zusammengesetzt aus:

1. **Set-Stabilität** (Substanzteil): Θ̃ ist per Konstruktion φ-stabil, weil es die
   Untilt-Tupel der **ganzen Familie** einsammelt — exakt der R8-Befund des Ledger-Tests
   („zweiter Modus SICHTBAR statt versteckt"). Die z-Varianz der Klasse-N-Bausteine
   (Prop 4.5.12) ist dabei nicht Störung, sondern Konstruktionsmaterial.
2. **Skalen-Definitorik** (P1/N1′): Beide Kopien werten in derselben, definitorisch
   identifizierten Zahlkörper-Standardskala aus; lokal ist Vergleich ausdrücklich
   ausgeschlossen (Rem 6.10.2), global durch die Normierung gepinnt.

**Präzise Restfrage R-E2 („Maßpinnung"):** Ob die lokalen Haar-Maß-Normierungen der
logVol-Berechnung in beiden Kopien durch die Zahlkörper-Normierung **eindeutig** festgelegt
sind (LogVol liest |π| — nach N1′ standard für π ∈ M_w; zu prüfen bleibt, ob alle in
[Joshi, 2024c, § 9.11] eingehenden Maßkonventionen über solche Elemente faktorisieren).
Diese Frage ist erheblich enger als das ursprüngliche Vertragslemma und gehört ins
Einordnungspapier — sie betrifft eine Konventionskette, keine fehlende Identifikation.

## 4. Kriterium K: an beiden Instanzen bestätigt

Das Phase-1-Trennkriterium K („invariant ⇔ faktorisiert über φ-feste Daten; variabel ⇔
liest Skala/Untilt-Daten") bewährt sich:

| Term | Faktorisiert über | Klasse | Verhalten |
|---|---|---|---|
| `ord_w(q_w)` (§ 4.4) | DVR-Struktur von M_w (φ-fest) | T | invariant |
| `log w`, `[M:Q]`, `e_{w|v}`, `f_{w|v}` | Restklassen-/Graddaten (φ-fest) | T | invariant |
| `q_ℓ = (1/2ℓ)·log(q)` | nur Obiges | **T** | **E1 definitorisch (mod M-3)** |
| Tate-Idele-Grad `log(TI_{C/arith(L)_z})` | Untilt-Bewertungen | **N** | nicht-konstant (Prop 4.5.12) |
| Kummer-Einbettung Z_p(1) → B | Untilt-Wahl y_n | N | p-Multiple (10.20.1(2)) |
| `Θ̃_Mochizuki` als Set | ganze Familie (kollationiert) | — | φ-stabil by construction |
| `logVol(hull(Θ̃))` | Set + Maßkonvention | E2 | = Set-Stabilität + R-E2 |

> **NACHTRAG [external-review 2026-08-24] — PRÄZISIERT.** Der Tabellenzusatz
> „mod M-3“ ist überholt: M-3 ist durch die visuell geprüfte ATS-IV-Quell-PDF,
> S. 66, als Textextraktionsartefakt geschlossen. Die E1-Einstufung bleibt
> definitorisch unter der ausdrücklich offengelegten §4.4-Identifikation.
> **Beleg:** ../_review/A5_A8_SOURCE_HARDENING_2026-08-24.md §3.

## 5. Konsequenzen

1. **Für Teil 4:** Mit P1+P2 ist der analytische Kern des Einordnungspapiers vollständig:
   (a) Identifikation definitorisch (P1), (b) E1 Klasse T/definitorisch, (c) E2 =
   Set-Stabilität + Maßpinnung R-E2, (d) y-Varianz lebt im Idele-/Kummer-Level und ist
   Konstruktionsmaterial der Mittelung, nicht ihr Defekt. Nächster Schritt:
   `paper/OUTLINE.md` (Einordnungspapier-Skelett).

> **NACHTRAG [P 2026-09-24] — WIDERLEGT** Der als vollständig bezeichnete E2-/R-E2-Baustein trägt so nicht: Die Quellenformel hat Beträge, der allgemeine Hull ist nicht identisch mit der Q_p-konvexen Hülle, und indizierter Transport samt Maßvertrag bleiben offen. E1 und die eng gebundene q-Divisor-Klassifikation werden dadurch nicht pauschal verworfen.
> **Beleg:** `R21_PRIMARY_SOURCE_CORRECTIONS_2026-09-24.md` §§R21-E02/E03/E04; `../../../../_inventur/global/berichte/R21-FINAL-AUDIT-1-2026-09-24.md` §§2–4.
2. **Für Teil 3 (Ledger-Nachtrag, R6):** Das R6-Verdikt („Ungleichung bewiesen, tragende
   Identifikation selbst-deklarierte tautology") ist zu präzisieren: Die Identifikation IST
   definitorisch (P1) — aber sie trägt auch nicht die Last; die Last trägt die
   Set-Stabilität, die der Ledger unter R8 bereits als geliefert einstufte. Rem 6.10.2
   bestätigt Punkt 7 (nur global) wörtlich am Theorem. Netto: Joshis Position wird durch
   die Quellenprüfung **gestärkt**; der Teil-3-Befund „3/4, ein adressiertes fehlendes
   Vertragslemma" wird zu „3/4 plus definitorisch geklärte Identifikation; Rest =
   R-E2-Maßpinnung" verschärft.
3. **Für B2/P5:** Die Struktur „stellenweise kein Vergleich, global gepinnt" liegt hier als
   ausgearbeitetes Beispiel vor (Rem 6.10.2 + Produktformel-Hyperebene); als Exemplar in
   den O-3-Katalog übernehmen.

## 6. Ehrlichkeitsblock

1. **Kein Beweis-Nachvollzug** von Thm 6.10.1, Cor 9.11.1.1 oder der Set-Stabilität im
   Detail — klassifiziert wurden die Terme und die Begründungsstruktur, nicht die
   Korrektheit der Schranken. Die Zuordnung „E1 definitorisch" gilt modulo M-3
   (Vorzeichen/Betrag) und modulo der Lesart, dass `q_ℓ` in Thm 6.10.1 der §4.4-q-Divisor
   ist (wofür die Definition am Satzanfang spricht: „q_ℓ^{y0} = (1/2ℓ)·log(q) be computed
   using the arithmeticoid y0" unmittelbar nach der §4.4-Notation).
2. **R-E2 (Maßpinnung) ist offen** und bewusst als präzise Restfrage benannt — sie wurde
   nicht untersucht ([Joshi, 2024c, § 9.11] wurde hier nicht gelesen).
3. **OCR-Vorbehalt** fortbestehend; alle tragenden Stellen sind formelartig robust.

> **NACHTRAG [external-review 2026-08-24] — PRÄZISIERT.** Im Ehrlichkeitsblock ist
> „modulo M-3“ ebenfalls geschlossen. Die pauschale OCR-Robustheitsaussage ist
> widerlegt, weil beim Textextrakt gerade das linke E1-Betragsstrichpaar verloren
> ging. Visuell bestätigt sind nur die im A5–A8-Bericht einzeln ausgewiesenen
> Quell-PDF-Seiten und Formeln; für übrige Passagen gilt der OCR-Vorbehalt.
> **Beleg:** ../_review/A5_A8_SOURCE_HARDENING_2026-08-24.md §§3, 6.

4. **Gates (QUALITY_RULES § 7):** G1 — Aussagen auf gelesene Stellen geklammert (Zeilen je
   Zitat); G2/G3 — nicht anwendbar (deduktive Text-/Definitionsanalyse, keine Messung).
5. **Kein Claim-Upgrade:** keine Aussage über die Korrektheit des abc-Beweises, nur über
   Bauart und Begründungsstruktur eines Theorems.
