# K2 — Lokalisierter Nakayama-Kopf als β-Gate und Umgehung der globalen Gradbarriere

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Inventurhinweis P13 (2026-09-06): Ein neuer kommentierter Nachtrag K-533; ursprüngliche Aussagen nur mit dessen Präzisierung lesen.**

**Datum:** 2026-08-27 00:56 CEST
**Status:** Exakte lokale Generatorformel, Zweigmassenmajorante und Implikation `(LSQG) ⇒ β` BEWIESEN; familienuniformes `(LSQG)` für die tatsächlichen HCT-Hecke-Ordnungen OFFEN.
**Scope:** Die ausgewählte Away-Hecke-Order `A_E`, ihre Normalisierung `B_E`, der Quotient `G_E=B_E/A_E` und das maximale Ideal des Frey-Restcharakters.
**Claim-Grenze:** Der Satz reduziert die offene β-Pflicht auf die lokalen Köpfe an den tatsächlich relevanten Frey-Idealen. Er beweist keine familienuniforme Schranke für diese Köpfe und damit weder β unbedingt noch α oder abc. Die endlichen Fixtures prüfen die formalisierte Schnittstelle, nicht den allgemeinen Satz und keine tatsächliche HCT-Familie. Kein Paper-Build, Upload, Release oder Registerbooking.

## 1. Ausgangspunkt

Fixiere ein Vertragsmitglied `E`. Wie in der SQG-Notiz seien

\[
 A=A_E\subseteq B=B_E,
 \qquad G=G_E=B/A,
\]

die ausgewählte Away-Hecke-Order, ihre Normalisierung und der endliche
Normalisierungsquotient. Für `q∈Q_τ(E)` sei

\[
 \bar\theta_{E,q}:A\longrightarrow\mathbf F_q
\]

der Restcharakter des rationalen Frey-Zweigs und

\[
 \mathfrak m=\mathfrak m_{E,q}:=\ker(\bar\theta_{E,q}).
\]

Damit ist `A/𝔪=F_q`. Der bisherige globale SQG-Kopf war

\[
 d_q(G)=\dim_{\mathbf F_q}(G/qG).
\]

Er enthält alle maximalen Ideale von `A` über `q`, auch wenn sie nicht über
dem Frey-Restcharakter liegen. Für die tatsächlichen Ausnahmezweige genügt
der wesentlich schärfer lokalisierte Kopf

\[
 \mu_{E,q}
 :=\dim_{\mathbf F_q}
 \frac{G_{\mathfrak m}}{\mathfrak mG_{\mathfrak m}}.
 \tag{1}
\]

Nach Nakayama ist `μ_(E,q)` zugleich die minimale Zahl von Erzeugern des
endlichen `A_𝔪`-Moduls `G_𝔪`.

## 2. Satz: exakte lokale Faserformel

### Satz 1

Für jedes `q∈Q_τ(E)` gilt exakt

\[
 \boxed{
 \mu_{E,q}
 =\dim_{\mathbf F_q}
   \left(B_{\mathfrak m}/\mathfrak mB_{\mathfrak m}\right)-1.}
 \tag{2}
\]

### Beweis

Lokalisieren der rechtsexakten Folge

\[
 A\longrightarrow B\longrightarrow G\longrightarrow0
\]

bei `𝔪` und anschließendes Tensorieren mit
`k=A_𝔪/𝔪A_𝔪=F_q` ergibt die rechtsexakte Folge

\[
 k\longrightarrow
 B_{\mathfrak m}/\mathfrak mB_{\mathfrak m}
 \longrightarrow
 G_{\mathfrak m}/\mathfrak mG_{\mathfrak m}
 \longrightarrow0.
 \tag{3}
\]

Die erste Abbildung ist eine unitale Abbildung aus dem Körper `k` in die
nichtverschwindende endliche `k`-Algebra
`B_𝔪/𝔪B_𝔪`. Ihr Kern ist daher null und ihr Bild ist genau die
eindimensionale skalare Gerade. Dimensionsvergleich in (3) beweist (2).
`□`

Die Subtraktion um eins ist wesentlich: Sie entfernt den gemeinsamen
rationalen Frey-Skalarzweig. Ohne diese skalare Bildgerade würde die lokale
Faserdimension die gesuchte Ausnahmeverzweigung systematisch um eins
überschätzen.

