# P1 — Quellenbeschaffung und Prüfung der Normierungs-Identifikation

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21924253` · Version v1.2 DOI: `10.5281/zenodo.23092166`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-09-24): 3 Nachträge, Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT (§7-Domänenzitat).**
> Die Teil-5-Volltextklärung von F-NEU-1 macht die Einstufungen in § 5/§ 6 zweigabhängig
> (Trilemma); siehe Nachtrag.

**Datum:** 2026-08-12 (23:35–00:15 CEST)
**Bearbeiter:** independent-review-pass (independent-review-pass), Session FABLE-SOL-PLAN-OPERATOR, Host <compute-host>
**Auftrag:** Arbeitspaket P1 aus `LEMMA_FORMULIERUNG_V1_2026-08-12.md` (e): [Joshi, 2023a, § 5.3]
(Definition `arith(L)^nor`), [Joshi, 2023a, Thm 5.10.1 / Rem 5.10.2] (Periodenabbildung) und
[Joshi, 2023b, Thm 10.20.1(3,4)] (Verhalten unter φ) beschaffen und M-1 entscheiden.
**Status:** ERFOLG im Sinne des P1-Erfolgskriteriums — N1/N2/N3 sind entschieden, „same global
normalization" hat eine Definition. Zugleich greift der als Ergebnis vorgesehene Abbruch-Zweig:
**Die Definition macht die Skalenidentifikation auf Zahlkörper-Ebene definitorisch — das
Vertragslemma in seiner ursprünglichen Form löst sich auf** (Details in § 5–6).

---

## 1. Beschaffung (erledigt)

| Kürzel | Paper | Quelle | Version | Lokale Datei |
|---|---|---|---|---|
| Joshi 2023a | Construction of Arithmetic Teichmuller Spaces II(½): Deformations of Number Fields | arXiv:2305.10398 | v12, 24. Feb 2025 | `_sources/2026-08-12_p1_joshi_quellen/joshi_ats_II_half_deformations_2305.10398.{pdf,txt}` |
| Joshi 2023b | Construction of Arithmetic Teichmuller Spaces II: Proof of a local prototype of Mochizuki's Corollary 3.12 | arXiv:2303.01662 | v3, 24. Feb 2025 | `_sources/2026-08-12_p1_joshi_quellen/joshi_ats_II_local_prototype_2303.01662.{pdf,txt}` |

Zuordnung der Zitierkürzel verifiziert am Literaturverzeichnis von ATS IV
(2403.10430-Extrakt Z. 3807–3810): „2023a … 2305.10398", „2023b … 2303.01662".
Alle Zeilenangaben unten beziehen sich auf unsere `pdftotext -layout`-Extrakte (OCR-Vorbehalt
M-5 gilt fort; keine der herangezogenen Aussagen hängt an Exponentenstellung).

## 2. Die Definition von `arith(L)^nor` (2023a § 5.3, Extrakt Z. 1840–1891)

Wörtlich (Auslassungen markiert):

> „The fundamental global constraint … is the validity of the product formula for L … for the
> **standard choice of normalizations** for valuations (L_v, |-|_v) (given in [Artin and
> Whaples, 1945]) … (5.3.1) ∏|x|_v = 1" (Z. 1840–1848)

> „Now suppose one is given a y = (ψ_v) ∈ Y_L … Since the two valuations |-|_v and |-|_{K_{ψ_v}}
> on L_v are **equivalent, there exist, for each v ∈ V_L, real numbers λ_v ∈ R** such that
> (5.3.3) (L_v, |-|_v) = (L_v, |-|^{λ_v}_{K_{ψ_v}})." (Z. 1852–1858)

> „(5.3.5) λ_y = (λ_v) … **is the normalization coordinate of y**. When valuations induced on
> {L_v} by the local data of arith(L)_y are normalized so that (5.3.4) holds, I will write this
> as **arith(L)^nor_y**" (Z. 1867–1873)

> „Because the absolute values (|-|_{K_{ψ_v}}) depend on y ∈ Y_L, one has (5.3.7)
> λ_{y′} ≠ λ_y in general and hence one says that the **product formula normalization of y
> moves with y** ∈ Y_L. Especially, one sees that there is **no uniform choice** of the
> normalization coordinate λ_y for all y ∈ Y_L." (Z. 1884–1891)

Ergänzend 2023a § 2.7 (Z. 802–840): Jeder Punkt y trägt eine **kanonische Bewertung** (via
[Fargues–Fontaine, Prop 2.2.17]); daneben gibt es die **„L_v-standard normalized valuation"**
(|p|_{K_v} = 1/p^{f_v}). Rem 2.7.1: „Regardless of the choice of a normalization … one cannot
normalize valuations of all untilts of L̄_v **simultaneously**. More precisely the function
y ↦ |p|_{K_y} is not a constant function."

**Befunde:**

1. **Pro festem y ist die Normierung eindeutig bestimmt** — λ_v ist durch (5.3.3) als
   Umrechnungsexponent zwischen der kanonischen K_{ψ_v}-Bewertung und der Artin–Whaples-
   Standardbewertung festgelegt (ein einziges Nicht-Einheits-Element pinnt λ_v). Es gibt
   **keine Restfreiheit**, innerhalb derer etwas „koordiniert gewählt" werden könnte.
2. **Auf Elementen des Zahlkörpers (und seiner Komplettierungen L_v) stimmen die normierten
   Bewertungen für JEDES y mit den Standard-Artin–Whaples-Bewertungen überein** — das ist der
   Inhalt von (5.3.3)/(5.3.4). Was sich mit y bewegt, ist die **Koordinate λ_y** (die Lage der
   Standardskala relativ zur kanonischen Untilt-Skala), nicht der Wert |x| für x ∈ L.
3. Die Nicht-Simultanität (Rem 2.7.1) ist eine **Familienaussage** (kein stetiges, y-uniformes
   Normieren über ganz Y), kein Hindernis für die punktweise Normierung.

## 3. Thm 5.10.1 / Rem 5.10.2 (2023a, Extrakt Z. 2161–2295)

- **(3)/(4):** Jeder normierte Arithmeticoid liefert die Produktformel-Hyperebene, und zwar
  **explizit mit den Normierungskoordinaten als Koeffizienten**:
  > „H_y = {z = (z_v) ∈ ⊕_v R : **Σ_v λ_v·z_v = 0**}" (Z. 2199–2206)
- **(7):** „one has a natural and **non-constant** mapping y ↦ H_y … called the period mapping"
  (Z. 2227–2233).
- **Beweis der Nicht-Konstanz:** „immediate from the fact that **normalizations of
  arithmeticoids do not carry over** because locally at each prime v, valuations **cannot be
  simultaneously normalized** on Y_{C_p,Q_p}." (Z. 2238–2243)
- Rem 5.10.2(3): Die Beziehung zwischen den Hyperebenen-Koordinaten eines Tupels ist die
  **Skalierungsbeziehung** [Joshi, 2024, Thm 4.2.2.1] (j²-Faktoren); (5): Scholze–Stix'
  Unmöglichkeitseinwand [2018, § 2.2] adressiert genau dieses Phänomen.

## 4. Thm 10.20.1 + Rem 10.20.4/10.20.5 (2023b, Extrakt Z. 2102–2213)

Auf der Faser {y_n}_{n∈Z} über dem kanonischen Punkt x_can (Decktransformations- =
Frobenius-Orbit):

- **(2):** Die Kummer-Einbettungen Z_p(1) → B zu y_n und y_{n−1} „**differ as Z_p-submodules
  by a p-multiple**" (Z. 2119–2120).
- **(3):** „One has **|p|_{K_{y_{n−1}}} = |p|^{1/p}_{K_{y_n}}**." (Z. 2122)
- **(4):** Für jedes ε > 0 existiert m mit |p|_{K_{y_{n−m}}} = |p|^{1/p^m}_{K_{y_n}} > |p|^ε
  (Z. 2124–2126).
- **(5):** „the valuations of p, **and hence of the Tate parameters** of the holomorphoids …
  **grow along the fiber** {y_n}" (Z. 2127–2131).
- **Rem 10.20.5:** „each y_n comes with a canonical valuation on its residue field K_{y_n} …
  but the valuations provided by y_{n−1} and y_n **are not the same on Q_p** as proved in
  Theorem 10.20.1(3)." (Z. 2184–2188)

Dazu 2023a Rem 5.9.2 (Z. 2149–2153): Der globale Frobenius wirkt so, dass die lokalen
multiplikativen Strukturen von L und L^(1) „through the **p_v-th power mapping for each
v ∈ V_L**" [OCR: „ptvh-power"] in Beziehung stehen.

## 5. Entscheidung M-1

**Lesart N1′ trifft zu (verschärftes N1, definitorisch); N2 ist widerlegt; N3 ist
gegenstandslos.**

- **N3 (koordinierte Wahl innerhalb einer Restfreiheit): GEGENSTANDSLOS.** § 5.3 lässt keine
  Restfreiheit — die Normierung ist pro y eindeutig (Befund 2.1). Es gibt nichts zu
  koordinieren. Die in der Phase-1-Tabelle vermutete Freiheit („∏|x| = 1 legt die einzelnen
  |·| nicht eindeutig fest") existiert in Joshis Konstruktion nicht, weil nicht irgendeine
  produktformeltaugliche Familie gewählt wird, sondern **die** durch (5.3.3) an den
  Artin–Whaples-Standard gebundene.
- **N2 (H_{y0} = H_{φ(y0)}): WIDERLEGT** — Herleitung **D-1** (eigene, elementare Ableitung
  aus zitierten Aussagen, kein Satz der Quelle):
  1. H_y hat Koeffizientenvektor λ_y [5.10.1(4)].
  2. Entlang der kanonischen Faser gilt |p|_{K_{y_{n−1}}} = |p|^{1/p}_{K_{y_n}} [10.20.1(3)];
     mit |p|^{λ_n}_{K_{y_n}} = 1/p (Standardbedingung, L = Q, v = p) folgt
     **λ_{n−1} = p · λ_n**.
  3. φ wirkt an **jeder** Stelle v als p_v-Potenz-Schritt [Rem 5.9.2], also λ_v ↦ p_v·λ_v.
  4. Zwei Koeffizientenvektoren definieren dieselbe Hyperebene nur bei Proportionalität mit
     **einem** Skalar c; (p_v·λ_v) = c·(λ_v) erzwänge p_v = c für alle v — unmöglich, da die
     Restcharakteristiken variieren. **Also H_{φ(y)} ≠ H_y.**
  *Vorsichtsklauseln:* (i) Schritt 2 rechnet in der kanonischen Faser über x_can; dass die in
  ATS IV § 4.1 fixierten Standardpunkte y0 auf einer solchen Faser liegen, passt zu ATS III
  Rem 4.4.2 („countably infinite possible choices"), wurde hier aber nicht eigens
  nachgewiesen. (ii) Das Verhalten an archimedischen Stellen ist in Rem 5.9.2 mit „for each
  v ∈ V_L" mitbehauptet, aber hier nicht separat geprüft; für D-1 genügen bereits zwei
  endliche Stellen mit verschiedenen Restcharakteristiken.
  Damit ist die Phase-1-Einstufung „belegt-unwahrscheinlich" auf **widerlegt** verschärft
  (unter den genannten Klauseln).
- **N1′ (beide in ihrer kanonischen ^nor-Form; dadurch identische Standardskala auf
  Zahlkörper-Elementen): TRIFFT ZU und ist die Bedeutung von „same global normalization".**
  „Choose the same global normalization for the number field provided by the arithmeticoids
  y0′ and y0" [ATS IV Thm 6.10.1] kann nach § 5.3 nur heißen: beide Kopien in ihrer (jeweils
  eindeutigen) normierten Form nehmen — wodurch Zahlkörper-Elemente in **beiden** Kopien
  dieselben Standard-Beträge erhalten. Genau das sagt Joshis eigene Begründung [ATS IV § 1.5]:
  „provides an isomorphic copy … hence one has chosen the same global normalization". Die
  Formulierung als „Wahl" ist insofern irreführend, als es nichts zu wählen gibt — es ist die
  Übernahme der stehenden Konvention von ATS III (2.1.1) (alle Arithmeticoide normiert).

## 6. Konsequenz für das Vertragslemma (P1-Abbruchzweig = Ergebnis)

**Auf Zahlkörper-Ebene ist die Identifikation definitorisch; ein „fehlendes Vertragslemma"
dieser Form gibt es nicht.** Für Größen, die über Bewertungen von Elementen von L bzw. M
(und deren Komplettierungen) faktorisieren, ist die Gleichsetzung der Skalen zwischen y0 und
φ(y0) durch die Definition von ^nor erledigt — Klasse T im Katalog, wie von der
Tautologie-Falle vorhergesagt.

**Zugleich identifiziert die Normierung auf Untilt-Ebene NICHTS:** Die kanonischen Bewertungen
von y_{n−1} und y_n differieren beweisbar schon auf Q_p [Rem 10.20.5], die Kummer-Einbettungen
differieren um p-Multiple [10.20.1(2)], die Tate-Parameter-Bewertungen wachsen [10.20.1(5)] —
und die Quelle behauptet dort auch keine Invarianz, sondern **braucht** die Differenz (Joshis
Mittelungsargument; deckungsgleich mit Klasse N der Phase 1).

Damit bestätigt sich **Interpretation (A)** der Phase 1 an der Quelle: Die
Normierungs-„tautology" deckt genau den Teil ab, der harmlos ist (Zahlkörper-Elemente), und
sie deckt **nicht** den Teil, der in Thm 6.10.1 die Beweislast trägt (Untilt-abhängige
Größen). Die eigentliche Frage verschiebt sich vollständig auf die **Klassifikation der in
Thm 6.10.1 auftretenden Größen** — welcher Term faktorisiert über L/M-Elemente (Klasse T/B)
und welcher liest Untilt-Daten (Klasse N)? Das ist exakt **P2** (E1/E2-Trennung, Einordnung
von `q_ℓ`).

## 7. Neuer Befund F-NEU-1: interne Spannung § 5.3/§ 8.2 vs. § 8.3 (2023a)

Nicht Teil des P1-Auftrags, beim Lesen gefunden; dokumentiert nach dem Leitprinzip
(Erkenntnis, nicht Positionsverteidigung):

- **Def 8.2.1** (Z. 2947–2960) definiert die Höhe **ausdrücklich mit den normierten
  Bewertungen** („Choose the standard normalization … work with arith(L)^nor_y … work with
  the normalization coordinate λ_y"): h(P) = Σ_v max_j log(|x_j|^{λ_v}_{K_{y_v}}).
- Nach (5.3.3) sind diese auf L_v-Elementen gleich den Standardbewertungen — für **jedes** y.
  Für P ∈ P^n(L) wäre h damit die klassische (y-unabhängige) Höhe.
- **Prop 8.3.1** (Z. 2990–3004) behauptet jedoch: „h_{arith(L)} : P^n(L) → R depends
  **non-trivially** on arith(L)", Beweis: „y ↦ |p|_{K_y} is a non-constant function" — das ist
  die **kanonische (un-normierte)** Bewertungsfunktion aus Rem 2.7.1.

> **NACHTRAG [P 2026-09-24] — WIDERLEGT** Diese Domänenwiedergabe der Prop. 8.3.1 ist ungenau: Die definierte normierte Höhe ist dort auf `P^n(\overline L)` angesetzt, und die Nichtkonstanz wird für diese Höhe behauptet; der Beweis benutzt eine unnormierte lokale Größe. Behauptung, Beweisweg und Domäne nicht als zwei unabhängig gewordene Höhenclaims umdeuten. Die separate Thm.-8.7.1-Stelle zu `L^*` bleibt zu prüfen.
> **Beleg:** `R21_PRIMARY_SOURCE_CORRECTIONS_2026-09-24.md` §§R21-E01/E04; `../../../../_inventur/global/berichte/R21-ASTRA-ENDBEFUND-1-2026-09-24.md` §4.
- **Rem 8.3.2** (Z. 3008–3015): „Regardless of how valuations are normalized … the height
  computed in one may not agree with that in the other … Especially, the normalization of
  arith(L)^nor_{y1} **cannot be carried over** to arith(L)^nor_{y2}."

Drei Lesarten, lokal nicht entscheidbar (keine Fehlerbehauptung, eine Beobachtung am Text):

1. **(i) Höhen werden faktisch kanonisch (un-normiert) gerechnet** — dann trägt die
   „same normalization"-Begründung für bewegliche Größen in Thm 6.10.1 nichts, denn die
   kanonischen Skalen sind beweisbar verschieden [10.20.1(3)].
2. **(ii) Die y-Abhängigkeit betrifft nur Punkte mit Koordinaten in L̄ \ L** (über die vom
   Arithmeticoid gewählten Einbettungen/Konjugierten) — dann ist Prop 8.3.1 für P^n(L) zu weit
   formuliert, und die Aussage ist mit N1′ verträglich.
3. **(iii) „cannot be carried over" meint die Familienaussage** (kein y-uniformes Normieren,
   Rem 2.7.1) — dann widerspricht sie der punktweisen Standardisierung nicht, und Prop 8.3.1
   wäre als Familien-/Strukturaussage zu lesen.

**In allen drei Lesarten bleibt der Kernbefund aus § 5–6 bestehen.** Die Spannung ist aber für
Teil 4 (Einordnungspapier) dokumentationswürdig und ein natürlicher Kandidat für die offene
Korrespondenz-Option (User-Entscheid, vgl. Tor-Familie Teil 3).

> **NACHTRAG [P 2026-09-24] — IRREFÜHREND** „In allen drei Lesarten stabil“ ist zu stark. ATS IV S. 13 spricht von `\overline L^*`, nicht `L^*`; daraus folgt der Ausschluss von Lesart (ii) nicht. ATS II½ Thm. 8.7.1 nennt hingegen wirklich `L^*` und ist als eigenständiges Indiz zu würdigen. Die F-NEU-1-Korrespondenz bleibt offen, ohne dass eine ATS-Widerlegung behauptet wird.
> **Beleg:** `R21_PRIMARY_SOURCE_CORRECTIONS_2026-09-24.md` §R21-E01; `../../../../_inventur/global/berichte/R21-ASTRA-ENDBEFUND-1-2026-09-24.md` §§1/4.

## 8. Auswirkungen auf die übrigen Arbeitspakete

- **P2 (E1/E2-Trennung, `q_ℓ`-Einordnung):** bleibt der nächste substanzielle Schritt; durch
  § 5–6 präzisiert: Zu klären ist pro Term von Thm 6.10.1, ob er über L/M-Element-Bewertungen
  faktorisiert (dann Klasse T/B, von der Identifikation erfasst) oder Untilt-Daten liest
  (dann Klasse N, von der Identifikation NICHT erfasst). Materialbasis: 10.20.1(2)
  (Kummer-p-Multiple = log-Kummer-Indeterminacy) und Rem 10.20.4 (Tate-Parameter über
  variierenden Untilts).
- **P3 (Minimalmodell zur Isometriefrage):** in der ursprünglichen Form **weitgehend
  gegenstandslos** — die Frage ist quellenseitig auf beiden Ebenen beantwortet: auf
  L-Elementen wirkt φ (nach Normierung) isometrisch **per definitionem** (§ 5.3); auf
  Untilt-Ebene ist die Wirkung beweisbar **nicht** isometrisch [10.20.1(3,5)]. Ein
  Minimalmodell hätte nur noch illustrativen Wert; das P3-Abbruchkriterium greift. Kein
  Rechenlauf nötig — damit entfällt auch die Präregistrierungs-/Fremdoperator-Frage für P3.
- **P4 (Fixpunktfrage):** entlastet — D-1 zeigt Bewegung der Normierungskoordinate entlang
  der kanonischen Faser; ein Fixpunkt-Standardpunkt müsste außerhalb solcher Fasern liegen,
  wofür lokal nichts spricht (ATS III Rem 4.4.2 zählt die Standardpunkt-Wahlen abzählbar auf).
  Bleibt als Rest-Vorsichtsklausel geführt, ist aber nicht mehr tragend.
- **P5 (Nur-global-Mechanismen, B2):** unberührt; F-NEU-1-Lesart (iii) liefert ggf. ein
  weiteres Exemplar (Familien- vs. Punktaussage) für den Katalog.

## 9. Ehrlichkeitsblock

1. **Kein Beweis-Nachvollzug:** Thm 6.10.1 (ATS IV) wurde weiterhin nicht Zeile für Zeile
   nachvollzogen; diese Note entscheidet nur M-1 und die Lemma-Frage auf Definitionsebene.
2. **D-1 ist eigene Ableitung** aus wörtlich zitierten Quellenaussagen (elementare Algebra +
   Proportionalitätsargument), kein Satz Joshis; mit zwei markierten Vorsichtsklauseln.
3. **F-NEU-1 ist eine Textbeobachtung,** keine Fehlerbehauptung gegen Prop 8.3.1; drei
   Lesarten offen benannt.
4. **OCR-Basis:** pdftotext-Extrakte; geprüfte Kernstellen ((5.3.3), 5.10.1(4), 10.20.1(3))
   sind formelartig einfach und OCR-robust; „ptvh-power" als „p_v-th power" gelesen.
5. **Gates (QUALITY_RULES § 7):** G1 — alle Aussagen sind auf die konkret gelesenen
   Textstellen geklammert (Zeilenangaben je Zitat); G2/G3 — nicht anwendbar (keine
   Messung/Simulation, keine Kennzahlen; D-1 ist deduktiv).
6. **Kein Claim-Upgrade:** Nichts hier ist eine Aussage über die Korrektheit von Joshis
   abc-Beweis, über Mochizuki oder über RH. Es ist die Klärung EINER Definitionsfrage samt
   ihrer Konsequenz für unser geplantes Lemma.


---

> **NACHTRAG [C 2026-08-13] — PRÄZISIERT (§ 5 N3-Einstufung und § 6 Definitorik sind
> zweigabhängig).** Die Teil-5-Volltextklärung von F-NEU-1
> (`../../DRAFT__Joshi_ATS_Substance_Verification/_proof-notes/P1_FNEU1_VOLLTEXT_2026-08-13.md`)
> legt ein Trilemma frei: Die Quelle nennt keine Auswahlregel für λ_y. Unter Zweig (a)
> (AW-Bindung per (5.3.3) — die Lesart dieser Note) gelten N3-gegenstandslos und die
> Definitorik wie hier verbucht, ABER Prop 8.3.1/§ 8.5/Thm 8.7.1/Example 8.8.1 und die
> abc-Heuristik IV § 1.5(6) verlieren ihren Gegenstand. Unter Zweig (c) (stellenselektive
> Freiheit — die Lesart, die Joshis GEBRAUCH via III Cor 4.2.2.4 verlangt) ist N3 nicht
> gegenstandslos, sondern beschreibt die operative Praxis, und die Tautologie-Einstufung
> der Identifikation gilt nicht unbedingt. D-2 (ebd.): Die Produktformel allein gibt nur
> einen globalen Skalar frei — Zweig (c) braucht also eine ungenannte Zusatzregel; genau
> das ist die S16-Stelle der Teil-5-Sockelprüfung. Unberührt: die Untilt-Ebene (§ 6, 2. Teil)
> und D-1. **Beleg:** Teil-5-P1-Note § 5 (Trilemma), § 3 (D-2), § 7 (Korrespondenzfrage).
