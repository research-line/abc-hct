# R6-1 — Ersatzargument für S8/B-4 (O-Box-Enthaltensein, ATS III Thm 9.11.1)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21952486` · Version v0.3 DOI: `10.5281/zenodo.23093243`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-09-06):** Dieses Dokument enthält 12 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT; historische und neue Nachträge sind mitgezählt, P07-Gesamtabnahme und Consumer-Sweep bleiben offen.

**Dokumenttyp:** Reparaturarbeit mit eigenen Lemmata und Beweisen. **Phase:** Teil 6 / Position R6-1.
**Datum:** 2026-08-13 · **Agent:** independent-review-pass (Opus 5), Reparatur-Worker R6-1 · **Host:** <compute-host>
**Gegenstand:** Der in `P3_SCHRANKE_S8_S7_2026-08-13.md` als **G-1** (plus **D-1**) typisierte Kernschritt
B-4 im Beweis von ATS III Thm 9.11.1.
**Primärquellen:** `abc_forensik/_sources/2026-05-20_creative_innovation/joshi_ats_III_corollary_312_2401.13508.txt`
(Sigel `III:`, 8761 Zeilen) und `…/joshi_ats_IV_abc_2403.10430.txt` (Sigel `IV:`, 3971 Zeilen).
**Pflichtlektüre gelesen:** `P0_SCHEITERKRITERIEN_2026-08-13.md` (Abschnitt R6-1 + Verfahrensregeln),
`P3_SCHRANKE_S8_S7_2026-08-13.md` (vollständig).

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Die P07-Gegenprüfung erhält den algebraischen Boxtransport (Lemma 1–3) unter seinen expliziten Voraussetzungen. Die weitergehende Volumenschließung ist nicht abgenommen: Haar-/Betragsnormierung, Darstellungsunabhängigkeit und der gewichtete Mittelterm benötigen zusätzliche Verträge. Die unten erhaltenen historischen A-/Schließungsurteile sind entsprechend enger zu lesen.
> **Beleg:** [P07-Detailreview §A3–A5](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-391.

---

## § 1 Befundwiederholung (drei Sätze)

Thm 9.11.1 ist eine **Maß**-Aussage über `Vol(Θ̃^I)`, sein erklärtes Vorbild Thm 9.9.1 dagegen eine
**Supremums**-Aussage über `‖Θ̃^I‖`, bei der laut Joshis eigenem Beweistext *ein* vorgezeigtes Element
genügt (III:6360–6363) — ein Element hat aber Maß null. Der Beweis überbrückt die Differenz mit dem
Satz *„This in turn is clear from the construction of these sets: they contain the classes Ξ_z … and so
contain a subset of the type Lemma 9.10.7.1 with τ_j = logBK(Ξ_{0,z_j,w}) (for suitable j)"*
(III:6840–6843), also mit einer unbegründeten Aufwertung von Element-Enthaltensein zu
**Box**-Enthaltensein, wofür Lemma 9.10.7.1 eine volle `O`-Box `(τ₁O_{E₁}) ⊗ … ⊗ (τ_nO_{E_n})`
verlangt (III:6722–6724). Verschärfend: `Θ̃` ist als *konvexer Abschluss* definiert (III:6100–6106),
„konvex" heißt bei Joshi `Z_p`-Modul (III:6777–6779), und die benötigte `O_E`-Struktur sitzt
nachweislich auf der *anderen* Seite von `log_BK`, nämlich auf der B-Ring-Seite (III:2270–2275).

---

## § 2 Direktroute — die Reparatur

### 2.0 Die Beobachtung, die alles trägt

Die gesuchte `O`-Struktur muss **nicht** transportiert werden, weil sie am Zielort bereits
definitorisch vorhanden ist: Die **Hülle** ist per Definition eine `O`-Box.

> „Then the hull of S, denoted here by hull(S), is the smallest subset hull(S) ⊂ E₁ ⊗_{Q_p} ··· ⊗_{Q_p} E_n
> of the tensor product such that hull(S) ⊃ S and whose image in the direct sum decomposition on the
> right is of the form ⊕_α λ_α O_{E'_α} where 0 ≠ λ_α ∈ O_{E'_α}." — III:6712–6718

Und die maßgebliche Größe der ganzen Kette ist nicht das Haar-Maß von `Θ̃`, sondern das Volumen
dieser Hülle:

> „Since Θ̃^I_Joshi (resp. Θ̃^I_Mochizuki) are contained in adelic compact sets, one can compute
> volumes of the smallest compact subset containing these sets." — III:6519–6523
>
> „More precisely, Vol(Θ̃^I_Mochizuki) is the volume of the smallest compact set (of a suitable sort
> chosen below) containing Θ̃^I_Joshi." — III:6526–6530

Die einzige „suitable sort", die *below* definiert wird, ist die Hülle (§ 9.10.7, III:6707–6718).
ATS IV schreibt das durchgängig aus: `− (1/ℓ*) log Vol(hull(Θ̃^{I,M,φ(y₀)}))` (IV:3192–3196) und
`− (1/ℓ*)·log Vol(hull(Θ̃^I_{M,p}))` in (6.11.1) (IV:3400–3406).

Damit reduziert sich die Aufgabe auf: **Wie groß ist die Hülle einer Menge, von der man ein einziges
Element kennt?** Antwort: groß genug — und Joshi sagt das an zwei Stellen selbst, ohne es zu beweisen:

> Lemma 9.10.2.2(3)(4): „Vol(λO_E) = sup{|s|_E : s ∈ λO_E} = |λ|_E … for any s ∈ λ·O_E … one has the
> tautology |λ|_E = Vol_E(S) ≥ |s|_E." — III:6610–6616
>
> § 9.10.5: „This allows us to compute Vol_E for suitable subsets using absolute values and hence the
> two calculations will yield the same lower estimates." — III:6697–6698

Der letzte Satz ist genau die Behauptung „Maß-Rechnung und Betrags-Rechnung liefern dieselben unteren
Schranken", also genau die Brücke von Thm 9.9.1 zu Thm 9.11.1 — als Nebenbemerkung hingeschrieben,
nirgends bewiesen. **§ 2.1–2.5 beweisen sie für den hier gebrauchten Fall.**

> **NACHTRAG [P 2026-09-06] — IRREFÜHREND**
> Die Maß-Betrags-Gleichsetzung ist nicht normierungsfrei: Für additives μ_E(O_E)=1 und gemeinsamen |p|=p^(−c) gilt μ_E(aO_E)=|a|^([E:Q_p]/c). Daher folgt die behauptete Brücke nicht allein aus der zitierten Betragsaussage. Der später benutzte gewichtete Mittelterm hat sogar mit einem tatsächlichen Gradgewicht einen Gegenzeugen; siehe Nachtrag zu Satz 4.
> **Beleg:** [P07-Detailreview §A4](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-392.

### 2.1 Rahmen und Bezeichnungen

Fixiert sei `w ∈ V^{odd,ss}`, `p = p_w`. Seien `E₁, …, E_n` endliche Erweiterungen von `Q_p`
(im Anwendungsfall die Faktoren `L'_{w,j}`, `j = 1, …, n`, mit `n = ℓ*`; zur Indexfrage siehe
Bemerkung 2.7). Setze

```
A := E₁ ⊗_{Q_p} E₂ ⊗_{Q_p} … ⊗_{Q_p} E_n ,      f : A ≅ ⊕_α E'_α   (III:6707–6710, III:6754–6758)
```

mit `E'_α` endlichen Erweiterungen von `Q_p` (Joshi: *„into a direct sum of p-adic fields F_α ⊃ Q_p"*,
III:6756–6758). Alle Beträge `|·|_{E_j}`, `|·|_{E'_α}` seien die eindeutigen Fortsetzungen des durch
Thm 7.7.3.1 fixierten Betrags auf `C_p`:

> „Choose a normalization of the p_w-adic valuation on, C_{p_w}, a completed algebraic closure of
> Q_{p_w} to be such that for any uniformizer π_w ∈ O_{L'_w} one has |π_w|_{C_{p_w}} = p_w^{-1}."
> — III:3531–3534

*(Korrektur zu P3: dieser Anker steht bei III:3531–3534, nicht bei III:6531–6534; P3 § 1(a),
dritter Spiegelstrich, nennt versehentlich die Zeilen der § 9.10-Passage. Der Beleg selbst trägt.)*

Für `τ ∈ O_{E'}` und die Bewertungsringe gilt die im Folgenden ständig benutzte ultrametrische
Elementarcharakterisierung `y ∈ τO_{E'} ⟺ |y| ≤ |τ|`.

### 2.2 Lemma 1 (Hüllen-Elementaria)

**Aussage.** Sei `S ⊂ A` nicht leer und `hull(S)` existent im Sinne von III:6712–6718, also
`f(hull(S)) = ⊕_α λ_α O_{E'_α}` mit `0 ≠ λ_α ∈ O_{E'_α}`. Dann:

1. `S ⊆ hull(S)`.
2. `hull(hull(S)) = hull(S)` (Idempotenz).
3. Ist `T ⊆ hull(S)` und existiert `hull(T)`, so `hull(T) ⊆ hull(S)`.

**Beweis.** (1) ist Teil der Definition (`hull(S) ⊃ S`). (2): `hull(S)` hat selbst die geforderte
Gestalt und enthält sich selbst; die *kleinste* Menge dieser Gestalt, die `hull(S)` enthält, ist
folglich `hull(S)`. (3): `hull(S)` ist eine Menge der geforderten Gestalt, die `T` enthält; da
`hull(T)` die kleinste solche ist, folgt `hull(T) ⊆ hull(S)`. ∎

*Kein Import. Reine Definitionsentfaltung.*

### 2.3 Lemma 2 (Komponenten-Isometrie reiner Tensoren)

**Aussage.** `A = E₁ ⊗_{Q_p} … ⊗_{Q_p} E_n` ist eine endliche étale `Q_p`-Algebra; die Zerlegung
`f : A ≅ ⊕_α E'_α` ist die Zerlegung in Körper, und die Projektionen `π_α : A → E'_α` sind
`Q_p`-Algebrenhomomorphismen. Für jedes `j` ist `σ_{j,α} : E_j → E'_α`, `a ↦ π_α(1⊗…⊗a⊗…⊗1)`, eine
Körpereinbettung, und es gilt `|σ_{j,α}(a)|_{E'_α} = |a|_{E_j}`. Folglich für jeden reinen Tensor
`x = a₁ ⊗ … ⊗ a_n`:

```
|π_α(x)|_{E'_α} = ∏_{j=1}^{n} |a_j|_{E_j}      für JEDES α.                                  (2.3.1)
```

**Beweis.** *Étale-Zerlegung:* `char Q_p = 0`, also ist jedes `E_j/Q_p` separabel und endlich. Für
`n = 2`: `E₁ = Q_p(θ)` mit Minimalpolynom `g`; dann `E₁ ⊗_{Q_p} E₂ ≅ E₂[X]/(g)`, und `g` zerfällt über
`E₂` in **paarweise verschiedene** irreduzible Faktoren `g = ∏_α g_α` (Separabilität), also nach dem
chinesischen Restsatz `≅ ∏_α E₂[X]/(g_α)` mit `E₂[X]/(g_α)` Körper. Iteration über `n` liefert die
Behauptung; die Projektionen sind als Restklassenabbildungen Algebrenhomomorphismen. *Isometrie:*
`σ_{j,α}` ist ein `Q_p`-Algebrenhomomorphismus zwischen Körpern, also injektiv, also eine
Körpereinbettung. `Q_p` ist vollständig, `E'_α/Q_p` algebraisch; nach dem Eindeutigkeitssatz für die
Fortsetzung eines Betrags auf einen vollständigen Körper (Neukirch, *Algebraic Number Theory*,
Kap. II, Satz 4.8) ist `|·|_{E'_α}∘σ_{j,α}` **die** Fortsetzung von `|·|_p` auf `E_j`, also gleich
`|·|_{E_j}`. *Formel (2.3.1):* `π_α` ist multiplikativ und `x = ∏_j (1⊗…⊗a_j⊗…⊗1)` in `A`, also
`π_α(x) = ∏_j σ_{j,α}(a_j)`, Betrag `= ∏_j |a_j|_{E_j}`. ∎

**Import-Vermerk.** Joshi weist `f` textlich nur als *„an isomorphism of finite dimensional Banach
spaces over Q_p"* aus (III:6759–6761). Ich verschärfe zu **Algebren**-Isomorphismus. Das ist textlich
gedeckt, weil Joshi als Ziel *„a direct sum of p-adic **fields** F_α"* angibt (III:6756–6758) — eine
Zerlegung in Körper ist die Idempotentenzerlegung der Algebra und nur als solche kanonisch. Die
Verschärfung ist **tragend**: bei einem bloßen Banachraum-Isomorphismus wären die Komponentenbeträge
nur bis auf Konstanten vergleichbar, und Thm 9.11.1 hat laut P3 (§ 1(b), „Verschärfend — die
Skalierung") keinen Spielraum für Konstanten. Ledger-Zeile R6-01.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Der Zielraum „Summe von Körpern“ macht den angegebenen Banachraumisomorphismus allein noch nicht zum Algebrenisomorphismus. Die kanonische étale Zerlegung existiert, ihre Identität mit dem tatsächlich verwendeten f muss aber nachgewiesen werden. Unter dieser Identifikation und einem gemeinsamen Grundbetrag bleibt Lemma 2 korrekt.
> **Beleg:** [P07-Detailreview §A3](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-393.

### 2.4 Lemma 3 (Box-Transport: ein reiner Tensor erzeugt die Box in der Hülle)

**Aussage.** Sei `S ⊆ A` mit existierender Hülle, und sei `x = τ₁ ⊗ τ₂ ⊗ … ⊗ τ_n ∈ S` ein reiner
Tensor mit `τ_j ∈ E_j^*` und `∏_j |τ_j| ≤ 1`. Dann gilt

```
B := (τ₁O_{E₁}) ⊗_{Z_p} (τ₂O_{E₂}) ⊗_{Z_p} … ⊗_{Z_p} (τ_nO_{E_n})   ⊆   hull(S).            (2.4.1)
```

**Beweis.** Setze `ρ := ∏_j |τ_j| ∈ (0,1]`. Schreibe `f(hull(S)) = ⊕_α λ_α O_{E'_α}`.

*Schritt 1 (Größe der Hüllenparameter).* Nach Lemma 1(1) ist `x ∈ hull(S)`, also
`π_α(x) ∈ λ_α O_{E'_α}` für alle `α`, also `|λ_α| ≥ |π_α(x)| = ρ` nach (2.3.1).

*Schritt 2 (Komponentenschranke für die Box).* Ein beliebiges Element von `B` ist eine endliche Summe
`b = Σ_k c_k · (a_1^{(k)} ⊗ … ⊗ a_n^{(k)})` mit `c_k ∈ Z_p` und `a_j^{(k)} ∈ τ_jO_{E_j}` (das
`Z_p`-Tensorprodukt wird von reinen Tensoren `Z_p`-linear erzeugt). Für jedes `α` und jedes `k` gilt
nach (2.3.1)

```
|c_k · π_α(a_1^{(k)} ⊗ … ⊗ a_n^{(k)})| = |c_k| · ∏_j |a_j^{(k)}| ≤ 1 · ∏_j |τ_j| = ρ ,
```

denn `|c_k|_p ≤ 1` und `|a_j^{(k)}| ≤ |τ_j|`. Die Ultrametrik liefert `|π_α(b)| ≤ max_k(…) ≤ ρ`.

*Schritt 3 (Zusammensetzen).* Aus Schritt 1 und 2: `|π_α(b)| ≤ ρ ≤ |λ_α|`, also
`π_α(b) ∈ λ_α O_{E'_α}` für alle `α`, also `b ∈ hull(S)`. Da `b ∈ B` beliebig war, folgt (2.4.1). ∎

**Bemerkung.** Der Beweis benutzt an keiner Stelle, dass `S` selbst eine Box, ein `O`-Modul oder auch
nur ein `Z_p`-Modul ist. Er benutzt ausschließlich: `x ∈ S`, die Gestalt der Hülle, die
Komponenten-Isometrie und die Ultrametrik. **Damit entfällt die Notwendigkeit, eine `O_E`-Struktur
über `log_BK` zu transportieren** — der Kern von G-1.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Der Boxtransport trägt. Kürzer gilt für O_tensor=im(⊗_(Z_p)O_Ei) und O_A^max=⊕O_E'α: O_tensor⊂O_A^max und xO_tensor⊂xO_A^max⊂hull(S). Das braucht die echte Algebrenzerlegung und eine existente O_A^max-Hülle, aber keine gemeinsame Betragsnormierung. Ein Nullmaß der ursprünglichen Punktmenge oder Z_p-Spanne widerlegt diese Hülleninklusion nicht.
> **Beleg:** [P07-Detailreview §A3](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-394.

### 2.5 Satz 4 (Ersatz für B-4) — bewusst **global pro Rationalprimzahl** formuliert

**Vorbemerkung zur Formulierung.** Man könnte Lemma 3 stellenweise (pro `w`) anwenden und danach über
`w` multiplizieren — so geht Joshis Beweis vor: *„Since Θ̃^I_Mochizuki … is adelic, and weighted
volumes are defined multiplicatively, one may work with components Θ̃^I_{Mochizuki,w} for each w ∈ V"*
(III:6828–6832). Innerhalb **einer** Rationalprimzahl `p` verlangt dieser Split aber, dass
Hüllenbildung und Zerlegung des Tensorprodukts `⊗_{w|p}` **kommutieren**, also
`Vol(hull(Θ̃_p)) = ∏_{w|p} Vol(hull(Θ̃_w))`. Multiplikativität ist nach (9.10.3.1) (III:6633–6635) nur
für **box-förmige** Mengen definitorisch; für Hüllen beliebiger Mengen ist die Kommutation im Extrakt
**nirgends bewiesen** (ATS IV benutzt sie als Display, IV:3400–3406). Ich vermeide sie, indem ich
Lemma 3 **einmal über alle Faktoren einer Rationalprimzahl gleichzeitig** anwende.

**Aussage.** Sei `p` eine Rationalprimzahl mit `V_p^{odd,ss} ≠ ∅`, sei `F_p` die (endliche)
Indexfamilie der Tensorfaktoren, in deren Tensorprodukt `A_p = ⊗_{ι ∈ F_p} E_ι` (über `Q_p`) die
`p`-Komponente `Θ̃^I_{Mochizuki,p}` lebt, und enthalte `Θ̃^I_{Mochizuki,p}` den reinen Tensor
`x_p = ⊗_{ι ∈ F_p} τ_ι` mit `τ_ι ∈ O_{E_ι}`. Seien die Gewichte `γ_ι ∈ (0,1]` (§ 9.10.5,
III:6690–6694). Dann gilt

```
Vol^Γ( hull( Θ̃^I_{Mochizuki,p} ) )  ≥  ∏_{ι ∈ F_p} |τ_ι|^{γ_ι}  ≥  ∏_{ι ∈ F_p} |τ_ι| .      (2.5.1)
```

**Beweis.** Nach Lemma 3 (angewandt mit `S := Θ̃^I_{M,p}`, `n := |F_p|`) gilt
`B_p := ⊗_{ι ∈ F_p}(τ_ιO_{E_ι}) ⊆ hull(Θ̃^I_{M,p}) =: S'`. Die Hypothesen von Lemma 9.10.7.1
(III:6722–6731) sind erfüllt:

- `S' ⊃ S := B_p` — nach Lemma 3.
- `τ_ι ∈ O_{E_ι}`: für die aktiven Faktoren ist nach (9.9.3), III:6459–6463,
  `|τ_ι| = |q_{w;j}^{1/2ℓ}| < 1` unter der Normierung III:3531–3534; für die übrigen ist `|τ_ι| = 1`
  (Einheitsnorm, III:6382–6385). (Damit ist auch die von P3 als **N-3** notierte, im Original
  unausgesprochene Hypothese explizit erledigt.)
- „an element `s₁ ⊗ … ⊗ s_n ∈ S` with `s_i ∈ τ_iO_{E_i}`": wähle `s_ι := τ_ι`; dann ist
  `⊗_ι s_ι = x_p ∈ B_p` wegen `1 ∈ O_{E_ι}`. (Ebenfalls N-3.)
- `Γ_p` wie in § 9.10.5: reziproke Körpergrade `1/[L'_{w_i} : L_{mod,v}]`, also `γ_ι ∈ (0,1]`.

Lemma 9.10.7.1 liefert `Vol^Γ(hull(S')) ≥ Vol^Γ(hull(S)) ≥ Vol^{Γ_p}(S) ≥ ∏|s_ι|^{γ_ι} ≥ ∏|s_ι|`.
Nach Lemma 1(2) ist `hull(S') = hull(hull(Θ̃^I_{M,p})) = hull(Θ̃^I_{M,p})`. Einsetzen von `s_ι = τ_ι`
ergibt (2.5.1). ∎

> **NACHTRAG [P 2026-09-06] — WIDERLEGT**
> Die erste Ungleichung von (2.5.1) ist unter dem angegebenen allgemeinen Vertrag falsch: Für E/Q_3 unverzweigt quadratisch, |3|=1/3, γ=1/[E:Q_3]=1/2 und S={3} ist Vol^Γ(hull S)=(1/9)^(1/2)=1/3<1/√3=|3|^γ. Der ungewichtete Endpunkt gilt hier mit Gleichheit. Test 32 prüft dies exakt über positive Quadrate; kein Gegenbeispiel zur tatsächlichen ATS-Familie. Satz 4/Korollar 5 brauchen eine erneute Volumenbindung, nicht nur einen Kollationszahlenwert.
> **Beleg:** [P07-Detailreview §A4](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-395.

**Was diese Fassung einspart.** Die Vertauschbarkeit von Hüllenbildung und Zerlegung *innerhalb* einer
Rationalprimzahl wird **nicht gebraucht**. Übrig bleibt nur die Zusammensetzung *über* die
Rationalprimzahlen hinweg — und die ist definitorisch, nicht beweisbedürftig: das adelische Volumen
ist als Produkt der lokalen definiert (`Vol(∏_{w∈V}(λ_w·O_{L'_w})) = ∏_{w∈V} Vol_{L'_w}(λ_w·O_{L'_w})`,
(9.10.4.1), III:6673–6676), und ATS IV wiederholt es: *„the global volume will be the product of the
local volumes at each prime p ∈ V_Q"* (IV:3159–3160). Faktoren über verschiedenen `p` leben ohnehin
über verschiedenen `Q_p`, ein Tensorprodukt über sie hinweg existiert gar nicht.

### 2.6 Korollar 5 (Thm 9.11.1 in Hüllen-Form)

**Aussage.** Unter den Voraussetzungen von Thm 9.11.1 und mit `Vol(Θ̃^I) := Vol^Γ(hull(Θ̃^I))` gilt

```
Vol(Θ̃^I_{Mochizuki}) ≥ ∏_{w ∈ V^{odd,ss}} |q_w^{1/2ℓ}|^{ℓ*} .
```

**Beweis.** Vier Schritte, alle bereits im Text oder in § 2.5 belegt.

*(a) Das Element existiert und ist ein reiner Tensor.* Thm 9.9.1s Beweis eröffnet mit
*„One exhibits an element, namely ξ_z = ξ^{Joshi}_{zΘ} (resp. ξ_z = ξ^{Mochizuki}_{zΘ}), of Θ̃^Ĩ_Joshi,
Θ̃^Ĩ_Mochizuki, Θ̃^I_Joshi, Θ̃^I_Mochizuki for which the absolute value can be computed"*
(III:6351–6358). Strukturell: `Θ̃^Ĩ_Mochizuki` ist der konvexe Abschluss von `Ψ^{Mochizuki}_{Σ̃_{L'}}`
(III:6100–6106) und enthält deshalb `Ψ` selbst, also insbesondere das Tupel der `log_BK(ξ_{·})`;
`Θ̃^I_Mochizuki` ist nach Thm-Def 9.8.1.1(6) das **Bild** von `Θ̃^Ĩ_Mochizuki` unter dem Homomorphismus
`Ĩ^Q_{Mochizuki} → I^Q_{Mochizuki}` (III:6110–6122), also unter dem Übergang von der Produkt- zur
Tensorpacket-Darstellung über der Indexmenge `A = ∏_{j=1}^{ℓ*} S_j` aus Thm-Def 9.8.1.1(5)
(III:5991–6013). Bilder von Tupeln unter diesem Übergang sind **reine Tensoren**; damit liegt
`x_p = ⊗_ι τ_ι` in `Θ̃^I_{Mochizuki,p}`. *(Eine **zweite**, davon verschiedene Tensorierung — über die
Stellen `w|p`, `(a_w) ↦ ⊗_{w|p}(a_w)`, mit der Kreuznorm-Eigenschaft `‖⊗a_w‖ = ∏|a_w|` — beschreibt
§ 9.9 gesondert, III:6405–6427. Dass beide dieselbe Algebra liefern, ist Teil von R6-08 und wird hier
nicht bewiesen.)* Dasselbe Muster (Vorzeigen eines reinen Tensors) benutzt Joshi bereits in
Thm 7.7.3.1: *„the set Θ̃^{B̆}_{Joshi,p} contains a pure tensor ⊗_{w|p}Z_w such that …"*
(III:3554–3559).

*(b) Zusammensetzung über die Rationalprimzahlen.* Das adelische Volumen ist als Produkt der lokalen
**definiert** ((9.10.4.1), III:6673–6676; IV:3159–3160), und das Produkt ist endlich: *„Note that the
product is finite by Corollary 9.8.1.3"* (III:6832–6835), Cor 9.8.1.3 (Kompaktheit, III:6162–6172) ist
bewiesen. Die Stellen `w ∉ ∪_p V_p^{odd,ss}` tragen den Faktor 1 bei: *„by Lemma 9.8.2.7,
|log_p(1+p*_w)|_{L'_w} = |p*|_{L'_w}. So log_BK(1+p*) contributes an element of unit norm in the
product"* (III:6382–6385), passend zur Endlichkeitsbedingung `λ_w ∈ O^*_{L'_w}` in § 9.10.4
(III:6669–6670). **PASS** (deckt sich mit P3, B-5). *Die von Joshi zusätzlich vorgenommene Zerlegung
in Komponenten pro Stelle `w` innerhalb eines `p` (III:6828–6832) wird hier **nicht** benutzt; siehe
die Vorbemerkung zu Satz 4.*

*(c) Lokale Schranke.* Zu zeigen bleibt, wie Joshi selbst formuliert, *„the inequality
Vol(Θ̃_{Mochizuki,w}) ≥ q_w^{1/2ℓ · ℓ*}"* (III:6832–6838) — hier in der `p`-gebündelten Fassung. Nach
Satz 4 ist `Vol(hull(Θ̃^I_{M,p})) ≥ ∏_{ι ∈ F_p} |τ_ι|`, und die aktiven Faktoren sind nach (9.9.5),
III:6474–6484, gerade
`∏_{w ∈ V_p^{odd,ss}} ∏_{j=1}^{ℓ*} |log_BK(ξ_{w,j})|_{L'_w,j} = ∏_{w ∈ V_p^{odd,ss}} |q_w^{1/2ℓ}|^{Σ_{j=1}^{ℓ*} j²/ℓ*²}`;
alle übrigen tragen 1. Die Bündelung nach `p` ist genau die von (9.9.6), III:6487–6498.

*(d) Exponentenvergleich.* Mit `n = ℓ*` und `|q_w^{1/2ℓ}| < 1` ist
`|q|^{Σ j²/n²} ≥ |q|^{n} ⟺ Σ_{j≤n} j²/n² ≤ n ⟺ (n+1)(2n+1)/(6n) ≤ n ⟺ 4n² − 3n − 1 ≥ 0 ⟺
(4n+1)(n−1) ≥ 0`, wahr für `n ≥ 1`. (Eigene Nachrechnung, deckungsgleich mit P3 § 1(b) B-6.)

Produktbildung über die Rationalprimzahlen gemäß (b) liefert die Behauptung. ∎

### 2.7 Was die Reparatur mitnimmt — und was sie nicht kann

**Miterledigt.** (i) **D-1 entfällt.** Die Reparatur benutzt ausschließlich die *kleingeschriebenen*
Klassen `ξ`, die Thm-Def 9.8.1.1 tatsächlich konstruiert (III:5983–5988, III:6002–6013) — nicht die
`Ξ`-Objekte der B-Ring-Seite. Die von P3 belegte Provenienzlücke („`Ξ` kommt in § 8 und § 9
ausschließlich in den vier Zeilen des 9.11.1-Beweises vor") betrifft damit einen **entbehrlichen
Umweg** des Originalbeweises, nicht die Aussage. (ii) **N-1 entfällt.** Die Diagonalität von
`Ξ_{λ,z,w}` in `λ ∈ O_E` (Def 6.4.3.1, III:2303–2320) wäre nur dann ein Hindernis, wenn man eine
Box *innerhalb* `Θ̃` bräuchte; wir brauchen ein Element. (iii) **N-3 entfällt** (§ 2.5, zweiter und
dritter Spiegelstrich). (iv) **§ 9.10.4 wird mitrepariert.** Die dortige, laut P3 (E2, vierter
Spiegelstrich) in Thm 7.7.3.1 nicht bewiesene Behauptung *„The sets of interest to us, arising in
Theorem 7.7.3.1, contain tensor products of sets of the form ∏_{w∈V}(λ_w · O_{L'_w})"*
(III:6664–6670) ist genau Lemma 3 — richtig für die **Hülle**, unbewiesen für die Mengen selbst.
(v) **Die Hüllen-Multiplikativität innerhalb einer Rationalprimzahl wird entbehrlich.** Joshis
Zerlegung in Komponenten pro Stelle (III:6828–6832) setzt stillschweigend voraus, dass Hüllenbildung
mit der Zerlegung von `⊗_{w|p}` kommutiert; ATS IV benutzt dieselbe Vertauschung als Display
(IV:3400–3406). Im Extrakt ist sie nirgends bewiesen — (9.10.3.1) liefert Multiplikativität nur für
box-förmige Mengen. Die globale Fassung von Satz 4 braucht sie nicht.

**Nicht erledigt: die Indexschicht (N-4, verschärft).** Im Text laufen drei Indizierungen
nebeneinander, ohne dass ihre Identifikation ausgesprochen wird: § 9.9 tensoriert über die Stellen
`w|p` mit Faktoren `L'_w` (III:6405–6418); das Box-Display in 9.11.1 tensoriert bei festem `w` über
`j = 1,…,ℓ*` mit Faktoren `L'_{w,j}` (III:6821–6823); Thm-Def 9.8.1.1(5) setzt aber
`A = ∏_{j=1}^{ℓ*} S_j` mit `S_j H̃¹(arith(L), Z(1)) = ∏_{i=0}^{j+1} H̃¹(arith(L)_{y_i}, Z(1))`
(III:5991–6013) — also **verschachtelt** mit `Σ_j (j+1) ≈ ℓ*²/2` Faktoren, nicht `ℓ*`. Die Auflösung
ist plausibel (die Auffüllfaktoren sind `1 + p*` und tragen nach III:6382–6385 Einheitsnorm, sodass
effektiv `ℓ*` Faktoren übrig bleiben), steht aber nirgends. **Meine Lemmata 1–3 sind
indexagnostisch** — sie gelten für jede endliche Familie `E₁,…,E_n` —, aber Satz 4 und Korollar 5
werden in der Tensoralgebra des Box-Displays (`n = ℓ*`, Faktoren `L'_{w,j}`) formuliert, und dass
dies dieselbe Algebra ist wie die von Thm-Def 9.8.1.1(5) gelieferte, ist eine **Annahme des
Originaltexts, die ich übernehme, nicht beweise**. Das `ℓ*` im Exponenten der rechten Seite und das
`ℓ*` in der Box sind im Text nicht sichtbar dasselbe.

**Nicht erledigt: die Lastverschiebung nach (9.9.2)–(9.9.5).** Siehe § 4.1 und § 6.

---

## § 3 Abschwächungsroute — zeilengenaue Verwendungsanalyse

**Frage:** Welcher Folgesatz der Kette braucht wirklich Maß > 0 einer Box, und würde Supremum +
Volumennormierung genügen?

**Antwort:** **Kein** Folgesatz braucht eine Box in `Θ̃`. Die Kette konsumiert durchgehend
`Vol(hull(Θ̃))`. Die Abschwächungsroute ist damit nicht bloß gangbar — sie ist die Form, in der der
nachgelagerte Text ohnehin schon rechnet.

| Kettenglied | Konsumierte Größe | Wortlaut / Anker |
|---|---|---|
| Thm 9.11.1 | `Vol(Θ̃^I_M)` | III:6795–6806 (rechte Seite `∏_{w∈V^{odd,ss}} \|q_w^{1/2ℓ}\|^{ℓ*}`) |
| § 9.10 Konvention | `Vol(Θ̃) =` Volumen der kleinsten umfassenden Menge geeigneter Art | „Vol(Θ̃^I_Mochizuki) is the volume of the smallest compact set (of a suitable sort chosen below) containing Θ̃^I_Joshi" — III:6526–6530 |
| Cor 9.11.1.1 | dieselbe Größe, logarithmiert und durch `ℓ*` geteilt | „− (1/ℓ*) LogVol(Θ̃^I_Mochizuki) ≥ − Σ_{p,w∈V_p^{odd,ss}≠∅} log \|q_w^{1/2ℓ}\|_{L'_w}" — III:6882–6890 |
| ATS IV § 6.9 | „lower bound for `Vol(Θ̃^I_Mochizuki)`" | „the fundamental estimate … established in [Joshi, 2024c, Corollary 9.11.1.1] provides a lower bound for Vol(Θ̃^I_Mochizuki)" — IV:3142–3144 |
| **ATS IV Thm 6.10.1** | **`Vol(hull(Θ̃))`, ausdrücklich** | „− \|log(q_ℓ^{y₀})\| ≤ − (1/ℓ*) log Vol(hull(Θ̃^{I,M,φ(y₀)}_{ochizuki})) = − (1/ℓ*) log Vol(hull(Θ̃^{I,y₀}_{Mochizuki})) ≤ C_Θ·\|log(q_ℓ^{y₀})\|" — IV:3192–3196; die erste Ungleichung ist ausdrücklich „given by [Mochizuki, 2021c, Corollary 3.12] via [Joshi, 2024c, Corollary 9.11.1.1]" (IV:3197–3198) |
| ATS IV (6.11.1) | `Vol(hull(Θ̃_p))`, lokal zerlegt | „− (1/ℓ*)·log Vol(hull(Θ̃^I_Mochizuki)) = − (1/ℓ*)·Σ log Vol(hull(Θ̃^I_{Mochizuki,p}))" — IV:3400–3406 |
| ATS IV (6.12.1) → 6.1.1 | schreibt `Vol(Θ̃^I_M)` ohne `hull`, leitet aber „By Theorem 6.10.1" ab | IV:3558–3562 |
| 6.1.1 → Vojta (Thm 7.1.1) | nur noch die Zahlenungleichung `C_Θ ≥ −1` | IV:3564–3590 |

**Drei Folgerungen daraus:**

1. **Das entscheidende Glied schreibt `hull` wörtlich hin** (IV:3192–3196). Die schwächere Aussage
   „`Vol(hull(Θ̃)) ≥ …`" — genau das, was Korollar 5 beweist — ist also nicht eine Abschwächung
   gegenüber dem, was gebraucht wird, sondern **exakt das, was gebraucht wird**.
2. **Die Abschwächung ist folgenlos**, weil die literale Lesart die Hüllen-Lesart *impliziert*: aus
   `Θ̃ ⊆ hull(Θ̃)` folgt `Vol(hull(Θ̃)) ≥ Vol_{Haar}(Θ̃)`, also überträgt sich jede untere Schranke
   für das Haar-Maß von `Θ̃` auf die Hülle. Wer die literale Lesart bewiese, hätte die Hüllen-Form
   mitbewiesen; umgekehrt nicht. Die Kette verliert durch den Wechsel nichts.
3. **Die Sandwich-Struktur verlangt die Hüllen-Lesart sogar.** Obere und untere Schranke in
   IV:3192–3196 müssen dieselbe Größe einklammern; die obere ist über `hull` formuliert (und wird in
   (6.11.1), IV:3400–3406, über `hull` bewiesen). Eine untere Schranke für das Haar-Maß von `Θ̃`
   allein würde den Sandwich nicht schließen, ohne den obigen Implikationsschritt — der wieder auf
   die Hüllen-Form führt.

**Zur Vorzeichen-/Richtungsfrage (P3 N-6):** unberührt. Korollar 5 liefert die multiplikative Form;
die Übersetzung in die Log-Form von Cor 9.11.1.1 hängt weiterhin allein an der in Prosa gesetzten
Konvention III:6850–6855 gegen die Formalisierung III:6856–6862. **Das ist eine eigene, hier nicht
reparierte Baustelle** (Position S7, nicht R6-1).

---

## § 4 Scheiterprüfung S1.1 – S1.3

### § 4.1 S1.1 — Zirkel zur λ_y-Auswahlregel

**Kriterium:** *„Jeder Kandidat für den log_BK-Übergang benötigt eine Stellenselektivität, die
äquivalent zur offenen λ_y-Auswahlregel (R6-4) ist → Zirkel; als D-Typ dokumentieren."*

**Ergebnis: FEUERT NICHT — aber knapp, und mit einer präzisierten Restabhängigkeit.**

**(a) Der Übergang selbst braucht keine Stellenselektivität.** Die Reparatur *macht* keinen
`log_BK`-Übergang: Lemma 3 arbeitet vollständig auf der Bildseite von `log_BK` und benötigt dort nur
die Hüllen-Definition, die Étale-Zerlegung und die Ultrametrik. Der Zirkelverdacht bezog sich auf
einen Transport der `O_E`-Struktur von der B-Ring-Seite (III:2270–2275); dieser Transport findet
nicht statt und wird nicht gebraucht.

**(b) Die Last verschiebt sich vollständig auf (9.9.2)–(9.9.5) — dort wurde nachgesehen.** Korollar 5
ruht jetzt auf dem numerischen Wert `∏_j |log_BK(ξ_{w,j})|`, also auf (9.9.3)–(9.9.5). (9.9.4) beruft
sich auf *„the valuation scaling property Theorem 4.2.2.1(4)"* (III:6467). **Thm 4.2.2.1(4) ist keine
Auswahlregel, sondern eine abgeleitete Relation:**

> „(4) … Then one has the following relationship between their valuations
> (4.2.2.2) |−|_{K'_{y_{w,j}}} = |−|^{j²}_{K'_{y_{w,1}}} for j = 1, 2, …, ℓ*." — III:1544–1560

Bewiesen wird sie (III:1577–1594) aus [Joshi, 2023b, Thm 6.9.1] plus einem Isomorphismus lokaler
Ringe nach [Fargues and Fontaine, 2018, Proposition 2.3.20(3)]. Es wird also **nichts gewählt**,
sondern eine Skalierungsbeziehung konstatiert. S1.1 feuert an dieser Tür nicht.

**(c) Die Renormierungsstelle liegt direkt daneben — und berührt die Schranke nicht.** Unmittelbar
im Anschluss steht die R6-3-Stelle:

> Corollary 4.2.2.4: „the non-trivial scaling relationship established by Theorem 4.2.2.1(3) at primes
> w ∈ V^{odd,ss}, forces that suitable (re)normalization of valuations must be introduced at primes
> w ∈ V_{L'} − V^{odd,ss} so that the product formula to continue to hold for each normalized
> arithmeticoid arith(L)^{nor}_{y'_j}." — III:1600–1614

Die Renormierung operiert **ausschließlich an den Stellen `w ∈ V_{L'} − V^{odd,ss}`**. Beide Seiten
der Schranke leben aber an den Stellen `w ∈ V^{odd,ss}`: die rechte Seite ist
`∏_{w∈V^{odd,ss}}|q_w^{1/2ℓ}|^{ℓ*}` (III:6795–6806), und die übrigen Stellen tragen links exakt den
Faktor 1 bei (Einheitsnorm, III:6382–6385; `λ_w ∈ O^*_{L'_w}`, III:6669–6670). Da eine Renormierung
im üblichen Sinn eine Exponentenumskalierung `|·| ↦ |·|^{c_w}` mit `c_w > 0` ist und `1^{c_w} = 1`,
ist die Schranke gegen jede solche Renormierung **invariant**. Das ist ein positiver Robustheitsbefund
und nicht bloß eine Nichtberührung.

**(d) Restabhängigkeit, präzise.** Zwei Punkte bleiben, beide *nicht* λ_y-artig, aber tragend:

- **(9.9.4)s Exponent stimmt nicht sichtbar mit (4.2.2.2).** (4.2.2.2) gibt `|·|_j = |·|_1^{j²}`,
  (9.9.4) gibt `|q^{1/2ℓ}_{w;j}|_{L'_w,j} = |q^{1/2ℓ}_{w;1}|^{j²/ℓ*²}_{L'_w,1}` (III:6467–6471).
  Zwischen beiden steht ein Faktor `1/ℓ*²` im Exponenten, dessen Herkunft im Extrakt nicht
  ausgeschrieben ist. Das ist ein **N-Befund**, kein Zirkel; er betrifft die Kalibrierung, nicht die
  Auswahl. **Ich habe ihn nicht aufgelöst.**
- **Die Kollationsisomorphismen sind nicht als isometrisch ausgewiesen.** `Ψ_Σ` besteht aus den
  Bildern der `ξ_{y,a}` unter *„all (topological) isomorphisms H̃¹(arith(L')_y, Z(1)) ≃
  H̃¹(arith(L')_{y₀}, Z(1)) given by [Joshi, 2023a, Proposition 7.4.1]"* (III:5884–5890). „Topological"
  ist schwächer als „isometrisch". Das war in P3 die offene Z-Prüfung P3-10 („relevant"); durch meine
  Reparatur wird sie **tragend**, weil der gesamte Zahlwert der unteren Schranke jetzt an genau diesem
  einen Element hängt. Ledger-Zeile R6-04. **Nachtrag 2026-08-13:** die Quelle wurde inzwischen
  nachgeschlagen; der Import ist **negativ gestützt**, nicht bloß ungeprüft — § 8.

> **Verdikt S1.1: geprüft, tritt nicht ein.** Kein Zirkel zur λ_y-Auswahlregel; zusätzlich ein
> Invarianz-Argument (c). Aber die Restabhängigkeit (d) ist real und muss im Verdikt stehen.

### § 4.2 S1.2 — Die Abschwächungsroute reißt die Kette

**Kriterium:** *„Die Abschwächungsroute reißt die Kette an einer benannten Stelle (welcher Folgesatz
braucht wirklich Maß > 0 einer Box statt Nichtleere/Supremum? Zeilengenau belegen)."*

**Ergebnis: FEUERT NICHT.** Die Tabelle in § 3 geht die Kette Glied für Glied durch; die Frage „wo
wird Maß > 0 einer Box gebraucht?" hat die Antwort **nirgends**. Das entscheidende Glied ATS IV
Thm 6.10.1 konsumiert wörtlich `log Vol(hull(Θ̃))` (IV:3192–3196), ebenso (6.11.1) (IV:3400–3406).
Korollar 5 liefert genau diese Größe. Zusätzlich: die literale Lesart implizierte die Hüllen-Lesart
(§ 3, Punkt 2), die Abschwächung ist also strikt folgenlos.

**Eine Bruchstelle wäre denkbar und liegt nicht vor:** Wären untere und obere Schranke in IV:3192–3196
über *verschiedene* Größen formuliert (unten `Vol(Θ̃)`, oben `Vol(hull(Θ̃))`), so wäre der Sandwich
in der falschen Richtung offen. Er ist es nicht — beide Seiten stehen über `hull`.

### § 4.3 S1.3 — Modell-Gegenbeispiel für kleines p

**Kriterium:** *„Ein Gegenbeispiel auf Modellniveau (kleines p, explizites E/Q_p): Hull enthält KEINE
volle O_E-Box, obwohl alle Textvoraussetzungen erfüllt sind → stärkster Ausgang, sofort melden."*

**Ergebnis: In der wörtlichen Fassung KANN das Kriterium nicht feuern; in der sachlich gemeinten
Fassung feuert es — gegen den Schritt, nicht gegen den Satz.**

**(a) Wörtliche Fassung: unmöglich.** Die Hülle *ist* per Definition eine `O`-Box: ihr Bild in der
Zerlegung hat die Gestalt `⊕_α λ_α O_{E'_α}` (III:6712–6718). Ein Gegenbeispiel „Hülle ohne `O`-Box"
existiert nicht. Dass das Kriterium so formuliert war, ist selbst ein Befund: es zeigt, dass in P3
(und im Auftrag) die Hüllen-Definition noch nicht als der Ort gelesen wurde, an dem die `O`-Struktur
entsteht.

**(b) Sachlich gemeinte Fassung — sie feuert.** Zu zeigen ist, dass der Schritt B-4 in der Form, in
der er dasteht („`Θ̃` … contain the classes `Ξ_z` … **and so contain** a subset of the type
Lemma 9.10.7.1", III:6840–6843), **nicht allgemeingültig** ist. Explizites Modell:

> Sei `p ≥ 3`, `E := Q_{p²}` die unverzweigte quadratische Erweiterung von `Q_p` (also
> `[E : Q_p] = 2`, `O_E` frei vom `Z_p`-Rang 2). Setze `n = 1`, `E₁ = E`; die direkte
> Summenzerlegung ist trivial (`⊕_α E'_α = E`). Sei `τ ∈ E` mit `|τ| = 1/p`, und sei
> `Ψ := {0, τ}`, `M :=` konvexer Abschluss von `Ψ` `= Z_p·τ`.
>
> - `M` erfüllt alle Textvoraussetzungen: `M` ist ein `Z_p`-Modul, nach Joshis eigenem Kriterium
>   *„the hull is a convex subset as it is an Z_p-module"* (III:6777–6779) also konvex; `M` ist
>   kompakt (stetiges Bild von `Z_p`), erfüllt also Cor 9.8.1.3 (III:6162–6167); `M` enthält das
>   Element `τ` mit `|τ| = 1/p`.
> - **`M` enthält keine Box.** Jede Menge `λO_E` mit `λ ≠ 0` ist ein `Z_p`-Gitter vom Rang 2;
>   `M = Z_pτ` hat Rang 1. Rangargument: `λO_E ⊄ M` für alle `λ ≠ 0`.
> - **Haar-Maß von `M` ist 0**, denn `M` liegt in der 1-dimensionalen `Q_p`-Geraden `Q_pτ` des
>   2-dimensionalen `Q_p`-Vektorraums `E`. Also `LogVol_{Haar}(M) = −∞`.
> - **Die Hülle rettet alles:** `hull(M) = τO_E` (kleinstes `λO_E ⊇ Z_pτ`; `|λ| ≥ |τ|` ist erzwungen
>   durch `τ ∈ M`, und `λ = τ` genügt). `Vol(hull(M)) = |τ| = 1/p > 0` nach Lemma 9.10.2.2(2),
>   III:6606–6607.

**Was das zeigt und was nicht.** Es zeigt: *Element-Enthaltensein impliziert nicht
Box-Enthaltensein im konvexen Abschluss* — der Schritt B-4 ist als allgemeiner Schluss falsch, und
`Vol` kann in der literalen Lesart null sein, obwohl alle im Text genannten Voraussetzungen erfüllt
sind. Es zeigt **nicht**, dass Joshis `Θ̃^I_{Mochizuki,w}` tatsächlich so dünn ist — dafür müsste man
`Ψ_Σ` (also [Joshi, 2023a] Prop 7.4.1/7.5.1, außerhalb des geprüften Extrakts) kennen.
**Kein Fehler-Nachweis, keine Widerlegung.** Der praktische Ertrag ist ein anderer: das Modell zeigt,
dass die Hüllen-Lesart nicht bloß bequem, sondern **die einzige Lesart ist, unter der der Beweisgang
allgemein durchgeht** — und sie ist genau die, die ATS IV wörtlich zitiert (IV:3192–3196).

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Das Rang-/Nullmaß-Beispiel bleibt ein abstrakter Zeuge für M, nicht für die tatsächliche Θ-Menge. Bei normalisiertem additivem Haarmaß und τ=p ist im unverzweigt quadratischen E dagegen μ_E(hull M)=p^(−2), nicht p^(−1); erst das Gradgewicht1/2 ergibt p^(−1). Positive Hüllenmasse bleibt bestehen. Weder dieses Beispiel noch die richtige Hüllenlesart beweist allein den vollständigen Volumenschluss.
> **Beleg:** [P07-Detailreview §A3–A4](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-396.

---

## § 5 Verdikt

> **Ausgang A — beweisfertige eigene Schließung**, mit exakt benanntem Geltungsbereich.
>
> **Das Resultat in einem Satz: Thm 9.11.1 (Hüllen-Form) ist auf Thm 9.9.1 plus zwei klassische Sätze
> reduziert.** Steht Thm 9.9.1, so steht jetzt auch Thm 9.11.1. Der Beweis von 9.11.1 braucht von
> 9.9.1 nichts weiter als dessen vorgezeigtes Element; alles Übrige leisten die Hüllen-Definition,
> die Étale-Zerlegung und die Ultrametrik. Die beiden verbliebenen tragenden Restabhängigkeiten
> (R6-04 Kollations-Isometrie, R6-05 Exponentenkalibrierung) sind **von Thm 9.9.1 geerbt**, nicht von
> dieser Reparatur eingeführt: 9.9.1 hängt an genau denselben zwei Stellen.

**Was geschlossen ist.** Der Kernschritt B-4 ist durch Lemma 1 – Lemma 3 → Satz 4 → Korollar 5
(§ 2.2–2.6) ersetzt. Die Kette braucht **keinen `Z_p → O_E`-Übergang über `log_BK`** und **kein
Box-Enthaltensein in `Θ̃`**: die `O`-Struktur entsteht am Zielort durch die Hüllen-Definition
(III:6712–6718), und ein einziger reiner Tensor `x ∈ Θ̃^I_{M,w}` erzwingt über die
Komponenten-Isometrie und die Ultrametrik das Enthaltensein der vollen Box `B` in `hull(Θ̃^I_{M,w})`.
Damit greift Joshis eigenes Lemma 9.10.7.1 unverändert. **Die Differenz zwischen Thm 9.9.1 (Supremum)
und Thm 9.11.1 (Maß), die P3 als die eine kritische Stelle identifiziert hat, ist damit
überbrückt** — und zwar genau so, wie Joshi es in § 9.10.5 in einem Satz behauptet
(*„the two calculations will yield the same lower estimates"*, III:6697–6698), ohne es zu beweisen.

**Warum A und nicht B.** Das Ersatzargument importiert **genau die Importe, die Joshi selbst macht**
(die `Vol^Γ`-Monotonie auf hüllenförmigen Mengen via [Mochizuki, 2021c, Rem. 3.9.5], eingebaut in
Lemma 9.10.7.1s erste Ungleichung, III:6733–6735) plus zwei klassische, exakt zitierbare Sätze
(Étale-Zerlegung endlicher separabler Tensorprodukte; Eindeutigkeit der Betragsfortsetzung über
vollständigen Körpern). Es führt **keine** neue nicht-elementare Zutat ein. Damit ist es eine
Schließung, keine bloße Zurückführung.

> **NACHTRAG [P 2026-09-06] — IRREFÜHREND**
> Die Mengeninklusion aus Lemma 1–3 ist bewahrt; daraus folgt noch keine vollständige Volumenschließung von Thm 9.11.1 aus Thm 9.9.1. Die zusätzliche Maß-/Betragsnormierung und ein wohldefiniertes monotones Volumenfunktional fehlen im angegebenen Vertrag. Diese Pflichten sind getrennt von R6-04/05 zu führen; „genau zwei klassische Sätze“ zählt sie nicht mit.
> **Beleg:** [P07-Detailreview §A3–A5](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-397.

**Geltungsbereich — dreifach skopiert.**

1. **Geschlossen ist die Hüllen-Form** `Vol^Γ(hull(Θ̃^I)) ≥ ∏_w |q_w^{1/2ℓ}|^{ℓ*}`, nicht eine
   Haar-Maß-Form von `Θ̃` selbst. Das ist folgenlos, weil (i) ATS IV Thm 6.10.1 genau die Hüllen-Form
   wörtlich zitiert (IV:3192–3196, IV:3400–3406) und (ii) die literale Form die Hüllen-Form
   implizierte, die Abschwächung also nichts kostet. Die literale Form bleibt **unbewiesen** und ist
   nach § 4.3 auch nicht allgemein richtig.
2. **Konditional auf zwei Restabhängigkeiten, die durch die Reparatur von peripher zu tragend
   geworden sind:** die Kalibrierung `(9.9.4)`/`(4.2.2.2)` mit dem unerklärten Faktor `1/ℓ*²`
   (§ 4.1(d), erster Punkt; R6-05) und die Isometrie der Kollationsisomorphismen aus [Joshi, 2023a]
   Prop. 7.4.1 (§ 4.1(d), zweiter Punkt; R6-04). **Statusänderung 2026-08-13 (§ 8): R6-04 ist nicht
   mehr nur ungeprüft, sondern am Quelltext NEGATIV GESTÜTZT** — und R6-04 und R6-05 sind
   **dieselbe** Lücke von zwei Seiten: es fehlt das quantitative Skalierungsgesetz der Kollation
   zwischen Arithmeticoiden. **R6-1 ist nicht abhängig von R6-3/R6-4** (S1.1 bleibt verneint,
   § 4.1(c) und § 8.4), aber die Zahlenwerte der Schranke hängen an dieser einen Stelle — und zwar
   für Thm 9.9.1 genauso wie für Thm 9.11.1.
3. **Die Indexschicht ist keine bloße Annahme, sondern eine Wohldefiniertheitsvoraussetzung**
   (§ 2.7, Ledger R6-08). `Γ_p` ist in § 9.10.5 über die **Stellen** `w_i ∈ V_p^{odd,ss}` indiziert
   (III:6690–6691), die Box in 9.11.1 dagegen über `j = 1,…,ℓ*` (III:6821–6823), und Thm-Def
   9.8.1.1(5) liefert eine dritte, verschachtelte Familie `A = ∏_j S_j` (III:5991–6013). Ohne eine
   Identifikation dieser Indexfamilien ist der Mittelterm `Vol^{Γ_p}(B)` in Satz 4 **nicht einmal
   definiert**. Entschärfend: die **Konklusion** benutzt von den Gewichten nur `γ ∈ (0,1]` und ist
   daher gegen jede zulässige Zuordnung robust; die Wohldefiniertheit des Mittelterms hängt an der
   Identifikation, das Endergebnis nicht. Meine Lemmata 1–3 sind indexagnostisch, die Identifikation
   ist es nicht — sie wird vom Originaltext stillschweigend vorgenommen und hier übernommen.

> **NACHTRAG [P 2026-09-06] — WIDERLEGT**
> γ_i∈(0,1] allein gewährleistet keine Darstellungsunabhängigkeit: (pZ_p)⊗Z_p=Z_p⊗(pZ_p) erhält bei γ=(1,1/2) verschiedene Rezeptwerte. Notwendig ist die Balance γ_i[E_i:Q_p]=κ. Die tatsächliche Form γ_i=1/[E_i:K] erfüllt diese bei gemeinsamem K; sie wird hier nicht pauschal verworfen. Konkrete Indexbindung und Normierungsvergleich bleiben nötig, auch für den ungewichteten Endpunkt.
> **Beleg:** [P07-Detailreview §A5](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-398.

**Scheiterkriterien.** S1.1 geprüft, tritt nicht ein (mit positivem Invarianz-Argument, § 4.1(c)).
S1.2 geprüft, tritt nicht ein (§ 4.2). S1.3 in wörtlicher Fassung unmöglich, in sachlicher Fassung
eingetreten — **gegen den Schritt B-4, nicht gegen den Satz** (§ 4.3). Kein Widerlegungs-Claim gegen
Joshi, ATS III, ATS IV, IUT oder abc.

**Konsequenz für den Teil-5-Befund.** P3s Verdikt zu B-4 („TRÄGT NICHT", G-1 + D-1) bleibt als
**Befund über den Originaltext** korrekt und unverändert: dort steht „clear from the construction",
und das ist es nicht. Die vorliegende Arbeit ändert nur die **Reparaturlage**: G-1 ist mit
Textmitteln plus zwei klassischen Sätzen schließbar, D-1 ist entbehrlich (die `Ξ`-Referenz wird nicht
gebraucht), N-1 und N-3 lösen sich auf. Übrig bleibt eine **Darstellungslücke im Original**, keine
Substanzlücke an dieser Stelle — vorbehaltlich Punkt 2 und 3 des Geltungsbereichs.

---

## § 6 Import-Ledger

Typologie: **G** = Beweislücke im Original · **Z** = Zitierlücke · **D** = Definitionslücke ·
**N** = Notationslücke · **[STD]** = klassischer Standardsatz · **[IUT]** = Import aus Mochizuki ·
**[JOSHI]** = Import aus Joshis eigenen Vorarbeiten.

| # | Import / Voraussetzung | Tag | Verwendet in | Anker | Status |
|---|---|---|---|---|---|
| **R6-01** | Zerlegung `f : E₁⊗_{Q_p}…⊗_{Q_p}E_n ≅ ⊕_α E'_α` ist ein **Algebren**-Isomorphismus (endliche étale `Q_p`-Algebra = endliches Produkt separabler Körpererweiterungen) | `[STD]` + Verschärfung | Lemma 2 | Text: III:6754–6761 („direct sum of p-adic **fields**"; dort nur als Banachraum-Iso ausgewiesen). Referenz: Bourbaki, *Algèbre* V § 6; elementarer Beweis in § 2.3 mitgeliefert | **TRAGEND.** Textlich gedeckt (Körper ⟹ Idempotentenzerlegung), aber vom Original nicht ausgesprochen. Ohne diese Verschärfung nur Vergleichbarkeit bis auf Konstanten — und die Schranke hat keinen Konstantenspielraum |
| **R6-02** | Eindeutigkeit der Fortsetzung eines Betrags auf algebraische Erweiterungen vollständiger Körper; daraus `\|σ_{j,α}(a)\| = \|a\|` | `[STD]` | Lemma 2, (2.3.1) | Neukirch, *Algebraic Number Theory*, Kap. II, Satz 4.8 | **PASS**, unstrittig |
| **R6-03** | `Vol^Γ`-Monotonie auf hüllenförmigen Mengen: `Vol^Γ(hull(S')) ≥ Vol^Γ(hull(S))` für `S' ⊃ S` | `[IUT]` | Satz 4 (via Lemma 9.10.7.1) | III:6728–6735; Joshi: *„The first inequality is immediate from the properties of the hull in [Mochizuki, 2021c, § 3]"* | **Unverändert Joshis eigener Import.** Meine Reparatur fügt hier nichts hinzu. Am Korpus nicht prüfbar (Mochizuki 2021c fehlt) |
| **R6-04** | Kollationsisomorphismen `H̃¹(arith(L')_y,Z(1)) ≃ H̃¹(arith(L')_{y₀},Z(1))` aus [Joshi, 2023a] Prop. 7.4.1 sind **betragserhaltend** | `[JOSHI]` | Korollar 5 (a)+(c), Zahlwert der Schranke | III:5884–5890 (dort nur *„(topological) isomorphisms"*); Quelle nachgeschlagen: II½:2813, II½:2854 | **Z-LÜCKE, NEGATIV GESTÜTZT** (Statusänderung 2026-08-13, § 8). Die Quelle sagt *„isomorphism of groups"* bzw. *„isomorphisms (of topological groups)"* und benutzt „isometric" im selben Papier ausschließlich für Körpereinbettungen. Tragend, aber **von Thm 9.9.1 geerbt**. Zusammen mit R6-05 eine einzige Lücke (fehlendes Skalierungsgesetz), s. § 8.3 |
| **R6-05** | Bewertungsskalierung `\|·\|_{K'_{y_{w,j}}} = \|·\|^{j²}_{K'_{y_{w,1}}}` (Thm 4.2.2.1(4)) und ihr Gebrauch mit Exponent `j²/ℓ*²` in (9.9.4) | `[JOSHI]` / **N** | Korollar 5 (c) | III:1544–1560 (Satz, mit Beweis III:1577–1594); Gebrauch III:6467–6471 | **Satz selbst: abgeleitet, keine Auswahlregel (S1.1 verneint).** Der Faktor `1/ℓ*²` zwischen (4.2.2.2) und (9.9.4) ist im Extrakt nicht ausgeschrieben — **N-Befund, ungelöst, durch die Reparatur TRAGEND geworden** |
| **R6-06** | Konvention `Vol(Θ̃) := Vol^Γ(hull(Θ̃))` | **D** (Lesart) | § 2.0, Korollar 5, § 3 | III:6519–6530 („smallest compact set of a suitable sort chosen below"), § 9.10.7 III:6707–6718, IV:3192–3196, IV:3400–3406 | **Dreifach belegte Lesart**; die einzige, unter der der Beweisgang allgemein trägt (§ 4.3). Anomalie N-2 aus P3 (Joshi/Mochizuki in III:6526–6530 vertauscht) bleibt bestehen und ist hier nicht repariert |
| **R6-07** | Existenz der Hülle von `Θ̃^I_{M,w}` (Attainment des Minimums) | **N** | Lemma 1, Satz 4 | Definition III:6712–6718 setzt sie voraus; Kompaktheit via Cor 9.8.1.3, III:6162–6167 | Übernommen wie im Original. Existierte sie nicht, wäre `Vol(Θ̃)` undefiniert und Thm 9.11.1 leer |
| **R6-08** | Identifikation der Tensoralgebren (Box-Display `ℓ*` Faktoren ↔ Thm-Def 9.8.1.1(5) `A = ∏_j S_j`, verschachtelt) | **N** | Satz 4, Korollar 5 | III:6821–6823 vs. III:5991–6013; Einheitsnorm-Argument III:6382–6385 | **Übernommene Annahme des Originaltexts, nicht bewiesen** (§ 2.7). Verschärfung von P3s N-4 |
| **R6-09** | Endlichkeit des adelischen Produkts (Cor 9.8.1.3) und Einheitsnorm an `w ∉ ∪_p V_p^{odd,ss}` | `[JOSHI]`, bewiesen | Korollar 5 (b) | III:6162–6172, III:6382–6385, III:6669–6670 | **PASS** (deckt sich mit P3, B-5) |
| **R6-09a** | Zusammensetzung des adelischen Volumens als Produkt der lokalen (`p`-weise) | **D** (Definition) | Korollar 5 (b) | (9.10.4.1), III:6673–6676; IV:3159–3160 | **PASS als Definition**, nicht beweisbedürftig: Faktoren über verschiedenen `p` liegen über verschiedenen `Q_p` |
| **R6-09b** | Vertauschbarkeit von Hüllenbildung und Zerlegung von `⊗_{w\|p}` **innerhalb** einer Rationalprimzahl, d. h. `Vol(hull(Θ̃_p)) = ∏_{w\|p} Vol(hull(Θ̃_w))` | **G** (im Original ungeschlossen) | **NICHT verwendet** | Joshis Gebrauch III:6828–6832; ATS IV als Display IV:3400–3406; (9.10.3.1) gibt Multiplikativität nur für box-förmige Mengen, III:6633–6635 | **Durch die globale Fassung von Satz 4 vermieden.** War in P3 unter dem B-5-PASS mitgeführt, den es nicht deckt: P3s PASS betrifft Endlichkeit und Multiplikativität für Boxen, nicht die Kommutation für Hüllen. **Wer die stellenweise Route wählt, muss diese Zeile als tragend führen** |
| **R6-10** | Gewichte `Γ_p ⊂ (0,1]` (reziproke Körpergrade) | `[JOSHI]`/`[IUT]` | Satz 4 | III:6690–6694 | **PASS** (deckt sich mit P3 und R-E2) |
| **R6-11** | Elementare Ungleichung `Σ_{j≤n} j²/n² ≤ n` | eigene Rechnung | Korollar 5 (d) | — | **PASS**, in § 2.6 (d) vollständig ausgeführt |

**Zählung:** 13 Zeilen · `[STD]` 2 (R6-01 tragend-gedeckt, R6-02 PASS) · `[IUT]` 1 (Joshis eigener,
am Korpus nicht prüfbar) · `[JOSHI]` 3 (davon **1 tragende Z-Lücke, negativ gestützt**: R6-04, § 8) ·
**D** 2 (R6-06 Lesart dreifach belegt, R6-09a definitorisch) · **N** 3 (R6-05-Teilbefund, R6-07,
R6-08 — alle ungelöst) · **G** 1 (R6-09b, **vermieden statt geschlossen**) · eigene Rechnung 1.

**Neu eingeführte, nicht schon bei Joshi vorhandene Importe: genau zwei (R6-01, R6-02), beide
klassisch und exakt referenziert.** **Von Joshi vorhandene, aber durch die Reparatur eingesparte
Voraussetzung: eine (R6-09b).** **Durch die Reparatur von peripher zu tragend geworden: zwei
(R6-04, R6-05)** — beide bereits Voraussetzungen von Thm 9.9.1, also geerbt, nicht neu.

---

## § 7 Ehrlichkeitsblock

**E1 — Was ich bewiesen habe und was ich übernommen habe.** Eigene Beweise: Lemma 1, Lemma 2,
Lemma 3, Satz 4, Korollar 5 (b)–(d), das Modell in § 4.3(b), das Invarianz-Argument § 4.1(c). Von
Joshi unverändert übernommen: Lemma 9.10.7.1 samt seinem `[IUT]`-Import, Lemma 9.10.3.2, die
Rechnungen (9.9.2)–(9.9.6), Cor 9.8.1.3, § 9.10.5. **Ich habe keinen Beweis für etwas behauptet, was
ich nicht vollständig hingeschrieben habe** — insbesondere behaupte ich nicht, dass `Θ̃^I_{M,w}` den
reinen Tensor tatsächlich enthält: das ist Joshis Aussage in Thm 9.9.1s Beweis (III:6351–6358), die
ich strukturell plausibilisiere (§ 2.6(a)), aber nicht unabhängig verifiziere.

**E2 — Gesucht, nicht gefunden.**
- Eine Stelle, an der Joshi `Vol` auf einer Hülle **ausrechnet** (statt nur nach unten abzuschätzen):
  Suchbereich § 9.10 vollständig (III:6519–6788). Nicht vorhanden. Die Verträglichkeit von `Vol^Γ`
  (definiert auf Tensorgittern, (9.10.3.1), III:6633–6635) mit `Vol^Γ` auf hüllenförmigen Mengen
  `⊕_α λ_αO_{E'_α}` ist im Extrakt **nirgends** hergestellt; sie steckt vollständig im Import R6-03.
  Meine Kette umgeht das, indem sie `Vol^Γ` nur auf der Tensorbox `B` auswertet — die Hülle wird nur
  als *Obermenge* gebraucht, nie ausgerechnet.
- Die Herleitung des Faktors `1/ℓ*²` zwischen (4.2.2.2) und (9.9.4): Suchbereich III:1526–1615,
  III:6440–6510. **Nicht gefunden** (§ 4.1(d)).
- Eine Isometrie-Aussage zu den Kollationsisomorphismen: Prop 9.7.5.1 vollständig gelesen
  (III:5865–5892). Nur *„(topological) isomorphisms"*.
- Ein Beweis, dass Hüllenbildung mit der Zerlegung von `⊗_{w|p}` kommutiert (R6-09b): Suchbereich
  § 9.10 vollständig (III:6519–6788) sowie III:6828–6835. **Nicht gefunden** — Joshi benutzt die
  Zerlegung mit der Begründung *„weighted volumes are defined multiplicatively"* (III:6829–6831),
  was nach (9.10.3.1) (III:6633–6635) nur box-förmige Mengen deckt. Ich habe die Voraussetzung
  deshalb **vermieden** (globale Fassung von Satz 4) statt sie zu schließen; wer sie braucht, muss
  sie schließen.

**E3 — Falsche Referenz in der Auftragslage, korrigiert.** Der Auftrag verweist auf *„§ 2.2–2.7
(log_BK, Ξ-Struktur)"* von ATS III. **Kapitel 2 heißt „Holomorphoids of a variety over a number
field" (III:839) und besteht nur aus §§ 2.1–2.4** (III:847, 1064, 1069, 1140); §§ 2.5–2.7 existieren
nicht. `log_BK` ist in **§ 9.7.2** definiert (III:5785–5799), die `Ξ`-Struktur in **§ 6.4.2/6.4.3**
(III:2255–2348). Ich habe die sachlich gemeinten Stellen gelesen; §§ 2.1–2.4 habe ich nur überflogen
(Existenz und Thema festgestellt), da sie für R6-1 nichts beitragen.

**E4 — Wo ich vom naheliegenden Verdikt abgewichen bin.** Der erste Eindruck nach P3 war „Ausgang C,
G-Lücke bleibt". Dagegen steht, dass die Hüllen-Definition die `O`-Struktur bereits liefert und Joshi
selbst zweimal sagt, dass Betrags- und Volumenrechnung dieselben unteren Schranken geben
(III:6610–6616, III:6697–6698). Ich habe deshalb auf A umgestellt — aber A **skopiert**: die
literale Haar-Maß-Form bleibt unbewiesen und ist nach § 4.3 nicht allgemein richtig. Umgekehrt bin ich
der Versuchung nicht gefolgt, S1.3 als Fehler-Nachweis zu melden: mein Modell trifft den *Schritt*,
nicht Joshis konkrete Menge.

**E5 — Was ich NICHT geprüft habe (ungeprüfte Reste).**
1. ~~**[Joshi, 2023a] Prop. 7.4.1/7.5.1** — nicht im geprüften Korpus. Trägt R6-04, also den Zahlwert
   der Schranke. **Das ist die dringendste Nachprüfung**, dringender als vor der Reparatur.~~
   **ERLEDIGT am 2026-08-13, Ergebnis negativ — siehe § 8.** Die als dringendste bezeichnete
   Nachprüfung ist durchgeführt; sie hat den Import nicht bestätigt, sondern widerlegt.
2. **[Joshi, 2023b] Thm 9.2.1, Thm 6.9.1, Thm 8.1.1** — `IIloc` liegt im Korpus, war aber nicht
   Prüfauftrag. Thm 6.9.1 trägt Thm 4.2.2.1(4) und damit R6-05.
3. **[Mochizuki, 2021c] Rem. 3.9.5, Rem. 3.1.1, Prop. 3.9, Cor. 3.12** — nicht im Korpus. Trägt
   R6-03. Die Identitätsbehauptung „= Mochizukis Cor 3.12" (III:6880–6881, IV:3197–3198) bleibt wie
   in P3 **nicht entscheidbar**.
4. **[Fargues–Fontaine, 2018] Prop. 2.3.20(3)** (im Beweis von Thm 4.2.2.1, III:1587–1589) — nicht
   nachgeschlagen.
5. **Thm 9.9.1 im Ganzen** — ich habe (9.9.2)–(9.9.6) und den Beweisrahmen III:6351–6509 gelesen,
   nicht die davorliegenden Lemmata § 9.8.2 im Detail (insbesondere Lemma 9.8.2.7 nur über die
   Zitatstellen III:6382–6385, III:6458).
6. **§ 2.4 / § 3.1 / § 3.3** (vorausgesetzte Datenlage) — nicht ausgewertet, wie schon in P3.
7. **Die Vorzeichenfrage N-6 (S7)** — bewusst nicht angefasst; sie ist eine eigene Position.
8. **Ob `Θ̃^I_{M,w}` tatsächlich „dick" ist** (also ob die literale Lesart womöglich doch gilt) —
   nicht untersucht; dazu bräuchte es Punkt 1.

**E6 — Was ich nicht getan habe.** Keine Bestandsdatei geändert (genau diese eine neue Datei, wie
beauftragt); **kein LOCK gesetzt** (der Auftrag erlaubte genau ein Artefakt); keine Web-Recherche,
keine Sekundärliteratur; kein Autoritätsargument in irgendeine Richtung; keine Formel als Zitat
ausgegeben, die ich nicht wörtlich mit Zeilennummer belegt habe. **Registereintrag offen:** Diese
Datei ist in der `BEWEISNOTIZ.md` des Reparatur-Projekts **noch nicht** eingetragen; nachzuziehen
durch die Projektleitung (dieselbe Lage wie P3 E7).

**E7 — Gates (QUALITY_RULES § 7).** **G1** (Testbereich klammert die Vorhersage ein): Der
Geltungsbereich ist in § 5 dreifach explizit begrenzt (Hüllen-Form; zwei tragende Restabhängigkeiten;
Indexschicht als Annahme). **G2** (Nullmodell): anwendbar und angewandt — § 4.3(b) ist genau das
Nullmodell zur Struktur-Aussage „Elemente erzwingen Boxen"; es zeigt, dass die Aussage ohne die
Hülle falsch ist. **G3** (Bezugsgröße): Die einzigen Zahlen im Dokument sind Exponenten und
Ledger-Zählungen, beide mit ihrer Bezugsgröße angegeben.

**E8 — Widerlegungsoffenheit.** Diese Reparatur fällt, wenn eines von drei Dingen zutrifft:
(i) `f` ist in Joshis Sinn **kein** Algebren-Isomorphismus, sondern nur ein Banachraum-Isomorphismus
mit nicht-isometrischen Komponenten (dann bricht Lemma 2 und mit ihm alles); (ii) `Vol` in Thm 9.11.1
meint doch das Haar-Maß von `Θ̃` selbst (dann ist Korollar 5 zu schwach — aber dann ist der Satz nach
§ 4.3 auch nicht allgemein beweisbar); (iii) `Θ̃^I_{M,w}` enthält den reinen Tensor gar nicht (dann
fällt schon Thm 9.9.1, nicht erst Thm 9.11.1). Jede dieser drei Widerlegungen ist an einer benannten
Stelle prüfbar.

---

## § 8 NACHTRAG 2026-08-13 — R6-04 wortlautgeprüft: Ergebnis negativ

**Herkunft:** Befund des `register-nachfuehrung`-Workers (Empfehlung 1 des Konvergenzberichts),
**vor Übernahme von R6-1 vollständig am Quelltext nachverifiziert**; die Anker unten sind meine
eigenen, nicht übernommene. **Eingearbeitet statt bloß angehängt**, weil der Befund den Status einer
Ledger-Zeile mitten im Dokument ändert (R6-04, § 6) und ein reiner Anhang das Dokument in sich
widersprüchlich gemacht hätte. Nachgezogen wurden: § 4.1(d) zweiter Punkt, § 5 Geltungsbereich
Punkt 2, § 6 Zeile R6-04, § 7 E5 Punkt 1.

### 8.1 Quellenzuordnung

`[Joshi, 2023a]` ist nach der Bibliographie von ATS III eindeutig **arXiv:2305.10398**:

> „Kirti Joshi. Construction of Arithmetic Teichmuller Spaces II(1/2): Deformations of Number Fields.
> 2023a. URL https://arxiv.org/abs/2305.10398." — III:8521–8526

Lokaler Volltext: `DRAFT__Global_Normalization_Contract_Lemma/_sources/2026-08-12_p1_joshi_quellen/joshi_ats_II_half_deformations_2305.10398.txt`
(Sigel `II½:`, im Folgenden).

**Versionsvorbehalt — mitzuführen.** Die gelesene Fassung ist **v12 vom 24.02.2025**
(*„arXiv:2305.10398v12 [math.AG] 24 Feb 2025"*, II½:1; Titelblattdatum *„February 25, 2025"*,
II½:5). ATS III (arXiv:2401.13508, Januar 2024) zitiert notwendig einen **früheren Stand**. Eine
versionsübergreifende Prüfung, ob die Nummern 7.4.1/7.5.1 in der von ATS III gemeinten Fassung
dieselben Sätze bezeichnen, wurde **nicht** durchgeführt. Der Befund steht damit unter dem
Vorbehalt der Nummernstabilität; inhaltlich wäre er nur dann hinfällig, wenn die frühere Fassung an
diesen Stellen eine metrische Aussage enthielte, die später entfernt wurde.

> **NACHTRAG [P 2026-09-06] — WIDERLEGT**
> Der Versionsschluss aus „arXiv:2401…, Januar 2024“ ist unzulässig: Der gebundene ATS-III-Extrakt ist v4 vom 24.02.2025, ebenso datiert II(½) v12. Die Erst-ID bestimmt nicht die gelesene Version. Eine historische Satznummern-/Fassungsbindung bleibt gesondert nötig; weder frühere Abweichung noch heutige Identität darf daraus angenommen werden.
> **Beleg:** [P07-Detailreview §A6](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-399.

### 8.2 Wortlautbefund

| Stelle | Wortlaut | Anker |
|---|---|---|
| Prop. 7.4.1(2) | „In other words: for all integers i ≥ 0 one has **isomorphism of groups**" | II½:2813 |
| Prop. 7.5.1 | „…the images of all the subsets Ξ_y under all the **isomorphisms (of topological groups)** of each factor of H¹(arith(L)_y, Z(1)) ≃ H¹(arith(L)_{y₀}, Z(1)) provided by Proposition 7.4.1" | II½:2854 |
| Beweis 7.4.1 | stützt sich auf Amphorizität ([Joshi, 2021a, Thm 8.4.1]), keine metrische Aussage | II½:2826–2829 |
| Def. „amphoric" | „…is said to be **amphoric** if whenever X, Y are anabelomorphic … one has Q_X = Q_Y, both X, Y have property P or neither one does, and one has an **isomorphism S_X ≃ S_Y of algebraic structures**. In other words, … the **isomorphism class** of S_X [is] determined by the anabelomorphism … class of X." | II½:568–574 |

Der dritte Anker ist der eigentliche Grund, warum aus 7.4.1 keine Metrik folgen **kann**:
Amphorizität ist definitionsgemäß Invarianz der **Isomorphieklasse** einer algebraischen Struktur.
Ein Betrag ist keine algebraische Struktur in diesem Sinn und wird von dieser Invarianz nicht
transportiert. Prop. 7.4.1 leistet also nicht weniger als beabsichtigt — sie leistet etwas anderes,
als R6-04 braucht.

**Gegenprobe.** Die Vokabel „isometric/isometrically" kommt im selben Papier an **neun** Stellen vor
(II½:636, 797, 1554, 1595, 1667, 3306, 3325, 3327, 4130) — **ausnahmslos** über Körpereinbettungen
bzw. maximal vollständige Oberkörper (z. B. II½:797: *„L_v ↪ C_p is an isometric embedding"*).
An 7.4.1/7.5.1 steht sie **nicht**. Joshi verfügt über den Begriff und setzt ihn dort bewusst nicht.
*(Der Ausgangsbefund nannte vier Fundstellen; die vollständige Zählung ergibt neun und stützt die
Schlussfolgerung stärker.)*

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Das Fehlen des Wortes „isometric“ belegt keine Absicht des Autors und keine tatsächliche Nichtisometrie. Tragfähig ist nur der engere Importbefund: Die angeführte Gruppenisomorphie liefert die benötigte quantitative Normbindung nicht automatisch. Ein möglicher zusätzlicher metrischer Satz bleibt zu prüfen; die unten ausdrücklich notierte Scope-Grenze ist maßgeblich.
> **Beleg:** [P07-Detailreview §A2–A5](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-400.

> **Verdikt: R6-04 ist aus dieser Quelle nicht belegbar.** Statusänderung von „offene Z-Prüfung"
> zu **Z-Lücke, negativ gestützt**.
>
> **Scope-Disziplin, wörtlich zu halten:** Belegt ist *„die Quelle etabliert keine Isometrie"* —
> **nicht** *„die Isomorphismen sind nicht-isometrisch"*. Der Befund **präzisiert** den Importstatus,
> er **widerlegt** nichts: weder Prop. 7.4.1/7.5.1 noch Thm 9.9.1 noch Thm 9.11.1. Es bleibt logisch
> offen, dass die Kollationsisomorphismen faktisch betragserhaltend sind und Joshi es nur nirgends
> festhält. Unzulässig ist allein, sich für die Rechnung auf diese Quelle zu berufen.

### 8.3 Konsequenz — R6-04 und R6-05 sind dieselbe Lücke

Dass die Quelle keine Isometrie etabliert, ist hier vermutlich kein Versehen, sondern erwartbar —
denn Joshis Rahmen setzt zwischen Arithmeticoiden ausdrücklich eine **nicht-triviale Skalierung der
Bewertungen** an (Thm 4.2.2.1(4)); eine durchweg isometrische Vergleichsabbildung wäre damit in
Spannung. *(Erwartbarkeit, kein Nachweis: siehe die Scope-Disziplin in § 8.2 — ich behaupte nicht,
dass die Kollationsisomorphismen nicht-isometrisch sind.)*

> „(4.2.2.2) |−|_{K'_{y_{w,j}}} = |−|^{j²}_{K'_{y_{w,1}}} for j = 1, 2, …, ℓ*." — III:1544–1560

Der gesamte Ansatz lebt davon, dass verschiedene arithmetisch-holomorphe Strukturen Bewertungen
verschieden skalieren. Was fehlt, ist folglich **nicht die Isometrie, sondern das quantitative
Skalierungsgesetz der Kollation** — und genau daran hängt auch R6-05, der im Extrakt unerklärte
Faktor `1/ℓ*²` zwischen (4.2.2.2) und (9.9.4) (III:6467–6471). **R6-04 und R6-05 sind ein und
dieselbe Lücke, von der cohomologischen bzw. von der numerischen Seite gesehen.** Das ist eine
Verschärfung gegenüber beiden Einzelbefunden und gehört als solche in den Konvergenzbericht.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Dass R6-04 und R6-05 dieselbe Lücke seien, ist eine Verbindungshypothese, keine bereits bewiesene Identität der Pflichten. Beide können von einem passenden Skalierungsgesetz abhängen; bis zur konkreten Ableitung sind Kollationsvergleich und Exponentenkalibrierung getrennt zu prüfen. Die zusätzliche Haar-/Volumenpflicht wird durch diese mögliche Verbindung nicht erledigt.
> **Beleg:** [P07-Detailreview §A5](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-401.

### 8.4 Was sich am Verdikt ändert — und was nicht

**Unverändert: Ausgang A.** Das Resultat dieses Dokuments ist eine **Reduktion**: Thm 9.11.1
(Hüllen-Form) folgt aus Thm 9.9.1 plus zwei klassischen Sätzen (§ 5, Schlagzeile). R6-04 ist eine
Voraussetzung **von Thm 9.9.1 selbst** — dessen Beweis exhibiert ein Element von `Θ̃^I` und rechnet
dessen Betrag über dieselben kollationierten Klassen (III:6351–6358 mit (9.9.2)–(9.9.5)). Ein
negativ gestütztes R6-04 trifft 9.9.1 und 9.11.1 **gleichermaßen** und lässt die relative Reduktion
unberührt. Lemma 1–3, Satz 4 und die Struktur von Korollar 5 sind nicht betroffen; betroffen ist
allein der **Zahlwert** von `|τ_ι|`.

**Unverändert: S1.1 bleibt verneint.** Die jetzt verschärfte Lücke liegt an den Stellen
`w ∈ V^{odd,ss}` (Skalierungsgesetz der Kollation dort). Die offene λ_y-Auswahlregel (R6-4) betrifft
nach Cor 4.2.2.4 die Stellen `V_{L'} − V^{odd,ss}` (III:1600–1614), die beidseitig exakt den Faktor 1
tragen (§ 4.1(c)). Benachbart, aber nicht identisch — kein Zirkel.

**Verschärft: die Dringlichkeitslage.** Vor diesem Nachtrag war die dringendste offene Prüfung
„[Joshi, 2023a] nachschlagen". Sie ist erledigt und negativ. Die neue dringendste Prüfung lautet:
**Wo, wenn überhaupt, wird das Skalierungsverhalten der Kollationsisomorphismen quantitativ
festgelegt?** Kandidaten in der Reihenfolge ihrer Nähe: [Joshi, 2023b] Thm 9.2.1 und Thm 6.9.1
(`IIloc` liegt im Korpus, war nie Prüfauftrag — trägt sowohl (9.9.5) als auch Thm 4.2.2.1(4)),
danach [Joshi, 2021a] Thm 8.4.1 / Cor 8.5.1 (außerhalb des Korpus, Grundlage von 7.4.1/7.5.1).
Solange das offen ist, steht der **Zahlwert** der unteren Schranke — nicht ihre Herleitungsstruktur —
auf einem nicht belegten Import, und zwar seit Thm 9.9.1, nicht erst seit Thm 9.11.1.

> **NACHTRAG [P 2026-09-06] — ÜBERHOLT**
> Der Nachtrag „nur der Zahlwert, nicht die Herleitungsstruktur“ ist durch die P07-Gegenprüfung überholt. Unberührt bleibt die algebraische Inklusion; Satz 4 hat darüber hinaus einen falschen gewichteten Mittelterm und fehlende Volumenverträge. Ein intrinsisches Funktional μ_A^(κ/D) ist als lokaler Kandidat P07-I3 gesichert, aber noch nicht mit der konkreten ATS-Hülle identifiziert. INV-124 bleibt offen.
> **Beleg:** [P07-Detailreview §A3–A7](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-402.

### 8.5 Ehrlichkeitszusatz zu diesem Nachtrag

**Arbeitsteilung.** Beschaffung, Wortlautermittlung und Erstverdikt stammen vom
`register-nachfuehrung`-Worker; sein Bericht mit vollständiger Fundstellentabelle und
übernahmefertigem Textblock liegt unter
`.LAB/.HCT/abc/_results/REGISTER_NACHFUEHRUNG_2026-08-13.md` (§ 3.2 Zählung, § 3.3 Übergabe,
§ 3.4 die von mir beigesteuerten Einordnungen). Die Einarbeitung in dieses Dokument sowie die
Nachführung von § 4.1(d), § 5, § 6 und § 7 E5 stammen von R6-1. Der Worker hat diese Datei zu
keinem Zeitpunkt beschrieben.

Ich habe die vier Textbehauptungen (Bibliographie, 7.4.1, 7.5.1, „amphoric"-Definition), die
Versionsangabe und die Gegenprobe selbst am Volltext geprüft; die Zeilenanker oben sind eigene
Messungen. **Nicht geprüft** habe ich:
[Joshi, 2021a] Thm 8.4.1 / Cor 8.5.1, auf die sich beide Propositionen stützen (Papier außerhalb des
Korpus) — es bleibt logisch möglich, dass die metrische Aussage dort steht und Joshi sie in II½ nur
nicht wiederholt. Deshalb „negativ gestützt", **nicht** „widerlegt"; ebenso die Nummernstabilität
über die arXiv-Versionen hinweg (§ 8.1, Versionsvorbehalt). Ebenfalls nicht geprüft: ob
`log_BK` vor oder nach der Kollation angewandt wird, ändert an der Lage nichts (Thm-Def 9.8.1.1(4)/(5)
speist die `log_BK`-Bilder in Prop 9.7.5.1 ein, III:6071–6106), aber ich habe die beiden Reihenfolgen
nicht gegeneinander durchgerechnet.

---

## § 9 ABNAHME-VERMERK [Fable, 2026-08-13 ~12:55 — Reviewer, append-only]

> *Formalkorrektur durch R6-1, 2026-08-13: von „§ 8" auf „§ 9" umnummeriert, weil parallel ein
> inhaltlicher Nachtrag als § 8 entstand und zwei gleichnummerierte Abschnitte im Dokument standen.
> Der Text des Vermerks ist unverändert. Zeitliche Einordnung: dieser Vermerk entstand **vor** § 8,
> die dortige Statusänderung von R6-04 war ihm also noch nicht bekannt — er benennt R6-04/R6-05
> bereits als Vorbehalt, aber als „geerbte Restabhängigkeit", nicht als „negativ gestützt".*

Abnahme mit wörtlicher Anker-Verifikation (3/3 PASS gegen die txt-Quellen):
(1) III:6697–6698 „the two calculations will yield the same lower estimates" — exakt an der
behaupteten Stelle, unbewiesene Ein-Satz-Behauptung in § 9.10.5 bestätigt;
(2) III:6712–6718 Hüllen-Definition mit direkter O-Summenstruktur (⊕ λ_α O_{E_α'}) — trägt
Lemma-1-Route (O-Struktur am Zielort per Definition, kein log_BK-Übergang nötig);
(3) IV:3192–3196 — ATS IV Thm 6.10.1-Kette zitiert wörtlich die HÜLLEN-Form
(Vol(hull(Θ_Mochizuki))), Geltungsbereichs-Punkt 1 damit belegt.
**Verdikt akzeptiert: Ausgang A** (Schließung der Hüllen-Form; literale Form bleibt unbewiesen
und ist nach § 4.3 nicht allgemein richtig — sauber getrennt). Besonders wertvoll: Die
Herabstufung von B-4 „Substanzlücke" zu „Darstellungslücke (reparabel)" gilt NUR vorbehaltlich
der geerbten Restabhängigkeiten R6-04/R6-05 und der Indexschicht-Identifikation (§ 5 Skopus 2+3)
— diese Vorbehalte sind im Register mitzuführen, sonst überclaimt die Zusammenfassung.
Claim-Disziplin eingehalten (kein Widerlegungs-/Beweis-Claim). P3-Teil-5-Befund bleibt als
Textbefund unverändert gültig; NACHTRAG dort nicht nötig (P3 beschrieb den Originaltext, nicht
die Reparierbarkeit).
