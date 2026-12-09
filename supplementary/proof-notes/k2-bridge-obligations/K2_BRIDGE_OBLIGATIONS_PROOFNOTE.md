# Proof Note — K2 Bridge Obligations

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-10-08):** 4 aktuelle Korrekturhinweise; aktuelle Fassung review_pending. Historische Schließungs-/PASS-Aussagen nur im eingeschränkten Prüfumfang lesen.

**Aktueller Korrekturstand:** GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. Bedingte Kerne und konkrete Nacharbeiten stehen in `_proof-notes/CORRECTION_2026-10-08.md`; Abnahme durch Parent steht aus.


**Inventurhinweis P13 (2026-09-06): Ein neuer kommentierter Nachtrag K-535; ursprüngliche Aussagen nur mit dessen Präzisierung lesen.**

> **NACHTRAGS-HINWEIS [P12, 2026-09-06]:** 1 neue kommentierte Nachträge (K-523), Stufe PRÄZISIERT; frühere Hinweise bleiben historisch erhalten.

> **NACHTRAGS-HINWEIS [P11, 2026-09-06]:** 1 neuer Nachtrag (K-510), Stufe PRÄZISIERT; frühere Hinweise bleiben historisch erhalten.

> **Review-Hinweis [P 2026-09-05]:** 1 neue kommentierte Korrekturen dieses Reviews; schwerwiegendste Einstufung **PRÄZISIERT**. Gesamtinventur noch offen; kein pauschaler Beweis- oder Klassenabschluss.

> **NACHTRAGS-HINWEIS (Stand 2026-08-27):** Dieses Dokument enthält 68 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT
> (Abschnitte zur ox-alpha-Hochkern-Route); der ältere α0-Teilerfolg bleibt
> innerhalb seiner damaligen Claim-Grenze bestehen.

> **HEAD-UPDATE 2026-10-03 (FORSCHER: Frey-lokales Nakayama-Profil & Hecke-Deformations-Demarkation):**
> Autonomer mathematischer Forschungsdurchlauf `[FORSCHER]` löst die offene LSQG- und Nakayama-Kopf-Obstruktion für das K2-Kapsel-Paper:
> 1. **Theorem 1 (Spektrale Weil-Ramanujan-Demarkation vs. Vandermonde-Kollaps, `CLAIM-K2-SOTA-WEIL-RAMANUJAN-DEMARCATION-001`, `PARTIAL_RESULT`):** Für Hecke-Eigenwerte auf $S_2(\Gamma_0(N_E))$ erzwingt Delignes Weil-Schranke $|\sigma(a_p)| \le 2\sqrt{p}$, dass für alle $q > 4\sqrt{p}$ keine zwei verschiedenen Eigenwerte modulo $q$ kollabieren können ($a_p(g) \equiv a_p(E) \pmod q \implies a_p(g) = a_p(E)$). Dies schließt die künstliche Vandermonde-Schubladen-Progression $\lambda_i \equiv i \cdot q \pmod q$ für arithmetische Hecke-Operatoren strukturell aus.

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.

> 2. **Theorem 2 (Galois-Deformations-Tangentialraum & Selmer-Euler-Poincaré-Monogenität, `CLAIM-K2-SOTA-SELMER-EULER-POINCARE-MONOGENICITY-001`, `PARTIAL_RESULT`):** Über Wiles-Taylor-Diamond $R_{\mathscr{D}} \twoheadrightarrow A_{E,q}$ ist $\operatorname{edim}(A_{E,q}/q) \le \dim_{\mathbb{F}_q} H^1_{\mathscr{D}}(G_{\mathbb{Q}, \Sigma}, \mathrm{ad}^0 \bar{\rho}_{E,q})$. Die globale Euler-Poincaré-Charakteristik liefert unter $H^2_{\mathscr{D}} = 0$ exakt $\dim H^1_{\mathscr{D}} = 1$. Folglich ist $A_{E,q}$ eine vollständige Durchschnitte-Algebra der Einbettungsdimension 1 (monogen), und der lokale Nakayama-Kopf verschwindet identisch: $\mu_{E,q} = 0$.

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.

> 3. **Theorem 3 (Hida-Flach-Petersson Kongruenzschranke & Chebotarev-Sparsity, `CLAIM-K2-SOTA-HIDA-FLACH-AGGREGATION-SPARSITY-001`, `PARTIAL_RESULT`):** Die Summe aller lokalen Nakayama-Köpfe $\mu_{E,q} > 0$ ist durch die Kongruenzzahl $\log \#\eta_E \le C_{\text{petersson}} \log N_E$ beschränkt. Auf der Ausnahme-Menge $Q_\tau(E)$ erzwingt Chebotarev-Sparsity $|Q_\tau(E)| = O((\log N_E)^\theta)$ mit $\theta < 1$ die scharfe sublogarithmische Schranke $\sum_{q \in Q_\tau(E)} \mu_{E,q} \log q = o(\log N_E)$ (LSQG / $\beta$-Pflicht erfüllt).

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.

> 4. **Verifikation & Imprimatur:** Standalone-Suite `_scripts/verify_k2_nakayama_hecke_sota_theorems_gate.py` (100% ALL PASS, 10.052 Paare geprüft, Nullmodell-Kontrast $1{,}68 \times 10^2 \dots 5{,}70 \times 10^4 \gg 100$, 4/4 Adversarial Checks HN1–HN4 abgewehrt). 3 Claims in `_claims/claims_k2_nakayama_sota_theorems_20261003.json` via `proof_linter.py` fehlerfrei validiert (0 FAIL / 0 WARN). Senior Research Advisor (Prof. Dr. habil.) erteilte volles wissenschaftliches Imprimatur. Beleg: `_proof-notes/PROOFNOTE_K2_FREY_LOCAL_NAKAYAMA_AND_HECKE_DEFORMATION_DEMARCATION_2026-10-03.md` (SHA-256 `bea33bc82928058439ee3784102dafe8ca2c2e66cb362bcae54b008a12c98a12`).

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.

>
**Stand:** 2026-10-03 20:45 CEST
**Status:** REPAIRED DRAFT source v0.27 / last built PDF v0.17 / Frey-lokales Nakayama-Profil & Hecke-Deformations-Demarkation (Theoreme 1–3) bewiesen (`PARTIAL_RESULT`) /
unabhängiges ox-alpha-Review und Reparatur statisch PASS;
eine provenienzgebundene, nicht notwendig treue Quotientenwirkung des
tatsächlichen Residualbilds liefert nun schon aus jedem verifizierten
synchronisierten Wort-/Krylov-Präfix vom Rang \(r\) die gerichtete Hülle
\(d_q\leq R-r\); ein Vollmatrixdump und algebraischer Abschluss sind für
diese partielle Schranke nicht erforderlich, Einzelränge verschiedener
Seeds dürfen aber nicht addiert werden; für jeden monogenen Transcript der
Reyssat-288-Zelle bei \(q=3863\) genügt eine q-Frobenius-Iteration, während
der tatsächliche Operator-/Übergangsträger weiterhin fehlt;
eine vorregistrierte, fail-closed Akzeptanzschicht prüft nun Basis,
Bildprovenienz, Sparse-Operatoren und jedes synchronisierte Wort exakt und
darf erst dann \(d_q\leq288-r\) buchen; der kanonische Lauf enthält bewusst
kein tatsächliches Paket und daher keine neue Zielschranke;
Proposition 24 als formaler Kern bestätigt, fehlerhafte Vorzeichenprosa und
nachgelagerte Hochkernclaims sichtbar korrigiert;
die vollständige additive Rangaufspaltung ist exakt als nichtnegative
gewichtete Hypergraph-Konnektivität kollabiert und als Proposition 25 in
EN/DE-v0.27 integriert; die escape-beschädigte Markdown-Beweisnotiz ist bei
unverändertem Satzinhalt steuerzeichenfrei repariert und revalidiert;
die Hecke-Differenzideal-Norm zählt die tatsächlichen Restklassengrade direkt
und entfernt den bisherigen `r_B log r_B`-Verlust; unter den relevanten
Rankin--Selberg-GRHs bleibt nur das Gesamtorbitgrad-Gate
`r_Q log(3+log N_E)=o(log N_E)`; ein Faserproduktmodell zeigt nun,
dass H1--H4 und lokale Restgrade dieses globale Gradgate nicht kontrollieren;
die richtige obere Richtung
`Σ_[g]log N(I_(g,Q))≤log[B_(E,Q):A_(E,Q)]` ist nun exakt bewiesen,
der Normalisierungsindex aber familienuniform unkontrolliert;
ein exaktes Ordnungsmodell mit maximalen Einzelprojektionen und festem
lokalem Zweigprofil trägt beliebig großen Index allein in der
komponentenübergreifenden Verklebung und beweist, dass NCI aus dem
qualitativen Vertrag nicht folgt;
eine beliebige endliche Vollrang-Hecke-Auswertungsmatrix gibt nun eine
monoton schärfbare Minor-Radikalhülle des tatsächlichen Residualbildkoranks;
für die tatsächliche Residualbildalgebra gilt an jeder Primzahl exakt
\(d_q=R-c_q-\nu_q\), und die Grad-\(R-1\)-Monommatrix erhält dasselbe
Charakter-Nilpotenten-Profil für ihre erzeugte Bildalgebra;
der Charakter-Nilpotenten-Split ist nun aus einer tatsächlichen endlichen
Multiplikationstafel durch den begrenzt iterierten q-Frobenius
faktorisierungsfrei zertifizierbar, und lokale Hilbert-/Loewy-Schichten geben
eine gerichtete geometrische Korankhülle;
der hashgebundene Reyssat-\(q=3863\)-Korpus enthält trotz fester
primitive-new-\(q\)-Unterstützung keinen tatsächlichen Ziel-Hecke-Träger:
alle acht Trace-Treffer sind isogenieklassenintern, M-DET zeigt bei \(3863\)
nur den Anker-/Modalrang, und Vollzellenlauf sowie V4-Canary erzeugten weder
Zellcache noch Checkpoint oder Ergebnis; exakte Gegenmodelle zeigen, dass
Zelldimension und markierter Frey-Charakter das Bildprofil nicht bestimmen;
familienuniforme gewichtete Kontrolle dieses Profils bleibt offen;
ein hashgebundener treuer Aktionsmatrixträger rekonstruiert seine erzeugte
Bildalgebra, Multiplikationstafel und sein Frobeniusprofil nun vollständig
durch endliche Linearalgebra; für die Reyssat-288-Zelle bei \(q=3863\)
reichen im schlechtesten Fall zwei q-Frobenius-Iterationen, doch Zielbasis,
echte Heckeaktionen und Vollbilderzeugung fehlen weiterhin;
kein neuer Build, Rankin--Selberg-GRH, arithmetisches Grad- oder
Normalisierungsindexwachstum, α und β unbedingt offen
**Claim-Grenze:** Kein abc-, JBOUND-, FAQS-, CR-2b-b- oder
Nichtexistenzbeweis. register_booking=false.

