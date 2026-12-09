# Vollfaser und prinzipale Kongruenztiefe: bedingtes Lemma und Primärquellen-No-Hit

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS [P11, 2026-09-06]:** 1 neuer Nachtrag (K-505), Stufe PRÄZISIERT; frühere Hinweise bleiben historisch erhalten.

Stand: 2026-09-01 00:44 CEST
Status: exakte bedingte Reduktion; vier offene Vergleichsgates; kein \(\beta\)- oder abc-Schluss

## 1. Wasserlinie

Für den vollen Normalisierungsfehler ist

\[
C_E=\bigoplus_i \mathcal O_i/I_{E,i}
\]

der exakte Zielgegenstand. Für jede rationale Primzahl \(q\) sei

\[
\mu_{E,q}
=\dim_{\mathbf F_q}(C_E/qC_E).
\]

Dann gilt exakt

\[
\log\operatorname{mrad}(C_E)
=\sum_q\mu_{E,q}\log q.
\]

Damit genügt das Frey-lokale Schichtenradikal-Gate

\[
\sum_q\mu_{E,q}\log q=o(\log N_E)
\tag{LSQG}
\]

für den bereits dokumentierten \(\beta\)-Anschluss. Die kanonische
Surjektion \(B_E/A_E\twoheadrightarrow C_E\) schließt nur die
Abbildungsfrage; sie liefert keine sublogarithmische Familienabschätzung.

## 2. Elementares Kopfbreitenlemma

Sei \(M\) ein endliches \(q\)-primäres Modul. Schreibe

\[
\ell_q(M):=\log_q\#M.
\]

Aus der Elementarteilerzerlegung
\(M\cong\bigoplus_{j=1}^r\mathbf Z/q^{a_j}\mathbf Z\) folgt

\[
\dim_{\mathbf F_q}(M/qM)=r
\le\sum_{j=1}^r a_j
=\ell_q(M).
\tag{2.1}
\]

Für ein endliches Modul über einem diskreten Bewertungsring
\(\mathcal O\) mit Restgrad \(f\) ist
\(\ell_q(M)=f\,\ell_{\mathcal O}(M)\). Die Restgradfaktoren dürfen daher
nicht stillschweigend entfernt werden.

Angewendet auf
\(C_{E,q}=\bigoplus_i(\mathcal O_i/I_{E,i})_q\) ergibt (2.1)

\[
\mu_{E,q}\le\ell_q(C_{E,q}).
\tag{2.2}
\]

## 3. Bedingtes Vollfaser-Kongruenztiefenlemma

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-505**
> Der Strukturvertrag vor (3.1) ist zu ergänzen: T ist eine endliche freie
> Z_q-Vollrangordnung in B = ∏ O_i über GENAU allen Zielkomponenten;
> J = jT hat endlichen Index und j_i O_i = I_i für jede Komponente.
> Multiplikation mit j hat auf beiden Gittern denselben rationalen
> Determinanten. Daher #T/jT = #B/jB = ∏ #O_i/I_i, auch bei
> nichtsplitten lokalen Körperfaktoren; CI/Gorenstein sind dafür unnötig.
> Ohne Exhaustivität ist der Schluss falsch: T={(x,y):x≡y mod q},
> J=qT hat q-Länge 2, die alleinige erste Zielprojektion nur Länge 1.
> Dies ergänzt das fehlende Strukturgate, liefert aber weder reale
> Hecke-Idealbilder noch den kohomologischen Vergleich oder (3.3).
> **Beleg:** [P11-Detailreview](../../../../.RH/ROUTENINVENTUR_P11_DETAILREVIEW_2026-09-06.md).

Fixiere \(E\) und \(q\). Angenommen:

1. Es gibt eine lokale, reduzierte Hecke-Algebra \(T_{E,q}\) mit einem
   komplementären Ideal \(J_{E,q}\).
2. \(J_{E,q}\) ist principal.
3. Unter den Projektionen auf sämtliche relevanten Zweige sind die
   Zweigideale exakt die Vollfaser-Differenzideale:
   \[
   \pi_i(J_{E,q})=I_{E,i,q}.
   \]
4. Die Voll-, Away-, New- und kohomologischen Lokalisierungen erhalten
   diese Ideale und es gibt einen größenwahrenden Vergleich
   \[
   T_{E,q}/J_{E,q}\cong\Psi^{\mathrm{coh}}_{E,q}.
   \]

Unter 1–3 liefert die prinzipale Gleichheit von
Berger–Klosin–Kramer

\[
\#(T_{E,q}/J_{E,q})
=\prod_i\#(\mathcal O_{i,q}/I_{E,i,q})
=\#C_{E,q}.
\tag{3.1}
\]

Mit (2.2), (3.1) und Gate 4 folgt

