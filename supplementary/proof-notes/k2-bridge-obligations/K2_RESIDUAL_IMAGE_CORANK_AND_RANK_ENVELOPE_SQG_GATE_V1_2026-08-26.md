# K2 — Residualbild-Korank und Ranghülle des SQG-Gates

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-26 09:56 CEST
**Status:** Exakte Residualbild-Korankformel für den SQG-Kopf und scharfe Ranghülle BEWIESEN; die nötige familienuniforme Hecke-Kontrolle bleibt offen.
**Claim-Grenze:** Der Satz reformuliert den ausgewählten SQG-Kopf exakt und schärft die Zweigmassenmajorante. Er beweist keine familienuniforme Untergrenze für das Residualbild, keine Rang-/Ausnahmeprimschranke und damit weder SQG für die tatsächliche HCT-Familie noch ein unbedingtes β, α oder abc. Kein Paper-Build, Upload, Release oder Registerbooking.

## 1. Ausgangspunkt

Für eine Inklusion von Ordnungen gleichen Ranges

\[
 A\subseteq B,\qquad
 R=\operatorname{rank}_{\mathbb Z}A
  =\operatorname{rank}_{\mathbb Z}B,
 \qquad G=B/A\ \text{endlich},
 \tag{1}
\]

hat die vorangehende SQG-Notiz die lokale Generatorzahl

\[
 d_q(G)=\dim_{\mathbb F_q}(G/qG)
 \tag{2}
\]

und das gewichtete Profil
\(\Gamma(G)=\sum_qd_q(G)\log q\) verwendet. Offen blieb, welche
quantitative Eigenschaft einer tatsächlichen Hecke-Order \(d_q(G)\)
kontrolliert.

Die Vandermonde-Barriere zeigt bereits, dass relative Tangentialdimension,
absolute Kotangentialdimension, Spezialfasersockel, Hypersurface,
Complete Intersection und Gorensteinheit allein nicht genügen. Die
folgende Formel identifiziert nun exakt die noch fehlende quantitative
Spezialfasergröße.

## 2. Exakte Residualbild-Korankformel

Definiere für jede Primzahl \(q\)

\[
 \rho_q(A\subset B)
 :=
 \dim_{\mathbb F_q}
 \operatorname{im}\!\left(
   A/qA\longrightarrow B/qB
 \right).
 \tag{3}
\]

Tensoriert man die rechtsexakte Folge

\[
 A\longrightarrow B\longrightarrow G\longrightarrow0
\]

mit \(\mathbb F_q\), so erhält man die rechtsexakte Folge

\[
 A/qA\longrightarrow B/qB
 \longrightarrow G/qG\longrightarrow0.
 \tag{4}
\]

Da \(B\) frei vom Rang \(R\) ist, besitzt \(B/qB\) Dimension \(R\).
Der Kern der letzten Abbildung ist genau das Bild der ersten. Deshalb gilt
ohne Glattheits-, Gorenstein- oder Tangentialhypothese exakt

\[
 \boxed{
 d_q(B/A)=R-\rho_q(A\subset B).
 }
 \tag{5}
\]

