# K2 — Quotientenwirkung und checkpointbarer Krylov-Träger

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-26 20:05 CEST
**Status:** Für eine beliebige unitale, nicht notwendig treue Wirkung der
tatsächlichen residualen Hecke-Bildalgebra liefert jeder
provenienzgebundene und verifizierte Wort-/Krylov-Transcript vom Rang
\(r_{\mathrm{tr}}\) die gerichtete Korankobergrenze
\[
d_q(B/A)\leq R-r_{\mathrm{tr}}.
\]
Ein vollständiger Aktionsmatrixträger und ein Abschluss der erzeugten
Algebra sind für diese partielle Schranke nicht nötig. Für
\(q=3863\) auf einem \(288\)-dimensionalen Zielmodul hat jeder
monogene Krylov-Quotient Grad höchstens \(288<3863\); bereits eine
q-Frobenius-Iteration hat dort den Nilradikal als Kern.

**Claim-Grenze:** Der Satz ist ein abstrakter Akzeptanz- und
Dimensionssatz. Im vorhandenen Reyssat-Korpus fehlt weiterhin eine
hashgebundene tatsächliche Zielwirkung beziehungsweise ein verifizierbarer
Übergangsoracle. Es wurde kein tatsächlicher \(q=3863\)-Krylov-Vektor
materialisiert, kein Compute-Retry gestartet und keine Queue verändert.
Der Transcript-Quotient ist ohne Treue- und Vollerzeugungsnachweis nicht das
vollständige Residualbild und sein Charakter-Nilpotenten-Profil nicht dessen
vollständiges Profil. SQG, β, α und abc bleiben offen; kein Paper-Build,
Upload, Release oder Registerbooking.

## 1. Sichtbare Korrektur der bisherigen Eingangsbedingung

> **NACHTRAG [C 2026-08-26 — TREUE IST FÜR DIE GERICHTETE
> KORANKOBERGRENZE NICHT ERFORDERLICH]:** Die frühere
> Aktionsmatrixnotiz verlangte für die partielle Hülle einen treu
> typisierten Träger und erklärte eine nichttreue Quotientenwirkung dafür
> als unzureichend. Diese Einschränkung war zu stark. Richtig ist: Treue
> wird nur benötigt, wenn die konkrete Aktionsalgebra mit einer
> entsprechenden Unteralgebra des tatsächlichen Residualbilds identifiziert
> werden soll. Für die Richtung
> \(d_q(B/A)\leq R-r_{\mathrm{tr}}\) genügt jede unitale
> Quotientenwirkung mit belegter Herkunft aus dem tatsächlichen Bild.
> Vollerzeugung bleibt zusätzlich nötig, um Gleichheit und das vollständige
> Profil zu erhalten.

Diese Korrektur ändert keine frühere Vollbildaussage. Sie schwächt nur den
Datenträger, der eine möglicherweise grobe, aber richtige
Korankobergrenze zertifizieren kann.

## 2. Quotientendimensionssatz

Sei

\[
k=\mathbb F_q,
\qquad
C_q=\operatorname{im}(A/qA\longrightarrow B/qB),
\qquad
R=\operatorname{rank}_{\mathbb Z}B,
\]

und sei

\[
\rho:C_q\longrightarrow\operatorname{End}_k(V)
\tag{1}
\]

ein unitaler Algebra-Homomorphismus. Injektivität wird nicht angenommen.
Für tatsächlich aus \(C_q\) stammende Elemente
\(x_1,\ldots,x_t\) setze

\[
T_j=\rho(x_j),
\qquad
C(T)=k[T_1,\ldots,T_t].
\tag{2}
\]

Dann ist \(C(T)\) ein Quotient der von den \(x_j\) in \(C_q\)
erzeugten Unteralgebra. Daher gilt

\[
\boxed{\dim_k C(T)\leq\dim_k C_q.}
\tag{3}
\]

Die bereits bewiesene Residualbildformel lautet

\[
d_q(B/A)=R-\dim_k C_q.
\tag{4}
\]

Jede zertifizierte untere Schranke \(r\leq\dim_k C(T)\) liefert damit

