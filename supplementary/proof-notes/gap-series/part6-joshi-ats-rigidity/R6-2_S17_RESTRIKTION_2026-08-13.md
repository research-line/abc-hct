# R6-2 — Der Restriktionsschritt in ATS III Thm 4.6.1 (Nicht-Konstanz auf Σ̃_L′)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21952486` · Version v0.3 DOI: `10.5281/zenodo.23093243`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **Review-Hinweis [P 2026-09-05, P05]:** 2 neue Nachträge, insgesamt 2; schwerste neue Stufe **PRÄZISIERT**. Original und ältere Nachträge erhalten; Teilprüfung ohne Gesamtbeweisabschluss.


**Dokumenttyp:** Ausarbeitung einer Reparaturposition auf Beweisebene (Reparatur-Programm Joshi-ATS, Teil 6).
**Position:** R6-2 nach `_proof-notes/P0_SCHEITERKRITERIEN_2026-08-13.md` § „R6-2".
**Vorlauf:** Teil 5, `../../DRAFT__Joshi_ATS_Substance_Verification/_proof-notes/P2_SOCKEL_S18_S16_S17_2026-08-13.md` § 3 (S17), Befund **T17-6** und die dort skizzierte **R-4-Route**.
**Datum:** 2026-08-13 · **Agent:** independent-review-pass (Opus 5), R6-2-Worker · **Host:** <compute-host>

**Kurzfassung des Ergebnisses:** Der Restriktionsschritt ist schließbar, und zwar **kürzer und mit weniger Importen als die R-4-Route aus Teil 5 vorsah**. Die Nachfolge-Route (hier **R-4′**) benutzt weder den globalen Frobenius noch Rem 2.7.1 (G-1) noch Cor 4.2.2.4 (S16). Der Restriktionsschritt ist damit **nicht** die tiefe Stelle von 4.6.1; die tiefe Stelle bleibt die Bewertungs-Konvention (D-1), die über Wahrheit oder Falschheit von 4.6.1(6) entscheidet.

### Datei-Sigel

| Sigel | Datei |
|---|---|
| `III:` | arXiv:2401.13508v4 — `../../abc_forensik/_sources/2026-05-20_creative_innovation/joshi_ats_III_corollary_312_2401.13508.txt` |
| `II½:` | arXiv:2305.10398v12 (= [Joshi, 2023a]) — `../../DRAFT__Global_Normalization_Contract_Lemma/_sources/2026-08-12_p1_joshi_quellen/joshi_ats_II_half_deformations_2305.10398.txt` |
| `IIloc:` | arXiv:2303.01662v3 (= [Joshi, 2023b]) — `../../DRAFT__Global_Normalization_Contract_Lemma/_sources/2026-08-12_p1_joshi_quellen/joshi_ats_II_local_prototype_2303.01662.txt` |

