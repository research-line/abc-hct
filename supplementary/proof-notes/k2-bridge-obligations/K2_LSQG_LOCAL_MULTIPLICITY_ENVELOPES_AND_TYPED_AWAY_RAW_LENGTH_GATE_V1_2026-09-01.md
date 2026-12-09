# K2/LSQG: lokale Multiplizitätshüllen und Gate der typisierten Away-Rohlänge

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

MARKER: FORSCHER-RH-HMG-RSEED-ABC-LSQG-HSM-20260901T0712CEST
SCOPE: DRAFT__K2_Bridge_Obligations, HSM-LSQG, Frey-lokale Away-Order
GLOBAL_GOAL: active
EVENT_A: PROVED_LOCAL — abstrakte lokale Längen- und Modulhüllen
EVENT_B: BLOCKED_INPUT — Anwendung auf einen realen HCT-Vertragsfall

RANK_1: HSM-TYPED-AWAY-RAW-LENGTH
NEXT_GATE: LSQG-LOCAL-MULT-1A — TYPED-AWAY-RAW-LENGTH für genau ein reales Paar (E,q)
JUMP_IF: Die typisierte Surjektion scheitert auf einem gezählten Zweig, Restkörper oder lokalen Typ; dann sofort zum direkten Vollfaser-Differenzmodul-/Schichtenradikalweg springen
CLAIM_BOUNDARY: Bewiesen sind abstrakte lokale Hüllen und Gegenmodelle. Kein realer q3863-Wert, keine familienuniforme LSQG-, beta-, alpha-, K2- oder abc-Aussage
GUARD_READBACK: Vor Integration keine relevante fremde Sperre im Zielscope; eigener Team-Lock <compute-host> schützt Artefakte und Dokumentation bis zum Closeout
DOCUMENTATION: diese Proof-Note, zwei kanonische Prüfer, ein Ergebnisartefakt, Projektregister und abc-Routenkarte

## 1. Bereits geschlossene Schnittstelle

Die bestehende Normalisierungsidentität für eine eindimensionale reduzierte
lokale Order A mit endlicher Normalisierung B lautet

\[
\mu=\dim_k(B/\mathfrak mB)-1=e_{\mathfrak m}(A)-1.
\]

Beleg ist
_proof-notes/K2_NORMALIZATION_HEAD_EQUALS_HILBERT_SAMUEL_MULTIPLICITY_MINUS_ONE_V1_2026-09-01.md,
SHA-256
8a84411bc03a852861abcee3226141ad9a7a491883e6400f42199c5257a37d73.
Damit ist das gewichtete LSQG-Ziel exakt ein Hilbert--Samuel-Ziel, aber noch
keine Abschätzung.

## 2. Erste Oberhülle: typisierter Parameterschnitt

Sei \((\mathcal O,\pi)\) ein DVR, A eine eindimensionale endliche flache
lokale \(\mathcal O\)-Algebra und S ein d-dimensionaler
Cohen--Macaulay-Lokalring. Existiert eine lokale restkörpererhaltende
Surjektion

\[
S/(f_1,\ldots,f_d)\twoheadrightarrow A/\pi A,
\]

dann gilt mit intrinsischen Längen

\[
\mu+1=e_{\mathfrak m}(A)
\le e_{(\pi)}(A)
=\ell_A(A/\pi A)
\le\ell_S(S/(f)).
\]

Sind die Anfangsformen \(f_1^*,\ldots,f_d^*\) ein homogenes
Parametersystem in \(\operatorname{gr}_{\mathfrak n}S\), so folgt weiter

\[
\ell_S(S/(f))
=e_{\mathfrak n}(S)\prod_i\delta_i,
\qquad
\delta_i=\operatorname{ord}_{\mathfrak n}(f_i),
\]

und daher

\[
\boxed{\mu\le e_{\mathfrak n}(S)\prod_i\delta_i-1.}
\]

