# K2: komponentenweise Differenzideal-Faserkopf-Identität und Literatur-Stop V1

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

Stand: 2026-08-31, 21:26 CEST
Status: EXAKTE LOKALE IDENTITÄT UND IDEALNORMMAJORANTE; FAMILIENABSCHÄTZUNG OFFEN
Claim-Grenze: kein LSQG, kein unbedingtes \(\beta\), kein \(\alpha\) und kein abc-Beweis

## 1. Lokaler Ordnungsrahmen

Sei \(\mathcal O=\mathbf Z_q\), \(k=\mathbf F_q\), und sei \(A\) eine
reduzierte, endliche, torsionsfreie \(\mathcal O\)-Algebra mit rationaler
Augmentation

\[
\theta_0:A\longrightarrow\mathcal O.
\]

Im gebundenen HCT-Fall ist \(A\) die ausgewählte lokalisierte
Away-Hecke-Order. Ihre Normalisierung werde komponentenweise geschrieben als

\[
B=\mathcal O\times\prod_{i\in\mathcal I}O_i,
\]

wobei \(O_i\) die Ganzheitsringe der ausgewählten
charakteristisch-nulligen Vergleichskomponenten sind. Die
Koordinatenabbildungen seien \(\theta_i:A\to O_i\). Setze

\[
\mathfrak m=\ker(A\xrightarrow{\theta_0}\mathcal O\to k)
\]

und definiere für jede Komponente das Differenzideal

\[
I_i=
(\theta_i(a)-\theta_0(a):a\in A)\,O_i.
\tag{1}
\]

Die folgende Rechnung setzt voraus, dass die gewählte Order tatsächlich den
vollen reduzierten Produktquotienten und genau die im HCT-Vertrag verwendeten
Away-Operatoren trägt. Sie ersetzt diesen Strukturcheck nicht.

## 2. Exakte Erweiterung des Frey-Maximalideals

Für jede Komponente gilt

\[
\boxed{
\mathfrak m O_i=I_i+qO_i.
}
\tag{2}
\]

**Beweis.** Ist \(a\in\mathfrak m\), so liegt
\(\theta_0(a)\in q\mathcal O\), und

\[
\theta_i(a)
=
(\theta_i(a)-\theta_0(a))+\theta_0(a)
\in I_i+qO_i.
\]

Damit ist \(\mathfrak mO_i\subseteq I_i+qO_i\). Umgekehrt liegt
\(q\cdot1\in\mathfrak m\), also \(qO_i\subseteq\mathfrak mO_i\). Für jedes
\(a\in A\) liegt außerdem
\(a-\theta_0(a)\cdot1\in\mathfrak m\), und seine \(i\)-te Koordinate ist
\(\theta_i(a)-\theta_0(a)\). Also
\(I_i\subseteq\mathfrak mO_i\). Dies beweist (2). \(\square\)

## 3. Der lokale Nakayama-Kopf ist die vollständige Differenzidealfaser

Lokalisieren bei \(S=A\setminus\mathfrak m\). Auf jedem nichtverschwindenden
Quotienten \(O_i/(I_i+qO_i)\) wirkt ein \(s\in S\) nach (1) wie der
Nichtnullskalar \(\theta_0(s)\bmod q\); die Lokalisierung ändert diesen
Quotienten daher nicht. Zusammen mit dem rationalen Faktor folgt

\[
B_{\mathfrak m}/\mathfrak mB_{\mathfrak m}
\cong
k\oplus\bigoplus_{i\in\mathcal I}O_i/(I_i+qO_i)
\tag{3}
\]

als \(k\)-Vektorraum; Komponenten mit \(I_i+qO_i=O_i\) tragen den
Nullsummanden.

Die bereits bewiesene lokale Faserformel

\[
\mu_{A,\mathfrak m}
=
\dim_k(B_{\mathfrak m}/\mathfrak mB_{\mathfrak m})-1
\]

wird mit (3) zur exakten komponentenweisen Identität

\[
\boxed{
\mu_{A,\mathfrak m}
=
\sum_{i\in\mathcal I}
\dim_k O_i/(I_i+qO_i).
}
\tag{4}
\]

Formel (4) zählt nicht nur verschiedene Zweige. Sie enthält automatisch
Restgrade, Ramifikation und jede im speziellen Faserquotienten verbleibende
Länge. Damit ist sie die genaue Schnittstelle, die qualitative
Multiplicity-One-, Gorenstein-, CI- oder \(R=T\)-Aussagen allein nicht
liefern.

## 4. Idealnormmajorante

Sei \(I_i\ne0\). Aus der natürlichen Surjektion

