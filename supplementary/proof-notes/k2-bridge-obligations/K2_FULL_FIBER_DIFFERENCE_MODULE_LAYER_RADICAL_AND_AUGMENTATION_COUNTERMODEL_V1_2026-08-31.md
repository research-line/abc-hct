# K2: VOLLFASER-DIFFERENZMODUL, SCHICHTENRADIKAL UND AUGMENTATIONS-GEGENMODELL

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Version:** V1 — 2026-08-31
**Status:** Exakte globale Zielgröße konstruiert; Vollfaser-Oberbrücke und
sublogarithmische Familienabschätzung offen.
**Claimgrenze:** Kein \(\beta\)-, \(\alpha\)-, K2- oder abc-Beweis; keine
q=3863-Queue-/Compute-Aktion.

## 1. Kanonisches Vollfaser-Modul

Für einen festen Frey-Block \(E\) setze

\[
B_E^{\mathrm{exc}}=\prod_{i=1}^{r_E}O_i,
\qquad
I_{E,i}=(\theta_i(a)-\theta_0(a):a\in A_E)O_i.
\]

Das kartesische Produktideal

\[
\mathfrak D_E^{\mathrm{fib}}
=I_{E,1}\times\cdots\times I_{E,r_E}
\subset B_E^{\mathrm{exc}}
\]

ist kanonisch aus allen Hecke-Differenzen erzeugt. Definiere

\[
\boxed{
C_E=B_E^{\mathrm{exc}}/\mathfrak D_E^{\mathrm{fib}}
\cong\bigoplus_i O_i/I_{E,i}.
}
\]

Da verschiedene Normalisierungskomponenten verschiedene Charaktere
\(\theta_i\ne\theta_0\) tragen, ist jedes \(I_{E,i}\ne0\); somit sind die
Quotienten \(O_i/I_{E,i}\) und damit \(C_E\) endlich.

Für jede Primzahl \(q\) gilt exakt

\[
C_E/qC_E
\cong\bigoplus_i O_i/(I_{E,i}+qO_i).
\]

Mit der bereits bewiesenen lokalen Kopfformel folgt daher

\[
\boxed{
\mu_{E,q}=\dim_{\mathbf F_q}(C_E/qC_E).
}
\]

Damit ist das zuvor nur komponentenweise formulierte CID-Objekt global und
ohne Wahl eines einzelnen Hecke-Operators zusammengefasst.

## 2. Exakte globale Massenidentität

Schreibe die Smith-Invarianten

\[
C_E\cong\bigoplus_{j=1}^{t_E}\mathbf Z/s_{E,j}\mathbf Z,
\qquad s_{E,1}\mid\cdots\mid s_{E,t_E},
\]

und definiere den Schichtenradikal

\[
\operatorname{mrad}(C_E)
:=\prod_j\operatorname{rad}(s_{E,j}).
\]

Da \(\dim_{\mathbf F_q}(C_E/qC_E)\) genau die Zahl der durch \(q\)
teilbaren Smith-Schichten ist,

\[
\boxed{
\log\operatorname{mrad}(C_E)
=\sum_q\dim_{\mathbf F_q}(C_E/qC_E)\log q
=\sum_q\mu_{E,q}\log q.
}
\]

Insbesondere

\[
\sum_{q\in Q_\tau(E)}\mu_{E,q}\log q
\le\log\operatorname{mrad}(C_E)
\le\log\#C_E
=\sum_i\log N(I_{E,i}).
\]

Der scharfe globale Gate ist damit

\[
\boxed{
\log\operatorname{mrad}(C_E)=o(\log N_E).
}
\]

CID mit der stärkeren Normmassenschranke bleibt eine hinreichende, aber nicht
notwendige Form dieses Gates.

## 3. Fitting-Form

Für den endlichen \(\mathbf Z_q\)-Modul \((C_E)_q\) ist die minimale
Generatorzahl nach Nakayama gleich \(\mu_{E,q}\). Folglich

\[
\mu_{E,q}
=\min\{j:\operatorname{Fitt}_j(C_E)_q=\mathbf Z_q\}.
\]

