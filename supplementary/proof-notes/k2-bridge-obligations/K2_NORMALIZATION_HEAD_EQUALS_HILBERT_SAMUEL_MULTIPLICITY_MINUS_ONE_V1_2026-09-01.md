# Normalisierungskopf gleich Hilbert--Samuel-Multiplizität minus eins

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

Stand: 2026-09-01 01:14 CEST
Status: exakte lokale Identität; LSQG als gewichtetes Hilbert--Samuel-Gate umformuliert; Familienabschätzung offen
Claim-Grenze: kein LSQG-, \(\beta\)-, \(\alpha\)- oder abc-Beweis

## 1. Lokaler Satz

Sei \((A,\mathfrak m,k)\) ein eindimensionaler reduzierter
noetherscher lokaler Ring. Seine Normalisierung \(B\) im totalen
Quotientenring sei endlich über \(A\). Schreibe die maximalen Ideale von
\(B\) über \(\mathfrak m\) als
\(\mathfrak n_1,\ldots,\mathfrak n_r\).
Dann ist \(B_{\mathfrak n_i}\) ein diskreter Bewertungsring und es gibt
eindeutige Zahlen \(a_i\geq1\) mit

\[
\mathfrak mB_{\mathfrak n_i}
=
\mathfrak n_i^{a_i}B_{\mathfrak n_i}.
\]

Setze \(f_i=[\kappa(\mathfrak n_i):k]\). Dann gilt

\[
\boxed{
e_{\mathfrak m}(A)
=
\sum_{i=1}^r a_if_i
=
\dim_k(B/\mathfrak mB).
}
\tag{1}
\]

Hier ist \(e_{\mathfrak m}(A)\) die Hilbert--Samuel-Multiplizität der
maximalen Idealfiltration.

## 2. Beweis

Da \(A\) reduziert und eindimensional ist, ist an jedem minimalen Primideal
\(\mathfrak p\) die Lokalisierung \(A_{\mathfrak p}\) ein Körper.
Die Normalisierung ändert diese generischen Fasern nicht:

\[
B_{\mathfrak p}=A_{\mathfrak p}.
\]

Die Assoziativitätsformel für Hilbert--Samuel-Multiplizitäten liefert daher
für die beiden endlichen \(A\)-Moduln \(A\) und \(B\) dieselben generischen
Längen und somit

\[
e_{\mathfrak m}(A)=e_{\mathfrak m}(B).
\tag{2}
\]

Äquivalent kann man
\(0\to A\to B\to B/A\to0\) benutzen: Wegen der endlichen
Normalisierung ist \(B/A\) endlich; nach generischer Gleichheit wird es nur
am abgeschlossenen Punkt getragen und hat daher endliche Länge. Sein
eindimensionaler Multiplizitätsbeitrag ist null.

Im semilokalen normalen eindimensionalen Ring \(B\) faktorisiert

\[
\mathfrak mB=\prod_i\mathfrak n_i^{a_i}.
\]

Für jedes \(n\geq1\) geben Chinesischer Restsatz und die
DVR-Filtrationen

\[
\operatorname{length}_A(B/\mathfrak m^nB)
=
n\sum_i a_if_i.
\tag{3}
\]

Der lineare Leitkoeffizient in (3) ist
\(e_{\mathfrak m}(B)\). Für \(n=1\) wird derselbe Ausdruck zur
\(k\)-Dimension von \(B/\mathfrak mB\). Mit (2) folgt (1). \(\square\)

Die Endlichkeit der Normalisierung ist im gebundenen HCT-Rahmen keine
Zusatzvermutung: Die Frey-lokale Hecke-Order ist endlich über
\(\mathbf Z_q\) und vollständig. Ist sie reduziert, ist sie analytisch
unverzweigt; die Normalisierung im totalen Quotientenring ist dann endlich.

Primärquellen für die verwendeten Standardbausteine:

