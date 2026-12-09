# K2 — Differenzideal-Quotient und Normalisierungsindex-Zerlegung

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS [P12, 2026-09-06]:** 1 neue kommentierte Nachträge (K-521), Stufe PRÄZISIERT; frühere Hinweise bleiben historisch erhalten.

**Datum:** 2026-08-26 07:04 CEST
**Status:** Abstraktes Quotientenlemma BEWIESEN; Anwendung auf die ausgewählte Hecke-Order konditional präzisiert; familienuniformes Wachstum OFFEN.
**Claim-Grenze:** Kein Beweis von `(CID)`, `(NCI)`, β, α oder abc. Kein Paper-Build, Upload, Release oder Registerbooking.

## 1. Ziel

Die vorherige Route reduziert die Zweigmasse auf das direkte Idealnorm-Gate

\[
(CID)\qquad \sum_{[g]\in\mathcal G_E}\log N_{K_g/\mathbb Q}(I_{g,Q})
=o(\log N_E).
\]

Offen waren insbesondere die richtige Indexrichtung und die Frage, welcher globale Hecke-Index diese Summe von oben kontrolliert. Das folgende elementare Quotientenlemma beantwortet genau diese Richtungsfrage.

## 2. Differenzideal-Quotientenlemma

Sei \(\mathcal G\) endlich. Für jedes \(g\in\mathcal G\) seien \(K_g\) ein Zahlkörper und \(\mathcal O_g\) sein Ganzheitsring. Setze

\[
B=\mathbb Z\times\prod_{g\in\mathcal G}\mathcal O_g.
\]

Sei \(A\subset B\) ein Unterring mit Eins, der als \(\mathbb Z\)-Modul vollen Rang besitzt. Bezeichne die Koordinatenabbildungen mit
\(\theta_0:A\to\mathbb Z\) und \(\theta_g:A\to\mathcal O_g\). Für jedes \(g\) definiere das erweiterte Koordinatendifferenzideal

\[
I_g=(\theta_g(a)-\theta_0(a):a\in A)\,\mathcal O_g.
\]

Hier wird \(\theta_0(a)\) über \(\mathbb Z\hookrightarrow\mathcal O_g\) aufgefasst.

**Satz.** Die Abbildung

\[
\Phi:B\longrightarrow\bigoplus_{g\in\mathcal G}\mathcal O_g/I_g,\qquad
\Phi\bigl(x,(y_g)_g\bigr)=(y_g-x\bmod I_g)_g
\]

ist surjektiv, und \(A\subseteq\ker\Phi\). Daher existiert die exakte Folge endlicher abelscher Gruppen

\[
0\longrightarrow\ker\Phi/A\longrightarrow B/A
\longrightarrow\bigoplus_g\mathcal O_g/I_g\longrightarrow0.
\]

Insbesondere gilt exakt

\[
[B:A]=[\ker\Phi:A]\prod_g N(I_g),
\]

also

\[
\prod_gN(I_g)\mid[B:A],
\qquad
\sum_g\log N(I_g)\leq\log[B:A].
\tag{1}
\]

Gleichheit in (1) gilt genau dann, wenn \(A=\ker\Phi\), also wenn \(A\) bereits das simultane Faserprodukt ist, das ausschließlich durch die Differenzideale beschrieben wird.

**Beweis.** Für ein beliebiges Restklassentupel \((\bar c_g)_g\) wähle Hebungen \(c_g\in\mathcal O_g\). Dann ist \(\Phi(0,(c_g)_g)=(\bar c_g)_g\); somit ist \(\Phi\) surjektiv. Für \(a\in A\) liegt jede Differenz \(\theta_g(a)-\theta_0(a)\) definitionsgemäß in \(I_g\), also \(A\subseteq\ker\Phi\). Die Abbildung faktorisiert deshalb über \(B/A\); ihr Kern ist \(\ker\Phi/A\). Die Indexformel folgt durch Kardinalitäten. Es wird weder Prinzipalität noch eine lokale Gorenstein- oder Multiplizität-eins-Annahme benötigt. ∎

## 3. Hecke-Spezialisierung

