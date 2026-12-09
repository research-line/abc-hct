# K2: lokale Breuil–Mézard-Multiplizität 1 und striktes Taylor–Wiles-Parameterschnitt-Gate

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS [P12, 2026-09-06]:** 1 neue kommentierte Nachträge (K-514), Stufe PRÄZISIERT; frühere Hinweise bleiben historisch erhalten.

Stand: 2026-09-01, 02:02 CEST
Status: **lokaler Primärquellenanschluss plus bedingtes Brückenlemma; kein LSQG-, β- oder abc-Beweis**

## 1. Ausgangspunkt: HCT-Kopf ist Hilbert–Samuel-Exzess

Die vorherige lokale Identität lautet für die eindimensionale reduzierte
lokale Away-Hecke-Order \((A_{E,q},\mathfrak m_{E,q},\mathbf F_q)\) mit
endlicher Normalisierung:

\[
\mu^{\mathrm{HCT}}_{E,q}=e_{\mathfrak m_{E,q}}(A_{E,q})-1.
\]

Damit ist LSQG äquivalent zu

\[
\sum_q\bigl(e_{\mathfrak m_{E,q}}(A_{E,q})-1\bigr)\log q
=o(\log N_E).
\]

Die neue Frage ist nicht mehr, ob Hilbert–Samuel-Multiplizität das richtige
Objekt ist, sondern wo ihr Exzess über 1 geometrisch entstehen kann.

## 2. Gee–Kisin: der gute lokale Gewicht-2-Baustein hat Multiplizität 1

Gee–Kisin, Theorem A / Corollary 4.5.6, beweisen für \(p>2\)

\[
e(R_{\bar r}^{\square,0,\tau}/\pi)
=\sum_\sigma n_{0,\tau}(\sigma)\mu_\sigma(\bar r).
\]

Ist \(K/\mathbf Q_p\) unverzweigt und \(\sigma\) Fontaine–Laffaille-regulär,
so gilt

\[
\mu_\sigma(\bar r)=1
\]

für ein vorhergesagtes Serre-Gewicht und 0 sonst. Proposition 2.1.1 gibt für
den framed potentiell kristallinen Ring eine formal glatte generische Faser
der Dimension \(4+[K:\mathbf Q_p]\).

Für \(K=\mathbf Q_q\), \(q>2\), Hodge-Typ 0 und trivialen kristallinen Typ
liefert die genaue Identifikation des tatsächlichen guten Gewicht-2-Frey-Lifts
mit dem vorhergesagten trivialen Fontaine–Laffaille-Gewicht daher den lokalen
Baustein

\[
e(R_{\bar r}^{\square,0,\mathbf1}/q)=1.
\]

Quelle: Toby Gee und Mark Kisin,
The Breuil–Mézard Conjecture for Potentially Barsotti–Tate representations,
arXiv:1208.3179v5, insbesondere Proposition 2.1.1, Lemma 4.3.9,
Corollary 4.4.3 und Corollary 4.5.6:
https://arxiv.org/html/1208.3179

**Grenzen:** Dieser Satz betrifft die lokale Deformationsgeometrie. Er gilt
nicht automatisch für \(q=2\), Steinberg-/Monodromietypen bei \(q\mid N_E\),
falsche Determinante oder falschen Frey-Resttyp. Vor allem ist der framed
Ring nicht die eindimensionale HCT-Away-Order.

## 3. Patching reicht bis R-infinity, nicht bis zur Away-Order

Gee–Kisin Lemma 4.3.9 verbindet vollständigen generischen Support,
treue Flachheit des gepatchten Moduls und eine Multiplizitätsgleichung für
\(R_\infty/\pi\). Corollary 4.4.3 stellt den Support unter den globalen
Automorphie-/Taylor–Wiles-Hypothesen und potentieller Diagonalisierbarkeit her.
In der Shimura-Kurven-Fassung verwendet Lemma 5.4.3 die Produktformel

\[
e(R_\infty/\pi)=e(R_S^{\tau,\psi}/\pi)
=\prod_{v\mid p}e(R_v^{\square,0,\tau_v,\psi}/\pi)
 \prod_{v\nmid p}e(R_v^{\square,\tau_v,\psi,*}/\pi).
\]

Der Anschluss stoppt vor

