# K2/abc: synthetisches \(J_{\mathrm{can}}\)-Gate, fehlender Realblock und LSQG-Reranking

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

MARKER: FORSCHER-RH-HMG-A3HULL-ABC-JCAN-LSQG-20260901T0623CEST
SCOPE: abc/K2 Bridge Obligations, Frey-lokaler Normalisierungskopf
GLOBAL_GOAL: active
EVENT: BLOCKED_INPUT
EVIDENCE: q3863-Readiness und Transcript belegen fehlendes Realpaket; synthetischer Faserprodukt-Verifier bestätigt \(g=b-1\), Ergebnis _results/k2_jcan_fiber_product_regression_v1_2026-09-01.json, SHA-256 3ec4d2824cc39fc3d4c7a5cf074db03d295c3ec616ca019de6b782ee5bb1b942

## Neue Rangfolge

1. LSQG-\(\mu\) Frey-lokal — kleinste bekannte hinreichende unbedingte β-Pflicht und unabhängig vom fehlenden q3863-Paket formulierbar.
2. GRH plus Hecke-Differenzidealnorm/Orbitgrad — starker bedingter β-Weg mit getrennten offenen Hypothesen.
3. FULL-FIBER/q3863 — konkreter Einzelanker, aber BLOCKED_INPUT; selbst ein PASS wäre kein Familienbeleg.
4. BM/TW/Away — zusätzlich durch Away-Surjektion, Typreinheit, Zielring und h.s.o.p. blockiert.
5. α-Skalenbrücke — getrennte, nachrangige Pflicht; β darf nicht als α gebucht werden.

RANK_1: LSQG-\(\mu\) Frey-lokal
NEXT_GATE: LSQG-LOCAL-MULT-1 — eine Hecke-spezifische obere Schranke für \(\mu_{E,q}=\dim_{\mathbf F_q}(B_{\mathfrak m}/\mathfrak mB_{\mathfrak m})-1\) durch eine quantitativ kontrollierbare lokale Kohomologie-/Deformationsmultiplizität formulieren und an den vorhandenen Faserprodukt-Gegenmodellen richtungsgenau testen
JUMP_IF: Ein zielkompatibles Gegenmodell widerlegt den gewählten Multiplikitätstransfer oder die GRH-/Idealnormroute wird nach neuer Evidenz aussichtsreicher; fehlende q3863-Daten allein widerlegen LSQG nicht
CLAIM_BOUNDARY: Kein konkretes \(J_{\mathrm{can}}\), kein \(g\), keine Prinzipalitätsaussage für Reyssat/q3863 und kein LSQG-, β-, α- oder abc-Schluss; das synthetische \(A_b\)-Modell ist nur Interface- und Gegenmodellevidenz
GUARD_READBACK: Vorher keine relevante fremde Projektsperre; eigener Team-Lock <compute-host> schützt die Dokumentations- und Artefaktintegration bis zum Closeout
DOCUMENTATION: diese Proof-Note, synthetischer kanonischer Verifier/Resultat, BEWEISNOTIZ.md, TODO.md, IDEENSPEICHER.md, IDEENSPEICHER_FILTERED.md und abc/ROUTENKARTE_2.md

## 1. Reales Gate: BLOCKED_INPUT

Für den Reyssat-Zielblock

\[
(N,q,\text{Zelle})=(240672,3863,+--+)
\]

fehlt weiterhin eine autoritativ gebundene vollständige lokalisierte
reduzierte Away-Hecke-Ordnung \(T_0\) samt Frey-Augmentation. Das
Readiness-Ergebnis
_results/k2_reyssat_q3863_actual_hecke_data_readiness_verify_2026-08-26.json
hat SHA-256
413362cc407f548f82cf510a8cfc13f6e84a3d9ea6bb9da2d8efa9ce336e74f6
und setzt Zielbasis, Aktionsoracle, multiplikativ abgeschlossene Algebra
und Multiplikationstafel sämtlich auf false.

Die Transcript-Akzeptanz
_results/k2_q3863_krylov_transcript_acceptance_verify_2026-08-26.json
hat SHA-256
3c0407780d713e1b1304355838445ddb10450239e94dd282fe8943c504c6443b
und meldet NO_ACTUAL_REYSSAT_Q3863_PACKET_PROVIDED. Eine einzelne
\(T_5\)-Matrix würde die vollständige Ring- und Augmentationsstruktur
ohnehin nicht liefern.

