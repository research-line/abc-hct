# K2: Frey-lokale Nakayama-Routenneubewertung und Literatur-Lücke V1

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

Stand: 2026-08-31, 20:35 CEST
Status: ROUTENNEUBEWERTUNG, PRIMÄRQUELLEN- UND COMPUTE-READBACK
Claim-Grenze: kein neues LSQG, kein unbedingtes β, kein α und kein abc-Beweis

## 1. Exakte aktuelle Wasserlinie

Im Standard-Frey-HCT-Vertrag seien \(A_E\subseteq B_E\) die gewählte Away-Hecke-Order und ihre Normalisierung, \(G_E=B_E/A_E\), \(q\in Q_\tau(E)\), \(\bar\theta_{E,q}:A_E\to\mathbf F_q\) der Frey-Restcharakter und
\(\mathfrak m=\ker\bar\theta_{E,q}\). Bewiesen ist

\[
\mu_{E,q}
=
\dim_{\mathbf F_q}
 (G_E)_{\mathfrak m}/\mathfrak m(G_E)_{\mathfrak m}
=
\dim_{\mathbf F_q}
 (B_E)_{\mathfrak m}/\mathfrak m(B_E)_{\mathfrak m}
-1,
\]

sowie

\[
b(E,q)-1\le w_E(q)\le\mu_{E,q}\le d_q(G_E).
\]

Da jedes \(q\in Q_\tau(E)\) mindestens einen Ausnahmezweig trägt,

\[
\operatorname{Mass}_E
=\sum_q b(E,q)\log q
\le
2\sum_q\mu_{E,q}\log q.
\]

Damit impliziert das lokalisierte Gate

\[
(\mathrm{LSQG})\qquad
\sum_{q\in Q_\tau(E)}
\mu_{E,q}\log q=o(\log N_E)
\]

die Vermutung \(\beta\).

Kanonischer Beleg:

"_proof-notes/K2_LOCALIZED_NAKAYAMA_SQG_GATE_AND_GLOBAL_DEGREE_BYPASS_V1_2026-08-27.md"

Das vorhandene Gegenmodell

"_proof-notes/K2_BOUNDED_SEPARATOR_DOES_NOT_CONTROL_FREY_LOCAL_HEAD_BARRIER_V1_2026-08-27.md"

zeigt: Ein gleichmäßig kleiner generischer Trenner kann mit beliebig großem Frey-lokalem Kopf \(\mu\) koexistieren. Auch Tangentialdimension, CI-/Gorensteinheit oder ein globaler Grad sind ohne zusätzlichen Hecke-spezifischen Transfer keine Obergrenze für \(\mu\).

## 2. Primärer verbleibender Satz

Gesucht wird ein familienuniformer, Hecke-spezifischer Multiplizitätssatz, der die Zahl oder Gesamtlänge der Frey-kongruenten charakteristisch-nulligen Lifts beziehungsweise die relevante lokalisierte Spezialfaser so nach oben beschränkt, dass

\[
\sum_q\mu_{E,q}\log q=o(\log N_E)
\]

folgt.

Ein Literaturkandidat zählt nur dann als Fortschritt, wenn er die konkrete Frey-Lokalisierung mit dem bestehenden HCT-Vertrag identifiziert und eine numerische obere Schranke für \(\mu_{E,q}\) oder seine gewichtete Summe liefert. Qualitative Multiplicity-One-, Gorenstein-, Complete-Intersection- oder R=T-Aussagen allein genügen nicht.

## 3. Primärquellenprüfung

Humphries und Thorner beweisen effektive Multiplicity-One-Aussagen für Rankin-Selberg-L-Funktionen; ihr GRH-Vergleich erklärt den polylogarithmischen Trennermaßstab, kontrolliert aber nicht den Frey-lokalen Nakayama-Kopf:

https://arxiv.org/abs/2103.05634
https://arxiv.org/html/2103.05634v2

Iyengar, Khare und Manning formulieren Kongruenzmodule und ein numerisches Kriterium über Längen eines Kongruenzmoduls und des Torsionsanteils von \(\mathfrak p/\mathfrak p^2\). Der gelesene Primärquellenstand liefert daraus noch keine familienuniforme obere Schranke für die Normalisierungsfaserlänge im hier fixierten Gewicht-2-Frey-Vertrag:

