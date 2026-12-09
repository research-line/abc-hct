# K2: initiales h.s.o.p., typisierte Away-Surjektion und Nichttransversalitätsmodell

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS [P12, 2026-09-06]:** 1 neue kommentierte Nachträge (K-515), Stufe PRÄZISIERT; frühere Hinweise bleiben historisch erhalten.

**Version:** V1
**Datum:** 2026-09-01 02:50 CEST
**Status:** vorige Anfangsform-Behauptung korrigiert; exaktes
Nichttransversalitätsmodell PASS; typisierte Frey-Away-Surjektion OFFEN
**Claim-Grenze:** kein LSQG-, \(\beta\)-, \(\alpha\)- oder abc-Beweis; keine
gewichtete Familienabschätzung; kein q3863-, Queue-, Cache- oder Compute-Zugriff

## 1. Korrektur der Vorgängernotiz

Die Aussage in
K2_BREUIL_MEZARD_UNIT_MULTIPLICITY_AND_STRICT_TW_PARAMETERSCHNITT_GATE_V1_2026-09-01.md,
reguläre Anfangsformen seien für die gewünschte Schnittlängengleichheit
unverzichtbar, ist zu stark.

Sei \((S,\mathfrak n)\) ein \(d\)-dimensionaler noetherscher
Cohen–Macaulay-Lokalring und \(f_1,\ldots,f_d\) ein Parametersystem. Setze

\[
\delta_i=\operatorname{ord}_{\mathfrak n}(f_i)>0.
\]

Dann gilt allgemein

\[
\ell_S(S/(f_1,\ldots,f_d))
=e_{(f_1,\ldots,f_d)}(S)
\ge e_{\mathfrak n}(S)\prod_i\delta_i.
\]

Für die benötigte Gleichheit genügt bereits, dass die Anfangsformen
\(f_1^*,\ldots,f_d^*\) ein homogenes Parametersystem in
\(\operatorname{gr}_{\mathfrak n}S\) bilden:

\[
\ell_S(S/(f))=e_{\mathfrak n}(S)\prod_i\delta_i.
\]

Bei quasi-unmixed \(S\) ist diese Gleichheit zur homogeneous-s.o.p.-Bedingung
äquivalent. Eine homogene reguläre Folge ist hinreichend, aber nicht
notwendig. Primärquelle: Boda–Schenzel, Lemma 3.1, Theorem 5.1 und
Corollary 5.3, https://arxiv.org/abs/1702.03704. Die stärkere
Formideal-/Regularitätsaussage steht bei Valabrega–Valla, Proposition 2.1,
Theorem 2.3 und Corollary 2.7,
https://doi.org/10.1017/S0027763000018225.

## 2. Korrigierte Oberrichtung für die HCT-Order

Sei \((\mathcal O,\pi)\) ein DVR und \((A,\mathfrak m)\) eine endliche flache
lokale \(\mathcal O\)-Algebra. Existiert eine lokale Surjektion

\[
S/(f_1,\ldots,f_d)\twoheadrightarrow A/\pi A,
\]

dann folgt, mit intrinsischen Modullängen,

\[
e_{\mathfrak m}(A)
\le e_{(\pi)}(A)
=\ell_A(A/\pi A)
\le \ell_S(S/(f))
=e_{\mathfrak n}(S)\prod_i\delta_i.
\]

Für die Oberrichtung genügen also Surjektion und initiales homogenes
Parametersystem. Eine Isomorphie \(A/\pi A\simeq S/(f)\), \(R=T\) oder
volle Anfangsform-Regularität sind stärker als nötig. Eine
\(k\)-Vektorraumaussage darf nur bei explizit gebundenem gemeinsamen
Restkörper verwendet werden.

Unter der bereits projektintern bewiesenen Identität

\[
\mu^{\mathrm{HCT}}_{E,q}
=e_{\mathfrak m_{E,q}}(A_{E,q})-1
\]

liefert dies bedingt

\[
\mu^{\mathrm{HCT}}_{E,q}
\le e_{\mathfrak n}(S)\prod_i\delta_{i,E,q}-1.
\]

Der Faktor \(e_{\mathfrak n}(S)\) darf nicht allein aus einem lokalen
Breuil–Mézard-Einser bei \(q\) gestrichen werden. Gee–Kisin,
Proposition 5.4.4, enthält auch die lokalen Faktoren an \(v\nmid q\).

## 3. Was Standardpatching nicht liefert

Gee–Kisin konstruieren \(S_\infty\to R_\infty\), den
Augmentationskern \(\mathfrak a\), ein über \(S_\infty\) freies
\(M_\infty\) und eine Surjektion

\[
R_\infty/\mathfrak aR_\infty\twoheadrightarrow R_{\mathscr D}.
\]

