# K2 — Aktionsmatrixträger schließt Bildalgebra und Frobeniusprofil endlich

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-26 18:34 CEST
**Status:** Ein hashgebundener treuer Zielträger mit endlich vielen
paarweise kommutierenden Hecke-Aktionsmatrizen genügt, um die von diesen
Operatoren erzeugte residuelle Bildalgebra, eine Multiplikationstafel und
ihr stabilisiertes Charakter-Nilpotenten-Profil durch exakte endliche
Linearalgebra zu rekonstruieren. Eine separat angelieferte
Multiplikationstafel ist nicht nötig. Für den Reyssat-Parameter
\(q=3863\) und einen \(288\)-dimensionalen Zielträger sind im
schlechtesten Fall höchstens zwei q-Frobenius-Iterationen erforderlich.

**Claim-Grenze:** Rekonstruiert wird exakt die Algebra des gelieferten
Operatorentupels. Ihre Gleichheit mit dem vollständigen tatsächlichen
HCT-Hecke-Bild verlangt weiterhin einen externen Träger- und
Erzeugungsnachweis. Ohne diesen Nachweis liefert ein als Teilalgebra des
tatsächlichen Bildes typisiertes Tupel nur eine gerichtete
Korankobergrenze. Es wurden keine Reyssat-Aktionsmatrizen gelesen, kein
\(q=3863\)-Lauf neu gestartet und keine Queue verändert. SQG, β, α und
abc bleiben offen; kein Paper-Build, Upload, Release oder
Registerbooking.

## 1. Gebundener Aktionsmatrixträger

Sei

\[
k=\mathbb F_q,\qquad V=k^m,
\]

und seien

\[
T_1,\ldots,T_r\in\operatorname{End}_k(V)
\]

paarweise kommutierende Matrizen. Definiere die unitale erzeugte
Bildalgebra

\[
C(T):=k[T_1,\ldots,T_r]\subseteq\operatorname{End}_k(V)
\tag{1}
\]

und

\[
D_T:=\dim_k C(T).
\tag{2}
\]

Die Einbettung in den Matrizenring macht die Darstellung von \(C(T)\)
treu. Ob diese konkrete Algebra bereits das vollständige tatsächliche
Residualbild \(C_q\) ist, ist eine zusätzliche arithmetische
Provenienzfrage. Der folgende Abschluss gilt unabhängig davon exakt für
das gelieferte Tupel.

## 2. Endliche Abschlussfiltration

Setze

\[
W_0=kI_m
\]

und rekursiv

\[
W_{n+1}
=W_n+\sum_{j=1}^{r}T_jW_n.
\tag{3}
\]

### Satz 1 — Gradbeschreibung

Für jedes \(n\geq0\) ist \(W_n\) genau der \(k\)-lineare Spann aller
Monome

\[
T_1^{a_1}\cdots T_r^{a_r},
\qquad
a_1+\cdots+a_r\leq n.
\tag{4}
\]

**Beweis.** Für \(n=0\) ist dies die Definition von \(W_0\). Ist die
Behauptung für \(n\) richtig, so fügt Multiplikation mit \(T_j\) genau
Monome hinzu, deren Gesamtgrad höchstens \(n+1\) ist. Umgekehrt besitzt
jedes nichtkonstante Monom vom Grad höchstens \(n+1\) mindestens einen
Faktor \(T_j\); nach dessen Abspaltung liegt der Rest in \(W_n\).
Kommutativität erlaubt die feste Monomordnung. Damit folgt die Behauptung
induktiv. \(\square\)

### Satz 2 — effektiver Abschluss

Ist

\[
W_n=W_{n+1},
\tag{5}
\]

so gilt bereits

\[
W_n=C(T).
\tag{6}
\]

Insbesondere ist

\[
\boxed{W_{D_T-1}=C(T).}
\tag{7}
\]

**Beweis.** Aus (5) folgt \(T_jW_n\subseteq W_n\) für jedes \(j\).
Da \(I_m\in W_n\), enthält \(W_n\) damit alle Wörter in den
Generatoren und folglich \(C(T)\). Die umgekehrte Inklusion ist aus der
Konstruktion klar. Vor der Stabilisierung ist jede Inklusion
\(W_n\subsetneq W_{n+1}\) strikt und erhöht die Dimension mindestens um
eins. Aus \(\dim W_0=1\) und \(\dim C(T)=D_T\) folgen höchstens
\(D_T-1\) echte Wachstumsstufen. \(\square\)

Weil \(C(T)\) ein Unterraum von \(\operatorname{End}_k(V)\) ist, gilt
zusätzlich die rohe, aber vollständig effektive Schranke

\[
1\leq D_T\leq m^2.
\tag{8}
\]

Damit terminiert die Aktionsmatrixrekonstruktion ohne heuristische
Wortlängengrenze.

## 3. Multiplikationstafel aus den Aktionsmatrizen

Wähle aus der Filtration eine linear unabhängige Matrixbasis

\[
B_1=I_m,B_2,\ldots,B_{D_T}
\tag{9}
\]