https://arxiv.org/abs/2206.08212

Böckle, Khare und Manning quantifizieren Wiles-Defekte in einem lokalisierten Shimura-Kurven-Setting, einschließlich nicht-CI-/nicht-Gorenstein-Fällen. Auch dieser Quellenstand ist kein fertiger Transfer zu \(\mu_{E,q}\):

https://arxiv.org/abs/1910.08507

Kilford und Wiese dokumentieren das Scheitern von Gorensteinheit und Multiplicity One in einem anderen Prime-weight-/Restcharakteristik-Regime. Das ist ein Warnsignal gegen formale Gorenstein-Abkürzungen, aber kein Gegenbeispiel oder Satz für den aktuellen Gewicht-2-Vertrag:

https://arxiv.org/abs/math/0612317

Ergebnis der Suche: Kein gelesener Primärsatz liefert derzeit die benötigte familienuniforme obere Frey-lokale Kopfabschätzung. Das ist eine Literatur-Lücke, kein Nichtexistenzbeweis.

## 4. Bedingte globale Hilfsroute

Unter den relevanten diagonalen und gemischten Rankin-Selberg-GRHs sowie

\[
r_Q\log(3+\log N_E)=o(\log N_E)
\]

liefert der gemeinsame primitive Twist einen blockvermeidenden polylogarithmischen Ersttrenner; die Hecke-Differenzidealnorm entfernt den früheren \(r_B\log r_B\)-Verlust. Dann folgt bedingt \(\beta\).

Belege:

- "_proof-notes/K2_COMMON_TWIST_GRH_S_AVOIDANCE_BETA_GATE_V1_2026-08-26.md"
- "_proof-notes/K2_HECKE_DIFFERENCE_IDEAL_NORM_GRH_BETA_GATE_V1_2026-08-26.md"

Die frühere Forbidden-Budget-Route bleibt für Dichte, Abundanz oder explizite Konstanten interessant, ist aber für die bloße Existenz eines blockvermeidenden Ersttrenners nicht mehr primär. Der Gegenmodellbeleg vom 27. August zeigt zusätzlich, dass selbst ein solcher Trenner LSQG nicht allein impliziert.

## 5. Compute-Readback q=3863

Die projizierte Zustandsdatei

"_compute_queue/state/k2_q3863_actual_cell_weight2_safe_v2_2026-08-27.state.json"

enthält:

- status: running;
- host: local compute server;
- pid: 19218;
- Startkommando für "_scripts/abc_char0cutter_fullcell_240672_q3863_weight2_safe_v2_job.sage".

Zustandsdatei und 83-Byte-Log wurden laut Dateisystem am 2026-08-30 um 04:06:08 geändert. Das Log enthält ausschließlich

\[
\{\text{"phase": "building_plus_newspace", "elapsed_seconds": 0.075,
"max_rss_mb": 248.1}\}.
\]

Es fehlen Zielcache, Ergebnis und vierstufige Endakzeptanz. Das interne Datumsfeld "2026-05-23" ist mit Dateiname und Dateisystemzeit inkonsistent. Ohne frischen Heartbeat ist daher nur "letzter projizierter Zustand running" zulässig, nicht "live", "fertig" oder "PASS".

Selbst nach vollständigem PASS wäre nur der feste Datenpunkt

\[
\mu_{E,3863}\le d_{3863}(G_E)\le288-r_{\mathrm{tr}}
\]

für das Reyssat-Mitglied buchbar. Ein Einzelwert ist kein LSQG- oder Familienbeweis.

Zwei weitere Queuejobs für einen Single-Seed-Cyclic-Scan und eine unabhängige Verifikation stehen auf "queued". Ihre in "sync_artifacts" genannten Producer-/Verifier-Skripte und die Proof-Note

"K2_FULL_RANK_SINGLE_SEED_KRYLOV_MONOGENICITY_LIFT_GATE_V1_2026-08-27.md"

sind im workspace-Korpus nicht vorhanden; auch das erwartete Carrier-Verzeichnis fehlt. Bis zur vollständigen Provenienzbindung werden diese Jobs nicht als ausführbare oder bewiesene Route geführt. Queue, Prozesse und Dateien wurden nicht verändert.