\[
\mu_{E,q}\log q
\le\log\#C_{E,q}
=\log\#\Psi^{\mathrm{coh}}_{E,q}.
\tag{3.2}
\]

Folglich impliziert die unabhängige Familienabschätzung

\[
\sum_q\log\#\Psi^{\mathrm{coh}}_{E,q}
=o(\log N_E)
\tag{3.3}
\]

das Gate (LSQG).

Dies ist eine echte Reduktion, aber nur unter allen vier ausdrücklich
genannten Vergleichsgates. Insbesondere ersetzt eine Gleichheit von
Kardinalitäten keine fehlende Identifikation der Zweigideale und keine
fehlende Full/Away/New/Kohomologie-Kompatibilität.

## 4. Primärquellen-Audit

### 4.1 Berger–Klosin–Kramer: begrenzter positiver Treffer

Berger–Klosin–Kramer, arXiv:1302.2381, Theorem 2.1, gibt bei
prinzipalen Zweigidealen eine Ungleichung in der für einen pauschalen
Vollfaser-Oberrand ungeeigneten Richtung. Proposition 2.3 gibt dagegen
bei principalem globalem \(J\) die in (3.1) verwendete
Kardinalitätsgleichheit, ohne die dortige Restfeldgrößenannahme.

Quelle: https://arxiv.org/html/1302.2381

Der Treffer liefert weder die Principaliät für die Frey-Familie noch die
Identifikation \(\pi_i(J)=I_i\), den Full/Away/New-Vergleich oder (3.3).

### 4.2 Hu–Wang: kein Vollfaser-Zählsatz

Hu–Wang, arXiv:2201.01464, Theorem 1.1, betrifft Gelfand–Kirillov-
Dimension eins. Proposition 4.13 und Theorem 4.15 liefern Regularität
ausgewählter potentiell kristalliner Deformationsringe. Diese lokalen
Regularitätssätze zählen nicht die Gesamtheit globaler
Normalisierungszweige und erzeugen keine Surjektion auf \(C_E\).

Quelle: https://arxiv.org/pdf/2201.01464

### 4.3 Hamidi: kohomologische Multiplizität ohne Vollfaserkarte

Hamidi, arXiv:2607.23244, Theorem 5.5, beweist unter den dortigen
Hypothesen

\[
\dim J^D(M)[\mathfrak m]=2^{k+1}
\]

für \(k\) uncontrollable primes. Das ist ein starker
kohomologischer/Jacobischer Multiplizitätssatz, aber der geprüfte Satz
enthält keine Karte auf den vollen Normalisierungskopf \(C_E\) und keine
gewichtete sublogarithmische Familienabschätzung.

Quelle: https://arxiv.org/pdf/2607.23244

### 4.4 Böckle–Khare–Manning: falscher Gegenstand und Richtung

Böckle–Khare–Manning, arXiv:1910.08507, Theorem 1.1, vergleicht
Augmentations-/Kotangenteninvarianten durch

\[
\#(\mathcal O/\eta_T)\le\#\Phi_R,
\]

mit Gleichheit genau im dortigen Complete-Intersection-\(R=T\)-Fall,
sofern \(\eta_T\ne0\). Dies kontrolliert nicht ohne weitere Brücke den
vollen Normalisierungskopf und liefert die benötigte obere
Vollfaserschranke nicht.

Quelle: https://arxiv.org/html/1910.08507

## 5. No-Hit-Grenze und Reranking

Der Audit ist ein begrenzter No-Hit, kein Nicht-Existenzsatz. Er stoppt
folgende Abkürzungen:

- lokale Regularität als automatische Zählung aller globalen Zweige;
- kohomologische Multiplizität ohne explizite Wirkung auf \(C_E\);
- Wiles-Defekt oder Einzelaugmentation als universeller
  Vollfaser-Oberrand;
- principiale Kongruenztiefe ohne die vier Gates aus Abschnitt 3.

Aktuelle Rangfolge:

1. Direkte Frey-lokale (LSQG)- beziehungsweise
   Vollfaser-Differenzmodulroute.
2. Das bedingte principiale Vollfaser-Kongruenztiefenlemma aus Abschnitt 3.
3. Rankin–Selberg-GRH-/Orbitgradroute als separater bedingter Fallback.

Für Rang 2 bleiben genau offen:

1. Principaliät des globalen komplementären Ideals.
2. Gleichheit seiner Zweigbilder mit allen \(I_{E,i,q}\).
3. Kompatibilität zwischen Full, Away, New und Kohomologie.
4. Die gewichtete globale Schranke (3.3).

q=3863, Queue, Compute-State und Paperstand wurden nicht verändert. Es
folgt kein \(\beta\)-, \(\alpha\)-, K2- oder abc-Satz.