\[
R_\infty\longrightarrow R_\infty/\mathfrak a_{\rm TW}
\longrightarrow R_{\mathscr D}\simeq T_{\mathscr D}
\stackrel{?}{=}A_{E,q}.
\]

Weder die Multiplikität des möglicherweise nichttransversalen
Taylor–Wiles-Augmentationsschnitts noch der Übergang von der vollen
Hecke-Algebra zur gewählten Away-/New-Unterorder wird dadurch nach oben
beschränkt.

Fujiwaras Gewicht-2-Satz identifiziert unter seinen Absolut-irreduzibilitäts-,
lokalen Flachheits/Ordinaritäts-, minimalen Modularitäts- und gegebenenfalls
Ihara-Hypothesen \(R_{\mathscr D}\cong T_{\mathscr D}\); die Ringe sind
vollständige Durchschnitte und die mittlere Kohomologie ist frei über der
Hecke-Algebra. Das überträgt eine Multiplikität erst nach einer nachgewiesenen
Identität \(A_{E,q}=T_{\mathscr D}\), begrenzt sie aber nicht durch die lokale
Multiplizität 1. Quelle:
https://arxiv.org/abs/math/0602606

Auch Kohomologie-Multiplizität-eins kontrolliert grundsätzlich einen Mod-q-Kopf
und nicht automatisch \(e_{\mathfrak m}(T)\); Vergleichsquelle:
https://arxiv.org/abs/1708.04582

## 4. Bedingtes striktes Parameterschnitt-Lemma

**Lemma.** Sei \(\mathcal O\) ein DVR mit Uniformisierer \(q\), und sei
\((A,\mathfrak m)\) eine reduzierte lokale, endliche flache
\(\mathcal O\)-Algebra. Sei \((S,\mathfrak n,k)\) ein \(d\)-dimensionaler
Cohen–Macaulay-Ring mit

\[
A/qA\cong S/(f_1,\ldots,f_d).
\]

Angenommen:

1. \(f_1,\ldots,f_d\) ist ein reguläres Parametersystem in \(S\);
2. die Anfangsformen \(f_i^*\in\operatorname{gr}_{\mathfrak n}S\) bilden eine
   homogene reguläre Folge;
3. \(\delta_i=\operatorname{ord}_{\mathfrak n}(f_i)\).

Dann

\[
e_{\mathfrak m}(A)
\le e_{\mathfrak n}(S)\prod_{i=1}^d\delta_i.
\]

**Beweis.** Da \((q)\subseteq\mathfrak m\) ein Parameterideal ist,

\[
e_{\mathfrak m}(A)\le e_{(q)}(A)=\operatorname{length}_k(A/qA).
\]

Die Cohen–Macaulay- und Parameterhypothese gibt

\[
\operatorname{length}_k(S/(f))=e_{(f)}(S).
\]

Die regulären Anfangsformen identifizieren die graduierte Quotientengeometrie;
ihre Hilbert-Reihe multipliziert sich mit
\(\prod_i(1-t^{\delta_i})\). Aus dem führenden Pol bei \(t=1\) folgt

\[
e_{(f)}(S)=e_{\mathfrak n}(S)\prod_i\delta_i.
\]

Dies ergibt die Behauptung.

Ist \(S\) der passende lokale Breuil–Mézard-Spezialfaserbaustein samt formal
glatten Patchingvariablen und gilt dort \(e_{\mathfrak n}(S)=1\), dann folgt
bedingt

\[
\mu^{\mathrm{HCT}}_{E,q}
\le \prod_i\delta_{i,E,q}-1.
\]

## 5. Warum die Anfangsformen unverzichtbar sind

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-514**
> Die hier folgende Notwendigkeitsformulierung ist historisch überholt.
> Die bereits vorhandene TW_INITIAL_HSOP_CORRECTION-Note vom 01.09., §1,
> ersetzt reguläre Anfangsformen durch ein homogenes Parametersystem;
> Regularität ist hinreichend, nicht notwendig. Der bedingte Satz in §4
> bleibt richtig. Dessen Faktor e_n(S)=1 benötigt den gesamten verwendeten
> Ring S; ein Breuil–Mézard-Einser allein am Ort q beseitigt nicht die
> übrigen lokalen Faktoren. Keine neue Widerlegung des korrigierten Gates.
> **Beleg:** [P12-Detailreview](../../../../.RH/ROUTENINVENTUR_P12_DETAILREVIEW_2026-09-06.md).