von \(C(T)\). Für jedes Paar \(a,b\) liegt das gewöhnliche Matrixprodukt
\(B_aB_b\) wieder in \(C(T)\). Wegen der linearen Unabhängigkeit gibt es
eindeutige Strukturkonstanten

\[
B_aB_b
=\sum_{c=1}^{D_T}\mu_{ab}^{c}B_c,
\qquad
\mu_{ab}^{c}\in k.
\tag{10}
\]

Sie werden durch Vektorisierung der Matrizen und exakte Gaußelimination
über \(\mathbb F_q\) gewonnen. Gleichung (10) ist bereits die vollständige
Multiplikationstafel. Ein Zertifikat kann daher die folgenden Daten
unabhängig binden und erneut rekonstruieren:

1. Primzahl \(q\), Zielbasishash und Zieldimension \(m\);
2. Operatorbezeichnungen, Hecke-Primzahlen, Matrixeinträge und Einzelhashes;
3. paarweise Kommutativität der gelieferten Operatoren;
4. Basiswörter, Basishash und lineare Unabhängigkeit;
5. Abschluss \(T_jB_a\in\langle B_1,\ldots,B_{D_T}\rangle\);
6. alle \(D_T^2\) Produktrekonstruktionen aus (10);
7. Einheit, Kommutativität und Assoziativität der rekonstruierten Tafel.

Eine Quelle muss somit keine eigenständige Multiplikationstafel erzeugen
oder transportieren. Echte eingeschränkte Aktionsmatrizen samt
Trägerprovenienz reichen aus; die Tafel ist ein deterministisches
Folgeartefakt.

## 4. Frobeniusprofil direkt aus dem Abschluss

Sei \(N=\operatorname{Nil}(C(T))\) und

\[
n_T=\min\{n\geq0:q^n\geq D_T\}.
\tag{11}
\]

Der \(q^{n_T}\)-Potenzoperator

\[
F_T:C(T)\longrightarrow C(T),
\qquad
x\longmapsto x^{q^{n_T}},
\tag{12}
\]

ist wegen Kommutativität und Charakteristik \(q\) eine
\(\mathbb F_q\)-lineare Abbildung. Für jede endlichdimensionale
kommutative Algebra der Dimension \(D_T\) gilt \(N^{D_T}=0\).
Deshalb tötet (12) jedes nilpotente Element. Umgekehrt ist jedes Element
im Kern von (12) per Definition nilpotent. Somit

\[
\boxed{\ker F_T=N.}
\tag{13}
\]

Der reduzierte Quotient \(C(T)/N\) ist endlich étale. Seine
\(\mathbb F_q\)-Dimension ist die Zahl \(c_T\) der geometrischen
Algebracharaktere. Rang-Nullität liefert daher

\[
\boxed{
c_T=\operatorname{rank}F_T,\qquad
\nu_T=\dim N=\operatorname{nullity}F_T,\qquad
D_T=c_T+\nu_T.
}
\tag{14}
\]

Die Matrix von \(F_T\) entsteht ohne Faktorisierung: Für jedes
Basisglied \(B_a\) wird die Matrixpotenz
\(B_a^{q^{n_T}}\) berechnet und wieder in der Basis (9) entwickelt.

## 5. Vollbild und monotone Teilbildhülle

Nehme nun an, der Zielträger sei als treue Darstellung des tatsächlichen
Residualbildes

\[
C_q=\operatorname{im}(A/qA\longrightarrow B/qB)
\tag{15}
\]

typisiert und jedes \(T_j\) stamme aus diesem Bild. Dann gilt

\[
C(T)\subseteq C_q.
\tag{16}
\]

Mit \(R=\operatorname{rank}_{\mathbb Z}B\) folgt selbst ohne
Vollerzeugungsnachweis die gerichtete Hülle

\[
\boxed{
d_q(B/A)
=R-\dim C_q
\leq R-D_T.
}
\tag{17}
\]

Das Hinzufügen weiterer echter Heckeaktionen kann \(D_T\) nur erhöhen
und die rechte Seite von (17) nur verkleinern. Diese Monotonie erlaubt
einen adaptiven Datenträger: Operatoren werden so lange ergänzt, bis die
erzeugte Algebra stabil ist oder bereits eine beweisfähige
Korankobergrenze erreicht ist.

Erst ein externer Nachweis

\[
C(T)=C_q
\tag{18}
\]

wertet (17) zur Gleichheit auf und identifiziert
\((c_T,\nu_T)\) mit dem vollständigen tatsächlichen
\((c_q,\nu_q)\). Eine bloße Frey-Linie oder eine nicht als treu typisierte
Quotientendarstellung reicht weder für (17) noch für (18).

Für die bestehende Zweigmassenhülle bedeutet (17): Bei treuer
Teilbildtypisierung ist bereits

\[
\operatorname{Mass}_E
\leq
\sum_{q\in Q_\tau(E)}
\bigl(R_E-D_{T,E,q}+1\bigr)\log q
\tag{19}
\]

eine gültige gerichtete obere Hülle. Eine familienuniforme
Sublogarithmizität der rechten Seite wird hier nicht bewiesen.

## 6. Explizite Reyssat-Frobeniusgrenze

Für den fehlenden Reyssat-Zielträger sind