- Stacks Project, Lemma 10.162.10(4), endliche Normalisierung bei
  analytischer Unverzweigtheit:
  https://stacks.math.columbia.edu/tag/032Y
- Stacks Project, Lemma 43.15.3, Assoziativitätsformel:
  https://stacks.math.columbia.edu/tag/0AZX
- Stacks Project, Lemma 42.3.1, eindimensionale
  Multiplizitätszerlegung:
  https://stacks.math.columbia.edu/tag/0EAA
- Stacks Project, Lemma 15.108.7, Äste über der Normalisierung:
  https://stacks.math.columbia.edu/tag/0C37

## 3. Anwendung auf den Frey-lokalen Vollfaserkopf

Für die gebundene lokale Away-Hecke-Order setze

\[
A_{E,q}:=(A_E)_{\mathfrak m_{E,q}},\qquad
B_{E,q}:=(B_E)_{\mathfrak m_{E,q}}.
\]

Die bereits bewiesene Nakayama-Kopfidentität lautet

\[
\mu_{E,q}
=
\dim_{\mathbf F_q}
(B_{E,q}/\mathfrak m_{E,q}B_{E,q})-1.
\tag{4}
\]

Unter den in Abschnitt 1 genannten und im HCT-Vertrag vorhandenen
Endlichkeits-, Reduziertheits- und Eindimensionalitätshypothesen wird (4)
mit (1) zu

\[
\boxed{
\mu_{E,q}
=
e_{\mathfrak m_{E,q}}(A_{E,q})-1.
}
\tag{5}
\]

Die abgezogene Eins ist genau die rationale Frey-Komponente. Ramifikation,
Restgrade, Zweigzahl und Kongruenztiefe der maximalen Idealfiltration sind
in der Hilbert--Samuel-Multiplizität gemeinsam enthalten.

Damit ist das lokale SQG-Gate exakt äquivalent zu

\[
\boxed{
\sum_q
\bigl(e_{\mathfrak m_{E,q}}(A_{E,q})-1\bigr)\log q
=o(\log N_E).
}
\tag{HSM-LSQG}
\]

Dies ist keine Abschätzung, sondern eine Änderung des Zielinterfaces.

## 4. Gegenmodell-Regression

Die Identität reproduziert die vorhandenen scharfen Modelle.

1. Für die lokale Vandermonde-Hypersurface
   \[
   A_{q,r}=\mathbf Z_q[X]/\prod_{j=0}^{r-1}(X-jq)
   \]
   ist die Normalisierung \(\mathbf Z_q^r\). Es gilt
   \(e_{\mathfrak m}(A_{q,r})=r\) und daher
   \(\mu=r-1\).
2. Für die ebene Spitze
   \(k[[t^2,t^3]]\subset k[[t]]\) gilt
   \(\mathfrak mB=(t^2)\), also \(e=2\) und
   \(\dim_k(B/\mathfrak mB)=2\).
3. Für den Knoten \(k[[x,y]]/(xy)\) mit Normalisierung
   \(k[[x]]\times k[[y]]\) sind beide Seiten von (1) gleich zwei.

Diese Beispiele sind Interfacechecks. Sie ersetzen nicht den allgemeinen
Beweis und sind keine tatsächlichen HCT-Familienwerte.

## 5. Primärquellenabgleich: erstmals richtiger Anschluss, noch kein Transfer

Die neue Schnittstelle macht Hilbert--Samuel- und
Breuil--Mézard-Sätze sachlich relevant. Sie liefert aber noch keinen
familienuniformen HCT-Schluss.

Caraiani--Emerton--Gee--Savitt beweisen für potentiell
Barsotti--Tate-Deformationsringe unter den dortigen Hypothesen generische
Reduziertheit der Spezialfaser (Theorem 1.3), beschreiben Komponenten durch
Serre-Gewichte (Theorem 1.4) und geben die geometrische
Breuil--Mézard-Zykelformel (Theorem 1.5). Das betrifft feste lokale
Deformationsringe und ihre Spezialfaserzyklen, nicht automatisch die
vollständige globale charakteristisch-nullige Normalisierungsfaser der
Frey-lokalen Hecke-Order:

