# P1/F-NEU-1 — Volltextklärung der Spannung § 5.3/§ 8.2 vs. § 8.3 (Joshi 2023a)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21956398` · Version v0.3 DOI: `10.5281/zenodo.23094093`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **Review-Hinweis [P 2026-09-05, P06]:** 6 neue Nachträge, insgesamt 6; schwerste neue Stufe **ÜBERHOLT**. Originale und frühere Nachträge erhalten; Teilreview, keine automatische Routenpromotion.

> **Hinweis:** Dieses Dokument enthält einen NACHTRAG vom 2026-08-15 unter § 7
> (Korrespondenzfrage joshi-unabhängig entschieden). Spec: `NACHTRAG-SYSTEM.md`.

**Datum:** 2026-08-13
**Bearbeiter:** Fable (independent-review-pass), Teilauftrag T5-P1, Host <compute-host>
**Auftrag:** F-NEU-1 aus `DRAFT__Global_Normalization_Contract_Lemma/_proof-notes/P1_QUELLENPRUEFUNG_NORMIERUNG_2026-08-12.md`
§ 7 am Volltext klären: die interne Spannung zwischen § 5.3/§ 8.2 (Höhen mit normierten
Bewertungen ⇒ auf P^n(L) y-unabhängig) und § 8.3 (behauptete nicht-triviale y-Abhängigkeit).

**Status: TERMINIEREND — zwei getrennte Verdikte.**

1. **Die Auftragsfrage ist ENTSCHIEDEN.** Keine der drei Vorlesarten (i)/(ii)/(iii) trägt; alle
   drei sind am Text widerlegt. Joshis operativer Normierungsbegriff ist eine **vierte Lesart
   (iv)**: `^nor` = „die Produktformel gilt für die Bewertungen des Arithmeticoids selbst" —
   eine **einzige globale Nebenbedingung mit Umverteilungsfreiheit über die Stellen**, nicht
   eine stellenweise Bindung an den Artin–Whaples-Standard. Belegt nicht nur in 2023a § 8.5,
   sondern **strukturell und beweistragend** in ATS III (Cor 4.2.2.4, Thm 4.6.1(4)) und ATS IV
   (§ 1.5).
2. **Eine dadurch erst freigelegte Frage ist am Text unentscheidbar** — sie existierte vor dieser
   Lektüre nicht: *Welche Regel wählt λ_y in einem bewegten Arithmeticoid aus?* Die Quelle nennt
   keine. Daraus folgt ein **Trilemma** (§ 5 unten), von dem jeder Zweig eine tragende Aussage der
   Reihe kostet. Deliverable dazu: die formulierte Korrespondenzfrage (§ 7).

**Typisierung:** D-Lücke (Definitionslücke — die Auswahlregel für λ_y fehlt im Text).
**Keine Fehlerbehauptung** gegen Joshi. Die Spannung ist ein Befund am Wortlaut, kein Verdikt
über die Korrektheit des abc-Beweises, über Mochizuki oder über irgendeine Vermutung.

**Quellen und Anker** (alle drei Extrakte stammen aus demselben arXiv-Stand 24. Feb 2025):

| Anker | Paper | Version | Datei |
|---|---|---|---|
| `II½:` | ATS II(½), Deformations of Number Fields | arXiv:2305.10398**v12**, 24.02.2025 | `DRAFT__Global_Normalization_Contract_Lemma/_sources/2026-08-12_p1_joshi_quellen/joshi_ats_II_half_deformations_2305.10398.txt` |
| `III:` | ATS III, Rosetta Stone / Cor 3.12 | arXiv:2401.13508**v4**, 24.02.2025 | `abc_forensik/_sources/2026-05-20_creative_innovation/joshi_ats_III_corollary_312_2401.13508.txt` |
| `IV:` | ATS IV, Proof of the abc-conjecture | arXiv:2403.10430**v2**, 24.02.2025 | `abc_forensik/_sources/2026-05-20_creative_innovation/joshi_ats_IV_abc_2403.10430.txt` |

Zeilenangaben beziehen sich auf diese Extrakte. **Zur Extraktqualität siehe § 8.3** — die
tragenden Zitate stammen sämtlich aus den sauberen UTF-8-Extrakten (III/IV), nicht aus dem
layout-zerlegten 2023a-Extrakt.

---

## 1. Volltextbefund § 8 (2023a), Z. 2930–3256

§ 8 wurde vollständig gelesen (8.1 Preliminaries bis 8.8 Third instructive example), dazu § 2.7,
§ 5.3 und § 5.10 zur Absicherung sowie § 10.13–10.19 zur Verwendung.

### 1.1 Def 8.2.1 — die Höhe wird ausdrücklich normiert gerechnet (Z. 2947–2962)

> „Let arith(L)_y be an arithmeticoid of L with y = (y_v)_{v∈V_L}. **Choose the standard
> normalization for the valuations on arith(L)_y i.e. work with arith(L)^nor_y i.e. work with the
> normalization coordinate λ_y = (λ_v)_{v∈V_L} of y (section 5.3)** (I will suppress the
> notational distinction between arith(L)_y and arith(L)^nor_y for simplicity). Let L̄ be the
> algebraic closure of L provided by this choice of arithmeticoid. Let P = (x_0, …, x_n) ∈ P^n(L)
> be a point in projective space. Then the height
> h_{arith(L)_y}(P) = Σ_{v∈V_L} max_j (log(|x_j|^{λ_v}_{K_{y_v}}))."

Ergänzend Lemma 8.2.3 mit Beweis (Z. 2982–2986):

> „This definition is independent of the choice of homogeneous coordinate representatives …
> *Proof.* This is a consequence of the fact that **we work with a normalized arithmeticoid** i.e.
> with absolute values normalized so that the product formula (5.3.4) holds."

