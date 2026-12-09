# K2 — Akzeptanz eines synchronisierten \(q=3863\)-Krylov-Transcripts

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Inventurhinweis P13 (2026-09-06): Ein neuer kommentierter Nachtrag K-532; ursprüngliche Aussagen nur mit dessen Präzisierung lesen.**

**Datum:** 2026-08-26
**Status:** VERIFIER_READY_FAIL_CLOSED_NO_ACTUAL_PACKET
**Ziel:** Den bereits bewiesenen abstrakten Krylov-Trägersatz in eine
hashgebundene Akzeptanzschnittstelle für die konkrete Reyssat-Zelle über
\(\mathbf F_{3863}\) übersetzen, ohne einen noch fehlenden Zielträger zu
fingieren.

## 1. Ergebnis und Beweisgrenze

Der neue Verifizierer akzeptiert ein tatsächliches Zielpaket nur dann, wenn
alle folgenden Daten gemeinsam vorliegen:

1. eine geordnete \(3863\)-stabile Basis der 288-dimensionalen Zielzelle;
2. ein bestandenes Zertifikat, das diese Basis und jeden gelieferten
   Operator an das tatsächliche residuale Hecke-Bild \(C_q\) bindet;
3. mindestens eine exakte sparse \(288\times288\)-Matrix eines guten
   Hecke-Operators in genau dieser Basis;
4. nichtverschwindende Seeds sowie ein topologisch geordnetes Worttranscript,
   dessen sämtliche Übergänge aus den Operatoren neu berechnet werden.

Für jedes Wort \(w_i\) und die Seeds \(v_1,\ldots,v_a\) bildet der Verifizierer
die synchronisierte Spalte

\[
y_i=(w_i(T)v_1,\ldots,w_i(T)v_a)\in V^{\oplus a}
\]

und berechnet ihren gemeinsamen Rang \(r\) über \(\mathbf F_q\). Der bereits
bewiesene Quotientenwirkungssatz liefert dann

\[
r\leq \dim_{\mathbf F_q} C_q
\quad\Longrightarrow\quad
d_q(B/A)=288-\dim_{\mathbf F_q}C_q\leq 288-r.
\]

Die Einzelränge verschiedener Seeds werden ausdrücklich nicht addiert.
Genau diese Synchronisierung verhindert eine unzulässige Doppelzählung
desselben Algebra-Bildes.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-532**
> Der Faktorisierungsvorbehalt des Ausgangssatzes ist substanziell:
> K=(A∩qB)/qA muss V annihilieren. Dann liefert c↦(cv_j)_j
> den Unterrang r≤dim C_q, ohne Treue vorauszusetzen.
> rank(B)=288 ist eine getrennte Objektbindung. Bei größerer Zelle
> braucht es rank(B_Zelle)=288, C_Zelle-Faktorisierung des verwendeten
> Trägers und zusätzlich den vollständigen Transfer G_Zelle↠G_HCT.
> Eine gehashte Zertifikatsbehauptung oder ein exakter Replay
> beweist diese Voraussetzungen nicht selbst. Der statische Prüfer
> liest dazu ein Bool-Feld; sein all_pass ohne Packet meint Bereitschaft,
> während accepted und directed_corank_bound_booked false bleiben.
> Diese Statusmehrdeutigkeit ist zu härten, nicht als bestehender
> Reyssat-PASS zu lesen. Keine historische Rechnung neu ausgeführt.
> **Beleg:** [P13-Detailreview](../../../../.RH/ROUTENINVENTUR_P13_DETAILREVIEW_2026-09-06.md).


Im kanonischen Lauf wurde kein tatsächliches Reyssat-Paket übergeben. Daher
sind weder ein Zielträger materialisiert noch eine konkrete Schranke
\(288-r\) gebucht. Das Resultat bescheinigt ausschließlich die Bereitschaft
und das fail-closed Verhalten der Akzeptanzschnittstelle.

## 2. Warum die ältere V3-Infrastruktur nicht genügt

Der ältere Sparse-Produktionsvertrag am Level \(240672\) bindet
Stufenreihenfolge, Quotientendimensionen, Checkpointverzeichnisse und einen
Cremona-Umgebungsquotienten. Er liefert aber weder

- eine hashgebundene Basis der residualen 288-dimensionalen Zielzelle,
- eine bewiesene Faktorisierung der Aktionen durch das tatsächliche Bild
  \(C_q\),
- noch einen in dieser Basis nachrechenbaren Operator.

Sein Manifest darf deshalb nicht als Krylov-Zielpaket umetikettiert werden.
Der neue Verifizierer verlangt diese fehlenden Trägerdaten explizit und
verwirft Pfadtraversal, absolute Referenzen, BOM, falsche Payload-Hashes,
schlechte Primstellen, unkanonische Sparse-Einträge und Claim-Upgrades.

## 3. Korrektheit der Akzeptanzlogik