Volles R=T, Isomorphie des Schnitts oder Regularität der Anfangsformen sind
für diese Oberrichtung stärker als nötig. Erforderlich bleiben aber die
typisierte Surjektion, ein gemeinsamer Restkörper und entweder die rohe
Schnittlänge oder die h.s.o.p.-Bedingung.

Die Korrektur und das Nichttransversalitätsmodell stehen in
_proof-notes/K2_TW_INITIAL_HSOP_CORRECTION_TYPED_AWAY_SURJECTION_AND_COUNTEREXAMPLE_V1_2026-09-01.md,
SHA-256
a5a80aa4d0896a5b3a5cda770b45f0460a1d22f395473a9fb7a55288f5a50ba6.

## 3. Zweite Oberhülle: voller Modul auf der Spezialfaser

Sei M ein eindimensionaler A-Modul mit vollem generischem Träger. Besitze M
auf jedem minimalen Zweig mindestens generischen Rang h und sei \(\pi\)
ein M-regulärer Parameter. Aus der Assoziativitätsformel und der
Monotonie der Multiplizität folgt

\[
h\,e_{\mathfrak m}(A)
\le e_{\mathfrak m}(M)
\le e_{(\pi)}(M)
=\ell_A(M/\pi M).
\]

Somit gilt bedingt

\[
\boxed{\mu\le \frac{\ell_A(M/\pi M)}{h}-1.}
\]

Diese Aussage verwendet die volle Spezialfaser \(M/\pi M\), nicht nur den
Kopf \(M/\mathfrak mM\). Im stärkeren endlichen Faserinterface
\(R=A/\pi A\) liefert eine treue Wirkung
\(R\hookrightarrow\operatorname{End}_k(V)\)

\[
\mu+1\le\dim_kR\le(\dim_kV)^2.
\]

Besitzt V zusätzlich einen treuen zyklischen Vektor, ist die Orbitabbildung
\(R\hookrightarrow V\) injektiv und

\[
\mu\le\dim_kV-1.
\]

Ohne Treue ist diese Schlussrichtung falsch.

## 4. Exakte Regressionen und Falsifizierer

Der kanonische Prüfer
_scripts/verify_lsqg_local_multiplicity_envelope_v1.py
hat SHA-256
f021c3850c07ef080d4dc2a4dcd9ce535d28df8f991420c9fc0d62267135f466.
Er meldet PASS_CONDITIONAL_ENVELOPE für 11 Vandermonde-, 7
Faserprodukt-, 12 Separator- und 5 Nichttransversalitätsfälle.

Insbesondere:

1. Die Vandermonde-Familie besitzt \(\mu=r-1\), obwohl der bloße Kopf eines
   freien Rang-eins-Moduls Dimension eins hat. Ein Bound nur durch
   \(\dim M/\mathfrak mM\) ist widerlegt.
2. In \(S=k[[x,y]]\) haben \(x\) und \(x+y^N\) beide Ordnung eins, aber
   \(S/(x,x+y^N)\) hat Länge N. Das Produkt der Ordnungen ist ohne
   initiales homogenes Parametersystem keine obere Rohlängenschranke.
3. Faserprodukt- und Separatorfälle bestätigen die Richtung der
   Rohlängenoberhülle, nicht ihre Verfügbarkeit im realen HCT-Fall.

Der zweite Prüfer
_scripts/verify_lsqg_faithful_module_interface_v1.py
hat SHA-256
6dffd5cd35109479f7a2b217a016607fec35f635862d3b1c58768b36f422d42f.
Sein Ergebnis
_results/lsqg_faithful_module_interface_regression_v1_2026-09-01.json
hat SHA-256
375813063b83a98926de4b5fa04b3a21f83ab70e6b77b0d04fc731dbc967268b.
Alle 56 treuen regulären Modelle über \(\mathbf F_2,\mathbf F_3,
\mathbf F_5,\mathbf F_7\) bestehen beide Dimensionshüllen. Vier
eindimensionale, aber nicht treue Charaktere von \(k^4\) verwerfen den
Schluss ohne Treue. Split- und ramifizierte reguläre Fasern erreichen
\(\mu=\dim V-1\) für beliebig wachsende Dimension; die Modulgröße muss also
selbst familienuniform kontrolliert werden.