Der G′-Job "k2_gprime_reyssat_support_2026-08-23" bleibt davon getrennt und gemäß NACHTRAG vom 30. August blockiert: nie auf den Mac deployt, falscher relativer Pfad, Stub-Runner und falsche Kurve. Kein Status dieser beiden Compute-Zweige darf auf den anderen übertragen werden.

## 6. Lokale Interfaceprobe

Für

\[
A=\{(a,b,c)\in\mathbf Z^3:a\equiv b\equiv c\pmod5\}
\subset B=\mathbf Z^3
\]

wurde die Spaltenmatrix

\[
M=
\begin{pmatrix}
1&0&0\\
1&5&0\\
1&0&5
\end{pmatrix}
\]

mit SymPy geprüft. Ergebnis:

\[
\det M=25,\qquad
\operatorname{SNF}(M)=\operatorname{diag}(1,5,5),\qquad
\operatorname{rank}_{\mathbf F_5}(M\bmod5)=1.
\]

Damit ist \(B/A\simeq(\mathbf Z/5)^2\) und \(d_5(B/A)=2\); im vollständig gespaltenen Dreizweigmodell stimmt das notwendige "minus eins" \(b-1=2\) mit der lokalen Kopfdimension überein. Dies ist nur ein Regressions-/Interfacebeispiel, kein Hecke- oder HCT-Beweis.

## 7. Zentrale Rangfolge

1. **Frey-lokaler Multiplizitätssatz für \(\mu_{E,q}\).** Kleinste bekannte hinreichende β-Pflicht; gesucht ist eine quantitative Spezialfaser-/Lift-Obergrenze plus gewichtete Familienaggregation.
2. **q=3863 als begrenzter Einzelanker.** Kurzfristig verifizierbar, falls echte Artefakte und Stage-4-PASS erscheinen; ohne Familienwirkung.
3. **GRH plus Hecke-Differenzidealnorm und Orbitgrad.** Mathematisch starker bedingter β-Weg, aber mit Rankin-Selberg-GRH und offenem \(r_Q\)-Wachstum beziehungsweise einem neuen lokalen Transfer.
4. **Globales SQG/NCI/CID.** Stärker und gröber als der lokale Kopf; nur weiterverfolgen, wenn ein wirklicher Hecke-spezifischer Übergang die bekannten Gegenmodelle umgeht.
5. **α-Skalenbrücke.** Separater Weg. Selbst \(\beta\) liefert nicht \(\alpha\); erforderlich bleibt eine uniforme Zell-/Leiterskalenrelation oder ein direkter α-Ansatz.

## 8. Falsifikations-, Stop- und Wechselregeln

- Ein Literaturkandidat wird sofort ausgesondert, wenn er nur Tangentialdimension, CI/Gorensteinheit, einen kleinen Trenner oder globalen Grad kontrolliert, aber keine obere Schranke für \(\mu_{E,q}\) beziehungsweise seine gewichtete Summe liefert.
- Der q=3863-Pfad erhält ohne Cache, Hash-/Provenienzbindung, unabhängigen Replay und Stage-4-PASS keinen mathematischen Rang. Auch ein PASS endet beim festen Datenpunkt.
- Aus einem GRH-Trenner allein wird kein β-Schluss gezogen. Fehlt \(r_Q\)-Wachstum oder ein lokaler Multiplizitätstransfer, bleibt die Route bedingt offen.
- Aus \(\beta\), \(\max b=o(\log N)\) oder wachsender Zellendimension wird kein α-Schluss gezogen.
- Bei widersprüchlichen Datums-, Status- oder Provenienzfeldern gilt fail-closed der schwächste belegte Status.

## 9. Buchung

Gebucht werden die neue Routenrangfolge, die Literatur-Lücke, die korrigierte Compute-Klassifikation und die bestandene kleine Interfaceprobe.

Nicht gebucht werden LSQG, ein neuer familienuniformer Multiplizitätssatz, ein q=3863-Datenpunkt, ein Single-Seed-Ergebnis, unbedingtes oder bedingungsloses β, α oder abc.