\[
O_i/I_i\twoheadrightarrow O_i/(I_i+qO_i)
\]

folgt

\[
q^{\dim_k O_i/(I_i+qO_i)}
=
\#O_i/(I_i+qO_i)
\le N(I_i).
\]

Daher

\[
\boxed{
\mu_{A,\mathfrak m}\log q
\le
\sum_i\log N(I_i).
}
\tag{5}
\]

Für den vollen block-sicheren HCT-Produktträger verwende pro Orbit ein
einziges Differenzideal \(I_{E,i}\), das alle
\(q\in Q_\tau(E)\) gleichzeitig vermeidet. Primidealzerlegung liefert dann
schärfer

\[
\sum_{q\in Q_\tau(E)}
\dim_{\mathbf F_q}O_i/(I_{E,i}+qO_i)\log q
\le
\log N(I_{E,i}).
\]

Summation über die Vergleichskomponenten gibt

\[
\boxed{
\sum_{q\in Q_\tau(E)}\mu_{E,q}\log q
\le
\sum_i\log N(I_{E,i}).
}
\tag{6}
\]

Damit impliziert das bestehende Differenzidealnorm-Gate

\[
(CID)\qquad
\sum_i\log N(I_{E,i})=o(\log N_E)
\]

nicht nur direkt \(\beta\), sondern bereits das lokalisierte Gate

\[
(LSQG)\qquad
\sum_q\mu_{E,q}\log q=o(\log N_E).
\]

Dies ist eine neue exakte Verbindung zweier bisher getrennt gerankter
Routen. Weder (CID) noch (LSQG) wird dadurch für die tatsächliche Familie
bewiesen.

Gebundene Vorstufen:

- "_proof-notes/K2_LOCALIZED_NAKAYAMA_SQG_GATE_AND_GLOBAL_DEGREE_BYPASS_V1_2026-08-27.md";
- "_proof-notes/K2_HECKE_DIFFERENCE_IDEAL_NORM_GRH_BETA_GATE_V1_2026-08-26.md";
- "_proof-notes/K2_CONGRUENCE_INDEX_QUOTIENT_AND_NORMALIZATION_SPLIT_V1_2026-08-26.md".

## 5. Gegenmodell- und Interfacecheck

Die kanonische Vandermonde-Hypersurface

\[
A_{q,r}
=
\mathbf Z_q[X]\Big/\prod_{j=0}^{r-1}(X-jq)
\]

ist lokal, vollständiger Durchschnitt und Gorenstein. Ihre Normalisierung ist
\(\mathbf Z_q^r\), und der lokale Kopf hat Dimension \(r-1\). In (4) ist
jedes der \(r-1\) nicht-rationalen Differenzideale modulo \(q\) ein
eindimensionaler Summand. Die neue Identität reproduziert daher exakt
\(\mu=r-1\).

Auch die bereits geprüfte diagonale Dreifaserordnung

\[
A=\{(a,b,c)\in\mathbf Z^3:a\equiv b\equiv c\pmod5\}
\subset\mathbf Z^3
\]

hat Smithform \(\operatorname{diag}(1,5,5)\), Rang eins modulo fünf und nach
(4) zwei eindimensionale Quotienten. Dies ist ein Interfacecheck, kein
tatsächliches Hecke-Beispiel.

Die Gegenmodelle zeigen weiterhin: Gorensteinheit, CI,
Tangentialdimension eins oder ein kleiner generischer Trenner beschränken
\(\mu\) nicht. Neu ist nicht das Gegenmodell, sondern die genaue
komponentenweise positive Schnittstelle (4)--(6).

## 6. Verdichteter Primärquellenabgleich

Die geprüften Primärquellen liefern keinen fertigen Satz in Richtung (4)
oder eine familienuniforme rechte Seite in (6).

1. **Iyengar--Khare--Manning.** Ihr Wiles-Defekt
   \[
   \delta_A(M)
   =
   \operatorname{rank}(M)\ell(\Phi_A)-\ell(\Psi_A(M))
   \ge0
   \]
   verbindet Torsion im Kotangentialmodul, ein Kongruenzmodul und Kriterien
   für CI beziehungsweise freie Summanden. Normalisierung, der vollständige
   Faserkopf (4) und eine obere Schranke dafür kommen nicht vor. Das dortige
   Symbol \(\mu\) ist ein Rang und nicht \(\mu_{E,q}\).

2. **Böckle--Khare--Manning.** \(R=T\) kann in ihren
   Gewicht-2-Shimurakurven-Settings auch bei nicht-CI- und
   nicht-Gorenstein-Heckealgebren gelten; der Wiles-Defekt an einer
   ausgewählten Augmentation zerfällt in lokale Defekte. Das kontrolliert
   weder den generischen Rang noch alle Normalisierungskomponenten in (4).

