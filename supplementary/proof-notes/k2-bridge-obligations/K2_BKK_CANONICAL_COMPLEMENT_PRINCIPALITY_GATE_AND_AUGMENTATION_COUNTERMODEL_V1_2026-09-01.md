# K2/abc: kanonisches Komplementideal, Prinzipalitätsgate und Augmentations-Gegenmodell V1

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-09-01
**Status:** Bedingte Vollfaserroute geschärft; Ein-Augmentationsroute widerlegt
**Claim-Grenze:** Kein LSQG-, β-, abc-, q3863- oder Familienclaim
**Marker:** FORSCHER-HMG-NUMERATOR-ABC-BKK-SKILLROUTE-20260901T0530CEST

## 1. Ergebnis

Die gesuchte obere Schranke für den Normalisierungskopf kann sicher mit
der **vollen Differenzfaser** verglichen werden. Eine einzelne
Augmentations-Kongruenzlänge kontrolliert den Kopf dagegen nicht universell.
Der kleinste nächste Test ist deshalb die minimale Generatorzahl des
kanonischen Komplementideals im konkreten Frey-Block.

## 2. Sichere Vollfaserrelation

Sei \(A\) im stehenden endlich-flachen, residual-diagonalen Setup eine
eindimensionale reduzierte lokale Hecke-Ordnung mit endlicher
Normalisierung \(B\), maximalem Ideal \(\mathfrak m\) und Restkörper \(k\).
Unter der in diesem Setup injektiven Diagonalabbildung gilt

\[
\mu
=\dim_k(B/\mathfrak mB)-1
=\dim_k((B/A)/\mathfrak m(B/A))
=e_{\mathfrak m}(A)-1.
\]

Werden alle Zweigdifferenzen durch Ideale \(I_i\) erfasst und ist

\[
C=\bigoplus_i\mathcal O_i/I_i
\]

die volle Differenzfaser, dann folgt sicher

\[
\mu=\dim_k(C/\mathfrak q C)
\le \operatorname{length}_{\mathbb Z_q}(C),
\]

mit den jeweils nötigen Restgrad- und Verzweigungsfaktoren beim
Koeffizientenabstieg. Diese Aussage betrifft die volle Faser, nicht
automatisch das Kongruenzmodul einer ausgezeichneten Augmentation.

## 3. Bedingter BKK-Unterweg

Nach einer kontrollierten gemeinsamen Koeffizientenerweiterung sei die volle
reduzierte lokale Away-Hecke-Ordnung

\[
T_0\subseteq\mathcal O^{1+r},
\]

\(\pi_{\mathrm{Frey}}:T_0\to\mathcal O\) die Frey-Augmentation und \(T\)
die Projektion auf die übrigen Zweige. Das kanonische Komplementideal ist

\[
J_{\mathrm{can}}
=\operatorname{pr}\!\left(
  \operatorname{Ann}_{T_0}(\ker\pi_{\mathrm{Frey}})
  \right)\subseteq T.
\]

Die Literaturroute wird nur unter allen folgenden, noch offenen
Schnittstellen verwendet:

1. \(T_0\) ist wirklich die vollständige lokalisierte reduzierte
   Away-Hecke-Ordnung des Zielblocks.
2. Die Zweigprojektionen von \(J_{\mathrm{can}}\) stimmen mit den
   tatsächlichen Differenzidealen \(I_i\) überein.
3. Restkörper- und Verzweigungsfaktoren steigen korrekt ab.
4. \(J_{\mathrm{can}}\) ist als Ideal der lokalen Komplementordnung
   prinzipal.

Unter diesen Bedingungen verbindet die Prinzipalitätsgleichheit aus
Böckle–Khare–Manning die gesamte Kongruenztiefe mit der Länge des
kanonischen Kongruenzmoduls und öffnet den Kandidaten

\[
\mu\le\sum_i\operatorname{length}(\mathcal O_i/I_i)
     =\operatorname{length}(T/J_{\mathrm{can}}).
\]

Ohne Prinzipalität liefert das allgemeine Resultat nur eine Ungleichung in
der für den gewünschten Upper Bound unbrauchbaren Richtung.

Primärquelle: Böckle–Khare–Manning, Wiles defect for Hecke algebras that
are not complete intersections, insbesondere Proposition 2.3:
https://arxiv.org/html/1302.2381

## 4. Gegenmodell für eine einzelne Augmentation

Für einen DVR \(\mathcal O\) mit Uniformisierer \(\varpi\) setze