Eine bloß reguläre Folge, vollständige Durchschnitte, Gorensteinheit,
Freiheit des Kohomologiemoduls oder Tangentialdimension liefern keine solche
Obergrenze. Ohne reguläre Anfangsformen läuft die allgemeine
Samuel-Ungleichung in der für LSQG falschen Richtung; ein nichttransversaler
globaler Schnitt kann trotz lokaler Multiplizität 1 beliebig große Länge
erzeugen. Die vorhandenen Vandermonde- und Faserprodukt-Gegenmodelle bleiben
daher wirksam.

## 6. Gewichtetes verbleibendes Gate

Keine geprüfte Primärquelle liefert für die variierende Frey-Familie eine
Schranke für

\[
\sum_q\bigl(e_{\mathfrak m_{E,q}}(A_{E,q})-1\bigr)\log q.
\]

Das Parameterschnitt-Lemma würde LSQG nur unter einer gewichteten Abschätzung
der Form

\[
\sum_{q>2,\,\mathrm{gut}}
 \left(\prod_i\delta_{i,E,q}-1\right)\log q
+\operatorname{ExceptionalMass}_E
=o(\log N_E)
\]

schließen. Für die Schnittordnungen \(\delta_{i,E,q}\), ihre Familienverteilung,
die schlechten/Steinberg-Stellen und den Away-Order-Übergang wurde kein solcher
Satz gefunden. Dies ist ein begrenzter No-Hit, kein Nicht-Existenzsatz.

## 7. Idea-Mining A1 bis A8

- **A1 Muster:** Lokale gute Gewicht-2-Geometrie ist multiplikativ trivial;
  Exzess entsteht erst beim globalen Schnitt oder Orderwechsel.
- **A2 Ferntransfer:** Bézout-/Tangentenkegel-Geometrie übersetzt
  Nichttransversalität in Schnittordnungen \(\delta_i\).
- **A3 Inversion:** Nicht direkt alle Normalisierungszweige zählen, sondern die
  Ordnungen der Parameter messen, die den gepatchten Ring zur Hecke-Faser
  schneiden.
- **A4 Restriktionslösung:** Die zusätzliche Anfangsform-Regularität dreht den
  sonst falschen Samuel-Anschluss in eine echte Obergrenze.
- **A5 Kombination:** HSM-Identität + lokale Breuil–Mézard-Multiplizität 1 +
  striktes Parameterschnitt-Lemma ergibt ein quantitatives LSQG-Interface.
- **A6 Gegner:** CI/Gorenstein/Freeness oder reguläre Folge ohne Tangentenkegel-
  Transversalität reichen nicht; Away-Order und schlechte Typen bleiben offen.
- **A7 kleinster Test:** Für den exakten Frey-Deformationsvertrag die
  Taylor–Wiles-Parameter und ihre Anfangsformen identifizieren; kein q3863-
  Compute und keine Einzelaugmentation ersetzen diesen Typnachweis.
- **A8 Prime-Idee:** gewichtete Tangentenkegel-Transversalität beziehungsweise
  ein uniformes Profil der Produkte \(\prod_i\delta_{i,E,q}\).

## 8. Reranking und Sprungregel

1. **Rang 1:** HSM–Breuil–Mézard–Taylor–Wiles-Parameterschnitt. Nächstes Gate:
   exakte Objektidentifikation und Anfangsform-Regularität für den
   Frey-lokalen Away-Vertrag; danach erst Familienabschätzung der
   Schnittordnungen.
2. **Rang 2:** direkter Vollfaser-Differenzmodul-/Layer-Radikal-Weg.
3. **Rang 3:** bedingtes BKK-Hauptkongruenzmodul nach Schließen aller
   Full/Away/New/Kohomologie-Gates.
4. **Rang 4:** GRH-/Orbitgradroute; analytisch stark, aber zusätzlich abhängig
   von GRH und Orbitwachstum.

Der Rang-1-Ast ist nur blockiert, nicht widerlegt. Die Primärliteratur- und
Idea-Mining-Lockerungsrunde hat das strikte Parameterschnitt-Lemma erzeugt;
deshalb bleibt die Route Rang 1. Fällt die Anfangsform-Regularität durch ein
Gegenbeispiel, springt die Arbeit zum direkten Vollfaser-Differenzmodulweg.

Keine Aussage dieses Dokuments beweist LSQG, β, α oder abc.