\[
\boxed{
d_q(B/A)
=R-\dim_k C_q
\leq R-\dim_k C(T)
\leq R-r.
}
\tag{5}
\]
Die Ungleichungsrichtung ist entscheidend: Eine nichttreue Darstellung
kann Dimension verlieren und deshalb nur eine schwächere, also größere
rechte Seite erzeugen. Sie kann die Obergrenze dadurch nicht fälschlich
verschärfen.

## 3. Allgemeiner synchronisierter Worttranscript

Wähle Seeds \(v_1,\ldots,v_a\in V\) und Wörter
\(w_0,\ldots,w_{n-1}\) in den Operatoren. Zu jedem Wort gehört die
synchronisierte Spalte

\[
y_i=
\bigl(w_i(T)v_1,\ldots,w_i(T)v_a\bigr)
\in V^{\oplus a}.
\tag{6}
\]

Die Abbildung

\[
\Phi:C(T)\longrightarrow V^{\oplus a},
\qquad
z\longmapsto(zv_1,\ldots,zv_a)
\tag{7}
\]

ist \(k\)-linear, und alle Spalten (6) liegen in ihrem Bild. Ist
\(r_{\mathrm{tr}}\) der exakte Rang dieser Spalten, so folgt

\[
r_{\mathrm{tr}}
\leq\dim_k\operatorname{im}\Phi
\leq\dim_k C(T)
\leq\dim_k C_q.
\tag{8}
\]

Aus (5) ergibt sich unmittelbar

\[
\boxed{d_q(B/A)\leq R-r_{\mathrm{tr}}.}
\tag{9}
\]

Jeder bereits verifizierte linear unabhängige Präfix ist damit ein gültiger
Checkpoint. Weder die erste Abhängigkeit noch der algebraische Abschluss
muss abgewartet werden, um (9) zu buchen. Ein weiterer unabhängig
verifizierter Transcriptvektor erhöht den Rang und schärft die rechte Seite
monoton.

Die Synchronisierung in (6) ist wesentlich. Einzelränge verschiedener
Seeds dürfen nicht addiert werden, weil ihre Auswertungsräume Bilder
derselben Algebra sind und sich überlappen können. Der Rang der
synchronisierten Spalten kann jedoch größer als jeder Einzelrang sein und
bleibt durch (8) korrekt beschränkt.

## 4. Einoperator-Krylov-Zertifikat

Für einen Operator \(T\) und einen von null verschiedenen Seed \(v\)
betrachte

\[
v,Tv,T^2v,\ldots.
\]

Sei \(r_v\) der Index der ersten linearen Abhängigkeit. Dann sind
\(v,\ldots,T^{r_v-1}v\) unabhängig, und es existiert eine eindeutige monische
Relation

\[
\mu_{T,v}(T)v=0,
\qquad
\deg\mu_{T,v}=r_v.
\tag{10}
\]

Das Polynom \(\mu_{T,v}\) ist das Vektor-Minimalpolynom. Die Auswertung
\(k[x]\to V\), \(f\mapsto f(T)v\), identifiziert den zyklischen
Transcriptmodul mit

\[
k[x]/(\mu_{T,v}).
\tag{11}
\]

Damit gilt

\[
r_v
=\dim_k k[x]/(\mu_{T,v})
\leq\dim_k k[T]
\leq\dim_k C_q,
\tag{12}
\]

und folglich \(d_q(B/A)\leq R-r_v\). Für mehrere Seeds wird dasselbe
Argument auf den synchronisierten Vektor
\((v_1,\ldots,v_a)\) unter der diagonalen Wirkung von \(T\) angewandt.
Sein Krylov-Rang ist der Grad des kleinsten gemeinsamen annihilierenden
Polynoms und darf wiederum nicht durch die Summe der Einzelgrade ersetzt
werden.

## 5. Eine q-Frobenius-Iteration im monogenen Quotienten

Sei

\[
Q_v=k[x]/(\mu_{T,v}),
\qquad
r_v=\dim_k Q_v.
\]

Für jede endlichdimensionale kommutative Algebra der Dimension \(r_v\)
hat der Nilradikal Nilpotenzindex höchstens \(r_v\). Gilt \(q\geq r_v\),
so tötet deshalb bereits der q-Frobenius