## 5. Literatur- und Datenbank-Lockerungsrunde

Die Standardbausteine der Multiplizitätsrechnung werden durch die
Assoziativitätsformel und die eindimensionale Modulrechnung im Stacks
Project getragen:

- https://stacks.math.columbia.edu/tag/0AZX
- https://stacks.math.columbia.edu/tag/0EAA
- https://stacks.math.columbia.edu/tag/032Y
- https://stacks.math.columbia.edu/tag/00PE

Boda--Schenzel charakterisieren die benötigte Gleichheit über initiale
homogene Parametersysteme:
https://arxiv.org/abs/1702.03704.
Gee--Kisin liefern Patching- und Breuil--Mézard-Strukturen:
https://arxiv.org/abs/1208.3179.
Die geprüften Sätze liefern jedoch nicht von selbst die konkret typisierte
Surjektion auf die vollständige Frey-lokale Away-/New-Order samt
Rohlängendaten. Auch ein freier direkter Summand in einem
Patchingmodul ersetzt ohne Treue-, Typ- und Vollfaseridentifikation keine
obere Schranke für den Normalisierungskopf.

Die Lockerungsrunde erzeugt daher zwei gültige abstrakte Lösungswege, aber
keinen realen HCT-Input. LSQG-LOCAL-MULT-1 bleibt für die tatsächliche
Familie BLOCKED_INPUT, nicht widerlegt.

## 6. Kleinstes reales Gate

LSQG-LOCAL-MULT-1A verlangt für genau ein festes Paar \((E,q)\):

1. die vollständige lokale Away-/New-Order A durch Basis und
   Strukturkonstanten;
2. Frey-Augmentation, maximales Ideal, rationalen Faktor und Normalisierung;
3. das lokale Deformationsproblem mit Determinante, q-Typ,
   Minimal-/Steinbergtypen und Same-Level-/New-Label;
4. eine generatorweise nachprüfbare lokale Surjektion
   \(S/(f)\twoheadrightarrow A/\pi A\);
5. den gemeinsamen Restkörper und alle verwendeten intrinsischen Längen;
6. entweder die rohe Länge \(\ell_S(S/(f))\) oder Anfangsformen samt
   h.s.o.p.-Nachweis;
7. für die Modulvariante zusätzlich volle Spezialfaser, generische
   Zweigränge und nachgewiesene Treue beziehungsweise einen treuen
   zyklischen Vektor.

Das vorhandene q3863-Paket enthält diese Kette nicht vollständig. Es wird
deshalb weder als Beispielwert noch als Gegenbeispiel gebucht; keine
Queue-, Cache-, State- oder Prozessaktion wurde ausgelöst.

## 7. Reranking

1. HSM-TYPED-AWAY-RAW-LENGTH bleibt Rang 1: mathematisch nicht widerlegt,
   durch die Lockerungsrunde präzisiert und auf einen endlichen
   Eingabevertrag reduziert.
2. Direkter Vollfaser-Differenzmodul-/Schichtenradikalweg ist der sofortige
   Sprungast bei einem realen Typ- oder Surjektionsfehler.
3. GRH plus Hecke-Differenzidealnorm und Orbitgrad bleibt bedingter
   globaler Fallback; ohne lokalen Vollfasertransfer löst er das jetzige
   Gate nicht.
4. Die alpha-Skalenbrücke bleibt getrennt und wird nicht aus lokalen
   Multiplizitätstests vorgezogen.

Nach der verbrauchten Lockerungsrunde erfolgt keine weitere
Literaturschleife ohne neuen realen Vertragsinput.

## Nicht beansprucht

- Kein realer q3863-, LSQG-, beta-, alpha-, K2- oder abc-Wert.
- Kein Satz, dass ein passender HCT-Transfer nicht existiert.
- Kein Paper-, TeX-, PDF-, Compute-, Queue-, Upload-, Release-, Git- oder
  Push-Schritt.
