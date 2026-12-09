# R6-4b Stufe 2 — Formelklassen-Analyse von ATS III §4: Die Äquivalenz-Weiche schlägt zu

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21952486` · Version v0.3 DOI: `10.5281/zenodo.23093243`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-09-06):** Dieses Dokument enthält 6 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT; historische und neue Nachträge sind mitgezählt, P07-Gesamtabnahme und Consumer-Sweep bleiben offen.

> **Hinweis:** Enthält einen NACHTRAG vom 2026-08-15 (§3-Präzisierung nach Teil-6-Widerleger-Review).

**Datum:** 2026-08-15
**Bearbeiter:** LG (Operator-Session, Fable)
**Auftrag:** Stufe-2-Folgepaket aus `R6_4B_F1_STUFE1_PF_STARRHEIT_2026-08-15.md` §3.4:
Welche Produktformel-Klasse konstruiert ATS III §4 für `arith(L)^nor` — und entkommt
sie dem Starrheitssatz?
**Quelle (bytegebunden im Bestand):** `abc_forensik/_sources/2026-05-20_creative_innovation/
joshi_ats_III_corollary_312_2401.13508.txt` (Textextrakt des gebundenen PDFs).
**Ergebnis:** `FORMULA_CLASS_IS_POWER_CLASS_RIGIDITY_APPLIES_TENSION_WITH_4_6_1_6_LOCATED`.
**Typ:** Quellgebundene Strukturanalyse + ein Verallgemeinerungslemma. KEINE
Fehlerbehauptung gegen die Quelle (Befundtyp bleibt D-Lücke/Spannung, siehe §5).

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Der historische Ergebniscode ist kein unbedingter Terminalnachweis. Gültiger Kern ist die Starrheit effektiver Gewichte unter voller Produktformel und zulässiger Umindizierung. Koordinatensummen, Hyperebenen und die separate Maßklasse verlangen zusätzliche Bindungen; §2/§3 enthalten trotz des vorhandenen älteren Nachtrags noch zu weite Schlusszeilen.
> **Beleg:** [P07-Detailreview §A2](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-382.

---

## 1. Quellbefund: Die Formelklasse ist die Potenzklasse über den Standardstellen

Wörtliche Anker (Zeilennummern des Textextrakts):

- **Thm 4.6.1(1), Z. 1750–1760:** Der Log-Raum ist `V_L = ⊕_{v∈V_L} R_v` mit „each
  `R_{v,j} = R` is given its usual absolute value"; der Ideloid-Logarithmus schickt
  `(x_v)_v ↦ (log|x_v|_{K_{y_v}})_{v∈V_L}` — **indiziert über die Standardstellenmenge
  `V_L`**.
- **Thm 4.6.1(3), Z. 1776–1783:** Die „Produktformel" von `arith(L)^nor_y` IST die
  Hyperebenen-Gleichung `H_y : Σ_{v∈V_L} log|x|_{K_{y,v}} = 0` **für alle `x ∈ L^*`**.
- **Thm 4.6.1(4), Z. 1786–1791 und Cor 4.2.2.4, Z. 1600–1614:** Die Deformation ist
  „scaling of valuations by the factor `j²`" an den semistabilen Stellen; die
  Renormierung am Komplement wird durch „the global constraint placed by the
  requirement that the product formula holds" erzwungen (Beweis von 4.2.2.4 besteht
  aus genau diesem Satz).

Damit ist die Formelklasse identifiziert: Beträge der Form `|·|_{K_{y,v}}` an den
**Standardstellen** `v ∈ V_L`, deformiert durch **Skalierung der Bewertungen**
(Exponenten). Auf `L_v` sind solche Beträge Potenzen der Standardbeträge — genau
die Prämisse des Starrheitssatzes (Stufe 1). **Die Äquivalenz-Weiche schlägt zu:
Die §4-Konstruktion liegt in der starren Klasse.**

## 2. Verallgemeinerungslemma (Stellen-Umverteilung hilft nicht)

Falls man die Lesart erweitert, sodass die Komponente bei `v` den Betrag einer
ANDEREN Stelle `w(v)` (mit Exponent `λ_v`) trägt — etwa durch bewegte
Vervollständigungs-Identifikationen `K_{ψ_v}` —, gilt:

**Lemma.** Erfüllt die Familie `(|·|_{w(v)}^{λ_v})_{v∈V_L}` die Produktformel für
alle `x ∈ L^×`, so sind die **effektiven Gewichte** `μ_w := Σ_{v: w(v)=w} λ_v`
konstant in `w` (gleicher Wert für alle Stellen).

*Beweis.* Umindizieren: `Σ_v λ_v log|x|_{w(v)} = Σ_w μ_w log|x|_w = 0` für alle x —
das ist die Prämisse des Starrheitssatzes in den effektiven Gewichten; Stufe-1-Satz
anwenden. ∎

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Die Umindizierung ist bei endlichen Fasern gerechtfertigt. Für unendliche Fasern braucht es Summierbarkeit und eine zulässige Umordnung; diese Voraussetzungen fehlen in der allgemeinen Formulierung. Das aktuelle Paper führt die endliche-Faser-Bedingung ausdrücklich. Der Satz betrifft diagonal eingesetztes x, nicht beliebige voneinander unabhängige lokale x_v.
> **Beleg:** [P07-Detailreview §A2](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-383.

**Konsequenz:** Auch Umverteilungs-/Permutationsfreiheit im Index erzeugt keine
tragfähige Ortsselektivität: Jede Größe, die nur von den effektiven Gewichten
abhängt — insbesondere jede Höhensumme `Σ_v λ_v log|x_v|_{w(v)}` über
Koordinatenvektoren — ist die klassische Größe bis auf den globalen Skalar.

> **NACHTRAG [P 2026-09-06] — WIDERLEGT**
> Der Zusatz über jede Koordinaten-Höhensumme folgt nicht. Über Q vertausche ∞ und 2, setze λ_v=1, x_∞=2, x_2=1 und sonst x_v=1: Die diagonale Produktformel bleibt wahr, die genannte Summe wechselt aber von log2 zu −log2. Ohne Mitumindizierung beziehungsweise bewiesene Faktorisierung durch effektive Gewichte gilt die Konsequenz nicht. Das reine diagonale Umverteilungslemma bleibt erhalten.
> **Beleg:** [P07-Detailreview §A2](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-384.

## 3. Die lokalisierte Spannung: Thm 4.6.1(6) „non-constant"

Thm 4.6.1(6) (Z. 1798–1800) behauptet „a natural and **non-constant** function"
vom Adelic Ansatz in den Raum der Hyperebenen `P(V_L)`, via `y ↦ H_y`. Unter der in
§1 identifizierten Formelklasse gilt jedoch nach Stufe 1 + §2: Jede PF-konforme
Gewichtsfamilie ist konstant `λ`, und die Hyperebene
`H_y = {Σ λ·log = 0} = {Σ log = 0}` ist **skalierungsinvariant** — also für alle y
DIESELBE Hyperebene. Die behauptete Nichtkonstanz von `y ↦ H_y` hat in der
Potenz-/Umverteilungsklasse keinen Träger.

> **NACHTRAG [C 2026-08-15] — PRÄZISIERT (nach Teil-6-Widerleger-Review, P0-1/P0-2):**
> Die Formulierung „für alle y DIESELBE Hyperebene" ist nur in Standard-Log-Koordinaten
> korrekt. In Joshis festem Koordinatenraum V_L mit un-normalisierten K_ψ-Log-Koordinaten
> sind die H_y = {t : Σ λ_v(y) t_v = 0} bei nichtproportionalen λ(y) ALS TEILMENGEN
> verschieden; identisch ist ihr Pullback nach L^× (die PF-Bedingung). Der Träger-Ausschluss
> läuft korrekt über die AUFZEHRUNGS-IDENTITÄT: Da die Grundbeträge selbst y-abhängig sind
> ((5.3.3): |·|_v = |·|_{K_ψ_v}^{λ_v(y)}), zehrt die y-Abhängigkeit der Gewichte die der
> Beträge exakt auf — jede gewichtete Höhe kollabiert auf die klassische. Der Ausschluss
> gilt für Größen, die durch die effektiven Gewichte faktorisieren; Log-Volumina/Maße
> liegen nicht automatisch in dieser Klasse (= separate Maßpinnungsfrage R-E2, im Programm
> bereits als offene Formpflicht geführt). Verdikt unverändert; Formulierungs-Schärfung.
> **Beleg:** `../_results/3agenten_review/Teil6_Rigidity_WIDERLEGER_2026-08-15.md` (P0-1, P0-2, P0-3).

**Das ist die präzise Verschärfung der D-Lücke:** Die Quelle benötigt gleichzeitig
(i) die volle Produktformel für jedes `arith(L)^nor_y` (4.6.1(3)) und (ii) die
Nichtkonstanz von `y ↦ H_y` (4.6.1(6)) — in der von §4 selbst beschriebenen
Skalierungs-Klasse schließen sich (i) und (ii) durch elementare Argumente aus.
Ein Träger für (ii) müsste außerhalb dieser Klasse liegen.

> **NACHTRAG [P 2026-09-06] — WIDERLEGT**
> Der erneute pauschale Ausschluss nimmt die zuvor korrigierte Koordinatenverwechslung wieder auf. Unterschiedliche Hyperebenen in festen unnormalisierten Koordinaten sind mit derselben zurückgezogenen Produktformel vereinbar. Erst eine konkret in G_eff liegende, punktweise normalisierte Zielgröße wird klassisch; aus PF-Gültigkeit allein folgt kein Widerspruch zur Hyperebenen-Nichtkonstanz.
> **Beleg:** [P07-Detailreview §A2](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-385.

## 4. Verbleibender Prüfpunkt (Stufe 3, letzter)

Der einzige noch unbeprüfte Träger-Kandidat ist die Konstruktion von `V_{L,j}` und
der Bewertungsdaten in **[Joshi 2023a, §5.10]** (global arithmetic period mapping),
auf die Thm 4.6.1 verweist: Falls dort in-äquivalente Bewertungsdaten (z. B. echte
Wechsel der archimedischen Einbettungsstruktur mit veränderten Multiplizitäten oder
eine andere log-Konvention) konstruiert werden, die NICHT in die
Potenz-/Umverteilungsklasse fallen, wäre die Spannung auflösbar. Quelle
`joshi_ats_II_local_prototype_2303.01662` und 2023a liegen teilweise im Bestand
(`DRAFT__Global_Normalization_Contract_Lemma/_sources/2026-08-12_p1_joshi_quellen/`);
2023a (§5.10) ist ggf. nachzubinden. **Stufe 3 = terminaler Zweig-(c)-Entscheid.**

> **NACHTRAG [P 2026-09-06] — ÜBERHOLT**
> Stufe 3 und ein jüngeres Paper liegen bereits vor. Ihre vorhandenen G_eff- und H-PLACES-Grenzen sind auch auf diese Schluss- und Schatzbewertung zu übertragen. Der alte Arbeitsauftrag ist kein neuer Runbefehl; die aktuelle Pflicht ist INV-124 mit Abgleich der Quellen, Maßklasse und nachgelagerten Urteile, nicht eine vorausgesetzte vollständige Routenschließung.
> **Beleg:** [P07-Detailreview §A2](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-386.

## 5. Claim-Grenzen und Schatzbewertung

- **Keine Fehlerbehauptung:** Der Befund bleibt vom Typ D-Lücke/Spannung — es ist
  möglich, dass [Joshi 2023a, §5.10] einen Träger außerhalb der analysierten Klasse
  bereitstellt (Stufe 3 prüft genau das). Erst ein negativer Stufe-3-Ausgang würde
  die Spannung in einen belegten strukturellen Widerspruch der Kette verwandeln —
  und selbst dann wäre es ein Befund über den Textzustand, kein abc-Urteil.
- **Schatzbewertung:** Der Reparatur-Schatz rückt weiter ab; nach Stufen 1+2 kann
  ein Beweisweg nur noch aus einer in-äquivalenten 2023a-§5.10-Struktur kommen.
  Realistisches Programm-Ergebnis ist zunehmend ein präzises, publizierbares
  Verdikt für Teile 5/6 (Fallunterscheidungs-Schnitt) statt Paper B.
- Kein abc-/IUT-/Publikationsclaim; Teil-5-Verdikt unverändert; Teil-4/5-NACHTRÄGE
  werden erst nach Stufe 3 kaskadiert (ein Registerdurchlauf statt zweier).