## 3. Lokale Zweigkette und β-Gate

Sei wie bisher

\[
 w_E(q)=
 \sum_{([g],\lambda)\in P_q^{\mathrm{exc}}}
 [k_\lambda:\mathbf F_q]
\]

das restgradgewichtete Maß der nicht-Freyschen Zweige, und sei `b(E,q)` die
Gesamtzahl der relevanten Zweige einschließlich des Frey-Zweigs. Die
semisimple Quotientenfaser von
`B_𝔪/𝔪B_𝔪` enthält den rationalen Restkörper mit Dimension eins und alle
tatsächlich über `𝔪` liegenden Ausnahme-Restkörper. Mögliche ramifizierte
oder nilpotente Faserlänge kann die Dimension nur vergrößern. Daher liefert
(2)

\[
 b(E,q)-1\leq w_E(q)\leq\mu_{E,q}.
 \tag{4}
\]

Außerdem ist die natürliche Abbildung

\[
 G/qG\longrightarrow
 G/\mathfrak mG
 \cong G_{\mathfrak m}/\mathfrak mG_{\mathfrak m}
 \tag{5}
\]

surjektiv. Sie faktorisiert, weil `q∈𝔪`; die letzte Identifikation gilt,
weil jedes Element von `A\setminus𝔪` auf dem `A/𝔪`-Vektorraum
`G/𝔪G` bereits als ein von null verschiedener Skalar und damit invertierbar
wirkt. Folglich

\[
 \boxed{b(E,q)-1\leq w_E(q)\leq\mu_{E,q}\leq d_q(G_E).}
 \tag{6}
\]

Da jedes `q∈Q_τ(E)` mindestens einen Ausnahmezweig besitzt, ist
`μ_(E,q)≥1`. Somit gilt

\[
 \begin{aligned}
 \operatorname{Mass}_E
 &=\sum_{q\in Q_\tau(E)} b(E,q)\log q\\
 &\leq\sum_{q\in Q_\tau(E)}(\mu_{E,q}+1)\log q\\
 &\leq2\sum_{q\in Q_\tau(E)}\mu_{E,q}\log q.
 \end{aligned}
 \tag{7}
\]

Damit genügt das lokalisierte Gate

\[
 (\mathrm{LSQG})\qquad
 \sum_{q\in Q_\tau(E)}\mu_{E,q}\log q=o(\log N_E)
 \tag{8}
\]

entlang jeder Folge mit `N_E→∞`, um β zu beweisen. Gegenüber `(SQG)` ist
dies keine neue Behauptung über die tatsächliche Familie, sondern eine echt
schärfere hinreichende Zielgröße: `(SQG)` impliziert `(LSQG)` durch (6),
die Umkehrung ist im Allgemeinen falsch.

## 4. Die globale Gradbarriere verschwindet aus diesem Gate

Das H1--H4-Faserproduktmodell der Gradbarriere macht die Trennung exakt.
Für

\[
 A_k=\mathbf Z\times_{\mathbf F_5}\mathcal O_{K_k}
 \subset B_k=\mathbf Z\times\mathcal O_{K_k},
 \qquad [K_k:\mathbf Q]=2^k,
\]

mit einer vollständig zerfallenden ausgewählten Primstelle über `5` gilt

\[
 B_k/A_k\cong\mathbf F_5.
\]

Am gemeinsamen maximalen Ideal ist die lokale Faser

\[
 (B_k)_{\mathfrak m}/\mathfrak m(B_k)_{\mathfrak m}
 \cong\mathbf F_5\times\mathbf F_5,
\]

also nach (2)

\[
 \mu_{k,5}=2-1=1
\]

für jedes `k`, obwohl der globale Koeffizientenkörpergrad `2^k` unbeschränkt
wächst. Das frühere Modell bleibt daher eine scharfe Barriere gegen das
Ersetzen eines archimedischen Normexponenten durch lokale Zweigdaten. Es ist
aber keine Barriere für `(LSQG)`: Der für β relevante lokale Kopf sieht nur
die Faser über dem Frey-Ideal und nicht alle globalen Einbettungen.

