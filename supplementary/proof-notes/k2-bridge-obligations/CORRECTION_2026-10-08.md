# K2 — Korrektur der Eigenwert-, Dimensions- und Uniformitätstransfers

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Stand 2026-10-08 · review_pending · keine lokale oder globale Lückenschließung.**

## K2-01 Eigenwerttransfer (GAP-K2-02 OFFEN)

Die Kollisionsfreiheit für q>4√p bleibt für **ganzzahlige** Eigenwerte erhalten. Für algebraische ganze Differenzen Δ in einem Zahlkörper K vom Grad d mit |σ(Δ)|≤4√p gilt nur |Norm_K/Q(Δ)|≤(4√p)^d. Ist Δ≠0 und Δ∈𝔮, dann Norm(𝔮)=q^f≤|Norm(Δ)|. Die hinreichende Kollisionsfreiheit verlangt q^f>(4√p)^d; bei zwei algebraischen Eigenwerten ist ein gemeinsamer Zahlkörper zu benutzen. Norm-/Grad- und Restklassengradabhängigkeit dürfen nicht entfernt werden.

Gegenmodell zur allgemeinen Schlussregel: p=3, Δ=√11, q=11; beide Vergleichswerte √11 und 0 liegen unter 2√3, aber √11 ist modulo (√11) über 11 null und als Zahl nicht null. Dies ist kein konstruiertes Eigenformenpaar.

**Bedingter erhaltener Kern K2-C1:** Die ganzzahlige Schlussregel bzw. die gradabhängige Normschranke ist brauchbar; ihr gleichmäßiger Transfer auf alle benötigten Eigenformen ist eine offene Brückenpflicht.

## K2-02 Tangentialraum/Monogenität (GAP-K2-03 OFFEN)

Bei einer Involution in Charakteristik ≠2 mit Dimension 3 und Spur −1 ist dim V^−=(3−(−1))/2=2. Die in der alten Note daraus abgeleitete Dimension 1 ist falsch. Eine Selmer-Dimensionsformel verlangt das konkrete Deformationsproblem, lokale Bedingungen, duale Selmerdaten und globale Voraussetzungen; H²=0 allein liefert hier den behaupteten Wert nicht.

Monogenität impliziert kein Verschwinden von dim(m/m²)−1 oder des Normalisierungs-Nakayama-Kopfs. A=Z_q[x]/(x(x−q)), m=(q,x), hat zwei unabhängige Tangentialrichtungen q und x in m/m². Seine Normalisierung liegt in Z_q×Z_q, A={ (u,v):u≡v mod q }; B/A≅F_q und dessen lokaler Kopf ist nicht null. Die relativen Tangentialdaten mod q, absolute Einbettungsdimension und der Kopf von B/A sind verschiedene Objekte.

**Bedingter erhaltener Kern K2-C2:** Eine tatsächlich konstruierte lokale Deformationssurjektion induziert die passende Schranke des relativen Tangentialraums. Konkrete Selmerdimension und Kontrolle des Normalisierungsmoduls bleiben zusätzlich offen. Akers (residuell reduzibler Fall) und Lang–Müller–Palvannan liefern keinen automatischen Transfer auf die hier benutzten allgemeinen irreduziblen Frey-Darstellungen.

Primärquellen: https://arxiv.org/abs/2609.21156; https://arxiv.org/abs/2608.20125.

## K2-03 Gewichtete Sparsity (GAP-K2-04 OFFEN)

Aus Dichte null oder einem O(log N)-Gesamtbudget folgt kein o(log N)-Ausnahmebudget. Der feste Träger {q} mit Gewicht floor(log N/log q) hat Masse asymptotisch log N. Aussagen über Anzahl, Primgrößen, lokale Gewichte und Konstanten müssen gleichzeitig und familienuniform bewiesen werden; die historischen frei gesetzten Exponenten erfüllen das nicht.

**Bedingter erhaltener Kern K2-C3:** Explizite unabhängige Schranken für |Qτ(E)|, maximale lokale Gewichte und Primgrößen liefern durch Multiplikation ein Budget, wenn ihr Produkt wirklich o(log N_E) ist. Diese Annahmen sind offene Lieferpflichten.

## K2-VERIFIER / K2-META

Historische Funktionen testen ganzzahlige Paare bzw. vorausgesetzte Dimensionen und Exponenten. Öffentliche Gate-Funktionen geben SYNTHETIC_ONLY, theorem_proven=false und gap_closed=false zurück. Die alten synthetischen Ergebnisse werden getrennt kenntlich gemacht. Der globale Beweis-Gate bleibt blockiert.

arXiv:2609.17806v1 hat vier Autoren: **Aarya J. Kumar, Sargam Mondal, Erick Ross, Hui Xue**. https://arxiv.org/abs/2609.17806. Der historische Dateiname mit Shin/Zhang wird als Alias erhalten; dessen Bytes werden nicht verändert. DOI 10.1215/S0012-7094-01-10923-X gehört **Mark Dickinson**, Duke Mathematical Journal 109(2), nicht Conrad/Diamond/Taylor. Die DOI-Zuordnung ist von einer allgemeinen Modularitätsreferenz zu trennen. Sieben ausgeschriebene Quellhashes werden mit den echten PDF-Bytes abgeglichen.

Historische Reviews bleiben unverändert an ihre damalige Fassung gebunden. Korrigierte Claims sind review_pending für die übergeordnete Instanz.

**Domänenpräzisierung:** Für ungerades q und N=q^k+1 gilt q∤2N und floor(log N/log q) log q/log N→1. Auch diese Nebenbedingung rettet den Dichte-null-Schluss nicht. Dies ist ein Gegenmodell zur Schlussregel, keine tatsächlich konstruierte Frey-Familie.