3. **Kilford--Wiese.** "Multiplizität" bezeichnet das Auftreten einer
   residualen Galoisdarstellung in Kohomologie beziehungsweise einer
   Jakobischen Varietät und liegt zudem in einem anderen
   Primgewicht-/Restcharakteristikregime. Dies ist keine Schranke für
   charakteristisch-nullige Zweige.

4. **Tilouine--Urban.** Die arithmetische Interpretation einer ausgewählten
   Kongruenzzahl bei quadratischer Basisänderung kontrolliert
   Kongruenztiefe an einer Augmentation, nicht die vollständige
   komponentenweise Summe (4).

5. **Agashe.** Der Index des Koeffizientenrings einer einzelnen Eigenform in
   seiner Normalisierung erkennt Kongruenzen mit Konjugierten desselben
   Orbits. Zusätzliche Heckeorbits und die gesamte Frey-lokale Faser werden
   nicht erfasst; eine familienuniforme Obergrenze folgt nicht.

Primärquellen:

- https://arxiv.org/html/2206.08212
- https://arxiv.org/abs/1910.08507
- https://arxiv.org/abs/2108.09729
- https://arxiv.org/abs/math/0612317
- https://arxiv.org/abs/1811.11166
- https://arxiv.org/abs/2602.02954

Der stärkste noch denkbare Kongruenzmodulanschluss wäre ein zusätzlicher
Satz, der unter präzisen reduzierten, endlich-flachen und gegebenenfalls
Gorenstein-Hypothesen die vollständige linke Seite von (4) durch die Länge
eines ausgewählten Kongruenzmoduls nach oben beschränkt. Ein solcher Satz
wurde nicht gefunden. Das ist eine Literatur-Lücke, kein
Nichtexistenzbeweis.

## 7. Neu gerankte Route und Stopkriterien

1. **Komponentenweise Differenzidealfaser.** Primär ist nun die exakte
   Identität (4). Gesucht wird eine familienuniforme Kontrolle der gesamten
   Quotientensumme oder, stärker, der Normmasse in (6).
2. **Hecke-spezifische Kongruenzmodulbrücke.** Nur weiterverfolgen, wenn eine
   explizite Ungleichung vom vollständigen Normalisierungsfaserkopf zu einem
   Kongruenzmodul in der richtigen oberen Richtung bewiesen wird.
3. **Bedingte globale Route.** Rankin--Selberg-GRH plus bestehende
   Differenzidealnormhülle und
   \(r_Q\log(3+\log N_E)=o(\log N_E)\) bleibt ein starker bedingter
   LSQG-/\(\beta\)-Weg.
4. **q=3863.** Nur einzelner Rechenanker; ohne Cache, Provenienz, Replay und
   Stage-4-PASS kein Datenpunkt und selbst danach kein Familienupgrade.
5. **Strukturhintergrund.** \(R=T\), Wiles-Defekt, Multiplicity One,
   Gorenstein und CI sind keine eigenständigen \(\mu\)-Routen.

Ein Literaturkandidat wird sofort gestoppt, wenn

- "multiplicity" nur Kohomologie-/Galoisdarstellungs-Multiplizität bedeutet;
- die Konklusion nur \(R=T\), Freeness, CI oder Gorensteinheit ist;
- nur ein ausgewähltes Kongruenzideal vorkommt, aber keine obere Ungleichung
  für die vollständige Summe (4);
- das Regime Gewicht \(q\), \(q\mid N\), ordinary/Hida, Eisenstein oder ein
  abweichender Lokaltyp ist und keine explizite Spezialisierung auf den
  fixierten Gewicht-2-HCT-Vertrag vorliegt;
- nur eine feste Form oder ein festes \(q\) kontrolliert wird;
- die gewonnene obere Schranke nicht sublogarithmisch über \(q\) aggregiert.

## 8. Buchung

Gebucht werden:

- die exakte Idealerweiterung (2);
- die komponentenweise Nakayama-Kopfidentität (4);
- die lokalen und globalen Idealnormmajoranten (5)--(6);
- der Schluss \((CID)\Rightarrow(LSQG)\Rightarrow\beta\);
- die präzisierten Literatur-Stopkriterien und die neue Rangfolge.

Nicht gebucht werden (CID), LSQG, eine familienuniforme
Kongruenzmodulschranke, ein q=3863-Datenpunkt, unbedingtes \(\beta\),
\(\alpha\) oder abc.