\[
A_b=\{(a_0,\ldots,a_{b-1})\in\mathcal O^b:
      a_i\equiv a_0\pmod{\varpi}\}.
\]

Dann ist \(B=\mathcal O^b\) die Normalisierung und

\[
B/A_b\cong(\mathcal O/\varpi)^{b-1},\qquad
\mu=b-1,\qquad e(A_b)=b.
\]

Das Kongruenzmodul der ersten, als Frey-Zweig ausgezeichneten Augmentation
hat Länge \(1\). Nach Entfernung dieses Zweigs ist die lokale
Komplementordnung \(T=A_{b-1}\), und darin ist

\[
J_{\mathrm{can}}=\varpi\mathcal O^{b-1}.
\]

Als Ideal von \(T\) benötigt es \(b-1\) Generatoren und ist für \(b\ge3\)
nicht prinzipal. Der unabhängige endliche Test für \(q=5\) und
\(b=2,\ldots,7\) ergab \(\mu=1,\ldots,6\), stets
\(\operatorname{length}\Psi_\lambda=1\), und minimale Generatorzahlen
\(1,\ldots,6\).

Damit sind universelle Behauptungen der Form

\[
\mu\le\operatorname{length}\Psi_\lambda
\]

sowie die prinzipalitätsfreie Variante mit nur einem Augmentationsmodul
widerlegt. Widerlegt ist genau dieser breite Unterweg, nicht die
Vollfaserroute und nicht das abc-Ziel.

## 5. Weitere Literatur-Schnittstellen

Gee–Kisin liefern Hilbert–Samuel-Multiplizitätsformeln für lokale
Deformationsringe, aber nicht ohne zusätzliche Transferdaten die konkrete
Away-Hecke-Ordnung: https://arxiv.org/html/1208.3179

Weitere geprüfte Primärschnittstellen zu Multiplizität und Wiles-Defekt sind:

- Hu–Wang: https://arxiv.org/abs/1608.07992
- Böckle–Khare–Manning: https://arxiv.org/abs/1910.08507
- Manning, Multiplizität \(2^k\): https://arxiv.org/abs/1902.06878
- Agashe (2026): https://arxiv.org/abs/2602.02954

Sie ersetzen nicht die offenen Identifikationen von Away-Block,
Zweigvollständigkeit, Typreinheit, Anfangsformen oder Komplementideal. Die
einmalige Literatur-/Datenbank-/Ideen-Loosening-Runde ist als begonnen und
verbraucht gebucht; ein unveränderter Suchlauf wird nicht wiederholt.

## 6. Reranking

1. **FULL-FIBER/BKK — Rang 1.** Vollfaser-/Hilbert–Samuel-Route mit
   explizitem Prinzipalitätsgate für \(J_{\mathrm{can}}\).
2. **BM/TW — Rang 2.** Nur bei belegter Away-Surjektion, Typreinheit und
   einem h.s.o.p.-Nachweis der Anfangsformen.
3. **q3863-EINZELANKER — Rang 3, BLOCKED_INPUT.** Kein Live-Acceptance,
   keine Familienhochstufung; nicht widerlegt.
4. **GRH + Idealnorm/Orbitgrad — Rang 4.**
5. **α-Skalenbrücke — Rang 5 und getrennt zu behandeln.**

Der breite Wiles-/Ein-Augmentationsweg erhält COUNTEREXAMPLE_TARGET und wird
nicht erneut als allgemeiner Beweisweg geführt.

## 7. Nächstes minimales Gate

Konstruiere im konkreten Frey-Block

\[
J_{\mathrm{can}}
=\operatorname{pr}\operatorname{Ann}_{T_0}
  (\ker\pi_{\mathrm{Frey}})
\]

und berechne

\[
g=\dim_k J_{\mathrm{can}}/\mathfrak m_TJ_{\mathrm{can}}.
\]

- **\(g=1\):** Prinzipalität ist per Nakayama im konkreten lokalen Block
  geöffnet; anschließend die übrigen BKK-Schnittstellen einzeln prüfen.
- **\(g>1\):** Dieser BKK-Unterweg ist für den Block widerlegt; sofort zum
  getypten BM/TW-Fallback springen.
- **Fehlende Blockdaten oder Live-Akzeptanz:** BLOCKED_INPUT, nicht
  Widerlegung; kein Auto-Retry ohne unabhängige neue Evidenz.

Unbewiesen bleiben insbesondere Zweigvollständigkeit, Koeffizientenabstieg,
\(J_i=I_i\), die cohomologische Vergleichsabbildung und der BM/TW-Transfer.
Die globale abc-Forschungsaufgabe bleibt offen.