Fixiere das Familienglied \(E\), die zu vermeidende Primmenge \(Q\) und die tatsächlich ausgewählten Ausnahmeorbits \(\mathcal G_E\). Definiere \(\mathbb T_{\mathbb Z}^{(Q)}\) als die von Eins und den verwendeten guten Operatoren \(T_p\), \(p\nmid N_EQ\), erzeugte kommutative Hecke-Algebra. Sei \(A_{E,Q}\) ihr Bild unter dem rationalen Frey-Eigencharakter und den Eigencharakteren der ausgewählten Ausnahmeorbits:

\[
A_{E,Q}\subseteq B_{E,Q}
=\mathbb Z\times\prod_{[g]\in\mathcal G_E}\mathcal O_g.
\]

Für die Anwendung ist als Strukturhypothese explizit zu prüfen, dass der ausgewählte rationale Quotient über \(\mathbb Q\) das volle Produkt der verschiedenen Eigenkomponenten ist. Dann ist \(A_{E,Q}\) eine Order vollen Ranges in \(B_{E,Q}\).

Da \(A_{E,Q}\) gerade vom Bild der \(T_p\) erzeugt wird, ist das im Lemma definierte Ideal gleich

\[
I_{g,Q}
=(a_p(g)-a_p(f_E):p\nmid N_EQ)\mathcal O_g.
\tag{2}
\]

Die nichttriviale Richtung in (2) folgt aus der Teleskopidentität für Polynome: Die Differenz zweier Auswertungen jedes ganzzahligen Polynoms in den Koordinaten liegt im Ideal der Differenzen seiner Erzeuger. Die umgekehrte Inklusion ist tautologisch, weil jede Erzeugerdifferenz selbst von einem \(T_p\) stammt.

Damit liefert (1) unmittelbar

\[
\sum_{[g]\in\mathcal G_E}\log N(I_{g,Q})
\leq \log[B_{E,Q}:A_{E,Q}].
\tag{3}
\]

Folglich ist das neue familienuniforme Gate

\[
(NCI)\qquad
\log[B_{E,Q}:A_{E,Q}]=o(\log N_E)
\tag{4}
\]

hinreichend für \((CID)\). Zusammen mit der bereits bewiesenen Idealnorm-Massenreduktion würde \((NCI)\) daher β schließen. Aussage (3) beweist jedoch weder (4) noch irgendeine asymptotische Indexschranke.

## 4. Exakte Zerlegung der offenen Indexlast

Setze

\[
R_g=\theta_g(A_{E,Q})\subseteq\mathcal O_g,\qquad
B^0_{E,Q}=\mathbb Z\times\prod_gR_g.
\]

Dann gilt \(A_{E,Q}\subseteq B^0_{E,Q}\subseteq B_{E,Q}\), und die Indexmultiplikativität ergibt

\[
\log[B_{E,Q}:A_{E,Q}]
=
\sum_g\log[\mathcal O_g:R_g]
+\log[B^0_{E,Q}:A_{E,Q}].
\tag{5}
\]

Der erste Summand misst die Nichtmaximalität der einzelnen Koeffizientenordnungen innerhalb eines Galoisorbits. Der zweite Summand misst die verbleibende Verklebung verschiedener Orbitkomponenten, einschließlich der Verklebung mit dem rationalen Frey-Faktor. Damit zerfällt die hinreichende Restpflicht in zwei getrennte familienuniforme Gates:

\[
\sum_g\log[\mathcal O_g:R_g]=o(\log N_E),
\qquad
\log[B^0_{E,Q}:A_{E,Q}]=o(\log N_E).
\tag{6}
\]

Für die Spurdiscriminante der semisimplen \(\mathbb Q\)-Algebra gilt außerdem

\[
\operatorname{disc}(A_{E,Q})
=[B_{E,Q}:A_{E,Q}]^2\operatorname{disc}(B_{E,Q}),
\]

und wegen
\(\operatorname{disc}(B_{E,Q})=\prod_g\operatorname{disc}(\mathcal O_g)\)

\[
\log[B_{E,Q}:A_{E,Q}]
=\frac12\left(
\log|\operatorname{disc}(A_{E,Q})|
-\sum_g\log|\operatorname{disc}(\mathcal O_g)|
\right).
\tag{7}
\]

Dies ist eine exakte Umparametrisierung des offenen Gates, keine Discriminantenschranke.

