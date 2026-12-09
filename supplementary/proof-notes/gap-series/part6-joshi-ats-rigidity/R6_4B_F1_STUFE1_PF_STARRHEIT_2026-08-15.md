# R6-4b Stufe 1 — Starrheit der Produktformel-Gewichte: F1 (naive Lesart) ist unmöglich

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21952486` · Version v0.3 DOI: `10.5281/zenodo.23093243`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-09-06):** Dieses Dokument enthält 3 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: IRREFÜHREND; historische und neue Nachträge sind mitgezählt, P07-Gesamtabnahme und Consumer-Sweep bleiben offen.

**Datum:** 2026-08-15
**Bearbeiter:** LG (Operator-Session, Fable)
**Auftrag:** R6-4b aus der Zweiganalyse (`R6_ZWEIGANALYSE_JOSHI_UNABHAENGIG_V1_2026-08-15.md`
§3/§6): Existenz/Eindeutigkeit einer ortsselektiven λ_y-Auswahlregel unter voller
Standard-Produktformel.
**Ergebnis:** `F1_NAIVE_NONEXISTENCE_PROVED_TRILEMMA_SHARPENED_TO_DILEMMA`.
**Typ:** Vollständiger elementarer Beweis + Konsequenzanalyse. Keine Fehlerbehauptung
gegen die Quelle; der Satz präzisiert, was die Quelle NICHT meinen kann.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Der elementare Starrheitssatz bleibt unter voller Standard-Produktformel über alle Stellen gültig. Er schließt ungleiche endgültige Stellengewichte aus, nicht jede Renormierung. Die folgenden Korollar- und y-Unabhängigkeitsaussagen werden durch die Nachträge zu §2/§3 enger gefasst; keine Widerlegung der tatsächlichen ATS-Konstruktion.
> **Beleg:** [P07-Detailreview §A1](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-379.

---

## 1. Satz (Starrheit der Produktformel-Gewichte)

**Satz.** Sei `L` ein Zahlkörper mit Stellenmenge `V_L` und standard-normalisierten
Beträgen `|·|_v` (reell: `|σ(x)|`, komplex: `|σ(x)|²`, endlich: `Np^{-v_p(x)}`), sodass
die Produktformel `∏_v |x|_v = 1` für alle `x ∈ L^×` gilt. Erfüllt eine Familie reeller
Exponenten `(λ_v)_{v∈V_L}` ebenfalls

    ∏_v |x|_v^{λ_v} = 1   für ALLE x ∈ L^×,

so ist `λ_v` konstant.

**Beweis.** Setze `μ_v := λ_v − 1`; Subtraktion der Logarithmen beider Produktformeln
gibt `Σ_v μ_v · log|x|_v = 0` für alle `x ∈ L^×` (für jedes feste x sind fast alle
Terme null).

*(i) Archimedische Komponente.* Für Einheiten `u ∈ O_L^×` verschwinden alle endlichen
Terme, also `Σ_{σ arch} μ_σ · log|u|_σ = 0` für alle u. Nach dem Dirichletschen
Einheitensatz ist `Log(O_L^×)` ein volles Gitter in der Hyperebene
`H = {y ∈ ℝ^{r₁+r₂} : Σ_σ y_σ = 0}` (es liegt in H wegen `Σ_σ log|u|_σ = log|N(u)| = 0`,
und sein Rang ist `r₁+r₂−1` = dim H). Der Vektor `(μ_σ)_σ` annihiliert ein volles Gitter
von H, also ganz H, und liegt damit in `H^⊥ = ℝ·(1,…,1)`:

    μ_σ = c   für alle archimedischen σ, mit einem c ∈ ℝ.

*(ii) Endliche Komponente.* Sei `p` ein beliebiges Primideal und `h` die Ordnung seiner
Klasse in der (endlichen) Klassengruppe; dann ist `p^h = (x_p)` ein Hauptideal. Es gilt
`log|x_p|_q = 0` für alle endlichen `q ≠ p`, `log|x_p|_p = −h·log Np`, und

    Σ_σ log|x_p|_σ = log|N(x_p)| = log(Np^h) = h·log Np

(da `N((x_p)) = Np^h`). Einsetzen in die Annihilationsbedingung mit (i):

    μ_p·(−h·log Np) + c·(h·log Np) = 0   ⟹   μ_p = c.

Da p beliebig war: `μ_v = c` für alle v, also `λ_v = 1 + c` konstant. ∎

**Statuskennzeichnung:** Elementar; inhaltlich eine Variante der Eindeutigkeitsaussage
im Umfeld der Artin–Whaples-Axiomatik und vermutlich Standard. Hier mit vollständigem
eigenem Beweis geführt; keine externe Literaturbindung nötig. **Numerische
Kontrolle** der Kernidentität `Σ_σ log|x_p|_σ = h·log Np`: bestanden für `ℚ(i)`
(p über 2, h=1, x=1+i) und `ℚ(√−5)` (p₃ über 3, h=2, x=2−√−5), jeweils auf 1e−12.

**D-2-Konsistenz (Schablonen-Test 1):** Für `L = ℚ` reproduziert der Satz exakt den
Teil-5-Befund D-2 (nur ein globaler Skalar) — die harte Vorab-Hürde der Zweiganalyse
ist damit selbst-bestanden; der Satz IST die Verallgemeinerung von D-2 auf beliebige
Zahlkörper.

## 2. Korollar (F1-Nichtexistenz in der naiven Lesart)

Es gibt KEINE Familie `(λ_v)` mit (α) vorgegebenen, nicht-konstanten Werten an einer
nichtleeren Stellenmenge `S` (etwa `j²`-Scaling an `V_odd,ss` mit `j² ≠ λ` anderswo)
und (β) voller Standard-Produktformel für alle `x ∈ L^×`. Insbesondere ist die in der
Korrespondenzfrage als Zweig (c)/F1 formulierte Konstruktion — Kompensation der
`j²`-Skalierung durch Exponenten-Renormierung ausschließlich an den Komplementstellen —
**unter der vollen Standard-Produktformel unmöglich**, unabhängig von Klassenzahl und
Einheitenstruktur von L.

> **NACHTRAG [P 2026-09-06] — IRREFÜHREND**
> Der Satz trägt den Ausschluss nichtkonstanter endgültiger Gewichte. Die pauschale Komplementbehauptung ist stärker und so falsch: Wenn an S nur derselbe Wert j² vorgeschrieben ist, erfüllt die Fortsetzung λ_v=j² an allen Stellen weiterhin die Produktformel. Unmöglich wird sie erst mit einer zusätzlichen Forderung ungleicher finaler Gewichte. Derselbe Präzisierungsbedarf besteht noch im neueren Paper-Korollar; keine Paperänderung in Phase 1.
> **Beleg:** [P07-Detailreview §A1](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-380.

## 3. Konsequenzen für die Zweiganalyse (Verschärfung Trilemma → Dilemma)

1. **Zweig (c) kollabiert in der Exponenten-Lesart beweisbar auf Zweig (b):** Die
   einzige Freiheit unter voller Standard-PF ist der globale Skalar. Die
   Teil-5-Trilemma-Spannung wird damit zum **Dilemma**: Entweder (a)/(b)-artige
   Starrheit — dann ist `h_{arith(L)^nor_y}` bis auf globalen Skalar die klassische
   Höhe, y-unabhängig, und die von Prop 8.3.1 / Thm 8.7.1 / Ex 8.8.1 benötigte
   ortsselektive y-Abhängigkeit hat keinen Träger — ODER die Quelle meint mit
   „the product formula continues to hold" eine **andere Formelklasse** (deformierte
   Beträge/Bewertungen als neue Objekte, Teilmengen-Produktformeln oder
   objektabhängige Formeln), deren Definition dann die eigentliche offene Stelle ist.
2. **R6-4c ist miterledigt:** Das geplante Abgrenzungslemma („globaler Skalar genügt
   nicht ortsselektiv") ist im Satz enthalten — der Satz zeigt stärker, dass der
   globale Skalar die EINZIGE Freiheit ist.
3. **Die Korrespondenzfrage verschärft sich** (für den Fall einer Antwort): Nicht mehr
   „welche Regel wählt λ_y", sondern „welche Produktformel-Klasse ist gemeint — die
   Standard-PF lässt beweisbar keine ortsselektiven Exponenten zu".
4. **Schatzbewertung aktualisiert:** Der naive F1-Schatz existiert beweisbar nicht.
   Ein Beweisweg (→ Paper B) könnte nur noch über eine nicht-standard Formelklasse
   laufen. **R6-4b Stufe 2 (Folgepaket, quellgebunden):** Analyse von ATS III §4,
   welche Formelklasse die Konstruktion der bewegten Arithmeticoids tatsächlich
   erzeugt — mit der Vorab-Weiche: Sind die deformierten Beträge äquivalent zu den
   Standardbeträgen (= Potenzen), greift der Satz erneut und auch diese Route ist
   starr; nur in-äquivalente Deformationen (andere Bewertungen/Träger) entkommen ihm.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Konstanz in v lässt einen von y abhängigen globalen Faktor c_y zu. y-Unabhängigkeit folgt erst nach Fixierung dieses Faktors, etwa durch die punktweise Normierungsidentität a_(y,v)λ_(y,v)=1. Außerdem erfasst der Ausschluss nur die faktorisierende Größenklasse G_eff, nicht automatisch Maße oder Hüllen; die Voll-Stellen-Voraussetzung bleibt erforderlich.
> **Beleg:** [P07-Detailreview §A1](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-381.

## 4. Claim-Grenzen

Keine Fehlerbehauptung gegen ATS II(½)/III/IV — der Satz schließt eine LESART aus,
nicht die Quelle; es bleibt möglich, dass die Quelle eine in-äquivalente
Deformationsklasse konstruiert (Stufe-2-Frage). Kein abc-/IUT-/Publikationsclaim;
Teil-5-Verdikt unverändert. Der Satz selbst ist als vermutlich Standard gekennzeichnet
und wird nicht als neue Mathematik gebucht — neu ist seine Anwendung als
Zweig-Entscheider im R6-Programm.