Verwendet wird nur die Rechtsexaktheit des Tensorprodukts; eine
Standardreferenz ist das Stacks Project,
[Tag 00CV](https://stacks.math.columbia.edu/tag/00CV).
Die Interpretation von \(d_q\) als minimale lokale Generatorzahl ist die
übliche Nakayama-Aussage; siehe
[Tag 00DV](https://stacks.math.columbia.edu/tag/00DV).

Weil die Inklusion unital ist, enthält das Bild in (3) stets die von
\(1_B\) erzeugte Gerade. Somit

\[
 1\leq\rho_q(A\subset B)\leq R,
 \qquad
 0\leq d_q(B/A)\leq R-1.
 \tag{6}
\]

Falls \(q\) den endlichen Quotienten \(G\) tatsächlich trägt, ist
\(d_q(G)\geq1\), also \(\rho_q\leq R-1\).

## 3. Anwendung auf die ausgewählte HCT-Hecke-Order

Für ein Vertragsmitglied \(E\) seien wie in den Vorstufen

\[
 A_E=A_{E,Q}\subseteq
 B_E=B_{E,Q}
 =\mathbb Z\times\prod_{g\in\mathcal G_E}\mathcal O_g,
 \qquad
 G_E=B_E/A_E.
 \tag{7}
\]

Setze

\[
 R_E=\operatorname{rank}_{\mathbb Z}B_E
 =1+\sum_{g\in\mathcal G_E}[K_g:\mathbb Q]
 =1+r_Q
 \tag{8}
\]

und

\[
 \rho_E(q)
 :=
 \dim_{\mathbb F_q}
 \operatorname{im}(A_E/qA_E\to B_E/qB_E).
 \tag{9}
\]

Dann liefert (5) für jede Primzahl

\[
 d_q(G_E)=R_E-\rho_E(q).
 \tag{10}
\]

Für \(q\in Q_\tau(E)\) hat die SQG-Vorstufe bereits die kanonische
Surjektion auf die tatsächlichen Ausnahmezweig-Restklassenräume bewiesen.
Mit

\[
 w_E(q)
 =\sum_{([g],\lambda)\in P_q^{\mathrm{exc}}}
   [k_\lambda:\mathbb F_q]
\]

gilt daher

\[
 b(E,q)-1
 \leq w_E(q)
 \leq d_q(G_E)
 =R_E-\rho_E(q).
 \tag{11}
\]

Dies ist eine exakte quantitative Erhaltungsschranke:

\[
 \boxed{
 w_E(q)+\rho_E(q)\leq R_E.
 }
 \tag{12}
\]

Viele oder restgradschwere Ausnahmezweige erzwingen also einen entsprechend
großen Korank des tatsächlichen residualen Hecke-Bildes in der
Normalisierung. Qualitative lokale Ringeigenschaften liefern keine
Untergrenze für \(\rho_E(q)\); genau hier liegt die verbliebene
Hecke-spezifische Pflicht.

## 4. Geschärfte Zweigmassenmajorante

Definiere das auf die tatsächliche Ausnahmeprimmenge beschränkte Profil

\[
 \Gamma_Q(G_E)
 :=
 \sum_{q\in Q_\tau(E)}d_q(G_E)\log q.
 \tag{13}
\]

Aus (11) folgt koeffizientenweise

\[
 b(E,q)\leq d_q(G_E)+1
 =R_E-\rho_E(q)+1.
 \tag{14}
\]

Daher gilt schärfer als die bisher gebuchte Faktor-zwei-Hülle

\[
 \boxed{
 \operatorname{Mass}_E
 \leq
 \Gamma_Q(G_E)
 +\log\operatorname{rad}(Q_\tau(E)).
 }
 \tag{15}
\]

Mit (10) ist dies gleichbedeutend mit

\[
 \operatorname{Mass}_E
 \leq
 \sum_{q\in Q_\tau(E)}
 \bigl(R_E-\rho_E(q)+1\bigr)\log q.
 \tag{16}
\]

Da \(\rho_E(q)\geq1\), folgt die gröbere, aber unmittelbar quantitative
Ranghülle

\[
 \boxed{
 \operatorname{Mass}_E
 \leq
 R_E\log\operatorname{rad}(Q_\tau(E)).
 }
 \tag{17}
\]

Für jedes \(q\in Q_\tau(E)\) gilt wegen eines tatsächlichen
Ausnahmezweigs \(d_q(G_E)\geq1\). Deshalb ist
\(\log\operatorname{rad}(Q_\tau(E))\leq\Gamma_Q(G_E)\), und (15) impliziert
wieder die ältere Schranke
\(\operatorname{Mass}_E\leq2\Gamma_Q(G_E)\leq2\Gamma(G_E)\).
Der neue Satz widerspricht der Vorstufe also nicht, sondern legt ihren
exakten additiven Primträgersockel und den Residualbild-Korank offen.

## 5. Zwei präzise hinreichende Restgates

Die Residualbildform isoliert das engere hinreichende Gate

\[
 \sum_{q\in Q_\tau(E)}
 \bigl(R_E-\rho_E(q)+1\bigr)\log q
 =o(\log N_E).
 \tag{RIG}
\]

Unter (RIG) folgt β unmittelbar aus (16). Eine stärkere, ausschließlich
auf Rang und Ausnahmeprimträger reduzierte Bedingung ist

\[
 R_E\log\operatorname{rad}(Q_\tau(E))
 =o(\log N_E).
 \tag{RRG}
\]

Auch (RRG) impliziert β. Keine der beiden Bedingungen wird hier für die
tatsächliche Familie bewiesen.

Die beiden möglichen arithmetischen Angriffsrichtungen sind jetzt sauber
getrennt:

1. **Residualbild-Route:** Zeige, dass \(\rho_E(q)\) im gewichteten Mittel
   nahe bei \(R_E\) liegt. Dafür braucht man echte mod-\(q\)-Hecke-
   Separations- oder Multiplizitätsinformation.
2. **Rang-/Trägerroute:** Kontrolliere zugleich den gesamten
   Ausnahmeorbitgrad \(R_E-1=r_Q\) und
   \(\operatorname{rad}(Q_\tau(E))\).

Eine Schranke nur für Kongruenztiefen ist für (RIG) weiterhin irrelevant.

## 6. Schärfe und Konsistenz mit der Vandermonde-Barriere

Für

\[
 A_{q,r}=\mathbb Z_q[X]\Big/
 \left(\prod_{i=0}^{r-1}(X-iq)\right)
 \subseteq B_{q,r}=\mathbb Z_q^r
\]

hat die Vorstufe gezeigt, dass modulo \(q\) nur die diagonale
Konstantengerade getroffen wird. Also

\[
 R=r,\qquad \rho_q=1,\qquad d_q(B/A)=r-1.
 \tag{18}
\]

Damit ist die unitale Ranghülle (6) für jedes \(r\) scharf. Zugleich
besitzt \(A_{q,r}\) nur eine relative Tangentialrichtung und ist ein
Gorenstein-Hypersurface. Die Vandermonde-Barriere wird durch (5) somit
präzisiert: Nicht die Tangentialdimension, sondern der Rang des
**tatsächlichen Bildes** \(A/qA\to B/qB\) ist die relevante Größe.

Am anderen Extrem \(A=B\) gilt \(\rho_q=R\) und \(d_q=0\).
Beim reinen Tiefenmodell
\(\{(x,y):y-x\in q^k\mathbb Z_q\}\subset\mathbb Z_q^2\)
gilt unabhängig von \(k\):
\(\rho_q=1\), \(d_q=1\). Die Formel trennt daher wie gewünscht
Kleberichtungen von ihrer \(q\)-adischen Tiefe.

## 7. Exakter Prüfer, Review und Beweisgrenze

Der Academic-Writing-Toolkit-Vollmarkdownlauf meldete 24 ausschließlich
formatbedingte Kurzabsatzhinweise an Überschriften und Displayformeln. Der
separate Review des 6.793 Zeichen langen zusammenhängenden Prosagangs
meldete issue_count=0 und keinen Argumentlogikfehler.

Der statische Prüfer rekonstruiert (5) für ganzzahlige
Vollrang-Inklusionsmatrizen durch exakte Gauß-Elimination modulo \(q\).
Er prüft Identitäts-, Tiefen-, gemischte und fünf Vandermonde-Fixtures,
die HCT-Zweigendimensionskette, die Ranghülle und zehn gezielte
Rückbaumutationstypen.

Der erste Prüferlauf bestand 74/74 Sachchecks, tötete aber nur 9/10
Kontrollmutationen: Das gewählte Fixture für den ausgelassenen
\(\log\operatorname{rad}Q\)-Summanden erfüllte zufällig \(b=d_q\) statt
der scharfen Möglichkeit \(b=d_q+1\). Das ergänzte scharfe Fixture ließ
im zweiten Lauf 77/77 Sachchecks bestehen, verschob aber einen anderen
Mutationstest auf ein Gleichheitsfixture; erneut 9/10. Vor einem PASS
wurden deshalb das scharfe Fixture beibehalten und der zweite Test
namenstatt positionsgebunden. Satz, Formeln und Claim-Grenze blieben in
beiden Reparaturen unverändert.

**Prüfer:**
_scripts/verify_k2_residual_image_corank_sqg_gate.py
SHA-256:
8023a78aa4fd12efbe006bb0a92a152402e6dc9a544425f2bb26bcc252a30eb4

**Ergebnisziel:**
_results/k2_residual_image_corank_and_rank_envelope_sqg_gate_verify_2026-08-26.json

Der Prüfer ersetzt nicht den allgemeinen Modulbeweis und liest keine
tatsächlichen Hecke-Algebren aus. Insbesondere beweist er keine
familienuniforme Untergrenze für \(\rho_E(q)\), keine RRG-Schranke,
kein SQG für die tatsächliche HCT-Familie und kein β.

## 8. Verdikt

    SQG_HEAD_EQUALS_RESIDUAL_NORMALIZATION_IMAGE_CORANK;
    D_Q_OF_B_OVER_A_EQUALS_RANK_B_MINUS_RHO_Q;
    ACTUAL_BRANCH_RESIDUE_WEIGHT_PLUS_RHO_Q_AT_MOST_R_E;
    MASS_E_LE_GAMMA_Q_PLUS_LOG_RAD_Q;
    MASS_E_LE_R_E_TIMES_LOG_RAD_Q;
    VANDERMONDE_FAMILY_ATTAINS_THE_RANK_ENVELOPE;
    ACTUAL_HECKE_RESIDUAL_IMAGE_AND_RANK_GROWTH_OPEN;
    SQG_FOR_ACTUAL_HCT_FAMILY_OPEN;
    β, α und abc bleiben offen