Fitting-Ideale lokalisieren und kommutieren mit Basiswechsel. Diese Identität
klassifiziert die lokale Breite, erzeugt aber keine kleine Familiennorm.

## 4. Kleinste nichtzirkuläre Brücke

Ein ausreichend starkes HCT-spezifisches Ziel wäre ein kanonisches,
automorph kontrollierbares Kongruenzmodul \(K_E\) mit Surjektionen

\[
(K_E)_q\twoheadrightarrow(C_E)_q
\]

für alle relevanten \(q\) und

\[
\log\operatorname{mrad}(K_E)=o(\log N_E).
\]

Die Richtung ist wesentlich: Das kontrollierte Modul muss den gesamten
Vollfaser-Modul nach unten abbilden. Eine Abbildung zu einem ausgewählten
Augmentationsquotienten genügt nicht.

Ein stärkerer Spezialfall wäre ein prinzipales komplementäres
Kongruenzideal \(J_{E,q}\), das alle Frey-kongruenten Zweige gleichzeitig
sieht, zusammen mit

\[
\mu_{E,q}\le
\ell_{\mathbf Z_q}(T^{\mathrm{exc}}_{E,q}/J_{E,q})
\]

und einer sublogarithmischen globalen Längensumme. Prinzipalität und
Vollfaser-Sichtbarkeit dürfen nicht heuristisch unterstellt werden.

## 5. Gegenmodell gegen eine einzelne Augmentation

Sei \(M\) quadratfrei und \(r\ge2\). Setze

\[
B=\mathbf Z^{r+1},
\qquad
A_{r,M}=\{(x_0,\ldots,x_r):x_i\equiv x_0\pmod M\}.
\]

Mit

\[
v_0=(1,\ldots,1),\qquad v_i=Me_i\quad(1\le i\le r)
\]

ist \(A_{r,M}\) eine reduzierte, endliche flache Ordnung mit surjektiven
Koordinatenprojektionen. Es gilt

\[
[B:A_{r,M}]=M^r,
\qquad
B/A_{r,M}\cong(\mathbf Z/M)^r,
\qquad
\operatorname{disc}(A_{r,M})=M^{2r}.
\]

Für jeden Ausnahmezweig ist

\[
I_i=M\mathbf Z.
\]

Daher gilt für jedes \(q\mid M\)

\[
\mu_q=r,
\qquad
\sum_{q\mid M}\mu_q\log q=r\log M.
\]

Das Kongruenzideal der ausgewählten Augmentation ist dagegen nur

\[
\eta_0=\theta_0(\operatorname{Ann}_A\ker\theta_0)=M\mathbf Z,
\]

also

\[
\log N(\eta_0)=\log M.
\]

Eine allgemeine obere Brücke von einer einzelnen Augmentationsinvariante zur
Vollfasermasse scheitert somit um den beliebigen Faktor \(r\).

Weitere exakte Größen im selben Modell sind

\[
\mathfrak f_{A/B}=MB,
\qquad N_B(\mathfrak f)=M^{r+1},
\]

\[
\operatorname{Fitt}_0(B/A)=(M^r),
\qquad
[A^\vee:B]=M^r,
\qquad
\frac12\log|\operatorname{disc}(A)|=r\log M.
\]

Leiter, Fitting-Nullideal, Spurdual und Diskriminante sehen also die ganze
Masse, komprimieren sie aber nicht.

Für \(q\mid M\) ist das Spezialfaser-Maximalideal quadratnull mit
Sockeldimension \(r\). Bei \(r>1\) ist das Modell bewusst nicht Gorenstein.
Es widerlegt allgemeine reduzierte/finite-flache Brücken, nicht einen
zusätzlich bewiesenen prinzipal-Gorenstein-Satz.

## 6. Produkt über Hecke-Operatoren ist kein Idealersatz

Für die Erzeuger \(v_i=Me_i\) sind in einer festen Komponente alle bis auf
eine Differenz null. Das Produkt der Generator-Differenzen ist deshalb null,
obwohl das von ihnen erzeugte Differenzideal \((M)\) ist. Redundante
Operatoren oder Potenzen können ein gewähltes Produkt zusätzlich beliebig
verändern, ohne das Ideal zu ändern.

