# K2 — Reyssat \(q=3863\): tatsächliche Hecke-Datenbereitschaft und Nichtidentifizierbarkeit

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Inventurhinweis P13 (2026-09-06): Ein neuer kommentierter Nachtrag K-531; ursprüngliche Aussagen nur mit dessen Präzisierung lesen.**

**Stand:** 2026-08-26
**Status:** AUDIT BEWIESEN / ZIELTRÄGER NICHT MATERIALISIERT
**Scope:** lokaler, hashgebundener Korpus für die feste Reyssat-Kurve bei
\(N=240672\) und \(q=3863\)
**Claim-Grenze:** kein familienuniformes Resultat, kein SQG, kein β, kein α
und kein abc-Beweis

## 1. Frage

Die vorangehenden Beweisnotizen zeigen für das tatsächliche residuale
Hecke-Bild \(C_{E,q}\)

\[
d_q=R_E-c_{E,q}-\nu_{E,q}
\]

und geben mit einer tatsächlichen Multiplikationstafel eine endliche
Frobenius-Kernzertifizierung von \(c_{E,q}\) und \(\nu_{E,q}\). Diese Notiz
entscheidet die vorgelagerte Datenfrage:

> Enthalten die bereits materialisierten Reyssat-/\(q=3863\)-Artefakte einen
> hashgebundenen Zielträger, aus dem \(C_{E,3863}\) tatsächlich konstruiert
> werden kann?

Das Ergebnis ist **nein**. Dies ist keine Aussage, dass ein solcher Träger
mathematisch nicht existiert. Es ist die engere, reproduzierbare Aussage,
dass er im auditierten lokalen Korpus nicht materialisiert und nicht durch
einen erfolgreichen Zielvertrag gebunden ist.

## 2. Was tatsächlich belegt ist

1. Die feste Reyssat-Kurve hat Leiter \(240672\), Vorzeichenwort `+--+`, eine
   charakteristisch-nullige Atkin–Lehner-Zelle der Dimension \(288\) und
   darin einen markierten rationalen Frey-Faktor der Dimension \(1\).
2. \(q=3863\) tritt mit Bewertung eins im Modulargrad auf; der feste
   primitive-new-\(q\)-Träger ist für diese Kurve belegt.
3. Der Trace-Probe über 2258 gute Primzahlen besitzt acht \(q\)-Treffer. Alle
   acht sind jedoch identische \(L\)-Reihen innerhalb der erwarteten
   Isogenieklassen: vier Ziele `240672.g1`–`g4` für die rohe Reyssat-Kurve
   und vier Ziele `240672.c1`–`c4` für die ANC-Orientierung. Es gibt null
   klassenübergreifende und null alte-Level-Treffer. Damit liegt keine
   unabhängige residuale Hecke-Charakterkollision vor.
4. Die gestapelte M-DET-Matrix hat bei \(3863\) Rang \(126719\), genau den
   Anker-/Modalrang; nur \(2\) ist ein Rangabfallprim. Diese Matrix ist eine
   modulare-Symbol-Relations-/Witnessmatrix. Ihr Rang ist weder die
   Dimension des Bildes \(C_{E,3863}\) noch eine Multiplikationstafel dieser
   Algebra.

Die Festpunktbelege sind im Vertrag hashgebunden:
`_compute-contracts/K2_REYSSAT_Q3863_ACTUAL_HECKE_DATA_READINESS_AUDIT_V1_2026-08-26.json`.

## 3. Wo der Zielträger fehlt

### 3.1 Direkter Vollzellenlauf

Der direkte \(\mathbb F_{3863}\)-Lauf baute nach rund 182346 Sekunden den
4752-dimensionalen Neuanteil mit grünem Dimensionsguard. Er scheiterte beim
**ersten** Atkin–Lehner-Operator \(W_{32}\), noch vor einem abgeschlossenen
Vorzeichenschnitt:

```text
OverflowError: value too large to convert to int
```

Der Jobstatus ist `failed`, Exitcode \(1\). Weder Zielzellen-JSON/Markdown
noch Cutter-Ergebnis oder `N240672`-Zellcache wurden erzeugt.

### 3.2 Späterer V4-Canary

Der tatsächlich autorisierte V4-Canary endete nach 43205 Sekunden am
`wall_limit`. Sein Terminalstatus liest