Deshalb sind

\[
J_{\mathrm{can}}
=\operatorname{pr}\!\left(
  \operatorname{Ann}_{T_0}(\ker\pi_{\mathrm{Frey}})
  \right),
\qquad
g=\dim_k J_{\mathrm{can}}/\mathfrak m_TJ_{\mathrm{can}}
\]

am konkreten Block nicht berechenbar.

## 2. Synthetischer Rechenweg

Der kanonische Verifier
_scripts/verify_k2_jcan_fiber_product_regression_v1.py
hat SHA-256
0562aec4af9b950a53c1e2c214ebb0f55ad3290e1747c7850679cf873eca4f8c.
Er rechnet direkt in \(\mathcal O/(\varpi^2)\) für

\[
A_b=\{(a_0,\ldots,a_{b-1})\in\mathcal O^b:
      a_i\equiv a_0\pmod{\varpi}\}.
\]

Für die erste Koordinate als Frey-Augmentation ergibt die endliche
Enumeration

\[
\operatorname{Ann}_{A_b}(\ker\pi_{\mathrm{Frey}})
=\varpi\mathcal O^b,\qquad
J_{\mathrm{can}}=\varpi\mathcal O^{b-1},\qquad
\mathfrak m_TJ_{\mathrm{can}}=0,
\]

also

\[
g=b-1.
\]

Der kanonische \(q=3\)-Lauf für \(b=2,\ldots,6\) ist vollständig grün;
zusätzliche read-only Läufe für \(q=2\) und \(q=5\) bestätigten dieselbe
Formel. Prinzipalität tritt im Modell genau bei \(b=2\) auf. Das beendet
die Methode, generische Prinzipalität aus nur einer Augmentation abzuleiten,
ohne den konkreten Reyssat-Block zu klassifizieren.

## 3. Sprungentscheidung

FULL-FIBER/BKK war blockiert, erhielt genau die bereits dokumentierte
Literatur-/Datenbank-/Ideen-Lockerungsrunde und führte zum präzisen
\(J_{\mathrm{can}}\)-Gate. Dessen reale Auswertung scheitert nun am
fehlenden Eingabepaket; unveränderte Recherche oder ein weiterer
Backend-Retry verspricht keinen neuen Falsifikationswert. Regelgemäß wird
daher zur nächsten aussichtsreichsten nicht datenabhängigen Beweisroute
gesprungen: dem Frey-lokalen LSQG-\(\mu\)-Satz.

Die bereits bewiesene hinreichende Zielgestalt bleibt

\[
\sum_{q\in Q_\tau(E)}\mu_{E,q}\log q=o(\log N_E)
\quad\Longrightarrow\quad \beta.
\]

Der nächste Kandidat muss wirklich eine obere Schranke für \(\mu_{E,q}\)
oder seine gewichtete Summe liefern. Tangentialdimension, CI-/Gorensteinheit,
ein kleiner Separator oder nur ein globaler Koeffizientenkörpergrad genügen
nach den vorhandenen Gegenmodellen nicht.

## 4. Minimal fehlendes Realpaket

Ein späterer Wiedereinstieg in FULL-FIBER/q3863 verlangt genau ein
hashgebundenes frey_local_order_packet mit:

1. vollständiger Basis und Strukturkonstanten von \(T_0\);
2. Frey-Augmentationsvektor;
3. Komplementprojektion;
4. Restklassenabbildung beziehungsweise \(\mathfrak m_T\);
5. Branchmanifest und Provenienz für den vollständigen Zielblock.

Erst dann ist die Kette \(\ker\to\operatorname{Ann}\to\operatorname{pr}
\to\bmod\mathfrak m_T\) reproduzierbare Linearalgebra.

## Nicht ausgeführt / nicht beansprucht

- Keine Queue-, Cache-, State-, Prozess-, Host- oder Compute-Mutation.
- Keine unveränderte zweite Lockerungsrunde und kein Paper-Nachzug ohne neue Schnittstelle.
- Kein Git-, Push-, Upload-, Release-, TeX-, PDF- oder Publikationsschritt.
- Kein konkreter q3863-, LSQG-, β-, α- oder abc-Claim.