Dies liefert reguläre Parameter auf der Quellseite und Modulregularität,
aber keine Aussage, dass ihre Bilder in
\(\operatorname{gr}_{\mathfrak n}(R_\infty/\pi)\) ein homogenes
Parametersystem bilden. Belege: Gee–Kisin, §§4.3, 5.3.4–5.3.5 und 5.4.1,
https://arxiv.org/html/1208.3179; für klassische Taylor–Wiles-Kriterien
Fujiwara, Definition 4.1 und Theorem 4.2,
https://arxiv.org/abs/math/0602606.

## 4. Exaktes Gegenmodell gegen den automatischen Patching-Pfeil

Für jedes \(N\ge2\) betrachte

\[
k[[u,v]]\longrightarrow k[[x,y]],\qquad
u\longmapsto x,\quad v\longmapsto x+y^N.
\]

Der Zielring ist frei vom Rang \(N\) über dem Quellring. Die Bilder

\[
f_1=x,\qquad f_2=x+y^N
\]

bilden ein reguläres Parametersystem und haben beide
\(\mathfrak m\)-Ordnung 1. Ihre Anfangsformen sind jedoch \(x,x\), also kein
homogenes Parametersystem. Der Quotient ist

\[
k[[x,y]]/(x,x+y^N)\simeq k[[y]]/(y^N)
\]

und hat Länge \(N\), während
\(e_{\mathfrak m}(k[[x,y]])\delta_1\delta_2=1\).

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-515**
> Terminologisch sind (x,x+y^N) für N≥2 eine reguläre Folge und ein
> Parametersystem, aber kein reguläres Parametersystem im Sinn minimaler
> Erzeuger des maximalen Ideals (x,y). Der Quotient und seine Länge N
> bleiben unverändert; die korrekte Initial-h.s.o.p.-Fassung in §1 gilt.
> **Beleg:** [P12-Detailreview](../../../../.RH/ROUTENINVENTUR_P12_DETAILREVIEW_2026-09-06.md).


Der lokale Prüfer
<local-env>/.codex/.tmp/abc_tangent_cone_counterexample_20260901/verify_nontransverse_parameter_cut.py
mit SHA-256
0029048a32cca021b823329dca12592a0bcc2de7e52c9740d9b1772819fda7f9
bestätigt die Fälle \(N=2,3,5,8,13\) und meldet
PASS_COUNTEREXAMPLE_FAMILY. Damit ist nur der automatische Schluss
Patching-Freiheit/CI/Regulärfolge \(\Rightarrow\) initiales h.s.o.p.
widerlegt, nicht der korrigierte bedingte Parameterschnittsatz.

## 5. Exakte offene Objektkette

Für den fixierten Frey-Vertrag fehlt weiterhin die typengenaue Kette

\[
R_{\infty,E,q}/\mathfrak aR_{\infty,E,q}
\twoheadrightarrow R_{\mathscr D(E,q)}
\twoheadrightarrow \mathbb T_{\mathscr D(E,q)}^{\mathrm{away}}
\twoheadrightarrow A_{E,q}.
\]

\(\mathscr D(E,q)\) muss Determinante, kristallinen/Barsotti–Tate-Typ bei
\(q\), die minimalen oder Steinberg-Typen bei \(\ell\mid N_E\), das
Same-Level-/New-Label \(\kappa_\tau(E)\) und den ganzen residualen Block
binden. Der erste noch unbelegte projektspezifische Pfeil ist die Surjektion
auf die konkret definierte Away-/New-Order \(A_{E,q}\).

## 6. Neu-Ranking und Sprungregel

1. **HSM–BM–Taylor–Wiles bleibt knapp Rang 1**, nun in der schwächeren und
   korrekten Form: typisierter Away-Quotient plus initiales homogenes
   Parametersystem.
2. **Kleinstes nächstes Gate:** Für einen fixierten Vertragsfall
   \(R_{\mathscr D(E,q)}\twoheadrightarrow A_{E,q}\) auf allen gezählten
   charakteristisch-nulligen Zweigen prüfen.
3. Ein Zweig mit falscher Determinante, falschem \(q\)-kristallinem Typ,
   falschem Steinbergtyp oder falschem New-/Same-Level-Label widerlegt genau
   diesen Ast und löst den sofortigen Sprung zum direkten
   Vollfaser-Differenzmodul-/Schichtenradikalweg aus.
4. Besteht das Typing, ist als nächstes nur

\[
\sqrt{(f_1^*,\ldots,f_d^*)}
=(\operatorname{gr}_{\mathfrak n}S)_+
\]

zu prüfen; volle Anfangsform-Regularität ist nicht erforderlich.

Die gewichtete familienuniforme Abschätzung bleibt danach separat offen.