```text
checkpoint_exists = false
result_exists = false
verification_exists = false
claim_upgrade = false
```

Damit existiert auch aus diesem Lauf kein partieller, unabhängig prüfbarer
Zielträger. Die verbrauchte Einzelautorisierung erlaubt keinen Retry.

### 3.3 BAL- und Kalibrierungsartefakte

Die drei lokalen BAL-Dateien sind ausschließlich JSON-Metadaten für
\(N=80224\), nicht für \(N=240672\). Sie enthalten Dimensionen,
Nichtnullzahlen und Hashwerte ehemals erzeugter Matrizen, aber keine lokal
vorhandenen Matrixeinträge oder ausführbare Aktionsorakel. Die
\(N=109\)-Kalibrierung ist grün und isoliert dort eine Linie aus einer Zelle
der Dimension \(5\); sie validiert den Softwareweg, ersetzt aber keine
Zielrechnung.

## 4. Exakte Nichtidentifizierbarkeit aus den vorhandenen Aggregaten

### Satz 1 — Umgebungsrang und markierter Charakter bestimmen den Bildkorank nicht

Sei \(R\geq2\) und \(B=\mathbb F_q^R\). Fixiere die erste
Koordinatenprojektion als markierten Frey-Charakter. Dann sind

\[
C_{\mathrm{diag}}=\{(a,\ldots,a):a\in\mathbb F_q\}
\quad\text{und}\quad
C_{\mathrm{full}}=B
\]

unitale kommutative Unteralgebren mit demselben Umgebungsrang und jeweils
dem markierten Charakter. Dennoch gilt

\[
\dim C_{\mathrm{diag}}=1,\qquad
\dim C_{\mathrm{full}}=R,
\]

also für den Spezialfaserkorank \(R-\dim C\) einmal \(R-1\) und einmal \(0\).
Beliebige vorgeschriebene Hecke-Eigenwerte auf der markierten Linie lassen
sich in beiden Modellen setzen: diagonal als Skalar und im vollen Produkt
auf der ersten Koordinate. Daher bestimmen Zelldimension und Frey-Tracevektor
den tatsächlichen Bildkorank nicht. □

### Satz 2 — Bilddimension und ein markierter Charakter bestimmen das Nilpotentenprofil nicht

Für jedes \(D\geq2\) haben

\[
C_{\mathrm{red}}=\mathbb F_q^D,
\qquad
C_{\mathrm{fat}}=\mathbb F_q[\varepsilon]/(\varepsilon^D)
\]

dieselbe Dimension \(D\) und jeweils einen markierten
\(\mathbb F_q\)-Charakter. Ist \(q^n\geq D\), dann ist die
\(q^n\)-Frobeniusabbildung auf \(C_{\mathrm{red}}\) die Identität, während
sie auf \(C_{\mathrm{fat}}\) den gesamten positiven
\(\varepsilon\)-Anteil tötet. Folglich

\[
(c,\nu)(C_{\mathrm{red}})=(D,0),
\qquad
(c,\nu)(C_{\mathrm{fat}})=(1,D-1).
\]

Auch eine bekannte Bilddimension reicht daher ohne Multiplikationsstruktur
nicht zur Bestimmung von Charakterzahl, Nilradikal oder Hilbert-/Loewy-Profil.
□

Der Verifier rechnet diese Unterscheidung unabhängig für
\(\mathbb F_5^4\) und
\(\mathbb F_5[\varepsilon]/(\varepsilon^4)\) nach: Frobeniusränge \(4\) und
\(1\), Charakterzahlen \(4\) und \(1\), Kerndimensionen \(0\) und \(3\).

## 5. Minimaler tatsächlicher Datenträger

Eine Anwendung des bestehenden Frobenius-/Hilbert-Satzes auf die Reyssat-Zelle
benötigt mindestens:

1. eine \(q\)-stabile Zielbasis mit Dimensions- und Basishash;
2. Einträge oder ein unabhängig ausführbares Aktionsorakel für wenigstens
   einen auf diese Zielbasis eingeschränkten guten Heckeoperator;
3. genügend solche Operatoren, um ihren unitalen Multiplikationsspann
   abzuschließen;
4. eine hashgebundene Multiplikationstafel oder ein äquivalentes
   Basis-/Aktionszertifikat der erzeugten Bildalgebra;
