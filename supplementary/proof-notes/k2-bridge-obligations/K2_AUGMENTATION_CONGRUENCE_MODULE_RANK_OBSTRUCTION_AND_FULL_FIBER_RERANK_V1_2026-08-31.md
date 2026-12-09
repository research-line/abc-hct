# K2: Augmentations-Kongruenzmodul-Rangobstruktion und Vollfaser-Reranking

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS [P11, 2026-09-06]:** 1 neuer Nachtrag (K-506), Stufe PRÄZISIERT; frühere Hinweise bleiben historisch erhalten.

Stand: 2026-08-31, 23:56 CEST
Status: allgemeines Algebra-Lemma plus exakter endlicher Smithform-Audit

## 1. Getrennte Fragen

Für einen bei (q) lokalisierten HCT-Block sei

\[
A\hookrightarrow B=R\times\prod_{\alpha=1}^{r}O_\alpha
\]

die ausgewählte Hecke-Order in ihrer vollen Normalisierung. Die rationale
Augmentation sei (\theta_0:A\to R), die Ausnahmeaugmentationen seien
(\theta_\alpha:A\to O_\alpha), und

\[
I_\alpha=(\theta_\alpha(a)-\theta_0(a):a\in A)O_\alpha,
\qquad
C=\bigoplus_{\alpha=1}^{r}O_\alpha/I_\alpha.
\]

Zwei Fragen dürfen nicht vermischt werden:

1. Gibt es ein natürliches Modul, das auf (C) surjiziert?
2. Hat dieses Modul eine familienuniforme sublogarithmische Größe?

Die erste Frage ist bereits gelöst; die zweite ist der eigentliche Engpass.

## 2. Kanonische Vollfaser-Surjektion

Definiere

\[
\Phi:B\longrightarrow C,
\qquad
(b_0,(b_\alpha)_\alpha)
\longmapsto
(b_\alpha-b_0\bmod I_\alpha)_\alpha,
\]

wobei die festgelegten Basiseinbettungen (R\to O_\alpha) verwendet werden.
Jede Zielklasse besitzt einen Lift mit (b_0=0), also ist (\Phi) surjektiv.
Für (a\in A) liegt jede Differenz
(\theta_\alpha(a)-\theta_0(a)) in (I_\alpha); daher
(A\subseteq\ker\Phi). Somit gilt kanonisch

\[
\boxed{B/A\twoheadrightarrow C.}
\]

Weder Prinzipalität noch Gorensteinheit oder Multiplicity One werden für diese
Abbildungsrichtung benötigt. Sie komprimiert das Problem aber nicht: Offen
bleibt eine Hecke-spezifische Abschätzung wie

\[
\log\operatorname{mrad}(B_E/A_E)=o(\log N_E)
\]

oder, schärfer auf den Frey-lokalen Köpfen, `(LSQG)`.

## 3. Das Gegenmodell (A_{r,M})

Für (r\ge2) und (M\ge2) setze

\[
A_{r,M}=\{(x_0,\ldots,x_r)\in\mathbb Z^{r+1}:
x_i\equiv x_0\pmod M\},
\qquad B=\mathbb Z^{r+1},
\]

mit (\lambda(x)=x_0). Als freie abelsche Gruppe besitzt (A_{r,M}) die
Basis

\[
v_0=(1,\ldots,1),\qquad v_i=Me_i\quad(1\le i\le r).
\]

Es gelten exakt

\[
\mathfrak p:=\ker\lambda=0\times(M\mathbb Z)^r,
\qquad
I:=A[\mathfrak p]=(M\mathbb Z)\times0^r,
\qquad
A[I]=\mathfrak p.
\]

Nach der Kodimension-null-Formel für Kongruenzmodule ist daher

\[
\Psi_\lambda(A)
=\frac{A}{A[\mathfrak p]+A[I]}
=\frac{A}{I+\mathfrak p}
\cong\mathbb Z/M\mathbb Z.
\]

Andererseits ist für jeden Ausnahmeast das Differenzideal (M\mathbb Z),
also

\[
C\cong(\mathbb Z/M\mathbb Z)^r.
\]

Tatsächlich hat die Einbettungsmatrix von (A) in (B) die Smithform

\[
\operatorname{diag}(1,M,\ldots,M),
\]

sodass in diesem Modell sogar (B/A\cong C) gilt.

Für jedes (d\ge1) folgt komponentenweise

\[
\Psi_\lambda(A^d)\cong(\mathbb Z/M\mathbb Z)^d.
\]

Ist (q\mid M) prim, dann

\[
\dim_{\mathbb F_q}\Psi_\lambda(A^d)/q\Psi_\lambda(A^d)=d,
\qquad
\dim_{\mathbb F_q}C/qC=r.
\]

Damit ist für (d<r) jede Surjektion

\[
\Psi_\lambda(A^d)\twoheadrightarrow C
\]

durch die (q)-Kopfbreite ausgeschlossen. Der Verlust kann mit (r)
beliebig groß werden.

## 4. Anschluss an die aktuelle Primärliteratur

