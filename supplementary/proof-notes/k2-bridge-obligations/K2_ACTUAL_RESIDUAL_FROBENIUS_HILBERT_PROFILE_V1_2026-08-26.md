# K2 — Frobenius-Kernzertifikat und lokale Hilbert-Hülle des tatsächlichen Residualbilds

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-26 15:20 CEST
**Status:** Der Charakter-Nilpotenten-Split des tatsächlichen Residualbilds
ist durch endliche lineare Algebra über \(\mathbb F_q\) exakt
zertifizierbar. Für eine endliche kommutative \(\mathbb F_q\)-Algebra
\(C\) der Dimension \(D\) ist der Nilradikal genau der Kern von
\(x\mapsto x^{q^n}\), sobald \(q^n\geq D\); der Rang dieser Abbildung ist
die Zahl der geometrischen Residualcharaktere. Die positiven lokalen
Hilbert-Schichten ergeben die Nilradikaldimension exakt und liefern über
Tangentialdimension und Loewy-Länge eine gerichtete obere Hülle für den
Orderkorank.
**Claim-Grenze:** Der Satz liest keine tatsächliche HCT-Hecke-Algebra und
beweist keine familienuniforme Kleinheit des gewonnenen Profils. SQG, β,
α und abc bleiben offen. Kein Paper-Build, Upload, Release oder
Registerbooking.

## 1. Ausgangspunkt

Sei

\[
A\subseteq B
\]

eine unitale kommutative Vollranginklusion freier \(\mathbb Z\)-Moduln mit

\[
R=\operatorname{rank}_{\mathbb Z}B.
\]

Für eine Primzahl \(q\) bezeichne

\[
C_q=\operatorname{im}(A/qA\longrightarrow B/qB)
\]

das tatsächliche residuelle Bild und

\[
D_q=\dim_{\mathbb F_q}C_q.
\]

Der vorausgehende Profilsatz beweist exakt

\[
d_q(B/A)=R-D_q=R-c_q-\nu_q,
\tag{1}
\]

wobei \(c_q\) die Zahl geometrischer Residualcharaktere und \(\nu_q\) die
Nilradikaldimension des tatsächlichen Bildes ist. Offen war insbesondere
eine faktorisierungsfreie endliche Zertifizierung des Splits
\(D_q=c_q+\nu_q\) und eine geometrisch interpretierbare untere Hülle für
\(\nu_q\).

## 2. Stabilisierung des q-Frobenius

Sei zunächst \(C\) eine beliebige endliche kommutative
\(\mathbb F_q\)-Algebra der Dimension \(D\), und setze

\[
\Phi:C\longrightarrow C,\qquad \Phi(x)=x^q.
\]

Da die Charakteristik \(q\) ist und \(a^q=a\) für
\(a\in\mathbb F_q\), ist \(\Phi\) eine \(\mathbb F_q\)-lineare Abbildung.
Sei \(N=\operatorname{Nil}(C)\). Als nilpotentes Ideal einer
endlichdimensionalen Algebra liegt \(N\) im Jacobsonradikal.

Die Kette

\[
N\supseteq N^2\supseteq N^3\supseteq\cdots
\]

fällt an jedem nichtnullen Schritt strikt: Aus \(N^{j+1}=N^j\) würde durch
Nakayama \(N^j=0\) folgen. Wegen \(\dim C=D\) erhält man deshalb

\[
N^D=0.
\tag{2}
\]

Wähle nun

\[
n_0=\min\{n\geq0:q^n\geq D\}.
\tag{3}
\]

Aus (2) folgt \(x^{q^{n_0}}=0\) für jedes \(x\in N\), also
\(N\subseteq\ker\Phi^{n_0}\). Umgekehrt ist jedes Element mit
\(x^{q^{n_0}}=0\) per Definition nilpotent. Daher gilt ohne weitere
Hypothese exakt

\[
\boxed{\ker\Phi^{n_0}=N.}
\tag{4}
\]

Insbesondere ist

\[
\nu:=\dim_{\mathbb F_q}N
=\operatorname{nullity}(\Phi^{n_0}).
\tag{5}
\]

## 3. Rang als Zahl geometrischer Charaktere

Der reduzierte Quotient \(C/N\) ist eine endliche reduzierte Algebra über
dem perfekten Körper \(\mathbb F_q\), also endlich étale. Nach Basiswechsel
zu \(\overline{\mathbb F}_q\) gilt

\[
(C/N)\otimes\overline{\mathbb F}_q
\cong\overline{\mathbb F}_q^{\,c},
\]

wobei \(c\) die Zahl der geometrischen Algebracharaktere bezeichnet.
Folglich

\[
c=\dim_{\mathbb F_q}(C/N)=D-\nu.
\tag{6}
\]

Mit (4) und dem Rang-Nullitätssatz folgt die faktorisierungsfreie Formel