Damit wird die GRH-/Gradroute nicht widerlegt, aber als primärer β-Weg
depriorisiert. Ihr polylogarithmischer, `S`-vermeidender Hecke-Trenner bleibt
als Hilfswerkzeug korrekt; das zusätzliche globale Partitionsgrad-Gate ist
für den lokalisierten Nakayama-Weg nicht erforderlich.

## 5. Die wirkliche Resthürde bleibt lokal und quantitativ

Die Lokalisierung allein beweist keine kleine Generatorzahl. Im
Vandermonde-Modell

\[
 A_{q,r}=\mathbf Z_q[X]/\prod_{i=0}^{r-1}(X-iq)
 \subset B_{q,r}=\mathbf Z_q^r
\]

ist `A_(q,r)` lokal, eine Gorenstein-Hypersurface und ein vollständiger
Durchschnitt; seine relative Tangentialdimension ist eins. Trotzdem gilt

\[
 B_{q,r}/\mathfrak mB_{q,r}\cong\mathbf F_q^r,
 \qquad \mu_{q,r}=r-1.
 \tag{9}
\]

Also folgen weder eine uniforme Schranke für `μ_(E,q)` noch `(LSQG)` aus
H1--H4, einer Tangentialrichtung, Complete-Intersection- oder
Gorenstein-Struktur. Offen bleibt ein tatsächlich Hecke-spezifischer Satz,
der den lokalen Restfaser-Kopf am Frey-Ideal kontrolliert und seine Beiträge
familienweit gewichtet sublogarithmisch aggregiert. Mögliche Träger sind ein
lokales modulares Multiplizitätsprofil, die Zahl der Frey-kongruenten
charakteristisch-nulligen Lifts oder eine direkte Schranke für die Dimension
der lokalen Hecke-Faser.

## 6. Verbindung zum tatsächlichen `q=3863`-Träger

Die aktuelle Reyssat-Pipeline berechnet einen tatsächlichen eingeschränkten
Hecke-Operator und ein synchronisiertes Krylov-Transcript auf der
288-dimensionalen Zelle. Jeder unabhängig verifizierte Transcript-Rang
`r_tr` liefert bereits

\[
 d_{3863}(G_E)\leq288-r_{\mathrm{tr}}
\]

und daher durch (6) auch

\[
 \mu_{E,3863}\leq288-r_{\mathrm{tr}}.
 \tag{10}
\]

Der Lauf ist somit ein tatsächlicher endlicher Test des neuen lokalen
Zielparameters, sobald sein Paket die unveränderte fail-closed
Akzeptanzschicht passiert. Er kann jedoch nur das feste Reyssat-Mitglied
behandeln und keinen familienuniformen `(LSQG)`-Satz ersetzen.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-533**
> Für (10) sind unabhängig vom historischen Pipeline-Status die
> Annihilation von (A∩qB)/qA auf dem Modulträger und rank(B)=288
> für den gebundenen Quotienten nötig. Bei größerer Zelle beziehen sich
> diese Pflichten auf C_Zelle und B_Zelle; zusätzlich braucht es
> den gerichteten Vollfasertransfer G_Zelle↠G_HCT. Ein wahrer
> Operatorreplay allein genügt nicht (Gegenprobe in P13).
> Die lokale Nakayama-Formel und die Massenkette bleiben gültig.
> Die subtrahierte Eins ist die gemeinsame diagonale Skalarbildgerade,
> nicht das isolierte Entfernen eines direkten Frey-Faktors.
> **Beleg:** [P13-Detailreview](../../../../.RH/ROUTENINVENTUR_P13_DETAILREVIEW_2026-09-06.md).


## 7. Endliche Verifikation

Der vorregistrierte Verifikator prüft die exakten Dimensionsidentitäten an
diagonalen Klebemodellen, gewichteten Restgradprofilen mit zusätzlicher
nilpotenter Faserlänge, Produktlokalisierungen, reinen Tiefenmodellen, dem
multiquadratischen Gradbarrierenmodell und der Vandermonde-Barriere. Zwei
unmittelbare Läufe auf dem local compute server waren byteidentisch grün:

- `420/420` Fixture- und Bindungschecks PASS;
- `8/8` vorregistrierte Fehlmutationen verworfen;
- Payload-SHA-256
  `5da9236624f199a6928957b2d2fa7aee38a1721fdccdce68622f90059fafa54d`;
