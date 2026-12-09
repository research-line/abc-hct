# R-E2 — Maßpinnung: Faktorisieren die logVol-Maßkonventionen über Zahlkörper-Daten?

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21924253` · Version v1.2 DOI: `10.5281/zenodo.23092166`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-09-24): 6 Nachträge, Suche nach NACHTRAG [. Schwerste Stufe: WIDERLEGT (§1 Nr. 4 und §2-Tabelle).**

**Datum:** 2026-08-13 (01:10–01:30 CEST)
**Bearbeiter:** independent-review-pass (independent-review-pass), Session FABLE-SOL-PLAN-OPERATOR, Host <compute-host>
**Auftrag:** Restfrage R-E2 aus `P2_TERM_KLASSIFIKATION_THM6101_2026-08-13.md` § 3: Sind die
in [Joshi, 2024c = ATS III, § 9.10–9.11] eingehenden Maßkonventionen der
logVol-Berechnung durch die Zahlkörper-Normierung (N1′) eindeutig gepinnt, oder gehen
Untilt-Konventionen ein?
**Quelle:** ATS III = 2401.13508-Extrakt (abc_forensik
`_sources/2026-05-20_creative_innovation/joshi_ats_III_corollary_312_2401.13508.txt`).
**Status:** ENTSCHIEDEN — **Ja, die Maßkonventionen faktorisieren vollständig über
Zahlkörper-intrinsische bzw. N1′-gepinnte Daten.** Damit ist das ursprüngliche
Vertragslemma in allen drei Bestandteilen aufgelöst.

> **NACHTRAG [P 2026-09-24] — IRREFÜHREND** Die positive Gesamtwertung ist überholt: §1 Nr. 4 setzt allgemein den holomorphen Hull mit der Q_p-konvexen Hülle gleich, was im erklärten Scope falsch ist; zudem fehlen der indizierte Transport und eine konsistente Haarmaß-/Exponentenkopplung. Die Maßfaktorisierung und „alle drei Bestandteile aufgelöst“ sind daher nicht als heutiger PASS zu verwenden; einzelne Haar-/Gradformeln bleiben nur unter ihren jeweiligen Voraussetzungen.
> **Beleg:** `R21_PRIMARY_SOURCE_CORRECTIONS_2026-09-24.md` §§R21-E02–E04; `../../../../_inventur/global/berichte/R21-ASTRA-ENDBEFUND-1-2026-09-24.md` §§2–4.

> **NACHTRAG [GPT 2026-08-24] — PRÄZISIERT.** Entschieden ist die
> Maßfaktorisierung. Die Folgerung „in allen drei Bestandteilen aufgelöst“ ist
> dagegen zu stark: Der Transport von der Stabilität der Gesamtfamilie zu den
> zwei exakt indizierten Hull-Auswertungen ist nicht nachgezeichnet und bleibt
> offen. Das Maßresultat schließt diese separate Transportlücke nicht.
> **Beleg:** ../_review/A5_A8_SOURCE_HARDENING_2026-08-24.md §§3–4.

---

## 1. Die vier Bausteine der Volumentheorie (alle Klasse T bzw. N1′-gepinnt)

1. **Haar-Normierung (§ 9.10.2, Z. 6562–6572):** „Let L′ be a number field, and for w|p in
   L′, one has the p-adic field L′_w … there is a unique normalized translation invariant
   Haar measure … normalization means: **Vol_{L′_w}(O_{L′_w}) = 1**." — Das Maß lebt auf den
   **Komplettierungen des Zahlkörpers**, und seine Normierung ist durch den Ganzheitsring
   gepinnt. O_{L′_w} ist φ-festes Schemadatum (Klasse T).
2. **Volumen = Absolutbetrag von Zahlkörper-Elementen (Lemma 9.10.2.2, Z. 6599–6620;
   § 9.10.4, Z. 6663–6676):** Für die relevanten Mengen (Produkte λ_w·O_{L′_w} mit
   λ_w ∈ L′*_w) gilt Vol(α + λO_E) = |λ|_E; § 9.10.4: „for sets of this type, **the volume
   is related to absolute values through the above elementary lemma**." — Die Beträge
   |λ|_{L′_w} von L′_w-Elementen sind nach P1/N1′ in beiden normierten Kopien **dieselben
   Standardwerte**.
3. **Gewichte (§ 9.10.5, Z. 6678–6688):** „Γ_p = {**1/[L′_{w_i} : L_{mod,v}]**}… coincides
   with the choice of weights in [Mochizuki, 2021c, Remark 3.1.1]." — Reziproke lokale
   Körpergrade: Klasse T. Und ausdrücklich: „This allows us to compute Vol_E for suitable
   subsets **using absolute values** and hence the two calculations will yield the same
   lower estimates."
4. **Hull-Bildung (§ 9.10.7–9.10.8, Z. 6690–6785):** Mochizukis holomorphic hull ist relativ
   zu einer Tensorzerlegung ⊕F_α definiert; **Prop 9.10.8.1** identifiziert sie mit der
   konvexen Hülle im Tensor-normierten Banachraum — also zerlegungsunabhängig
   charakterisierbar („one can work with hulls and convex closures on an equal footing",
   Rem 9.10.8.2). Konvexität/Z_p-Modulstruktur sind metrisch-modultheoretische Daten über
   den Zahlkörper-Lokalfeldern: Klasse T.

> **NACHTRAG [P 2026-09-24] — WIDERLEGT** Die pauschale Identifikation in Nr. 4 ist falsch: Für E/Q_p unverzweigt quadratisch und U=Z_p·1 ist die Q_p-konvexe Hülle U, der §9.10.7-Hull aber O_E. Prop. 9.10.8.1 darf nicht als allgemeine zerlegungsunabhängige Charakterisierung oder schon als Klasse-T-/Maßbeweis benutzt werden; eine engere Tensorregion ist damit noch nicht entschieden.
> **Beleg:** `R21_PRIMARY_SOURCE_CORRECTIONS_2026-09-24.md` §R21-E03; `../../../../_inventur/global/berichte/R21-FABLE-ASTRA-ZWEITPRUEFUNG-ERGEBNIS-2026-09-24.md` §des Zweitprüfers enges Urteil.

**Kein Baustein referenziert eine Untilt-Bewertung.** Die kanonischen Skalen der K_{y_v}
(die per 10.20.1(3) unter φ variieren) treten in der gesamten Volumentheorie von
§ 9.10–9.11 nicht auf — die Untilt-Herkunft steckt ausschließlich darin, WELCHE Elemente
(Theta-Werte) in die Mengen Θ̃ eingesammelt werden (Klasse-N-Material der Konstruktion,
vgl. P2 § 3), nicht darin, WIE gemessen wird.

## 2. Konsequenz: Das Vertragslemma ist vollständig aufgelöst

Mit P1 + P2 + R-E2 ist die mittlere Gleichheit von Thm 6.10.1 restlos in benannte,
belegte Bestandteile zerlegt:

| Bestandteil | Träger | Status |
|---|---|---|
| Skalenidentifikation (Zahlkörper-Elemente) | § 5.3-Normierung, pro y eindeutig | definitorisch (P1, N1′) |
| E1 (`q_ℓ`) | klassischer q-Divisor, y-frei | definitorisch mod M-3 (P2) |
| E2-Substanz | φ-Stabilität von Θ̃ „by construction" (Familie kollationiert) | geliefert, = R8 (P2) |
| E2-Maßseite | Haar auf O=1, Grad-Gewichte, \|λ\|_{L′_w}, konvexe Hülle | **Klasse T / N1′-gepinnt (diese Note)** |
| Lokaler Vergleich | ausdrücklich ausgeschlossen | Rem 6.10.2 (P2) |

> **NACHTRAG [P 2026-09-24] — WIDERLEGT:** Die §2-Tabellenzeile „E2-Maßseite = Klasse T / N1′-gepinnt“ übernimmt die pauschale, im generischen ATS-III-Scope falsche Gleichsetzung holomorpher Hull = konvexe Hülle. Die Skalen-, Haar- und Gradformeln sind nur getrennte lokale Bausteine; aus ihnen folgt ohne konkret indizierten Hull-/Mengen-/Gewichts-/Maßtransfer kein positives E2-Maßresultat. Auch die E2-Quellenformel in ATS IV trägt äußere Beträge.
> **Beleg:** `R21_PRIMARY_SOURCE_CORRECTIONS_2026-09-24.md` §§R21-E02/E03/E04; `_inventur/global/berichte/R21-ASTRA-ENDBEFUND-1-2026-09-24.md` §§2–4.

**Es verbleibt keine strukturelle Lücke der ursprünglich vermuteten Form.** Was bleibt, ist
kosmetisch oder separat: M-3 (Vorzeichen-/Betragskonvention in E1), M-4 (Notation
Menge-vs.-Auswertung — durch die Set-Stabilitäts-Lesart faktisch erledigt, als
Notationspunkt notierbar) und F-NEU-1 (die § 8.3-Spannung in 2023a, eigener Befund).

> **NACHTRAG [GPT 2026-08-24] — PRÄZISIERT.** M-3 ist durch visuellen
> Readback der ATS-IV-Quell-PDF, S. 66, als Textextraktionsartefakt geschlossen.
> M-4 ist hingegen nicht kosmetisch: Die Mengengesamtstabilität liefert ohne
> nachgezeichneten Indextransport noch nicht die angeschriebene E2-Gleichheit.
> „Keine strukturelle Lücke“ gilt daher nur unter der zusätzlichen Annahme dieses
> Transports. Die OCR-Robustheit in §3 bezieht sich ausschließlich auf die dort
> genannten ATS-III-Maßformeln und ist nicht auf ATS IV E1 übertragbar.
> **Beleg:** ../_review/A5_A8_SOURCE_HARDENING_2026-08-24.md §§3–4, 6.

> **NACHTRAG [P 2026-09-24] — ÜBERHOLT:** Die unmittelbar vorige August-Präzisierung behandelt die positive Maßpinnung noch als tragfähigen Baustein, wenn nur der indizierte Transport nachgereicht würde. Nach dem generischen Hull-Gegenfall und der fehlenden Bindung der speziellen Mengen/Integralstrukturen ist auch diese bedingte Entlastung zu stark; der positive Klasse-T-/Maßschluss bleibt **OFFEN**.
> **Beleg:** `R21_PRIMARY_SOURCE_CORRECTIONS_2026-09-24.md` §§R21-E02/E03; `_inventur/global/berichte/R21-FABLE-ASTRA-ZWEITPRUEFUNG-ERGEBNIS-2026-09-24.md`.

## 3. Ehrlichkeitsblock

1. **Nicht geprüft:** die Korrektheit der Schätzung selbst (Thm 9.11.1 / Cor 9.11.1.1 —
   Produktabschätzung, ℓ*-Faktoren, Mochizuki-Übersetzung). Diese Note klassifiziert die
   **Maßkonventionen**, nicht die Ungleichungen.
2. **Nicht geprüft:** ob die Menge Θ̃^{y0} und Θ̃^{φ(y0)} mengengleich im selben adelischen
   Ambient sind (M-4-Rest); die „by construction"-Stabilität (ATS IV Z. 506–515) trägt diese
   Lesart, ein zeilengenauer Nachvollzug der Konstruktion in [2024c § 9] erfolgte nicht.
3. **OCR-Vorbehalt** fortbestehend; die tragenden Stellen (Haar-Normierung, Γ_p-Formel,
   Lemma 9.10.2.2) sind formelartig robust.
4. **Gates (QUALITY_RULES § 7):** G1 — Aussagen auf gelesene Stellen geklammert; G2/G3 —
   nicht anwendbar (deduktive Textanalyse).
5. **Kein Claim-Upgrade:** keine Aussage über die Korrektheit von Cor 3.12, abc oder IUT.