**Wichtig:** Die Wohldefiniertheit der Höhe *hängt* an der Normierung. Ein „faktisch un-normiertes
Rechnen" wäre nicht bloß eine andere Lesart, sondern würde Lemma 8.2.3 mit entziehen.

### 1.2 Prop 8.3.1 / Rem 8.3.2 — die behauptete y-Abhängigkeit (Z. 2988–3016)

> „**Proposition 8.3.1.** Let arith(L) be an arithmeticoid of L. Then the associated height
> function h_{arith(L)} : P^n(L) → R **depends non-trivially on arith(L)** i.e. h_{arith(L)}
> depends on arithmetic holomorphic structures chosen to compute it. Notably the symmetries given
> by Corollary 5.7.1 which act upon the set of arithmeticoids change the height functions provided
> by arithmeticoids.
> *Proof.* As remarked in Remark 2.7.1, y ↦ |p|_{K_y} is a non-constant function on Y_{L̆_v,L_v}.
> This means that the function h_{arith(L)} : P^n(L) → R depends on the choice of the arithmeticoid
> arith(L) in a non-trivial way. So the assertion follows."

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> Die Primärfassung von Prop. 8.3.1 einschließlich Beweis quantifiziert über Pⁿ(L̄), während Def. 8.2.1 zunächst Pⁿ(L) verwendet und Rem. 8.2.2 erweitert. Der verlorene Überstrich ist ein Extraktfehler; die standardgebundene Konstanz auf L-Punkten widerlegt allein nicht die Proposition auf L̄.
> Beleg: [P06-Detailreview §5](<../../../.RH/ROUTENINVENTUR_P06_DETAILREVIEW_2026-09-05.md>).


> „**Remark 8.3.2.** Regardless of how valuations are normalized in an arithmeticoid, if one has
> two arithmeticoids arith(L)_{y1} and arith(L)_{y2}, then the height computed in one may not
> agree with that in the other because of Remark 2.7.1. Especially, **the normalization of
> arith(L)^nor_{y1} cannot be carried over to arith(L)^nor_{y2}**."

### 1.3 § 8.5 — die Stelle, die der Ausschnitt-Lektüre entging (Z. 3162–3193)

Dies ist der Schlüssel. Nach der Rechnung, dass n ∈ Z an den Stellen p_i | n per Frobenius wirkt
(|p_i|_{K_{y_{p_i}}} = |p_i|^{1/p_i^{α_i}}_{K_{φ^{α_i}(y_{p_i})}}, Z. 3149–3160), heißt es wörtlich:

> „So n acts on arith(L)_{y0}, by modifying local arithmetic holomorphic structures, and modifies
> the local contributions to height functions of arith(L)_{y0} at all the primes p_1, …, p_k
> dividing n.
> On the other hand, **since one is working with normalized arithmeticoids arith(L)^nor, the
> normalization constraint i.e. the product formula (5.3.4) implies that changes in p-adic
> valuations forced by the action of n must be compensated by changes at other primes so that the
> normalization constraint — i.e. the product formula (5.3.4) continues to hold.**
> Thus the action of n on arithmeticoids provides a natural variation between the height functions
> h_{arith(L)} and h_{n·arith(L)} of the **normalized** arithmeticoids arith(L)^nor and
> n·arith(L)^nor. Since the product formula is encoded in terms of the period mapping considered
> in § 5.10 (Theorem 5.10.1), this means that the hyperplanes H_{arith(L)} ≠ H_{n·arith(L)} in
> general.
> This means that in comparing height functions provided by the arithmeticoids arith(L)_y and
> arith(L)_{n·y}, the inequality h_{n·arith(y0)} ≤ h_{arith(y0)}, **which is strict in general**
> …"

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> Die zitierte Ungleichung in II½ §8.5 lautet in HTML und PDF v12 ≥, nicht ≤. Der lokale Extrakt verliert das Zeichen; die unter A-N hergeleitete Gleichheit auf L-Punkten bleibt hiervon unberührt.
> Beleg: [P06-Detailreview §5](<../../../.RH/ROUTENINVENTUR_P06_DETAILREVIEW_2026-09-05.md>).


Der Satz „**must be compensated by changes at other primes**" ist die entscheidende Wendung: Er
setzt eine **stellenübergreifende Umverteilungsfreiheit** voraus. Unter einer stellenweisen Bindung
an den Artin–Whaples-Standard gibt es nichts zu kompensieren — jede Stelle würde sich lokal neu
einpinnen und die Produktformel wäre automatisch wieder erfüllt (Herleitung D-1, § 3.4).

### 1.4 § 8.6–8.8 — die Punktaussage wird auf L-Elemente angewandt (Z. 3195–3256)

- **Thm 8.7.1** (Z. 3210–3216): „Then one has **for all x ∈ L** … h_{arith(L)_y}(x) ≤
  𝔥_{arith(L)_y}(x). *In general, the above inequality is a strict inequality.*"
- **Example 8.8.1** (Z. 3227–3241): a, b, c **primitive integers** mit a + b = c; verglichen werden
  h_{arith(Q)_{y0}}(a·b·c) und h_{arith(Q)_{(a·b·c)·y0}}(a·b·c).
- **Rem 8.8.2(1)**: „This seems to suggest that there is some relationship between the height
  stabilization principle and **some abc-type inequality**!"

Die behauptete Bewegung der Höhe betrifft also **Elemente des Zahlkörpers selbst** (a·b·c ∈ Z ⊂ Q),
nicht nur Punkte über L̄.

### 1.5 Was § 5.3 dagegen festlegt (Z. 1840–1891)