- Ergebnis-SHA-256
  `321027b52a22cd37805bc1266ca42c0dede81909581a3a9d9a0c8f79b6c8f4c2`.

Diese Rechnungen sind Konsistenz- und Regressionsbelege. Der Beweis von
Satz 1 und der Kette (6) ist die obige Modulrechnung.

Der deterministische Academic-Writing-Toolkit-Review des siebenabsätzigen
Prosakerns meldete `issue_count=0`. Ein vorangehender Voll-Markdown-Scan
markierte 21 kurze Formel-, Überschrifts- und Listenabsätze; er wurde wegen
des falschen Eingabetyps nicht als Prosareview gewertet. Beide Prüfungen
sind keine mathematische Evidenz.

**Vertrag:**
`_compute-contracts/K2_LOCALIZED_NAKAYAMA_SQG_GATE_V1_2026-08-27.json`
SHA-256:
`783c54e1d5e73abad543437262c9a3fbc6fd0b0179284134ba1e38440f486c8d`

**Prüfer:**
`_scripts/verify_k2_localized_nakayama_sqg_gate.py`
SHA-256:
`fe541826429cc265b50df55007065c54c02f4b2e3df291d088bfe4417a362c65`

**Ergebnis:**
`_results/k2_localized_nakayama_sqg_gate_verify_2026-08-27.json`
SHA-256:
`321027b52a22cd37805bc1266ca42c0dede81909581a3a9d9a0c8f79b6c8f4c2`

## 8. Quellen- und Vorstufenbindung

- Stacks Project, Nakayama-Lemma, Tag `00DV`:
  https://stacks.math.columbia.edu/tag/00DV
- Stacks Project, Lokalisierung und Exaktheit, Tag `00CM`:
  https://stacks.math.columbia.edu/tag/00CM
- Stacks Project, Tensorprodukte und Rechtsexaktheit, Tag `00CV`:
  https://stacks.math.columbia.edu/tag/00CV
- `_proof-notes/K2_SQUAREFREE_NORMALIZATION_GENERATOR_PROFILE_BETA_GATE_V1_2026-08-26.md`;
- `_proof-notes/K2_RESIDUAL_IMAGE_CORANK_AND_RANK_ENVELOPE_SQG_GATE_V1_2026-08-26.md`;
- `_proof-notes/K2_H1_H4_LOCAL_BRANCH_GLOBAL_DEGREE_INDEPENDENCE_BARRIER_V1_2026-08-26.md`;
- `_proof-notes/K2_ONE_RELATIVE_TANGENT_DIRECTION_ARBITRARY_SQG_HEAD_VANDERMONDE_BARRIER_V1_2026-08-26.md`;
- `_proof-notes/K2_COMMON_TWIST_GRH_S_AVOIDANCE_BETA_GATE_V1_2026-08-26.md`.

## 9. Verdikt

```text
LOCALIZED_NAKAYAMA_NUMBER_EQUALS_LOCAL_NORMALIZATION_FIBER_DIMENSION_MINUS_ONE;
EXCEPTIONAL_BRANCH_WEIGHT_IS_BOUNDED_BY_THE_FREY_LOCAL_HEAD;
FREY_LOCAL_HEAD_IS_A_QUOTIENT_OF_THE_GLOBAL_Q_HEAD;
LOCALIZED_SQG_IMPLIES_BETA;
UNBOUNDED_GLOBAL_COEFFICIENT_DEGREE_CAN_COEXIST_WITH_LOCAL_MU_EQUAL_ONE;
GLOBAL_DEGREE_ROUTE_IS_AUXILIARY_NOT_REQUIRED_FOR_THE_LOCALIZED_GATE;
VANDERMONDE_MODEL_LEAVES_THE_HECKE_SPECIFIC_LOCAL_MULTIPLICITY_GATE_OPEN;
ACTUAL_Q3863_PIPELINE_CAN_BOUND_ONE_LOCAL_HEAD_AFTER_INDEPENDENT_ACCEPTANCE;
FAMILY_UNIFORM_LSQG_BETA_ALPHA_ABC_AND_RH_REMAIN_OPEN
```
