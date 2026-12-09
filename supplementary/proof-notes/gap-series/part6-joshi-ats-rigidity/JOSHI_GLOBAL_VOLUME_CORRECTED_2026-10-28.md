# Joshi R6-1: exakter Haar-/Betrags-Transfer und globales Budget (28.10.2026)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21952486` · Version v0.3 DOI: `10.5281/zenodo.23093243`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Status:** PARTIAL_RESULT, Eigenherleitung; keine unabhängige mathematische Fachabnahme. Keine ATS-/abc-/IUT-Schließung.

## 1. Korrigiertes lokales Volumenlemma

Sei F/Q_p endlich vom Grad d, |p|_F=p^{-c} (c>0), μ_F das additive Haarmaß mit μ_F(O_F)=1. Für a≠0 gilt

μ_F(a O_F)=[O_F:aO_F]^{-1}=|N_{F/Q_p}(a)|_p=|a|_F^{d/c}.

Beweis: Der Betrag |.|_F ist die eindeutige Potenz der standardisierten Bewertung; |a|_F=p^{-c v_F(a)/e}. Der Index ist p^{f v_F(a)}; d=ef. Damit stimmen beide Exponenten überein. Für a mit negativem Wert gilt dieselbe Formel über Skalierung. Eine gewichtete Volumengröße μ_F(aO_F)^γ ist daher |a|_F^{γ d/c}, **nicht** allgemein |a|_F^γ.

## 2. Komponentenweise Hüllenuntergrenze

Für A=⊗_{Q_p,i} E_i ≅ ∏_α F_α als Q_p-Algebra, O_A=∏ O_{F_α}, S⊂A und x=⊗τ_i∈S mit allen τ_i≠0 gilt bei der *komponentenweisen maximalordnungsmodularen* Hülle H(S):
x O_A ⊆ H(S).

Mit Produkt-Haarmaß μ_A(O_A)=1 folgt

μ_A(H(S)) ≥ μ_A(xO_A)=∏_α |N_{F_α/Q_p}(x_α)|_p
=|N_{A/Q_p}(x)|_p.

Da x_α=∏_i σ_{iα}(τ_i), gilt für den reinen Tensor exakt

|N_{A/Q_p}(x)|_p = ∏_i |N_{E_i/Q_p}(τ_i)|_p^{D/d_i},

wobei D=dim_{Q_p} A=∏ d_i, d_i=[E_i:Q_p]. Dies folgt aus der Determinante der Multiplikation mit τ_i auf A: der Faktor E_i erscheint als Q_p-Vektorraum mit Vielfachheit D/d_i.

Das ist eine echte untere Haar-Volumenschranke unter den genannten Voraussetzungen, aber **noch keine ATS-gewichtete Zielschranke**. Die von ATS verwendete normierte/gewichtete Volumenfunktion muss mit μ_A identifiziert oder ihr Verhältnis explizit beschränkt werden. Außerdem muss der reine Tensor x tatsächlich im betreffenden ATS-Tensorraum unter der kanonischen Algebrazerlegung liegen.

## 3. Quantitative Zielbedingung

Sei V_p^ATS die tatsächliche gewichtete lokale Volumenfunktion und B_p^target der benötigte positive Zielwert. Ein hinreichender, nachprüfbarer Anschluss wäre

V_p^ATS(H(S_p)) ≥ C_p μ_A(H(S_p))^{θ_p},
C_p>0, θ_p>0,

zusammen mit

C_p |N_{A_p/Q_p}(x_p)|_p^{θ_p} ≥ B_p^target.

Die Konstanten C_p, Exponenten θ_p, Indexfamilien und Normierungsfaktoren sind **keine bewiesenen ATS-Eingaben**. Ihre Existenz darf nicht als Schluss eingesetzt werden. Ein globaler Produktschluss benötigt zusätzlich die tatsächliche adelische Faktorisation, Endlichkeit/Konvergenz und die archimedischen Beiträge.

## 4. Negativkontrolle

Für E/Q_3 unverzweigt quadratisch, τ=3, μ_E(O_E)=1 gilt μ_E(3O_E)=1/9. Bei γ=1/2 ist μ_E(3O_E)^γ=1/3, nicht 1/√3. Das historische R6-1 Satz-4-Gate bleibt widerlegt. Das korrigierte Normlemma ergibt |N(3)|_3=1/9 und besteht diesen Test exakt.

## 5. Offene, nicht ersetzbare Brücken

1. Identifikation der tatsächlichen ATS-Banachraum-/Tensorabbildung mit der kanonischen étalen Algebrenzerlegung; keine bloße Namensgleichheit.
2. Nachweis eines konkreten reinen, nichtverschwindenden Tensors in genau dem Zielraum der Hüllenbildung, einschließlich aller j-, w- und p-Indizes.
3. Definition und genaue Maßnormalisierung des in ATS III/IV benutzten gewichteten Volumens, inklusive Haar-, Tensor- und Kollationsfaktoren.
4. Prüfung der Vorzeichenrichtung nach Logarithmierung und der absoluten Betragsstriche im Zielkorollar.
5. Nachweis des vollständigen globalen Produkts einschließlich archimedischer Stellen, Feldwechsel, Konvergenz und Übergang zur tatsächlichen Höhe.

**Verdikt:** Algebraische Hülleninklusion und eine standardisierte Haar-Normformel sind bewiesen unter expliziten Voraussetzungen. Der alte gewichtete Vergleich ist widerlegt. Die vollständige globale Joshi-Reparatur ist offen; weder die benötigte ATS-Normierungsidentität noch die Endhöhe wird hier hergeleitet.