## 5. Quellenabgleich und Richtungsgrenze

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-521**
> Quellenreichweite: Agashes Fourierorder wird von allen Fourierkoeffizienten
> erzeugt. Ihre Gleichsetzung mit der hier verwendeten Away-Order braucht
> den eigenen Erzeugungsvertrag aus §§2–3. Der elementare Quotienten- und
> Indexbeweis bleibt davon unabhängig gültig; keine neue arithmetische
> Familiengrößenschranke wird aus der Quellenattribution gewonnen.
> **Beleg:** [P12-Detailreview](../../../../.RH/ROUTENINVENTUR_P12_DETAILREVIEW_2026-09-06.md).


Agashe identifiziert für eine einzelne Eigenform den Bildring der Hecke-Algebra mit der von ihren Fourierkoeffizienten erzeugten Order \(R_g\), deren Normalisierung \(\mathcal O_g\) ist. Er zeigt außerdem, dass der Einzelindex \([\mathcal O_g:R_g]\) einen Quotienten des globalen Normalisierungsdefekts bildet, und trennt in seiner Discriminantenzerlegung Kongruenzen mit Konjugierten von Kongruenzen zwischen nicht konjugierten Eigenformen. Das stützt die Interpretation der beiden Terme in (5), liefert aber keine familienuniforme obere Schranke und beweist (CID) nicht.

Berger–Klosin–Kramer zeigen im nichtprinzipalen Fall für den gesamten lokalen Kongruenztiefenwert \(S\) die Richtung
\(S\geq v_p(\#\mathbb T/J)\); bei prinzipalem \(J\) gilt Gleichheit. Diese Richtung allein ist keine obere Schranke für unsere Idealnormmasse. Das elementare Quotientenlemma vermeidet diese Fehlanwendung, indem es die Differenzidealquotienten als echten Quotienten von \(B/A\) realisiert.

## 6. Schärfe am bestehenden Faserproduktmodell

Im Modell
\(A_k=\mathbb Z\times_{\mathbb F_5}\mathcal O_{K_k}\),
wobei die Verklebung an einer gewählten Primstelle \(\lambda\mid5\) erfolgt, ist
\(B_k=\mathbb Z\times\mathcal O_{K_k}\),
\(I=\lambda\) und \(A_k=\ker\Phi\). Daher gilt scharf

\[
[B_k:A_k]=N(\lambda)=5.
\]

Das Modell belegt erneut keine modulare Realisierung, zeigt aber, dass die Indexrichtung und der mögliche Gleichheitsfall optimal sind.

## 7. Verbleibende Forschungsaufgaben

1. Für die tatsächliche ausgewählte HCT-Hecke-Komponente den Vollrang-Produktquotienten einschließlich alter Formen, Lokalisierungen und der exakt verwendeten Away-Operatoren sauber verifizieren.
2. Die Summe der Einzeldefekte \(\sum_g\log[\mathcal O_g:R_g]\) familienuniform kontrollieren; Agashes Selbstkonjugierten-Kongruenzen geben dafür Struktur, aber noch keine Größenabschätzung.
3. Den komponentenübergreifenden Verklebungsindex \([B^0_{E,Q}:A_{E,Q}]\) familienuniform kontrollieren; hier sitzen insbesondere Frey-gegen-Ausnahmeorbit-Kongruenzen.
4. Alternativ die rechte Seite von (7) direkt als \(o(\log N_E)\) abschätzen.
5. Erst nach einem solchen Nachweis darf \((NCI)\Rightarrow(CID)\Rightarrow\beta\) als geschlossene Route gebucht werden.

## Quellen

- Amod Agashe, *The index of a certain quotient of the Hecke algebra in its normalization*, arXiv:2602.02954v1 (2026), https://arxiv.org/abs/2602.02954.
- Tobias Berger, Krzysztof Klosin, Kenneth Kramer, *On higher congruences between automorphic forms*, arXiv:1302.2381v1 (2013), https://arxiv.org/abs/1302.2381.
- Interne Vorstufen:
  `K2_HECKE_DIFFERENCE_IDEAL_NORM_GRH_BETA_GATE_V1_2026-08-26.md` und
  `K2_H1_H4_LOCAL_BRANCH_GLOBAL_DEGREE_INDEPENDENCE_BARRIER_V1_2026-08-26.md`.
