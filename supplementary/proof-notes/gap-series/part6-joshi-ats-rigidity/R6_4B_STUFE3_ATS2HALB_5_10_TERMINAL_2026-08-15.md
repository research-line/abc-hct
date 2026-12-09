# R6-4b Stufe 3 (TERMINAL) — [Joshi 2023a] = ATS II(½), §5.3/§5.10: Kein Träger außerhalb der Potenzklasse

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21952486` · Version v0.3 DOI: `10.5281/zenodo.23093243`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-09-06):** Dieses Dokument enthält 6 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: IRREFÜHREND; historische und neue Nachträge sind mitgezählt, P07-Gesamtabnahme und Consumer-Sweep bleiben offen.

> **Hinweis:** Enthält einen NACHTRAG vom 2026-08-15 (§2(d)-Präzisierung nach Teil-6-Widerleger-Review).

**Datum:** 2026-08-15
**Bearbeiter:** LG (Operator-Session, Fable)
**Auftrag:** Stufe-3-Folgepaket aus `R6_4B_STUFE2_FORMELKLASSE_2026-08-15.md` §4:
Liefert [Joshi 2023a, §5.10] (global arithmetic period mapping) in-äquivalente
Bewertungsdaten, die der Starrheit entkommen?
**Quellauflösung:** „Joshi 2023a" in der ATS-III-Bibliographie (Z. 8522–8526 des
Textextrakts) = *Construction of Arithmetic Teichmuller Spaces II(½): Deformations of
Number Fields*, **arXiv:2305.10398** — gebunden im Bestand:
`DRAFT__Global_Normalization_Contract_Lemma/_sources/2026-08-12_p1_joshi_quellen/
joshi_ats_II_half_deformations_2305.10398.{pdf,txt}` (v12, 24 Feb 2025).
**Ergebnis:** `NO_CARRIER_OUTSIDE_POWER_CLASS__TENSION_BECOMES_STRUCTURAL_FINDING`.
**Typ:** Quellgebundene Strukturanalyse, terminaler Zweig-(c)-Entscheid. KEINE
Fehlerbehauptung gegen die Quelle (Befundtyp präzisierte D-Lücke, §5).

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> „Terminal“ bezeichnet höchstens den konditionalen Nichtselektivitätsbefund für G_eff unter der Voll-Stellen-Lesart. Die punktweise Normierung wird zusätzlich für c_y=1 und echte y-Unabhängigkeit gebraucht. Die bereits vorhandenen Nachträge begrenzen den historischen Ergebniscode; sie schließen nicht sämtliche Maß-/Hüllen- oder ATS-Reparaturwege. INV-124 führt den noch offenen Folgewirkungsabgleich.
> **Beleg:** [P07-Detailreview §A2](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-387.

---

## 1. Wörtliche Quellanker (Zeilennummern des Textextrakts 2305.10398)

- **(5.3.1)/(5.3.2), Z. 1840–1853:** Standard-Produktformel mit den
  Artin–Whaples-Standardnormalisierungen `(L_v, |·|_v)`.
- **(5.3.3), Z. 1855–1859:** „Since the two valuations |·|_v and |·|_{K_{ψ_v}} on L_v
  are **equivalent**, there exist, for each v ∈ V_L, real numbers λ_v ∈ R such that
  `(L_v, |·|_v) = (L_v, |·|^{λ_v}_{K_{ψ_v}})`." — **wörtlich die Potenzrelation.**
- **(5.3.4), Z. 1861–1863:** „Hence the product formula (5.3.1) **reads**, for all
  x ∈ L^× as `∏_v |x|^{λ_v}_{K_{ψ_v}} = 1`." — (5.3.4) ist die Standard-PF selbst,
  tautologisch umgeschrieben; kein neuer Constraint, keine neue Formelklasse.
- **(5.3.5)–(5.3.7), Z. 1867–1891:** y_λ = (λ_v) ist die „normalization coordinate";
  sie „moves with y" und „there is no uniform choice of the normalization coordinate
  y_λ for all y ∈ 𝔏_L".
- **Thm 5.10.1, Z. 2161–2243:** V_L = ⊕_v R mit „usual absolute value"; (3) H_y via
  „logarithm of product formula equation (5.3.4)"; (4) H_y = {z : Σ_v λ_v·z_v = 0}
  (Gewichtsvektor = Normalisierungskoordinate); (7) y ↦ H_y „natural and
  non-constant". **Beweis der Nichtkonstanz (Z. 2239–2243):** „immediate from the
  fact that normalizations of arithmeticoids do not carry over because locally at
  each prime v ∈ V_L^non, valuations cannot be simultaneously normalized on
  Y_{C_p,Q_p}."
- **(5.8.2), Z. 2093–2099:** dieselbe normalisierte PF als „global arithmetic
  requirement" der Arithmeticoid-Struktur.

## 2. Strukturanalyse: Wo die Nichtkonstanz lebt — und wo nicht

**(a) Die Formelklasse ist die Potenzklasse.** (5.3.3) konstruiert die deformierten
Beträge als zu den Standardbeträgen ÄQUIVALENTE Bewertungen (Potenzen). Es gibt in
§5.3/§5.10 keine in-äquivalenten Bewertungsdaten, keine Stellen-Umverteilung, keine
alternative log-Konvention. Der letzte in Stufe 2 offene Träger-Kandidat entfällt.

**(b) Der Starrheitssatz ist mit §5.3 KOMPATIBEL — und genau das ist der Punkt.**
Die effektiven Gewichte der normalisierten Familie sind per Konstruktion
`λ_v · (Exponent von |·|_{K_{ψ_v}} relativ zu |·|_v) ≡ 1` — konstant. Die Starrheit
(Stufe 1) ist erfüllt, nicht verletzt. Sie verbietet nicht die λ_v-Variation über y
(das ist Koordinatenbuchhaltung), sondern sie erzwingt: **jede PF-konforme metrische
Größe ist die klassische Größe.** Nach Normalisierung trägt jedes arith(L)_y^nor an
jeder Stelle exakt den Standardbetrag; Grad und Höhe der normalisierten
Arithmeticoids sind y-unabhängig klassisch.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Die punktweise Aufzehrungsidentität trägt den hier genannten normalisierten Höhen- und Gradfall. „Jede PF-konforme metrische Größe“ ist dagegen ohne bewiesene G_eff-Faktorisierung zu weit: Haarmaße, Hüllen, Jacobis und Logvolumina werden dadurch nicht automatisch klassifiziert. PF allein erlaubt außerdem den globalen Faktor c_y; dessen Fixierung stammt aus der zusätzlichen Normierungsidentität.
> **Beleg:** [P07-Detailreview §A1](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-388.

**(c) Die Nichtkonstanz y ↦ H_y ist eine Koordinaten-Aussage.** H_y ist die
Produktformel-Hyperebene, ausgedrückt in den UN-normalisierten
K_{ψ_v}-Log-Koordinaten; ihr Gewichtsvektor ist λ(y), und der variiert (5.3.7).
Als Aussage über Koordinatendarstellungen ist Thm 5.10.1(7) korrekt lesbar.
Aber: In den un-normalisierten Koordinaten gilt die Produktformel gerade NICHT
(deshalb wird normalisiert); in den normalisierten Größen ist alles klassisch und
y-unabhängig. **Die λ_v(y) haben keinen metrischen Gehalt in PF-konformen Größen.**

**(d) Terminales Dilemma, jetzt beidseitig quellgebunden:**
- *Normalisiert* (PF gilt, (5.3.4)/(5.8.2)): Höhe = klassische Höhe, keine
  Ortsselektivität, keine y-Abhängigkeit.
- *Un-normalisiert* (λ(y) variiert echt, 5.10.1(7)): keine gültige Produktformel,
  keine wohldefinierte skalare Höhe.

> **NACHTRAG [C 2026-08-15] — PRÄZISIERT (nach Teil-6-Widerleger-Review, P0-2):** Die
> zweite Dilemma-Seite ist so zu grob: In den un-normalisierten Koordinaten gilt die
> GEWICHTETE Produktformel (5.3.4) tautologisch, und jede gewichtete Höhe ist wohldefiniert —
> sie kollabiert aber via (5.3.3) exakt auf die klassische Höhe (Aufzehrungs-Identität:
> y-Abhängigkeit der Gewichte und der Grundbeträge heben sich auf). Der terminale Schluss
> (kein ortsselektiver metrischer Träger) bleibt, läuft aber über die Aufzehrung, nicht über
> „keine PF". Konditionalisierung: gilt für Größen, die durch effektive Gewichte
> faktorisieren; Log-Volumina/Maße → separate Maßpinnungsfrage R-E2 (bereits offen geführt).
> **Beleg:** `../_results/3agenten_review/Teil6_Rigidity_WIDERLEGER_2026-08-15.md` (P0-1/2/3).
Die ATS-III-Kette (Prop 8.3.1 / Thm 8.7.1 / Ex 8.8.1; Thm 4.6.1(6) als
Zwischenglied) benötigt **beides gleichzeitig**: PF-Gültigkeit UND y-abhängige
ortsselektive Werte. §5.10 stellt diesen Doppelträger nicht bereit — er stellt die
beiden Seiten getrennt bereit und wechselt zwischen ihnen.

> **NACHTRAG [P 2026-09-06] — IRREFÜHREND**
> Aus der Koexistenz einer gewichteten Produktformel und nichtkonstanter Koordinatenhyperebenen folgt noch kein unzulässiger Wechsel. Ein Fehler der Zielkette braucht den genauen Übergang von Koordinatenvariation zu einer tatsächlich in G_eff liegenden metrischen Größe. Der vorhandene C-Nachtrag bewahrt die gewichtete PF; diesen engeren Maßstab auch auf die Anschlusszeile anwenden.
> **Beleg:** [P07-Detailreview §A2](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-389.

## 3. Terminaler Zweig-(c)-Entscheid

**Zweig (c) („Joshi meint eine nicht-standard Formelklasse mit ortsselektiven
Exponenten") hat in der publizierten Kette II(½)+III keinen Träger.** Ausgang der
Dreistufen-Prüfung:

| Stufe | Frage | Ausgang |
|---|---|---|
| 1 | Existiert ortsselektive λ-Familie unter voller Standard-PF? | Nein (Starrheitssatz, bewiesen) |
| 2 | Konstruiert ATS III §4 eine andere Formelklasse? | Nein (Skalierung über Standardstellen = Potenzklasse; Umverteilung hilft nicht) |
| 3 | Konstruiert ATS II(½) §5.3/§5.10 in-äquivalente Bewertungsdaten? | Nein ((5.3.3) = Potenzrelation; (5.3.4) = Standard-PF; Nichtkonstanz = Koordinatenaussage) |

Die in Stufe 2 lokalisierte Spannung (4.6.1(3) vs. 4.6.1(6)) ist damit ein
**belegter Strukturbefund über den Textzustand der Kette**: Der von der
abc-Schlusskette benötigte y-abhängige, ortsselektive Höhenbeitrag wird von der
publizierten Konstruktion nicht getragen; was variiert, ist die Koordinatendarstellung,
was die PF erfüllt, ist klassisch. Das Teil-5-Trilemma kollabiert auf Zweig (b)
(Höhe klassisch bis auf globalen Skalar) — es sei denn, eine künftige Quelle
(Joshi-Antwort, ATS-IV-Revision) führt einen NEUEN, bisher nicht publizierten
Träger ein; dafür steht die Antwort-Verifikationsschablone (R6-4a) bereit.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT**
> Die übergreifende Schließung und die anschließende Nachtragskaskade sind nur mit den ausdrücklich benannten G_eff-/Normierungs-/H-PLACES-Voraussetzungen zulässig. R-E2 bleibt eine separate Maßpinnungspflicht. Ein präzisierter Ausschluss der Höhenklasse beweist weder die Nichtexistenz jeder Reparatur noch eine notwendige Abhängigkeit von einer neuen externen Antwort.
> **Beleg:** [P07-Detailreview §A2](../../../.RH/ROUTENINVENTUR_P07_DETAILREVIEW_2026-09-05.md); Kommentar-ID K-390.

## 4. Konsequenzen für das Programm

1. **Schatz-Pfad (Paper B via Reparatur) geschlossen** für die publizierte Kette:
   Nach Stufen 1–3 existiert kein Reparaturweg innerhalb der von den Quellen selbst
   beschriebenen Strukturklasse. Programm-Ergebnis ist das präzise
   Fallunterscheidungs-Verdikt (Teil-5-Schnitt), nicht Paper B.
2. **Teil-4/5-NACHTRAG-Kaskade jetzt fällig** (ein Registerdurchlauf): Teil-5-Verdikt
   von „Trilemma offen" auf „Dilemma, Zweig (c) terminal geschlossen; Zweig-Selektion
   nur noch durch neue externe Quelle" präzisieren.
3. **Joshi-Unabhängigkeit erfüllt:** Alle Antwortzweige sind vorab abgedeckt; eine
   Antwort selektiert nur noch, geprüft durch die Schablone (D-2-Test L=ℚ,
   Ortsselektivität, Höhen-Tragfähigkeit).
4. **Gap-Serie/Paper A:** Der Dreistufen-Beweisgang (Starrheitssatz +
   Verallgemeinerungslemma + Koordinaten-vs-Metrik-Scheidung) ist ein eigenständiges,
   publizierbares Kapitel der Fallgeschichte (Konvention 6: Aufnahme in Paper A;
   Kapsel-Auslagerung nur bei Userentscheid).

> **NACHTRAG [C 2026-08-15] — PRÄZISIERT (Teil-5-Review, P0-3):** Der Stufe-1-Satz verlangt die
> volle Produktformel über ALLE Stellen (archimedisch + nicht-archimedisch). ATS II(½) §5.3 führt
> V_L als alle Stellen; ATS III §3.2(5) indexiert V_L literal nur nicht-archimedisch. Diese
> Konvention wird von der Quelle nicht reconciliert und von diesem Terminal-Entscheid nicht
> aufgelöst — der Entscheid gilt unter der Voll-Stellen-Lesart (H-PLACES). Unter der literal
> nicht-archimedischen ATS-III-Lesart ist der Starrheitssatz nicht anwendbar wie formuliert;
> dann bleibt der Status offen bis zu einem separaten Satz oder einer expliziten archimedischen
> Vervollständigung. Paper-Folge: Applicability Gate in Teil-5 v0.2 eingebaut; Teil-6 v0.3
> trägt es mit der nächsten fälligen Version nach.
> **Beleg:** ../DRAFT__Joshi_ATS_Substance_Verification/_results/3agenten_review/Teil5_Substance_{WIDERLEGER,HEILER,RICHTER}_2026-08-15.md

## 5. Claim-Grenzen

- **Keine Fehlerbehauptung:** Thm 5.10.1(7) und die Nichtkonstanz sind als
  Koordinaten-Aussagen korrekt lesbar; (5.3.3)–(5.3.7) sind elementar richtig. Der
  Befund ist eine **D-Lücke**: Die Kette entnimmt der Koordinatenvariation einen
  metrischen/höhentheoretischen Gehalt, den die publizierte Konstruktion nicht
  bereitstellt — die Lücke ist das fehlende Bindeglied, nicht eine falsche Aussage.
- Es bleibt logisch möglich, dass ATS IV (2024a; in der ATS-III-Bibliographie ohne
  konkrete arXiv-Nummer) oder eine Revision zusätzliche Strukturen einführt —
  Teil 5 hat den publizierten ATS-IV-Stand bereits geprüft (P1_FNEU1); der
  Stufe-3-Entscheid gilt für die publizierte Kette.
- Kein abc-, IUT- oder Publikationsclaim; BEWEISNOTIZ/_proof-notes bleiben privat.
