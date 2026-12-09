# K3-T2 — Quellenprüfung und Projektionsbedingung

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.19960781` · Version v6.4 DOI: `10.5281/zenodo.23081604` · Lean 4 Supplement DOI: `10.5281/zenodo.24985036`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

[P 2026-11-22] Projektprüfung zu Taskplan #181. Referenz ist die lokal archivierte Autorenversion von [Mochizuki, IUT III, Mai 2020](https://www.kurims.kyoto-u.ac.jp/~motizuki/Inter-universal%20Teichmuller%20Theory%20III.pdf), 199 Seiten, `IUTchIII.pdf`, SHA-256 `9a7ee3c77b1c7717210c0613eb39b6844649d0040dc3d9e1be7d544f8f91a0b9`. Seitenzahlen beziehen sich auf diese Fassung. Die Zeitschriftenfassung hat eine eigene Paginierung. [Publikationsnachweis](https://ems.press/journals/prims/articles/201527)

## Was die Quelle für den Absorptionsraum hergibt

| Kandidat | Quelle | Befund für T2 |
|---|---|---|
| Prozessetiketten und Kapseln | Prop. 3.9(i)–(ii), S. 115–117, und Rem. 3.9.3, S. 119–120. Corr. 3.12, Beweis (x), S. 180–181. | Die Quelle definiert die Prozessnormierung durch einen Durchschnitt. Gemeinsame Log-Schalen in verschiedenen Kapseln erfordern nach Rem. 3.9.3 gleiche Gewichte für diese Normierung. Der Text führt kein zusätzliches Blockmittel in der Schlussungleichung. Die Gleichgewichtung der Kapseln beschreibt die Auswertung und lässt die Frage offen, welche Änderungen am Ursprung absorbierbar sind. |
| Archimedische und nichtarchimedische Stellen | Prop. 3.9(i), (iii), S. 115–117. | Die Quelle verwendet zwei unterschiedliche lokale Volumenbegriffe. In (iii) wird das globale Log-Volumen als Summe der Beiträge über die rationalen Stellen gebildet. Die Teilbeträge sind damit als Zwischengrößen sichtbar. Eine zweite unabhängig konsumierte Vergleichsgröße, die einen Nullmittelkontrast im Schluss erkennt, ist in diesen Stellen nicht ausgewiesen. |
| Vertikaler Index m | Prop. 3.9(iv), S. 117–118, und Corr. 3.12, Beweis (x), S. 180–181. | Log-Link-Kompatibilität bindet die Auswertungen benachbarter Indizes. Der Beweis beschreibt Ind3 am Übergang als obere Ungleichung. Eine freie m-abhängige Reskalierung mit separat beobachtbarem Schlussbeitrag ist dort nicht konstruiert. |
| Endauswertung bei (1,0) | Corr. 3.12, Beweis (xi-c)–(xi-g), S. 182–185. | Die q-Auswertung ist der skalare Wert −∣log q∣. Die Ausgabe wird über die holomorphe Hülle und ihr normalisiertes Log-Volumen als reelle Halbgerade beschrieben. Die Quelle benennt hier zwei Seiten des Vergleichs, aber keinen zweiten Blockkontrast, der bei festgehaltenem globalen Readout in der Ungleichung fortwirkt. |

Damit ist kein T2-Zeuge aus den geprüften Kernobjekten gewonnen. Ein solcher Zeuge müsste **zwei tatsächlich zulässige Originaldaten** mit gleicher globaler Auswertung und unterschiedlichem, im Schluss konsumiertem Blockwert liefern. Für einen absorbierbaren Modus wäre außerdem die Zulässigkeit der Umverteilung im vollständigen Hüllen- und Gradvertrag zu belegen. Eine zweite Skala im Modell lässt die Existenz eines solchen Originalzeugen offen.

## Was an der Zentrierung wirklich hängt

Sei V = ℝᴵ mit strikt positiven Gewichten wᵢ und Σwᵢ = 1. Schreibe A(x) = Σwᵢxᵢ und ⟨x,y⟩w = Σwᵢxᵢyᵢ. Für eine Projektion P gilt A(d−Pd)=0 für alle d genau dann, wenn A ∘ P = A. Bei der **gewichteten orthogonalen** Projektion P_M auf einen Unterraum M ist diese Bedingung äquivalent zu 1∈M. Denn A(d−P_Md) = ⟨d,(I−P_M)1⟩w. Für Gewichte mit Nullstellen gilt die orthogonale Form auf dem effektiven Träger.

Die Hierarchie der Voraussetzungen ist damit genauer als in der älteren Rigidity-Skizze:

- Für den Mittelwertschritt genügt 1∈M bei gewichteter orthogonaler Projektion. Die Dimensionsaussage M=span(1) wird hierfür nicht gebraucht.
- Transitivität liefert Vᴳ=span(1) für die **punktweise fixierten** Profile. Äquivarianz eines Projektors liefert nur einen stabilen Bildraum. Beispielsweise ist bei gleichgewichteter zyklischer Rotation von vier Koordinaten M=span(1,(1,−1,1,−1)) ein echter größerer stabiler Unterraum. Seine orthogonale Projektion ist äquivariant und erfüllt die Zentrierung. Für M=span(1) bräuchte man zusätzlich, dass jede zulässige Renormierungsrichtung punktweise invariant ist, sowie die Zulässigkeit des konstanten Modus.
- Ohne Mittelerhalt kann selbst ein Projektor auf Konstanten versagen. Bei gleichen Gewichten und P(x₁,x₂)=(x₁,x₁) hat d=(0,2) den Restmittelwert 1. Das Kriterium A ∘ P = A trennt diese Gefahr von der bloßen Wahl des Bildraums.

## Zweiblocktest und Korrektur an T3

Für positive Blockmassen a und b mit a+b=1 seien A₁,A₂ die **unnormierten** gewichteten Blocksummen. Setze u=b·1_{B₁}−a·1_{B₂} und D=A₁/a−A₂/b. Dann gelten A(u)=0, D(1)=0 und D(u)=1. Der T2-Test ist damit exakt: Falls der Originalschluss zusätzlich D liest und eine reale Variation um u zulässt, ist u trotz identischem A sichtbar.

Die ältere T3-Kopplung schreibt A₁(d)=A₂(d). Für d=c·1+βu liefert sie c(a−b)+2abβ=0, also für ungleiche Blockmassen im Allgemeinen **kein** β=0. Beispiel a=1/3, b=2/3, c=1, β=3/4. Dann ist d auf den Blöcken (3/2,3/4), also A₁(d)=A₂(d)=1/2, während D(d)=3/4. Will T3 den Kontrast ausblenden und alle konstanten Profile zulassen, lautet die passende Kopplung D(d)=0, also Gleichheit der **normierten** Blockmittel. Der Beispieltest betrifft das Spielzeugmodell.

**Schluss für den Originalrest:** In der unnormierten Formel ist R_Ind3(d)−R_Ind3(d−Pd)=A(Pd), solange die Basisseite dieselbe bleibt. Selbst korrekte Zentrierung oder der Ausschluss eines beobachtbaren T2-Modus bezahlt diesen Term nicht. Die Rückbindung an die ausdrücklich definierte Originalgröße benötigt weiterhin eine bewiesene Gauge-Kompensation, eine geeignete Schranke oder einen eigenen normierten Rücktransfer. [Rechenkern und K4-Prüfstopp](../SATZSCHEMA_RECHENKERN.md)

**Status:** Die Quellen- und Modellprüfung zu #181 ist ausgeführt. Die Spezialisierung auf den originalen IUT-Träger, die Charakterisierung der absorbierbaren Richtungen und der Rücktransfer bleiben offen.
