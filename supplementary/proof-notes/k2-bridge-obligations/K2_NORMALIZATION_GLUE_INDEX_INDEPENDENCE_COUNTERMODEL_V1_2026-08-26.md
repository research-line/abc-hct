# K2 — Normalisierungsindex: reine Verklebung mit beliebiger Tiefe

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-26
**Status:** Abstrakte Unabhängigkeitsbarriere für NCI BEWIESEN; tatsächliche Hecke-Indexschranke offen.
**Claim-Grenze:** Das Modell ist eine elementare Ordnungsfamilie, keine Hecke-Algebra tatsächlich existierender Neuformen. Es widerlegt weder eine zusätzliche modulare Indexschranke noch β, α oder abc.

## 1. Ausgangsfrage

Für den ausgewählten Away-Hecke-Quotienten ist inzwischen bewiesen, dass sein integrales Bild \(A_{E,Q}\) eine Order vollen Ranges in
\[
B_{E,Q}=\mathbb Z\times\prod_g\mathcal O_g
\]
ist. Außerdem gilt
\[
\sum_g\log N(I_{g,Q})\leq\log[B_{E,Q}:A_{E,Q}],
\]
sodass die familienuniforme Bedingung
\[
(NCI)\qquad \log[B_{E,Q}:A_{E,Q}]=o(\log N_E)
\]
für das direkte Idealnorm-Gate hinreichend wäre.

Die folgende Familie prüft, ob der bisherige qualitative Strukturvertrag bereits NCI erzwingt. Das Ergebnis ist negativ: Selbst bei festem rationalem generischem Produkt, maximalen Einzelprojektionen, zwei lokalen Zweigen und Restgrad eins kann der gesamte Normalisierungsindex beliebig in der komponentenübergreifenden Verklebung liegen.

## 2. Ordnungsfamilie

Für eine ganze Zahl \(m\geq2\) setze
\[
B=\mathbb Z\times\mathbb Z,\qquad
A_m=\{(x,y)\in B:y-x\in m\mathbb Z\}.
\]
Die Menge \(A_m\) ist ein Unterring mit Eins. Sind \(y=x+ma\) und \(v=u+mb\), dann
\[
yv-xu=m(xb+ua+mab),
\]
also ist sie unter Multiplikation abgeschlossen.

Als \(\mathbb Z\)-Modul besitzt \(A_m\) die Basis
\[
e_1=(1,1),\qquad e_2=(0,m).
\]
Die Übergangsmatrix zur Standardbasis von \(B\) hat Determinante \(m\). Daher
\[
[B:A_m]=m,\qquad A_m\otimes_\mathbb Z\mathbb Q=\mathbb Q\times\mathbb Q. \tag{1}
\]
Die Normalisierung ist für jedes \(m\) dasselbe Produkt \(B\).

## 3. Einzelorderdefekte verschwinden, Verklebung trägt alles

Beide Koordinatenprojektionen sind surjektiv:
\[
\theta_0(A_m)=\mathbb Z,\qquad \theta_1(A_m)=\mathbb Z.
\]
Somit gibt es keinen Einzelorderdefekt. Das Koordinatendifferenzideal ist dagegen
\[
I_m=(\theta_1(a)-\theta_0(a):a\in A_m)=m\mathbb Z.
\]
Die Abbildung
\[
\Phi_m:B\to\mathbb Z/m\mathbb Z,\qquad
\Phi_m(x,y)=y-x\bmod m
\]
ist surjektiv und besitzt exakt den Kern \(A_m\). Folglich
\[
[B:A_m]=N(I_m)=m. \tag{2}
\]
In der Indexzerlegung
\[
\log[B:A_m]
=\log[\mathbb Z:\theta_1(A_m)]
+\log[(\mathbb Z\times\theta_1(A_m)):A_m]
\]
ist der erste Term null und der zweite gleich \(\log m\). Die gesamte Last ist reine interkomponentige Verklebung.