\[
\boxed{
c=\operatorname{rank}_{\mathbb F_q}(\Phi^{n_0}),
\qquad
\nu=\operatorname{nullity}_{\mathbb F_q}(\Phi^{n_0}).
}
\tag{7}
\]

Für eine gegebene Multiplikationstafel von \(C\) wird die Matrix von
\(\Phi^{n_0}\) lediglich durch wiederholtes Quadrieren beziehungsweise
Potenzieren der Basisvektoren erzeugt. Weder eine Faktorisierung der Algebra
noch ein expliziter algebraischer Abschluss ist für (7) nötig.

## 4. Exakte lokale Hilbert-Zerlegung

Über \(\overline{\mathbb F}_q\) zerfällt die ganze Algebra in geometrisch
lokale Artin-Faktoren

\[
C\otimes\overline{\mathbb F}_q
=\prod_{i=1}^{c}C_i.
\]

Sei \(\mathfrak m_i\) das maximale Ideal von \(C_i\) und

\[
L_i=\min\{L\geq1:\mathfrak m_i^L=0\}
\]

seine Loewy-Länge. Definiere die lokalen Hilbert-Schichten

\[
h_{i,j}=\dim_{\overline{\mathbb F}_q}
\mathfrak m_i^j/\mathfrak m_i^{j+1}
\qquad(0\leq j<L_i).
\]

Dabei ist \(h_{i,0}=1\). Additivität der Dimension gibt exakt

\[
D=\sum_{i=1}^{c}\sum_{j=0}^{L_i-1}h_{i,j},
\tag{8}
\]

\[
\boxed{
\nu=\sum_{i=1}^{c}\sum_{j=1}^{L_i-1}h_{i,j}.
}
\tag{9}
\]

Setze

\[
e_i=\dim\mathfrak m_i/\mathfrak m_i^2.
\]

Für \(L_i\geq2\) ist \(h_{i,1}=e_i\). Jede weitere nichtverschwindende
Potenzschicht ist nach demselben Nakayama-Argument strikt, also
\(h_{i,j}\geq1\) für \(2\leq j<L_i\). Für \(L_i=1\) gilt \(e_i=0\).
Damit folgt die gerichtete Hülle

\[
\boxed{
\nu\geq
\eta(C):=
\sum_{i=1}^{c}
\bigl(e_i+\max\{L_i-2,0\}\bigr).
}
\tag{10}
\]

Gleichheit in (10) ist nicht allgemein: Breitere höhere Hilbert-Schichten
können zusätzliche Nilpotentenmasse tragen. Deshalb wird (10) nur in der
richtigen Richtung als untere Hülle für \(\nu\) verwendet.

## 5. Transfer auf den tatsächlichen Orderkorank

Wende (7)--(10) auf \(C_q\) an. Mit

\[
n_q=\min\{n:q^n\geq D_q\}
\]

folgt aus (1)

\[
\boxed{
d_q(B/A)
=R-\operatorname{rank}(\Phi_q^{n_q})
 -\operatorname{nullity}(\Phi_q^{n_q})
=R-c_q-\nu_q.
}
\tag{11}
\]

Aus der lokalen Hilbert-Hülle folgt zusätzlich

\[
\boxed{
d_q(B/A)\leq R-c_q-\eta(C_q).
}
\tag{12}
\]

Für die HCT-Zweigmassenhülle ergibt sich daher

\[
\operatorname{Mass}_E
\leq
\sum_{q\in Q_\tau(E)}
\bigl(R_E-c_{E,q}-\nu_{E,q}+1\bigr)\log q
\tag{13}
\]

und als schwächere, geometrisch geschichtete Hülle

\[
\operatorname{Mass}_E
\leq
\sum_{q\in Q_\tau(E)}
\bigl(R_E-c_{E,q}-\eta(C_{E,q})+1\bigr)\log q.
\tag{14}
\]

Eine familienuniforme \(o(\log N_E)\)-Schranke für die rechte Seite von
(13) oder bereits für (14) würde β schließen. Dieser asymptotische Satz
wird hier nicht bewiesen.

## 6. Abgrenzung zur früheren Tangentialbarriere

Die frühere Vandermonde-Barriere besitzt als **integrale Order** nur eine
relative Tangentialrichtung und ist sogar Gorenstein sowie eine
Hypersurface, während ihr Normalisierungsquotientenkopf beliebig groß wird.
Das widerspricht (10) nicht: Maßgeblich sind hier die Hilbert- und
Loewy-Daten des **tatsächlichen Residualbilds** \(C_q\), nicht die
Tangentialdimension der integralen Ausgangsorder. Im Vandermonde-Modell ist
dieses tatsächliche Bild nur die reduzierte Konstantengerade; dort sind
\(c_q=1\), \(\nu_q=0\), \(\eta(C_q)=0\), und die scharfe alte Obstruktion
bleibt erhalten.