Folge: Keine Route darf ein Produkt über eine willkürliche Hecke-Erzeugerliste
als kanonische Vollfaser-Norm buchen.

## 7. Primärquellen-Audit

- Stacks, Fitting-Ideale:
  https://stacks.math.columbia.edu/tag/07ZA
- Berger--Klosin--Kramer, höhere Kongruenzen:
  https://arxiv.org/html/1302.2381
- Iyengar--Khare--Manning, Kongruenzmodule/Wiles-Kriterium:
  https://arxiv.org/html/2206.08212
- Böckle--Khare--Manning, Nicht-CI-/Nicht-Gorenstein-Hecke-Algebren:
  https://arxiv.org/abs/1910.08507
- Agashe, Quotient einer Hecke-Algebra in ihrer Normalisierung:
  https://arxiv.org/abs/2602.02954

Der Audit bestätigt:

1. Fitting liefert Lokalisation, Basiswechsel und Generatorzahl, aber keine
   kleine Normobergrenze.
2. Bei prinzipalem Kongruenzideal identifiziert
   Berger--Klosin--Kramer die gesamte Kongruenztiefe mit der Quotientenlänge.
   Ohne Prinzipalität gilt die für diese Anwendung falsche Richtung: Die
   Gesamttiefe ist nur mindestens die Quotientenbewertung.
3. Iyengar--Khare--Manning arbeiten an einer gewählten Augmentation; daraus
   folgt keine Surjektion auf alle Frey-Zweige.
4. Relevante Hecke-Algebren dürfen nicht generell als CI oder Gorenstein
   vorausgesetzt werden.
5. Agashe kontrolliert die Koeffizientenordnung eines einzelnen Eigenforms,
   nicht den vollständigen interorbitären Frey-Glue.

In den geprüften Primärquellen wurde kein Vollfaser-Surjektionssatz mit
sublogarithmischer Familienabschätzung gefunden. Das ist ein dokumentierter
Literatur-Stopp, kein Nicht-Existenzsatz.

## 8. Nichtpersistenter Regressionscheck

Für \(r=4,M=30\) ergab ein lokaler, nichtpersistenter SymPy-Test:

- Index \(30^4=810000\);
- Diskriminante \(30^8=656100000000\);
- Smith-Form \((1,30,30,30,30)\);
- Rang modulo \(2,3,5\) gleich 1, also \(\mu_q=4\);
- Rang modulo 7 gleich 5, also \(\mu_7=0\);
- Differenz-gcd jeder Komponente 30;
- Produkt über die Basisdifferenzen 0.

Der Test bestätigt nur die explizite Algebra des Gegenmodells.

## 9. Reranking und Stopregeln

1. **Primär:** \(C_E\) und \(\operatorname{mrad}(C_E)\) als exakte globale
   Zielgröße verwenden.
2. **Danach:** Nur ein HCT-spezifisches Vollfaser-Obermodul
   \(K_E\twoheadrightarrow C_E\) mit unabhängiger sublogarithmischer
   Norm-/L-Wert-Abschätzung weiterverfolgen.
3. **Spezialfall:** Ein prinzipales komplementäres Kongruenzideal nur unter
   explizit geprüften Hypothesen.
4. **Fallback:** Die bedingte Rankin--Selberg-GRH-/Orbitgradroute getrennt
   halten; sie liefert derzeit keinen unbedingten \(\beta\)-Satz.
5. **Stop:** Keine Produkte über Hecke-Operatorlisten.
6. **Stop:** Fitting, Leiter, Different, Spurdual, Diskriminante und
   Normalisierungsindex nicht erneut als Fortschritt zählen, solange keine
   unabhängige HCT-Familienobergrenze hinzukommt.
7. **Stop:** Einzelne Augmentationsmodule, nichtprinzipale Tiefenrelationen,
   Gorenstein-/CI-/Wiles-Heuristiken und Single-Orbit-Normalisierung nicht als
   Vollfaser-Oberbrücke verwenden.

Der Reyssat-/q=3863-Pfad wurde weder gelesen noch verändert; insbesondere
keine Queue-, State-, Cache- oder Prozessaktion.