Auch die Spurdiscriminante bestätigt dies. In der Basis \(e_1,e_2\) hat die Spurform die Matrix
\[
\begin{pmatrix}2&m\\m&m^2\end{pmatrix},
\]
also \(\operatorname{disc}(A_m)=m^2=[B:A_m]^2\operatorname{disc}(B)\).

## 4. Feste lokale Zweigdaten bei beliebiger Tiefe

Fixiere \(q=5\) und setze \(m_k=5^k\). Die beiden Koordinatencharaktere von \(A_{m_k}\) stimmen modulo \(5\) überein. Ihr gemeinsamer residualer Kern ist ein maximales Ideal mit Restkörper \(\mathbb F_5\). Nach Vervollständigung an diesem Ideal und Invertieren von \(5\) zerfällt die generische Faser in
\[
\mathbb Q_5\times\mathbb Q_5.
\]
Damit bleiben die qualitativen lokalen Daten für alle \(k\) fest: zwei rationale lokale Zweige, davon einer als Vergleichszweig zur Referenzkoordinate, jeweils mit Restgrad eins. Zugleich gilt
\[
[B:A_{m_k}]=5^k. \tag{3}
\]

Weist man der \(k\)-ten abstrakten Familie die Skala \(X_k=5^k\) zu, so ist
\[
\frac{\log[B:A_{m_k}]}{\log X_k}=1,
\]
also insbesondere nicht \(o(1)\). Mit \(m_k=5^{k^2}\) und \(X_k=5^k\) kann derselbe Quotient sogar unbeschränkt wachsen.

## 5. Logische Konsequenz für die HCT-Route

Das Modell beweist:
\[
\begin{gathered}
\text{voller Rang, festes rationales generisches Produkt,}\\
\text{maximale Koordinatenordnungen, feste Zweigzahl und Restgrade}
\end{gathered}
\]
implizieren keine sublogarithmische Kontrolle des Normalisierungsindexes. Insbesondere folgt NCI nicht aus H1–H4, α0, dem Vollrangnachweis oder dem Verschwinden aller Einzelorderdefekte. Eine Kontrolle der orbitübergreifenden Kongruenztiefe ist ein eigenständiger arithmetischer Input.

Dies widerlegt NCI nicht für die tatsächlichen ausgewählten Hecke-Algebren. Es schärft nur die offene Pflicht: Ein erfolgreicher modularer Satz muss die Verklebungstiefe selbst, ein sie kontrollierendes Kongruenz-/Fitting-Ideal oder äquivalent den Discriminantenüberschuss familienuniform durch \(N_E^{o(1)}\) beschränken. Ohne einen solchen neuen Input bleiben NCI, CID, β, α und abc offen.

## 6. Maschinenbeleg und Grenze

Ein exakter statischer Prüfer kontrolliert Ringabschluss, Gitterdeterminante, Differenzidealquotient, Spurdiscriminante, die \(5^k\)-Familie und gezielte Mutationen. Er beweist keine modulare Realisierung und keine Hecke-spezifische Indexschranke.

## 7. Artefakte und Review

- Verifier:
  `_scripts/verify_k2_normalization_glue_index_countermodel.py`,
  SHA-256 `c6ca59db2a025a8b21fb05f82c5eac5db0610a4e0b0110bd4a7e92cf52567b00`.
- Ergebnis:
  `_results/k2_normalization_glue_index_countermodel_verify_2026-08-26.json`,
  SHA-256 `3312332718112b767336e4eeb76c46b7ce76e19e27a8fb324c4a7b6739267208`.
- Lauf: `15/15` exakte Checks und `8/8` Rückbaumutationstypen PASS.
- Academic-Writing-Toolkit: keine Absatzlogik-Probleme gemeldet.

## 8. Verdikt

`FULL_RANK_MAXIMAL_COORDINATE_ORDERS_AND_FIXED_LOCAL_BRANCH_DATA_DO_NOT_IMPLY_NCI;`
`ARBITRARY_NORMALIZATION_INDEX_CAN_BE_PURE_INTERCOMPONENT_GLUE;`
`ACTUAL_HECKE_GLUE_DEPTH_BOUND_NCI_CID_BETA_ALPHA_AND_ABC_OPEN`