Sei ein Paket akzeptiert. Das Basisdokument legt eine eindeutige
Koordinatenreihenfolge fest. Paket, Bildzertifikat und Operatororacle binden
bytegenau denselben Basishash. Das Bildzertifikat enthält zwei unabhängig
gehashte Provenienzrollen: Basisaufbau und Operatoraktionsprüfung. Seine
Claim-Grenze schließt Aussagen über das volle residuale Profil, SQG,
\(\beta\), \(\alpha\) und abc aus.

Jede Sparse-Matrix wird zeilenweise normalisiert. Spaltenindizes müssen
streng wachsen, Duplikate sind verboten, und nur die kanonischen
nichtverschwindenden Vertreter \(1,\ldots,q-1\) sind zulässig. Für jedes
nichttriviale Wort muss der Parent bereits verifiziert sein. Der Verifizierer
wendet dann die registrierte Matrix separat auf jede Parent-Auswertung an und
vergleicht alle resultierenden Vektoren exakt.

Damit sind alle akzeptierten synchronisierten Spalten tatsächliche
Auswertungen von Wörtern in den zertifizierten Operatoren. Ihr per
Gaußelimination neu berechneter Rang ist folglich ein Unterrang des
Aktionsbildes. Erst danach werden der behauptete Rang und die behauptete
Obergrenze \(288-r\) verglichen. Diese Reihenfolge macht das numerische
Readback zu einer Prüfung des Pakets; die Ungleichung selbst folgt aus dem
geschriebenen linearen Beweis des vorangehenden Krylov-Satzes.

## 4. Selbsttest und adversariale Prüfung

Eine synthetische vierdimensionale Fixture über \(\mathbf F_5\) verwendet
zwei Seeds und einen guten Operator bei \(7\). Die vier synchronisierten
Wörter haben die Präfixränge

\[
1,2,3,4.
\]

Bei Umgebungsrang \(7\) ergibt sich die korrekte gerichtete Obergrenze
\(7-4=3\). Beide Einzel-Seeds besitzen dagegen jeweils Krylov-Rang \(4\);
ihre unzulässige Summe wäre \(8\). Der Test bestätigt daher sichtbar, dass
der Verifizierer nur den synchronisierten Rang \(4\) verwendet.

Alle 24 vorregistrierten Mutationen wurden verworfen. Sie betreffen
Payload-, Ziel-, Basis- und Dateihashes, Basisdimension und
Koordinatenreihenfolge, Bildfaktorisierung und Claim-Grenze, Operatorprimzahl
und Sparse-Form, Seeds, Worteltern, Übergänge sowie die behaupteten Rang- und
Korankwerte.

Eine zusätzliche deterministische Absatzlogikprüfung des Prosa-Kerns meldet
null Befunde. Sie prüft nur die Darstellungslogik und ist ausdrücklich kein
mathematischer Beleg.

Der kanonische Lauf und ein separater Replay erzeugten byteidentische
Resultate mit SHA-256

3c0407780d713e1b1304355838445ddb10450239e94dd282fe8943c504c6443b.

Der Replay wurde anschließend recoverable in den Papierkorb verschoben.

## 5. Gebundene Artefakte

- Scope-Vertrag:
  _compute-contracts/K2_Q3863_KRYLOV_TRANSCRIPT_ACCEPTANCE_V1_SCOPE_2026-08-26.json
  SHA-256
  eae9608d8bd0077aa6251a8192b66b11e36097763f8eaeed8495d2ae68b7f42a.
- Ausführungsbindung:
  _compute-contracts/K2_Q3863_KRYLOV_TRANSCRIPT_ACCEPTANCE_V1_EXECUTION_BINDING_2026-08-26.json
  SHA-256
  d4d04fff7abfaddc5a9657cf43b04b6c33577e07c42485f5b187c24c096858d9.
- Verifizierer:
  _scripts/verify_k2_q3863_krylov_transcript_acceptance.py
  SHA-256
  326c95cfc7fc447a74cdddd6925a320b343ba4b97874b20bb673bc532303f9c4.
- Ergebnis:
  _results/k2_q3863_krylov_transcript_acceptance_verify_2026-08-26.json
  SHA-256
  3c0407780d713e1b1304355838445ddb10450239e94dd282fe8943c504c6443b.

Scope und Ausführungsbindung sind gültiges UTF-8-JSON ohne BOM. Der
Verifizierer kompiliert und besteht Ruff ohne Cache.

## 6. Nächster belegbarer Schritt

Der nächste Datenschnitt ist nun exakt bestimmt. Er darf nur aus einem
gemeinsamen Carrier-Root bestehen, das

- Basisdatei,
- Bildzertifikat samt beiden Provenienzquellen,
- Sparse-Oracle für mindestens einen guten Hecke-Operator,
- und das synchronisierte Wortpaket

enthält. Sobald ein solches Paket existiert, kann jeder bestandene
unabhängige Präfixrang \(r\) sofort die Obergrenze \(d_q(B/A)\leq288-r\)
liefern. Ein vollständiger Algebraabschluss ist dafür nicht erforderlich.
Bis dahin bleiben tatsächlicher \(q=3863\)-Träger, SQG, \(\beta\), \(\alpha\)
und abc offen; es ist kein Compute-Retry und keine Queue-Änderung autorisiert.