## 7. Fester Prüflauf

Der Vertrag fixiert vor dem ersten vollständigen Lauf genau 57 Algebren
über \(\mathbb F_2\), \(\mathbb F_3\) und \(\mathbb F_5\):

- lokale Gesamtgradtrunkierungen mit Einbettungsdimension 1, 2 oder 3 und
  Loewy-Länge 1 bis 4;
- quadratische Körpererweiterungen und ihre Trunkierungen
  \(K[\varepsilon]/(\varepsilon^L)\) für \(1\leq L\leq4\);
- einen dünnen lokalen Faktor mit Hilbert-Profil \((1,2,1,1)\);
- je zwei direkte Produkte reduzierter und nichtreduzierter Faktoren.

Die maximale Dimension ist 20. Der Prüfer baut jede Multiplikationstafel
exakt über dem jeweiligen Primkörper auf, erzeugt die Frobeniusmatrizen,
rekonstruiert die Hilbertprofile und prüft (7)--(12). Ergebnis:
**12/12 Sachchecks und 12/12 Rückbaumutationen PASS**. Unter anderem werden
die falschen Kurzschlüsse verworfen, ein Frobenius-Schritt genüge immer,
geometrische Charaktere seien dasselbe wie rationale Produktfaktoren,
\(\nu\) sei nur die Tangentialdimension oder nur \(L-1\), und die additive
Primkomponente der Massenhülle könne entfallen.

Ein unveränderter zweiter Lauf in eine lokale Temporärdatei reproduzierte
das Ergebnis byteidentisch. Nach dem Hashvergleich wurde ausschließlich die
lokale Wiederholungskopie recoverabel in den Papierkorb verschoben.

## 8. Artefakte

**Vertrag:**
`_compute-contracts/K2_RESIDUAL_FROBENIUS_HILBERT_PROFILE_V1_2026-08-26.json`
SHA-256:
`d09b784fb6f7e7e8347d62508abd1d8a6de6997348a57b45c7da83da731ca597`

**Prüfer:**
`_scripts/verify_k2_residual_frobenius_hilbert_profile.py`
SHA-256:
`cc1871765cafc1b83554ffd2aeef33276658e7a96bf30ed4491c5f8b1988dbfa`

**Ergebnis:**
`_results/k2_residual_frobenius_hilbert_profile_verify_2026-08-26.json`
SHA-256:
`8cbb3a182e0f096b0b7fee8800bb7c0f05f99e78780d788d4913a35d2e26b442`

## 9. Textprüfung

Der Academic-Writing-Toolkit-Lauf über das vollständige Markdown meldete
31 Hinweise, sämtlich vom Typ `short-paragraph` und durch Überschriften,
Displayformeln, Artefaktzeilen oder Verdiktzeilen bedingt. Der getrennte
Review eines zusammenhängenden dreigliedrigen Prosagangs vom
Frobenius-Kern über die Hilbert-Hülle bis zur Claim-Grenze meldete
`issue_count=0` und keinen Absatzlogikfehler. Diese Textprüfung erweitert die
mathematische Evidenz nicht.

## 10. Beweisstand und nächste Route

Der all-prime Charakter-Nilpotenten-Split ist nun nicht nur eine abstrakte
geometrische Identität, sondern aus jeder tatsächlichen endlichen
Multiplikationstafel durch einen explizit begrenzten Frobenius-Kern
zertifizierbar. Die Hilbertformel isoliert zugleich, welche lokalen
geometrischen Schichten den SQG-Kopf wirklich verkleinern können.

Offen bleibt der HCT-spezifische Hauptsatz: Entweder müssen tatsächliche
Residualbildtafeln familienuniform materialisiert und ihr gewichtetes
Frobeniusprofil kontrolliert werden, oder modulare Geometrie muss genügend
große lokale Hilbertmasse relativ zu \(R_E\) erzwingen. Ohne eine solche
gewichtete Aussage folgen weder SQG noch β, α oder abc.

## 11. Verdikt

    NILRADICAL_EQUALS_BOUNDED_ITERATED_Q_FROBENIUS_KERNEL;
    GEOMETRIC_RESIDUAL_CHARACTER_COUNT_EQUALS_STABILIZED_FROBENIUS_RANK;
    POSITIVE_LOCAL_HILBERT_LAYERS_RECOVER_NILPOTENT_CORRECTION_EXACTLY;
    TANGENT_AND_LOEWY_DATA_GIVE_A_DIRECTED_RESIDUAL_CORANK_ENVELOPE;
    FIXED_57_ALGEBRA_VERIFIER_AND_BYTE_IDENTICAL_REPEAT_PASS;
    FAMILY_UNIFORM_FROBENIUS_HILBERT_GROWTH_SQG_BETA_ALPHA_AND_ABC_OPEN
