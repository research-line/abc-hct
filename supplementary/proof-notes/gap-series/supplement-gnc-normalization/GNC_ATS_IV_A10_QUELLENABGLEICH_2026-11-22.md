# ATS IV v2 — Quellenabgleich für den Transport A₁₀

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21924253` · Version v1.2 DOI: `10.5281/zenodo.23092166`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

[P 2026-11-22] Ausführung des Quellen-TODOs GNC-SOTA-20261108-03 zu GAP-GNC-08. Geprüft wurden die konkreten Auswertungen E2 und die dafür im Beweis aufgerufenen Konstruktionen. Dies ist eine Quellenprüfung innerhalb des bestehenden Freigabestands.

## Quellenbindung

[ATS IV, arXiv:2403.10430v2](https://arxiv.org/pdf/2403.10430v2), 80 Seiten. Die projektlokale PDF `_sources/2026-11-08_forschungsstand/Joshi_2025_ATS_IV_abc_conjecture.pdf` hat SHA-256 `ef8851fe656c705f7e9881778b4dd0c592c9f35a2980be6a335412a15542547a`. Die Angaben zu Stellen und Beweisabsätzen sind gegen diese PDF und die [versionsgleiche HTML-Fassung](https://arxiv.org/html/2403.10430v2) geprüft. Für die referenzierte Konstruktion dient [ATS III v4](https://arxiv.org/html/2401.13508v4), für die internen Sollbedingungen das [EN-Manuskript §5.4](../paper/GNC_Assessment_v1_2_en.tex), Absatz „Named Transport“.

## Lesespur der mittleren Gleichheit

| Stelle | Was die Stelle liefert | Wo die Bindung endet |
|---|---|---|
| IV §1.5, Absätze zu (1.5.1)–(1.5.6) | Zwei Auswertungen bei y₀′ = φ(y₀) und y₀, dieselbe globale Normierung der Zahlkörperkopien, getrennt gewählte lokale Schranken und die behauptete mittlere globale Gleichheit. | Der Text erlaubt ausdrücklich keinen stellenweisen Vergleich der Schranken. Zwischen den spezifischen Theta-Auswertungen wird kein Mengen- oder Maßpfeil angegeben. |
| IV §§6.9–6.10, S. 65 | Adelische Bündelung nach rationalen Primstellen p einschließlich ∞, mit Verweis auf III §9.4 und §9.8.1 für Träger und Theta-Konstruktion. | Der Verweis liefert Baupläne für die Träger und Mengen. Es bleibt zu prüfen, wie die beiden im Satz auftretenden Auswertungen miteinander verbunden werden. |
| IV Satz 6.10.1, S. 66 und Beweis auf S. 67 | Untere Schranke bei y₀′ aus III, obere Schranke bei y₀. Die Gleichheit des Tate-/q-Skalars wird mit der gemeinsamen Normierung begründet. Dieselbe Begründung wird anschließend für die mittlere Gleichheit der Hüllenvolumina angeführt. | Die beiden Hüllenterme tragen äußere Beträge. Der Beweisabsatz enthält keinen Übergang von der gemeinsamen Zahlkörpernormierung zum gewichteten Hull-Ausdruck. Remark 6.10.2 hält die lokalen Daten auseinander. |
| IV Remark 6.10.3, S. 66–67 | Beschreibung des Shifts über gefilterte Bündel und deren Frobenius-transformierte Filtration. | Die Filtration ist kein adressierter Isomorphismus der beiden hier gemessenen Tensorpakete. |
| IV Prop. 6.10.9, 6.10.10, 6.10.12 und §6.11 bis (6.11.6), S. 69–71 | Lokale obere Schätzungen und ihre globale Zusammensetzung. Der Beweis hat den Index y₀ zuvor ausdrücklich unterdrückt. | Diese Rechnung wertet nur die rechte Seite der mittleren Gleichheit aus. Insbesondere wird aus der Summe der lokalen Beträge in (6.11.1) ohne weitere Vorzeichen-/Konventionsbindung keine Gleichheit von zwei unbetragten globalen Log-Volumina gewonnen. |
| III Satz 4.2.2.1(2), §9.4.6, Prop. 9.7.5.1 und Satz-Definition 9.8.1.1(3),(5),(6) | Stabilität des Ansatzes unter φ, Tensorpaket, Kollation von Kohomologieklassen und Bild einer konvexen Hülle. III schreibt die verschobene Familie für den Joshi-Zweig aus und lässt die analoge Mochizuki-Wirkung in (3) ausführen. | Die Kollation benutzt topologische Gruppenisomorphismen in einen Standardträger. Der Übergang von dieser Kollation zu einem strukturerhaltenden Pfeil zwischen den **konkreten** Trägern und ihren Bildern in IV wird in den überprüften Beweisstellen nicht vollzogen. |

## Vier Anforderungen des vorgeschlagenen Transports

Die Indizes − und + stehen hier für die links und rechts in IV Satz 6.10.1 tatsächlich ausgewerteten Daten bei φ(y₀) und y₀. Die Notation B₋, B₊ bezeichnet die betreffenden Umgebungsalgebren, Θ₋, Θ₊ die eingebetteten Theta-Mengen.

| Anforderung | Relevante Quelle | Urteil für den indizierten Schritt |
|---|---|---|
| **1. Träger und Integralstruktur:** ein festgelegter Algebra-Isomorphismus B₋ → B₊ mit ausgewiesenem Integralteil und der benötigten Isometrie. | III §9.4.6 für Tensorpakete, §9.7.5 für Kohomologiekollation. IV §6.10 für die zwei Indizes. | Die Konstruktionen sind benannt. Ein entsprechender Vergleichspfeil mit diesen Quelle-/Zieltypen und Invarianten ist an der Gleichheitsstelle nicht nachgewiesen. |
| **2. Mengenbild:** T(Θ₋) = Θ₊ nach Kollation und Abbildung in die Tensorpakete. | III Satz 4.2.2.1(2), Satz-Definition 9.8.1.1(3),(5),(6). | Die dokumentierte Stabilität betrifft die Ansatzfamilie. Die benötigte Gleichheit der zwei indizierten Bildmengen bleibt zusätzlich zu zeigen. |
| **3. Hüllenbild:** T(hull(Θ₋)) = hull(Θ₊) für die verwendete Hülle und die tatsächliche Region. | III §9.10.7–8, insbesondere Prop. 9.10.8.1 zur Tensorregion. | Der Hüllenkalkül beschreibt die Konstruktion in einem gegebenen Träger. Für die konkrete Hülle fehlt das funktorielle Quadrat mit T. |
| **4. Maß und Gewichte:** Erhalt der gewichtet ausgewerteten Maße einschließlich ∞ bzw. eine ausdrücklich begründete globale Ausgleichsformel. | III §§9.10.2–6 mit Haar- und Gradgewichten, IV (6.11.1) für die rechte Auswertung. | Einzelne Normalisierungen sind spezifiziert. Es fehlt der Nachweis ihrer Kompatibilität unter dem vorgeschlagenen Pfeil oder eines hinreichenden globalen Ersatzes für den Vergleich beider Auswertungen. |

**Ergebnis:** Der Quellenabgleich ist abgeschlossen. In den geprüften Stellen bleibt E2 als eigener mathematischer Schritt offen. A₁₀ ist ein hinreichender stärkerer Lösungsweg, dessen Notwendigkeit aus den Quellen nicht folgt. Der separate ATS-III-Einschluss A2 ist in der [Teil-4-Prüfnotiz](../../DRAFT__Joshi_ATS_BrXi_Application/_proof-notes/JATS4_A2_TENSORBOX_QUELLENABGLEICH_2026-11-22.md) behandelt. Eine eigene Herleitung von E2 oder L-stark steht aus.