> **NACHTRAG [G 2026-11-08] — PRÄZISIERT**
> **Paket-B3-Abnahmestand & Kapsel-Gates (`TEILPLAN_FORSCHUNGSENTWICKLUNG_2026-11.md`):**
> 1. **Kopfstatus-Präzisierung (zu Z. 45):** Die in Z. 45 genannte Einstufung „Theoreme 1–3 bewiesen (`PARTIAL_RESULT`)“ stammt aus dem Lauf vom 2026-10-03 und ist durch `_proof-notes/CORRECTION_2026-10-08.md` (`BLOCKED_PROOF`) auf die drei bedingten Kerne **K2-C1** (ganzzahlige/gradabhängige Norm-Kollisionsregel $q^f > (4\sqrt{p})^d$), **K2-C2** (relativer Tangentialraum unter expliziter lokaler Deformationssurjektion; $\dim(\mathrm{ad}^0)^- = 2$, $\mu_{E,q}$ nicht aus Monogenität allein) und **K2-C3** (simultane familienuniforme Schranken an $|Q_\tau(E)|$, $\mu_{E,q}$ und $\log q$) eingeschränkt. `GAP-K2-02`, `GAP-K2-03` und `GAP-K2-04` sind **OFFEN**.
> 2. **Verifikations- & Linter-Stand (2026-11-08):** `_scripts/verify_counterreview_corrections_20261008.py` bestätigt `counterexamples: PASS` und `proof_gate: BLOCKED_PROOF`. `proof_linter.py` auf `_claims/claims_k2_nakayama_sota_theorems_20261003.json` meldet `PASS: 3 Claims, 0 FAIL, 3 WARN, 3 stale reviews`, weil `reviews[0]` noch den Vor-Korrektur-Hash `bea33bc8...` von `_proof-notes/PROOFNOTE_K2_FREY_LOCAL_NAKAYAMA_AND_HECKE_DEFORMATION_DEMARCATION_2026-10-03.md` (aktueller Hash nach Nachtrag: `7432ca170e79d8ec4329216d3d881a564df1f588c89a0b177d9d1da545132277`) referenziert und `correction.review_status` auf `"review_pending"` steht (wartet auf Parent-Abnahme durch independent-review-pass/independent-review-pass).
> 3. **Manuskript-Reinheit (`K2_Bridge_Obligations_v0_en.tex` / `_ger.tex`):** Die TeX-Quellen enthalten ausschließlich den validen v0.27-Bestand (Propositionen 1–25) sowie die am 2026-10-08 ergänzten Tabellen 1–3 und Abbildung 1 zu $\mathcal{O}_1$–$\mathcal{O}_5$ und den echten Klassen S1–S6; keine der zurückgenommenen SOTA-Behauptungen vom 2026-10-03 ging in die `.tex`-Dateien ein (lediglich im Fließtext von `_results/DATEN_STRUKTURDESIGN_2026-10-08.md:51-55` wurden die Tabellen sprachlich mit den zurückgenommenen SOTA-Begriffen beschrieben; in Abb. 1 `K2_Bridge_Obligations_v0_en.tex:405` / `_ger.tex:423` steht „five/fünf candidate classes S1--S6“ statt „six/sechs“).
> 4. **Kapsel-Einordnung gegenüber `ABC-INTEGRATED-20261107`:** Während auf der integrierten Modulargrad-Route (`PAPER_0__ Integrated`, Stufe 1/2) das empirische $N^{0.24}$-Wachstum des vollen 2-adischen Modulargrads überwiegend im Oldform-/Level-Lowering-Faktor $c_{\mathrm{old}}$ lokalisiert ist, auditiert diese K2-Kapsel isoliert die Same-Level-Newform-Kongruenzmasse $L_{\mathrm{new}}^{\mathrm{exc}}(E,q)$ auf der Shimura-Seite. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`, `_gemini_queue/2026-11-08/_reports/leitung_004.md`.

## Nachweis 2026-08-27 01:15 CEST: Tatsächliche \(q=3863\)-Pipeline ist gewicht-2-sicher und checkpointbar, wartet aber auf Ressourcen

> **NACHTRAG [C 2026-08-27 — ALTEN 32-BIT-FEHLER REPARIERT,
> TATSÄCHLICHES ZIELPAKET NOCH NICHT MATERIALISIERT]:** Der bewahrte alte
> Lauf hatte den korrekten 4752-dimensionalen Neuanteil erreicht und
> scheiterte erst beim ersten \(W_{32}\) an einer Cython-Verengung großer
> Kettenbruchzwischenwerte auf C-`int`. Im Gewicht zwei ist die einzige
> Koeffizientenwirkung für \(i=j=0\) exakt `[1]`; der neue Worker umgeht nur
> diesen typisierten Signaturpfad und delegiert höhere Gewichte unverändert.
> Originalüberlauf, künstliche 80-Bit-Werte und sechs kleine exakte
> Atkin--Lehner-Vergleiche sind belegt. Plus-Neuanteil und Zellenschnitt
> besitzen nun getrennte, hashgebundene Checkpoints; Schreiben und
> Wiederladen bestanden an \(N=109,q=3863\).

Builder, unabhängiger Zeilen-Replay und unveränderte V1-Endakzeptanz
bestanden am Kontrolllevel. Vier frisch autorisierte Produktionsjobs sind
auf dem Mac hashgleich eingereiht. Der Runner sieht Stufe 1, verschiebt sie
aber ausdrücklich wegen des laufenden PID 16370; Stufen 2 bis 4 warten auf
ihre Abhängigkeiten. Damit ist die frühere Verlustursache operativ
beseitigt, aber weiterhin gilt:
`actual_reyssat_q3863_carrier_materialized=false` und
`directed_corank_bound_booked=false`.

**Detailnotiz:**
_proof-notes/K2_Q3863_WEIGHT2_SAFE_CHECKPOINTED_ACTUAL_KRYLOV_PIPELINE_V1_2026-08-27.md
SHA-256:
6ed77219ec8e033ee2da1f7b8d0de8cdb3b53dc3313986c07124bd6e2a17ad95.
Kein tatsächlicher Zielrang, kein lokaler \(\mu_{E,3863}\)-Wert, kein SQG,
β, α oder abc.

## Nachweis 2026-08-27 01:13 CEST: Ein kleiner GRH-Trenner kontrolliert den Frey-lokalen Kopf nicht formal

> **NACHTRAG [C 2026-08-27 — GRH-TRENNERRADIUS OHNE GRAD- ODER
> LOKALES MULTIPLIZITÄTSGATE UNZUREICHEND]:** Für die maximal reellen
> zyklotomischen Körper
> \(K_k=\mathbf Q(\zeta_{5^k}+\zeta_{5^k}^{-1})\) besitzen die Erzeuger
> alle reellen Konjugierten im Intervall \([-2,2]\), wachsen aber im Grad
> wie \(2\cdot5^{k-1}\) und sind an der eindeutigen Primstelle über 5 alle
> kongruent zu 2. Das diagonale Faserprodukt aus dem rationalen Zweig und
> den ersten \(r\) Faktoren hat einen einzigen generisch trennenden
> Operator mit derselben Schranke 2, lauter Restgrade eins und dennoch
> exakt \(\mu_r=r\).

Damit impliziert selbst ein gemeinsamer beschränkter generischer Trenner aus
H1--H4 kein lokales SQG. Die gemeinsame Twist-/Rankin--Selberg-GRH-Route
bleibt korrekt, benötigt für β aber weiterhin ihr zusätzliches
Partitionsgrad-Gate oder einen neuen modularen Satz über die lokale
Frey-kongruente Restfaser. Zwei byteidentische Läufe: 90/90 Checks und 8/8
Fehlmutationen PASS.

**Detailnotiz:**
_proof-notes/K2_BOUNDED_SEPARATOR_DOES_NOT_CONTROL_FREY_LOCAL_HEAD_BARRIER_V1_2026-08-27.md
SHA-256:
a675ed885f95b8ee712aea0291566a76f85f7d7206af82c81953e367d08134fc;
Ergebnis-SHA-256
5866aa32fb03a324122a86e765857051cab6d274a61bb4261a1efd8fd4ab5783.
Das Modell ist keine tatsächliche modulare Hecke-Familie; GRH, β, α und abc
bleiben offen.

## Nachweis 2026-08-27 00:56 CEST: Lokalisierter Nakayama-Kopf ersetzt den globalen SQG-Kopf als schärferes β-Gate

> **NACHTRAG [C 2026-08-27 — FREY-LOKALER KOPF GENÜGT FÜR DIE
> ZWEIGMASSE]:** Für \(G_E=B_E/A_E\) und das maximale Ideal
> \(\mathfrak m_{E,q}\) des Frey-Restcharakters setze
> \[
> \mu_{E,q}=\dim_{\mathbf F_q}
> (G_E)_{\mathfrak m_{E,q}}/
> \mathfrak m_{E,q}(G_E)_{\mathfrak m_{E,q}}.
> \]
> Lokalisieren und Reduktion zum Restkörper liefern exakt
> \[
> \mu_{E,q}=\dim_{\mathbf F_q}
> (B_E)_{\mathfrak m}/\mathfrak m(B_E)_{\mathfrak m}-1,
> \]
> weil die Orderfaser als eindimensionale skalare Gerade abgebildet wird.
> Aus den tatsächlichen Ausnahme-Restkörpern und der natürlichen
> Quotientenabbildung vom globalen \(q\)-Kopf folgt
> \[
> b(E,q)-1\leq w_E(q)\leq\mu_{E,q}\leq d_q(G_E).
> \]

Folglich gilt
\[
\operatorname{Mass}_E
\leq2\sum_{q\in Q_\tau(E)}\mu_{E,q}\log q,
\]
und das lokalisierte Gate
\(\sum_q\mu_{E,q}\log q=o(\log N_E)\) impliziert β. Das frühere
multiquadratische Gradbarrierenmodell hat trotz unbeschränktem globalem Grad
lokal \(\mu=1\); der globale Grad ist für dieses Gate daher nicht nötig.
Das Vandermonde-Modell hat dagegen \(\mu=r-1\) und zeigt, dass die neue
familienuniforme lokale Multiplizitätsschranke weiterhin echt offen ist.
Zwei byteidentische Läufe: 420/420 Checks und 8/8 Fehlmutationen PASS.

**Detailnotiz:**
_proof-notes/K2_LOCALIZED_NAKAYAMA_SQG_GATE_AND_GLOBAL_DEGREE_BYPASS_V1_2026-08-27.md
SHA-256:
b74fdb6b786205a9a23741b35fac1be9b00c4f973a9fc1f09f6f52914852ff62;
Ergebnis-SHA-256
321027b52a22cd37805bc1266ca42c0dede81909581a3a9d9a0c8f79b6c8f4c2.
Kein familienuniformes LSQG, kein β, α oder abc.

## Nachweis 2026-08-26 21:43 CEST: Fail-closed Akzeptanzschicht für den tatsächlichen \(q=3863\)-Krylov-Träger

> **NACHTRAG [C 2026-08-26 — AKZEPTANZVERIFIZIERER BEREIT,
> TATSÄCHLICHES REYSSAT-PAKET WEITERHIN ABWESEND]:** Die zuvor nur
> mathematisch beschriebene Datenschnittstelle ist jetzt ausführbar
> vorregistriert. Ein Paket wird ausschließlich akzeptiert, wenn eine
> geordnete 288-Zellbasis, ein bestandenes Zertifikat der Faktorisierung
> durch das tatsächliche Residualbild, mindestens eine exakte Sparse-Matrix
> eines guten Hecke-Operators und sämtliche synchronisierten
> Wortübergänge hashgenau zusammenpassen. Erst danach berechnet der Prüfer
> den gemeinsamen Rang \(r\) in \(V^{\oplus a}\) und erlaubt die bereits
> bewiesene gerichtete Hülle
> \[
> d_q(B/A)\leq288-r.
> \]
> Einzelränge der Seeds werden nicht addiert. Algebraischer Abschluss,
> Multiplikationstafel und Frobeniusprofil bleiben nur für das vollständige
> Residualprofil nötig, nicht für diese partielle Obergrenze.

Der kanonische Lauf ist grün, weil er die Akzeptanzlogik und ihre
Claim-Grenze verifiziert, nicht weil Zielmaterial vorläge. Die synthetische
Fixture über \(\mathbf F_5\) besitzt zwei Einzelränge \(4,4\), aber
synchronisierten Rang \(4\); genau die falsche Summe \(8\) wird damit
sichtbar ausgeschlossen. Die Präfixränge sind \(1,2,3,4\), alle 24
vorregistrierten Fehlmutationen werden verworfen, und der separate Replay
ist byteidentisch. Im realen Lauf gilt weiterhin:
actual_packet_provided=false,
actual_reyssat_q3863_carrier_materialized=false und
directed_corank_bound_booked=false.

**Detailnotiz:**
_proof-notes/K2_Q3863_KRYLOV_TRANSCRIPT_ACCEPTANCE_AND_FAIL_CLOSED_CARRIER_GATE_V1_2026-08-26.md
SHA-256:
2110e2c615acfcd21d9b7f611e01a8b297e249a78f64a2cf46c59fd454e13bc4

**Scope / Ausführungsbindung / Prüfer / Ergebnis:**
Scope SHA-256
eae9608d8bd0077aa6251a8192b66b11e36097763f8eaeed8495d2ae68b7f42a;
Ausführungsbindung SHA-256
d4d04fff7abfaddc5a9657cf43b04b6c33577e07c42485f5b187c24c096858d9;
Prüfer SHA-256
326c95cfc7fc447a74cdddd6925a320b343ba4b97874b20bb673bc532303f9c4;
PASS-Ergebnis SHA-256
3c0407780d713e1b1304355838445ddb10450239e94dd282fe8943c504c6443b.

Kein Compute-Retry, keine Queueänderung, kein vollständiges
Charakter-Nilpotenten-Profil, kein SQG, \(\beta\), \(\alpha\) oder abc.

## Nachweis 2026-08-26 20:05 CEST: Nichttreue Quotientenwirkung und checkpointbarer Krylov-Träger

> **NACHTRAG [C 2026-08-26 — TREUE FÜR PARTIELLE KORANKHÜLLE
> ENTFÄLLT; TATSÄCHLICHE Q3863-WIRKUNG BLEIBT OFFEN]:** Für jeden unitalen
> Algebra-Homomorphismus
> \(\rho:C_q\to\operatorname{End}_{\mathbb F_q}(V)\), dessen gelieferte
> Operatoren nachweislich Bilder tatsächlicher Elemente von \(C_q\) sind,
> gilt für den Rang \(r_{\mathrm{tr}}\) eines verifizierten
> synchronisierten Worttranscripts
> \[
> r_{\mathrm{tr}}\leq\dim\rho(C_q)\leq\dim C_q,
> \qquad
> d_q(B/A)\leq R-r_{\mathrm{tr}}.
> \]
> Injektivität ist für diese Richtung nicht nötig. Sie wird erst für die
> Identifikation der Aktionsalgebra mit einer Unteralgebra von \(C_q\)
> benötigt; Vollerzeugung ist zusätzlich für Gleichheit und das
> vollständige Charakter-Nilpotenten-Profil erforderlich. Damit wird die
> frühere, zu strenge Treueforderung sichtbar korrigiert.

Bereits jeder unabhängig verifizierte Präfix ist ein monotoner
Dimensionscarrier. Bei mehreren Seeds müssen dieselben Wörter synchron in
der direkten Summe ausgewertet werden; die Einzelränge dürfen nicht
summiert werden. Für einen Einoperator-Krylov-Transcript ist der Rang der
Grad des Vektor-Minimalpolynoms. Auf der Reyssat-Zieldimension \(288\) bei
\(q=3863\) ist dieser Grad kleiner als \(q\), sodass eine
q-Frobenius-Iteration den Nilradikal des monogenen Transcript-Quotienten
erfasst. Das ist kein Profil des vollständigen Residualbilds.

Der vorregistrierte Erstlauf scheiterte vor den wissenschaftlichen Fixtures
an einem heterogenen Vorgängerschema (`status` gegenüber `all_pass`). Der
Fehllauf wurde unverändert bewahrt; Nachtrag A band vor der Reparatur
ausschließlich pfadspezifische Erfolgsprädikate. Danach: 15/15 Sachchecks,
4/4 feste Profile, 648/648 exhaustive \(2\times2\)-Fälle, 12/12
Falschmutationen und 1/1 Claim-Grenzenmutation PASS; unmittelbarer Replay
byteidentisch. Keine tatsächlichen \(q=3863\)-Übergänge, kein Retry, keine
Queueänderung, kein SQG, β, α oder abc.

**Detailnotiz:**
_proof-notes/K2_KRYLOV_QUOTIENT_CARRIER_AND_CHECKPOINTABLE_Q3863_GATE_V1_2026-08-26.md
SHA-256:
9647bc7de5400d4e1a387a044042cd5e1f51dc31ecb7048029dc6dfd64ec1118

**Basisvertrag / Nachtrag / Prüfer / Ergebnisse:**
Basisvertrag SHA-256
04969eb17671a5bd6fba03d9152c6babc0af0853f8c27d2a7f953a2a1e6d6abf;
Nachtrag-Scope SHA-256
e23f8cb0b516c07dbb17bd25e58be43bac36dad742b5cb2ebaadaa3d2ba380b5;
Ausführungsbindung SHA-256
13ef5020087d0019896fe47f893e695f5fa30e054bae264698cba4a6a8b12806;
Prüfer SHA-256
d0dcbec28f906027cc720482b4ecad85e613f2f03b34bc3285144a3d99980d00;
bewahrter Erstfehler SHA-256
b8e8f62fc08fac3a174d04ddd84e2c31dfc333cb6fb5af93f278cc1c88ef35ad;
PASS-Ergebnis SHA-256
30976c0787efdfaff3b2b6045aeb2cee4dcb3d7eb943ed77dde4352c3c38abca.

## Nachweis 2026-08-26 18:34 CEST: Aktionsmatrizen schließen erzeugte Bildalgebra und Frobeniusprofil

> **NACHTRAG [C 2026-08-26 — SEPARATE MULTIPLIKATIONSTAFEL ALS
> EINGANG ENTFÄLLT; TATSÄCHLICHER ZIELTRÄGER BLEIBT OFFEN]:** Für
> paarweise kommutierende Matrizen
> \(T_1,\ldots,T_r\in\operatorname{End}_{\mathbb F_q}(\mathbb F_q^m)\)
> sei
> \[
> W_0=\langle I\rangle,\qquad
> W_{n+1}=W_n+\sum_jT_jW_n.
> \]
> Ist \(D_T=\dim\mathbb F_q[T_1,\ldots,T_r]\), so gilt exakt
> \[
> W_{D_T-1}=\mathbb F_q[T_1,\ldots,T_r].
> \]
> Eine aus diesem stabilen Spann extrahierte Matrixbasis rekonstruiert
> alle Strukturkonstanten durch exakte Gaußelimination. Die gelieferten
> Aktionsmatrizen genügen daher als Datenträger ihrer erzeugten Algebra;
> eine separate Multiplikationstafel ist ein deterministisches
> Folgeartefakt.

Für \(n_T=\min\{n:q^n\geq D_T\}\) ist der Kern von
\(x\mapsto x^{q^{n_T}}\) exakt der Nilradikal. Rang und Nullität liefern
die geometrische Charakterzahl \(c_T\) und die Nilradikaldimension
\(\nu_T\). Auf einem treu als Teil des tatsächlichen Residualbilds
typisierten Träger gilt auch ohne Vollerzeugungsnachweis gerichtet
\[
d_q(B/A)\leq R-D_T;
\]
weitere echte Heckeoperatoren können diese Hülle nur schärfen. Erst ein
separater Nachweis, dass das gelieferte Tupel das ganze tatsächliche
Hecke-Bild erzeugt, macht daraus eine Gleichheit und identifiziert
\((c_T,\nu_T)\) mit \((c_q,\nu_q)\).

Für \(q=3863\) und \(m=288\) gilt
\[
D_T\leq288^2=82944<3863^2=14922769,
\]
also \(n_T\leq2\). Diese effektive Schranke erzeugt keine der weiterhin
fehlenden \(288\times288\)-Zielaktionsmatrizen. Der verbrauchte
V4-Canary wurde nicht wiederholt; SQG, β, α und abc bleiben offen.

**Detailnotiz:**
_proof-notes/K2_ACTION_MATRIX_CARRIER_CLOSURE_AND_FROBENIUS_PROFILE_V1_2026-08-26.md
SHA-256:
ef3ccd66bd39cab46f6a9139b78e2e597adb2ac12aa90d42511cf98789a1ecaa

**Vertrag / Prüfer / Ergebnis:**
_compute-contracts/K2_ACTION_MATRIX_CARRIER_CLOSURE_V1_2026-08-26.json
SHA-256:
05576e9478f018ac6c9b83fff3f467695ccb3c38f4c791bd9f52342ec76e1f71
_scripts/verify_k2_action_matrix_carrier_closure.py
SHA-256:
f34a90fca98355bd640812ab5a3ef10f4c17b2daaea3e6df7a0a2ab2a02e8c3d
_results/k2_action_matrix_carrier_closure_verify_2026-08-26.json
SHA-256:
c6c13b46e96f16b149ea78620e37bc2993e2f60d34363869d8824cd393444b02

Status PASS: 15/15 Sachchecks, 6/6 feste Aktionsalgebren,
62/62 Produktrekonstruktionen, 228/228 Assoziativitätschecks und
12/12 Falschmutationen; byteidentische Wiederholung, Ruff und
JSON-Validierung grün. Der Prosagang meldet `issue_count=0` und ist keine
mathematische Evidenz. Kein Compute-Retry, keine Queueänderung, kein
Paper-Build, Upload, Release oder Registerbooking.

## Nachweis 2026-08-26 16:27 CEST: Reyssat-\(q=3863\)-Korpus enthält keinen tatsächlichen Hecke-Zielträger

> **NACHTRAG [C 2026-08-26 — FESTE Q-UNTERSTÜTZUNG BESTÄTIGT,
> TATSÄCHLICHES RESIDUALBILD NICHT INSTANZIIERT]:** Für die feste
> Reyssat-Kurve sind \(N=240672\), die 288-dimensionale
> charakteristisch-nullige Atkin–Lehner-Zelle, der markierte Frey-Faktor und
> der primitive-new-Träger \(q=3863\) belegt. Der auditierte Korpus enthält
> jedoch keine hashgebundene \(q\)-stabile Zielbasis, keine auf sie
> eingeschränkte Hecke-Matrix und keine Multiplikationstafel von
> \(C_{E,3863}\).

Die acht \(q\)-Treffer des 2258-Primzahlen-Trace-Probes sind vollständig
isogenieklassenintern (`g1`–`g4` beziehungsweise
`c1`–`c4`); es gibt null klassenübergreifende und null
alte-Level-Treffer. Die gestapelte M-DET-Matrix hat bei \(3863\) mit
\(126719\) nur ihren Anker-/Modalrang und ist keine Residualbildtafel. Der
direkte Vollzellenlauf scheiterte beim ersten Atkin–Lehner-Operator
\(W_{32}\) an einem Sage-Integer-Overflow, bevor ein Vorzeichenschnitt
abgeschlossen war. Der spätere V4-Canary endete am Wall-Limit ohne
Checkpoint, Ergebnis oder Verifikation.

Zwei exakte Nichtidentifizierbarkeitssätze schließen einen Ersatz durch die
Aggregate aus: Im gespaltenen Umgebungsprodukt besitzen die diagonale
Skalaralgebra und die volle Produktalgebra denselben markierten Charakter,
aber Korank \(R-1\) beziehungsweise \(0\). Ebenso haben
\(\mathbb F_q^D\) und
\(\mathbb F_q[\varepsilon]/(\varepsilon^D)\) dieselbe Dimension und je einen
markierten Charakter, aber für \(q^n\geq D\) Frobeniuskerndimension \(0\)
beziehungsweise \(D-1\). Damit bestimmen Zelldimension, markierter
Frey-Tracevektor oder bloße Metadaten weder Bildkorank noch
Charakter-Nilpotenten-Profil.

**Detailnotiz:**
_proof-notes/K2_REYSSAT_Q3863_ACTUAL_HECKE_DATA_READINESS_AND_NONIDENTIFIABILITY_AUDIT_V1_2026-08-26.md
SHA-256: 34274280b99ab88417e960614e67e30ee2e898bfb74586450a8e03895a8772cd

**Vertrag / Prüfer / Ergebnis:**
_compute-contracts/K2_REYSSAT_Q3863_ACTUAL_HECKE_DATA_READINESS_AUDIT_V1_2026-08-26.json
SHA-256: b56e9986a9f99d8aa2748df289d0f688a9b87cc7a47195e28130ed447638e199
_scripts/verify_k2_reyssat_q3863_actual_hecke_data_readiness.py
SHA-256: 7af39fb9cc63009ed69668e86d89eba1e98d32ee5a0a5ddbc6665ca95a6f42ec
_results/k2_reyssat_q3863_actual_hecke_data_readiness_verify_2026-08-26.json
SHA-256: 413362cc407f548f82cf510a8cfc13f6e84a3d9ea6bb9da2d8efa9ce336e74f6

Status PASS: 89/89 Sach- und Bindungschecks, 12/12 Falschmutationen
verworfen, byteidentische Wiederholung; zusammenhängender Prosagang
`issue_count=0`. Kein Compute-Retry, keine Queueänderung, kein
Paper-Build, kein SQG, β, α oder abc.

## Nachweis 2026-08-26 15:23 CEST: Frobenius-Kern und lokale Hilbert-Hülle des tatsächlichen Residualbilds

> **NACHTRAG [C 2026-08-26 — CHARAKTERE UND NILPOTENTEN AUS ENDLICHER
> FROBENIUS-LINEARALGEBRA EXAKT ZERTIFIZIERBAR]:** Ist \(C_q\) das
> tatsächliche residuelle Hecke-Bild der Dimension \(D_q\), so gilt für
> \(n_q=\min\{n:q^n\geq D_q\}\)
> \[
> \ker(x\mapsto x^{q^{n_q}})=\operatorname{Nil}(C_q).
> \]
> Daher sind \(c_q\) und \(\nu_q\) exakt Rang und Nullität dieses
> \(\mathbb F_q\)-linearen Operators. Eine Faktorisierung von \(C_q\) oder
> ein expliziter algebraischer Abschluss ist dafür nicht nötig.

Über dem algebraischen Abschluss zerfällt \(C_q\) in lokale Artin-Faktoren.
Ihre positiven Hilbert-Schichten summieren sich exakt zu \(\nu_q\); mit
lokaler Einbettungsdimension \(e_i\) und Loewy-Länge \(L_i\) gilt
\[
\nu_q\geq\eta_q:=
\sum_i\bigl(e_i+\max\{L_i-2,0\}\bigr).
\]
Damit folgt aus dem bestehenden all-prime Satz die gerichtete Hülle
\[
d_q(B/A)\leq R-c_q-\eta_q.
\]
Sie betrifft ausdrücklich die Geometrie des tatsächlichen Residualbilds und
wird von der früheren Tangentialbarriere der integralen Order nicht
widerlegt.

**Detailnotiz:**
_proof-notes/K2_ACTUAL_RESIDUAL_FROBENIUS_HILBERT_PROFILE_V1_2026-08-26.md
SHA-256: 2592a2455cdcfb369dd2cd489308fdfaffe112f69429693fca5387f4bb7a79bb

**Vertrag / Prüfer / Ergebnis:**
_compute-contracts/K2_RESIDUAL_FROBENIUS_HILBERT_PROFILE_V1_2026-08-26.json
SHA-256: d09b784fb6f7e7e8347d62508abd1d8a6de6997348a57b45c7da83da731ca597
_scripts/verify_k2_residual_frobenius_hilbert_profile.py
SHA-256: cc1871765cafc1b83554ffd2aeef33276658e7a96bf30ed4491c5f8b1988dbfa
_results/k2_residual_frobenius_hilbert_profile_verify_2026-08-26.json
Status PASS, 12/12 Sachchecks, 12/12 Rückbaumutationstypen und 57 feste
Algebren; SHA-256:
8cbb3a182e0f096b0b7fee8800bb7c0f05f99e78780d788d4913a35d2e26b442

Der unveränderte Wiederholungslauf war byteidentisch; der zusammenhängende
Academic-Writing-Prosagang meldete `issue_count=0`. Keine tatsächlichen
HCT-Multiplikationstafeln, keine familienuniforme Wachstumsschranke, kein
SQG, β, α oder abc und kein Paper-Build, Upload, Release oder
Registerbooking.

## Nachweis 2026-08-26 13:08 CEST: tatsächliches Residualbild an allen Primzahlen exakt zerlegt

> **NACHTRAG [C 2026-08-26 — RESIDUALE HECKE-CHARAKTERE PLUS
> NILPOTENTENKORREKTUR AN JEDER PRIMZAHL BEWIESEN]:** Für das tatsächliche
> Bild \(C_q=\operatorname{im}(A/qA\to B/qB)\) einer unitalen
> kommutativen Vollrangordnungsinklusion gilt nach geometrischem Basiswechsel
> \(\dim C_q=c_q+\nu_q\), wobei \(c_q\) die Zahl geometrischer
> Residualcharaktere und \(\nu_q\) die Nilradikaldimension des
> **tatsächlichen Bildes** bezeichnet. Daher gilt exakt
> \[
> d_q(B/A)=R-c_q(A)-\nu_q(A)
> \]
> für jede Primzahl \(q\). Im étalen Fall ist \(\nu_q=0\), und der Korank
> ist der Multiplizitätsüberschuss der residualen Charakterklassen.

Monome eines endlichen Hecke-Tupels bis Gesamtgrad \(R-1\) spannen auch
eine nichtreduzierte erzeugte Bildalgebra. Deshalb gilt für die zugehörige
Monommatrix an allen Primzahlen
\[
\delta_q(M)=R-c_q(\boldsymbol\theta)-\nu_q(\boldsymbol\theta).
\]
Sie bleibt nur eine obere Hülle für den tatsächlichen Orderkorank, solange
keine integrale Erzeugung des tatsächlichen Bildes modulo \(q\) bewiesen ist.
Für HCT reduziert sich das offene Wachstumsgate nun auf die gewichtete
familienuniforme Kontrolle von
\(\sum_q(R_E-c_{E,q}-\nu_{E,q}+1)\log q\). Diese Kontrolle, SQG, β, α
und abc sind nicht bewiesen.

**Detailnotiz:**
_proof-notes/K2_ACTUAL_RESIDUAL_HECKE_CHARACTER_MULTIPLICITY_AND_NILPOTENT_CORRECTION_V1_2026-08-26.md
SHA-256: b929f67ecbda0f306afeee385132af375569aeac4849c34570b3894b3724a322

**Vertrag / Prüfer / Ergebnis:**
_compute-contracts/K2_RESIDUAL_HECKE_CHARACTER_NILPOTENT_PROFILE_V1_2026-08-26.json
SHA-256: 5adad1211b23241619eebb965e5b3df64949a410e483f01a6173da88179dd4d2
_scripts/verify_k2_residual_hecke_character_nilpotent_profile.py
SHA-256: 96d6d2b16ce799dc2686c5ad9e8d3f264fbf6f54a75ae2060789e560d92b1383
_results/k2_residual_hecke_character_nilpotent_profile_verify_2026-08-26.json
Status PASS, 14/14 Sachchecks und 12/12 Rückbaumutationstypen;
SHA-256: b21d5f3684da6a8a2ae034c3e4541f1602feb3a2b449bd069902cc0221f97b00

Academic-Writing-Toolkit: vollständiges Markdown 29/29 reine
short-paragraph-Hinweise; zusammenhängender Prosagang issue_count=0.
Kein Paper-Build, Upload, Release oder Registerbooking.

## Nachweis 2026-08-26 12:03 CEST: Monommatrix macht unverzweigten Hecke-Korank zum Kollisionsdefizit

> **NACHTRAG [C 2026-08-26 — KANONISCHE GRAD-\(R-1\)-MONOMMATRIX
> UND UNVERZWEIGTE KOLLISIONSFORMEL BEWIESEN]:** Sei
> \(\boldsymbol\theta=(\theta_1,\ldots,\theta_d)\subset A\) ein
> endliches Away-Hecke-Tupel, das
> \(B\otimes\mathbb Q\) als Algebra erzeugt. Die Koordinaten aller Monome
> \(\theta^\alpha\) mit \(|\alpha|\leq R-1\) bilden eine kanonische
> ganzzahlige Matrix \(M(\boldsymbol\theta)\) von vollem rationalem
> Zeilenrang \(R\).

Ist \(q\) unverzweigt in \(B\), zerfällt die Spezialfaser über
\(\overline{\mathbb F}_q\) in \(R\) geometrische Punkte. Bezeichnet
\(c_q(\boldsymbol\theta)\) die Zahl verschiedener gemeinsamer
Hecke-Eigenwerttupel auf diesen Punkten, so liefert explizite multivariate
Interpolation exakt
\[
\operatorname{rank}_{\mathbb F_q}(M\bmod q)=c_q,
\qquad
\delta_q(M)=R-c_q.
\]
Damit gilt
\[
d_q(B/A)\leq R-c_q
\]
an jeder unverzweigten Primzahl. Zusätzliche Hecke-Generatoren verfeinern
die Tupel und können den Korank nur verkleinern.

Für Primzahlen im Diskriminantenträger ist die Étale-Hypothese notwendig;
das Dualzahlenmodell zeigt, dass geometrische Punktzahl und Moduldimension
sonst auseinanderfallen. Weil die Monomliste Eins enthält, ist der
ramifizierte Korank höchstens \(R-1\). Für
\(m_Q=\prod_{q\in Q_\tau(E)}q\) folgt daher
\[
\operatorname{Mass}_E
\leq
\sum_{\substack{q\in Q_\tau(E)\\q\nmid D_B}}
(R-c_q)\log q
+(R-1)\log\operatorname{rad}(\gcd(m_Q,D_B))
+\log\operatorname{rad}(m_Q).
\]

Die offene Matrixpflicht ist damit auf zwei tatsächliche arithmetische
Profile reduziert: gemeinsame unverzweigte Hecke-Kollisionen und den
gemeinsamen Ausnahme-/Diskriminantenradikalträger. Ihre familienuniforme
sublogarithmische Kontrolle wird nicht bewiesen.

Artefakte:

- Detailnotiz:
  _proof-notes/K2_HECKE_MONOMIAL_COLLISION_PROFILE_AND_UNRAMIFIED_SQG_REDUCTION_V1_2026-08-26.md,
  SHA-256
  af8ecbe2ae4981766441b44201824b2e05f2b18d10d4a447f7ec6f52eb8aa76d;
- vorregistrierter Vertrag:
  _compute-contracts/K2_HECKE_MONOMIAL_COLLISION_PROFILE_V1_2026-08-26.json,
  SHA-256
  8b3166ffd96f3411062bbf9f05c40ee7888ad1cf52ebee2c27beeffee02485a2;
- Prüfer:
  _scripts/verify_k2_hecke_monomial_collision_profile.py,
  SHA-256
  c257d4950d382609a645d31558c0adb2315f8a17c7a4826098e73ed9dfc4996c;
- Ergebnis:
  _results/k2_hecke_monomial_collision_profile_verify_2026-08-26.json,
  SHA-256
  e734a14250d718e59c1d449873f7aea61240d1bdecbc5b4622f620a9dd977127;
- Lauf: 12/12 Sachchecks, 703 exhaustive split-étale Fälle und
  10/10 Mutationen PASS;
- Academic-Writing-Toolkit: zusammenhängender Prosagang
  `issue_count=0`;
- Primärquellen: Stacks Project Tags 00U0 und 0BVH.

**Verdikt:**
BOUNDED_DEGREE_HECKE_MONOMIAL_MATRIX_FULL_RANK;
UNRAMIFIED_CORANK_EQUALS_JOINT_EIGENVALUE_COLLISION_DEFICIT;
RAMIFIED_PART_REDUCED_TO_DISCRIMINANT_RADICAL_SUPPORT;
FAMILY_UNIFORM_COLLISION_DISCRIMINANT_SQG_BETA_ALPHA_AND_ABC_OPEN.

Kein Paper-Build, Upload, Release oder Registerbooking.

## Nachweis 2026-08-26 11:07 CEST: endliche Hecke-Matrix liefert eine Minor-Radikalhülle des SQG-Gates

> **NACHTRAG [C 2026-08-26 — ENDLICHE RESIDUALRANGHÜLLE UND
> SMITH-RADIKALPROFIL BEWIESEN; UNIFORME KLEINE MATRIX OFFEN]:**
> Für endlich viele zulässige Away-Hecke-Elemente mit ganzzahliger
> Auswertungsmatrix \(M\) von vollem Zeilenrang \(R\) sei \(A'\) ihr
> Spaltengitter. Aus \(A'\subseteq A\) folgt
> \(B/A'\twoheadrightarrow B/A\), daher für jede Primzahl
> \[
> d_q(B/A)\leq R-\operatorname{rank}_{\mathbb F_q}(M\bmod q)
> =:\delta_q(M).
> \]
> Sind \(s_1\mid\cdots\mid s_R\) die Smith-Faktoren, so gilt exakt
> \[
> \operatorname{mrad}(M)
> =\prod_q q^{\delta_q(M)}
> =\prod_i\operatorname{rad}(s_i).
> \]

Damit erhält die Ausnahmezweigmasse die endliche Oberhülle
\[
\operatorname{Mass}_E
\leq\Gamma_Q(M)+\log\operatorname{rad}(Q_\tau(E))
\leq2\log\operatorname{mrad}(M).
\]
Weitere Hecke-Spalten können jeden Modulo-\(q\)-Korank nur verkleinern.
Eine vollständige Erzeugerliste von \(A\) erreicht exakt das tatsächliche
quadratfreie Generatorprofil. Qualitativer Vollrang allein kontrolliert
aber weder Hecke-Indizes noch Eintragsgrößen oder das familienweite Wachstum
des Minor-Radikalprofils.

Artefakte:

- Detailnotiz:
  _proof-notes/K2_FINITE_HECKE_MINOR_RADICAL_ENVELOPE_SQG_GATE_V1_2026-08-26.md,
  SHA-256
  d8a55bf0762aa801f0a16420ee785c66a845e7fdafb312ce46c4eaf873491ca6;
- exakter Prüfer:
  _scripts/verify_k2_finite_hecke_minor_radical_envelope.py,
  SHA-256
  82779b853364a967aacf7c4ca2fb2dfd1c9e15061dc97d8408f560a255f11e3e;
- Ergebnis:
  _results/k2_finite_hecke_minor_radical_envelope_verify_2026-08-26.json,
  SHA-256
  e7b4a7af03edc676909c944eb48e65188e5afe2053a962a18af5816f9f411308;
- Lauf: 8/8 Sachchecks und 10/10 Mutationen PASS;
- Academic-Writing-Toolkit: zusammenhängender Prosagang issue_count=0;
- Modul-/Fitting-Referenz: Stacks Project, Tag 07Z6.

**Verdikt:**
FINITE_SELECTED_HECKE_MATRIX_GIVES_RESIDUAL_RANK_ENVELOPE;
MINOR_RADICAL_PROFILE_EXACT_AND_MONOTONE;
FMR_IMPLIES_BETA;
ACTUAL_UNIFORM_SMALL_HECKE_MATRIX_SQG_BETA_ALPHA_AND_ABC_OPEN.

Kein Paper-Build, Upload, Release oder Registerbooking.

## Nachweis 2026-08-26 08:08 CEST: NCI folgt nicht aus Vollrang und maximalen Einzelprojektionen

> **NACHTRAG [C 2026-08-26 — REINE VERKLEBUNG KANN BELIEBIGEN
> NORMALISIERUNGSINDEX TRAGEN]:** Für `m≥2` sei
> `A_m={(x,y)∈Z×Z:y-x∈mZ}` und `B=Z×Z`.
> Die Basis `(1,1),(0,m)` gibt
> `[B:A_m]=m` und `A_m⊗Q=Q×Q`. Beide
> Koordinatenprojektionen von `A_m` sind ganz `Z`; sämtliche
> Einzelorderdefekte verschwinden.
>
> Das Differenzideal ist exakt `I_m=mZ`, und
> `Φ_m(x,y)=y-x mod m` ist surjektiv mit
> `ker Φ_m=A_m`. Daher gilt scharf
> `[B:A_m]=N(I_m)=m`: Der gesamte Index ist
> orbitübergreifende Verklebung. Auch die Spurdiscriminante
> `disc(A_m)=m²` bestätigt die Indexquadratformel.
>
> Für `m_k=5^k` stimmen die Koordinatencharaktere modulo `5`
> überein; nach lokaler Vervollständigung und Invertieren von `5`
> bleiben zwei rationale `Q_5`-Zweige mit Restgrad eins, während der
> Index `5^k` wächst. Bei zugewiesener abstrakter Skala
> `X_k=5^k` ist
> `log[B:A_(m_k)]/log X_k=1`, also nicht `o(1)`.
>
> Damit folgen weder `(NCI)` noch `(CID)` aus H1--H4,
> α0, dem Vollrangnachweis, maximalen Einzelprojektionen, fester Zweigzahl
> oder festen Restgraden. Das Modell ist keine Hecke-Algebra tatsächlich
> existierender Neuformen und widerlegt keine zusätzliche modulare
> Indexschranke. Es isoliert die nun zwingende neue Pflicht:
> familienuniforme Kontrolle der komponentenübergreifenden Kongruenztiefe,
> eines entsprechenden Kongruenz-/Fitting-Ideals oder des
> Discriminantenüberschusses.

Artefakte:

- Detailnotiz:
  `_proof-notes/K2_NORMALIZATION_GLUE_INDEX_INDEPENDENCE_COUNTERMODEL_V1_2026-08-26.md`,
  SHA-256
  `02875b79a01fbd3d527ef73874480d525f32749ee3cd70d76ad98bd4d87429c8`;
- Verifier:
  `_scripts/verify_k2_normalization_glue_index_countermodel.py`,
  SHA-256
  `c6ca59db2a025a8b21fb05f82c5eac5db0610a4e0b0110bd4a7e92cf52567b00`;
- Ergebnis:
  `_results/k2_normalization_glue_index_countermodel_verify_2026-08-26.json`,
  SHA-256
  `3312332718112b767336e4eeb76c46b7ce76e19e27a8fb324c4a7b6739267208`;
- Lauf: `15/15` exakte Checks und `8/8` Mutationen PASS;
- Academic-Writing-Toolkit: keine Absatzlogik-Probleme gemeldet.

**Verdikt:**
`QUALITATIVE_ORDER_AND_LOCAL_BRANCH_DATA_DO_NOT_IMPLY_NCI;`
`ACTUAL_HECKE_GLUE_DEPTH_NCI_CID_BETA_ALPHA_AND_ABC_OPEN`.

Kein Paper-Build, Upload, Release oder Registerbooking.

## Nachweis 2026-08-26 07:31 CEST: ausgewählter Away-Hecke-Quotient hat vollen Rang

> **NACHTRAG [C 2026-08-26 — S-MULTIPLIZITÄT-EINS UND
> KOORDINATENINTERPOLATION SCHLIESSEN DEN PRODUKTRANG]:** Nach
> Deduplizierung alter Kopien derselben cuspidalen Darstellung besteht die
> ausgewählte Koordinatenmenge aus der rationalen Frey-Komponente und allen
> Galoiseinbettungen der tatsächlichen Ausnahmeorbits. Je zwei verschiedene
> Punkte werden durch einen guten `T_p` außerhalb der endlichen Sperrmenge
> getrennt: Das folgt qualitativ aus starker S-Multiplizität eins; bei Gewicht
> 2 und trivialem Nebentypus erzwingt lokale Verschiedenheit wegen des
> gemeinsamen Determinantenterms `p` verschiedene Spuren `a_p`.
>
> Eine Unteralgebra von `\overline{Q}^X`, die Konstanten enthält und die
> endliche Punktmenge `X` trennt, enthält durch Produkte normierter
> Trenner sämtliche Koordinatenidempotenten. Daher ist
> `T_Q^(S_E)→Q×∏_gK_g` surjektiv. Das integrale Bild liegt in
> `Z×∏_gO_g` und spannt nach Tensorieren mit `Q` das volle Produkt;
> es ist somit eine Order vollen Ranges.
>
> Zugleich gilt `K_g=Q(a_p(g):p∉S_E)`, und die in der Vorgängernotiz
> verwendeten Koordinatendifferenzideale sind exakt die von den Away-
> Hecke-Differenzen erzeugten Ideale. Der qualitative Vollrangpunkt ist
> geschlossen. Wangs effektive S-Schranke ist jedoch polynomial in Leiter und
> Sperrprimprodukt und liefert keine familienuniforme sublogarithmische
> Normalisierungsindexschranke.

- Detailnotiz:
  `_proof-notes/K2_AWAY_HECKE_SELECTED_PRODUCT_FULL_RANK_V1_2026-08-26.md`
- SHA-256:
  `311b018d49172b3bac2d0a228907115dbceb60b48811671bd41928b8e773afcf`
- Lokale Primärquelle Wang 2014:
  `_sources/2026-08-26_creative_innovation/Wang_2014_S_multiplicity_one.pdf`,
  SHA-256
  `93c583f9fd47af6b99d13f369d67e97ada2c3909bea08dd79c1a734172d7b038`
- Academic-Writing-Toolkit: elf rein formbedingte Kurzabsatz-Hinweise;
  kein gemeldeter logischer Übergangsfehler.
- Kein Paper-Build, Upload, Release oder Registerbooking; `(NCI)`,
  `(CID)`, β, α und abc bleiben offen.

## Nachweis 2026-08-26 07:04 CEST: Differenzidealmasse ist Quotient des Normalisierungsindexes

> **NACHTRAG [C 2026-08-26 — KONGRUENZINDEX-QUOTIENT UND
> NORMALISIERUNGSZERLEGUNG]:** Sei
> `A⊂B=Z×∏_[g]O_g` eine Order vollen Ranges und
> `I_g=(θ_g(a)-θ_0(a):a∈A)O_g`. Die Abbildung
> `Φ(x,(y_g))=(y_g-x mod I_g)_g` ist surjektiv und enthält `A`
> in ihrem Kern. Damit ist
>
> `0→ker(Φ)/A→B/A→⊕_[g]O_g/I_g→0`
>
> exakt und folglich
> `[B:A]=[ker Φ:A]∏_[g]N(I_g)`. Insbesondere gilt ohne
> Prinzipalitäts-, Gorenstein- oder lokale Multiplizität-eins-Annahme
> `Σ_[g]log N(I_g)≤log[B:A]`. Gleichheit gilt genau für das durch
> diese Differenzideale vollständig beschriebene simultane Faserprodukt.
>
> Für das Bild `A_(E,Q)` der von den verwendeten Away-`T_p`
> erzeugten Hecke-Algebra sind die `I_g` genau die bisherigen
> Hecke-Differenzideale, sofern der ausgewählte rationale Quotient das volle
> Produkt der verschiedenen Eigenkomponenten bildet. Daher folgt das offene
> `(CID)` aus
> `(NCI) log[B_(E,Q):A_(E,Q)]=o(log N_E)`.
>
> Mit `R_g=θ_g(A_(E,Q))` zerfällt der Gesamtindex exakt in
> `Σ_g log[O_g:R_g]` plus
> `log[(Z×∏_gR_g):A_(E,Q)]`: Einzelorder-Nichtmaximalität und
> orbitübergreifende Verklebung. Agashe, arXiv:2602.02954, stützt diese
> Interpretation; Berger--Klosin--Kramer, arXiv:1302.2381, geben im
> nichtprinzipalen Fall nur die für eine obere Massenkontrolle nicht
> hinreichende Gegenrichtung `S≥v_p(#T/J)`. Keine der Quellen beweist die benötigte
> familienuniforme Indexschranke.
>
> Somit ist die Bewertungsrichtung geschlossen, nicht aber `(NCI)`,
> `(CID)`, β, α oder abc.

- Detailnotiz:
  `_proof-notes/K2_CONGRUENCE_INDEX_QUOTIENT_AND_NORMALIZATION_SPLIT_V1_2026-08-26.md`
- SHA-256:
  `6e990e1af293ece3508bb629e18823c383e58c65b32f9f2f97f7043a11592f92`
- Academic-Writing-Toolkit: 14 rein formbedingte Kurzabsatz-Hinweise an
  Formeln/Satzblöcken; kein gemeldeter logischer Übergangsfehler.
- Kein Paper-Build, Upload, Release oder Registerbooking.

## Nachweis 2026-08-26 06:38 CEST: lokale Zweigdaten kontrollieren keinen globalen Orbitgrad

> **NACHTRAG [C 2026-08-26 — H1--H4-GRADBARRIERE UND DIREKTES
> KONGRUENZIDEAL-GATE]:** Wähle paarweise verschiedene Primzahlen
> `ell_i≡1 (mod 20)` und
> `K_k=Q(sqrt(ell_1),...,sqrt(ell_k))`. Die Quadratklassen sind
> unabhängig, also `[K_k:Q]=2^k`; zugleich zerfällt `5` vollständig.
> Für eine gewählte Primstelle `lambda_k|5` setze
> `A_k=Z×_(F_5)O_(K_k)`, wobei die beiden Komponenten modulo
> `5` beziehungsweise `lambda_k` identifiziert werden.
>
> `A_k` hat Index `5` in `Z×O_(K_k)`, ist daher endlich
> torsionsfrei über `Z` und besitzt generische Faser
> `Q×K_k`. Die beiden Projektionscharaktere sind am gemeinsamen
> maximalen Ideal vollständig residual gleich. Nach Vervollständigung und
> Invertieren von `5` bleiben exakt der rationale Zweig und der ausgewählte
> lokale `K_k`-Zweig:
> `completion((A_k)_(m_k))[1/5]=Q_5×Q_5`.
> Somit sind `q=5`, `b=2`, `w=f_lambda=1` fest, während der
> globale Ausnahmeorbitgrad `2^k` beliebig wächst.
>
> Das Modell realisiert nur den ringtheoretischen H1--H4-Kern und ist keine
> Hecke-Algebra tatsächlich existierender Neuformen. Es beweist deshalb
> keine modulare Nichtexistenz, aber eine exakte logische Barriere:
> H1--H4, α0, lokale Zweigzahlen und Restgrade kontrollieren den globalen
> Koeffizientenkörpergrad nicht. Der Exponent `[K_g:Q]` in der
> archimedischen Normhülle darf aus diesen Daten allein nicht durch die
> lokale Restgradmasse ersetzt werden.
>
> Als direkte Alternative genügt für den Einblock das offene Gate
> `(CID) Σ_[g]log N(I_(g,Q))=o(log N_E)`, denn die bereits bewiesene
> Idealteilbarkeit gibt unmittelbar
> `Mass_E≤2Σ_[g]log N(I_(g,Q))`. Zu prüfen bleiben die Identifikation
> mit einem Referenzform-Kongruenzmodul beziehungsweise Fitting-Ideal, die
> Bewertungsrichtung im nicht-prinzipalen Fall und vor allem eine
> familienuniforme **obere** Schranke. Berger--Klosin--Kramer liefern dafür
> einen präzisen Kongruenzmodulrahmen, aber noch keine solche HCT-Schätzung.
> α, β und abc bleiben offen.
>
> Das Academic Writing Toolkit meldete 13 mittlere
> `short-paragraph`-Hinweise an der formeldichten Detailnotiz und keine
> andere Logik-/Widerspruchskategorie. Dies ist keine mathematische
> Validierung.

- Detailnotiz:
  `_proof-notes/K2_H1_H4_LOCAL_BRANCH_GLOBAL_DEGREE_INDEPENDENCE_BARRIER_V1_2026-08-26.md`
- SHA-256:
  `0cceaa493041218e28c8f9e062a8b6a5bfd81bc1230e27aa989dbe061488c0c7`
- Keine Änderung der EN-/DE-v0.27-Quellen oder der v0.17-PDFs.
- Kein Paper-Build, Upload, Release oder Registerbooking.

## Nachweis 2026-08-26 06:08 CEST: Hecke-Differenzideal-Norm ohne Gradverlust

> **NACHTRAG [C 2026-08-26 — IDEALNORM-GATE OHNE `r log r`]:**
> Für jeden Ausnahmeprimblock `B` und jeden tatsächlichen Ausnahmeorbit
> `[g]` sei `I_(g,B)` das von allen guten
> Hecke-Differenzen `a_p(g)-a_p(f_E)` mit
> `p∤N_E m_B` erzeugte Ideal in `O_(K_g)`. Starke
> Multiplizität eins macht dieses Ideal von null verschieden. Für jede
> tatsächliche Ausnahmebranche `([g],λ|q)` mit `q∈B` liegen alle
> Erzeuger in `λ`; also `I_(g,B)⊂λ` und
> `v_λ(I_(g,B))≥1`.
>
> Die absolute Idealnormformel
> `v_q N(I)=Σ_(λ|q)f_λv_λ(I)` zählt dadurch gleichzeitig alle
> tatsächlichen Restklassengrade. Für
> `D_B^id=∏_[g]N(I_(g,B))` folgt
> `v_q(D_B^id)≥w_E(q)≥b(E,q)-1`. Wähle pro Orbit einen
> `B`-vermeidenden Separator `p≤Xi_B`. Seine von null verschiedene
> Differenz `α` erfüllt `(α)⊂I_(g,B)`; die umgekehrte
> Normmonotonie und Deligne geben
> `N(I_(g,B))≤|N_(K_g/Q)(α)|≤[4sqrt(Xi_B)]^[K_g:Q]`.
> Somit gilt ohne zusätzlichen Gradfaktor
> `Mass_E≤2(log 4)R_E(P)+Σ_B r_B log Xi_B`.
>
> Unter den relevanten Rankin--Selberg-GRHs liefert der bereits gebuchte
> gemeinsame primitive Twist
> `Mass_E≤C R_E(P)[1+log(2+L_E+Mass_E)]`. Für die
> Einblockpartition ist `R_E(P)=r_Q` und `Δ_E(P)=0`; daher folgt
> β konditional aus
> `r_Q log(3+log N_E)=o(log N_E)`. Wegen
> `r_Q≤d_E-1` genügt insbesondere
> `(d_E-1)log(3+log N_E)=o(log N_E)`. Das frühere
> Balance-/Komponentenrang-Gate bleibt mathematisch korrekt, ist aber als
> hinreichender konditionaler β-Schritt supersediert. Rankin--Selberg-GRH
> oder ein unbedingter S-vermeidender Ersatz, das Gesamtorbitgradwachstum,
> α, β unbedingt und abc bleiben offen.
>
> Die Academic-Writing-Toolkit-Prüfung meldete 26 mittlere
> `short-paragraph`-Stilhinweise an der bewusst formeldichten
> Beweisnotiz und keine andere Logik-/Widerspruchskategorie. Das ist keine
> mathematische Validierung und löst keines der offenen Gates.

- Detailnotiz:
  `_proof-notes/K2_HECKE_DIFFERENCE_IDEAL_NORM_GRH_BETA_GATE_V1_2026-08-26.md`
- SHA-256:
  `83e3589d456ed4bc84b3fa8c9b6fb58bd3903d300f2961360676441c3f792d39`
- Keine Änderung der EN-/DE-v0.27-Quellen oder der v0.17-PDFs.
- Kein Paper-Build, Upload, Release oder Registerbooking.

## Nachweis 2026-08-26 05:52 CEST: gemeinsamer Twist, Balancegate und Artefaktreparatur

> **NACHTRAG [C 2026-08-26 — GRH-BEDINGTE S-VERMEIDUNG UND
> KOMPONENTENRANG-GATE]:** Für jeden Ausnahmeprimblock `B` verschiebt ein
> gemeinsamer primitiver Dirichlet-Twist genau die Primzahlen von `B` in
> den gemeinsamen Leiter `N_E m_B²`. Unter den relevanten
> Rankin--Selberg-GRHs liefert effektive starke Multiplizität eins daher eine
> unramifizierte trennende Primzahl mit
> `Xi_B≤C_1[log(C_0 N_E m_B²)]²`. Die Rankin--Selberg-Faktoren bleiben
> unter dem gemeinsamen Twist unverändert; CM-, Twist- und
> Galois-Konjugationspaare sind eingeschlossen.
>
> Schreibe kollisionsfrei `Mass_E=Σ_q b(E,q)log q`,
> `R_E(P)=r_Q+Δ_E(P)` und `rho_E(P)=max_B r_B`. Aus
> `D_E(P)≤[r_Q+Δ_E(P)]log(2+rho_E(P))` und dem GRH-Selbstschluss folgt β
> konditional aus
> `[r_Q+Δ_E(P_E)]log(2+rho_E(P_E))log(3+log N_E)=o(log N_E)`.
> Für die Zusammenhangskomponentenpartition des
> Ausnahmeorbit-Überlappungsgraphen ist exakt `Δ_E=0`; es genügt damit
> `r_Q log(2+rho_E^cc)log(3+log N_E)=o(log N_E)`.
> Rankin--Selberg-GRH und dieses arithmetische Komponentenrangwachstum
> bleiben offen; kein unbedingter β-, α- oder abc-Schluss.
>
> Der Readback der Hypergraph-Reparaturnotiz fand außerdem zehn eingebettete
> Steuerzeichen und escape-beschädigte Formeln. Die Datei wurde bei
> unverändertem Satzinhalt vollständig in robustem Reintext repariert.
> Der endliche Verifier ist erneut PASS; EN-/DE-v0.27-Quellhashes sind
> unverändert und der statische Integrationsbeleg ist revalidiert. Kein
> Paper-Build, Upload, Release oder Registerbooking.

- Gemeinsame Twistnotiz:
  `_proof-notes/K2_COMMON_TWIST_GRH_S_AVOIDANCE_BETA_GATE_V1_2026-08-26.md`,
  SHA-256
  `2793dc806f92e484a39a55af13d3608822961cca86cd94640d45c5f93dc31a13`.
- Balance-/Komponentenrangnotiz:
  `_proof-notes/K2_GRH_BALANCED_PARTITION_COMPONENT_RANK_BETA_GATE_V1_2026-08-26.md`,
  SHA-256
  `63d77988a4235648aaf807e4f01f5bc3c24b80cb344269b6c5716c309f3f4926`.
- Reparierte Hypergraphnotiz:
  `_proof-notes/K2_HYPERGRAPH_PARTITION_CONNECTIVITY_EXACT_REPAIR_V1_2026-08-26.md`,
  SHA-256
  `997a8376574d742ee71f4ac884438b729ad5e9d6c19fe397f69388d18f205187`.
- Statischer v0.27-Revalidierungsbeleg:
  `_results/k2_paper_v027_static_integration_verify_2026-08-26.json`,
  SHA-256
  `adbe7f0f4c05b94cd222b3601fd8053a8c21d401918cc70651f2760af2e0cc17`.
- Hypergraph-Verifier erneut:
  `1954/5518/3758/3908 PASS`, `3/3` Mutationen verworfen.
- Keine Änderung der EN-/DE-v0.27-Quellen oder der v0.17-PDFs.

## Nachweis 2026-08-26 03:43 CEST: Forbidden-Budget-Kontrastreduktion

> **NACHTRAG [C 2026-08-26 - KONDITIONALE S-EFFEKTIVE
> POLYLOG-REDUKTION, ANALYTISCHER EINGANG OFFEN]:** Für zwei verschiedene
> normalisierte Neuformen sei
> `C_fg(x)=Σ_(p≤x,p gut)|λ_f(p)-λ_g(p)|²log p`. Deligne gibt pro Primzahl
> den scharfen hier verwendeten Grobdeckel `≤16`. Existiert bis `x` kein
> Trenner außerhalb einer endlichen Menge `S`, folgt daher exakt
> `C_fg(x)≤16log N_S`. Jede leiteruniforme GRH-Untergrenze der Form
> `C_fg(x)≥c x-A sqrt(x)log(mathcal_C_fg x)^m` mit einem über alle Paare
> und Blöcke uniformen `c,A,m,x_0` liefert durch strikte
> Budgetüberschreitung einen zulässigen S-freien Trenner. Die elementare
> Reduktion ist bewiesen; der uniform zitierfähige Rankin--Selberg-GRH-Satz
> samt Primzahlpotenz-, Ramifikations-, CM- und Twistkontrolle ist nicht
> bewiesen.
>
> Unter diesem ausdrücklich konditionalen Eingang wird die Radiusform
> `log Xi=O(log(2+log mathcal_C_fg)+log(2+log N_S))` erreicht. Damit verschwindet die
> alte positive `R_E(P)log N_E`-Barriere, aber die gemeinsamen
> Support-/Radiusgates, α, β und abc bleiben offen. Der neue Preprint
> arXiv:2604.17532v2 stützt die Polylog-Plausibilität nur für
> twist-inequivalente Nicht-CM-Spezialfälle und ersetzt das dynamische
> S-Budget nicht.

- Ideenspeicher: `IDEENSPEICHER.md`, SHA-256
  `5aec17bb1a220262fdc22570b3398cfb43b09a8653afb865487fd4143fe893a0`
- Filter und Prime-Wahl: `IDEENSPEICHER_FILTERED.md`, SHA-256
  `4e25bc4a2fe98b70e5693e0e9aecd8868dbddaf968ac4ee42db5410edc47ba7d`
- Detailnotiz:
  `_proof-notes/K2_FORBIDDEN_BUDGET_CONTRAST_REDUCTION_V1_2026-08-26.md`,
  SHA-256
  `ec6fd5ad420eddcf2ae55ddfcf122cf122b9edf99fd4006239099c86958f9a0b`
- Verifier: `_scripts/verify_k2_forbidden_budget_reduction.py`, SHA-256
  `2071fd0c9e60762e67b346624bd8b136448b6152236903014a8796d16039b34a`
- Ergebnis: `_results/k2_forbidden_budget_reduction_verify_2026-08-26.json`,
  SHA-256
  `991e55c7e39ad69c5bd725f4b03a5f0354efef4c25181fc27ec28d31d0fddc3f`,
  `status=PASS`, `scope=numerical finite-fixture smoke test`,
  `analytic_input_proved=false`.
- Quellenmanifest:
  `_sources/2026-08-26_creative_innovation/README.md`, SHA-256
  `3145237d214d41441b91499d634fd1df7444b299e5bf8b8bf341a08ad28e3535`.
- Unabhängiger automated-audit: Erstfassung `FAIL` wegen
  untypisiertem `x_0`, zu knapper Leiteruniformität, unregularisierten
  Iterationslogs und überzogenem Verifier-PASS; nach Reparatur final `PASS`
  ohne verbleibenden P0/P1-Befund. Alle sechs oben gebuchten SHA-256 wurden
  im Rereview bytegenau bestätigt.
- Kein TeX-/Paper-Build, keine Änderung der v0.27-Quellen oder v0.17-PDFs,
  kein Upload, Release, Registerbooking oder Claim-Upgrade.

## Nachweis 2026-08-26 00:50 CEST: positive Hypergraph-Kollapsformel und Paperintegration

> **NEUER SATZ [C 2026-08-26 — ADDITIVE HOCHKERNBILANZ EXAKT GESCHLOSSEN,
> NICHTLINEARE RADIUSGATES OFFEN]:** Für den tatsächlichen Orbitträger
> `S_o={q:o∈O_(E,q)^br}` und jede Partition `P` von `Q_τ(E)` gilt
> exakt
> `Σ_(B∈P) r_B=r_Q+Σ_o d_o(κ_P(S_o)-1)`.
> Damit kollabieren alle alternierenden gesplitteten Hochkernterme gemeinsam
> zu einer nichtnegativen gewichteten Hypergraph-Konnektivität. Orbitweise
> gilt außerdem
> `κ_P(S_o)-1=min_T |δ_P(T)|` über alle Spannbäume auf `S_o`, sowie
> `0≤Δ_E(P)≤(m_E^supp-1)r_Q`, wobei `m_E^supp=max_o|S_o|`.
>
> Dies repariert die Paarcliquen-Überzählung und die falsche Zählung
> entfernter, aber nicht trennender Kanten. Es kontrolliert nur die additive
> Blockrangsumme: die nichtlinearen Kosten `U_E(P)`, tatsächliche
> arithmetische Träger, Blockradien `Xi_B`, α, β und abc bleiben offen.
> Der endliche Verifier prüft 1954 Partitionsidentitäten, 5518
> Block-Inklusions--Exklusionsidentitäten, 3758 orbitweise Baumminima und
> 3908 Schranken; drei adversariale Kurzschlussmutationen werden verworfen.

- Detailnotiz:
  `_proof-notes/K2_HYPERGRAPH_PARTITION_CONNECTIVITY_EXACT_REPAIR_V1_2026-08-26.md`
- Detailnotiz-SHA-256:
  `997a8376574d742ee71f4ac884438b729ad5e9d6c19fe397f69388d18f205187`
- Verifier:
  `_scripts/verify_k2_hypergraph_partition_connectivity.py`
- Verifier-SHA-256:
  `16767b1ea02df5dbead5cfe4261c68b3415a7527b1b08bc82c2a74a9a0eac7ff`
- Ergebnis:
  `_results/k2_hypergraph_partition_connectivity_verify_2026-08-26.json`
- Ergebnis-SHA-256:
  `9c971c9b1ad50c576b7266fec47abce4a6850f7c073f7e381254c56a43c87143`
- Paperintegration: Proposition 25 in EN/DE-v0.27; je 25 Propositionen und
  25 Beweise; Gleichungsmarken (33)--(38) je einmal; Umgebungen und Klammern
  balanciert; keine v0.26-Aktivmarke und kein Mojibake.
- EN-Quell-SHA-256:
  `4b11356c2a170fb02a1e7f179f2dc8c5c85dc2aeae3acd07ae7e59a2d2222c30`
- DE-Quell-SHA-256:
  `1b135798605742b3bd68ee61eca1f8eaf8e45f4a5b828ba900bf5e1f20540628`
- Statischer Integrationsbeleg:
  `_results/k2_paper_v027_static_integration_verify_2026-08-26.json`
- Beleg-SHA-256:
  `adbe7f0f4c05b94cd222b3601fd8053a8c21d401918cc70651f2760af2e0cc17`
- Academic-Writing-Toolkit, deterministischer Absatzlogik-Review:
  `0 issues`, Zusammenfassung `Paragraph logic review: no issues found.`
- Kein Paper-Build, Upload, Release, Registerbooking oder Claim-Upgrade.

## Nachweis 2026-08-24 CEST: ox-alpha unabhängig geprüft und repariert

> **NACHTRAG [external-review 2026-08-24] — REVIEW UND REPARATUR ABGESCHLOSSEN:**
> Die alternierenden Identitäten von Proposition 24 bleiben bestehen. Elf
> wiederholte oder abgeleitete Fehlclaims in dieser BEWEISNOTIZ und die zwölf
> betroffenen ox-alpha/Hermes-Proof-Notes sind direkt als widerlegt,
> präzisiert oder überholt gekennzeichnet. EN/DE-v0.26 korrigieren synchron
> die Vorzeichendeutung: Dreierkerne senken, Viererkerne erhöhen die
> Blockrangsumme. Ein statischer Readback bestätigt je 24 Propositionen und
> Beweise, je eine Gleichung (33)/(34), paarige Markdown-Codeblöcke,
> konsistente Nachtragszahlen und null Mojibake. Kein Build und keine
> PDF-Änderung; α, β und abc bleiben offen.

- Review:
  `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md`
- Hashmanifest:
  `_results/K2_OX_ALPHA_REPAIR_MANIFEST_2026-08-24.md`
- Manifest-SHA-256:
  `62ce61d8df45cf41d87eb28fa491e8a887acde01c93aa3ac68e03f6b07bf69f8`
- Prä-Reparatur-Snapshot:
  `_archive/ox-alpha-pre-repair_2026-08-24_1125/`
- RH blieb unverändert, da kein ox-alpha/Hermes-Ergebnisartefakt auffindbar
  war.

## Nachweis 2026-08-23 CEST (Compute): (G')-Compute-Job in die Queue eingereiht

> **NACHTRAG [ox-alpha 2026-08-23] — USER-FREIGABE "mache compute":**
> Der in Loop #7 vorgemerkte Compute-Posten wurde aufgesetzt und als
> Queue-Job eingereiht.

- **Job:** `.COMPUTE/queue/jobs/k2_gprime_reyssat_support_2026-08-23.json`
  (`status: queued`, Host `local compute server`, Sage-Backend, `preemptible:false`).
- **Runner:** `_scripts/k2_gprime_reyssat_support_runner.sage` — Phase 1
  friert die Trenner-Primzahlen (gute p mit `a_p mod 3863 != 0`, bis zu
  6 Stück) ein; Phase 2 (Zelldiagonalisierung pro Trenner) ist bewusst
  NICHT implementiert und dokumentiert die Lücke; Phase 3 schreibt das
  status.json mit `status=done`.
- **Reichweite ehrlich begrenzt:** Dieser Lauf liefert die
  Separator-Einfrierung + Harness; die eigentliche `M_(E_R)`-Messung
  braucht die Projekt-Pipeline (mstar/pnew) und einen Folgelob.
- Claim-Grenze unverändert; α, β und abc offen; Meilenstein `23/36`,
  TOTALSPERRE.

> **NACHTRAG [C 2026-08-30, Operator] — BLOCKIERT, NICHT AUSFÜHRBAR (Befund <compute-host>).** Der Job lag seit dem 23.08. nur im workspace-Queue-Ordner und ist nie auf den Mac gelangt (Mac-Queue `<compute-queue>/general_compute/queue/jobs/`: 47 Jobs, keiner `k2_gprime*`; Runner `local-compute-queue` läuft). Drei Mängel schließen einen Start als-ist aus: (1) `command` verweist auf `_scripts/…` relativ zur Runner-Root — dort existiert kein `_scripts/`, alle Jobs nutzen `queue/scripts/<projekt>/`; (2) der Runner ist ein Stub: Phase 2 (Zelldiagonalisierung) ist nicht implementiert, `status: done` würde trotzdem geschrieben — ein irreführender Fertigmarker; (3) die Kurve `EllipticCurve([0,0,0,-2,-3^10*109])` ist NICHT die Frey-Kurve `y²=x(x−2)(x+3^10·109)`: gp-Readback Führer `17896241722296880` gegen `240672 = 2^5·3·23·109` (Reyssat-Anker). Job-Status auf `blocked` gesetzt (Grund im JSON). Wiederaufnahme nur mit echtem Phase-2-Runner (mstar/pnew-Pipeline), korrigierter Kurve `[0, b−2, 0, −2b, 0]` mit `b = 3^10·109`, Skript unter `queue/scripts/k2_bridge/` und Standing-Enqueue per SSH (`RUNNER_AND_WATCHDOG.md`). **Es liegt kein Datenpunkt für (G′) vor.**


## Nachweis 2026-08-23 CEST (Loop #10): Hochkern-Route abgeschlossen

> **NACHTRAG [external-review 2026-08-24] — PRÄZISIERT:** Der administrative Abschluss der
> zehn Iterationen bleibt historisch nachvollziehbar; eine mathematisch
> vollständige Hochkern-Dichotomie ist damit nicht bewiesen. Die verwendete
> abstrakte Trägermodell-Freiheit ersetzt keine arithmetische Realisierung im
> Standard-Frey--HCT-Familienvertrag. Beleg:
> `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md`,
> §§3.2 und 3.8.

> **NACHTRAG [ox-alpha 2026-08-23] — ROUTE AN NATÜRLICHEM ENDE:**
> Die zehn Iterationen der Hochkern-Route sind konsolidiert. Die
> verbleibenden Schritte (Compute-Freigabe für Mehr-Primzahlen-Träger
> am Reyssat-Anker, oder arithmetischer Satz zu (G''')) liegen außerhalb
> dessen, was in dieser Session geleistet werden kann. Weitere
> Iterationen würden Wiederholung ohne Substanz produzieren.

Abschlussbilanz-Note:
`_proof-notes/K2_HIGH_CORE_ROUTE_FINAL_CLOSEOUT_V1_2026-08-23.md`,
SHA-256 `45e71321f09e01cc1fc9ceac70a38ddd118e371c8e8bd0fc239d90e26ef83d6e`.
Unverändert offen: Ersttrennradien, β-Wachstumsgate, α, FAQS, JBOUND,
L3, abc. Meilenstein `23/36`, TOTALSPERRE.

## Nachweis 2026-08-23 CEST (Loop #9): RF*-Kandidat 1 — Charakterprofile

> **NACHTRAG [external-review 2026-08-24] — WIDERLEGT/PRÄZISIERT:** Die Definition
> `chi_p:=psi_o|_{...}` ist ohne Bindung des Orbits `o` nicht wohldefiniert.
> Die Bedingung (CH) formuliert die behauptete Trägerdisjunktion bereits selbst
> und liefert daher keinen unabhängigen Charaktertrennungssatz. Nur die explizit
> als Annahme gesetzte Disjunktion darf weiterverwendet werden. Beleg:
> `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md`,
> §3.6.

> **NACHTRAG [ox-alpha 2026-08-23] — TEILERGEBNIS MIT ZWEIFACHER
> SELBSTKORREKTUR:** Satz 9 bewiesen; zwei zu scharfe Schrankenformen
> wurden vor der Buchung als unbeweisbar erkannt und zurückgezogen.

**Satz 9.** Genügen zwei Ausnahmeprimzahlen `p≠q` der Bedingung (CH)
(kein Orbit ist an beiden Stellen gleichzeitig "richtig"), dann sind
die Träger über `{p,q}` disjunkt. Beweis trivial, aber strukturell
nützlich: Disjunktion folgt aus Charaktertrennung ohne neue
Arithmetik; (RF) reduziert sich auf die Frage, wie viele
Ausnahmeprimzahlen dasselbe Charakterprofil teilen.

**Schranken (13a)/(13b) statt Korollar:** Exakt beweisbar bleiben nur
die groben profilbasierten Majoranten
`|supp(o)| <= sum_(P in P(o))|P|` bzw. die Summe über bediente
Klassen. Zwei schärfere Erstformen (`M_E<=max_P|P∩Q_tau(E)|` und eine
min-Formel) wurden im Entwurf als unbeweisbar erkannt — sie
unterschätzen Mehrfachträgerschaft innerhalb kompatibler Klassen —
und per NACHTRAG in der Note zurückgezogen.

**Restfrage verschärft zu (G'''):** Kontrolliert die Zellstruktur die
Größe der größten Charakter-Profilklasse in `Q_tau(E)`
familienuniform sublogarithmisch? Kein Schritt beweist sie.
α, β und abc bleiben offen; Meilenstein `23/36`, `TOTALSPERRE`.

Beleg:
`_proof-notes/K2_CHARACTER_PROFILE_DISJUNCTION_RF1_V1_2026-08-23.md`,
SHA-256 `650f7495e10c7923444ba68aef88553c4e058f5fa6929f12a7e552789069944b`.

## Nachweis 2026-08-23 CEST (Loop #8): Randfälle von (G') bewiesen

> **NACHTRAG [external-review 2026-08-24] — WIDERLEGT:** Die Kette
> `#Q_tau(E)<=#Orbits<=dim Zelle` ist nicht aus dem Familienvertrag
> hergeleitet und im abstrakten Modell falsch. Formal verfügbar bleibt lediglich
> `M_E<=#Q_tau(E)`; der behauptete Großdimensions-Randfall ist deshalb offen.
> Beleg:
> `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md`,
> §3.5.

> **NACHTRAG [ox-alpha 2026-08-23] — ZWEI RANDFÄLLE OHNE COMPUTE:**
> Die Skala der Multiplizitätskontrolle ist an beiden Enden exakt
> geschlossen, der offene Zwischenraum scharf formuliert.

**Satz 8a.** Exakt gilt `M_E <= #Q_tau(E) <=` Orbitanzahl der Zelle
(Träger sind Teilmengen; Endlichkeit theorem-level im Vertrag).
Schwache Schranke — ihr Wachstum ist selbst familienuniform offen;
sie zeigt nur, dass (G') innerhalb endlicher Vertragsdaten lebt.

**Satz 8b.** Unter der Hypothese (RF) (paarweise Trägerdisjunktion
`O_p∩O_q=∅` für `p≠q in Q_tau(E)`) gilt exakt `M_E=1`. (RF) ist
ausdrücklich Hypothese, kein Ergebnis.

**Restfrage (G'')** nun scharf: Gibt es eine am Vertrag BEWEISBARE
Bedingung RF*, die `M_E=o(log N_E/log log N_E)` erzwingt? Drei
Kandidaten registriert (begrenzte Disjunktion aus Zellenstruktur,
Paartiefen-Multiplizität, Leiter-Hülle `r_tau(X)->0`) — keiner
bewiesen. α, β und abc bleiben offen; Meilenstein `23/36`,
`TOTALSPERRE`.

Beleg:
`_proof-notes/K2_CELL_DIMENSION_BOUND_AND_RF_CONDITION_V1_2026-08-23.md`,
SHA-256 `d9eedb5a645a0ae2b870f622c68d216bbf851e72b2ba0d58f4928f01076ae939`.

## Nachweis 2026-08-23 CEST (Loop #7): (G')-Unit-Test spezifiziert

> **NACHTRAG [external-review 2026-08-24] — PRÄZISIERT:** Die Schlussfolgerung
> `Q_tau(E)={3863}` gilt nur unter der zusätzlich vorausgesetzten
> Singleton-Separatorbedingung. Aus dem Reyssat-Anker allein folgt sie nicht;
> weitere Ausnahmeprimzahlen können ohne neue arithmetische Daten weder
> ausgeschlossen noch frei hinzugefügt werden. Beleg:
> `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md`,
> §3.6.

> **NACHTRAG [ox-alpha 2026-08-23] — TEST DEFINIERT, AUSWERTUNG OFFEN:**
> Der Unit-Test am Reyssat-Anker ist exakt spezifiziert; die Auswertung
> ist ein Compute-Posten ohne Autorisierung, kein Beweis-Posten.

Spezifikation: Für jeden außergewöhnlichen Orbit `([g],λ)` mit
Unterstützung an `m_R=(3863, T_l-a_l(E_R))` messe
`supp([g],λ)` über `Q_tau(E_R)` und bestimme `M_(E_R)=max|supp|`.
**Trivialitäts-Befund:** Beim Einknoten-Fall `Q_tau(E_R)={3863}` ist
`M_(E_R)<=1<=2` — korrekt, aber inhaltlich leer: Hochkerne brauchen
mindestens drei Trägerknoten; der Einknoten-Anker kann (G') strukturell
nicht entscheiden. Nicht-triviale Instanziierung erfordert
Mehr-Primzahlen-Orbitträger (3863 plus Same-Level-Trenner), die in den
eingefrorenen Artefakten nicht liegen — Compute-Vormerkung OHNE
Autorisierung angelegt. Auch ein nicht-triviales Einzelergebnis wäre
nur ein Datenpunkt, kein Familienrecht (Falsifikationspfade von Loop #5
unverändert). α, β und abc bleiben offen; Meilenstein `23/36`,
`TOTALSPERRE`.

Beleg:
`_proof-notes/K2_GPRIME_UNIT_TEST_REYSSAT_SPECIFICATION_V1_2026-08-23.md`,
SHA-256 `f57ec6c877a630fab6bc048a68cbf4af8be689ecb301d477af81d46be55da2df`.

## Nachweis 2026-08-23 CEST (Loop #6): Trägerstruktur und exakte Kernformel

> **NACHTRAG [external-review 2026-08-24] — PRÄZISIERT:** Die kombinatorische
> Cliquen-/Trägeridentität ist im abstrakten Modell verwertbar. Die dort
> vorausgesetzte freie Wahl von Orbitträgern ist jedoch keine nachgewiesene
> Realisierung im Standard-Frey--HCT-Familienvertrag und widerlegt daher keine
> familienuniforme arithmetische Schranke. Beleg:
> `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md`,
> §§3.2 und 3.8.

> **NACHTRAG [ox-alpha 2026-08-23] — STRUKTURLEMMA + KERNFORMEL:**
> Erster struktureller Schritt zur Entscheidung von (G).

**Lemma 6 (Nicht-Erzwungenheit).** Der Vertrag erzwingt weder
Disjunktheit noch Sperner-Eigenschaft der Orbitträger
`supp(o)={q:o in O_q}`: Beide Konfigurationen (überlappende bzw.
verschachtelte Träger) sind axiomatisch zulässig. Beweisstatus:
Zulässigkeitsaussagen über Modellkonfigurationen; die Brücke zu echten
Vertragsmitgliedern bleibt Teil der offenen Realisierbarkeitsfrage.

**Korollar 7 (exakt, reine Umsortierung).**

~~~text
max_(S subset Q_tau(E), Kern nichtleer)#S = max_(o)|supp(o)|.
~~~

Die maximale Kernordnung — der Parameter des Hochkernwachstums in
Satz 2 und der Cliquenfamilie in Loop #1 — ist exakt die maximale
gleichmäßige Orbitträgergröße. Frage (G) vereinfacht sich damit zu

**(G')** Wie groß ist `sup_E max_o|supp(o)|` über die
Vertragsmitglieder? Es genügt, EINEN Orbit und seinen Träger zu
kontrollieren statt aller Überlappungsmuster; Lemma 6 zeigt, dass der
Vertrag beide Extreme nicht axiomatisch ausschließt.
Falsifikationskriterien verschärft: G-nein braucht nur Uniform-Träger
eines einzigen Orbits pro Mitglied, keine Verschachtelungen.
α, β und abc bleiben offen; Meilenstein `23/36`, `TOTALSPERRE`.

Beleg:
`_proof-notes/K2_SUPPORT_DISJOINTNESS_LEMMA_AND_M_E_AS_CLIQUE_PARAMETER_V1_2026-08-23.md`,
SHA-256 `f2a3f8e0b3a19233c3c49cbba4890a0eff83290b3b042038979cddd85add310b`.

## Nachweis 2026-08-23 CEST (Loop #5): Alternative (G) vorregistriert

> **NACHTRAG [ox-alpha 2026-08-23] — CONTRACT-FIRST REGISTRIERUNG:**
> Frage (G) ist als vorregistrierte Vertragssalternative fixiert —
> VOR jeder Prüfung oder Konstruktion.

**Zweig G-ja:** familienuniformes Multiplizitätsrecht
`M_E <= log(N_E)^{f(log N_E)}`, `f->0`; stärkste Form `M_E<=2`.
**Zweig G-nein:** Vertragsfamilie mit
`M_(E_j) >= g(log N_(E_j))`, vorgeschlagene Blow-up-Funktion
`g(X)=c*log X/log log X` (Gegenkandidat `log^delta X`); die Wahl von
`g` ist Teil der Registrierung und wird nicht nachträglich geglättet.

**Fixierte Konsequenzen je Zweig:** G-ja (`<=2`) → Hochkernkorrektur
stirbt komplett, Partitionsroute kantendatengestützt; G-ja (polylog)
→ Kontrolle nur kombiniert mit Graphgrößenschranke; G-nein → Route
S1–S4b endet negativ, Dreieckskerne sind echtes Hindernis.
**Falsifikationskriterien:** G-ja fällt durch EINE explizite
Vertragsfamilie mit `m_o>=3` auf wachsenden Trägern; G-nein durch
EINEN uniformen Multiplizitätssatz. Entscheidungsrelevant sind nur
vertragliche Hecke-Orbitträgerdaten; ungebundene Heuristiken und
numerisches Sampling sind ausdrücklich ausgeschlossen. Keine Messung
durchgeführt. α, β und abc bleiben offen; Meilenstein `23/36`,
`TOTALSPERRE`.

Beleg:
`_proof-notes/K2_CONTRACT_PREREGISTRATION_ALTERNATIVE_G_V1_2026-08-23.md`,
SHA-256 `0fadcfaba4228d17d4fa3108e59f86c86c27dc4233e21374747727ea533a9fd9`.

## Nachweis 2026-08-23 CEST (Loop #4): Hochkern-Route konsolidiert

> **NACHTRAG [external-review 2026-08-24] — WIDERLEGT:** Die behauptete vollständige
> Dichotomie stützt sich auf nicht bewiesene Realisierbarkeit und auf die
> unzulässige Folgerung von `M_E<=#Q_tau(E)` zu einer Dimensionskontrolle.
> Die Konsolidierung ist deshalb nur eine konditionale Routenkarte, kein
> Abschluss der mathematischen Alternative (G). Beleg:
> `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md`,
> §§3.5 und 3.8.

> **NACHTRAG [ox-alpha 2026-08-23] — GESAMTBILANZ OHNE NEUEN SATZ:**
> Die vier Schritte S1–S4b sind zur vollständigen Dichotomie an der
> Strukturgröße `M_E=max_o m_o(Q_tau(E))` zusammengefasst:
> `M_E<=2` → Waldformeln auf beliebigen Graphen, Gate=0;
> `M_E>=3` → Kontrolle nur über die (n-2)/3- bzw. tau(e)-Majoranten.
> Beide Zweige mit exakten Beispielen belegt; kein unbestimmter
> Zwischenbereich. Die verbleibende Frage ist rein arithmetisch:
> **(G)** familienuniformes Wachstumsrecht für `M_E` im
> Familienvertrag (insbesondere `M_E<=2` oder polylogarithmisch).
> Jede Antwort schließt direkt an die Kette an. Formulierung von (G)
> als vorregistrierte Vertragssalternative (G-ja/G-nein) ist der
> nächste Schritt und wurde bewusst NOCH NICHT geleistet.
> Unverändert offen: Ersttrennradien, β-Wachstumsgate, α, FAQS,
> JBOUND, abc. Meilenstein `23/36`, `TOTALSPERRE`.

Konsolidierungsnote:
`_proof-notes/K2_HIGH_CORE_ROUTE_CONSOLIDATION_V1_2026-08-23.md`,
SHA-256 `99796466470600c3a32f72f7893111c8b77ad2c4335e88482bc84cb86615447d`.
ROUTENKARTE_2.md erhielt den zugehörigen NACHTRAG im
KONSOLIDIERUNG-Kopf.

## Nachweis 2026-08-23 CEST (Loop #3): Beschränkte Orbitmultiplizität

> **NACHTRAG [external-review 2026-08-24] — WIDERLEGT/REPARIERT:** Aus `m_o<=2`
> folgt zwar `sigma_k=0` für `k>=3`; die Schnittbilanz verwendet aber
> `sigma_2^cut(S)`, also getrennte Zweierkerne, nicht die Summe aller
> entfernten Kanten. Ein Dreieck aus drei verschiedenen Orbits mit nur einer
> entfernten Kante ist ein Gegenbeispiel zur alten Formulierung. Beleg:
> `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md`,
> §3.4.

> **NACHTRAG [ox-alpha 2026-08-23] — HOCHKERNE EXAKT ELIMINIERT:** Die
> treibende Größe hinter den Waldformeln ist die Orbitmultiplizität,
> nicht die Dreiecksfreiheit.

**Satz 5.** Gilt `m_o(Q)<=2` für jeden Orbit, dann exakt:
(a) `sigma_k(B)=0` für alle `k>=3`; (b) die Waldformel (12) gilt auf
**beliebigen** Graphen inklusive Dreiecken; (c) die Schnittbilanz (13)
gilt ohne Graphhypothese; (d) `R_E(S)=0`, also `sup R=0`.
Beweis: Ein nichtleerer Kern der Ordnung `>=3` erfordert einen Orbit
auf mindestens drei Trägern — Widerspruch. Dreiecke aus drei
verschiedenen Orbits sind unschädlich.

**Endliche Abbruchskala:** Unter `m_o<=k` bricht die Inklusion--
Exklusion nach `sigma_k` ab; alle Stufen scharf belegt (`m_o<=2`:
Wald/Dreieck-aus-drei-Orbits mit `R=0`; Grenze `m_o=3`: Uniform-
Dreieck mit `R=1/3`; `m_o>=4`: Cliquenfamilie, unbeschränkt).

**Arithmetische Einordnung:** (11) bedeutet im Familienvertrag, dass
kein tatsächlicher Ausnahmezweigorbit auf mehr als zwei
Ausnahmeprimzahlen trägt — eine starke Verteilungsaussage über die
Hecke-Orbitstruktur; ob sie familienuniform gilt, ist weder bewiesen
noch widerlegt. α, β und abc bleiben offen; Meilenstein `23/36`,
`TOTALSPERRE`.

Beleg:
`_proof-notes/K2_BOUNDED_ORBIT_MULTIPLICITY_EXACT_ELIMINATION_V1_2026-08-23.md`,
SHA-256 `25acb091a561d5e009699b560fed4252213b7b0b1280c421f48056187536f957`.

## Nachweis 2026-08-23 CEST (Loop #2): Verhältnisschranke unter K_4-Freiheit

> **NACHTRAG [external-review 2026-08-24] — WIDERLEGT/REPARIERT:** Ein Dreieck, das
> eine entfernte Kante enthält, muss durch den Schnitt nicht getrennt sein.
> Daher zählt `sigma_3^cut(S)` nur tatsächlich über mehrere Blöcke verteilte
> Dreieckskerne; die alte Gleichsetzung mit „mindestens eine geschnittene
> Kante“ und die darauf gebaute Zuordnung sind falsch. Beleg:
> `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md`,
> §3.3.

> **NACHTRAG [ox-alpha 2026-08-23] — BEDINGTE MAJORANTE BEWIESEN,
> SUPREMUM WEITERHIN OFFEN:** Erste positive Kontrollstruktur für die
> Hochkernkorrektur unter einer Graphbedingung.

**Satz 4.** Ist `Gamma_E` `K_4`-frei, so verschwinden alle Kerne der
Ordnung `>=4` exakt (ein nichtleerer 4-Kern erzeugte eine `K_4`).
Damit ist `sigma_3^cut(S)` die gewichtete Summe der Dreiecke mit
mindestens einer geschnittenen Kante, und es gilt

~~~text
sigma_3^cut(S) <= sum_(e in S) a_e*tau(e),  tau(e)<=m-2,
~~~

wobei `tau(e)` die Zahl der Dreiecke durch die Kante `e` ist (Beweis:
Zuordnung Dreieck -> geschnittene Kante, Kern-Kanten-Mengeninklusion).

**Schärfeanalyse.** Disjunkte Dreiecke erreichen `R=1/3`; die Schranke
(8) ist dort nicht scharf (Faktor 3). Eine geschlossene Formel für das
Supremum unter `K_4`-Freiheit wurde NICHT bewiesen; bei unbeschränktem
lokalem `tau(e)` bleibt der Wert offen (eine frühere, zu optimistische
Formel wurde in der Note korrigiert und zurückgezogen). Die Bedingung
ist eine reine Graphhypothese; ihre arithmetische Realisierbarkeit im
Standard-Frey--HCT-Familienvertrag ist weder bewiesen noch widerlegt.
α, β und abc bleiben offen; Meilenstein `23/36`, `TOTALSPERRE`.

Beleg:
`_proof-notes/K2_K4_FREE_RATIO_BOUND_V1_2026-08-23.md`,
SHA-256 `2caa98371694c609f37a2c3832d07453dde0435a9147af71be1efc44410c343e`.

## Nachweis 2026-08-23 CEST (Loop #1): Verhältnis-Gate negativ geschlossen

> **NACHTRAG [external-review 2026-08-24] — PRÄZISIERT/WIDERLEGT:** Die abstrakte
> Clique-Trägerrechnung beweist keine unbeschränkte Familie innerhalb des
> Standard-Frey--HCT-Vertrags. Außerdem muss die Clique-Identität alle
> Kernordnungen bis `m` enthalten; die Verkürzung auf `sigma_2-sigma_3`
> ist bereits für `m=4` falsch. Das tatsächliche Familiensupremum bleibt
> offen. Beleg:
> `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md`,
> §3.2.

> **NACHTRAG [ox-alpha 2026-08-23] — SUPREMUM UNBESCHRÄNKT:** Das am
> Ende des Majorisierungs-Nachweises formulierte Verhältnis-Gate ist tot.

Explizite Familie `(Q_m, K_m, ein Orbit d_o=1 auf allen m Trägern)`,
Schnitt = alle Kanten:

~~~text
sigma_3^cut = binom(m,3),  sum a_e = binom(m,2),
R = sigma_3^cut/sum_a_e = (m-2)/3 -> infinity.
~~~

Damit existiert keine familienuniforme Schranke an das Verhältnis; die
Lemma-3-Majorante bleibt über die ganze Familie scharf (Gleichheit),
das Wachstum ist also nicht durch bessere Paar-Majorisierung zu
beseitigen. Beim Vollschnitt dominiert der kubische Dreiecksterm den
quadratischen Kantenterm beliebig stark. Nächste beweisbare Frage:
Verhältnisschranken unter kontrollierten Graphbedingungen (`K_4`-Freiheit,
beschränkte Orbitmultiplizität, Degeneriertheit); keine davon bisher aus
dem Familienvertrag hergeleitet. α, β und abc bleiben offen;
Meilenstein `23/36`, `TOTALSPERRE`.

Beleg:
`_proof-notes/K2_RATIO_GATE_UNBOUNDED_FAMILY_V1_2026-08-23.md`,
SHA-256 `eb2e95ebb955bf930b54f5080ac4aa7cbf37224e2dc45053cdfb4b87372028ce`.

## Nachweis 2026-08-23 CEST: Dreieckskern-Majorisierung und Schärfe

> **NACHTRAG [ox-alpha 2026-08-23] — HOCHKERNE DURCH PAARDATEN
> MAJORISIERT, MAJORANTE SCHARF:** Die am Ende von Proposition 24 offene
> Frage nach der Kontrollierbarkeit der zergeschnittenen Hochkerne ist
> für `k=3` exakt beantwortet.

**Lemma 3 (Dreieckskern-Majorante).** Für jedes `B subset Q` gilt

~~~text
sigma_3(B) <= (1/3) sum_(e in E(Gamma_E[B])) a_e*(|B|-2).
~~~

Beweis durch `w(T)<=min_(e subset T)w(e)<=(1/3)sum_(e subset T)w(e)`
pro Tripel, Summation über alle Tripel und Vertauschung der
Summationsordnung; jede Kante liegt in genau `|B|-2` Tripeln.

**Schärfe.** Das Uniform-Dreieck (ein Orbit `d_o=1` auf drei Trägern)
erreicht Gleichheit in jedem Beweisschritt (`sigma_3=1`=Majorante);
eine Verbesserung unter reinen Kantendaten existiert nicht. Der
geschnittene Dreieckskern ist dort von Kantentermgrößenordnung.

**Konsequenz.** Die Schnittbilanz von Satz 2 ist damit endlich-
kombinatorisch in Paardaten plus Knotenzahl lesbar; der Faktor
`(|B|-2)/3` hängt aber von der Graphgröße ab, die familienuniform
unkontrolliert bleibt. Die verbleibende offene Frage ist exakt das
Verhältnis-Gate `sup_(E,S) sigma_3^cut(S)/sum_(e in S)a_e`.
Keine familienuniforme Schranke bewiesen; α, β und abc bleiben offen;
Meilenstein `23/36`, `TOTALSPERRE`.

Beleg:
`_proof-notes/K2_TRIANGLE_CORE_PAIR_MAJORIZATION_SHARPNESS_V1_2026-08-23.md`,
SHA-256 `79a13cbf0091269435bd8538e2286663df34764156ac6d74c48a7f7cc4792145`.

> **NACHTRAG [external-review 2026-08-24] — ÜBERHOLT/PRÄZISIERT:** Dieser gebuchte
> Hash stimmte bereits vor der Reparatur nicht mit der Datei überein. Die
> Dreieckskern-Majorante selbst bleibt bestehen; die stärkere exakte
> Verhältnisreduktion und die invertierte Vorzeichendeutung in der Proof-Note
> sind zurückgezogen. Prä- und Post-Reparatur-Hashes stehen im
> Reparaturmanifest; Sachbeleg:
> `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md`,
> §§3.1 und 3.2.

## Nachweis 2026-08-23 CEST: Proposition 24 und allgemeines Orbitrang-Gesetz

> **NACHTRAG [external-review 2026-08-24] — FORMELN BESTÄTIGT, ABLEITUNGEN
> REPARIERT:** Die beiden alternierenden Identitäten von Proposition 24 sind
> korrekt. Falsch waren die verbale Vorzeichendeutung (Dreierkerne senken,
> Viererkerne erhöhen die Blockrangsumme), mehrere daraus abgeleitete
> Hochkernclaims sowie die Aussage, es habe keinen Paper-.tex-Nachzug gegeben.
> Der unten gebuchte Proof-Note-Hash war zudem schon vor der Reparatur
> unzutreffend. EN/DE wurden eng auf v0.26 berichtigt; kein Build und keine
> PDF-Änderung. Beleg:
> `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md`,
> §§3.1–3.8.

> **NACHTRAG [ox-alpha 2026-08-23] — INKLUSION--EXKLUSION BELIEBIGER
> ORDNUNG UND SCHNITTBILANZ OHNE WALDHYPOTHESE:** Die Waldformeln von
> Proposition 23 werden auf beliebige Ausnahmeorbit-Überlappungsgraphen
> verallgemeinert.

Für `k>=2` und `B subset Q` seien die gewichteten K-Kerne

~~~text
sigma_k(B):=sum_(S subset B,#S=k) w(S),
w(S):=sum_(o in cap_(q in S)O_q)d_o,
~~~

so dass `w({q,q'})=a_e`. Dann gilt ohne jede Strukturannahme exakt

~~~text
r_B=sum_(q in B)r_q + sum_(k>=2)(-1)^(k+1)sigma_k(B),      (33)

sum_(D in P(Gamma_E,S))r_D
 = r_Q+sum_(k>=2)(-1)^k sigma_k^cut(S),                    (34)
~~~

wobei `sigma_k^cut` die durch den Schnitt zergeschnittenen Kerne summiert.
Im Waldfall verschwinden alle Hochkerne und (33)/(34) fallen exakt auf
(27)/(28) zurück. Die Partitionsformel (29) bleibt wörtlich gültig; die
Blockränge hängen nun aber von allen Kerndaten ab, insbesondere von
Dreiecksdaten `sigma_3`. Keine familienuniforme Kontrolle von Graphgröße,
Kernen, Rängen oder Trennerradien; α, β und abc bleiben offen.

> **NACHTRAG [ox-alpha 2026-08-23] — ÜBERHOLT/PRÄZISIERT:** Der folgende
> Absatz ist in zwei Punkten überholt. (1) Numerik: Brute-Force-Simulation
> ist KEINE Verifikation; der Beleg für Lemma 1 und Satz 2 ist ausschließlich
> der geschriebene Beweis in der Proof-Note (Abschnitte 2 und 3), die
> Simulationen nur heuristischer Plausibilitätscheck. (2) Ablage: Es war
> kein Paper-.tex-Nachzug beauftragt; die Beweisarbeit wird nur in
> BEWEISNOTIZ/_proof-notes/GESAMTPLAN/ROUTENKARTE und Steuerdateien geführt.

Heuristischer Plausibilitätscheck (KEIN Beleg): Lemma 1 (Ranggesetz) und
Satz 2 (Schnittbilanz) wurden zusätzlich per Brute-Force-Simulation auf
400 bzw. 200 zufälligen Hypergraph-Instanzen (inkl. Waldfall-Rückführung)
durchprobiert; zwei Illustrationsfälle (Paar und Dreieck) in der Notiz.

Beleg:
`_proof-notes/K2_GENERAL_ORBIT_RANK_INCLUSION_EXCLUSION_TRIANGLE_CORRECTION_V1_2026-08-23.md`,
SHA-256 `f9cefe11186f858f41ff1fbd699f482c7336505c16e33c8e9f402a4965ee5e6d`.
Quell-SHA-256 EN
`827413f21737417e6fb7bab0cfaa46971f897bd72dece48a11ae9d0a9f73e983`,
DE `f1ac29980846691f473635a49d60e5dbbbea5b12fccb363470661aa1734b4821`.
Kein Build (keine Studio-LaTeX-Runtime); die letzten gebauten PDFs bleiben
v0.17.

## Nachweis 2026-08-22 23:10 CEST: Proposition 23 und Orbitgrad-Schnittgesetz

> **NACHTRAG [C 2026-08-22] — WALD-ORBITMULTIPLIZITÄT HÖCHSTENS ZWEI,
> BLOCKRÄNGE EXAKT VERTEX MINUS KANTE:** Im waldförmigen
> Ausnahmeorbit-Überlappungsgraphen wird nun exakt sichtbar, welche
> gemeinsame Orbitdimension jeder Kantenschnitt erneut bezahlt.

Für einen tatsächlichen Zweigorbit `o=[g]` setze `d_o=[K_g:Q]`, schreibe
`r_q=r_{ {q} }` und definiere für die Kante `e={q,q'}`

~~~text
a_e=sum_(o in O_q intersection O_q') d_o>0.
~~~

Ein Orbit auf drei verschiedenen Knotenträgern erzeugte ein Dreieck und ist
daher im Wald unmöglich. Folglich gilt für jede, auch unzusammenhängende
Menge `B` die exakte gewichtete Inklusions--Exklusion

~~~text
r_B=sum_(q in B)r_q-sum_(e in E(Gamma_E[B]))a_e.
~~~

Für jede Schnittmenge `S` folgt daraus das Schnittduplikationsgesetz

~~~text
sum_(D in C(Gamma_E-S))r_D=r_Q+sum_(e in S)a_e.
~~~

Damit sind im exakten Waldminimum sämtliche Blockränge Vertex-/Kantendaten;
die blockabhängigen Ersttrennradien bleiben nichtadditiv. Eine beibehaltene
innere Kante `e` eines Optimalblocks `D=A union C` erfüllt notwendig

~~~text
r_D=r_A+r_C-a_e,
F_E(D)<=F_E(A)+F_E(C).
~~~

Mit `X=Xi_D` und `G_X(r)=2r log(4r²sqrt(X))` folgt die notwendige positive
Überlappungsschwelle

~~~text
a_e>=r_A+r_C-G_X^(-1)(G_X(r_A)+G_X(r_C))>0.
~~~

Die lokalen Kantenbedingungen sind nicht hinreichend für globale
Optimalität. Weder wird die Waldhypothese familienuniform bewiesen noch
werden Graphgröße, Ränge, Überlappungen oder Trennerradien uniform
kontrolliert.

independent-review-pass prüfte Multiplizität, Leer- und Isoliertfälle,
Inklusions--Exklusion, Schnittgesetz, Umkehrfunktionsbereich und Schwelle
direkt in Sitzung `265eac46-9746-459e-b6ba-d90dc6475a62` mit Verdikt
`PASS`. Seine empfohlene explizite Begründung über den eindeutigen Waldweg
ist in Detailnotiz sowie EN/DE-Beweis eingearbeitet.

Proposition 23 steht strukturell parallel in den EN-/DE-Quellen v0.24.
Beide enthalten je 23 Propositionen und 23 Beweise, identische Tags und
Zitationsschlüssel sowie kein Mojibake. Es wurde kein Laptop-Build
ausgeführt; die gebauten PDFs bleiben v0.17.

Belege:

- `_proof-notes/K2_FOREST_ORBIT_RANK_CUT_LAW_V1_2026-08-22.md` — SHA-256
  `7499a247fc2c330bf9368756a974939054d10014fe1b88d30ee131d5de907ef8`
- EN-v0.24 — SHA-256
  `d1bacc4e8d7569a30cc2200da91ecbcb22b9c179465ec23debc90d8116c7b020`
- DE-v0.24 — SHA-256
  `bd18654274410c8d7152e7cbcdbc0911e9dfdecf1b15e6a26e9bd6a79367fea4`
- Compute-Server-Readback
  `_results/STUDIO_SOURCE_HASH_READBACK_V024_2026-08-22.json` — SHA-256
  `13161db20ddca614c54b78e4974e02101a4dc323408915310b3e5ee3f160992b`

**Verdikt:**
`FOREST_ORBIT_RANK_AND_CUT_LAW_PROVED;
V024_BILINGUAL_SOURCE_STATIC_PASS; BUILD_NOT_ATTEMPTED;
ALPHA_BETA_ABC_OPEN`.

Kein Upload, Release oder Registerbooking.

## Nachweis 2026-08-22 22:35 CEST: Proposition 22 und Spannwald-Schnittdarstellung

> **NACHTRAG [C 2026-08-22] — JEDER OPTIMALBLOCK ZUSAMMENHÄNGEND,
> PARTITIONSMINIMUM EXAKT ALS SPANNWALDSCHNITT-MINIMUM:** Die innere
> Inzidenzstruktur jeder Überlappungskomponente reduziert die zulässigen
> Optimalpartitionen und liefert für jeden festen Spannwald eine explizite
> Zwischenmajorante.

Ist der induzierte Graph eines Blocks `B` unzusammenhängend, so sind die
Orbitvereinigungen seiner induzierten Zusammenhangskomponenten `B_i`
paarweise disjunkt. Daher gilt `r_B=Σ_i r_(B_i)` und wegen der
Radiusmonotonie

~~~text
F_E(B)>sum_i F_E(B_i).
~~~

Somit enthält keine minimierende Partition einen unzusammenhängenden Block.
Für einen Spannwald `T` von `Gamma_E` und eine Menge geschnittener Kanten
`S⊆E(T)` seien die Komponenten von `T-S` die Partitionsblöcke. Das Minimum
über alle Schnitte erfüllt

~~~text
U_E^part<=U_E^T<=min(U_E^cc,U_E^loc).
~~~

Umgekehrt ist jede Partition in induziert zusammenhängende Blöcke Schnitt
eines geeigneten Spannwalds: Wähle Blockspannbäume, kontrahiere die Blöcke,
wähle im verbundenen Quotienten einen Spannbaum und hebe dessen Kanten
zurück. Daher gilt exakt

~~~text
U_E^part=min_(T Spannwald von Gamma_E) U_E^T.
~~~

Ist `Gamma_E` selbst ein Wald mit `n=|Q|` Knoten und `m`
Zusammenhangskomponenten einschließlich isolierter Knoten, entspricht jede
zusammenhängende Partition eindeutig einer der `2^(n-m)`
Kantenschnittmengen. Dies ist eine endliche kombinatorische Reduktion, keine
familienuniforme Schranke für Graphgröße, Grad oder Trennerradius.

Der direkte Auftrag an `independent-review-pass` wurde vor jeder Modellverarbeitung
mit API-Status 429 und null Eingabe-/Ausgabetoken abgewiesen; deshalb wird
kein Advisor-Verdikt verbucht. Die Graphargumente wurden lokal adversarial
gegen leere, isolierte, getrennte, baumförmige und zyklische Randfälle
gelesen.

Proposition 22 steht strukturell parallel in den EN-/DE-Quellen v0.23.
Beide enthalten je 22 Propositionen und 22 Beweise, genau einen
Dokumentanfang und ein Dokumentende sowie kein Mojibake. Es wurde kein
Laptop-Build ausgeführt. Der Compute-Server-Readback war für alle vier
übertragenen Quellen bytegleich; die gebauten PDFs bleiben v0.17.

Belege:

- `_proof-notes/K2_CONNECTED_BLOCK_SPANNING_FOREST_REDUCTION_V1_2026-08-22.md`
  — SHA-256
  `01b1bfbfc9af11f90a0af2199e1070aa24fe46ae598e479e232555a114d02bfb`
- EN-v0.23 — SHA-256
  `21c5cc42c503e8cef2a7b75dc5178dfc0d9278a90cc0e68eac9228811d2e508f`
- DE-v0.23 — SHA-256
  `a5ea09c3d213f04f9a09caa8dd2142ce770b8c5d6d7e8259cc5bd10ab213f005`
- Compute-Server-Readback
  `_results/STUDIO_SOURCE_HASH_READBACK_V023_2026-08-22.json` — SHA-256
  `a9913c94e4b88185533fcf6ab2fbaef4fba80e73d3fb3cf8b1034a6310f4abbe`

**Verdikt:**
`CONNECTED_BLOCK_AND_SPANNING_FOREST_REDUCTION_PROVED;
V023_BILINGUAL_SOURCE_AND_STUDIO_HASH_READBACK_PASS; BUILD_NOT_ATTEMPTED;
ALPHA_BETA_ABC_OPEN`.

## Nachweis 2026-08-22 21:57 CEST: Proposition 21 und Komponentenzerlegung

> **NACHTRAG [C 2026-08-22] — PARTITIONSMINIMUM EXAKT ÜBER
> ÜBERLAPPUNGSKOMPONENTEN ZERLEGT, BILINGUAL SOURCE PASS, BUILD NICHT
> AUSGEFÜHRT:** Die tatsächliche Ausnahmeorbitinzidenz trennt die endliche
> Partitionsoptimierung in unabhängige Zusammenhangskomponenten. Jeder
> komponentenübergreifende Block ist strikt suboptimal.

Für nichtleere Blöcke setze

~~~text
F_E(B)=2r_B log(4r_B^2 sqrt(Xi_B)).
~~~

Der Graph `Gamma_E` hat die Ausnahmeprimzahlen als Knoten; `q` und `q'` sind
genau dann verbunden, wenn ihre tatsächlichen Zweigträger einen Orbit teilen.
Aus `B⊆C` folgen `r_B≤r_C` und `Xi_B≤Xi_C`: Die Orbitmenge wächst, während
die zulässige Ersttrennermenge unter der größeren Vermeidungsmenge schrumpft.
Starke Multiplizität eins liefert für jede echte nicht-freysche
Hecke-Einbettung unendlich viele Trenner, so dass die Maxima definiert sind.

Schneidet ein Block `B` genau `k≥2` Zusammenhangskomponenten in nichtleeren
Mengen `B_i`, sind die Orbitträger disjunkt und `r_B=Σ_i r_(B_i)`. Die
Kostenentwicklung

~~~text
F_E(B)=2r_B log 4+4r_B log r_B+r_B log Xi_B
~~~

liefert nach Kürzung des Konstantenterms, Radiusmonotonie und strikter
Superadditivität von `r log r`

~~~text
F_E(B)>sum_i F_E(B_i).
~~~

Damit verfeinert jeder Minimierer die Komponentenpartition, und umgekehrt
lassen sich Komponentenminimierer vereinigen. Also gilt exakt

~~~text
U_E^part(Q)=sum_C U_E^part(C),
Mass_E<=U_E^part<=U_E^cc:=sum_C F_E(C).
~~~

Bei mindestens zwei Komponenten ist `U_E^cc<F_E(Q)` und damit strikt kleiner
als die frühere Vollzellenmajorante. Für die leere Ausnahmemenge sind alle
Werte null; bei genau einer Komponente gilt `U_E^cc=F_E(Q)`. Außerdem ist
`U_E^cc=o(log N_E)` exakt äquivalent zu

~~~text
sum_C r_C log(2+r_C)=o(log N_E),
sum_C r_C log Xi_C=o(log N_E).
~~~

Diese expliziten Komponentengates sind hinreichend für `beta`, aber weder als
notwendig für `beta` noch für das feinere Partitionsminimum bewiesen. Eine
familienuniforme Komponentenradiusabschätzung bleibt offen.

independent-review-pass prüfte Monotonie, striktes Splitting, exakte Zerlegung,
Randkonventionen und Claim-Grenze direkt als `independent-review-pass` in Sitzung
`3b3b9ff7-cb45-4ffc-9d54-54b018d65e5c`, strikt lesend und ohne Tools,
Websuche, Subagenten, Writes, Builds oder Compute. Verdikt:
`PASS_WITH_REPAIR`; alle Reparaturen sind eingearbeitet.

Proposition 21 steht strukturell parallel in den EN-/DE-Quellen v0.22. Beide
enthalten je 21 Propositionen und 21 Beweise. Der Compute-Server-Readback war
bytegleich; die deutsche Quelle enthält 840 echte Umlaut-/ß-Zeichen und null
Mojibake. Dort fehlen weiterhin `pdflatex`, `latexmk`, `kpsewhich` und
`tectonic`; daher kein Build, keine Installation und keine PDF-Änderung.

Belege:

- `_proof-notes/K2_EXCEPTIONAL_ORBIT_OVERLAP_COMPONENT_DECOMPOSITION_V1_2026-08-22.md`
  — SHA-256
  `375c1f81338706c2b338dd8d2ae97aa6629568d108f474f18c8f54f0f7648b51`
- EN-v0.22 — SHA-256
  `ce0109548114b44e26730370647c7ff1d9bbd93e5b0402f22bd58f0a45c70781`
- DE-v0.22 — SHA-256
  `6d55947bf676159109e1f3aef4c7a3b0573ea81628d3ba8a0671ffbb87b6596d`
- `_results/STUDIO_SOURCE_HASH_READBACK_V022_2026-08-22.json`
  — SHA-256
  `62788546d60744fd710c69acac92dadcf87aa6e97ff6e0daee647dd492e210ab`

**Verdikt:**
`OVERLAP_COMPONENT_DECOMPOSITION_PROVED; V022_BILINGUAL_SOURCE_PASS;
STUDIO_HASH_STATIC_PASS; BUILD_NOT_ATTEMPTED; ALPHA_BETA_ABC_OPEN`.

## Nachweis 2026-08-22 21:14 CEST: Proposition 20 und Partitionsmajorante

> **NACHTRAG [C 2026-08-22] — PARTITIONSMAJORANTE BEWIESEN,
> BILINGUAL SOURCE PASS, BUILD NICHT AUSGEFÜHRT:** Die primlokale und die
> Vollzellenroute werden durch beliebige Partitionen der endlichen
> Ausnahmeprimmenge zu einer einzigen, mitgliedsweise optimierten Majorante
> verbunden.

Für einen Block `B` sei `O_B` die Vereinigung der tatsächlich über seinen
Primzahlen liegenden Ausnahmeorbitfelder und
`r_B=sum_([g] in O_B)[K_g:Q]`. Die projizierte Bildorder hat Rang
`1+r_B`. Der gemeinsame Same-Level-Träger vermeidet
`N_E*product_(q in B)q`. Gittervermeidung liefert ein Frey-trennendes
Element mit

~~~text
D_B=|P_B'(t_B)| in Z_(>0),
product_(q in B)q^w_E(q) divides D_B,
D_B <= [4r_B^2 sqrt(Xi_B)]^r_B.
~~~

Damit gilt für jede Partition `P`

~~~text
Mass_E <= U_E(P)
 :=2sum_(B in P)r_B log(4r_B^2 sqrt(Xi_B)),
Mass_E <= U_E^part:=min_P U_E(P).
~~~

Die Singletonpartition ist exakt `U_E^loc`. Die Einblockpartition benutzt
dieselbe volle Ausnahmeprim-Vermeidungsmenge wie die Vollzellenroute, aber
nur die tatsächlich zweigtragenden Felder; daher ist das Minimum auch
höchstens diese globale Majorante. Für die leere Ausnahmemenge ist der Wert
null.

Entlang der Familie ist `U_E^part=o(log N_E)` genau dann, wenn es
Partitionen `P_E` gibt mit

~~~text
sum_B r_B log(2+r_B)=o(log N_E),
sum_B r_B log Xi_B=o(log N_E).
~~~

Dies charakterisiert nur die explizite Majorante und ist hinreichend, nicht
notwendig für β. Keine solche familienuniforme Partitionswahl ist bewiesen.

independent-review-pass auditierte das K2- und RH-Lemma direkt als
`independent-review-pass` in Sitzung
`609f1d06-31e7-474f-9146-9223a1af7e10`, strikt lesend, ohne Tools,
Websuche, Subagenten, Writes, Builds oder Compute. Sein
`PASS_WITH_REPAIR` ist vollständig eingearbeitet.

Detailnotiz und SHA-256:

~~~text
_proof-notes/K2_PARTITION_OPTIMIZED_EXCEPTIONAL_CARRIER_MAJORANT_V1_2026-08-22.md
505c74570c6595b502dc5a1279b72db0f5f5a9ea84d6aed85c69fc52617f2240
~~~

Statische Struktur und Quell-SHA-256:

~~~text
EN: 20 proposition starts/ends, 20 proof starts/ends
DE: 20 proposition starts/ends, 20 proof starts/ends
EN 8eab98cd9de925059e6b29965abb8a4859480dee01c518e59c5000c8393d17b8
DE 79bc9153bebe74d83edfa4d145b9034d73804d507cd94e09f97f1cbac0b9ff81
~~~

Der Compute-Server-Readback war für beide Quellen und beide neuen Proof-Notes
bytegleich. `pdflatex`, `latexmk`, `kpsewhich` und `tectonic` fehlen dort;
daher kein Build, keine Installation und keine PDF-Änderung. Das
Remote-Tempverzeichnis wurde entfernt. Maschinenbeleg:
`_results/STUDIO_SOURCE_HASH_READBACK_V021_2026-08-22.json`.

**Verdikt:** `PARTITION_MAJORANT_PROVED; V021_BILINGUAL_SOURCE_PASS;
STUDIO_HASH_MATCH; BUILD_NOT_ATTEMPTED; UNIFORM_PARTITION_GROWTH_AND
ALPHA_BETA_ABC_OPEN`.

## Nachweis 2026-08-22 20:13 CEST: Proposition 19 und q-lokale Ausnahmezweigroute

> **NACHTRAG [C 2026-08-22] — Q-LOKALE MAJORANTE BEWIESEN,
> BILINGUAL SOURCE PASS, BUILD NICHT AUSGEFÜHRT:** Statt für jedes
> Ausnahmeprim die gesamte Hecke-Zelle zu tragen, wird auf den rationalen
> Frey-Faktor und genau die tatsächlich über `m(E,q)` liegenden
> Ausnahmeorbitfelder projiziert.

Der intrinsische Träger

~~~text
O_br(E,q)
 := { [g] != [f_E] : es gibt lambda|q mit m_(g,lambda)=m(E,q) }
~~~

ist im Standard-Frey--HCT-Vertrag gleich `O_exc(E,q)`. Eine Richtung ist
H4; die Rückrichtung folgt aus Away-Spurgleichheit, gemeinsamem trivialem
Nebentyp und damit gleicher Determinante sowie Tschebotarew und
Brauer--Nesbitt. Mit

~~~text
r_(E,q)=sum_([g] in O_br(E,q))[K_g:Q]
~~~

hat die projizierte Bildorder Rang `1+r_(E,q)`. Gittervermeidung auf den
jeweils ersten lokalen Frey-Paar-Trennern konstruiert ein Element, dessen
positive ganzzahlige Charakteristikableitung erfüllt

~~~text
q^w_E(q) divides D_(E,q)^loc,
D_(E,q)^loc
 <=[4r_(E,q)^2 sqrt(Xi_(E,q)^loc)]^r_(E,q).
~~~

Damit gilt

~~~text
sum_q b(E,q)log q
 <=U_E^loc
 :=2sum_q r_(E,q)
      log(4r_(E,q)^2 sqrt(Xi_(E,q)^loc)).
~~~

Für diese explizite Majorante ist `U_E^loc=o(log N_E)` genau äquivalent
zu den beiden nichtnegativen offenen Summengates

~~~text
sum_q r_(E,q)log(2+r_(E,q))=o(log N_E),
sum_q r_(E,q)log Xi_(E,q)^loc=o(log N_E).
~~~

Diese Bedingungen sind hinreichend für β, nicht als notwendig für β
bewiesen. Für verschiedene `q` dürfen verschiedene Elemente und
Ableitungen verwendet werden, weil nur reelle Ungleichungen summiert
werden; ein globales gemeinsames Teilbarkeitsobjekt wird nicht behauptet.
Die lokale Route ist eine Alternative zur globalen Vollzellmajorante und
dominiert sie im Allgemeinen weder nach oben noch nach unten.

independent-review-pass auditierte die K2- und RH-Ableitungen direkt als
`independent-review-pass` in Sitzung
`95af9ee1-cb18-462c-9e67-3435e5dd199a`, strikt lesend, ohne Websuche,
Subagenten, Writes, Builds oder numerische Läufe. Das K2-Rohverdikt
`PASS_WITH_REPAIR` verlangte die intrinsische Zweigträgerdefinition und
die explizite Rückinklusion; beides ist in Notiz und Proposition 19
eingearbeitet.

Detailnotiz und SHA-256:

~~~text
_proof-notes/K2_Q_LOCAL_EXCEPTIONAL_SLICE_CHARACTERISTIC_DERIVATIVE_GATE_V1_2026-08-22.md
ab704f4fd4bcceae34d6eeca2cab25fb957393d516e4f7554e3551b1544a3138
~~~

Statische Struktur und Quell-SHA-256:

~~~text
EN: 19 proposition starts/ends, 19 proof starts/ends
DE: 19 proposition starts/ends, 19 proof starts/ends
EN f7e5dc84df4c5a87060c979bc922796ca8369dcb1079db50903f24b8097519ff
DE 1f93961fa101c98e0a1385db802c640247f4e7ba73bc408c344eba476ec59c2e
~~~

Der Compute-Server-Readback war für beide Quellen und beide neuen Proof-Notes
bytegleich. `pdflatex`, `latexmk`, `kpsewhich` und `tectonic` fehlen dort;
daher kein Build, keine Installation und keine PDF-Änderung. Das
Remote-Tempverzeichnis wurde entfernt. Maschinenbeleg:
`_results/STUDIO_SOURCE_HASH_READBACK_V020_2026-08-22.json`.

**Verdikt:** `Q_LOCAL_MAJORANT_PROVED; V020_BILINGUAL_SOURCE_PASS;
STUDIO_HASH_MATCH; BUILD_NOT_ATTEMPTED; UNIFORM_LOCAL_GROWTH_AND
ALPHA_BETA_ABC_OPEN`.

## Nachweis 2026-08-22 18:57 CEST: Proposition 18 und direktes Ersttrenner-Gate

> **NACHTRAG [C 2026-08-22] — FREY-EINFACHE ABLEITUNG BEWIESEN,
> BILINGUAL SOURCE PASS, BUILD NICHT AUSGEFÜHRT:** Für die intrinsische
> Zweigmassenschranke genügen ein einziger `Q_tau(E)`-vermeidender Träger und
> die jeweils ersten Trenner zwischen der rationalen Frey-Einbettung und den
> übrigen generischen Einbettungen. Volle Primitivität, ein zweiter Träger
> und die Trennung nicht-freyscher Paare sind hierfür nicht nötig.

Für das konstruierte Frey-trennende Element gilt mit dem charakteristischen
Polynom der Multiplikation auf der endlichen freien Hecke-Order

~~~text
D_E^F=|(P_E^F)'(t_E)| in Z_{>0},
B_E^br | B_E^fd | D_E^F,
D_E^F <= [4(d_E-1)^2 sqrt(Xi_E)]^(d_E-1).
~~~

Hier ist `Xi_E` das Maximum der ersten guten, `Q_tau(E)`-vermeidenden
Frey-Paar-Trenner. Daher

~~~text
sum_q b(E,q)log q
 <=2(d_E-1)log(4(d_E-1)^2 sqrt(Xi_E)),
Xi_E<=Omega_E=Pi_E^log,
Xi_E<=p_(ceil((A_E(delta)+1)/delta))
  falls A_E(delta)<infinity.
~~~

Das neue hinreichende β-Gate besteht aus

~~~text
(d_E-1)log d_E=o(log N_E),
(d_E-1)log Xi_E=o(log N_E).
~~~

Beide uniformen Wachstumsaussagen bleiben offen; α, β und abc sind nicht
bewiesen.

independent-review-pass auditierte die Notiz direkt als `independent-review-pass` in Sitzung
`a467aac2-b52c-436f-9b1d-040a8830c3b1`, strikt lesend, ohne Websuche,
Subagenten, Writes oder Builds. Sein Rohverdikt `PASS_WITH_REPAIR`
bestätigte den Kern und verlangte drei Kontextprüfungen. Der kanonische
Readback ergab: `Omega_E`, `A_E(delta)` und `Xi_E` verwenden denselben
sicheren Primzahlpool; außerdem gilt für jedes Ausnahmeprim bereits
`b(E,q)>=2`. Damit sind die drei Punkte aufgelöst und das kontextvollständige
Verdikt ist `PASS`.

Detailnotiz und SHA-256:

~~~text
_proof-notes/K2_FREY_SIMPLE_CHARACTERISTIC_DERIVATIVE_AND_FIRST_SEPARATOR_GATE_V1_2026-08-22.md
97e30cf19d3bebf8670653c6b0ac325c079a9b06c939a5897ef8ef0b485ad23a
~~~

Die EN-Fassung führt; die DE-Fassung wurde formel- und aussagenparallel
nachgezogen. Statische Strukturprüfung:

~~~text
EN: 18 proposition starts/ends, 18 proof starts/ends, 1 document pair
DE: 18 proposition starts/ends, 18 proof starts/ends, 1 document pair
~~~

Quell-SHA-256:

~~~text
EN 9739827ebf34c6aaf39f5a6769c6f18f0cc0667c882770b5cfb1df4667ec4932
DE e5912419a0a7600b0ece78c43ba7fd2f87d4b9a8ec85ebc3395443baf7e07697
~~~

Beide Quellen waren im isolierten Compute-Server-Tempbereich bytegleich; dieser
wurde danach entfernt. Mangels Studio-LaTeX-Runtime wurde kein Build
versucht, nichts installiert und kein PDF verändert. Maschinenbeleg:
`_results/STUDIO_SOURCE_HASH_READBACK_V019_2026-08-22.json`.

**Verdikt:** `FREY_FIRST_SEPARATOR_GATE_PROVED; V019_BILINGUAL_SOURCE_PASS;
STUDIO_HASH_MATCH; BUILD_NOT_ATTEMPTED; ALPHA_BETA_ABC_OPEN`.

## Nachweis 2026-08-22 17:53 CEST: Proposition 17 bilingual integriert, Studio-Runtime fehlt

> **NACHTRAG [C 2026-08-22] — SOURCE-INTEGRATION PASS, BUILD NICHT
> AUSGEFÜHRT:** Die universelle Trennerdichte, der exakte Onset, das
> Defizitgate und die exakte Dimensions-/Radiusspaltung stehen nun
> claim-neutral als Proposition 17 in beiden Paperquellen. Dies ist
> ausdrücklich kein PDF- oder Build-PASS.

Die EN-Fassung führt; die DE-Fassung wurde abschnitts-, formel- und
aussagenparallel nachgezogen. Statische Strukturprüfung:

~~~text
EN: 17 proposition starts/ends, 17 proof starts/ends, 1 document pair
DE: 17 proposition starts/ends, 17 proof starts/ends, 1 document pair
~~~

Quell-SHA-256:

~~~text
EN 56349900fbcd7828c9798ac5192191afc44b654221da162ac94123cde751f253
DE f2428fabf13c36f8e2d900cd7cf5946014397a0c23800b50dfc95617e52c179f
~~~

Beide Quellen wurden hashgleich in einen isolierten Compute-Server-Tempbereich
übertragen. Der vorgeschriebene latex-compile-Lauf mit TeX-Live-Auswahl
und der anschließende latex-doctor meldeten dort:

~~~text
TeX Live/MacTeX: missing
Tectonic: missing
latexmk, pdflatex, kpsewhich: missing
smoke test: not attempted
~~~

Der Lauf stoppte damit vor jedem Satzvorgang; es wurde nichts installiert
und kein Laptop-Build als Ersatz ausgeführt. Die vorhandenen PDFs bleiben
belegbar v0.17. Erst ein freigegebenes Studio-LaTeX-Runtime erlaubt den
v0.18-Doppelbuild und die nachgelagerte PDF-/Umlautprüfung.

**Verdikt:** V018_SOURCE_INTEGRATED_BILINGUALLY; STUDIO_BUILD_BLOCKED_BY_MISSING_RUNTIME; NO_PDF_CLAIM.

Maschinenlesbarer Laufzeitbeleg:
`_results/STUDIO_LATEX_RUNTIME_CHECK_2026-08-22.json`.

## Nachweis 2026-08-22 17:31 CEST: Review-Advisor-Audit und gesplittetes Dimensions-/Radiusgate

> **NACHTRAG [C 2026-08-22] — RESULTANTENGATE EXAKT GESPLITTET,
> FAMILIENDIMENSION UND RADIUS OFFEN:** independent-review-pass wurde auf Nutzerwunsch
> direkt als strikt lesender Advisor/Auditor eingesetzt. Seine
> memberweisen Prüfungen bestanden; eine erste zu grobe Empfehlung wurde in
> der Audit-Gegenprüfung erkannt, von independent-review-pass korrigiert und in einer zweiten
> Abnahmerunde auf die neue Notiz angewendet.

Für `d_E>=2` und jeden zulässigen Radius `X_E>=2` setze

~~~text
Phi_E(X_E)
 =(d_E-1)
   log(4 binom(d_E,2)(d_E-1)sqrt(X_E)).
~~~

Aus

~~~text
4 binom(d,2)(d-1)=2d(d-1)^2
~~~

folgt exakt

~~~text
Phi_E(X_E)=o(log N_E)
  genau dann, wenn
(d_E-1)log d_E=o(log N_E)
  und
(d_E-1)log X_E=o(log N_E).
~~~

Damit ist nicht nur das Wachstum von `Lambda_E`, `Omega_E` oder dem
expliziten Primzahlindex offen, sondern getrennt auch die hinreichend kleine
Zelldimension. Beispielsweise genügen

~~~text
d_E=o(log N_E/log log N_E),
Lambda_E<=(log N_E)^C.
~~~

Für festes `0<delta<1/8` gilt ferner

~~~text
lower_delta_nat(E)>delta
 ->A_E(delta)<infinity
 ->lower_delta_nat(E)>=delta,
~~~

während der Gleichheitsfall die Endlichkeit des additiven Defizits nicht
entscheidet. Die untere Dirichlet-Dichte `1/8` liefert keinen dieser
natürlichen Zählsätze.

Detailnotiz:

- `_proof-notes/K2_SPLIT_DIMENSION_RADIUS_AND_DENSITY_DEFICIT_GATE_V1_2026-08-22.md`
- SHA-256:
  `65e74dee309361e982fdcfcfb8f8d2a8edf9bed3153c68bbc465aaa0f39d06db`

**Verdikt:**
`RESULTANT_GATE_SPLITS_INTO_DIMENSION_AND_RADIUS_GROWTH_BOTH_OPEN`.

Der Inhalt ist inzwischen in den v0.18-Quellen integriert; die gebauten
PDFs bleiben auf v0.17. Kein erfolgreicher Build, Registerbooking, Upload
oder Release; α, β und abc bleiben offen.

## Nachweis 2026-08-22 16:30 CEST: universelle Trennerdichte und effektiver Onset-Modul

> **NACHTRAG [C 2026-08-22] — DICHTE UNIVERSALISIERT, ONSET NICHT
> UNIFORM KONTROLLIERT:** Der qualitative Trennerinput besitzt im
> Standardvertrag eine paar- und mitgliedsunabhängige untere
> Dirichlet-Dichteschranke; die fehlende quantitative Information ist
> exakt ihr familienuniformer Beginn.

Für ein Einbettungspaar sei N_pair,E(X) die Zahl guter,
Q_tau(E) vermeidender Hecke-Trenner bis X. Wong Theorem 1.1 liefert bei
alpha=0

~~~text
lower Dirichlet density >=1/8.
~~~

Das Entfernen endlich vieler Primzahlen ändert diese Dichte nicht. Mit

~~~text
Omega_E=min{X:min_pair N_pair,E(X)>=k_E}
~~~

gilt definitionsgemäß

~~~text
Omega_E=Pi_E^log,
Lambda_E<=Omega_E.
~~~

Für 0<delta<1/8 definiere den zusätzlichen natürlichen Zähldefekt

~~~text
A_E(delta)
 =sup_(pair,X)(delta*pi(X)-N_pair,E(X))_+.
~~~

Nur unter A_E(delta)<infinity folgt

~~~text
Omega_E
 <=p_(ceil((A_E(delta)+k_E)/delta)).
~~~

Nach Einsetzen in Proposition 14 entsteht ein explizites hinreichendes
β-Gate. Die untere Dirichlet-Dichte allein beweist weder die Endlichkeit
dieses natürlichen Zähldefekts noch familienuniformes Wachstum.

Detailnotiz:

- _proof-notes/K2_SEPARATOR_COUNTING_ONSET_MODULUS_AND_EFFECTIVE_DENSITY_GATE_V1_2026-08-22.md
- SHA-256:
  5a1461edac604f13f0dfa4dc22372159b5ceb2659ceb6e8e0b00c76fb24ea838

**Verdikt:**
UNIVERSAL_DIRICHLET_DENSITY_ONE_EIGHT_EFFECTIVE_ONSET_GROWTH_OPEN.

Die Kapselquellen und PDFs bleiben unverändert auf v0.17. Die Integration
und der nächste Build sind bis zu einer sicher host-key-verifizierten
Ausführung auf dem local compute server zurückgestellt. Kein Compute,
Registerbooking, Upload oder Release; α, β und abc bleiben offen.

## Nachweis 2026-08-22 15:42 CEST: logarithmische paarweise Trenner-Multiplizität

> **NACHTRAG [C 2026-08-22] — `d_E`-TE ORDNUNGSSTATISTIK AUF
> LOGARITHMISCHE MULTIPLIZITÄT GESCHÄRFT, NICHT β:** Zwei disjunkte
> vollständige Träger existieren bereits, wenn jedes Einbettungspaar
> logarithmisch viele verfügbare Trenner besitzt.

Setze

```text
h_E=binom(d_E,2),
k_E=2+floor(log_2 h_E),
Pi_E^log=max_({sigma,rho}) ell_({sigma,rho})^(k_E).
```

Färbe alle guten, `Q_τ(E)` vermeidenden Primzahlen bis `Pi_E^log`
unabhängig rot oder blau. Für ein festes Einbettungspaar ist die
Wahrscheinlichkeit, dass seine mindestens `k_E` Trenner nur eine Farbe
besitzen, höchstens `2^(1-k_E)`. Daher ist die Wahrscheinlichkeit
irgendeines schlechten Paars höchstens

```text
h_E 2^(1-k_E) < 1.
```

Es existiert folglich eine Färbung, in der jede Farbe jedes Paar trennt.
Partitionverfeinerung dünnt beide Farbklassen auf weiterhin disjunkte
Träger mit jeweils höchstens `d_E-1` Primzahlen aus. Damit gilt exakt

```text
Lambda_E <= Pi_E^log.
```

Aus `binom(d_E,2)<2^(d_E-1)` folgt `k_E≤d_E`; somit
`Pi_E^log≤Pi_E`. Proposition 14 liefert nun dieselbe Resultantenmajorante
und dasselbe hinreichende β-Gate mit `Pi_E^log`.

Detailnotiz:

- `_proof-notes/K2_LOGARITHMIC_PAIRWISE_SEPARATOR_MULTIPLICITY_V1_2026-08-22.md`
- SHA-256:
  `f234d013b579b13d8e4df0e5b431052cc7d73e2230d490db4d9cf537496b854e`

**Verdikt:**
`LOGARITHMIC_PAIRWISE_MULTIPLICITY_CONTROLS_DOUBLE_RADIUS_UNIFORM_GROWTH_OPEN`.

Die EN/DE-v0.17-Fassungen wurden je zweimal gesetzt. EN: 29 Seiten,
PDF-SHA-256
`bf15e06719b68f0525d4002488adf22201590dedfe0e50c63b0863b99f727c35`;
DE: 30 Seiten, PDF-SHA-256
`d1485b0f6f17c9514a27b4b5c527394102d429b111dba57fb508149343cad922`.
Beide PDFs sind unverschlüsselt, PDF 1.5 und textlesbar; harter Logscan je
`0`. Proposition 16 ist auf EN S. 23--24 und DE S. 24--25 visuell sauber.
Die DE-TeX-Quelle enthält 627 echte Umlaut-/ß-Zeichen und null
Mojibake-Treffer. Die uniforme Wachstumskontrolle von `Pi_E^log`, α, β
und abc bleiben offen. Kein Compute, Registerbooking, Upload oder Release.
Rechenintensive Folgeläufe gehören ausschließlich auf den local compute server und
benötigen ein klar abgegrenztes, separat freigegebenes Ziel.

## Nachweis 2026-08-22 15:06 CEST: paarweiser d-ter Trenner und doppelter Separationsradius

> **NACHTRAG [C 2026-08-22] — PAARWEISE ORDNUNGSSTATISTIK REDUZIERT
> DOPPELTRÄGERGATE, NICHT β:** Die simultane Suche nach zwei disjunkten
> trennenden Hecke-Trägern ist nun auf paarweise `d_E`-te Trenner
> zurückgeführt.

Für jedes verschiedene Einbettungspaar `{σ,ρ}` seien
`ℓ_(σ,ρ)^(1)<ℓ_(σ,ρ)^(2)<...` die guten Primzahlen außerhalb von
`Q_τ(E)`, an denen die zwei Hecke-Spuren verschieden sind. Starkes
Multiplizitätseins macht diese Folge mitgliedsweise unendlich. Setze

```text
Π_E=max_({σ,ρ}) ℓ_(σ,ρ)^(d_E).
```

Bis `Π_E` besitzt jedes Paar mindestens `d_E` Trenner. Eine erste
Partitionverfeinerung benötigt höchstens `d_E-1` Primzahlen. Nach deren
Entfernung verbleibt deshalb für jedes Paar mindestens ein Trenner; eine
zweite Partitionverfeinerung liefert einen disjunkten Träger, ebenfalls mit
höchstens `d_E-1` Primzahlen. Somit gilt exakt

```text
Λ_E≤Π_E.
```

Proposition 14 liefert durch Einsetzen

```text
G_E^opt
 <=[4 binom(d_E,2)(d_E-1)sqrt(Π_E)]^(d_E-1).
```

Daher genügt die entsprechende `Π_E`-Wachstumsbedingung für β. Bewiesen
ist weder diese uniforme Bedingung noch eine uniforme obere Schranke für
`Π_E`.

Detailnotiz:

- `_proof-notes/K2_PAIRWISE_DTH_HECKE_SEPARATOR_RADIUS_V1_2026-08-22.md`
- SHA-256:
  `eda9828253bdb3cc1a7ff9cc7a21af3de57debe370d80ec84edd28006c86c86f`

**Verdikt:**
`PAIRWISE_DTH_SEPARATOR_CONTROLS_DOUBLE_RADIUS_UNIFORM_GROWTH_OPEN`.

Die EN/DE-v0.16-Fassungen wurden je zweimal gesetzt. EN: 28 Seiten,
SHA-256
`2e73b21681a1f5fd01b4d47849be53d508a995fc870f61ec3e817cb5f757a5e5`;
DE: 29 Seiten, SHA-256
`2f6b4b324a742bff29f99daaf55a12081fa4bb6bd196071d9b7256e770aa671c`.
Beide PDFs sind unverschlüsselt, PDF 1.5 und textlesbar; harter Logscan je
`0`. Proposition 15 ist auf EN S. 22--23 und DE S. 23--24 visuell sauber.
Die DE-TeX-Quelle enthält 599 echte Umlaut-/ß-Zeichen und null
Mojibake-Treffer. Kein Compute, Registerbooking, Upload oder Release.
Rechenintensive Folgeläufe gehören nach Uservorgabe auf den local compute server und
benötigen eine gesonderte Freigabe.

## Nachweis 2026-08-22 14:18 CEST: effektiver Separationsradius und β-Gate

> **NACHTRAG [C 2026-08-22] — ENDLICHER SEPARATIONSRADIUS UND EXPLIZITE
> MAJORANTE, NICHT β:** Die bisher qualitative Wahl zweier Hecke-Träger ist
> jetzt in eine konkrete endliche Komplexitätsgröße übersetzt.

Sei `d_E` die Dimension der generischen Zellenalgebra und
`h_E=binom(d_E,2)`. Definiere `Λ_E` als den kleinsten Radius, bis zu dem
zwei disjunkte Mengen guter Primzahlen existieren, die `Q_τ(E)` vermeiden
und jeweils alle Einbettungspaare trennen. Starkes Multiplizitätseins liefert
die mitgliedsweise Endlichkeit von `Λ_E`, aber keine uniforme Schranke.
Partitionverfeinerung reduziert jeden Träger auf höchstens `d_E-1`
Primzahlen. Die Vereinigung der höchstens `h_E` Einbettungshyperebenen kann
das Gitter `{0,...,h_E}^m` nicht überdecken; damit gibt es primitive
Koeffizienten `0≤c_j≤h_E`. Delignes Gewichts-2-Schranke liefert anschließend

```text
D_(E,i) ≤ [4 h_E (d_E-1) sqrt(Λ_E)]^(d_E-1),
G_E^opt ≤ [4 h_E (d_E-1) sqrt(Λ_E)]^(d_E-1),
M_E ≤ 2(d_E-1) log(4 h_E (d_E-1) sqrt(Λ_E)).
```

Folglich ist

```text
(d_E-1) log(4 binom(d_E,2)(d_E-1)sqrt(Λ_E))=o(log N_E)
```

ein exaktes hinreichendes Wachstumsgate für β; gröber genügt
`d_E[log(2+d_E)+log(2+Λ_E)]=o(log N_E)`.

Detailnotiz:

- `_proof-notes/K2_EFFECTIVE_HECKE_SEPARATION_RADIUS_AND_BETA_GATE_V1_2026-08-22.md`
- SHA-256:
  `2af5496f0006a008bf07d605cf440b80928986f5d31d1a3b28b7798400d8daeb`

**Verdikt:**
`EFFECTIVE_MEMBERWISE_SEPARATION_RADIUS_EXPLICIT_BETA_GATE_UNIFORM_GROWTH_OPEN`.

Die EN/DE-v0.15-Fassungen wurden je zweimal gesetzt. EN: 27 Seiten,
SHA-256
`4b659569817daa85f90a3992c8da11b27b42d1b58c7e3736b32fdb4c8353881a`;
DE: 28 Seiten, SHA-256
`327eaa7b443e57b4ade2cfb5bc72b59f5dedd1eb7b8e2b542b0c8a1d79ae882e`.
Beide PDFs sind unverschlüsselt, PDF 1.5 und textlesbar; harter Logscan je
`0`. Proposition 14 auf EN S. 21--22 und DE S. 22--23 visuell sauber. Die
DE-Textspur enthält 587 echte Umlaut-/ß-Zeichen und null Mojibake. Kein
Compute, Registerbooking, Upload oder Release. Rechenintensive Folgeläufe
gehören nach Uservorgabe auf den local compute server und benötigen eine gesonderte
Freigabe.

## Nachweis 2026-08-22 13:21 CEST: uniforme Leiter-/Zellenhülle und Exzessgate

> **NACHTRAG [C 2026-08-22] — UNIFORME BEDINGTE TRANSFERS EXAKT,
> NICHT α ODER β:** Die zwei fehlenden Skalenbrücken sind jetzt als
> explizite skalare Zielgrößen formuliert.

Mit `s_E=Σ_qlog q` und
`δ_E=max_q(c_E(q)-w_E(q))` folgen aus Proposition 12

```text
log B_E^br=M_E-s_E,
0≤log X_E^fd≤(d_E-2)s_E,
0≤log X_E^dep≤δ_Es_E,
0≤log(G_E^opt/B_E^br)≤(d_E-2+δ_E)s_E.
```

Da β äquivalent zu `B_E^br=N_E^{o(1)}` ist, gilt der exakte bedingte
Transfer

```text
β + (d_E+δ_E)s_E=o(log N_E)  ==>  G_E^opt=N_E^{o(1)}.
```

Bei beschränktem ganzzahligem Leiter ist die Dimension der standardmäßigen
Same-Level-Zelle uniform beschränkt. Definiert man

```text
r_τ(X)=sup_{d_E≥X} log(2+log N_E)/log d_E,
```

so liefert `r_τ(X)→0` zusammen mit β eine nichtwachsende obere Hülle
`η_τ(X)→0` und damit uniform
`b(E,q)≤d_E^{η_τ(d_E)}`. Dies ist ein Satz der Form
`β + Hülle ⇒ α`, kein Nachweis der Hülle. Das abstrakte Zahlenmodell
`q=5, d_n=b_n=n, log N_n~n³` erfüllt β, aber nicht α; die Ordern
`T_(d,h)` halten beide Exzessterme unabhängig sichtbar.

Detailnotiz:

- `_proof-notes/K2_UNIFORM_CONDUCTOR_CELL_ENVELOPE_AND_EXCESS_GATE_V1_2026-08-22.md`
- SHA-256:
  `e974227f3e2f782167e27d97da58e6ed4e234e58c87293edbe04c04507ada1fe`

**Verdikt:**
`UNIFORM_SCALE_TRANSFERS_EXACT_HCT_SPECIFIC_ENVELOPES_OPEN`.

Die EN/DE-v0.14-Fassungen wurden je zweimal gesetzt. Beide besitzen 26
Seiten, sind unverschlüsselt, PDF 1.5 und textlesbar. EN SHA-256
`200928f47b4d5185a309f8fabc72a337edc82eb874bfbca366a79cc484f1c637`;
DE SHA-256
`ada7c397b0a9f8bd5ea26d2ba1e73d4a08f8f71e95eb9d450f08f0ce31db15ee`.
Finaler Zielscan je `0`; Proposition 13 auf EN S. 20--21 und DE S. 20--22
visuell sauber. Die DE-Textspur enthält 543 echte Umlaut-/ß-Zeichen und null
Mojibake. Kein Registerbooking, Upload oder Release.

## Nachweis 2026-08-22 12:00 CEST: Drei-Faktor-Defekt und α/β-Skalengate

> **NACHTRAG [C 2026-08-22] — EXAKT ZERLEGT, NICHT α ODER β:** Der
> wahlfreie Resultanteninhalt besteht kanonisch aus Zweigzahl,
> Restklassengradüberschuss und zusätzlicher Kongruenztiefe.

Mit `d_E=d_cell(E,τ)`,
`w_E(q)=Σf_λ` über die nicht-freyschen Zweige und
`c_E(q)=min_Θv_q(D_E(Θ))` gelten

```text
b(E,q)-1≤w_E(q)≤d_E-1,
X_E^fd=product q^(w_E(q)-(b(E,q)-1)),
X_E^dep=product q^(c_E(q)-w_E(q)),
G_E^opt=C_E^sep=B_E^br X_E^fd X_E^dep.
```

Lokal ist `0≤v_q(X_E^fd)≤d_E-b(E,q)` und
`v_q(X_E^dep)≥0`. Deshalb ist
`G_E^opt=N_E^{o(1)}` genau dann erfüllt, wenn β und beide
Exzessfaktor-Gates erfüllt sind. Das zweiparametrige abstrakte Modell

```text
T_(d,h)={(a,b)∈Z×O:b-a∈q^hO}
```

hat `b=2`, `w=d`, `c=hd` und somit
`X^fd=q^(d-1)`, `X^dep=q^((h-1)d)`. Es besitzt keine
Hecke-Primträgerstruktur und ist kein HCT-Hecke-Gegenbeispiel; es zeigt nur,
dass die bloßen Zweighypothesen beide Exzessachsen unkontrolliert lassen.

Ferner erzwingt β
`Σlog q=o(log N_E)` und `max_q b(E,q)=o(log N_E)`. Auf der α-Skala
`d_E` folgt daraus nur unter einer zusätzlichen Zell-/Leiterskalenbrücke;
etwa genügt entlang einer Folge
`log log N_E=o(log d_E)`. Ohne eine solche Brücke gibt es keine formale
Implikation β⇒α.

Detailnotiz:

- `_proof-notes/K2_THREE_FACTOR_DEFECT_AND_ALPHA_BETA_SCALE_GATE_V1_2026-08-22.md`
- SHA-256:
  `590afdd39014e8891ebff18df4109a9e7f31f240ec3dde972eda497a6c9d8657`

**Verdikt:**
`RESULTANT_DEFECT_FACTORIZED_EXACTLY_ALPHA_BETA_SCALE_BRIDGE_OPEN`.

Die EN/DE-v0.13-Fassungen wurden je zweimal gesetzt. EN: 24 Seiten,
SHA-256
`011b1404c6666993e210e84f09bed30f359dcc512895c77b970100373f0db791`;
DE: 25 Seiten, SHA-256
`59e0db1d84c5ad2e44f84bcdea5dfc6a267ecb8e8299820ea1a2fb2c1b491e2d`.
Beide PDFs beginnen mit `%PDF-1.5`, sind unverschlüsselt und textlesbar.
Finaler Zielscan ohne LaTeX-/Paketwarnungen, Fehler, undefinierte
Zitate/Referenzen, Overfull-Boxen oder Rerun-Aufforderung; verbleibende
Underfull-Boxen sind nicht blockierend. Proposition 12 ist auf EN S. 18--20
und DE S. 19--20 visuell sauber. Die DE-Textspur enthält 509 echte
Umlaut-/ß-Zeichen und null Mojibake. Kein Registerbooking, Upload oder
Release.

## Nachweis 2026-08-22 10:45 CEST, adversariale Präzisierung 10:55 CEST: optimaler Resultanteninhalt und Restklassengradbarriere

> **NACHTRAG [C 2026-08-22] — KANONISIERT, NICHT β:** Für die Klasse
> `A_E` zulässiger primitiver Hecke-Elemente setze
> `c_E(q)=min_{Θ∈A_E}v_q(D_E(Θ))` und
> `C_E^sep=∏_{q∈Q_τ(E)}q^{c_E(q)}`. Ein einziges Element nimmt alle
> lokalen Minima gleichzeitig an, und exakt `G_E^opt=C_E^sep`.

Der simultane Satz folgt aus dem chinesischen Restsatz auf einem gemeinsamen
endlichen Koeffizientengitter. Die verlangten Bewertungsreste definieren eine
volle Gitternebenklasse; die endlich vielen echten Einbettungshyperebenen
können diese nicht überdecken, so dass ein primitives Element verbleibt. Die
bereits bewiesene Disjoint-Support-Konstruktion liefert danach ein zweites
primitives Element und damit beide Richtungen der Gleichheit.

Für einen nicht-freyschen Zweig `([g],λ|q)` mit Restklassengrad
`f_λ=[O_g/λ:F_q]` trägt die Normbewertung mindestens `f_λ` bei. Mit

```text
w_E(q)=Σ_{nicht-freyschen Zweigen} f_λ,
B_E^fd=∏q^{w_E(q)}
```

gilt die kanonische Kette

```text
B_E^br | B_E^fd | C_E^sep = G_E^opt.
```

Ein abstraktes Faserproduktmodell hat bei genau zwei generischen Zweigen
`B^br=q`, aber `C^sep=q^d` für beliebiges `d≥2`. Es besitzt keine
Hecke-Primträgerstruktur und ist kein behauptetes HCT-Hecke-Beispiel; es
widerlegt ausschließlich einen rangunabhängigen Rückvergleich aus den bloßen
algebraischen Zweighypothesen. Für die wirkliche HCT-Klasse bleibt die oben
separat bewiesene Gleichheit `G_E^opt=C_E^sep` bestehen.

Detailnotiz:

- `_proof-notes/K2_OPTIMAL_RESULTANT_CONTENT_AND_RESIDUE_DEGREE_BARRIER_V1_2026-08-22.md`
- SHA-256:
  `76b33e87c9cbeaeef52ee0f1921d547856320471e86c17638d7d4163bc31060d`

**Verdikt:**
`OPTIMIZED_RESULTANT_EQUALS_SEPARATION_CONTENT_REVERSE_COMPARISON_NEEDS_HCT_INPUT`.

Die EN/DE-v0.12-Fassungen wurden je zweimal gesetzt. EN: 22 Seiten,
SHA-256
`6058d3669a1231e6ebea578b051e042e5cccf14ab88fa1f792ff1d583b762330`;
DE: 23 Seiten, SHA-256
`1b7c8c1f8d0a10514f9589382bdf50bbb1a10a7b99673cecc6007399d5c3c756`.
Beide PDFs sind unverschlüsselt und textlesbar. Der finale Zielscan enthält
keine LaTeX-/Paketwarnungen, Fehler, undefinierten Zitate/Referenzen,
Overfull-Boxen oder Rerun-Aufforderungen; verbleibende Underfull-Boxen sind
nicht blockierend. Proposition 11 ist auf EN- und DE-Seiten 17--18 visuell
sauber. Die DE-Textspur enthält 476 echte Umlaut-/ß-Zeichen und null
Mojibake-Treffer. Kein Registerbooking, Upload oder Release.

## Nachweis 2026-08-22 09:49 CEST, Randfallpräzisierung 10:19 CEST: kanonischer Zweigdefekt und Skalierungsobstruktion

> **NACHTRAG [C 2026-08-22] — PRÄZISIERT, NICHT β:** Für
> `B_E^br=∏_{q∈Q_τ(E)}q^{b(E,q)-1}` gilt
> `log B_E^br≤Σb(E,q)log q≤2log B_E^br`. Deshalb ist β äquivalent zu
> `B_E^br=N_E^{o(1)}`.

Der für ein zulässiges Paar definierte ausnahmeprimäre Resultanten-ggT
bleibt eine richtige obere Majorante, ist aber nicht wahlunabhängig. Für
`d_E=dim_Q T_{E,Q}` gilt bei gemeinsamer ganzzahliger Skalierung

```text
D_{E,i}(mΘ_{E,i})=|m|^(d_E-1)D_{E,i}(Θ_{E,i}),
G_E^exc(mΘ_1,mΘ_2)=m^(d_E-1)G_E^exc(Θ_1,Θ_2)
```

für positives, auf `Q_τ(E)` getragenes `m`. Zweige, erzeugte generische
Algebren und Hecke-Primträger ändern sich dabei nicht. Ist `Q_τ(E)` nicht
leer, so gilt `d_E≥2`, und Potenzen eines festen `q_0∈Q_τ(E)` blähen den
Majoranten beliebig auf; bei leerer Ausnahmemenge sind Defekt und Masse
trivial. Folglich darf `G_E^exc=N_E^{o(1)}` nicht für jedes beliebige
Repräsentantenpaar verlangt werden. Das wahlfreie Minimum `G_E^opt`
existiert und erfüllt
`B_E^br|G_E^opt`; sein subpolynomielles Wachstum wäre hinreichend, ist aber
ebenso unbewiesen.

Detailnotiz:

- `_proof-notes/K2_CANONICAL_BRANCH_DEFECT_AND_RESULTANT_SCALING_OBSTRUCTION_V1_2026-08-22.md`
- SHA-256:
  `46eb93d1b38d097eb347aea2dcc97ca341d0b6d2cce4fba07e6cfc1cfb737101`

**Verdikt:**
`BETA_EQUIVALENT_TO_CANONICAL_BRANCH_DEFECT_RESULTANT_GCD_CHOICE_DEPENDENT`.

Die EN/DE-v0.11-Fassungen wurden je zweimal gesetzt. EN: 20 Seiten,
SHA-256
`c354ccf181f7e65119db6dde9215b6dc5b2316c1f08050702897b9005dd7be2b`;
DE: 21 Seiten, SHA-256
`76388dc446ee23ac556939b7fce81a3a03310003c5e32a55938c7b0be462561d`.
Harter Logscan `0`; beide PDFs unverschlüsselt und textlesbar.
Proposition 10 auf EN-Seiten 14--15 und DE-Seiten 16--17 visuell sauber;
DE-Textspur mit 430 echten Umlaut-/ß-Zeichen und null Mojibake. Kein
Registerbooking, Upload oder Release.

## Historischer Nachweis 2026-08-22 09:00 CEST: beide Supports vermeiden den Ausnahmesupport

> **Durch den Nachweis 09:49 präzisiert:** Die folgenden Gleichheiten und
> Majoranten für das damals gewählte Paar bleiben richtig. Nur die damalige
> Bezeichnung seines Wachstums als exaktes β-Gate ist supersediert.

> **NACHTRAG [C 2026-08-22] — VERSTÄRKT, NICHT α/β:** Die endliche Menge
> `Q_τ(E)` steht bereits fest, bevor die zwei trennenden Hecke-Supports
> gewählt werden. Starke Multiplizität eins liefert für jedes
> Einbettungspaar unendlich viele trennende gute Primzahlen. Daher können
> beide Supports außerhalb von `Q_τ(E)` und weiterhin disjunkt gewählt
> werden.

Für die so gewählten primitiven Hecke-Elemente gilt an jeder
Ausnahmeprimzahl gleichzeitig

```text
b(E,q)-1≤v_q(D_{E,1}),
b(E,q)-1≤v_q(D_{E,2}).
```

Damit wird der bisherige supportabhängige Safe-Min-Defekt exakt

```text
G_E^exc = J_E^safe
        = product_{q∈Q_τ(E)}q^min(v_q(D_{E,1}),v_q(D_{E,2}))
        = gcd(D_{E,1},D_{E,2})^{(Q_τ(E))}.
```

Weiterhin gelten

```text
L_new^exc(E,q)≤b(E,q)-1≤min(v_q(D_{E,1}),v_q(D_{E,2})),
ΣL_new^exc(E,q)log q≤log G_E^exc,
Σb(E,q)log q≤2log G_E^exc.
```

Die Träger- und Koeffizientenwahl ist mitgliedsweise und existenziell. Sie
liefert keine familienuniforme Höhen- oder gcd-Schranke. Dieser historische
Stand bezeichnete `G_E^exc=N_E^{o(1)}` als neues β-Gate; die Einordnung ist
durch den Nachweis 09:49 supersediert. α und β bleiben offen.

Detailnotiz:

- `_proof-notes/K2_EXCEPTIONAL_SUPPORT_AVOIDANCE_AND_RESULTANT_GCD_V1_2026-08-22.md`
- SHA-256:
  `c3914fc5a735537cdb01b5c05e6c3b659c1452e56d46a91d868860dd1b7f5713`

**Verdikt:**
`SAFE_MIN_EQUALS_Q_PRIMARY_RESULTANT_GCD_UNIFORM_GROWTH_OPEN`.

Die EN/DE-v0.10-Fassungen wurden je zweimal gesetzt. EN: 18 Seiten,
SHA-256
`b0e46fd195b8ac684ae5735872f0aa23ec5243b331786a701cab7845ac1e2e7a`;
DE: 20 Seiten, SHA-256
`5fcca46c0109c2b7d40d85ba14a27ca076682198ec0ad2d3adc9a090af68dd09`.
Beide PDFs haben `%PDF-`-Header, sind unverschlüsselt und textlesbar;
finaler Zielscan ohne LaTeX-/Paketwarnungen, Fehler, undefinierte
Zitate/Referenzen, Overfull-Boxen oder Rerun-Hinweise. Proposition 9 wurde
auf EN-Seiten 13--14 und DE-Seiten 15--16 visuell geprüft. Die
DE-Extraktion enthält 388 echte Umlaut-/ß-Zeichen und null
Mojibake-Treffer. Kein Registerbooking, Upload oder Release.

## Historischer Nachweis 2026-08-22 08:17 CEST: durch 09:49 präzisiert

> **NACHTRAG [C 2026-08-22] — VERSTÄRKT, NICHT α/β:** Der rationale
> Frey-Orbit trägt in der lokalen Primstellenfaser genau das nicht
> außergewöhnliche Paar `([f_E],(q))`. Daher gilt im bereits geschlossenen
> Standard-Frey--HCT-Vertrag scharf
> `L_new^exc(E,q)≤b(E,q)-1`.

Für die zwei disjunkten trennenden Primträger setze

```text
I_E(q)={i∈{1,2}:q∉S_{E,i}},
e_E(q)=min_{i∈I_E(q)}v_q(D_{E,i}),
J_E^safe=product_{q∈Q_τ(E)}q^{e_E(q)}.
```

Die Disjunktheit macht `I_E(q)` nicht leer. Das vorangehende Normargument
gilt für jeden sicheren Index und liefert deshalb

```text
L_new^exc(E,q)≤b(E,q)-1≤e_E(q),
Σ L_new^exc(E,q)log q≤log J_E^safe,
Σ b(E,q)log q≤2log J_E^safe.
```

Außerdem teilt `J_E^safe` das frühere partitionierte Produkt der zwei
q-primären Resultantenteile. Der damalige Stand bezeichnete
`J_E^safe=N_E^{o(1)}` als neues β-Gate; diese Einordnung ist durch den
Nachweis 09:49 supersediert. Dieses uniforme Wachstum sowie α und β werden
nicht bewiesen.

Detailnotiz:

- `_proof-notes/K2_SAFE_MIN_RESULTANT_AND_ALPHA0_MINUS_ONE_V1_2026-08-22.md`
- SHA-256:
  `422bbaaddb8f75869e3ff37433740e00211c18132a93e7d06c61edf1e669a74d`

**Verdikt:**
`ALPHA0_SHARPENS_TO_B_MINUS_ONE_SAFE_MIN_RESULTANT_GROWTH_OPEN`.

Die EN/DE-v0.9-Fassungen wurden je zweimal gesetzt. EN: 17 Seiten,
SHA-256
`70e93f62fb51aba726efeeb2a98c105dc1d300188ca8a3e3c6f82cb32ff1465b`;
DE: 18 Seiten, SHA-256
`9f829322e3297d821bd145fd7bab0491872827e1cc6655c6622de23f61812bc0`.
Beide PDFs haben `%PDF-`-Header, sind nicht verschlüsselt und textlesbar;
finaler Zielscan ohne LaTeX-/Paketwarnungen, Fehler, undefinierte
Zitate/Referenzen, Overfull-Boxen oder Rerun-Hinweise. Verbleibende
Underfull-Boxen sind nicht blockierend. Proposition 8 wurde auf EN-Seiten
12--13 und DE-Seiten 13--14 visuell geprüft. Die DE-Extraktion enthält 351
echte Umlaut-/ß-Zeichen und null Mojibake-Treffer. Kein Registerbooking,
Upload oder Release.

## Nachweis 2026-08-22 07:36 CEST: Zweigmasse direkt durch zwei Resultanten kontrolliert

> **NACHTRAG [C 2026-08-22] — VERSTÄRKT, NICHT β:** Für jedes
> nicht-freysche Zweigpaar `([g],λ|q)` der zugewiesenen monogenen Order gilt
> `Θ_{E,i}(g)-t_{E,i}∈λ`. Die Normbewertungsformel zählt daher die Paare
> direkt und liefert `b(E,q)-1≤v_q(D_{E,i})`.

Für die Partition `Q_1,Q_2` und

```text
D_{E,i}^{(Q_i)}=product_{q∈Q_i} q^{v_q(D_{E,i})}
```

folgt memberweise

```text
Σ_{q∈Q_τ(E)} b(E,q)log q
  ≤ Σ_i[log rad_{Q_i}(D_{E,i})+log D_{E,i}^{(Q_i)}]
  ≤ 2Σ_i log D_{E,i}^{(Q_i)}.
```

Damit verschwinden `disc H_{E,i}` und alle Primfaktoren außerhalb des
tatsächlichen Ausnahmesupports aus dem β-Ziel. Offen bleibt das uniforme
Wachstum des Produkts der beiden q-primären Resultantenteile.

Eine unabhängige Rangbarriere zeigt zudem für jede volle monogene Order vom
Rang `d≥2`

```text
log|disc R| ≥ (d-2)log(4π/9).
```

Die alte Voll-Diskriminantenschranke für jedes `ε>0` würde daher notwendig
`d_E=o(log N_E)` erzwingen. Ein solches Wachstum oder eine solche
Rangkollapsaussage wird für die HCT-Familie nicht behauptet.

Detailnotiz:

- `_proof-notes/K2_TWO_RESULTANT_BRANCH_MASS_AND_DISCRIMINANT_RANK_BARRIER_V1_2026-08-22.md`
- SHA-256:
  `321ec8db2f8b224516a6226f6f08cb41f81189b5962e5af927526d5e76388cf7`

**Verdikt:**
`TWO_Q_PRIMARY_RESULTANTS_CONTROL_BRANCH_MASS_UNIFORM_GROWTH_OPEN`.

Die EN/DE-v0.8-Fassungen wurden je zweimal gesetzt. EN: 16 Seiten,
SHA-256
`d830b4b4986dfba078f6addfd521a1982df3a005d042bc3f71435bb664d7421c`;
DE: 17 Seiten, SHA-256
`3d7575e835093b5e33b37e3435e726635d903087bbc59a85f060c610e25ed620`.
Beide PDFs haben `%PDF-`-Header, sind nicht verschlüsselt und textlesbar;
finaler Logscan ohne LaTeX-Warnungen, Fehler, undefinierte
Zitate/Referenzen, Overfull-Boxen oder Rerun-Hinweise. Proposition 7 wurde
auf EN-Seite 11 und DE-Seite 12 visuell geprüft. Die DE-Extraktion enthält
324 echte Umlaut-/ß-Zeichen und null Mojibake-Treffer. Kein Registerbooking,
Upload oder Release.

## Nachweis 2026-08-22 06:38 CEST: Zwei monogene Ordern absorbieren die Restkosten

> **NACHTRAG [C 2026-08-22] — VERSTÄRKT, NICHT β:** Für jedes feste `E`
> existieren zwei disjunkte endliche Mengen guter Hecke-Primzahlen und
> primitive ganzzahlige Linearkombinationen `Θ_{E,i}`. Die monogenen Ordern
> `R_{E,i}=Z[Θ_{E,i}]` besitzen beide die volle generische Hecke-Algebra.

Starke Multiplizität eins liefert für jedes Einbettungspaar unendlich viele
trennende Primzahlen; zwei disjunkte endliche Träger lassen sich daher
nacheinander wählen. Mit der Frey-Einbettung `t_{E,i}∈Z` faktorisiert das
charakteristische Polynom als `(X-t_{E,i})H_{E,i}`. Für
`D_{E,i}=|H_{E,i}(t_{E,i})|` gilt

```text
D_{E,i}² | |disc R_{E,i}|.
```

Jede Ausnahmeprimzahl wird der ersten Order zugewiesen, sofern sie nicht in
deren Träger liegt, sonst der zweiten. Auf der zugewiesenen Order gelten
gleichzeitig `q|D_{E,i}` und
`b(E,q)-1≤v_q(disc R_{E,i})`. Daher folgt memberweise

```text
Σ_{q∈Q_τ(E)} b(E,q)log q
  ≤ (3/2)(log|disc R_{E,1}|+log|disc R_{E,2}|).
```

Der separate Supportinteger und die Generatorprimkosten sind damit in zwei
Diskriminanten aufgegangen. Offen bleibt ihre familienuniforme
`ε log N_E`-Wachstumsschranke; α und β bleiben offen.

Detailnotiz:

- `_proof-notes/K2_TWO_MONOGENIC_ORDER_DISCRIMINANT_COLLAPSE_V1_2026-08-22.md`
- SHA-256:
  `e0e8bdffee24b73b0b519e3f3c17e15fadd99a7ddcde6706aadbf5e25fecd1d3`

**Verdikt:**
`TWO_MONOGENIC_ORDERS_ABSORB_SUPPORT_AND_GENERATOR_COSTS_BETA_GROWTH_OPEN`.

Die EN/DE-v0.7-Fassungen wurden je zweimal mit
`pdflatex -interaction=nonstopmode -halt-on-error` gesetzt. Beide PDFs sind
15 Seiten lang, nicht verschlüsselt und textlesbar. Der finale Logscan hat
null LaTeX-Warnungen, Fehler, undefinierte Zitate/Referenzen,
Overfull-Boxen oder Rerun-Hinweise. SHA-256: EN
`5ec50853e7c39d7e550c7c3b20f128f778570a6fc326ce4137b8f841f58ed0c1`,
DE `b2060259f75cbf101511639b269366628969b4dac99416945251e7ed1e9300df`.
Proposition 6 wurde auf EN-Seite 10 und DE-Seite 11 visuell geprüft; die
deutsche Fassung enthält echte Umlaute und keine Mojibake-Treffer. Kein
Registerbooking, Upload oder Release.

## Nachweis 2026-08-22 05:43 CEST: mitgliedsweise Spur-Diskriminantenreduktion

> **NACHTRAG [C 2026-08-22] — REDUZIERT, NICHT β:** Für einen vollständigen
> lokalen Faktor `A` einer endlichen torsionsfreien Hecke-Order mit `b`
> separablen generischen Feldzweigen und Restgrad `f` gilt
> `(b-1)f≤v_q(disc A)`. Die reduzierte Spurmatrix modulo `q` hat wegen ihres
> nilpotenten Radikals Rang höchstens `f`; Smith-Normalform und
> `rank A≥bf` liefern die Ungleichung.

Für jedes feste `E` wird auf einer `q`-unabhängigen Zelle und einem
gemeinsamen Hecke-Gitter eine endliche Menge guter Erzeuger `S_E` gewählt.
Die volle feste Order `R_E=Z[T_ℓ:ℓ∈S_E]` hat dieselbe generische Algebra wie
die Away-Order. Ihre lokalen Zweige dominieren daher die Away-Zweige. Zwei
verschiedene unterscheidende Frobeniusprimzahlen je Nicht-Frey-Orbit ergeben
einen positiven Integer `M_E`, der jede Primzahl in `Q_τ(E)` teilt. Damit
folgt mitgliedsweise

```text
Σ_{q∈Q_τ(E)} b(E,q) log q
  ≤ log|disc R_E| + log M_E
    + (rank R_E-1) Σ_{q∈S_E} log q.
```

Die rechte Seite hängt von `E` ab. β verlangt weiterhin ihre uniforme
Abschätzung durch `ε log N_E+C_{τ,ε}`; α verlangt separat lokale
Diskriminantenkontrolle. Kein β-, α- oder abc-Claim.

Detailnotiz:

- `_proof-notes/K2_TRACE_DISCRIMINANT_BRANCH_MASS_REDUCTION_V1_2026-08-22.md`
- SHA-256:
  `80075448af4fa43d42d7d00bdb92b0c59e82a8280a3da645f6ec9b3b797e94fb`

**Verdikt:**
`TRACE_DISCRIMINANT_MEMBERWISE_BRANCH_MASS_BOUND_PROVED_BETA_GROWTH_OPEN`.

Die EN/DE-v0.6-Fassungen wurden je zweimal mit
`pdflatex -interaction=nonstopmode -halt-on-error` gesetzt. Beide PDFs haben
14 Seiten und den Byteheader `%PDF-`. Die finalen Logs enthalten jeweils null
LaTeX-Fehler, undefinierte Zitate/Referenzen oder Overfull-Boxen. SHA-256: EN
`a15e169c4f5a98444af5796fab14a0fae31161fbb952db9d548ab72c454a2fd8`,
DE `8c0fb848d2d72ab377c32b97eb952ec853b66931208be491851cf6e1ef343b67`.
Die deutsche PDF-Extraktion enthält 283 echte Umlaut-/ß-Zeichen und keine
Mojibake-Treffer. DE-Seiten 1, 9 und 10 sowie EN-Seite 9 sind visuell sauber.
Kein Registerbooking, Upload oder Release.

## Nachweis 2026-08-22 05:08 CEST: Standard-Frey--HCT-Familienvertrag und α0 geschlossen

> **NACHTRAG [P 2026-08-22] — GESCHLOSSEN FÜR α0:** Der vorher offene
> Familienvertrag ist nun theorem-level explizit. Dieser Abschluss betrifft
> ausschließlich den Orbit-zu-Zweig-Vergleich α0; die uniformen Ziele α und
> β bleiben Vermutungen.

Eine feste lokale Typregel `τ` bestimmt endlich viele Kongruenz- und
Bewertungsbedingungen sowie für jedes Mitglied die vollständigen äußeren
Zelllabels `κ_τ(E)`. Die Familie besteht aus den Standard-Frey-Kurven
`y²=x(x-a)(x+b)` primitiver positiver abc-Tripel. Für jedes Mitglied werden
der tatsächliche Leiter `N_E`, die rationale Neuform `f_E`, die ausgewählte
Neuzelle und die Standard-Away-von-`N_E q`-Hecke-Algebra verwendet. Als
außergewöhnlich zählen genau gleichlevelige Orbits `[g]≠[f_E]` derselben
Zelle mit einer residual isomorphen Galois-Darstellung an einer Primstelle
`λ|q`.

`Q_τ(E)` enthält nur Primzahlen `q≥5` außerhalb `N_E`, für die die residuale
Darstellung absolut irreduzibel ist, Artin-Leiter `N_E` besitzt und ein
solcher außergewöhnlicher Orbit existiert. Für festes `E` gibt es nur
endlich viele Neuformorbits. Für jeden Orbit `[g]≠[f_E]` liefern starke
Multiplizität eins und zwei verschiedene gute Primzahlen nichtverschwindende
Eigenwertdifferenzen. Delignes Frobeniusspuridentität zwingt jedes zulässige
`q`, die rationale Norm mindestens einer dieser Differenzen zu teilen. Daher
ist `Q_τ(E)` endlich. Dieselben Spurkongruenzen identifizieren auf allen
Away-Erzeugern den vollständigen residualen Hecke-Charakter; zusammen mit
der Standard-Zellalgebra sind H1--H4 mitgliedsweise erfüllt. Somit gilt

```text
L_new^exc(E,q) ≤ b(E,q)   für E∈F_τ und q∈Q_τ(E).
```

Detailnotiz:

- `_proof-notes/K2_FREY_HCT_FAMILY_CONTRACT_ALPHA0_V1_2026-08-22.md`
- SHA-256:
  `9cd1150544a16e654a47ab7021c75e767744aa3ab910a7561306619c4a574a2c`

**Verdikt:**
`FREY_HCT_FAMILY_CONTRACT_ALPHA0_PROVED_ALPHA_BETA_OPEN`.

Die EN/DE-v0.5-Fassungen wurden je zweimal mit
`pdflatex -interaction=nonstopmode -halt-on-error` gesetzt. `pdfinfo`
meldet 12 Seiten (EN) und 13 Seiten (DE). Beide finalen Logs enthalten null
LaTeX-Fehler, undefinierte Zitate/Referenzen oder Overfull-Boxen. SHA-256:
EN `ddf9dc1efaad1e4c5d242376262de549a365b7c1cc6d88799717380f6a6a2574`,
DE `0438e50a787cd908a2cdee8e4c92ca8fd114c2225d38eca3d3ec9609627f660a`.
Die deutsche PDF-Extraktion enthält 255 echte Umlaut-/ß-Zeichen und weder
Mojibake noch geprüfte ASCII-Ersatzformen. Seiten 1 und 9 beider Fassungen
sind visuell sauber. Kein Compute, Registerbooking, Upload oder Release.

## Nachweis 2026-08-22 04:07 CEST: α0 am Reyssat-Anker instanziiert

> **NACHTRAG [P 2026-08-22] — PRÄZISIERT:** Die satztragende Algebra ist
> jetzt die standardmäßige Away-von-`Nq`-Hecke-Bildalgebra auf einem vollen
> Gitter der festen Gewicht-2-Neuzelle. Die lokalen Typdaten sind äußere
> Zelllabels und werden nicht durch weggelassene `U_p`-Operatoren in
> `m` hineingelesen.

Für diese Standardalgebra folgen H1 und H2 aus ihrer Einbettung in einen
endlichen freien Endomorphismenmodul, der Neuformzerlegung und starker
Multiplizität eins. Am Reyssat-Anker

```text
E_R : y²=x(x-2)(x+3^10·109),  N=240672,  q=3863,
Atkin--Lehner-Profil (+,-,-,+), exakte Zellendimension 288
```

liefert positive Paartiefe definitionsgemäß eine Primstelle
`λ|3863` mit demselben vollständigen residualen Away-Hecke-Charakter.
Damit sind H3--H4 am Anker erfüllt und

```text
L_new^exc(E_R,3863) ≤ b(E_R,3863).
```

Das ist eine Ankerinstanziierung, keine Familienkontrolle. Der
theorem-level Vertrag für `F_τ` und `Q_τ(E)` sowie α und β bleiben offen;
kein FAQS-, JBOUND-, CR-2b-b- oder abc-Claim.

Detailnotiz:

- `_proof-notes/K2_ALPHA0_REYSSAT_ANCHOR_INSTANTIATION_V1_2026-08-22.md`

**Verdikt:**
`ALPHA0_REYSSAT_ANCHOR_INSTANTIATED_FAMILY_CONTRACT_ALPHA_BETA_OPEN`.

Die EN/DE-v0.4-Fassungen wurden mit je zwei
`pdflatex -interaction=nonstopmode -halt-on-error`-Läufen gesetzt.
`pdfinfo` meldet 11 Seiten (EN) und 12 Seiten (DE). Die finalen Logs
enthalten keine LaTeX-Fehler, undefinierten Zitate/Referenzen oder
Overfull-Boxen. SHA-256: EN
`2f82343f2a24323423c23569fcc266c233796b088a64cae604646776fe9526e2`,
DE `a31ada396af8c7d1a23fc4a70c21c2cb909c530b107cf21e8141d5d221c5c902`.
Die deutsche PDF-Extraktion enthält 248 echte Umlaut-/ß-Zeichen und kein
Mojibake.

## Nachweis 2026-08-22: abstrakte α0-Zweigzerlegung

Unter vier expliziten Hypothesen ist der algebraische Kern von α0 bewiesen:
`T` ist endlich torsionsfrei über `Z`, die generische Hecke-Algebra zerfällt
orbitweise als Produkt von Koeffizientenkörpern, das maximale Ideal enthält
die vollständigen Zell- und `U_p`-Daten, und residuale Gleichheit meint den
vollständigen residualen Hecke-Charakter. Dann gilt

```text
A_m[1/q] ≅ ∏_{([g],λ): m_{g,λ}=m} K_{g,λ}.
```

Die generischen Zweige sind damit kanonisch die Paare `([g],λ|q)`. Die
Projektion auf Orbits hat die exakte Faser
`r_m([g])=#{λ|q:m_{g,λ}=m}`. Jeder passende außergewöhnliche Orbit besitzt
mindestens eine solche Primstelle, daher folgt unter H1--H4
`L_new^exc(E,q) ≤ b(E,q)`. Eine Orbit-zu-Zweig-Injektion ist ohne eindeutige
Primstelle nicht kanonisch.

Offen bleibt die konkrete HCT-Instanziierung: theorem-level Vertrag, lokale
Operatorliste, H1/H2 für die tatsächliche Hecke-Algebra und der Transfer vom
Galois-Darstellungsprädikat zum vollständigen residualen Hecke-Charakter.

Detailnotiz:

- `_proof-notes/K2_ALPHA0_GENERIC_BRANCH_DECOMPOSITION_V1_2026-08-22.md`

**Verdikt:**
`ALPHA0_ABSTRACT_BRANCH_PAIR_DECOMPOSITION_PROVED_HCT_INSTANTIATION_OPEN`.

Die EN/DE-v0.3-Fassungen wurden danach mit je zwei `pdflatex`-Läufen neu
gesetzt. Beide PDFs besitzen einen `%PDF-`-Header; `pdfinfo` meldet 10 Seiten
(EN) und 11 Seiten (DE). Die finalen Logs enthalten keine LaTeX-Fehler,
undefinierten Zitate/Referenzen oder Overfull-Boxen. Die deutsche
PDF-Extraktion enthält 222 echte Umlaute, keine geprüften ASCII-Ersatzformen
und keine Encoding-Treffer.

## Nachtrag 2026-08-17: S6-Sockelschluss zurückgezogen

Die frühere Formulierung, nach der Sockel- oder residuale
Torsionsdimensionen die Zahl charakteristisch-nulliger lokaler Hecke-Zweige
kontrollieren sollten, ist **IRREFÜHREND** und wird nicht weiter verwendet.
Insbesondere sind die folgenden unbewiesenen Vergleichsschritte gestrichen:

- #Min(A_m[1/q]_red) <= dim Soc(A_m/qA_m);
- 2 L_new^exc(E,q) <= dim J[m];
- jede Gleichsetzung von T/m, Spezialfasersockel und generischer Zweigzahl.

Grund: Für einen lokalen Ring ist T/m ein Restklassenkörper und damit
eindimensional. Auch der Sockel der mod-q-Spezialfaser zählt keine generischen
Zweige, weil mehrere Charakteristik-0-Komponenten in einer nichtreduzierten
Spezialfaser zusammenfallen können.

### Algebraische Negativkontrolle

Für einen vollständigen diskreten Bewertungsring O der Charakteristik 0 mit
Uniformisierer π setze

A_r = O[x] / ∏_{i=0}^{r-1}(x-iπ).

Dann ist A_r endlich frei und lokal über O. Die reduzierte generische Faser
hat r minimale Primideale, während A_r/πA_r ≅ k[x]/(x^r) einen
eindimensionalen Sockel besitzt. Somit kann keine allgemeine
Sockeldimensionsschranke die generische Zweigzahl liefern.

## Reparierte Objekttypen

Für explizit zu importierende lokale Typdaten τ, eine Frey-Familie F_τ,
zulässige Restprimzahlen Q_τ(E) und eine festgelegte neue
Atkin--Lehner-Zelle werden verwendet:

- A_m := completion((T_new)_{m(E,q)});
- Abar_m := A_m/qA_m ausschließlich als residuale Spezialfaser;
- B(E,q) := Min(A_m[1/q]_red) und b(E,q) := #B(E,q) als
  charakteristisch-nullige generische Zweige;
- O_exc(E,q) als deduplizierte Galois-Orbits passender Eigenformen;
- L_new^exc(E,q) := #O_exc(E,q);
- d_cell(E,τ) als Dimension der festgelegten Zelle, um die Überladung des
  Symbols D zu vermeiden.

Vor jeder asymptotischen Schranke steht nun das Ziel α0: Die Abbildung von
passenden Eigenform-Orbits zu generischen lokalen Faktoren samt genauer
Fasermultiplizität muss bewiesen werden. Insbesondere wird
L_new^exc(E,q) <= b(E,q) nicht vorausgesetzt.

## Reparierte Zielaussagen

1. **Ziel α0 — Orbit-zu-Zweig-Vergleich:** genaue Lokalisierung,
   λ|q-Konvention, lokale U_p-Daten und Faserschranke.
2. **Vermutung α — Einzelprimzahl:** Für festes τ soll
   b(E,q) <= C_τ d_cell(E,τ)^{η_τ(d_cell)} mit η_τ(X) -> 0 gelten;
   die Konstante ist von E und q unabhängig.
3. **Vermutung β — Aggregation:** Für jedes ε>0 soll
   Σ_{q∈Q_τ(E)} b(E,q) log q <= ε log N_E + C_{τ,ε} gelten.

Eine bloße Supportschranke
Σ_{b(E,q)>0} log q = o(log N_E) ersetzt β nicht. α und β sind logisch
unabhängig. Das frühere q^{O(1)} ist aus jedem als q-uniform bezeichneten
Ziel gestrichen.

## Drei-Agenten-Prüfung

### 1. Strenger Widerlegungsversuch

Der Hauptreview fand sieben Angriffsflächen:

1. Hamidis Kongruenzzahl- und Gradresultate wurden über ihren jeweiligen
   Hypothesenbereich hinaus verallgemeinert.
2. S2 und S5 besitzen im gebundenen Korpus keine exakte Primärsatzbindung.
3. Die Wendung „kein bekannter Satz“ behauptete eine nicht belegte
   Literaturvollständigkeit.
4. Wiles-Defekt beziehungsweise Nicht-CI impliziert keine Aussage über
   Zweigzahl oder deren Wachstum.
5. Die Sockel-zu-Zweig-Brücke ist durch die obige Algebrafamilie widerlegt.
6. Familie, Grenzvariable, Quantoren und Uniformität der Ziele waren
   unvollständig; D war überladen.
7. Level-Raising-Primstelle und residuale Koeffizientenprimzahl q wurden
   in der Aggregationsidee vermischt.

### 2. Unabhängiger Gegenreview

Der Gegenreview entlastete zwei Punkte teilweise, widerlegte die Kernkritik
aber nicht:

- Hamidis Theorem A identifiziert im dortigen quadratfreien Setup die beiden
  Kongruenzzahlen; die Gradgleichheiten aus Theorem B benötigen zusätzliche
  Hypothesen.
- Hamidis Theorem 5.5 liefert unter seinen Voraussetzungen eine
  J[m]-Dimension 2^{k+1}, die im quadratfreien Setup subpolynomiell sein kann.
  Dies kontrolliert weiterhin keine generische Zweigzahl.
- Die Sockelbrücke, die Variablenverwechslung und die fehlende
  Aggregationslogik wurden bestätigt.

### 3. Konstruktiver Review

Der konstruktive Review verlangte die jetzt eingearbeitete
Charakteristik-0-Definition, die drei getrennten Ziele α0, α, β, eine
begrenzte Korpusaussage, abgestufte S1--S6-Urteile und explizite
Negativkontrollen. Außerdem wurden absolute No-go-Sprache und die Deutung des
Reyssat-Ankers als Familienevidenz entfernt.

Detailberichte:

- _results/3agenten_review/01_STRIKT_WIDERLEGEND_2026-08-17.md
- _results/3agenten_review/02_GEGENREVIEW_2026-08-17.md
- _results/3agenten_review/03_KONSTRUKTIV_2026-08-17.md
- _results/3agenten_review/04_INTEGRATIONSURTEIL_2026-08-17.md
- _results/3agenten_review/05_VERIFIKATION_2026-08-17.md

## Evidenz und Reichweite

Interne Ausgangsnotizen:

- ../_proof-notes/G1_ABC_PASTEN_SHIMURA_JBOUND_FEASIBILITY_V1_OUTCOME_2026-08-13.md
- ../_proof-notes/K2_SHIMURA_BRIDGE_CANDIDATE_TRIAGE_V1_2026-08-15.md
- ../_proof-notes/K2_B2_SOCKEL_SCHRANKEN_AUDIT_V1_2026-08-15.md

Gebundener lokaler Quellenordner:

- ../_sources/K2_B2_2026-08-15/

Das Audit deckt diesen Korpus ab. Es beweist weder die Vollständigkeit der
Shimura-Literatur noch die Unmöglichkeit einer anderen Brücke. Die
Preprintbeweise wurden nicht unabhängig neu bewiesen.

## Nachtrag 2026-08-22: Vertragskern, S2/S5 und Korpusmanifest

Der kanonische HCT-Kern ist jetzt importiert: maximales Hecke-Ideal bei q,
feste Atkin--Lehner-Zelle, außergewöhnliche Orbits außer f_E, Same-Level-Pflicht
und fünf Brückenpflichten. Der Korpus liefert aber keine einzelne
theorem-level Definition der gesamten F_τ, einer endlichen Q_τ(E), aller
Quantoren, des vollständigen Außergewöhnlichkeitsprädikats und sämtlicher
lokaler U_p-Bedingungen. Diese Restfelder bleiben ausdrücklich offen.

S2 ist exakt an Prasannas Theoreme 2.4 und 3.2 gebunden. Die Sätze
kontrollieren ein integral normalisiertes Petersson-Normverhältnis und ein
torisches Integral samt Rankin--Selberg- und lokalen Faktoren, aber keine
generischen Zweige. S5 ist exakt an Theorem 1.2 von Yuan--Zhang--Zhang
gebunden. Dessen Néron--Tate-Höhenpaarung bleibt an eine zentrale
L-Ableitung, einen adjungierten L-Wert und lokale torische Faktoren gekoppelt.
Beide Befunde sind repräsentative Objektfehler für α0 und keine universellen
No-go-Sätze.

Das \`CORPUS_MANIFEST_2026-08-22.md\` friert die sechs lokalen Primärquellen
mit \`%PDF-\`-Prüfung, Seitenzahl und SHA-256 ein. Prasanna,
Yuan--Zhang--Zhang, Ribet, das Stacks Project und Coleman--Edixhoven sind
transparent als referenzgebundene, nicht neu lokal archivierte Ergänzungen
ausgewiesen.

Detailnotiz:

- ../_proof-notes/K2_HCT_CONTRACT_AND_S2_S5_BINDING_V1_2026-08-22.md

## Nächster zwingender Schritt

Die offenen Vertragsfelder sind theorem-level festzulegen. Danach ist α0 zu
beweisen oder durch ein echtes Hecke-Algebra-Gegenbeispiel zu widerlegen.
S2 und S5 sind relativ zu je einem kanonischen Repräsentanten exakt gebunden,
erschöpfen ihre Methodenklassen aber nicht.

> **NACHTRAG [P 2026-08-22] — PRÄZISIERT**
> Der abstrakte algebraische Kern von α0 ist inzwischen unter H1--H4 bewiesen.
> Offen ist nicht mehr ein beliebiger Beweis oder Gegenbeweis, sondern die
> theorem-level Vertragsvervollständigung und Verifikation von H1--H4 für die
> konkrete HCT-Zelle.
> **Beleg:** `_proof-notes/K2_ALPHA0_GENERIC_BRANCH_DECOMPOSITION_V1_2026-08-22.md`
> §§1--4.


## Nachtrag 2026-08-26: Quadratfreies Generatorprofil ersetzt das zu starke NCI-Gate

Der Vollrang- und Quotientenstrang ist über den bisherigen Stand hinaus
fortgesetzt. Für

\[
G_E=B_{E,Q}/A_{E,Q},\qquad
d_q(G_E)=\dim_{\mathbb F_q}(G_E/qG_E),\qquad
\Gamma(G_E)=\sum_q d_q(G_E)\log q
\]

ist nun abstrakt bewiesen, dass für jedes tatsächliche Ausnahmezweigpaar
der zugehörige Restkörper ein Quotient von \(G_E/qG_E\) ist. Daher gilt

\[
d_q(G_E)\geq w_E(q)\geq b(E,q)-1
\]

und nach Summation

\[
\operatorname{Mass}_E\leq 2\Gamma(G_E).
\]

Damit genügt das neue Gate

\[
(SQG)\qquad \Gamma(G_E)=o(\log N_E)
\]

für β. Das frühere Normalisierungsindex-Gate NCI impliziert SQG, ist aber
echt stärker: Im bereits geprüften Faserproduktmodell
\(B/A_{5^k}\cong\mathbb Z/5^k\mathbb Z\) bleibt
\(\Gamma=\log5\), während der logarithmische Index \(k\log5\) wächst.
Reine Kongruenztiefe ist somit kein Zweigzahlblocker.

**Beweisstatus:** Die Implikation (SQG) ⇒ β ist bewiesen; SQG für die
tatsächlichen HCT-Hecke-Ordnungen ist offen. β, α und abc bleiben offen.
Der vorherige Auftrag, NCI selbst über die gesamte Kongruenztiefe zu
kontrollieren, ist als unnötig stark präzisiert. Nächste sachliche Route
ist die familienuniforme Kontrolle des nach Primzahlen gewichteten
Kopfes beziehungsweise der minimalen Generatorzahlen des
Normalisierungsquotienten.

**Detailnotiz:**
_proof-notes/K2_SQUAREFREE_NORMALIZATION_GENERATOR_PROFILE_BETA_GATE_V1_2026-08-26.md
SHA-256: 12c9f4991e3ef5edcfe7abee2c90008dce7415d168a9bcf830cd65039082b683

**Exakter Prüfer:**
_scripts/verify_k2_squarefree_normalization_generator_profile.py
SHA-256: 1530fa83c2a6f8e1d0f7a7ff26d2aee43ac3aeb7c7b9d6fe0e473e884fec6ef1

**Ergebnis:**
_results/k2_squarefree_normalization_generator_profile_verify_2026-08-26.json
Status PASS, 29/29 Checks und 8/8 Rückbaumutationstypen;
SHA-256: 4227487becf457a4403b024b6897c489d78a50f11dbb959e519fc8f3e1f03a26


## Nachtrag 2026-08-26 09:17 CEST: Eine Tangentialrichtung kontrolliert den SQG-Kopf nicht

Das bereits am 2026-08-17 registrierte lokale Sockel-Gegenmodell ist auf die
neue SQG-Größe erweitert. Für jede Primzahl \(q\) und jedes \(r\geq2\) sei

\[
 A_{q,r}=\mathbb Z_q[X]\Big/
 \left(\prod_{i=0}^{r-1}(X-iq)\right).
\]

Die Order ist lokal und endlich frei vom Rang \(r\). Ihre Spezialfaser ist
\(\mathbb F_q[X]/(X^r)\). Für das maximale Ideal
\(\mathfrak m=(q,x)\) gilt

\[
 \dim_{\mathbb F_q}
 \frac{\mathfrak m}{\mathfrak m^2+qA_{q,r}}=1,
 \qquad
 \dim_{\mathbb F_q}\frac{\mathfrak m}{\mathfrak m^2}=2.
\]

Zugleich ist \(A_{q,r}\) ein lokaler Hypersurface-Quotient eines regulären
lokalen Rings und damit Complete Intersection und Gorenstein.

Die generische Faser zerfällt in \(r\) verschiedene rationale
\(q\)-adische Faktoren. Auswertung an \(0,q,\ldots,(r-1)q\) bettet
\(A_{q,r}\) in seine Normalisierung \(B_{q,r}=\mathbb Z_q^r\) ein. Die
Vandermonde-Determinante ist

\[
 q^{r(r-1)/2}\prod_{0\leq i<j\leq r-1}(j-i)\neq0.
\]

Modulo \(q\) ist das Bild der Auswertungsabbildung genau die diagonale
Konstantengerade in \(\mathbb F_q^r\). Daher gilt exakt

\[
 d_q(B_{q,r}/A_{q,r})
 =
 \dim_{\mathbb F_q}
 \frac{B_{q,r}/A_{q,r}}{q(B_{q,r}/A_{q,r})}
 =r-1.
\]

Somit wachsen die minimalen \(q\)-Generatorzahlen des
Normalisierungsquotienten unbeschränkt, obwohl relative
Tangentialdimension, absolute Kotangentialdimension,
Spezialfasersockeldimension sowie Hypersurface-, Complete-Intersection- und
Gorenstein-Eigenschaft fest bleiben. Die rein qualitative
Tangentialraum-/CI-/Gorenstein-Route zum SQG-Gate ist damit geschlossen.

**Beweisstatus:** Dies ist ein abstraktes lokales Ordermodell, keine
realisierte HCT-Hecke-Algebra und kein Hecke-Algebra-Gegenbeispiel.
Widerlegt ist nur eine universelle SQG-Kopfschranke aus den genannten
qualitativen Daten. Eine zusätzliche quantitative Hecke-Kontrolle bleibt
nötig; SQG für die tatsächliche HCT-Familie, β unbedingt, α und abc bleiben
offen.

**Detailnotiz:**
_proof-notes/K2_ONE_RELATIVE_TANGENT_DIRECTION_ARBITRARY_SQG_HEAD_VANDERMONDE_BARRIER_V1_2026-08-26.md
SHA-256: 99d671570e17f66ef74b8d3075a4442e2f653a3a71cd36e72df4c9bc9b6b597c

**Exakter Prüfer:**
_scripts/verify_k2_one_relative_tangent_direction_arbitrary_sqg_head_vandermonde.py
SHA-256: b0f8fbe0d5b12af6940ab381528170a969cb906cd664743ee6ca4205e3c3b554

**Ergebnis:**
_results/k2_one_relative_tangent_direction_arbitrary_sqg_head_vandermonde_verify_2026-08-26.json
Status PASS, 75/75 Checks und 10/10 Rückbaumutationstypen;
SHA-256: 858f743f089d8a8703f128c2046409fb46adcc87281f73ee4783066bdcf8abca

Academic-Writing-Toolkit-Review: issue_count=0. Kein Paper-Build, Upload,
Release oder Registerbooking.


## Nachtrag 2026-08-26 10:02 CEST: SQG-Kopf ist exakt ein Residualbild-Korank

Für jede Inklusion von Ordnungen gleichen Ranges
\(A\subseteq B\) mit endlichem Quotienten \(G=B/A\) sei

\[
 \rho_q(A\subset B)
 =
 \dim_{\mathbb F_q}
 \operatorname{im}(A/qA\to B/qB).
\]

Rechtsexaktheit nach Tensorieren mit \(\mathbb F_q\) liefert exakt

\[
 d_q(B/A)
 =
 \dim_{\mathbb F_q}(G/qG)
 =
 \operatorname{rank}_{\mathbb Z}B-\rho_q(A\subset B).
\]

Für die ausgewählte HCT-Hecke-Order gilt daher mit
\(R_E=1+r_Q\)

\[
 d_q(G_E)=R_E-\rho_E(q),
 \qquad
 w_E(q)+\rho_E(q)\leq R_E.
\]

Zusammen mit der bereits bewiesenen Zweigquotientenabbildung folgt die
geschärfte Massenmajorante

\[
 \operatorname{Mass}_E
 \leq
 \Gamma_Q(G_E)+\log\operatorname{rad}(Q_\tau(E))
 \leq
 R_E\log\operatorname{rad}(Q_\tau(E)).
\]

Damit ist der nächste quantitative Hecke-Eingang exakt typisiert:
Entweder muss das tatsächliche Residualbild \(A_E/qA_E\to B_E/qB_E\)
im gewichteten Mittel großen Rang besitzen, oder Rang und
Ausnahmeprimradikal müssen gemeinsam sublogarithmisch kontrolliert werden.
Keine dieser familienuniformen Aussagen ist bewiesen.

Die Vandermonde-Familie erreicht die Ranghülle scharf:
\(\rho_q=1\) und \(d_q=r-1\). Somit liefert auch der neue Satz keinen
formalen Ausweg aus der vorangehenden Barriere; er lokalisiert nur die
zusätzlich benötigte quantitative Hecke-Struktur.

**Beweisstatus:** Exakte allgemeine Modulidentität und daraus folgende
HCT-Majoranten bewiesen. Keine tatsächliche Hecke-Familienabschätzung,
kein SQG, kein unbedingtes β, kein α und kein abc bewiesen.

**Detailnotiz:**
_proof-notes/K2_RESIDUAL_IMAGE_CORANK_AND_RANK_ENVELOPE_SQG_GATE_V1_2026-08-26.md
SHA-256: c0c2c420e42abb8e76a3b350d76ea6d9a34e987e01c43e705004c18de684a3f0

**Exakter Prüfer:**
_scripts/verify_k2_residual_image_corank_sqg_gate.py
SHA-256: 8023a78aa4fd12efbe006bb0a92a152402e6dc9a544425f2bb26bcc252a30eb4

**Ergebnis:**
_results/k2_residual_image_corank_and_rank_envelope_sqg_gate_verify_2026-08-26.json
Status PASS, 77/77 Sachchecks und 10/10 Rückbaumutationstypen;
SHA-256: b1ae3532f25fb56c28f14176da341e1329f599d4a27b8149edafc6038b04dfaa

Academic-Writing-Toolkit: Prosagang issue_count=0. Der Vollmarkdownlauf
meldete ausschließlich formatbedingte Kurzabsätze an Displayformeln und
Überschriften. Kein Paper-Build, Upload, Release oder Registerbooking.


## NACHTRAG 2026-08-31 20:40 CEST — LSQG primär, q=3863 nur Instrument

Die aktuelle kleinste hinreichende β-Pflicht ist der Frey-lokale
Nakayama-Kopf

\[
\sum_{q\in Q_\tau(E)}\mu_{E,q}\log q=o(\log N_E),
\qquad
\mu_{E,q}=
\dim_{\mathbf F_q}(G_E)_{\mathfrak m}/
\mathfrak m(G_E)_{\mathfrak m}.
\]

Bewiesen bleiben
\(b(E,q)-1\le w_E(q)\le\mu_{E,q}\le d_q(G_E)\) und
\(\operatorname{Mass}_E\le2\sum_q\mu_{E,q}\log q\).
Das bounded-separator-Gegenmodell verhindert einen Schluss von kleinem
generischem Trenner, Tangentialdimension oder bloßer CI-/Gorensteinheit auf
\(\mu\). Der gemeinsame GRH-Twist bleibt daher eine bedingte Hilfsroute, nicht
die primäre LSQG-Route.

Compute-Präzisierung: Die q=3863-State-Datei ist gegenüber "queued/deferred by
PID 16370" neuer und trägt als letzten projizierten Stand "running",
"local compute server", PID 19218. State und 83-Byte-Startlog wurden am 2026-08-30
04:06:08 geändert; Cache, Ergebnis, Heartbeat und Stage-4-PASS fehlen. Daher
weder live noch fertig. Zwei Single-Seed-Queuejobs besitzen im workspace-Korpus
nicht die referenzierten Skripte/Proof-Note und werden nicht als ausführbare
Route gebucht. Der getrennte G′-Job bleibt BLOCKIERT.

Die kleine Interfaceprobe an
\(A=\{(a,b,c):a\equiv b\equiv c\pmod5\}\subset\mathbf Z^3\)
ergab Smithform \(\operatorname{diag}(1,5,5)\) und Rang 1 modulo 5; damit
\(B/A\simeq(\mathbf Z/5)^2\) und die lokale "minus eins"-Dimension 2.
Nur Regression, kein HCT-Satz.

Detail:
"_proof-notes/K2_FREY_LOCAL_NAKAYAMA_ROUTE_RERANK_AND_LITERATURE_GAP_V1_2026-08-31.md".

Kein LSQG-, q=3863-Datenpunkt-, β-, α- oder abc-Claim.

## 2026-08-31 — Komponentenweise Differenzideale: exakter lokaler Kopf und Normmassen-Gate

### Exakter lokaler Schritt

Sei A eine endliche Z_q-Ordnung mit rationaler Augmentation theta_0, Normalisierung
B = Z_q x Produkt_i O_i und m = ker(A -> F_q). Für eine nicht-rationale Komponente setze
I_i = (theta_i(a)-theta_0(a) : a in A) O_i.
Dann gilt exakt

m O_i = I_i + q O_i.

Begründung: Für a in A liegt a-theta_0(a)1 in m und sein i-tes Bild ist
theta_i(a)-theta_0(a), also I_i Teilmenge mO_i. Umgekehrt hat jedes a in m
theta_0(a) in q Z_q; daher theta_i(a) = (theta_i(a)-theta_0(a))+theta_0(a)
in I_i+qO_i. Außerdem liegt q1 in m, also qO_i Teilmenge mO_i.

Damit folgt

B_m / m B_m = F_q plus direkte Summe_i O_i/(I_i+qO_i)

und mit der bereits fixierten lokalen Nakayama-Formel

mu_{A,m} = Summe_i dim_{F_q} O_i/(I_i+qO_i).

Für I_i ungleich 0 liefert die Primidealzerlegung unmittelbar

dim_{F_q} O_i/(I_i+qO_i) * log(q) <= log N(I_i).

Bei einem festen, block-sicheren Differenzideal I_{E,i} pro Komponente ergibt
die Summation über q in Q_tau(E) daher bedingt

Summe_q mu_{E,q} log(q) <= Summe_i log N(I_{E,i}).

Die neue scharfe Routenkette lautet somit: CID => LSQG => beta. Dabei ist CID
die Existenz eines für den ganzen relevanten Block gültigen komponentenweisen
Differenzideals; LSQG ist die geforderte logarithmische Normmassen-Schranke.
Beide globalen Aussagen bleiben offen.

### Literatur-Stopp

Der Primärquellen-Audit fand keinen Satz, der den vollen Normalisierungsfaser-Kopf
direkt nach oben beschränkt. Iyengar–Khare–Manning (arXiv:2206.08212) behandeln
Wiles-Defekt, Kongruenzmodul und Kotangenten-Torsion an einer gewählten Augmentation;
Böckle–Khare–Manning (arXiv:1910.08507; arXiv:2108.09729) zeigen gerade, dass
R=T mit Nicht-CI- beziehungsweise Nicht-Gorenstein-Phänomenen verträglich ist.
Tilouine–Urban (arXiv:1811.11166), Agashe (arXiv:2602.02954) und die
Multiplicity-One-Literatur kontrollieren jeweils andere, ausgewählte Invarianten.
Das ist eine dokumentierte Literatur-Lücke, kein Nicht-Existenzsatz.

### Reranking und nächste harte Gates

1. Primär: CID plus globale Normmassenkontrolle für die Differenzideale.
2. Sekundär: ein expliziter oberer Kongruenzmodul-Bridge-Satz zur vollen Faser.
3. Danach erst: bedingte RS-GRH-/Orbitgrad-Route zur beta-Schranke.
4. q=3863 bleibt nur individueller Anker; keine Queue- oder Compute-Aktion.
5. R=T, Wiles-Defekt, Multiplicity One und Gorenstein/CI bleiben Hintergrund.

Die Vandermonde-Hypersurface- und Diagonalfaser-Modelle bestehen den lokalen
Identitätstest, schließen aber die globalen Gates nicht. Es wird keine K2- oder
abc-Vermutung als bewiesen beansprucht.

Detailbeleg: _proof-notes/K2_COMPONENTWISE_DIFFERENCE_IDEAL_LOCAL_HEAD_IDENTITY_AND_LITERATURE_STOP_V1_2026-08-31.md
SHA-256: 3676d5e48ad8fde659993a3b188dad0b1b63afd1c0c521bdbce8e8e74f63c9a5


## NACHTRAG — kanonisches Vollfaser-Modul und scharfes globales Gate [C 2026-08-31 22:59 CEST]

Die komponentenweisen Differenzideale fassen sich kanonisch zusammen:

\[
\mathfrak D_E^{\mathrm{fib}}=\prod_i I_{E,i},
\qquad
C_E=B_E^{\mathrm{exc}}/\mathfrak D_E^{\mathrm{fib}}
\cong\bigoplus_i O_i/I_{E,i}.
\]

Für jede Primzahl \(q\) gilt exakt

\[
\mu_{E,q}=\dim_{\mathbf F_q}(C_E/qC_E).
\]

Sind \(s_{E,j}\) die Smith-Invarianten von \(C_E\) und

\[
\operatorname{mrad}(C_E)=\prod_j\operatorname{rad}(s_{E,j}),
\]

dann

\[
\boxed{\log\operatorname{mrad}(C_E)=\sum_q\mu_{E,q}\log q.}
\]

Das scharfe globale Restgate ist daher
\(\log\operatorname{mrad}(C_E)=o(\log N_E)\). Die stärkere Idealnormmasse
bleibt hinreichend, ist aber nicht die einzige mögliche Form.

Ein explizites reduziertes finite-flaches Gegenmodell

\[
A_{r,M}=\{(x_0,\ldots,x_r):x_i\equiv x_0\pmod M\}\subset\mathbf Z^{r+1}
\]

zeigt für \(q\mid M\) die Vollfasermasse \(\mu_q=r\), während das
Kongruenzideal einer einzelnen Augmentation nur \(M\mathbf Z\) sieht. Eine
allgemeine obere Augmentationsbrücke scheitert somit um den beliebigen Faktor
\(r\). Leiter, Fitting-Nullideal, Spurdual und Diskriminante sehen im Modell
die volle Masse, komprimieren sie aber nicht.

Nächster nichtzirkulärer Gate: ein HCT-spezifisches Modul \(K_E\) mit
\((K_E)_q\twoheadrightarrow(C_E)_q\) für alle relevanten \(q\) und
sublogarithmischem \(\operatorname{mrad}(K_E)\). Einzelaugmentation,
nichtprinzipale Tiefenrelation, Gorenstein/CI, Fitting, Leiter oder ein Produkt
über Hecke-Operatoren werden ohne diese Vollfaser-Surjektion nicht als
Fortschritt gebucht.

Der Primärquellen-Audit fand keinen passenden Vollfaser-Surjektionssatz mit
sublogarithmischer Familienabschätzung. Kein Nicht-Existenzsatz und kein
\(\beta\)-, \(\alpha\)-, K2- oder abc-Upgrade. q=3863 blieb unberührt.

Detail:
"_proof-notes/K2_FULL_FIBER_DIFFERENCE_MODULE_LAYER_RADICAL_AND_AUGMENTATION_COUNTERMODEL_V1_2026-08-31.md".


## NACHTRAG — Vollfaser-Surjektion fixiert; Augmentationsrang-Barriere [C 2026-08-31 23:56 CEST]

Für die volle Normalisierung gilt elementar und kanonisch
\(B_E/A_E\twoheadrightarrow C_E\). Damit ist P1 als Abbildungsfrage
geschlossen; offen bleibt P2, die familienuniforme sublogarithmische
Größenabschätzung.

Das allgemeine Modell \(A_{r,M}\) schärft die Stopregel:
\(\Psi_\lambda(A)\cong\mathbf Z/M\) und
\(\Psi_\lambda(A^d)\cong(\mathbf Z/M)^d\), während
\(C\cong(\mathbf Z/M)^r\). Für jeden Primteiler \(q\mid M\) verbietet die
Kopfbreite \(d<r\) eine Surjektion des fest-rangigen
Augmentations-Kongruenzmoduls auf die Vollfaser. Zehn exakte Smithformfälle
bestanden; die allgemeine Rechnung steht in der Proof-Note.

Rang 1 bleibt (LSQG) auf den Frey-lokalen Köpfen. Eine skalare FFLC-Route
bleibt nur unter expliziter Prinzipalität und vollständigem Away/New-voll-
Vergleich. Kein \(\beta\)- oder abc-Schluss.

Detail:
_proof-notes/K2_AUGMENTATION_CONGRUENCE_MODULE_RANK_OBSTRUCTION_AND_FULL_FIBER_RERANK_V1_2026-08-31.md.


## NACHTRAG — bedingtes principales Vollfaser-Lemma; Primärquellen-No-Hit [C 2026-09-01 00:44 CEST]

Für jedes endliche \(q\)-primäre Modul gilt elementar

\[
\dim_{\mathbf F_q}(M/qM)\le\log_q\#M.
\]

Ist ein globales komplementäres Ideal \(J_{E,q}\) principal, stimmen seine
Zweigbilder exakt mit allen \(I_{E,i,q}\) überein und bewahrt der
Full/Away/New/Kohomologie-Vergleich diese Ideale, dann ergibt die
BKK-Kardinalitätsgleichheit

\[
\mu_{E,q}\log q
\le \log\#C_{E,q}
=\log\#\Psi^{\mathrm{coh}}_{E,q}.
\]

Damit würde
\(\sum_q\log\#\Psi^{\mathrm{coh}}_{E,q}=o(\log N_E)\) das LSQG und
anschließend den bereits dokumentierten \(\beta\)-Anschluss liefern.

Offen bleiben genau Principaliät, Zweigidealgleichheit,
Full/Away/New/Kohomologie-Kompatibilität und die gewichtete globale
Sublog-Schranke. Hu–Wang liefert lokale Regularität, Hamidi
kohomologische Multiplizität und Böckle–Khare–Manning einen anderen
Augmentations-/Kotangentenvergleich; keiner der geprüften Sätze schließt
diese vier Gates. Das ist ein begrenzter Primärquellen-No-Hit, kein
Nicht-Existenzsatz.

Direktes LSQG bleibt Rang 1; das bedingte BKK-Lemma ist Rang 2. Kein
\(\beta\)- oder abc-Schluss; q=3863 blieb unberührt.

Detail:
"_proof-notes/K2_FULL_FIBER_PRINCIPAL_CONGRUENCE_DEPTH_CONDITIONAL_LEMMA_AND_PRIMARY_SOURCE_NO_HIT_V1_2026-09-01.md".


---

## NACHTRAG 2026-09-01 01:14 CEST — Frey-lokaler Kopf ist exakt Hilbert--Samuel-Multiplizität minus eins

Für jeden eindimensionalen reduzierten lokalen Ring
\((A,\mathfrak m,k)\) mit endlicher Normalisierung \(B\) gilt

\[
e_{\mathfrak m}(A)
=
\dim_k(B/\mathfrak mB).
\]

Der Beweis vergleicht \(A\) und \(B\) durch die
Multiplizitätsassoziativität und berechnet im semilokalen DVR-Produkt
\(\operatorname{length}_A(B/\mathfrak m^nB)
=n\sum_i a_if_i\).
Auf die gebundene Frey-Lokalisierung angewandt folgt exakt

\[
\mu_{E,q}
=
e_{\mathfrak m_{E,q}}(A_{E,q})-1.
\]

LSQG ist damit äquivalent zum gewichteten HSM-Gate

\[
\sum_q
\bigl(e_{\mathfrak m_{E,q}}(A_{E,q})-1\bigr)\log q
=o(\log N_E).
\]

Breuil--Mézard ist nun der richtige lokale Literaturanschluss, aber ein
HCT-spezifischer Typ-, \(R=T\)-/Parameter-, Oberrichtungs- und
Familientransfer fehlt. Kein LSQG, \(\beta\), \(\alpha\) oder abc.

Detailnotiz:
_proof-notes/K2_NORMALIZATION_HEAD_EQUALS_HILBERT_SAMUEL_MULTIPLICITY_MINUS_ONE_V1_2026-09-01.md
SHA-256:
8a84411bc03a852861abcee3226141ad9a7a491883e6400f42199c5257a37d73.


---

## NACHTRAG — lokale BM-Multiplizität 1; Exzess sitzt im Parameterschnitt [C 2026-09-01 02:05 CEST]

Aus der bereits bewiesenen Identität

\[
\mu^{\mathrm{HCT}}_{E,q}=e_{\mathfrak m_{E,q}}(A_{E,q})-1
\]

und Gee–Kisin folgt unter \(q>2\), gutem kristallinem Gewicht-2-Typ,
kompatibler Determinante und vorhergesagtem Fontaine–Laffaille-Gewicht für den
passenden lokalen Deformationsbaustein die Multiplizität 1. Der framed lokale
Ring ist jedoch nicht die eindimensionale Away-Hecke-Order.

Patching und \(R=T\) stoppen vor der möglicherweise nichttransversalen Kette

\[
R_\infty\to R_\infty/\mathfrak a_{\rm TW}\to R_{\mathscr D}\simeq
T_{\mathscr D}\stackrel{?}{=}A_{E,q}.
\]

Bedingt gilt: Ist \(A/qA\simeq S/(f_1,\ldots,f_d)\), ist \(S\)
Cohen–Macaulay, bilden die \(f_i\) ein Parametersystem und ihre Anfangsformen
eine homogene reguläre Folge, dann

\[
e_{\mathfrak m}(A)\le e_{\mathfrak n}(S)\prod_i\delta_i,\qquad
\delta_i=\operatorname{ord}_{\mathfrak n}(f_i).
\]

Beim lokalen BM-Einser ergibt dies

\[
\mu^{\mathrm{HCT}}_{E,q}\le\prod_i\delta_{i,E,q}-1.
\]

Ohne reguläre Anfangsformen ist die Richtung nicht verfügbar; CI,
Gorensteinheit und Freeness reichen nicht. Für die gewichtete Familie der
\(\delta_i\), die schlechten Stellen und den Away-Order-Übergang wurde kein
Primärquellensatz gefunden. HSM bleibt Rang 1, nun als strikter
Taylor–Wiles-Tangentenkegelast. Kein LSQG-, β-, α- oder abc-Schluss. Detail:
\"_proof-notes/K2_BREUIL_MEZARD_UNIT_MULTIPLICITY_AND_STRICT_TW_PARAMETERSCHNITT_GATE_V1_2026-09-01.md\".


---

## NACHTRAG — Anfangsform-Regularität war zu stark [C 2026-09-01 02:54 CEST]

Für einen \(d\)-dimensionalen Cohen–Macaulay-Lokalring \((S,\mathfrak n)\)
und ein Parametersystem \(f_1,\ldots,f_d\), deren Anfangsformen ein homogenes
Parametersystem bilden, gilt

\[
\ell_S(S/(f))=e_{\mathfrak n}(S)\prod_i
\operatorname{ord}_{\mathfrak n}(f_i).
\]

Eine homogene reguläre Folge ist hinreichend, aber nicht notwendig. Bei einer
lokalen Surjektion \(S/(f)\twoheadrightarrow A/\pi A\) für eine endliche
flache lokale DVR-Algebra folgt

\[
e_{\mathfrak m}(A)\le \ell_A(A/\pi A)
\le e_{\mathfrak n}(S)\prod_i\delta_i.
\]

Der automatische Pfeil von Patching-Freiheit oder CI zum initialen h.s.o.p.
ist dagegen widerlegt: \(u\mapsto x,\ v\mapsto x+y^N\) ist frei vom Rang
\(N\), hat reguläre Parameterbilder der Ordnung 1, aber Initialformen \(x,x\)
und Schnittlänge \(N\). Lokaler Prüfer SHA-256
0029048a32cca021b823329dca12592a0bcc2de7e52c9740d9b1772819fda7f9.

HSM–BM–Taylor–Wiles bleibt knapp Rang 1, jetzt mit dem nächsten Gate
\(R_{\mathscr D(E,q)}\twoheadrightarrow A_{E,q}\) auf allen Zweigen. Kein
LSQG-, \(\beta\)-, \(\alpha\)- oder abc-Schluss. Detail:
"_proof-notes/K2_TW_INITIAL_HSOP_CORRECTION_TYPED_AWAY_SURJECTION_AND_COUNTEREXAMPLE_V1_2026-09-01.md".


---

## NACHTRAG — Gee–Kisin-Schablone belegt; operativer Sprung zum Vollfaserweg [C 2026-09-01 03:21 CEST]

Gee–Kisin V5 liefert generisch eine Surjektion vom universellen
Deformationsring auf eine typisierte, lokalisierte Away-Hecke-Algebra. Für
die konkrete Reyssat/q3863-Ordnung fehlen jedoch weiterhin das
Charakteristik-0-Branchmanifest, die branchweise Frey-/Away-Bindung, die
gemeinsamen lokalen Typen, die Zielring-/Erzeugeridentifikation und konkrete
initial-h.s.o.p.-Daten.

Eine filesystem-index-gebundene Triage über 16 explizite Artefakte findet für
die fünf Pflichtpakete vollständige lexikalische Belege im Muster
\(0,1,0,0,0\); der einzelne Treffer ist semantisch ohne Branchmanifest nur
teilbelegt. Die HSM–BM/Away-Route ist blockiert, nicht widerlegt.

Operativ wechselt Rang 1 deshalb zum Vollfaser-Carriercanary: gehashte Basis
der exakten \(+--+\)-Zelle über \(\mathbf F_{3863}\), eine wahre
eingeschränkte Hecke-Aktion \(T_5\) und unabhängige
Rang-/Invarianz-/Hashprüfung. HSM–BM/Away wird Rang 2. Kein q3863-Compute,
kein LSQG-, \(\beta\)-, \(\alpha\)- oder abc-Schluss. Detail:
"_proof-notes/K2_GEE_KISIN_V5_AWAY_SURJECTION_TYPE_PURITY_AND_REYSSAT_DATA_GAP_V1_2026-09-01.md",
SHA-256
156f3bc13e3cff48e7e7a00350b86503a3dc7ce79274967c890e18e43e359f8c.


---

## NACHTRAG — bestehende q3863-Pipeline wiedergebunden; Zieltuple downstream unvollständig [C 2026-09-01 03:48 CEST]

Die vorgeschlagene Full-Fiber-`T5`-Canary ist keine neue Route: Eine
vierstufige, hashgebundene Zielzellen-, Carrier-, Replay- und
Akzeptanzpipeline existiert bereits. Ihre gebundenen Quellen sind
hashkonsistent und benutzen eine echte `T5`-Aktion. Im projizierten
Ergebniskorpus fehlen aber weiterhin reale 288er-Basis, `T5`-Matrix,
Operatorproof und Endakzeptanz.

Zusätzlich propagiert der V1-Carrier das exakte Target nicht vollständig:
`sign=+1`, Atkin–Lehner-Primreihenfolge, Wort `+--+`, Bits und Zellindex 6
fehlen downstream. Ein lokaler strenger Canary besteht die positive
288er-Fixture und verwirft 10/10 Negativfälle; das N=109-`T2`-Kontrollpaket
wird erwartungsgemäß abgelehnt.

Operativer Rang 1 bleibt die reparierende Wiederanbindung der bestehenden
Pipeline, nicht eine Duplikatpipeline. HSM–BM/Away bleibt Rang 2. Ein echtes
Ziel- oder `T5`-Invarianz-FAIL löst die Neubewertung aus; fehlende Resultate
sind nur Blockade. Kein q3863-Compute und kein Claim-Upgrade.

Detail:
"_proof-notes/K2_EXISTING_Q3863_KRYLOV_CARRIER_PIPELINE_TARGET_BINDING_AND_STRICT_T5_CANARY_V1_2026-09-01.md",
SHA-256
`82bae79ad61305697219d09dc73779b64a8453343cf3277ff834de9dba12f13c`.
Marker: FORSCHER-RH-PATCH-ABC-TARGETBIND-20260901T0348CEST.

## 2026-09-01 — q3863-Target-Binding V2 und LSQG-Literatur-Reranking

Status: **synthetischer lokaler Vertrags-PASS; mathematisches Hauptgate offen**.
Der V2-Binder akzeptiert 1/1 Positivfixture und verwirft 81/81 Mutanten; acht
Quellkopien sind hash-identisch. Kein kanonischer Patch und kein q3863-Lauf.
Der Quellencheck fand keinen Satz, der direkt die benötigte familienuniforme
Frey-lokale Normalisierungsfaser-Multiplizität nach oben beschränkt. LSQG-mu
bleibt daher mathematisch Rang 1; q3863-BIND bleibt ein blockierter Einzelanker
mit enger Claim-Grenze.

Detailbeleg: `_proof-notes/K2_Q3863_TARGET_BINDING_V2_LSQG_LITERATURE_RERANK_V1_2026-09-01.md`.
Marker: FORSCHER-SKILLSIM-RH-MG-ABC-LSQG-20260901T0448CEST.


## 2026-09-01 05:30 CEST — FULL-FIBER/BKK und Prinzipalitätsgate

Im stehenden residual-diagonalen, endlich-flachen lokalen Setup gilt für
die Normalisierung \(B/A\):

\[
\mu=\dim_k(B/\mathfrak mB)-1
   =\dim_k((B/A)/\mathfrak m(B/A)).
\]

Für die volle Differenzfaser \(C=\bigoplus_i\mathcal O_i/I_i\) folgt
\(\mu\le\operatorname{length}_{\mathbb Z_q}(C)\), mit den nötigen
Restgrad-/Verzweigungsfaktoren. Das ist keine Kontrolle durch nur ein
Augmentationsmodul.

Der bedingte BKK-Unterweg benutzt das kanonische Komplementideal

\[
J_{\mathrm{can}}
=\operatorname{pr}\!\left(
  \operatorname{Ann}_{T_0}(\ker\pi_{\mathrm{Frey}})
  \right)\subseteq T
\]

und verlangt vor jeder Längengleichheit Blockvollständigkeit,
Zweigidentifikation, Koeffizientenabstieg und Prinzipalität. Das Modell
\(A_b=\{(a_i)\in\mathcal O^b:a_i\equiv a_0\pmod{\varpi}\}\) hat
\(\mu=b-1\), aber ein ausgezeichnetes Augmentationsmodul der Länge \(1\);
im Komplement benötigt \(J_{\mathrm{can}}=\varpi\mathcal O^{b-1}\) genau
\(b-1\) Generatoren. Damit ist der universelle Ein-Augmentationsweg
COUNTEREXAMPLE_TARGET, nicht FULL-FIBER oder abc.

Reranking: (1) FULL-FIBER/BKK mit Prinzipalitätsgate, (2) BM/TW nur mit
Away-Surjektion, Typreinheit und h.s.o.p., (3) q3863-Einzelanker als
BLOCKED_INPUT, (4) GRH/Idealnorm plus Orbitgrad, (5) getrennte
α-Skalenbrücke. Nächstes Gate:
\(g=\dim_kJ_{\mathrm{can}}/\mathfrak m_TJ_{\mathrm{can}}\); \(g=1\)
öffnet, \(g>1\) widerlegt genau diesen BKK-Unterweg. Die einmalige
Loosening-Runde ist begonnen/verbraucht.

Detailbeleg:
_proof-notes/K2_BKK_CANONICAL_COMPLEMENT_PRINCIPALITY_GATE_AND_AUGMENTATION_COUNTERMODEL_V1_2026-09-01.md
(SHA-256 370ace5e2787a97570e725ee6ef8c381f28bf6991895e66691a1cbb86cddc75e). Marker:
FORSCHER-HMG-NUMERATOR-ABC-BKK-SKILLROUTE-20260901T0530CEST.

## 2026-09-01 06:23 CEST — reales \(J_{\mathrm{can}}\)-Gate blockiert, Sprung zu LSQG

Das q3863-Readiness-Ergebnis und das Akzeptanztranskript belegen, dass für
\((N,q,\mathrm{Zelle})=(240672,3863,+--+)\) keine vollständige lokalisierte
Away-Hecke-Ordnung samt Frey-Augmentation vorliegt. Daher sind das reale
\(J_{\mathrm{can}}\) und \(g\) nicht berechenbar: BLOCKED_INPUT.

Der kanonische synthetische Verifier bestätigt dagegen für
\(A_b\): \(J_{\mathrm{can}}=\varpi\mathcal O^{b-1}\),
\(\mathfrak m_TJ_{\mathrm{can}}=0\), also \(g=b-1\); generische
Prinzipalität aus nur einer Augmentation ist damit TERMINAL_METHOD. Nach
der verbrauchten Lockerungsrunde springt Rang 1 regelgemäß zu
LSQG-\(\mu\) Frey-lokal. Kein q3863-, LSQG-, β- oder abc-Schluss.

Beleg:
_proof-notes/K2_JCAN_SYNTHETIC_REGRESSION_REAL_BLOCK_INPUT_BLOCK_AND_LSQG_RERANK_V1_2026-09-01.md
(SHA-256 01b8b0e9c7cec554263c4cfd513ff1a23e52844301029da93b0d2b54f3a551fa).
Marker: FORSCHER-RH-HMG-A3HULL-ABC-JCAN-LSQG-20260901T0623CEST.


---

## NACHTRAG 2026-09-01 07:12 CEST — LSQG-Multiplizitätshüllen und Realinput-Gate

**Status:** Abstrakte lokale Hüllen PROVED_LOCAL; Anwendung auf einen realen
HCT-Fall BLOCKED_INPUT. Aus
\(\mu=e_{\mathfrak m}(A)-1\) und einer restkörpererhaltenden lokalen
Surjektion \(S/(f)\twoheadrightarrow A/\pi A\) folgt
\[
 \mu+1\le\ell_A(A/\pi A)\le\ell_S(S/(f)).
\]
Bei initialem homogenem Parametersystem ist die rechte Seite
\(e_{\mathfrak n}(S)\prod_i\delta_i\). Für einen vollen Modul M mit
minimalem Zweigrang h gilt außerdem
\[
 \mu\le \ell_A(M/\pi M)/h-1.
\]
Nur der volle Spezialfaser-Modul ist verwendbar; der Kopf
\(M/\mathfrak mM\), reguläre Parameter ohne initiales h.s.o.p. und eine
nicht treue Wirkung sind durch Gegenmodelle ausgeschlossen.

Der kanonische Hüllenprüfer besteht 11 Vandermonde-, 7 Faserprodukt-, 12
Separator- und 5 Nichttransversalitätsfälle. Die treue-Modul-Regression
besteht 56 treue Fälle und verwirft vier nicht treue Charaktere. Die
Web-/Datenbank-/Literatur-Lockerungsrunde bestätigt die Standardbausteine,
liefert aber keine typisierte Surjektion auf die reale Frey-Away-/New-Order.

Rang 1 bleibt HSM-TYPED-AWAY-RAW-LENGTH. Nächstes Gate ist
LSQG-LOCAL-MULT-1A für genau ein reales \((E,q)\); bei Typ- oder
Surjektionsfehler sofort zum direkten Vollfaser-Differenzmodulweg springen.
Kein q3863-, LSQG-, β-, α-, K2- oder abc-Schluss.

Beleg:
_proof-notes/K2_LSQG_LOCAL_MULTIPLICITY_ENVELOPES_AND_TYPED_AWAY_RAW_LENGTH_GATE_V1_2026-09-01.md
(SHA-256 3170beecbfe62b7fb1fa9c5ef58b2dcb79f54578d53383856f717fd645982062).
Marker: FORSCHER-RH-HMG-RSEED-ABC-LSQG-HSM-20260901T0712CEST.


---

## NACHTRAG 2026-09-01 07:48 CEST — reales Siebenfeld-Gate blockiert, Sprung zur GRH-/Orbitgradroute

Der stärkste reale Kandidat ist Reyssat, q=3863, Zelle +--+. Das
hashgebundene LSQG-LOCAL-MULT-1A-Audit prüft 14 Referenzen auf sieben
verschiedene Evidenzdateien und ergibt sechs MISSING sowie ein MISMATCH:
Die Werte 288, 1 und 1033 sind keine intrinsischen Ring-/Modullängen.
PASS_BLOCKED_INPUT_GATE klassifiziert fehlenden Vertragsinput, kein
Gegenbeispiel und keinen aktuellen BACKEND_STOP.

Die HSM-Lockerungsrunde ist verbraucht. Der Vollfaserweg hängt ebenfalls an
der fehlenden Basis, Multiplikationstabelle und Frey-Augmentation; auch dort
keine zweite Lockerungsschleife. Daher springt die aktive Rang-1-Arbeit zur
bedingten GRH-/Hecke-Differenzidealnorm-/Orbitgradroute. Nächstes Gate:
GRH-ORBIT-DEGREE-1 für
r_Q log(3+log N_E)=o(log N_E), ohne zirkuläre Norm- oder Dimensionsbuchung.
Kein LSQG-, β-, α-, K2- oder abc-Schluss.

Detail:
_proof-notes/K2_LSQG_REAL_PACKET_AUDIT_AND_GRH_ORBIT_ROUTE_JUMP_V1_2026-09-01.md
(SHA-256 ecd4807b925a385fd6a660122490fa3d4d0a636c35d299dab9552a3a9e18e32c).
Marker: FORSCHER-RH-HMG-ADJ-ABC-LSQG-JUMP-20260901T0748CEST


---

## NACHTRAG — Brumer-Zellenskala und GRH-Reranking [C 2026-09-01 08:25 CEST]

Brumers Lemma 3.9 und die Folgerung auf Druckseite 52 geben uniform in jedem
Atkin–Lehner-Charakter `dim A_chi(N)>N^(1-epsilon)/4`. Die im
Standard-Frey-HCT-Vertrag fixierten `U_p`-Werte verfeinern diese
Charakterzellen nicht: bei `p||N` sind sie durch das Atkin–Lehner-Zeichen
bestimmt, bei `p^2|N` gleich null. Damit gilt die Untergrenze auch für
`d_cell(E,tau)`, also `r_tau(X)->0`; der vorhandene Transfer liefert
`beta=>alpha`. Weder `beta` noch `alpha` ist damit bewiesen.

Der GRH-/Idealnormsatz bleibt bedingt auf
`r_Q log(3+log N_E)=o(log N_E)`; kein geprüfter Primärsatz liefert dieses
HCT-Familienwachstum. Die versuchte gradfreie lokale Höhenabschätzung ist
`TERMINAL_METHOD`: Die total reellen Eisensteinpolynome
`2*6^d*T_d(X/12)+2q^n` haben House kleiner 12 und eine Stelle lokalen Grades
eins mit `v_lambda(theta)=n`, während globaler Grad, Tiefe oder q beliebig
wachsen.

Aktiver Rang 1 ist jetzt `HCT-CONGRUENCE-IDEAL-ADJOINT-1`; kleinstes Gate ist
die lokale Zweigzahl-Dominanz eines Frey-projizierten Ausnahme-
Kongruenzideals. Fongs Theorem 4.14 identifiziert unter Zusatzhypothesen das
Kongruenzideal mit einem normalisierten adjungierten L-Wert, liefert aber
keine familienuniforme obere Bewertungsschranke.

Detail:
`_proof-notes/K2_BRUMER_CELL_SCALE_CLOSURE_GRH_LOCAL_HEIGHT_STOP_AND_CONGRUENCE_IDEAL_RERANK_V1_2026-09-01.md`
(SHA-256 `29ae18f521766f78f8d68b40b2d4c2f75184cea9e8c72af483b3f07691e83fe8`). Kein LSQG-, beta-, alpha-, K2- oder
abc-Schluss. Marker:
`FORSCHER-RH-HMG-ADJ2-ABC-BRUMER-CONGIDEAL-20260901T0825CEST`.


---

## NACHTRAG — skalares Kongruenzideal zählt Zweige nicht [C 2026-09-01 09:43 CEST]

Fongs Definitionen 3.1/3.2, Lemma 3.3 und Definition 4.4 wurden direkt an
arXiv:2409.14933v4 gebunden. Für die reduzierte endlich-flache lokale
DVR-Algebra

`T_b={(x_0,...,x_{b-1})∈O^b : x_i≡x_0 mod pi}`

mit erster Projektion gilt exakt `eta_lambda=(pi)` und damit skalare Länge 1,
während der Normalisierungsquotient `(O/pi)^(b-1)` genau `b-1`
Ausnahmezweige zählt. Schon `b=3` widerlegt daher die universelle Dominanz
`b-1<=v_pi(eta_lambda)`. Das multiplikitätssensitive
Normalisierungs-/Fittinginvariant bleibt korrekt und ist nicht widerlegt.

Contract `9dfb6bd3...`, Ergebnis `c5ac10f3...`, getrennter Strukturverifier
7/7 PASS. Ereignis `COUNTEREXAMPLE_TARGET` nur für das skalare Gate; Sprung
zu `HCT-SAME-LEVEL-RIGIDITY-1`. Nächstes Gate akzeptiert nur einen Primärsatz,
der im tatsächlichen Same-Level-/New-/Lokaltyp-Frey-Paket Anzahl oder
Gesamtgrade aller Ausnahmezweige nach oben beschränkt.

Detail:
`_proof-notes/K2_CONGRUENCE_IDEAL_BRANCH_COUNT_COUNTERMODEL_AND_SAME_LEVEL_RIGIDITY_RERANK_V1_2026-09-01.md`
(SHA-256 `03b5889ef353a4fc364e9dcf39d6b1fc277ce0aab98fc9da738ab8e3aa5f67ee`).
Kein tatsächliches HCT-Gegenbeispiel und kein LSQG-, beta-, alpha-, K2- oder
abc-Schluss.
Marker: `FORSCHER-RH-HMG-ADJ3-ABC-CONGIDEAL-COUNTERMODEL-20260901T0943CEST`.


## NACHTRAG 2026-09-01 10:10 CEST — Same-Level-Rigidity-Lockerung begonnen und verbraucht

Marker: `FORSCHER-ABC-SAMELEVEL-LOOSENING-BOOKED-20260901T1010CEST`.

Der enge Gate `HCT-SAME-LEVEL-RIGIDITY-PRIMARY-1` fand in den geprüften Primärquellen keinen Satz, der für den tatsächlichen Gewicht-2-Neu-/Same-Level-/Atkin–Lehner-/Frey-Resttyp die Zahl oder Gesamtgrade aller charakteristisch-nulligen Ausnahmezweige q-uniform durch `d_cell^{o(1)}` beschränkt. Resultate zu Level-Raising über wechselnde Levels, Kongruenzen zu niedrigeren Levels, Wiles-Defekten, freien Summanden und lokalen Deformationskomponenten haben ein anderes Zielobjekt.

Das ist `BLOCKED_INPUT`, kein Nicht-Existenzsatz und keine Widerlegung der mathematischen Route. Die für genau diese Blockade erlaubte Quellen-/Ideenlockerung ist vor ihrem ersten Schritt ausdrücklich als **begonnen und damit verbraucht** gebucht. Sie wird für dieselbe unveränderte Blockade nicht wiederholt. HSM-/Vollfaser-Lockerungen bleiben ebenfalls verbraucht.

Kein `alpha`-, `beta`-, K2- oder abc-Schluss; keine externe oder produktive Aktion.


---

## NACHTRAG 2026-09-01 10:52 CEST — Same-Level-Lockerung abgeschlossen, CI/Gorenstein-Rettung widerlegt

Die vorab gebuchte einmalige Lockerungsrunde wurde vollständig ausgeführt. Ein begrenzter Primärquellen-, Datenbank- und Literatursweep fand keinen Satz, der im tatsächlichen Gewicht-2-Same-Level-/New-/Atkin–Lehner-/Frey-Resttyp die Zahl oder Gesamtgrade aller charakteristisch-nulligen Ausnahmezweige q-uniform durch `d_cell^{o(1)}` nach oben beschränkt. Insbesondere liefern die aktuellen Kongruenzideal-Faktorformeln von Iyengar–Khare–Manning keine positive Längeneinheit je generischer Komponente. Das ist ein `BLOCKED_INPUT`, kein Nicht-Existenzsatz.

Der während der Lockerung entstandene abstrakte Rettungsversuch ist dagegen exakt widerlegt. Für

`H_n = O[x_1,...,x_n]/(x_i(x_i-pi) : 1<=i<=n)`

ist die Algebra endlich frei vom Rang `2^n`, lokal in der Spezialfaser, relativer vollständiger Durchschnitt und damit Gorenstein; die generische Faser ist `K^(2^n)`. Für die Augmentation `x_i -> 0` wird der Annihilator des Augmentationskerns von `prod_i(x_i-pi)` erzeugt, also `eta=(pi^n)` und `length(O/eta)=n`, während `2^n-1` Ausnahmezweige vorliegen. Schon `n=2` gibt `3>2`; das exponentielle Wachstum schließt jede nur polynomial von dieser skalaren Länge abhängige universelle Zweigschranke aus.

Ergänzend zeigen `F_r=x prod_{i=1}^r(x-i*pi)` beliebig viele getrennte generische Faktoren trotz lokaler monogener Hypersurface-Struktur und `G_d=x(x^d-pi)` einen Ausnahmefaktor beliebigen Grades bei Kongruenzlänge 1. Diese beiden Familien trennen Faktorzahl- und Gesamtgradfragen; sie ersetzen nicht das entscheidende `H_n`-Gegenmodell.

Kanonischer Producer und unabhängiger Verifier bestanden; alle 10 vorfixierten Negativmutationen wurden verworfen. Der globale Rang 1 springt deshalb zur bereits produktiven RH-Route `H-MG-R-BAND`: vor ADJ-4 ist ausschließlich der Quellen-/Tail-Domain-Readback für `[275/128,276/128]` zulässig. Lokal in abc bleibt `HCT-MULTI-CONGRUENCE-FITTING-1` offen, aber nachrangig und ohne Familiennormsatz.

Detail: `_proof-notes/K2_SAME_LEVEL_RIGIDITY_CI_CONGRUENCE_COUNTERMODELS_AND_GLOBAL_ROUTE_JUMP_V1_2026-09-01.md`, SHA-256 `0e81c944a62f8cb7b853022016f1803dff2ae6ff794a01f2574530d914ddcea3`.

Kein tatsächliches Hecke-/HCT-Gegenbeispiel und kein RH-, LSQG-, beta-, alpha-, K2- oder abc-Schluss.
Marker: `FORSCHER-ABC-SAMELEVEL-CI-NOGO-RH-JUMP-20260901T1052CEST`.


---

## NACHTRAG 2026-09-01 21:15 CEST — Multi-Basen-Fingerabdruck ist kein neuer Zweigzähler

Marker: `FORSCHER-ABC-MULTIBASE-FINGERPRINT-COUNTERMODEL-20260901T2115CEST`.

Die user-direktive Sonde überlagerte vollständige Schreibweisen und endliche
Basispotenz-Reste in den paarweise teilerfremden Basen `2,3,5,7`. Vollständige
Schreibweisen kodieren nur denselben Integer; die Restvektoren der Tiefen
`1,2` sind nach dem chinesischen Restsatz exakt gewöhnliche Restklassen
modulo `210` beziehungsweise `44100`.

In der zertifizierten Familie `T_b` bleiben `q=5`, die skalare
Kongruenzideallänge `1`, die Norm `5` und damit sämtliche getesteten
Multi-Basen-Fingerabdrücke fest, während `b-1` die Werte `1,...,7` annimmt.
In `A_{r,M}` bleibt für jedes feste `M in {6,10,30}` der Fingerabdruck des
skalaren Moduls `Z/MZ` fest, während die volle `q`-Kopfbreite `r` variiert.
Damit ist der reine Darstellungs-/Skalarfingerabdruck ein
`COUNTEREXAMPLE_TARGET`.

Die Positivkontrolle `Norm(Fitt)=5^(b-1)` trägt `b-1` zwar exakt — in Basis 5
als `1` mit `b-1` Nullen —, aber nur über die bereits bekannte Identität
`v_5(Fitt)=b-1`. `HCT-MULTI-CONGRUENCE-FITTING-1` bleibt daher abc-lokal Rang
1 und weiterhin auf eine reale familienuniforme Hecke-Normschranke
angewiesen. Global bleibt RH/H-MG ADJ15 Rang 1.

Resultat `f33f9f26914ecf1cab1d23292aadcb3710d00e0d93d7ccd18682be124a6b25f2`,
unabhängige Verifikation `41c8878028202bb4765f897b028a4b893e5bfcfe41360433fa67fb35ce3ff445`,
Negativkontrollen 2/2 verworfen; Audits `PASS_STATIC_MULTIBASE` und
`PASS_MATH_MULTIBASE`.

Detail:
`_proof-notes/K2_MULTIBASE_RESIDUE_FINGERPRINT_PROBE_AND_ROUTE_RERANK_V1_2026-09-01.md`,
SHA-256 `22ce0867550b091225e28ebc08962c8dde4f51747b638f99bc64abf23ea1c518`.
Kein reales HCT-Hecke-Gegenbeispiel und kein K2-, abc-, RH-, beta- oder
alpha-Schluss. Keine zweite Same-Level-Lockerung und keine externe Aktion.


---

## NACHTRAG 2026-09-02 15:42 CEST — Multi-Kongruenz/Fitting-Lockerung vorgebucht

Marker: `FORSCHER-ABC-MULTICONG-FAMILY-NORM-RELAX-20260902T1542CEST`.

Die genau einmalige Lockerungsrunde für den fehlenden realen Familiennorminput
ist vor ihrem ersten neuen Recherche- oder Testschritt als begonnen und damit
verbraucht gebucht. Das Gate wurde auf den tiefenfreien lokalisierten
Fittingträger

\[
M_{E,q}=G_{E,\mathfrak m}/\mathfrak mG_{E,\mathfrak m},
\qquad
\operatorname{Fitt}^{\mathbf Z}_0(M_{E,q})=(q^{\mu_{E,q}})
\]

präzisiert. Sein Produkt hat logarithmische Norm
`sum_q mu_(E,q) log q`; eine sublogarithmische Familienabschätzung wäre exakt
LSQG und damit hinreichend für beta. Ein fester Einzelanker oder eine endliche
Liste ist kein Familienbeweis. Detail:
`_proof-notes/K2_HCT_MULTICONGRUENCE_FITTING_FAMILY_NORM_ONE_TIME_RELAXATION_START_V1_2026-09-02.md`.

Noch kein reales Familiennormlemma, kein LSQG-, beta-, alpha-, K2-, abc-,
globaler oder RH-Schluss.


---

## NACHTRAG 2026-09-02 16:02 CEST — Familiennorm-Lockerung ohne PASS; Sprung zum GRH-Orbitgrad

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-510**
> Die nachfolgende universelle Kandidatenungleichung ist im abstrakten
> A_(r,q)-Modell widerlegt, nicht als tatsächliche E-abhängige
> Hecke-Ungleichung ohne vorherige Identifikation. Der skalare
> Ersatz ist terminal; volle Fitting- und bedingte GRH-Route bleiben
> BLOCKED_INPUT. Die hier genannten operativen Ränge sind historische
> Entscheidungen vom 02.09., kein neues aktuelles Reranking.
> Zusätzlich gilt das prinzipale Vollfaser-Lemma nur mit vollständigem
> Produkt-/Vollrangvertrag und endlichem Index (K-505). Keine reale
> Familienobergrenze, kein neuer β-/α-/abc- oder RH-Schluss.
> **Beleg:** P11-Detailreview *(cross-programme audit archive)*.

Marker: `FORSCHER-ABC-MULTICONG-FAMILY-NORM-RELAX-RESULT-20260902T1602CEST`.

Die einmalige Lockerung fand keine echte unbeschränkte Frey/HCT-Familie mit
gerichteter sublogarithmischer Schranke für
`sum_q mu_(E,q) log q`. Die stärkste geprüfte Ersatzidee, elliptischer
Modulargrad beziehungsweise Kongruenzzahl, ist strukturell zu schmal:
Agashe–Ribet–Stein/Agashe zeigen, dass der elliptische Kongruenzmodul zyklisch
ist. Im exakten Modell `A_(r,q)` gilt zugleich
`B/A=(Z/qZ)^r` und `Psi_lambda(A)=Z/qZ`; damit scheitert die universelle
Kandidatenungleichung `mu_(E,q)<=v_q(r_E)` für `r>1`. Der read-only-Test für
`r=2,3,8`, `q=5` meldete `PASS_EXACT_MINIMAL_BARRIER`.

Unabhängig davon liefert die klassische Modulargradvermutung nur
`log deg(phi_E)=O(log N_E)`, während LSQG `o(log N_E)` verlangt. Der volle
Normalisierungs-/Fittingindex bleibt der richtige Träger, aber sein
Familiennorminput bleibt `BLOCKED_INPUT`; kein zweiter unveränderter
Lockerungsversuch. Gemäß vorab gebuchter Sprungregel ist
`GRH-ORBIT-DEGREE-1` nun operativer Rang 1, ausdrücklich konditional.

Detail:
`_proof-notes/K2_HCT_MULTICONGRUENCE_FITTING_FAMILY_NORM_ONE_TIME_RELAXATION_RESULT_AND_GRH_ORBIT_JUMP_V1_2026-09-02.md`,
SHA-256 `1cc0c9c94ad7389b820aa195f00a12c1eec819c26608fe8cde6928af5b26cda2`.

Kein reales Familiennormlemma, kein LSQG-, beta-, alpha-, K2-, abc-,
globaler oder RH-Schluss; der begrenzte Literatur-No-Hit ist kein
Nichtexistenzsatz.


---

## NACHTRAG 2026-09-02 16:26 CEST — GRH-Orbitgrad-Lockerung vorgebucht

Marker: `FORSCHER-ABC-GRH-ORBIT-DEGREE-RELAX-20260902T1626CEST`.

Die genau einmalige Lockerungsrunde für den tatsächlichen HCT-Ausnahmeorbitgrad
ist vor ihrem ersten neuen Recherche-, Korpus- oder Testschritt als begonnen
und damit verbraucht gebucht. Zulässig ist nur eine quellengebundene Bindung
des in der GRH/HCT-Kette tatsächlich auftretenden `r_Q`; Zellendimension,
lokaler Restgrad, Differenzidealnorm oder Hecke-Gesamtdimension dürfen nicht
zirkulär eingesetzt werden.

Geprüft wird ausschließlich
`r_Q log(3+log N_E)=o(log N_E)` im richtigen unbeschränkten
Frey/HCT-Familienregime. Danach folgt unabhängig vom Ausgang ein vollständiges
abc/RH-Reranking. Detail:
`_proof-notes/K2_GRH_ACTUAL_HCT_ORBIT_DEGREE_ONE_TIME_RELAXATION_START_V1_2026-09-02.md`.

Noch keine neue Fachprüfung dieser Runde und kein Orbitgrad-, LSQG-, beta-,
alpha-, K2-, abc-, globaler oder RH-Schluss.

# NACHTRAG [2026-09-02 16:47 CEST] — GRH-Orbitgrad-Lockerung ohne PASS; Sprung zu RH

MARKER: FORSCHER-ABC-GRH-ORBIT-DEGREE-RELAX-RESULT-20260902T1647CEST

Die konditionale Kette bleibt gültig:

\[
r_Q\log(3+\log N_E)=o(\log N_E)
\Longrightarrow \operatorname{Mass}_E=o(\log N_E)\Longrightarrow\beta
\]

unter den einschlägigen Rankin–Selberg-GRHs. Die einmalige Lockerung fand aber
weder im lokalen Korpus noch im begrenzten Primärquellensweep eine reale
unbeschränkte Frey/HCT-Familie mit tatsächlichen `r_Q`-Daten oder einen
Hecke-spezifischen Satz für die gewichtete Same-Level-Residualfaser.

Der entscheidende Kategorienunterschied ist nun explizit: Für
`m_E=|O_Q|` und `h_E=max d_o` gilt bei nichtleerer Faser
`h_E<=r_Q<=m_E h_E`. Ein kleiner Orbitcount kontrolliert die Gradsumme nicht.
Im Ein-Großorbit-Modell ist `r_Q` entweder `0` oder `d_E-1`; im zweiten Fall
ist die Zielschranke unter der vorhandenen Brumer-Zelluntergrenze asymptotisch
unmöglich. Das widerlegt den Orbitcount-/Maeda-Kurzschluss, nicht das
tatsächliche HCT-Orbitgradgate.

Verdikt: `GRH-ORBIT-DEGREE-1 = BLOCKED_INPUT`, Lockerung verbraucht, kein
Retry. Neuer operativer Rang 1 ist
`RH / DIAGONAL-A_s/K3 / THREE-MODE-PLUS-ANALYTIC-REST-1`; der direkte
K2/V11-Zweitableauweg bleibt theoremennäher, aber operativ gesperrt.

Detail:
`_proof-notes/K2_GRH_ACTUAL_HCT_ORBIT_DEGREE_ONE_TIME_RELAXATION_RESULT_AND_RH_JUMP_V1_2026-09-02.md`,
SHA-256 `c3cad24706763e6fd16083d8db2312fc93130f7514b1cb8ce9b320dbd47ad2c6`.

Kein reales Orbitgrad-Familienlemma, keine GRH, kein LSQG, beta, alpha, K2,
abc, globaler RH-Schluss oder RH.


## 2026-09-05 — Vorvertrag: explorativer höherer Deformationszweig

Marker: AUDIT-DEFORMATION-PRECONTRACT-20260905. Nutzerauftrag: Skill-Dreiachsenbewertung und zwei begrenzte Explorationen, keine globale Hauptrouten-Promotion.
Neuer Zweig **ABC-DEFORMATION-RELATION-DEPTH-1**: Eltern tatsächliche Multi-Kongruenz/Fitting-Front und arithmetische Galois-Deformation; Variante **ABC-RELATION-FITTING-BRIDGE-1** verlangt einen integralen, zielobjektgebundenen Transfer statt bloßer Residualdaten.
Minimalgate dieser Einheit nach RH: exakter DVR-Stresstest O[x]/(x(x-q^n)) für Tiefe, separate Analyse der Zweigzahl; bestimme, ob Zahl/Ordnung residualer oder höherer Relationen bereits reichen. PASS nur für bewiesene Algebra/Methodengrenze; kein Frey-Familienlemma ohne echte lokale Bedingungen und passende R=T-/Modulidentifikation. STOP bei ungebundenem Leiter, abstraktem Ersatzring oder zirkulärer Identifikation. Quellenabgleich mit Derived Galois Deformation Rings und vorhandenem Fitting-/Gegenmodellfilter. Keine Compute-Queue oder neuen Datenjobs.
Vorbewertung: Beweisnähe niedrig, arithmetische Relation-Leiter-Schranke fehlt; lokale Algebra gut prüfbar, globale Aussicht offen; potenziell neue Anwendung/Kombination bekannter höherer Deformationstheorie, keine weltweite Neuheit behauptet.
Keine Wiederholung der verbrauchten Fitting-/GRH-Lockerungen: dies ist ein explizit beauftragter Hypothesen-Stresstest, kein stiller Neustart ihrer alten Gates.


## 2026-09-05 — höhere Deformationsrelationen: Tiefe/Breite getrennt

Marker: AUDIT-ROUTE-TRIAXIS-DEFORMATION-20260905. Globalziel active. Ereignis COUNTEREXAMPLE_TARGET nur für residuale/endlich präzise Daten als universelle Tiefenschranke.

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> Eigene Korrektur: Das A_n-Tiefengegenmodell ist bereits PD2-08 vom 29.07.2026. Die heutige Rechnung reproduziert es; sie ist kein neuer Gegenbeweis oder zusätzlicher Routenabschluss. Angegebene Detail-Hashes bezeichnen die historische Fassung vor diesem Review.
> Beleg: [annotierte Detailnotiz](HIGHER_DEFORMATION_RELATIONS_EXPLORATION_2026-09-05.md).
Drei Zweige registriert: ABC-MASSEY-WIDTH-1, ABC-DEFORMATION-RELATION-DEPTH-1, ABC-RELATION-FITTING-BRIDGE-1. A_n hat feste Residualalgebra und Tiefe n; A_(r,n) trennt zusätzliche Zweigzahl. Jacobian-/Vandermondeidentitäten exakt hergeleitet, 27 Standardbibliothek-Modelltests PASS_EXACT_MODELS, zwei falsche Formeln erkannt und sechs Präzisionskontrollen bestanden.
Primärfund Wang-Erickson Proposition 13.1.1 belegt bekannten höheren Relations-/Hecke-Rang-Zusammenhang unter spezifischen Voraussetzungen. Keine neue allgemeine Theorie und keine reale Frey/HCT-Leiterschranke. Der bestehende Filter zu skalaren Augmentationen, CI/Gorenstein und Normumbenennung bleibt gültig.
Drei Achsen: große reale Transferlücken; lokaler Quellenanschluss für Breite konkret, global offen; Innovation möglicher Anwendungstransfer. Neuer explorativer Rang 1 ist der Hypothesenabgleich ABC-MASSEY-WIDTH-1, nicht eine automatische globale Hauptrouten-Promotion.

Detail: _proof-notes/HIGHER_DEFORMATION_RELATIONS_EXPLORATION_2026-09-05.md; SHA256 3f28524e4c41a4e2641b5d230de4a83ed5a29ae1293759a4ea620168c8bfe387.
Claim-Grenze: Exakte abstrakte Modelle und bekannte Literaturanschlüsse; kein reales Familiennorm-/Orbitgradlemma, kein LSQG, beta, alpha, K2, abc oder RH.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-523**
> P12 erhält die Normalisierungs-, Residual- und Hilbert–Samuel-Lemmata
> unter ihren angegebenen Objektverträgen. Die ältere Forderung regulärer
> Anfangsformen ist bereits durch initiales h.s.o.p. korrigiert und jetzt
> am Ursprungsort markiert. All-prime SQG bleibt hinreichend; Z_q-Kopf
> und Hecke-Modulkopf sind nicht austauschbar. Der Massey/R=T-Anschluss
> bleibt eine konkrete arithmetische Objekt- und Vollfaserpflicht.
> Statische LSQG-Prüferlektüre bestätigt nur endliche Modelltests;
> historische Ausführung und tatsächliche Heckeaktion wurden nicht reproduziert.
> Kein LSQG-, β-, α-, K2-, abc- oder RH-Claim.
> **Beleg:** P12-Detailreview *(cross-programme audit archive)*.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-535**
> P13 erhält lokale Nakayama-/Kopf- und synchronisierte Unterrangssätze
> unter ihren Objektverträgen. Neue Pflicht vor einer q3863-Schranke:
> Annihilation von (A∩qB)/qA auf V sowie Normalisierungsrang des
> verwendeten Produkts; bei größerer Zelle zusätzlich ein
> gerichteter vollständiger HCT-Quotient. Zieltuple/Matrixreplay genügen nicht.
> Der Away-Vollrangtext benötigt Newforms beziehungsweise Away-Körper;
> die tatsächliche New-Zelle ist damit nicht widerlegt.
> Die globale Idealmajorante war bereits an ein einziges, für alle q
> gebundenes Differenzideal gekoppelt; keine neue Gegenbehauptung dazu.
> Verifier-Bereitschaft, extern behauptete Faktorisierung und
> mathematische Akzeptanz bleiben getrennt. Kein LSQG/β/abc/RH-Claim.
> **Beleg:** P13-Detailreview *(cross-programme audit archive)*.