\[
F:Q_v\longrightarrow Q_v,
\qquad z\longmapsto z^q,
\tag{13}
\]

jeden nilpotenten Anteil. Umgekehrt ist jedes Element von \(\ker F\)
nilpotent. Also

\[
\boxed{\ker F=\operatorname{Nil}(Q_v).}
\tag{14}
\]

Rang und Nullität von (13) liefern damit die Dimension des reduzierten
Quotienten und die Nilradikaldimension des **Transcript-Quotienten**.
Wenn sogar \(q>r_v\) gilt, ist zusätzlich die übliche Ableitungsformel

\[
\dim_k(Q_v/\operatorname{Nil}(Q_v))
=\deg\frac{\mu_{T,v}}{\gcd(\mu_{T,v},\mu_{T,v}')}
\tag{15}
\]

ohne rein inseparablen Grenzfall anwendbar. Dieses Profil ist ohne Treue
und Vollerzeugung ausdrücklich nicht mit dem vollständigen Profil von
\(C_q\) gleichzusetzen.

## 6. Spezialisierung auf Reyssat \(q=3863\)

Auf einem \(m\)-dimensionalen Modul teilt jedes Vektor-Minimalpolynom das
Operator-Minimalpolynom; daher ist sein Grad höchstens \(m\). Das gilt auch
für einen synchronisierten Seed-Tupel unter derselben diagonalen
Operatorwirkung. Für den vorgesehenen Reyssat-Zielträger folgt

\[
r_v\leq m=288<3863=q.
\tag{16}
\]

Somit genügt für jeden später tatsächlich materialisierten monogenen
Krylov-Quotienten genau eine q-Frobenius-Iteration, um dessen Nilradikal zu
bestimmen. Dies verbessert die frühere rohe Vollalgebraschranke von
höchstens zwei Iterationen, weil der Krylov-Quotient höchstens Modul- und
nicht Matrizenraumdimension besitzt.

Gleichung (16) erzeugt keine Zielaktion. Der bestehende markierte
Frey-Charakter kann höchstens die triviale eindimensionale Hülle
\(d_q\leq R-1\) liefern; er bestimmt weder die restlichen
\(287\) Richtungen noch das tatsächliche Residualbildprofil. Ein
beweisrelevanter Fortschritt benötigt daher einen tatsächlichen
Operatororacle und genügend unabhängige Krylov-Checkpoints.

## 7. Minimaler zukünftiger Datenvertrag

Ein zulässiger tatsächlicher Transcript muss mindestens binden:

1. Primzahl, Zielmodul, Basishash und die Provenienz der Faktorisierung der
   Wirkung durch das tatsächliche Residualbild \(C_q\);
2. Bezeichnung und Provenienzhash jedes guten Heckeoperators sowie einen
   reproduzierbaren Aktions- oder Übergangsoracle;
3. Hashes aller von null verschiedenen Seeds;
4. synchronisierte Wort- oder Potenzlabels, ausgegebene Vektoren und den
   exakten Rang jedes akzeptierten Präfixes;
5. bei der ersten Abhängigkeit die Relation und das monische
   Vektor-Minimalpolynom;
6. ein explizites Flag zwischen partieller Quotientenobergrenze, exakter
   Aktionsbilddimension und Gleichheit mit dem vollständigen Residualbild.

Ein vollständiger \(288\times288\)-Matrixdump ist für (9) nicht
erforderlich. Checkpointbare Übergänge genügen, sofern jeder Übergang
unabhängig nachgerechnet und seine tatsächliche Hecke-Provenienz gebunden
werden kann. Der vorhandene Korpus erfüllt diese Bedingung noch nicht.

## 8. Vorregistrierung, sichtbarer Erstfehler und Replay

Der vor dem wissenschaftlichen Fixture-Lauf fixierte Vertrag band drei
Vorgängerartefakte, vier feste Polynomprofile, 648 exhaustive
\(2\times2\)-Matrix-/Seed-Fälle und die vollständige Claim-Grenze. Der
erste Lauf erreichte die Fixtures nicht: Der Prüfer erwartete bei jedem
heterogenen Vorgänger pauschal ein Feld `status=PASS`, während der
erfolgreiche negative Reyssat-Bereitschaftsaudit seinen Erfolg durch
`all_pass=true` und 89/89 Checks ausdrückt und absichtlich kein
`status`-Feld besitzt.

Dieser Fehllauf ist unverändert bewahrt. Vor der Reparatur wurde Nachtrag A
festgeschrieben. Er erlaubt ausschließlich pfadspezifische
Erfolgsprädikate und verbietet Änderungen an Mathematik, Fixtures,
Schwellen und Claim-Grenze. Der zweite Lauf bestand anschließend

- 15/15 Sachchecks,
- 4/4 feste reduzierte, nilpotente, gemischte und irreduzible Profile,
- 648/648 exhaustive Fälle über allen \(2\times2\)-Matrizen und
  von null verschiedenen Seeds über \(\mathbb F_3\),
- 12/12 gerichtete Falschmutationen sowie
- 1/1 Claim-Grenzenmutation.

Der unmittelbare Wiederholungslauf erzeugte byteidentisch denselben
Ergebnis-Hash. Zu den Schärfefixtures gehören ein nichtzyklischer Seed mit
Krylov-Grad zwei bei Aktionsalgebradimension vier sowie zwei Seeds mit
Einzelgraden zwei und zwei, aber synchronisiertem Rang drei. Damit wird
insbesondere das unzulässige Addieren von Einzelrängen verworfen.

Der getrennte Academic-Writing-Review des zusammenhängenden Prosagangs
meldete `issue_count=0`. Diese Prüfung betrifft nur Absatzlogik und
Sprachfluss; sie erweitert die mathematische Evidenz nicht.

## 9. Artefakte

**Basisvertrag:**
`_compute-contracts/K2_KRYLOV_QUOTIENT_CARRIER_V1_2026-08-26.json`
SHA-256:
`04969eb17671a5bd6fba03d9152c6babc0af0853f8c27d2a7f953a2a1e6d6abf`

**Nachtrag-A-Scope / Ausführungsbindung:**
`_compute-contracts/K2_KRYLOV_QUOTIENT_CARRIER_V1_AMENDMENT_A_SCOPE_2026-08-26.json`
SHA-256:
`e23f8cb0b516c07dbb17bd25e58be43bac36dad742b5cb2ebaadaa3d2ba380b5`
`_compute-contracts/K2_KRYLOV_QUOTIENT_CARRIER_V1_AMENDMENT_A_EXECUTION_BINDING_2026-08-26.json`
SHA-256:
`13ef5020087d0019896fe47f893e695f5fa30e054bae264698cba4a6a8b12806`

**Prüfer:**
`_scripts/verify_k2_krylov_quotient_carrier.py`
SHA-256:
`d0dcbec28f906027cc720482b4ecad85e613f2f03b34bc3285144a3d99980d00`

**Bewahrter Erstfehler:**
`_results/k2_krylov_quotient_carrier_verify_2026-08-26_FIRST_RUN_FAIL.json`
SHA-256:
`b8e8f62fc08fac3a174d04ddd84e2c31dfc333cb6fb5af93f278cc1c88ef35ad`

**PASS-Ergebnis:**
`_results/k2_krylov_quotient_carrier_verify_2026-08-26.json`
SHA-256:
`30976c0787efdfaff3b2b6045aeb2cee4dcb3d7eb943ed77dde4352c3c38abca`

## 10. Verdikt

    NONFAITHFUL_ACTUAL_IMAGE_QUOTIENT_SUFFICES_FOR_DIRECTED_CORANK_UPPER_BOUND;
    VERIFIED_SYNCHRONIZED_TRANSCRIPT_RANK_IS_A_MONOTONE_DIMENSION_CARRIER;
    INDIVIDUAL_SEED_RANKS_MUST_NOT_BE_SUMMED;
    FULL_ACTION_MATRIX_AND_CLOSURE_NOT_REQUIRED_FOR_PARTIAL_BOUND;
    Q3863_M288_MONOGENIC_TRANSCRIPT_NEEDS_ONE_FROBENIUS_ITERATION;
    ACTUAL_Q3863_TRANSITION_ORACLE_AND_PROVENANCE_STILL_MISSING;
    FULL_RESIDUAL_PROFILE_SQG_BETA_ALPHA_AND_ABC_OPEN