Die Lektüre von `IIloc:` war vom Auftrag nicht ausdrücklich benannt; sie war zur Ausführung von Scheiterkriterium **S2.2** („exakte Fundstelle") zwingend erforderlich. Offenlegung in § 6, E3.

---

## 1. Was der Restriktionsschritt leisten muss

### 1.1 Korrektur der Auftragsprämisse: die Restriktion betrifft (6), nicht (1)–(4)

Der Auftrag fragt, „welche der Eigenschaften 4.6.1(1)–(4) durch die Restriktion auf Σ̃_L′ behauptet wird".
Die Antwort lautet: **keine.** Die restriktionstragende Aussage ist **4.6.1(6)** (III:1798–1808). Das ergibt
sich aus dem Bauplan des Satzes, der eine Eins-zu-eins-Umsetzung von II½ Thm 5.10.1 ist — mit zwei
Auslassungen und einer Einfügung:

| II½ 5.10.1 | Anker | III 4.6.1 | Anker | Charakter |
|---|---|---|---|---|
| (1) log-Homomorphismus | II½:2169–2181 | (1) | III:1756–1760 | **punktweise** |
| (2) Grad-Homomorphismus | II½:2183–2196 | (2) | III:1762–1773 | **punktweise** |
| (3) Hyperebene H_y als Kern | II½:2198–2210 | (3) | III:1776–1783 | **punktweise** |
| (4) *explizit:* H_y = {z : Σ λ_v z_v = 0} | II½:2212–2219 | — **entfällt** | — | punktweise |
| — | — | (4) Renormierungszwang | III:1786–1791 | tupelweise, geerbt aus Cor 4.2.2.4 |
| (5) L\*-Stabilität | II½:2221–2223 | (5) | III:1793–1796 | **punktweise** |
| (6) L\*-Aktion bewegt H_y nach H_{x·y} | II½:2225–2226 | — **entfällt** | — | punktweise |
| (7) **nicht-konstante** Periodenabbildung auf Y_L | II½:2228–2233 | (6) auf Σ̃_L′ | III:1798–1808 | **global — Aussage über den Definitionsbereich** |
| (8) Symmetrien auf dem Bild | II½:2235–2237 | (7) | III:1812–1816 | global (Bildmenge) |

Nur bei einer Aussage über den **Definitionsbereich** kann das Verkleinern des Bereichs überhaupt
etwas kaputtmachen. Punktweise Aussagen — (1), (2), (3), (5) — gelten für jeden einzelnen
Arithmeticoid und bleiben unter jeder Einschränkung des Bereichs gültig; ihre Prüfung in Teil 5
(T17-1…T17-3, T17-5) bleibt davon unberührt. Aussage (4) ist tupelweise und erbt ihr Verdikt
ausdrücklich aus Cor 4.2.2.4 („this is given to us by Corollary 4.2.2.4", III:1791) — sie ist keine
Restriktionsfrage. Restriktionstragend sind **(6)** und, mit derselben Struktur, **(7)**; (7) verweist
auf Thm 6.3.1 (III:1815) und bleibt hier wie in Teil 5 ungeprüft.

Nebenbefund von einiger Tragweite: **III lässt genau diejenige Teilaussage weg, die in II½ die
y-Abhängigkeit trägt** — die explizite Koeffizientenform 5.10.1(4)

> „H_y = {z = (z_v) ∈ ⊕_{v∈V_L} R : Σ_{v∈V_L} λ_v · z_v = 0}" (II½:2212–2216, OCR: `v � zv = 0`)

Das ist die textliche Wurzel der D-Lücke D-1 aus Teil 5 (§ 1.3 unten).

### 1.2 Was genau zu zeigen wäre

Der Zulieferer 5.10.1(7) behauptet Nicht-Konstanz auf **ganz Y_L**:

> „(7) Let P(V_L) be the projective space of hyperplanes in V_L. Then one has a natural and
> non-constant mapping: Y_L ∋ y ↦ H_y ∈ P(V_L)" (II½:2228–2231, OCR: `L y-Hy P(VL)`)

Der Definitionsbereich in 4.6.1(6) ist dagegen

> „Y^{ℓ∗}_{L′} ⊇ Σ̃_{L′} → ∏_{j=1}^{ℓ∗} P(V_{L,j}) given by Σ̃_{L′} ∋ z = (y_1,…,y_{ℓ∗}) ↦ (H_{y_1},…,H_{y_{ℓ∗}})"
> (III:1802–1808)

also eine **echte Teilmenge** eines Produkts, festgelegt durch die stellenweise scharfen Bedingungen
von Def 4.2.2 (III:1460–1467). **Nicht-Konstanz auf einer Obermenge impliziert Nicht-Konstanz auf
einer Teilmenge nicht.** Zu leisten ist daher eine der beiden Aussagen:

- **(R-a)** Zwei Punkte z ≠ z′ **innerhalb** von Σ̃_L′ mit verschiedenen Bildtupeln; oder
- **(R-b)** ein Argument, das die Nicht-Konstanz aus 5.10.1(7) auf Σ̃_L′ **überträgt** (etwa über eine
  Surjektion oder eine Sättigungseigenschaft von Σ̃_L′).

Teil 5 skizzierte mit R-4 einen (R-a)-Beweis über die φ-Stabilität. § 2 führt einen kürzeren
(R-a)-Beweis, der ohne φ auskommt.

### 1.3 Wo der Beweistext abbricht — zeilengenau

Der vollständige Beweis von 4.6.1 lautet (III:1819–1820):

> „**Proof.** This is clear from [Joshi, 2023a, Theorem 5.10.1], and the properties of Σ̃_{L′}
> established so far and detailed in Theorem 4.2.2.1, Corollary 4.2.2.4."

Drei Zitate, keines trägt den Schritt:

1. **[Joshi, 2023a, Thm 5.10.1]** = II½:2161–2243. Die Nicht-Konstanz steht dort in (7) mit
   Definitionsbereich **Y_L** (II½:2228–2233); der zugehörige Beweissatz
   „The fact that mapping y ↦ H_y is non-constant is immediate from the fact that normalizations of
   arithmeticoids do not carry over…" (II½:2241–2243) argumentiert ebenfalls über Y_L. Ein
   Restriktionsargument steht nirgends. Auch Rem 5.10.2(2), das ausdrücklich die Tupel-Erweiterung
   nachträgt („The above proposition remains valid even for this case of ℓ-tuples of hyperplanes",
   II½:2267), spricht nur über Tupel, **nicht** über eine Verkleinerung des Bereichs.
2. **Thm 4.2.2.1** = III:1526–1594. Die fünf Teilaussagen betreffen Stabilität unter G_{L′} (1), unter
   φ (2), unter (L′)\* (3), die j²-Relation (4.2.2.2) an ss-Stellen (4) und die Gleichheit (4.2.2.3)
   sonst (5). **Keine** dieser Aussagen handelt von Nicht-Konstanz.
3. **Cor 4.2.2.4** = III:1600–1614. Handelt von erzwungener Renormierung. **Keine** Aussage über
   Nicht-Konstanz.

**Abbruchpunkt:** Der Beweis besteht aus einem Satz und enthält den Übergang Y_L → Σ̃_L′ **überhaupt
nicht**; er wird nicht ausgeführt, nicht angedeutet und von keiner der drei Zitatquellen geliefert.
Das deckt sich mit Teil 5, T17-6 (P2 § 3(b)).

---

## 2. Die ausgearbeitete Route R-4′

### 2.0 Ausdrückliche Lesartannahmen

Der Beweis wird unter drei benannten Annahmen geführt. **V1 ist eine Wahrheitsbedingung** (unter der
Gegenlesart ist 4.6.1(6) falsch, nicht bloß unbewiesen); **V2** und **V3** sind Robustheitsklauseln,
unter denen der Beweis jeweils in allen Zweigen läuft.

> **V1 (λ-Platzierung; = D-1 aus Teil 5).** H_y wird in der II½-Fassung gelesen:
> H_y = {z ∈ ⊕_{v∈V_L} R : Σ_v λ_v z_v = 0} mit der Normierungskoordinate λ_y = (λ_v)_{v∈V_L} ∈ ∏ R_{>0}
> aus (5.3.3)/(5.3.5) (II½:2212–2216, II½:1857–1867).
> **Gegenlesart:** Nimmt man die stehende III-Konvention wörtlich — „all arithmeticoids arith(L)_y are
> normalized … so that the Artin-Whaples product formula … holds" (III:858–860) — und liest die
> λ-freien Formeln III:1760, III:1772, III:1781 wörtlich, so ist deg_{y_j}(z) = Σ_v z_v und
> H_{y_j} = {z : Σ_v z_v = 0} für **jedes** z. Dann ist die Abbildung in (6) konstant und die Aussage
> **falsch**. V1 entscheidet also über Wahrheit, nicht über Beweisstil.

> **V2 (Stellenreichweite; berührt D-2 nicht).** Die Perturbation wird an einer **nicht-archimedischen**
> Stelle vorgenommen. Damit ist gleichgültig, ob V_L nach III § 3.2(5) („non-archimedean valuations",
> III:1237–1238) oder nach II½ alle Stellen umfasst (II½:1690–1691). Gebraucht wird nur, dass V_L
> mindestens zwei Elemente hat.

> **V3 (Grundkörper).** 4.6.1 setzt z ∈ Σ̃_{L′} an (III:1746), rechnet aber in
> V_{L,j} = ⊕_{v∈V_L} R_{v,j} (III:1749–1751) mit Produktformel über L\* (III:1781). Zwei Lesarten:
> **(a)** Alles über L′ (bzw. L_mod) — Feldbezeichnung in (1)–(3) ist ein Schreibfehler;
> **(b)** echter Abstieg über einen Schnitt σ : V_L → V_{L′} mit σ(v) | v. Der Beweis wird unter
> **beiden** geführt. Diskussion: § 3.1 (S2.1).

### 2.1 Lemma 1 (Stellenweise Produktstruktur von Σ̃_L′)

**Lemma 1.** Die Umgruppierung z ↦ (z_w)_{w∈V_{L′}} ist eine Bijektion

  Σ̃_{L′} ≅ ∏_{w ∈ V_{L′}∖V_odd,ss} Y_{C_p^♭,L′_w} × ∏_{w ∈ V_odd,ss} Σ̃_{C_p^♭,L′_w},

wobei der erste Faktortyp diagonal eingeht (y_w ↦ (y_w,…,y_w)).
**Perturbationsfolgerung:** Ist z ∈ Σ̃_{L′}, w₀ ∈ V_{L′}∖V_odd,ss und ỹ ∈ Y_{C_p^♭,L′_{w₀}} **beliebig**,
so liegt das Tupel z′, das aus z durch Ersetzen von z_{w₀} durch (ỹ,…,ỹ) entsteht, wieder in Σ̃_{L′}.

**Beweis.** (4.1.1) gibt die Produktzerlegung des Trägerraums:
> „Y′_{L′} = ∏_p ∏_{w|p} Y_{C_p^♭,L′_w}" (III:1393–1396).

Die Umgruppierung eines ℓ\*-Tupels in eine Stellenfamilie steht wörtlich:
> „Then z can be thought of as z = (z_w)_{w∈V_{L′}}, i.e. each z may be thought of as a collection of
> ℓ\*-tuples z_w ∈ Y^{ℓ∗}_{C_{p_w}^♭,L′_w} for each w ∈ V_{L′}." (III:1451–1455)

Und Def 4.2.2 formuliert die Zugehörigkeit als **Äquivalenz** mit einer Bedingung, die für jedes w
**einzeln** gestellt ist und keine Kopplung zwischen verschiedenen Stellen enthält:
> „z ∈ Σ̃_{L′} **if and only if** the following condition holds true:
> z_w = (y_w, y_w, y_w, …, y_w) ∈ Y^{ℓ∗}_{C_p^♭,L′_w} if w ∈ V_{L′} − V_odd,ss and
> z_w = (y_{w,1}, y_{w,2}, …, y_{w,ℓ∗}) ∈ Σ̃_{C_p^♭,L′_w} if w ∈ V_odd,ss." (III:1460–1467)

Damit ist Σ̃_{L′} genau das Produkt der stellenweisen Bedingungsmengen; an einer Stelle
w ∉ V_odd,ss ist die Bedingungsmenge das **volle** Y_{C_p^♭,L′_w} (diagonal eingebettet), also
unbeschränkt. Die Perturbationsfolgerung ist unmittelbar: z′ erfüllt an jeder Stelle w ≠ w₀ dieselbe
Bedingung wie z und an w₀ die Diagonalbedingung. ∎

> **Konsequenz für die Lagebeurteilung.** Das in Teil 5 diagnostizierte Problem („Nicht-Konstanz auf
> einer Obermenge impliziert Nicht-Konstanz auf einer Teilmenge nicht") **löst sich strukturell auf**:
> Σ̃_L′ ist keine dünne, verschlungene Teilmenge, sondern ein Produkt, das an **allen** Stellen außer
> den endlich vielen ss-Stellen den vollen Faktor behält. Der fehlende Schritt ist zwei Zeilen aus
> einer Definition — nicht tief, aber eben nicht hingeschrieben.

### 2.2 Lemma 2 (Hebbarkeit; Nichtleere von Σ̃_L′)

**Lemma 2.** Die Abbildung (4.2.1.2) Y_{C_p^♭,E} → Y_{C_p^♭,Q_p} ist surjektiv. Folglich ist
Σ̃_{C_p^♭,L′_w} ≠ ∅ für jedes w ∈ V_odd,ss, und Σ̃_{L′} ≠ ∅.

**Beweis.** Der Text beschreibt die Abbildung als Vergessen der Einbettung:
> „Y_{C_p^♭,E′_w} ∋ (E′_w ↪ K, K^♭ ≃ C_p^♭) ↦ (K, K^♭ ≃ C_p^♭) ∈ Y_{C_p^♭,Q_p}
> given by forgetting E′_w in the isometric embeddings Q_p ⊂ E′_w ↪ K." (III:1502–1504)

Sei (K, K^♭ ≃ C_p^♭) ein Punkt des Ziels. K ist algebraisch abgeschlossen, perfektoid, von
Charakteristik 0 mit Restcharakteristik p, vollständig bewertet, und enthält Q_p; da K algebraisch
abgeschlossen und vollständig ist, enthält K eine Kopie von Q̄_p und damit von E′_w. Jede solche
Einbettung ist automatisch **isometrisch**, weil die Fortsetzung eines vollständigen
nichtarchimedischen Absolutbetrags auf eine endliche Erweiterung eindeutig ist (klassisch, Import
IL-K1). Also existiert ein Urbild, die Abbildung ist surjektiv.
Nichtleere des Ziels: Σ̃_{C_p^♭} ist nach Def 6.2.3 durch einen freien Parameter beschrieben —
> „Mochizuki's Primitive Ansatz, is the subset Σ̃_F = {([a]−p, [a^{2²}]−p, [a^{3²}]−p, ⋯, [a^{ℓ∗²}]−p) :
> a ∈ m_F − {0}}" (IIloc:870–875)

— und m_F ∖ {0} ≠ ∅. Σ̃_{C_p^♭,L′_w} ist nach (4.2.1.4)/(4.2.1.5) das Urbild von Σ̃_{C_p^♭}
(III:1507–1513), also nach Surjektivität ebenfalls nichtleer. Mit Lemma 1 folgt Σ̃_{L′} ≠ ∅. ∎

> **Bemerkung.** Ohne Lemma 2 wäre bereits III § 4.5 gegenstandslos — dort wird ein Standardpunkt
> gewählt: „Let z_Θ = (y_1, y_2, …, y_{ℓ∗}) ∈ Σ̃_{L′} be chosen such that y_{ℓ∗} = y′_0" (III:1736–1738).
> Der Text setzt die Nichtleere also ohnehin voraus; Lemma 2 macht sie nur explizit.

### 2.3 Lemma 3 (Wertvariation an einer festen Stelle)

**Lemma 3.** Sei w eine nicht-archimedische Stelle von L′ über der rationalen Primzahl p. Dann gibt es
Punkte y, y′ ∈ Y_{C_p^♭,L′_w} mit

  0 < |p|_{K_y} ≠ |p|_{K_{y′}} < 1.

Ist w ∈ V_odd,ss, so können y, y′ zusätzlich als erste Komponenten von Punkten von Σ̃_{C_p^♭,L′_w}
gewählt werden.

**Beweis.** Sei F = C_p^♭, algebraisch abgeschlossen, perfektoid, von Charakteristik p > 0 (IIloc:823;
Voraussetzung von Def 6.2.3, IIloc:870). Sei a ∈ m_F ∖ {0} beliebig und b ∈ F mit b² = a (existiert,
da F algebraisch abgeschlossen). Dann ist |b|_F = |a|_F^{1/2} ∈ (0,1), also b ∈ m_F ∖ {0}, und wegen
|a|_F ∈ (0,1) gilt |b|_F ≠ |a|_F.

Nach Prop 6.2.1 definieren [a]−p und [b]−p abgeschlossene klassische Punkte y_a, y_b ∈ Y_{F,Q_p}:
> „(1) one has primitive elements of degree one given by [a^{j²}] − p ∈ W(O_F). (2) Each of these
> elements generates a principal prime ideal p_j = ([a^{j²}] − p) ⊂ W(O_F). (3) Hence each p_j defines
> a closed classical point y_j ∈ Y_{F,Q_p}." (IIloc:828–837; Beweis IIloc:843–851)

Der Wert von |p| im Restklassenkörper wird an zwei Stellen wörtlich ausgerechnet — beide Male über
[Fargues–Fontaine, 2018, Prop 2.2.17]:
> „v_{K_j}(p) = v_F(a^{j²}) = j² v_F(a) = j² v_{K_1}(p)." (IIloc:1021, im Beweis von Thm 6.9.1)

> „By [Fargues and Fontaine, 2018, Proposition 2.2.17] one sees that … |p|_{K_{y_n}} = |a|_{C_p^♭}"
> (IIloc:2230–2235, im Beweis von Thm 10.20.1(3))

Für j = 1 liefert das |p|_{K_{y_a}} = |a|_F und |p|_{K_{y_b}} = |b|_F, beide in (0,1) und verschieden.
Heben nach Y_{C_p^♭,L′_w} mit Lemma 2. Der Zusatz für w ∈ V_odd,ss: nach Def 6.2.3 (IIloc:873) sind
die von a bzw. b erzeugten ℓ\*-Tupel Punkte von Σ̃_F mit ersten Koordinaten y_a bzw. y_b; ihre Urbilder
liegen in Σ̃_{C_p^♭,L′_w} = (4.2.1.2)^{-1}(Σ̃_{C_p^♭}) (III:1507–1513). ∎

> **Wichtig:** Dieses Lemma **ersetzt** die Berufung auf Rem 2.7.1 (II½:829–845), die in Teil 5 als
> **G-1** typisiert wurde (kein Beweisblock im P2-Korpus), und es ersetzt auch den in R-4 benutzten
> Verweis auf Thm 10.20.1(3) als Faktum. Gebraucht wird hier nur eine **einzige** Zeile aus dem Beweis
> von 10.20.1(3) — die FF-gestützte Rechnung |p|_{K_y} = |a| —, nicht dessen Aussage über die
> Frobenius-Faser. **G-1 ist für den Restriktionsschritt damit irrelevant.**

### 2.4 Lemma 4 (Die Normierungskoordinate trennt und ist lokal)

**Lemma 4.** Sei v eine nicht-archimedische Stelle über p, und seien y_v, y′_v zwei Punkte über v mit
|p|_{K_{y_v}}, |p|_{K_{y′_v}} ∈ (0,1) und |p|_{K_{y_v}} ≠ |p|_{K_{y′_v}}. Dann gilt λ_v(y_v) ≠ λ_v(y′_v).
Ferner hängt λ_v ausschließlich von der Komponente y_v ab.

**Beweis.** § 5.3 stellt die Bedingung für jede Stelle einzeln:
> „Since the two valuations |−|_v and |−|_{K_v} on L_v are equivalent, there exist, for each v ∈ V_L,
> real numbers λ_v ∈ R such that (5.3.3) (L_v, |−|_v) = (L_v, |−|^{λ_v}_{K_v})." (II½:1855–1859)

Die Gleichheit bewerteter Körper bedeutet |x|_v = |x|^{λ_v}_{K_{y_v}} für alle x ∈ L_v. Einsetzen von
x = p (zulässig, da p ∈ L_v) und Logarithmieren:

  log |p|_v = λ_v · log |p|_{K_{y_v}} , also λ_v = log |p|_v / log |p|_{K_{y_v}} .

Dabei ist |p|_v die Artin–Whaples-Standardnormierung („for the standard choice of normalizations for
valuations (L_v, |−|_v) (given in [Artin and Whaples, 1945])", II½:1842–1845), also **y-unabhängig**
und ≠ 1; und log |p|_{K_{y_v}} ≠ 0 wegen |p|_{K_{y_v}} ∈ (0,1). Also ist λ_v eine wohldefinierte,
**streng monotone** (insbesondere injektive) Funktion von |p|_{K_{y_v}} und λ_v > 0, konsistent mit
(5.3.5) („λ_y = (λ_v)_{v∈V_L} ∈ ∏_{v∈V_L} R_{>0}", II½:1867). Die Lokalität steht wörtlich in
(5.3.3): die Bedingung ist „for each v ∈ V_L" gestellt und bezieht nur y_v ein. ∎

> Das ist zugleich die präzise Fassung dessen, was II½ § 5.3 in Worten festhält: „the product formula
> normalization of y moves with y ∈ Y_L. Especially, one sees that there is no uniform choice of the
> normalization coordinate λ_y for all y ∈ Y_L." (II½:1889–1891) — Der Text sagt „bewegt sich";
> Lemma 4 sagt **an welcher Koordinate und wie**.

### 2.5 Lemma 5 (Die Hyperebene bestimmt λ genau bis auf einen Skalar)

**Lemma 5.** Seien λ, λ′ ∈ ∏_{v∈V} R_{>0}. Dann gilt
{z ∈ ⊕_{v∈V} R : Σ_v λ_v z_v = 0} = {z ∈ ⊕_{v∈V} R : Σ_v λ′_v z_v = 0} **genau dann**, wenn λ′ = c·λ
für ein c > 0.

**Beweis.** „⇐" ist klar. „⇒": Die Linearformen f_λ(z) = Σ_v λ_v z_v und f_{λ′} auf ⊕_v R sind
wohldefiniert (endlicher Träger, vgl. den Klammerzusatz in II½:2218–2219) und nicht null, da λ_v > 0.
Sei z₀ mit f_λ(z₀) = 1 und c := f_{λ′}(z₀). Für beliebiges z ist z − f_λ(z)·z₀ ∈ ker f_λ = ker f_{λ′},
also f_{λ′}(z) = c · f_λ(z). Auswerten an den Einheitsvektoren e_v ∈ ⊕_v R (endlicher Träger, daher
zulässig) gibt λ′_v = c·λ_v für alle v; c > 0 folgt aus der Positivität beider Vektoren. ∎

### 2.6 Lemma 6 (Ein-Koordinaten-Variation zerstört Proportionalität)

**Lemma 6.** Sei |V| ≥ 2, seien λ, λ′ ∈ ∏_{v∈V} R_{>0} mit λ_v = λ′_v für alle v ≠ v₀ und
λ_{v₀} ≠ λ′_{v₀}. Dann ist λ′ **nicht** proportional zu λ.

**Beweis.** Wäre λ′ = c·λ, so gäbe es wegen |V| ≥ 2 ein v₁ ≠ v₀; aus λ′_{v₁} = λ_{v₁} > 0 folgt c = 1,
also λ′_{v₀} = λ_{v₀} — Widerspruch. ∎

### 2.7 Satz R-4′ (Restriktionssatz)

**Satz.** Unter **V1** und in **beiden** Lesarten von **V3** gilt: Die Abbildung aus 4.6.1(6)

  Σ̃_{L′} ∋ z = (y_1,…,y_{ℓ∗}) ↦ (H_{y_1},…,H_{y_{ℓ∗}}) ∈ ∏_{j=1}^{ℓ∗} P(V_{L,j})

ist **nicht konstant**. Genauer: bereits die erste Komponente z ↦ H_{y_1} ist nicht konstant.

**Beweis.**

**(0) Nichtleere.** Nach Lemma 2 ist Σ̃_{L′} ≠ ∅; wähle z = (y_1,…,y_{ℓ∗}) ∈ Σ̃_{L′}.

**(1) Wahl der Stelle.** V_odd,ss ist endlich: es ist die Menge der Stellen mit ungerader
Restcharakteristik und schlechter, halbstabiler Reduktion
> „Let V^{odd,ss}_{L_mod} be the set of primes of L_mod with odd residue characteristics at which X has
> bad, semi-stable reduction i.e. split multiplicative reduction" (III:1240–1242)

verschnitten mit der Auswahlmenge V: „V^{odd,ss} = V ∩ V^{odd,ss}_{L′}" (III:1299–1300); die Menge der
Stellen schlechter Reduktion einer elliptischen Kurve ist endlich (klassisch, Import IL-K2).
— In **Lesart V3(a)** wähle w₀ ∈ V_{L′} nicht-archimedisch mit w₀ ∉ V_odd,ss (existiert, da V_{L′}
unendlich und V_odd,ss endlich ist).
— In **Lesart V3(b)** ist der Schnitt σ : V_L → V_{L′} injektiv (aus σ(v) | v folgt v = σ(v)|_L), also
ist σ^{-1}(V_odd,ss) endlich; wähle v₀ ∈ V_L nicht-archimedisch mit w₀ := σ(v₀) ∉ V_odd,ss.
In beiden Lesarten ist w₀ eine Stelle, an der Lemma 1 den vollen Faktor freilässt; setze in Lesart (a)
v₀ := w₀.

**(2) Perturbation innerhalb von Σ̃_L′.** Nach Lemma 3 gibt es y, y′ ∈ Y_{C_p^♭,L′_{w₀}} mit
|p|_{K_y} ≠ |p|_{K_{y′}}; mindestens einer der beiden, nenne ihn ỹ, erfüllt
|p|_{K_ỹ} ≠ |p|_{K_{y_{1,w₀}}}. Nach Lemma 1 liegt das Tupel z′, das aus z durch Ersetzen der
w₀-Komponente durch (ỹ,…,ỹ) entsteht, wieder in Σ̃_{L′}.

**(3) Wirkung auf die Normierungskoordinate.** Bezeichne λ = λ_{y_1} und λ′ = λ_{y′_1} die
Normierungskoordinaten der ersten Tupelkomponenten von z bzw. z′. Nach Lemma 4 ist λ lokal, also
λ′_v = λ_v für alle v ≠ v₀, und λ′_{v₀} ≠ λ_{v₀}, weil sich |p|_{K} an v₀ geändert hat.

**(4) Wirkung auf die Hyperebene.** V_L hat mindestens zwei Elemente; nach Lemma 6 ist λ′ nicht
proportional zu λ, nach Lemma 5 also H_{y′_1} ≠ H_{y_1}. Damit unterscheiden sich die Bildtupel von z
und z′ bereits in der ersten Komponente. ∎

### 2.8 Bemerkung A — warum der Beweis auf j = 1 läuft (Immunität gegen die S16-Frage)

Der Beweis benutzt ausschließlich die **erste** Tupelkomponente. Das ist kein Zufall, sondern der
Grund, warum er von der in Teil 5 offengelegten Verortungs- und Existenzfrage zu Cor 4.2.2.4
(T16-3/T16-4/T16-5) **unabhängig** ist:

Der Renormierungszwang aus 4.6.1(4) betrifft ausdrücklich die Komponenten mit **skalierten**
ss-Bewertungen:
> „The scaling of valuations by the factor j² at primes of semi-stable reduction … means that the local
> valuations (given by an arithmeticoid arith(L)_{y_j}) at primes of non-semistable reduction must also
> be suitably (re)normalized so that the product formula holds" (III:1786–1791)

Für j = 1 ist der Skalierungsfaktor 1² = 1: die Relation (4.2.2.2) lautet für j = 1
|−|_{K′_{y_{w,1}}} = |−|_{K′_{y_{w,1}}} (III:1558), ist also die Identität. Es gibt für die erste
Komponente **nichts zu kompensieren**; λ_{y_1} ist in beiden in Teil 5 § 2 diskutierten Lesarten von
Cor 4.2.2.4 die §-5.3-Normierungskoordinate von y_1 (sie ist gerade die Bezugsgröße, relativ zu der die
Renormierung der übrigen Komponenten überhaupt definiert wird — vgl. P2 R-2, „λ bleibt überall wie bei
y′₁"). Damit greift Lemma 4 unverändert, und der Restriktionsschritt **erbt die S16-Lücke nicht**.

Das ist die Antwort auf einen naheliegenden Einwand: Man könnte meinen, eine Perturbation an einer
**nicht**-ss-Stelle sei unsichtbar, weil dort nach 4.6.1(4) die Normierung von außen auferlegt werde.
Für j = 1 wird dort nichts auferlegt.

### 2.9 Bemerkung B — zweite, unabhängige Route über den ss-Parameter

Die Perturbation lässt sich auch **innerhalb** einer semistabilen Stelle durchführen, ohne die
Ansatz-Struktur zu verlassen. Nach Def 6.2.3 (IIloc:870–875) ist der lokale Ansatz eine
**einparametrige Familie**: Σ̃_F = {([a]−p, [a^{2²}]−p, …, [a^{ℓ∗²}]−p) : a ∈ m_F ∖ {0}}. Ersetzt man
a durch b = √a, so ändert sich nach IIloc:2235 bzw. IIloc:1021 der Wert |p|_{K_{y_1}} von |a|_F auf
|a|_F^{1/2}, und der Beweis läuft wie in § 2.7.

Zwei Präzisierungen, ohne die diese Variante missverstanden würde:

1. Der Parameterwechsel a → b bewegt an der betroffenen Stelle **alle ℓ\* Komponenten gleichzeitig**
   (die j-te über a^{j²}), aber **keine andere Stelle** — Lemma 1 entkoppelt die Stellen. Die
   Ein-Koordinaten-Struktur von Lemma 6 bleibt daher für jedes feste j erhalten.
2. Die j²-Relation bleibt **exakt** erhalten, denn Thm 6.9.1(1) gilt für jeden Parameter a:
   > „v_{K_j}(p) = j² v_{K_1}(p) for j = 1, …, ℓ∗" (IIloc:1000–1004; Beweis IIloc:1015–1026)

### 2.10 Antwort auf die beiden Auftragsfragen zur Verträglichkeit

**„Erhält die Restriktion die j²-Skalierung?"** — **Ja, und zwar aus einem strukturellen Grund.** Die
j²-Relation (4.2.2.2) ist nach Thm 4.2.2.1(4) eine Eigenschaft **jedes** Punktes von Σ̃_{L′}
(III:1544–1560), ebenso die Gleichheit (4.2.2.3) an den übrigen Stellen nach 4.2.2.1(5)
(III:1565–1570). Eine Perturbation, die Σ̃_{L′} **nicht verlässt**, kann sie deshalb nicht verletzen —
und Lemma 1 garantiert genau das. Bemerkung B zeigt zusätzlich, dass die Relation sogar entlang der
vollen ss-Parameterfamilie invariant ist. Die Restriktion ist also nicht die Gefahr für die
j²-Skalierung, sondern ihre Quelle.

**„Erhält die Restriktion die Produktformel-Nebenbedingung?"** — **Ja, unter der §-5.3-Lesart trivial.**
λ_v ist nach (5.3.3) gerade der Umrechnungsexponent auf die Artin–Whaples-Standardbewertung; damit gilt
(5.3.4) „∏_{v∈V_L} |x|^{λ_v}_{K_v} = 1" (II½:1861–1863) für **jedes** y automatisch, also auch für
jedes perturbierte z′. Eine zusätzliche Bedingung, die die Perturbation verletzen könnte, entsteht erst
in der Lesart, in der die ss-Normierungen eingefroren werden (Cor 4.2.2.4) — und diese betrifft nach
§ 2.8 nur j ≥ 2, wird vom Beweis also nicht berührt.

### 2.11 Seitenbemerkung für R6-3 (nicht Teil dieser Position)

Unter der §-5.3-Lesart folgt aus (4.2.2.2)/(4.2.2.3) für die höheren Komponenten
λ_{j,w} = λ_{1,w}/j² an w ∈ V_odd,ss und λ_{j,v} = λ_{1,v} sonst; da V_odd,ss weder leer noch alles ist,
ist λ_{y_j} für j ≥ 2 **nicht** proportional zu λ_{y_1}, also H_{y_j} ≠ H_{y_1} (Lemma 5/6). Das ist die
in III:1841–1843 beworbene Struktur („the hyperplane H_{y_j} comes equipped with a scaling factor of j²
for appropriate coordinate v ∈ V_L") und steht in Spannung zu dem in Teil 5, T16-4 Zweig A ermittelten
Ergebnis „globaler Skalar ⇒ projektiv gehaltlos". **Die Auflösung gehört zu R6-3 (S16), nicht hierher**;
sie wird hier nur registriert, weil sie mit denselben Lemmata 5/6 entschieden werden kann.

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> Die lineare Algebra über proportionale Koeffizienten bleibt gültig; die Nichtleerheit der tatsächlichen Stellenmenge ist ein gesonderter Primärinput. P05 bestätigt, dass der Freeze-Zweig von R6-3a dieselbe kanonische Hyperebene bis auf globalen Koeffizientenfaktor erhält, nicht notwendig H_1.
> Beleg: [P05-Detailreview §6.2](../../../.RH/ROUTENINVENTUR_P05_DETAILREVIEW_2026-09-05.md).


---

## 3. Scheiterprüfung

### 3.1 S2.1 — „Die Restriktion erzwingt eine Wahl, die im Text nicht getroffen wird und nicht kanonisch ist"

**Verdikt: TRITT EIN — aber nicht für die Restriktion, sondern für den Grundkörperwechsel; und der
Beweis wird davon nicht blockiert.**

Die Restriktion auf Σ̃_L′ **selbst** erzwingt keine Wahl: Lemma 1 zeigt, dass die Zugehörigkeit zu
Σ̃_L′ eine stellenweise Bedingung ist; die Wahl der Perturbationsstelle w₀ ist eine Wahl **meines
Beweises**, keine Wahl in der Definition, und der Satz gilt für jede zulässige Wahl.

Eine Wahl wird jedoch an einer **anderen** Stelle des Satzes gebraucht, die Teil 5 als „harmlos"
eingestuft hatte (P2 § 3(b), T17-1…T17-3: „Sachlich ist der Übergang harmlos"). Der Satz mischt zwei
Grundkörper:

- Domäne: „Let z = (y_1, y_2, …, y_{ℓ∗}) ∈ Σ̃_{L′}" — Punkte über **L′** (III:1746);
- Zielraum: „V_{L,j} = ⊕_{v∈V_L} R_{v,j}" — indiziert über **V_L** (III:1749–1751);
- Produktformel: „= 0 (for all x ∈ L∗)" — über **L** (III:1781);
- die Arithmeticoide heißen „arith(L)_{y_1}, …, arith(L)_{y_{ℓ∗}}" — über **L**, obwohl y_j ∈ Y′_{L′}
  (III:1747).

Um aus einem Punkt von Y′_{L′} (Daten indiziert über V_{L′}) einen Arithmeticoid von L (Daten indiziert
über V_L) zu gewinnen, muss für jedes v ∈ V_L eine Stelle w | v ausgewählt werden. **Diese Auswahl ist
nicht kanonisch** (verschiedene w | v tragen verschiedene Untilts, also nach Lemma 4 verschiedene λ_v,
also verschiedene H_y). Was die Initial Theta Data festlegt, ist eine Auswahl für **L_mod**, nicht für
L:

> „(14) Fix a bijection V_{L_mod} ≃ V ⊂ V_{L′}." (III:1279)

Dazu passt, dass II½ Rem 5.10.2(2) den Anwendungsfall ausdrücklich über L_mod formuliert:
> „In the context of the proof of [Mochizuki, 2021c, Corollary 3.12] (where in the above proposition,
> one takes L to be L_mod) …" (II½:2255–2257)

§ 3.4 von III schreibt sodann „V^non_L = V ∩ V^non_L", „V^{odd,ss}_L = V ∩ V^{odd,ss}_L"
(III:1302–1316) — ein Schnitt einer Teilmenge von V_{L′} mit Stellenmengen von L, der nur unter einer
**nirgends definierten Identifikation** sinnvoll ist.

**Zwei Lesarten, beide dokumentiert:**
- **(a) Feldbezeichnungsfehler:** Gemeint ist durchgehend L′ (bzw. L_mod). Dann existiert die Auswahl
  über (14) und die Sache ist ein **N-Befund** (Notationsdrift), und mein Beweis läuft in Lesart V3(a).
- **(b) Echter Abstieg L′ → L:** Dann fehlt die Definition des Abstiegs; die Abbildung in 4.6.1(6) ist
  ohne sie **nicht wohldefiniert**. → **neue D-Lücke, hier als D-4 registriert.**

**Wirkung auf das Ergebnis:** keine. Satz R-4′ ist in § 2.7 unter **beiden** Lesarten geführt; in
Lesart (b) gilt er für **jeden** zulässigen Schnitt σ. Die Nicht-Konstanz ist also von D-4 unabhängig;
D-4 betrifft die Wohldefiniertheit der Abbildung, nicht ihre Nicht-Konstanz.

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> P0-S2.1 betrifft eine durch Restriktion erzwungene Wahl; der hier beschriebene Befund betrifft stattdessen den Grundkörperwechsel D4. Als S2.1-analog/D4 kennzeichnen und die konditionalen Lesarten nicht zu einem ungeklärten gemischten Feldquantor zusammenziehen.
> Beleg: [P05-Detailreview §6.1](../../../.RH/ROUTENINVENTUR_P05_DETAILREVIEW_2026-09-05.md).


### 3.2 S2.2 — „R-4 benötigt eine Eigenschaft von Σ̃_L′, die nur per Zitat auf 2023a/2023b gestützt werden kann, dort aber nicht bewiesen ist"

**Verdikt: TRITT FÜR R-4′ NICHT EIN. Tritt für die ursprüngliche R-4-Route teilweise ein.**

**(a) R-4′ (diese Ausarbeitung).** R-4′ benutzt von Σ̃_L′ **keine Eigenschaft außer der Definition**
(Def 4.2.2, III:1460–1467) — insbesondere keine Stabilitätsaussage. Die drei Zulieferungen aus 2023b
haben sämtlich einen Beweisblock im Extrakt:

| Gebraucht | Fundstelle Aussage | Fundstelle Beweis | Status |
|---|---|---|---|
| Prop 6.2.1 (primitive Elemente ⇒ klassische Punkte) | IIloc:828–841 | IIloc:843–851 | **bewiesen** (via FF Def 2.2.1, § 2.2, Lemma 2.2.14) |
| Def 6.2.3 (Parametrisierung von Σ̃_F durch a ∈ m_F∖{0}) | IIloc:870–875 | Definition | — |
| Rechnung \|p\|_{K_y} = \|a\|_F | IIloc:1021 bzw. IIloc:2230–2235 | Teil der Beweise von Thm 6.9.1 bzw. Thm 10.20.1(3) | **bewiesen** (via FF Prop 2.2.17) |
| Thm 6.9.1(1) (j²-Skalierung, nur für Bem. B) | IIloc:1000–1004 | IIloc:1015–1026 | **bewiesen** |

Auch die **Nichtleere** — in Teil 5 nicht adressiert — ist damit geschlossen: sie folgt aus der
Parametrisierung in Def 6.2.3 plus Lemma 2, nicht aus einer unbewiesenen Behauptung.

**(b) Ursprüngliche R-4-Route (φ-Stabilität), zwei Teiltreffer.**
1. R-4 stützt sich auf 4.2.2.1(2) („Σ̃_{L′} is stable under … the (global) Frobenius ϕ", III:1536–1539),
   dessen Beweis eine reine Zitatkette ist: „The second assertion (2) is immediate from [Joshi, 2023b,
   Proposition 6.6.1] and [Joshi, 2023a, Theorem 4.2.3]" (III:1575–1576). Prop 6.6.1 **ist** in 2023b
   bewiesen (Aussage IIloc:930–939, Beweis IIloc:941–953) — **aber nur für den primitiven Ansatz Σ̃_F
   in Y^{ℓ∗}_{F,Q_p}**, nicht für den adelischen Σ̃_{L′}. Der Transfer über die Urbildkonstruktion
   (4.2.1.4) und den globalen φ auf Y′_{L′} wird nirgends ausgeführt.
   → **Z-Lücke (Passungsfrage), Fundstellen: III:1575–1576 gegen IIloc:930–953.**
2. R-4 stützt sich zusätzlich auf Thm 10.20.1(3) als Faktum über die Frobenius-Faser. Diese Aussage
   **ist** in 2023b bewiesen (Aussage IIloc:2122, Beweis IIloc:2226–2244) — S2.2 trifft insoweit
   **nicht** zu; das bestätigt den Abnahme-Vermerk in P2 § 7 aus der Primärquelle. Sie zieht aber die
   archimedische Reichweitenfrage nach sich (Z-1/Z-2a aus Teil 5), weil φ_v an archimedischen Stellen
   nicht definiert ist.

**Folgerung: R-4′ löst R-4 ab.** R-4′ vermeidet beide Punkte, ist kürzer, und macht zusätzlich G-1
(Rem 2.7.1 ohne Beweis) für diese Position gegenstandslos.

### 3.3 Nicht geprüfte Nachbarpositionen

- **4.6.1(7)** (Symmetrien auf P(Σ̃_L′), III:1812–1816) ist ebenfalls eine Aussage über den
  Definitionsbereich bzw. dessen Bild und verweist auf Thm 6.3.1 (III:2184 ff.), der außerhalb des
  gelesenen Ausschnitts liegt. **Nicht geprüft** — nicht „trägt".
- **D-1** (V1) wird hier nicht geschlossen; die Position liegt nach P2 § 5, Priorität 3 bei der
  Klärung, ob III § 9 mit kanonischen oder normierten Bewertungen rechnet (dort als Fortsetzung von
  F-NEU-1 geführt).

---

## 4. Verdikt

> **Ausgang A** (beweisfertige eigene Schließung) **für den Restriktionsschritt T17-6** —
> mit zwei ausdrücklich benannten Vorfragen und **ohne** offene Substanzimporte.

Im Einzelnen:

| Gegenstand | Ergebnis |
|---|---|
| Restriktionsschritt (Nicht-Konstanz auf Σ̃_L′), 4.6.1(6) | **geschlossen** — Satz R-4′ § 2.7, Lemmata 1–6 mit Beweisen |
| Nichtleere von Σ̃_L′ (in Teil 5 nicht adressiert) | **geschlossen** — Lemma 2 |
| Verträglichkeit mit der j²-Skalierung | **positiv** — § 2.10, strukturell aus 4.2.2.1(4)/(5) |
| Verträglichkeit mit der Produktformel-Nebenbedingung | **positiv** — § 2.10, trivial unter § 5.3 |
| S2.1 | **tritt ein**, verschoben auf den Grundkörperwechsel → **neue D-Lücke D-4**; blockiert den Beweis nicht |
| S2.2 | **tritt für R-4′ nicht ein**; für R-4 teilweise → **Z-Lücke** (Transfer von IIloc Prop 6.6.1 auf Σ̃_L′) |
| V1 / D-1 (Bewertungs-Konvention) | **nicht geschlossen, vorbestehend**, andernorts zugewiesen |
| 4.6.1(7) | **nicht geprüft** |

**Die Asymmetrie muss ausgesprochen werden:** Unter der II½-Lesart V1 ist 4.6.1(6) **beweisbar** — und
hier bewiesen. Unter der wörtlichen III-Konvention (III:858–860 zusammen mit den λ-freien Formeln
III:1760/1772/1781) ist 4.6.1(6) **falsch**, nicht bloß unbewiesen, weil die Abbildung dann konstant
ist. Die Lesartenfrage entscheidet also über Wahrheit. Solange sie offen ist, ist jeder Beweis von (6)
— meiner eingeschlossen — konditional.

**Lagebeurteilung, die sich daraus für das Programm ergibt:** Der Restriktionsschritt ist **nicht** der
tiefe Defekt von 4.6.1. Er ist zwei Zeilen aus einer Definition entfernt (Lemma 1) und wurde nur nicht
hingeschrieben. Die beiden verbleibenden Substanzstellen von 4.6.1 sind (i) die Bewertungs-Konvention
D-1, die über Wahrheit oder Falschheit von (6) entscheidet, und (ii) die aus Cor 4.2.2.4 geerbte
Aussage (4) — also die Position R6-3. Das bestätigt aus einer zweiten Richtung, was der Abnahme-Vermerk
P2 § 7(4) nach der G-1-Präzisierung feststellte: die schärfste verbliebene Substanzstelle des Sockels
ist S16, nicht die Nicht-Konstanz.

---

## 5. Import-Ledger

**Typologie** (wie Teil 5): **G** = im gelesenen Text nicht begründet · **Z** = auf Fremdquelle
gestützt, dort nicht bewiesen oder Passung offen · **D** = Definitions-/Konventionslücke · **N** =
Notations-/Präzisionsbefund · **IL-K** = klassischer publizierter Satz (von mir eingeführt).

### 5.1 Von R-4′ tatsächlich gebrauchte Importe

| ID | Aussage | Anker | Gebraucht für | In 4.6.1 zitiert? | Typ / Passung |
|---|---|---|---|---|---|
| R1 | Def 4.2.2 mit „if and only if", stellenweise Bedingung | III:1460–1467 | Lemma 1 | ja (implizit über „properties of Σ̃_{L′}") | **trägt**, Joshi-eigen |
| R2 | (4.1.1) Produktzerlegung von Y′_{L′} | III:1393–1396 | Lemma 1 | nein | **trägt**, Joshi-eigen |
| R3 | Umgruppierung z = (z_w)_{w∈V_{L′}} | III:1451–1455 | Lemma 1 | nein | **trägt**, Joshi-eigen |
| R4 | (4.2.1.2)/(4.2.1.4): Σ̃_{C_p^♭,E} als Urbild | III:1496–1513 | Lemma 2, Lemma 3 | nein | **trägt**, Joshi-eigen |
| R5 | Prop 6.2.1: [a^{j²}]−p ⇒ klassische Punkte von Y_{F,Q_p} | IIloc:828–841, Bew. IIloc:843–851 | Lemma 3 | **nein** | Joshi-eigen, **bewiesen** |
| R6 | Def 6.2.3: Σ̃_F parametrisiert durch a ∈ m_F∖{0} | IIloc:870–875 | Lemma 2, Lemma 3, Bem. B | **nein** | Definition |
| R7 | \|p\|_{K_y} = \|a\|_F für y = ([a]−p) | IIloc:1021; IIloc:2230–2235 | Lemma 3 | **nein** | Joshi-eigen, **bewiesen** (stützt sich auf IL-K3) |
| R8 | (5.3.3)/(5.3.5): λ_v stellenweise, λ_v > 0 | II½:1855–1867 | Lemma 4 | nein (über 5.10.1) | **trägt**, Joshi-eigen |
| R9 | 5.10.1(4): H_y = {z : Σ λ_v z_v = 0} | II½:2212–2219 | Lemma 5, Satz | **in III weggelassen** | **D-1** (siehe 5.3) |
| R10 | 4.2.2.1(4)/(5): j²-Relation gilt für jeden Punkt von Σ̃_{L′} | III:1544–1570 | § 2.10 | ja | **trägt** für (4)/(5); vgl. P2 zu (3) |
| R11 | Thm 6.9.1(1): v_{K_j}(p) = j² v_{K_1}(p) | IIloc:1000–1004, Bew. IIloc:1015–1026 | Bem. B | nein | Joshi-eigen, **bewiesen** |
| R12 | § 4.5: Existenz eines Standardpunkts z_Θ ∈ Σ̃_{L′} | III:1733–1738 | Lemma 2 (nur als Plausibilisierung) | — | Voraussetzung des Textes |

### 5.2 Klassische Sätze, die ich einführe (in Joshis Beweisen nicht zitiert)

| ID | Klassischer Satz | Exakte Referenz | Gebraucht für |
|---|---|---|---|
| **IL-K1** | Eindeutigkeit der Fortsetzung eines vollständigen nichtarchimedischen Absolutbetrags auf eine endliche Erweiterung (⇒ jede Einbettung E ↪ K ist isometrisch) | Bosch–Güntzer–Remmert, *Non-Archimedean Analysis*, Springer Grundlehren 261, 1984, § 3.2.4 Thm 2; äquivalent Neukirch, *Algebraische Zahlentheorie*, Springer 1992, Kap. II § 4 Satz 4.8 | Lemma 2 (Surjektivität von (4.2.1.2)) |
| **IL-K2** | Eine elliptische Kurve über einem Zahlkörper hat nur an endlich vielen Stellen schlechte Reduktion | Silverman, *The Arithmetic of Elliptic Curves*, 2. Aufl., Springer GTM 106, 2009, Kap. VII, Prop. 5.4(a) | § 2.7 Schritt (1) (Endlichkeit von V_odd,ss) — **stärker als nötig:** gebraucht wird nur **eine** nicht-archimedische Stelle außerhalb von V_odd,ss, also eine einzige Stelle guter Reduktion (Diskriminanten-Argument) |
| **IL-K3** | Fargues–Fontaine 2018, Prop 2.2.17 (Berechnung der kanonischen Bewertung eines Untilts aus dem primitiven Element) | Fargues–Fontaine, *Courbes et fibrés vectoriels en théorie de Hodge p-adique*, Astérisque 406, 2018, Prop. 2.2.17 — **von Joshi selbst zitiert**, IIloc:1018 und IIloc:2230 | Lemma 3 (über R7) |
| **IL-K4** | Lineare Algebra: gleiche Kerne nichttrivialer Linearformen ⇒ Proportionalität | elementar, in Lemma 5 vollständig ausgeführt | Lemma 5 |

**IL-K1 und IL-K2 sind meine Zutaten, nicht Joshis** — sie werden in 4.6.1 und seinen Zulieferern
nirgends herangezogen; analog zu IL-2 aus Teil 5 werden sie hier registriert statt stillschweigend
verwendet. IL-K3 ist von Joshi korrekt zitiert; der Volltext von Fargues–Fontaine lag mir nicht vor,
die Passung ist daher **nicht** unabhängig geprüft (siehe § 6, E2).

### 5.3 Lücken-Register dieser Position

| ID | Typ | Aussage | Anker | Status |
|---|---|---|---|---|
| **D-1** | D | Bewertungs-Konvention: unter wörtlicher III-Lesart ist 4.6.1(6) falsch | III:858–860 vs. III:1760/1772/1781 vs. II½:2212–2216 | **vorbestehend** (Teil 5), hier als V1 vorausgesetzt, **nicht geschlossen** |
| **D-4** | D | **neu:** Grundkörper-Mismatch — Domäne über L′, Zielraum und Produktformel über L; der nötige Abstieg V_L → V_{L′} ist nicht definiert (ITD (14) fixiert ihn nur für L_mod) | III:1746 / III:1749–1751 / III:1781 / III:1279 / III:1302–1316 | **offen**; blockiert R-4′ nicht (beide Lesarten bewiesen) |
| **Z-neu** | Z | Transfer von IIloc Prop 6.6.1 (Σ̃_F über Q_p) auf die φ-Stabilität des adelischen Σ̃_{L′} nicht ausgeführt | III:1575–1576 vs. IIloc:930–953 | **offen**, betrifft nur die abgelöste R-4-Route |
| **N-neu** | N | III lässt aus 5.10.1 genau die Teilaussage (4) weg, die die y-Abhängigkeit trägt, und die Teilaussage (6) zur L\*-Bewegung | Tabelle § 1.1 | **Befund** |
| **G-1** | G | Rem 2.7.1 ohne Beweis | II½:829–845 | **für diese Position gegenstandslos** (Lemma 3 umgeht sie) |
| **T17-6** | G | Restriktionsschritt fehlt im Beweistext | III:1819–1820 | **inhaltlich geschlossen** durch R-4′; Zitierlücke im Text bleibt bestehen |

---

## 6. Ehrlichkeitsblock

**E1 — Was ich behaupte und was nicht.** Ich behaupte: der in Teil 5 als G-Lücke typisierte
Restriktionsschritt ist mit den Lemmata 1–6 vollständig schließbar, und zwar elementar. Ich behaupte
**nicht**, dass Joshis Beweis diesen Schritt enthält — er enthält ihn nachweislich nicht
(III:1819–1820). Ich behaupte auch nicht, dass 4.6.1(6) wahr ist: unter der wörtlichen III-Konvention
ist die Aussage falsch, und welche Konvention gilt, entscheide ich nicht (D-1). Mein Satz ist
konditional, und die Bedingung ist benannt.

**E2 — Was meine Rekonstruktion ist und was Joshis.** Lemma 1 (Produktstruktur), Lemma 2
(Hebbarkeit/Nichtleere), Lemma 3 (Wertvariation), Lemma 4 (λ trennt), Lemma 5 (Hyperebene bestimmt λ),
Lemma 6 (Ein-Koordinaten-Variation) und Satz R-4′ sind **meine** Ableitungen. Sie benutzen ausschließlich
wörtlich zitierte Aussagen aus III, II½ und IIloc plus die vier in § 5.2 registrierten klassischen
Zutaten. Der Beweis von R-4′ ist **nicht** die R-4-Skizze aus Teil 5: R-4 lief über die φ-Stabilität,
R-4′ läuft über die Produktstruktur. Ich habe die φ-Route nicht ausgearbeitet, sondern abgelöst, und
den Grund dafür in § 3.2(b) belegt. Den Volltext von Fargues–Fontaine (IL-K3) habe ich **nicht**
gesehen; die Passung von Prop 2.2.17 zu der bei IIloc:1021/2230 gezogenen Folgerung ist daher nicht
unabhängig geprüft, sondern von Joshis Beweistext übernommen. Sie ist die einzige Stelle meines
Beweises, deren Primärquelle ich nicht eingesehen habe.

**E3 — Erweiterung der Lektüre über den Auftrag hinaus, offengelegt.** Der Auftrag nannte P0,
P2_SOCKEL, ATS III und (bei Bedarf) ATS 2023a. Ich habe zusätzlich **lesend** geöffnet:
`<research-workspace>/DRAFT__Global_Normalization_Contract_Lemma/_sources/2026-08-12_p1_joshi_quellen/joshi_ats_II_local_prototype_2303.01662.txt`
(= [Joshi, 2023b]). Grund: Scheiterkriterium **S2.2** verlangt bei Zutreffen eine „Z-Lücke mit exakter
Fundstelle" in 2023a/2023b; ohne Einsicht in 2023b wäre das Kriterium nicht ausführbar, sondern nur
behauptbar gewesen. Die Erweiterung hat sich sachlich ausgezahlt (§ 3.2, Lemma 3). Keine Netzquelle
geöffnet. Keine Datei geändert außer dieser.

**E4 — „Gesucht, nicht gefunden."** (i) Ein Restriktionsargument im Beweis von 4.6.1: nicht vorhanden
(III:1819–1820 vollständig zitiert). (ii) Eine Definition des Übergangs von Punkten von Y′_{L′} zu
Arithmeticoiden arith(L)_{y_j}: in § 3.1–§ 3.4, § 4.1–§ 4.6 nicht vorhanden; das Nächstliegende ist ITD
(14) für L_mod (III:1279). (iii) Eine Aussage über die Nicht-Konstanz in Thm 4.2.2.1 oder Cor 4.2.2.4:
nicht vorhanden (III:1526–1614 vollständig gelesen). (iv) Ein Beweis für Rem 5.10.2(2)
(Tupel-Erweiterung): nicht vorhanden (II½:2245–2270) — bestätigt P2 E4(iii); für R-4′ nicht gebraucht,
weil der Satz über die erste Komponente läuft.

**E5 — Zur Auftragsprämisse.** Der Auftrag fragte nach 4.6.1(1)–(4). Die restriktionstragende Aussage
ist (6). Ich habe die Prämisse nicht stillschweigend umgedeutet, sondern in § 1.1 mit der
Zuordnungstabelle 5.10.1 ↔ 4.6.1 begründet, warum (1)–(3) und (5) punktweise sind und (4) aus
Cor 4.2.2.4 erbt. Falls der Auftraggeber mit „(1)–(4)" die Verträglichkeitsfrage zu (4) meinte, ist sie
in § 2.10 und § 2.8 beantwortet.

**E6 — Reichweite und Konfidenz.** Gelesen: P0; P2_SOCKEL vollständig; III § 2.1, § 3.1–§ 3.4, § 4
vollständig (III:1380–1846); II½ § 5.3, § 5.4, § 5.10 (II½:1840–1952, 2155–2292); IIloc § 6.1–§ 6.11
(IIloc:796–1090) und § 10.20 (IIloc:2096–2244). **Nicht** gelesen: III § 6–§ 12 (insbesondere Thm 6.3.1
für 4.6.1(7)), II½ § 2.7 und § 4.2 im Volltext (für diese Position nicht gebraucht, da Lemma 3 Rem 2.7.1
umgeht), IIloc außerhalb der genannten Abschnitte, Fargues–Fontaine, [Joshi, 2021a], [Joshi, 2024a/b].
Die Konfidenz in die Lemmata 1, 5, 6 ist **hoch** (rein formal, aus wörtlichen Zitaten); in Lemma 3 und
4 **hoch bis mittel** (hängen an IL-K3 bzw. an der OCR-Lesbarkeit von (5.3.3), siehe E7); in Satz R-4′
so hoch wie das schwächste dieser Glieder.

**E7 — OCR-Vorbehalt, präzise abgegrenzt.** Der II½-Extrakt verliert griechische Buchstaben
flächendeckend (P2 Q1); in (5.3.3) erscheint λ_v als leere Stelle (II½:1859: `(Lv, |-|v) = (Lv, |-|Kvv )`),
in 5.10.1(4) als `v � zv = 0` (II½:2214). Ich habe daraus **keine** Formel abgetippt, sondern nur die
Struktur benutzt, die auch ohne den Buchstaben eindeutig ist: (5.3.3) setzt einen **Exponenten** an,
der pro Stelle existiert und positiv ist (II½:1857 „there exist, for each v ∈ V_L, real numbers … such
that", II½:1867 „∈ ∏_{v∈V_L} R_{>0}"), und 5.10.1(4) setzt eine **Linearform mit Koeffizienten** an.
Genau das brauchen Lemma 4 und Lemma 5 — nicht mehr. Der III-Extrakt ist unicode-treu (Beleg III:1558
`|−|^{j²}_{K′}`), die Zitate aus III sind daher unbelastet. Die IIloc-Zitate R5/R6/R7/R11 sind ebenfalls
OCR-behaftet (`~` statt Σ̃, `` statt ℓ∗), aber in den zitierten Formeln stehen die tragenden Größen
(a, p, j², v_F, |a|) lateinisch und lesbar.

**E9 — Offene NACHTRAG-Pflicht in Teil 5 (kann ich nicht selbst erfüllen).** Nach
`.RESEARCH/CLAUDE.md` („Nachträge statt stiller Korrektur", ab 2026-08-02) wird eine überholte Aussage
**am Fundort** markiert, nicht stillschweigend ersetzt. Diese Ausarbeitung überholt bzw. präzisiert drei
Stellen in `../../DRAFT__Joshi_ATS_Substance_Verification/_proof-notes/P2_SOCKEL_S18_S16_S17_2026-08-13.md`.
Da der Auftrag genau eine zu schreibende Datei erlaubt, kann ich die Marken dort nicht setzen; sie sind
hiermit **angemeldet** und der Projektleitung übergeben:

| Fundort in P2 | Marke | Grund |
|---|---|---|
| § 3(b), Block „Rekonstruktion R-4" (P2:450–459) | **ÜBERHOLT** | R-4 (φ-Route) ist durch R-4′ (Produktstruktur, § 2.7 hier) abgelöst: kürzer, ohne φ-Stabilität, ohne Thm 10.20.1(3) als Faktum, ohne Rem 2.7.1/G-1 |
| § 3(b), „Sachlich ist der Übergang harmlos" (T17-1…T17-3) | **PRÄZISIERT** | Der Übergang L ↔ L′ ist nicht harmlos: er verlangt einen nirgends definierten Abstieg V_L → V_{L′} → neue D-Lücke **D-4** (§ 3.1 hier) |
| § 3(c)/§ 5, Verdikt „T17-6 G-Lücke" und § 7(4) | **PRÄZISIERT** | Die Lücke besteht als **Zitierlücke im Beweistext** fort, ist inhaltlich aber elementar schließbar (zwei Zeilen aus Def 4.2.2); die Schwere sinkt entsprechend |

**E8 — Was ich nicht getan habe.** Keine Bestandsdatei geändert; die einzige geschriebene Datei ist
diese. **Kein** Registereintrag in `BEWEISNOTIZ.md` oder `CHECKS-REG.md`/`CHECKS-LOG.txt` und **kein**
`<workspace-lock>` gesetzt — der Auftrag erlaubt genau eine Datei; beides bleibt der Projektleitung überlassen
(Präzedenz: P2 E8, SPINE E8). Kein Web, keine Sekundärliteratur außer den in § 5.2 als klassisch
benannten Standardreferenzen (die ich aus Fachkenntnis angebe, nicht aus einer geöffneten Quelle — wer
sie zitiert, sollte die Satznummern am Original verifizieren). Kein Autoritätsargument: weder Joshis
Selbsteinschätzung („vital to establishing [Mochizuki, 2021c, Corollary 3.12] … claimed without proof",
III:1838–1840) noch die Scholze–Stix-Passage (III:1743–1744, III:1843–1845) geht in ein Verdikt ein.

---

## § 7 ABNAHME-VERMERK [Fable, 2026-08-13 ~13:40 — Reviewer, append-only]

Abnahme mit wörtlicher Anker-Verifikation (2/2 PASS): III:858–860 (wörtliche
Normalisierungs-Annahme „so that the Artin-Whaples product formula holds") und
III:1760/1772/1781 (λ-freie Formeln) — beide exakt wie behauptet. **Verdikt akzeptiert:
Ausgang A für T17-6, konditional auf die Lesartfrage V1/D-1.** Die herausgearbeitete
Asymmetrie (unter II½-Lesart beweisbar, unter III-Wortlaut FALSCH weil konstant) ist der
wertvollste Befund: Sie ist das Teil-4-Trilemma in neuer Gestalt und bestätigt aus einer
ZWEITEN unabhängigen Richtung die S16/R6-3-Zentralität. Neue D-Lücke D-4 (Grundkörper-
wechsel) sauber typisiert, blockiert nicht. Claim-Disziplin eingehalten; 4.6.1(7)
ausdrücklich ungeprüft ausgewiesen. Register-Führung: Der A-Ausgang MUSS stets mit dem
Konditional „unter V1-Lesart" zitiert werden.