\[
q=3863,\qquad m=288.
\]

Aus (8) folgt

\[
D_T\leq288^2=82944.
\]

Die exakte Arithmetik

\[
3863<82944<3863^2=14922769
\tag{20}
\]

liefert

\[
\boxed{n_T\leq2.}
\tag{21}
\]

Sobald echte \(288\times288\)-Aktionsmatrizen vorliegen, genügt daher im
schlechtesten Fall der \(q^2\)-Potenzoperator für das stabilisierte
Charakter-Nilpotenten-Profil. Ist die erzeugte Algebra bereits von
Dimension höchstens \(3863\), genügt sogar eine q-Frobenius-Iteration.
Diese Schranke reduziert die spätere Auswertung, erzeugt aber die derzeit
fehlenden Aktionsmatrizen nicht.

## 7. Präzisierter minimaler Datenträger

Der frühere Bereitschaftsaudit forderte eine Multiplikationstafel oder ein
äquivalentes Basis-/Aktionszertifikat. Die vorstehenden Sätze präzisieren
das Minimum:

1. eine hashgebundene q-stabile Zielbasis mit treuer Trägertypisierung;
2. wenigstens eine darauf eingeschränkte echte gute Heckeaktionsmatrix
   samt Operator- und Provenienzhash;
3. weitere solche Matrizen nur bis zum algebraischen Abschluss oder bis
   zu einer hinreichenden gerichteten Korankhülle;
4. deterministische Rekonstruktion von Basis, Strukturkonstanten und
   Frobeniusmatrix;
5. unabhängiger Readback von \(D_T,c_T,\nu_T\) und dem Flag, ob nur
   (17) oder die Vollbildgleichheit (18) beansprucht wird.

Der Datenengpass wird damit enger: Eine vorab erzeugte
Multiplikationstafel ist kein Eingang mehr. Unverändert offen sind die
q-stabile Zielbasis, mindestens eine echte eingeschränkte Heckeaktion und
deren Trägerprovenienz. Der verbrauchte V4-Canary wurde nicht wiederholt.

## 8. Statischer Replay

Der vor dem vollständigen Fixture-Lauf fixierte Prüfer verwendet keine
externen Abhängigkeiten. Er rekonstruiert sechs feste kommutative
Aktionsalgebren:

- eine Skalaralgebra auf einem dreidimensionalen Modul;
- vier gespaltene Punkte mit einem Trenner;
- \(\mathbb F_2[\varepsilon]/(\varepsilon^4)\);
- \(\mathbb F_4\) als zweidimensionale \(\mathbb F_2\)-Algebra;
- \(\mathbb F_3\times
  \mathbb F_3[\varepsilon]/(\varepsilon^2)\);
- eine gespaltene Vierpunktalgebra mit zwei Generatoren.

Der Replay besteht 15/15 Sachchecks, alle 62
Produktrekonstruktionen, alle 228 Strukturassoziativitätschecks und
12/12 gezielte Falschmutationen. Insbesondere verwirft er einen zu
frühen Abschluss, einen zu kleinen Frobeniusexponenten, das Verwechseln
geometrischer mit \(\mathbb F_q\)-rationalen Charakteren, das Ersetzen
der Algebradimension durch die Moduldimension und den unzulässigen
Vollbildclaim eines unvollständigen Tupels. Ein unveränderter
Wiederholungslauf erzeugt byteidentisch dasselbe Ergebnis.

Der deterministische Academic-Writing-Review des zusammenhängenden
Argumentabrisses meldet 0 Probleme. Diese Prüfung betrifft nur die
Absatzlogik und ist kein mathematischer Evidenzbaustein.

## 9. Artefakte

**Vertrag:**
_compute-contracts/K2_ACTION_MATRIX_CARRIER_CLOSURE_V1_2026-08-26.json
SHA-256:
05576e9478f018ac6c9b83fff3f467695ccb3c38f4c791bd9f52342ec76e1f71

**Prüfer:**
_scripts/verify_k2_action_matrix_carrier_closure.py
SHA-256:
f34a90fca98355bd640812ab5a3ef10f4c17b2daaea3e6df7a0a2ab2a02e8c3d

**Ergebnis:**
_results/k2_action_matrix_carrier_closure_verify_2026-08-26.json
SHA-256:
c6c13b46e96f16b149ea78620e37bc2993e2f60d34363869d8824cd393444b02

## 10. Verdikt

    SUPPLIED_COMMUTING_ACTION_TUPLE_FINITE_CLOSURE_PROVED;
    ACTION_MATRICES_RECONSTRUCT_MULTIPLICATION_TABLE_PROVED;
    STABILIZED_FROBENIUS_PROFILE_FROM_ACTIONS_PROVED;
    REYSSAT_Q3863_M288_FROBENIUS_ITERATIONS_AT_MOST_TWO_PROVED;
    PARTIAL_TRUE_IMAGE_TUPLE_GIVES_MONOTONE_CORANK_UPPER_BOUND;
    FULL_HCT_IMAGE_EQUALITY_ACTUAL_ACTION_DATA_SQG_BETA_ALPHA_AND_ABC_OPEN