5. unabhängigen Readback von Dimension, Frobenius-Kernrang,
   Charakterzahl und Nilradikaldimension.

Keines dieser fünf Zielträgerfelder ist im auditierten Korpus erfüllt. Ein
Ambient-Quotient der Dimension eins würde die markierte Frey-Linie isolieren,
aber weiterhin **nicht** die gesamte 288-dimensionale residuale Bildalgebra
oder ihr Nilpotentenprofil liefern.

> **NACHTRAG [P 2026-09-06] — KORRIGIERT; K-531**
> 288 bezeichnet hier den Zielträger, nicht die unbekannte Dimension
> der residualen Bildalgebra C_q. Die Formulierung in der vorstehenden
> Passage ist entsprechend zu korrigieren; der Normalisierungsrang ist
> zusätzlich an die tatsächliche Order zu binden.
> Für das exakte C_q-/Nilpotentenprofil muss zudem bewiesen sein,
> dass die Operatoren die ganze Zielalgebra erzeugen. Die von einer ausgewählten Operatorfamilie erzeugte Algebra
> identifiziert zunächst nur eine Unteralgebra der Zielalgebra. Das erhält die Nichtidentifizierbarkeitsgegenproben.
> **Beleg:** [P13-Detailreview](../../../../.RH/ROUTENINVENTUR_P13_DETAILREVIEW_2026-09-06.md).


## 6. Konsequenz für den Beweisstand

Die feste primitive-new-\(q\)-Unterstützung ist echt. Der Übergang zu
\(C_{E,3863}\), \(c_{E,3863}\), \(\nu_{E,3863}\) und damit zum konkreten
Korankprofil ist jedoch noch nicht vollzogen. Die vorhandenen Aggregate
können diesen Übergang nach den Sätzen 1 und 2 prinzipiell nicht ersetzen.

Der nächste aussichtsreiche **Daten**schritt ist deshalb kein weiteres
abstraktes Ordermodell, sondern ein verlustfest checkpointbarer
Zielzellenträger: Neuanteil vor dem ersten Atkin–Lehner-Schritt sichern,
den Sage-Integer-Overflow im \(W_{32}\)-Weg umgehen und anschließend
eingeschränkte Heckeaktionen mit Basis- und Aktionshash materialisieren.
Das ist hier nur als Akzeptanzschema festgehalten; kein Compute-Retry und
keine Queueänderung wurden autorisiert oder ausgeführt.

## 7. Reproduzierbarkeit

- Vertrag:
  `_compute-contracts/K2_REYSSAT_Q3863_ACTUAL_HECKE_DATA_READINESS_AUDIT_V1_2026-08-26.json`,
  SHA-256 `b56e9986a9f99d8aa2748df289d0f688a9b87cc7a47195e28130ed447638e199`;
- Verifier:
  `_scripts/verify_k2_reyssat_q3863_actual_hecke_data_readiness.py`,
  SHA-256 `7af39fb9cc63009ed69668e86d89eba1e98d32ee5a0a5ddbc6665ca95a6f42ec`;
- Ergebnis:
  `_results/k2_reyssat_q3863_actual_hecke_data_readiness_verify_2026-08-26.json`,
  SHA-256 `413362cc407f548f82cf510a8cfc13f6e84a3d9ea6bb9da2d8efa9ce336e74f6`.

Der Lauf bestätigt 89/89 Sach- und Bindungschecks und verwirft 12/12
gezielte Falschmutationen. Der unveränderte Wiederholungslauf ist
byteidentisch. `py_compile`, Ruff und JSON-Validierung sind grün. Der
zusammenhängende Prosagang wurde mit der Academic-Writing-App geprüft;
`issue_count=0`. Diese Prüfung ist keine mathematische Evidenz.

**Verdikt:**
`FIXED_REYSSAT_Q3863_SUPPORT_CONFIRMED;`
`NO_INDEPENDENT_SAMPLED_HECKE_CHARACTER_COLLISION;`
`NO_CONTRACT_BOUND_TARGET_HECKE_CARRIER;`
`AGGREGATE_DATA_NONIDENTIFYING;`
`ACTUAL_C_EQ_SQG_BETA_ALPHA_AND_ABC_OPEN`.