https://arxiv.org/html/2207.05235

Manning beweist in einem stark spezialisierten kompakten-\(U(4)\)-Setting

\[
\dim_{\mathbf F}M(K)/\mathfrak mM(K)=2^a
\]

und \(R=T\) (Theorem 1.1). Das ist eine Kohomologiemultiplizität in einem
anderen globalen Regime. Ohne einen typengleichen HCT-Vergleich ist sie
weder \(e_{\mathfrak m}(A_{E,q})\) noch eine obere gewichtete
Familienhülle:

https://arxiv.org/html/2410.08795v1

Die Arbeiten zu normalen oder integralen festen lokalen
Deformationsringen können Reduziertheit und Äste kontrollieren, identifizieren
aber ebenfalls nicht ohne neuen global-lokalen Vergleich die HCT-Order
\(A_{E,q}\).

## 6. Neues scharfes Gate

Ein verwertbarer Breuil--Mézard-Anschluss muss jetzt vier getrennte Pflichten
schließen:

1. **HCT-Typisierung:** Die Frey-lokale Gewicht-2-Hecke-Order und ein
   potentiell Barsotti--Tate-Deformationsproblem haben exakt denselben
   lokalen Typ und dieselbe Restdarstellung.
2. **Ringtransfer:** Ein \(R=T\)- oder Parameter-Cut-Satz identifiziert die
   relevante eindimensionale lokale Hecke-Order so, dass ihre
   Hilbert--Samuel-Multiplizität wirklich übertragen wird.
3. **Lokale Obergrenze:** Die Breuil--Mézard-Zykelkoeffizienten geben eine
   gerichtete obere Schranke für
   \(e_{\mathfrak m_{E,q}}(A_{E,q})-1\), nicht nur eine Komponentenliste
   oder Kohomologiedimension in ungeeigneter Richtung.
4. **Gewichtete Familie:** Diese lokalen Schranken summieren sich als
   \(o(\log N_E)\).

Ohne alle vier Gates ist kein LSQG gebucht.

## 7. Reranking

1. **Rang 1: HSM-LSQG.** Suche einen HCT-spezifischen
   \(R=T\)-/Parameter-Transfer zur Breuil--Mézard-Multiplizität und eine
   gewichtete Familienabschätzung.
2. **Rang 2: direkte Differenzmodul-/Schichtenradikalabschätzung.** Sie
   bleibt gleichwertig, aber die neue Multiplizitätsform ist
   literaturzugänglicher.
3. **Rang 3: bedingtes principiales
   BKK-Vollfaser-Kongruenztiefenlemma.** Seine vier alten Gates bleiben
   offen.
4. **Rang 4: Rankin--Selberg-GRH plus Orbitgrad** als separater bedingter
   Fallback.
5. **Ausgeschieden:** bloßer generischer Modulrang,
   Einzelaugmentation, fixed-rank-Erweiterung, reine Regularität oder
   Komponentenanzahl ohne Multiplizitätstransfer.

Die Prime-Wahl dieser Iteration ist Rang 1. Es wird nicht behauptet, dass
ein passender \(R=T\)- oder Breuil--Mézard-Familiensatz bereits existiert.

## 8. Buchung

Gebucht werden:

- die allgemeine Identität (1);
- die HCT-Spezialisierung (5);
- die äquivalente Formulierung (HSM-LSQG);
- die vier präzisen Transfergates;
- die neue Rangfolge.

Nicht gebucht werden ein HCT-\(R=T\)-Satz, eine
Breuil--Mézard-Obergrenze für die ganze Familie, HSM-LSQG, \(\beta\),
\(\alpha\), K2 oder abc.