[Iyengar–Khare–Manning, arXiv:2510.05418v2](https://arxiv.org/html/2510.05418v2)
geben in Bemerkung 2.12 genau die Formel

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-506**
> Beim IKM-Transfer gilt der vollständige lokale Rahmen in Kodimension
> null; die Quotientenformel in Remark 2.12 verlangt positiven Depth.
> Der dortige Rang μ ist rank am Augmentationsprimideal ker λ, nicht
> automatisch der Gesamtrang über alle generischen Komponenten.
> Für das freie Modell A^d sind die Voraussetzungen erfüllt; die
> Obstruktion bleibt gültig. IKM-Kongruenzideal und Fong-Fittingideal
> nicht gleichsetzen: kleinster Elementarteilerexponent und deren Summe
> sind verschiedene Invarianten. Ein tatsächliches Kohomologiemodul
> benötigt seinen eigenen Rang-, Depth- und Idealdefinitionsnachweis.
> **Beleg:** [P11-Detailreview](../../../../.RH/ROUTENINVENTUR_P11_DETAILREVIEW_2026-09-06.md).

\[
\Psi_\lambda(M)=M/(M[\mathfrak p]+M[I]).
\]

Ihre exakte Folge (2.16) liefert für ein Modul von generischem Rang (\mu)
eine Surjektion

\[
\Psi_\lambda(A)^\mu\twoheadrightarrow\Psi_\lambda(M).
\]

Im Gegenmodell hat somit auch (\Psi_\lambda(M)) höchstens (\mu)
unabhängige (q)-Kopfkanäle. Eine nachgeschaltete Surjektion auf die volle
Faser mit Kopfbreite (r) benötigt mindestens (\mu\ge r) oder einen neuen,
nicht aus dieser Augmentationsfolge stammenden Vergleichssatz.

Dieselbe Quelle zerlegt in (2.18)

\[
\Psi_\lambda(M)\cong
\bigoplus_{i=1}^{\mu}O/(\varpi^{e_i}),
\qquad e_1\le\cdots\le e_\mu,
\]

während Lemma 2.19 für das Kongruenzideal nur den kleinsten Exponenten
(e_1) festhält. Die Autoren bezeichnen das Kongruenzmodul ausdrücklich als
feiner als das Kongruenzideal. Adjungierte (L)-Werte, Tamagawa- und
Kongruenzidealformeln dürfen deshalb ohne zusätzliche Rangsätze nicht als
Vollfaser-Modul gebucht werden.

[Berger–Klosin–Kramer, arXiv:1302.2381](https://arxiv.org/html/1302.2381)
zeigen in Satz 2.1 nur die für eine obere Brücke ungünstige Richtung, wenn bloß
die projizierten Ideale prinzipal sind. Ist das gesamte komplementäre Ideal
prinzipal, gibt Proposition 2.3 dagegen Gleichheit der Gesamtasttiefe mit der
Kongruenzmodullänge. Das ist eine mögliche skalare Längenroute, aber keine
Modul-Surjektion.

[Agashe, arXiv:0810.5176v2](https://arxiv.org/html/0810.5176v2) beweist die
Gleichheit der (p)-Bewertungen von Modularzahl und Quadrat der Kongruenzzahl
unter einer Multiplicity-One-Hypothese (Satz 1.2; Proposition 1.3 gibt wichtige
Fälle). Auch dies ist ein skalarer Vergleich; weder eine Abbildung auf (C)
noch eine familienuniforme sublogarithmische Abschätzung folgt daraus.

## 5. Exakter Regressionstest

Der persistierte Prüfer bildet die drei relevanten Präsentationsmatrizen und
berechnet ihre Smithformen exakt mit SymPy 1.14.0. Auf zehn vorab festgelegten
Fällen mit (M\in\{6,10,30\}) und (2\le r\le8) wurden für jeden Primteiler
von (M) sämtliche Ränge (1\le d<r) geprüft. Alle Kopfobstruktionen
schlossen.

Bindungen:

- Skript:
  `_scripts/verify_k2_augmentation_congruence_module_rank_obstruction.py`,
  SHA-256
  `768b619f9a9d3859bdaef13432b52754f14847e7980a80b8350a16cc9c2f79ae`
- Vertrag:
  `_compute-contracts/K2_AUGMENTATION_CONGRUENCE_MODULE_RANK_OBSTRUCTION_V1_2026-08-31.json`,
  SHA-256
  `9dd4edc616d4099b062d307f8718ccdf8b050c7e80ec5aceecf341ef715df5e5`
- Ergebnis:
  `_results/k2_augmentation_congruence_module_rank_obstruction_verify_2026-08-31.json`,
  SHA-256
  `2522183775ba6ff05792ff0281e44d9d3c0c4252b5d6ed44b216bab2d3578a92`

Vertrag und Ergebnis sind gültiges UTF-8-JSON ohne BOM; Ruff bestand. Der
endliche Test ist Regressionsbeleg, nicht Ersatz für die allgemeine Rechnung
oben.

## 6. Reranking und Stopregeln

1. **Rang 1 bleibt die Frey-lokale Kopfabschätzung `(LSQG)`.** Die kanonische
   Surjektion (B/A\twoheadrightarrow C) fixiert das richtige Interface; zu
   beweisen ist eine familienuniforme Schranke für die lokalisierten
   Kopfbreiten, nicht eine neue formale Surjektion.
2. **Rang 2 ist eine bedingte skalare FFLC-Route.** Dafür müssen insbesondere
   Prinzipalität des gesamten komplementären Ideals und der Vergleich von
   Away/New- mit vollem cohomologischem Kongruenzmodul bewiesen werden. Danach
   bleibt noch die asymptotische Längenabschätzung.
3. **Gestoppt wird der universelle Ersatz durch ein einzelnes oder
   fest-rangiges Augmentations-Kongruenzmodul.** CI, Gorenstein,
   Multiplicity One, Wiles-Defekt oder ein adjungierter (L)-Wert allein
   beheben die (q)-Kopfobstruktion nicht.

Kein `(LSQG)`, kein (\beta)-Satz und kein abc-Satz ist damit bewiesen. q=3863,
Queues, Prozesssteuerung, Paper, Git, Upload und Release blieben unberührt.