> „(5.3.1) ∏_{v∈V_L} |x|_v = 1 … for the **standard choice of normalizations** for valuations
> (L_v, |·|_v) (given in [Artin and Whaples, 1945]) …
> Since the two valuations |·|_v and |·|_{K_{ψ_v}} on L_v are equivalent, there exist, for each
> v ∈ V_L, real numbers λ_v ∈ R such that **(5.3.3) (L_v, |·|_v) = (L_v, |·|^{λ_v}_{K_{ψ_v}})**.
> Hence the product formula (5.3.1) **reads**, for all x ∈ L^* as **(5.3.4) ∏_{v∈V_L}
> |x|^{λ_v}_{K_{ψ_v}} = 1**. Hence one says that (5.3.5) λ_y = (λ_v)_{v∈V_L} is **the**
> normalization coordinate of y. **When valuations induced on {L_v} by the local data of arith(L)_y
> are normalized so that (5.3.4) holds, I will write this as arith(L)^nor_y**."

Zwei Beobachtungen, die im Folgenden tragen:

1. **(5.3.3) bestimmt λ_v pro Stelle eindeutig.** |·|_v (AW-Standard) und |·|_{K_{ψ_v}} (kanonisch,
   § 2.7) sind zwei äquivalente nicht-triviale Beträge auf L_v; es gibt genau ein λ_v > 0 mit
   |·|_v = |·|^{λ_v}. Der bestimmte Artikel in (5.3.5) („**the** normalization coordinate")
   bestätigt die Eindeutigkeitslesart.
2. **(5.3.4) ist als Bedingung leer, wenn λ das (5.3.3)-Tupel ist.** Der Text sagt selbst, die
   Produktformel „**reads**" so — (5.3.4) ist eine *Umschrift* von (5.3.1), keine zusätzliche
   Forderung. Eine Definition, die eine leere Bedingung auferlegt, ist ein starkes Indiz dafür,
   dass der Autor (5.3.4) als **Nebenbedingung an eine Wahl** meint. Damit lässt sich Lesart (iv)
   bereits **aus § 5.3 selbst** motivieren, nicht erst durch Import aus ATS III.

---

## 2. Test der drei Vorlesarten

### (i) „Höhen werden faktisch kanonisch (un-normiert) gerechnet" — **WIDERLEGT**

Dreifach gegen den Wortlaut:

- II½: Def 8.2.1 sagt ausdrücklich „work with arith(L)^nor_y … work with the normalization
  coordinate λ_y" (Z. 2949–2952).
- II½: Lemma 8.2.3 *begründet* die Wohldefiniertheit mit der Normierung (Z. 2985–2986) — ohne sie
  ist die Höhe nicht einmal unabhängig von der Wahl homogener Koordinaten.
- II½: § 8.5 wiederholt es an der kritischen Stelle: „since one is working with **normalized**
  arithmeticoids arith(L)^nor" (Z. 3166).
- III: Z. 858–860 macht es zur globalen Voraussetzung des ganzen Papiers: „I will also assume
  throughout this paper that **all arithmeticoids arith(L)_y are normalized** i.e. arith(L)_y =
  arith(L)^nor_y".

### (ii) „Die y-Abhängigkeit betrifft nur Punkte mit Koordinaten in L̄ ∖ L" — **WIDERLEGT**

Entscheidend aus dem **sauberen** IV-Extrakt, also unabhängig von jeder OCR-Frage:

- IV: Z. 545 — „the (logarithmic) height of an algebraic number **x ∈ L^\*** is a function of the
  choice of a (normalized) arithmeticoid y".
- IV: Z. 608–616 — „let (a, b, c) be a **primitive abc-triple**. Then one wants to estimate
  h_y(a·b·c) … if p|(a·b·c), then one sees that iteratively applying φ (to y) **shaves off powers
  of p from the exponent of p in |a·b·c|_v** for any prime v|p."
- II½: Example 8.8.1 rechnet mit primitiven **ganzen** a, b, c (Z. 3227–3241); Thm 8.7.1 quantifiziert
  „for all x ∈ L" (Z. 3211).

Die Bewegung wird also für rationale ganze Zahlen behauptet. Ein Ausweichen auf L̄ ∖ L rettet die
Aussagen nicht — es nähme ihnen genau die Anwendung, für die sie eingeführt werden.

### (iii) „‚cannot be carried over‘ ist Familienaussage" — **WIDERLEGT (als vollständige Erklärung)**

Für Rem 8.3.2 *isoliert* wäre die Lesart vertretbar; sie deckt aber die Punktaussagen nicht ab, die
im selben Abschnitt folgen: Thm 8.7.1 behauptet eine **im Allgemeinen strikte** Ungleichung
punktweise für x ∈ L, und § 8.5 leitet sie aus der Kompensationsmechanik ab. Eine reine
Familienaussage („kein y-uniformes Normieren", Rem 2.7.1) erzeugt keine strikte Ungleichung an
einem festen x.

### (iv) NEU — `^nor` als **globale Nebenbedingung mit Umverteilungsfreiheit** — **TRIFFT ZU**

Das ist Joshis operativer Begriff, und er ist nicht auf 2023a § 8.5 beschränkt, sondern in ATS III
**beweistragend**:

- III: Z. 858–863 formuliert die Normierung ohne Exponenten, rein als Produktformel-Bedingung an die
  Bewertungen des Arithmeticoids: „the valuations on each component of y are **normalized so that
  the Artin-Whaples product formula ([Lang]) holds** for each x ∈ L^*: (2.1.1) ∏_{v∈V_L} |x|_{K_v} = 1."
- III: **Corollary 4.2.2.4** (Z. 1600–1614) — die explizite Umverteilung:
  > „the non-trivial scaling relationship established by Theorem 4.2.2.1(3) at primes w ∈ V_odd,ss,
  > **forces that suitable (re)normalization of valuations must be introduced at primes
  > w ∈ V_L′ − V_odd,ss so that the product formula to continue to hold** for each normalized
  > arithmeticoid arith(L)^nor_{y′}.
  > *Proof.* This is clear from Theorem 4.2.2.1 and **the global constraint placed by the
  > requirement that the product formula holds**."
- III: **Thm 4.6.1(4)** (Z. 1786–1791) — dasselbe als Struktureigenschaft:
  > „The scaling of valuations by the factor j² at primes of semi-stable reduction …, together with
  > the requirement that the global product formula holds for arith(L)^nor_{y_j}, means that the
  > local valuations … **at primes of non-semistable reduction must also be suitably
  > (re)normalized** so that the product formula holds (this is given to us by Corollary 4.2.2.4)."
- IV: § 1.5(3) (Z. 585–589) — dieselbe Mechanik als Erklärung der Höhenbewegung:
  > „Since the local non-archimedean contributions to h_y(x) are **bound together** with archimedean
  > contributions by means of the (global) product formula …, one deduces that the global Frobenius,
  > in fact, **changes global heights in a subtle and complicated way in order to ensure that the
  > product formula holds** for the arithmeticoids corresponding to y and φ(y)."

Die j²-Skalierung ist genau der Punkt, an dem Scholze–Stix Unmöglichkeit behaupten (II½: Rem
5.10.2(5), Z. 2285–2292). Die Umverteilung ist damit kein Nebensatz, sondern trägt Cor 3.12.

### Eine naheliegende Rettung, die der Text selbst ausschließt

Man könnte (iv) so retten wollen: *man behält λ_{y0} fest bei, während y sich bewegt* — dann wäre
die y-Abhängigkeit stellenselektiv und alles passte. Genau diese Bewegung ist aber in Rem 8.3.2
ausdrücklich verworfen: „the normalization of arith(L)^nor_{y1} **cannot be carried over** to
arith(L)^nor_{y2}" (II½: Z. 3012–3015). Rem 8.3.2 leistet damit echte Arbeit — sie schließt den
einzigen einfachen Ausweg.

---

## 3. Herleitungen (eigene, elementar; keine Sätze der Quelle)

### 3.1 D-1: Unter stellenweiser (5.3.3)-Bindung ist h auf P^n(L) y-unabhängig

Nach (5.3.3) gilt für alle x ∈ L_v: |x|^{λ_v}_{K_{y_v}} = |x|_v (AW-Standard). Einsetzen in
Def 8.2.1 liefert für P ∈ P^n(L)

  h_{arith(L)^nor_y}(P) = Σ_v max_j log|x_j|_v = h_klassisch(P),

**für jedes y**. Bewegt sich y, ändert sich zwar λ_y (die Lage der Standardskala relativ zur
kanonischen Untilt-Skala), nicht aber der Wert. Damit wäre Prop 8.3.1 auf P^n(L) falsch,
Thm 8.7.1 eine Gleichheit, und Example 8.8.1 samt abc-Heuristik gegenstandslos.

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> D-1 ist im angegebenen Stellen-/Standardvertrag auf L-Punkten korrekt. Eine Widerlegung der tatsächlich über L̄ formulierten Proposition oder der gesamten arithmetischen Anwendung erfordert die zusätzliche Feld-/Höhen- und Transferprüfung.
> Beleg: [P06-Detailreview §5](<../../../.RH/ROUTENINVENTUR_P06_DETAILREVIEW_2026-09-05.md>).


### 3.2 D-2: Unter reiner Produktformel-Bedingung ist die Freiheit für L = Q **exakt ein globaler Skalar**

Sei λ⁰ das (5.3.3)-Tupel und λ_v = t_v · λ⁰_v ein beliebiges Tupel. Wegen
log|x|_{K_{y_v}} = (1/λ⁰_v)·log|x|_v lautet (5.3.4) logarithmisch:

  Σ_v t_v · log|x|_v = 0  für alle x ∈ Q^*.

Einsetzen von x = p (Primzahl): log|p|_p = −log p, log|p|_∞ = +log p, log|p|_q = 0 für Primzahlen
q ≠ p. Also (t_∞ − t_p)·log p = 0, mithin **t_p = t_∞ für jede Primzahl p**. Für x = −1 sind alle
Beträge 1, keine weitere Bedingung. Da Q^* von −1 und den Primzahlen erzeugt wird, ist der
Lösungsraum **genau die Konstanten**: t ≡ c > 0.

Folge: |x|^{λ_v}_{K_{y_v}} = |x|_v^c, also

  h_y(P) = c · h_klassisch(P).

Die y-Abhängigkeit kann damit **nur ein globaler Faktor** sein — sie ist **nicht stellenselektiv**
und kann insbesondere nicht „Potenzen von p abschleifen" (IV: Z. 615–616) oder „an anderen Primstellen
kompensiert" werden (II½: Z. 3168–3172; III: Cor 4.2.2.4). Zudem ist c durch die Bedingung nicht
festgelegt, h_y also ohne Zusatzregel gar nicht wohldefiniert.

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> D-2 beschränkt die effektiven Standardgewichte auf einen gemeinsamen Faktor, nicht die Renormierungsexponenten auf unveränderte Werte an anderen Stellen. Der Freeze-Fall unterscheidet beide Größen; eine arithmetisch brauchbare Stellenselektivität ist damit weder bewiesen noch allgemein ausgeschlossen.
> Beleg: [P06-Detailreview §5](<../../../.RH/ROUTENINVENTUR_P06_DETAILREVIEW_2026-09-05.md>).


*Reichweite:* Die Rechnung ist für **L = Q** vollständig und unabhängig von Literatur geführt — und
genau L = Q ist der Fall, in dem die Quelle argumentiert (II½: Examples 8.4.1, 8.5.1, 8.8.1; IV:
§ 1.5(6) mit abc-Tripeln). Für allgemeine Zahlkörper liefert die Eindeutigkeitsaussage der
Artin–Whaples-Axiomatik dasselbe Bild (Beträge mit Produktformel sind bis auf gemeinsame Potenz
eindeutig); **das ist Standardhintergrund, hier nicht nachgerechnet und als D typisiert.** Für das
Verdikt wird es nicht gebraucht.

### 3.3 Was D-1/D-2 zusammen ergeben: das Trilemma

Siehe § 5.

### 3.4 Warum unter (5.3.3) „nichts zu kompensieren" ist

Bei p_i | n ändert die Frobenius-Wirkung |p_i|_{K_{y_{p_i}}}; bei p ∤ n ist die Lubin–Tate-Wirkung
trivial (II½: Z. 3112–3114), die lokale Struktur also unverändert. Unter (5.3.3) wird λ_{p_i} lokal
neu bestimmt (so dass wieder der AW-Standard herauskommt), λ_p für p ∤ n bleibt unverändert, und die
Produktformel gilt automatisch weiter. Ein Eingriff „at other primes" wäre weder nötig noch möglich.

---

## 4. Verwendungsanalyse: normierte oder kanonische Lesart im Gebrauch?

**Ergebnis: durchgängig die y-abhängige Lesart (iv) — und sie ist beweistragend.**

**In 2023a selbst:** h_{arith(L)_y} wird in § 8.6 (L-stabilisierte Höhe als Supremum über die
L^*-Bahn), § 8.7 (Stabilisierungsprinzip) und § 8.8 (abc-Andeutung) verwendet. § 9 ist ausdrücklich
nicht weiterverwendet (Z. 3261–3262). **§ 10 verwendet eine andere Funktion** — h: SL₂(R) → R aus
[Zhang 2001]/[Amorós et al. 2000] im geometrischen Fall (Z. 3857–3872); die Verbindung ist eine
Analogie, keine Anwendung von Def 8.2.1. Bemerkenswert ist dort § 10.19(4) (Z. 4031–4042): die
globale Relation in π₁ „plays the role of the product formula (5.3.4) in the theory of arithmeticoids
and their height functions" — die Produktformel ist also auch im Analogon die **globale Kopplung**,
nicht eine stellenweise Eichung.

**In ATS IV:** § 1.5 macht die y-Abhängigkeit zum Fundament der ganzen abc-Strategie.

- Z. 550–559: „one should **not** think of height (of non-zero algebraic numbers) as a function
  L^* → R but instead think of height as a function L^* × Y_L → R given by (x, y) ↦ h_y(x)."
  Dazu Z. 548–550: „except for explicating the dependence on the arithmeticoid, **the definition of
  height given in [Joshi, 2023a, Definition 8.2.1] is the same as the one given in [Bombieri and
  Gubler, 2006, § 1.5.1]**." — Also: dieselbe Definition wie die klassische absolute Höhe, *plus*
  y-Abhängigkeit. Genau hier sitzt die Spannung in ihrer knappsten Form.
- Z. 573–580: die L^*-Wirkung „raises the absolute |x|_v of x ∈ L^*, **but only at the primes v in
  the support of z**" — ausdrücklich **stellenselektiv**, mit Verweis „for a worked example of this
  see [Joshi, 2023a, § 8.3]".
- Z. 608–636: die Herleitung, warum der **Konduktor** natürlich auftritt, und die Supremumsschranke
  über Frobenius-Iterate — beides ruht auf der stellenselektiven Bewegung.

**In ATS III:** Cor 4.2.2.4 und Thm 4.6.1(4) (oben zitiert) verwenden die Umverteilung, um die
j²-Skalierung mit der Produktformel zu versöhnen — das ist der Kern von Cor 3.12.

**Konsequenz:** Lesart (i) („kanonisch gerechnet") ist nicht nur textwidrig, sie wäre auch
funktionslos; und Lesart (a) des Trilemmas (stellenweise AW-Bindung) würde ATS III/IV die
Beweisgrundlage entziehen. Die Quelle *braucht* (iv).

---

## 5. Verdikt

### 5.1 Auftragsfrage: ENTSCHIEDEN

**Keine der drei Lesarten trägt.** (i) widerlegt durch Def 8.2.1 + Lemma 8.2.3 + III Z. 858–860;
(ii) widerlegt durch IV Z. 545/608–616 und II½ Example 8.8.1 (a·b·c ∈ Z); (iii) widerlegt als
vollständige Erklärung durch die punktweise, „im Allgemeinen strikte" Ungleichung in Thm 8.7.1.

**Operativ gilt (iv):** `^nor` bedeutet bei Joshi „die Produktformel gilt für die Bewertungen des
Arithmeticoids" — eine globale Nebenbedingung, deren Erfüllung durch **(Re-)Normierung an anderen
Stellen** hergestellt wird (III: Cor 4.2.2.4 wörtlich).

### 5.2 Freigelegte Frage: am Text UNENTSCHEIDBAR → Trilemma

Die Quelle nennt **keine Regel, die λ_y in einem bewegten Arithmeticoid auswählt**. Jede der drei
möglichen Regeln kostet etwas:

| Zweig | Auswahlregel für λ_y | Konsequenz |
|---|---|---|
| **(a)** | λ_y = das (5.3.3)-Tupel (AW-Bindung pro Stelle) | `^nor` wohldefiniert, aber **h_y auf P^n(L) y-unabhängig** (D-1) → Prop 8.3.1, § 8.5, Thm 8.7.1 (Striktheit), Example 8.8.1 und die abc-Heuristik in IV § 1.5(6) verlieren ihren Gegenstand |
| **(b)** | λ_y = irgendeine Lösung der Produktformel | Freiheit ist **exakt ein globaler Skalar c** (D-2, für L = Q bewiesen) → h_y = c·h_klassisch: y-Abhängigkeit **nicht stellenselektiv**, „Kompensation an anderen Primstellen" und „Abschleifen von p-Potenzen" nicht möglich; zudem c unbestimmt, h_y also nicht wohldefiniert |
| **(c)** | eine Regel mit echter stellenselektiver Freiheit | genau das, was III Cor 4.2.2.4 / IV § 1.5 **verwenden** — aber **im Text nicht angegeben**, und mit (5.3.3) + (5.3.5) („*the* normalization coordinate") nicht vereinbar |

Die Formulierung „normalized so that (5.3.4) holds" ist mit (a) und (b) vereinbar; der Gebrauch
verlangt (c). **Diese Auswahlregel ist die D-Lücke.**

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> Die Tabellenfolgen erben die beiden Grenzen: L-Punkt-Konstanz ist nicht bereits ein L̄-No-Go, und konstante effektive Gewichte verhindern nicht jede Veränderung der Renormierungsexponenten. Die drei Zeilen sind daher keine bereits vollständig reproduzierte arithmetische Fallerschöpfung.
> Beleg: [P06-Detailreview §5](<../../../.RH/ROUTENINVENTUR_P06_DETAILREVIEW_2026-09-05.md>).


### 5.3 Was das für den Kernbefund aus P1 § 5–6 bedeutet

Der Befund ist **nicht** neutral gegenüber der P1-Note — deshalb hier ausdrücklich (P1 darf im
Rahmen dieses Auftrags nicht geändert werden, siehe § 6):

- P1 § 5 stuft **N3** („koordinierte Wahl innerhalb einer Restfreiheit") als **GEGENSTANDSLOS** ein,
  mit der Begründung „§ 5.3 lässt keine Restfreiheit". III Cor 4.2.2.4 **übt genau eine solche
  Freiheit aus** („(re)normalization … must be introduced at primes w ∈ V_L′ − V_odd,ss"). N3 ist
  damit nicht gegenstandslos, sondern beschreibt Joshis operative Praxis — allerdings mit der
  Einschränkung aus D-2, dass die Produktformel allein diese Freiheit nicht hergibt.
- P1 § 6 („auf Zahlkörper-Ebene ist die Identifikation definitorisch") gilt unter (a) und (b);
  **unter (c) gilt es nicht** — und (c) ist der Zweig, den Joshis Gebrauch verlangt. Die
  Tautologie-Einstufung der Normierungs-Identifikation ist damit **zweigabhängig**, nicht
  unbedingt. Das ist eine Konsequenz, keine neue Behauptung.
- Unberührt bleibt: Auf Untilt-Ebene identifiziert die Normierung nichts (P1 § 6, zweiter Absatz);
  IV § 1.5(2) bestätigt das ausdrücklich über [Joshi 2023b, Thm 10.20.1(3,4)].

---

## 6. Erforderlicher Folgeschritt (nicht von mir ausgeführt)

Nach `.RESEARCH/NACHTRAG-SYSTEM.md` ist eine stille Korrektur unzulässig und ein **NACHTRAG am
Fundort** erforderlich. Der Auftrag erlaubt mir keine Änderung bestehender Dateien; deshalb hier
benannt und an den Team-Lead gemeldet:

**Ziel:** `DRAFT__Global_Normalization_Contract_Lemma/_proof-notes/P1_QUELLENPRUEFUNG_NORMIERUNG_2026-08-12.md`

1. **§ 5, N3-Absatz** — Typ `ÜBERHOLT`: „GEGENSTANDSLOS" ist nicht haltbar; III Cor 4.2.2.4 und
   Thm 4.6.1(4) üben eine stellenübergreifende Renormierungsfreiheit aus. Beleg-Pointer: diese Note
   § 2 (iv) und § 5.2.
2. **§ 7, Dreier-Lesarten-Rahmen** — Typ `ÜBERHOLT`: alle drei Lesarten sind am Volltext widerlegt;
   operativ gilt (iv), die offene Frage ist die Auswahlregel für λ_y (Trilemma).
3. **§ 2, Befund 2.1** („keine Restfreiheit") und **§ 6** („definitorisch") — Typ `PRÄZISIERT`:
   gilt unter Zweig (a)/(b), nicht unter (c).

---

## 7. Korrespondenzfrage an Joshi (EN, Deliverable zu § 5.2)

> **NACHTRAG [C 2026-08-15] — PRÄZISIERT:** Die Frage bleibt versandt (13.08.), das Programm
> hängt aber nicht mehr an der Antwort: Teil 6 hat beide Lesarten vorab entschieden. A-N führt auf
> Zweig (a)/(b) (Höhe klassisch bis auf globalen Skalar). A-F hat quellgebunden keinen Träger —
> der Teil-6-Starrheitssatz schließt ortsselektive Exponenten unter der vollen Standard-PF aus, und
> ATS III §4 wie ATS II(½) §5.3/§5.10 bleiben in der Potenzklasse ((5.3.3) wörtlich Potenzrelation;
> Nichtkonstanz y↦H_y als Koordinatenaussage). Eine Antwort wird per Verifikationsschablone (Teil-6
> R6-4a: D-2-Test L=ℚ, Ortsselektivität, Höhen-Tragfähigkeit) geprüft, selektiert aber nur noch.
> **Beleg:** Teil 6 `../DRAFT__Joshi_ATS_Repair/_proof-notes/R6_4B_F1_STUFE1_PF_STARRHEIT_2026-08-15.md`,
> `.../R6_4B_STUFE2_FORMELKLASSE_2026-08-15.md`, `.../R6_4B_STUFE3_ATS2HALB_5_10_TERMINAL_2026-08-15.md`

Formuliert als zwei Textbefunde + eine Frage + eine Konsequenz; nur Papier-Nummern, keine
Extraktzeilen; keine Fehlerbehauptung.

> Dear Professor Joshi,
>
> In *Arithmetic Teichmuller Spaces II(½)* (arXiv:2305.10398), § 5.3 introduces λ_v via (5.3.3) as
> the exponent for which (L_v, |·|_v) = (L_v, |·|^{λ_v}_{K_{ψ_v}}), where |·|_v is the standard
> Artin–Whaples normalization; since two equivalent non-trivial absolute values differ by a unique
> positive exponent, this appears to determine λ_v place by place, and (5.3.4) is then a rewriting
> of (5.3.1) rather than an additional constraint. In *ATS III* (arXiv:2401.13508), Corollary
> 4.2.2.4 and Theorem 4.6.1(4) state that the j²-scaling at primes of V_odd,ss forces a suitable
> (re)normalization of valuations **at primes outside V_odd,ss** so that the product formula
> continues to hold for arith(L)^nor_{y′} — which appears to presuppose a residual, place-selective
> freedom in choosing the normalization.
>
> Could you clarify which rule selects the normalization coordinate λ_y for a moved arithmeticoid?
> Concretely: is the normalized arithmeticoid the one whose induced absolute values on L_v are the
> Artin–Whaples standard ones (as (5.3.3) suggests), or is `^nor` a constraint on a choice, for
> which the product formula alone is not sufficient to pin down λ_y?
>
> The reason I ask is that the two options seem to lead to different behaviour of the height of
> Definition 8.2.1 on P^n(L): under the first, |x|^{λ_v}_{K_{y_v}} = |x|_v for x ∈ L, so
> h_{arith(L)^nor_y} would coincide with the classical height of [Bombieri–Gubler, § 1.5.1] and be
> independent of y, whereas Proposition 8.3.1, Theorem 8.7.1 and Example 8.8.1 (and § 1.5 of *ATS
> IV*, arXiv:2403.10430) require a non-trivial, place-selective dependence on y. I would be grateful
> for a pointer to the place where this is settled, in case I have overlooked it.

---

## 8. Ehrlichkeitsblock

### 8.1 Was diese Note **nicht** ist

1. **Keine Fehlerbehauptung.** Weder gegen Prop 8.3.1 noch gegen Cor 4.2.2.4 noch gegen die
   abc-Argumentation. Befundtyp ist **D-Lücke** (fehlende Auswahlregel im Text), nicht Widerlegung.
   Es ist ausdrücklich möglich, dass die Regel an einer von mir nicht gelesenen Stelle steht.
2. **Kein Beweis-Nachvollzug.** Thm 6.10.1 (ATS IV) und Cor 3.12 (ATS III) wurden nicht Zeile für
   Zeile nachvollzogen. Diese Note klärt eine **Definitionsfrage** und ihre Reichweite.
3. **Kein Claim-Upgrade.** Nichts hier ist eine Aussage über die Korrektheit des abc-Beweises, über
   Mochizuki oder über die Vermutung selbst.

### 8.2 Eigene Herleitungen, klar getrennt vom Quellentext

- **D-1** (§ 3.1) und **D-2** (§ 3.2) sind eigene, elementare Ableitungen aus wörtlich zitierten
  Quellenaussagen, keine Sätze Joshis.
- **D-2 ist für L = Q vollständig und ohne Literaturstütze geführt** (zwei Zeilen, x = p einsetzen);
  genau dieser Fall trägt die Beispiele der Quelle. Die Verallgemeinerung auf beliebige Zahlkörper
  stützt sich auf die **Eindeutigkeitsaussage der Artin–Whaples-Axiomatik**, die ich hier **nicht
  nachgerechnet** habe — sie ist als **Standardhintergrund typisiert D** und wird für das Verdikt
  nicht benötigt.
- § 3.4 ist eine Plausibilitätsanalyse der Kompensationsmechanik, kein Beweis.

### 8.3 Extraktqualität (M-5) — betrifft die tragenden Belege nicht

Der 2023a-Extrakt ist ein layout-zerlegter `pdftotext`-Auszug; **Überstriche und Exponenten gehen
verloren** (Z. 2954 muss „Let L̄ be the algebraic closure of L" lauten, zeigt aber „L"). Die
ATS-III- und ATS-IV-Extrakte sind dagegen sauberes UTF-8 mit korrekten Mathe-Glyphen (`Q̄`, `L^*`,
`≤`, `∏`). **Sämtliche tragenden Zitate stammen aus den sauberen Extrakten:** III Cor 4.2.2.4,
III Thm 4.6.1(4), III (2.1.1)/Z. 858–860, IV § 1.5(1),(3),(6). Der 2023a-Extrakt liefert nur
Bestätigung. M-5 berührt das Verdikt daher nicht.

**Eine nicht auflösbare Teilfrage, ausdrücklich benannt:** Ob der Definitionsbereich in Def 8.2.1
`P^n(L)` oder `P^n(L̄)` ist, lässt sich am 2023a-Extrakt **nicht** entscheiden (Überstriche fehlen);
Rem 8.2.2 („one may also define height … of any point P ∈ P^n(L̄)") spricht für `P^n(L)` in 8.2.1,
ist aber selbst OCR-betroffen. **Nicht tragend:** Lesart (ii) fällt über die abc-Anwendung im
sauberen IV-Text (a·b·c ∈ Z), nicht über diese Zeile.

> **NACHTRAG [P 2026-09-05] — ÜBERHOLT**
> Der Primärabgleich klärt diese Teilfrage: Def. 8.2.1 steht auf Pⁿ(L), Rem. 8.2.2 erweitert auf Pⁿ(L̄), Prop. 8.3.1 steht auf Pⁿ(L̄). Der vorhandene Aug15-Nachtrag zur Korrespondenz-Unabhängigkeit bleibt erhalten; dessen weitere R6-4B-Abhängigkeiten wurden hier nicht vollständig nachgeprüft.
> Beleg: [P06-Detailreview §5](<../../../.RH/ROUTENINVENTUR_P06_DETAILREVIEW_2026-09-05.md>).


### 8.4 Gesucht und nicht gefunden

- **Kein Erratum/Corrigendum** in 2023a: gesucht nach `erratum`, `corrigendum`, `corrected version`,
  `revised` — nur der arXiv-Header (v12) trifft.
- **Keine spätere Stelle, die Def 8.2.1s Normierung präzisiert oder zurücknimmt:** gesucht nach
  `height`, `harith`, `h_{arith`, `8.2.1`, `8.3.1`, `8.3.2`, `normaliz` über den gesamten
  2023a-Extrakt (4407 Zeilen) sowie über ATS III und ATS IV. Alle Treffer sind in dieser Note
  ausgewertet oder betreffen die andere Höhenfunktion h: SL₂(R) → R (§ 10.13–10.19 bzw. III
  § 12.13–12.15).
- **Keine Auswahlregel für λ_y** an irgendeiner der geprüften Stellen.

### 8.5 Versionsstand und Leseumfang

- Alle drei Extrakte gehören zum **selben arXiv-Stand vom 24.02.2025** (2305.10398v12,
  2401.13508v4, 2403.10430v2) — die papierübergreifende Argumentation vergleicht also keine
  auseinanderlaufenden Stände. Die ATS-III/IV-Dateien lagen ohne notierte Version im
  `abc_forensik`-Ordner; die Versionen wurden aus den Dateiköpfen selbst gelesen.
- **Vollständig gelesen:** 2023a § 8.1–8.8, § 2.7, § 5.3, § 5.10, § 10.13–10.19.
- **Nur an lokalisierten Stellen gelesen:** ATS III (Z. 852–880, 1588–1614, 1776–1803) und ATS IV
  (Z. 538–642, 725–793). Beide Papiere wurden **nicht** vollständig gelesen; eine klärende Stelle
  außerhalb der geprüften Bereiche ist möglich.
- **Nicht geprüft:** 2023a § 4.2.3 (Wirkung von L^* auf Y_L) und § 5.1/5.2 (Definition des
  Arithmeticoids) im Detail; [Bombieri–Gubler, § 1.3.7/1.5.1] liegt nicht vor und wurde nicht
  eingesehen.

### 8.6 Gates (QUALITY_RULES § 7)

- **G1** — Jede Behauptung ist auf konkret gelesene Stellen geklammert (Anker II½:/III:/IV: mit
  Zeilenangabe je Zitat); der Geltungsbereich der Verdikte ist auf diese Textstellen und den Stand
  vom 24.02.2025 beschränkt.
- **G2** — Nicht anwendbar (keine Struktur-Aussage aus Messung/Simulation; D-1/D-2 sind deduktiv).
  Als Gegenprobe wurde stattdessen systematisch nach *rettenden* Lesarten gesucht (§ 2, inkl. der
  in § 2 am Ende geprüften „festes λ_{y0}"-Rettung, die Rem 8.3.2 ausschließt).
- **G3** — Nicht anwendbar (keine Kennzahlen).

---

## 9. ABNAHME-VERMERK [Fable, 2026-08-13 ~09:35 — Reviewer-Ergänzung, append-only]

**Abnahme: BESTANDEN.** Anker-Stichproben wörtlich verifiziert (Thm 8.7.1 „In general, the
above inequality is a strict inequality", II½:3210–3216; Example 8.8.1 II½:3227; Cor 4.2.2.4-
Wortlaut bereits am Vortag selbst gelesen). Das Trilemma (a)/(b)/(c) akzeptiert; D-2
(Produktformel-Freiheit = ein globaler Skalar, L=Q) ist elementar korrekt.

**Synthese-Vorgriff — die Konvergenz auf S16:** Drei unabhängige Prüfstränge treffen sich in
derselben Stelle: (1) P2 fand S16 (erzwungene Renormierung) als schärfste Substanzlücke
(Existenz/Eindeutigkeit nur via unzitierte Starrheit R-3, Verortungs-Spannung D-3); (2) das
hiesige Trilemma zeigt, dass Joshis GEBRAUCH Zweig (c) verlangt — eine stellenselektive
Auswahlregel, die § 5.3 nicht hergibt und die Produktformel allein nicht liefern kann (D-2);
(3) die von R-3 belegte Starrheit SPERRT diese Freiheit sogar. **S16 ist damit nicht eine
von mehreren Lücken, sondern der Punkt, an dem der Sockel seine zentrale unerklärte
Operation hat.** Für die eigene Kaskade gilt: Die Teil-4-P1-Einstufungen (N3 gegenstandslos;
Identifikation definitorisch) sind ZWEIGABHÄNGIG — NACHTRAG an der Teil-4-P1-Note gesetzt;
Teil-4-Draft v1 braucht vor jedem Upload eine Trilemma-Revision (TODO dort ergänzt). Die
Korrespondenzfrage aus § 7 ersetzt die bisherige F-NEU-1-Frage als präziseste Frage an Joshi.
