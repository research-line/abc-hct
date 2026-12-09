# R6-3a — S16 (ATS III Cor 4.2.2.4): Behauptungsanalyse und klassische Starrheitskandidaten für IL-2

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21952486` · Version v0.3 DOI: `10.5281/zenodo.23093243`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **Review-Hinweis [P 2026-09-05, P06]:** 2 neue Nachträge, insgesamt 11; schwerste neue Stufe **PRÄZISIERT**. Originale und frühere Nachträge erhalten; Teilreview, keine automatische Routenpromotion.

> **Review-Hinweis [P 2026-09-05, P05]:** 9 neue Nachträge, insgesamt 9; schwerste neue Stufe **WIDERLEGT**. Original und ältere Nachträge erhalten; Teilprüfung ohne Gesamtbeweisabschluss.


**Dokumenttyp:** Ausarbeitung einer Reparaturposition auf Beweisebene (Reparatur-Programm Joshi-ATS, Teil 6).
**Position:** R6-3, Stufe 1 nach `P0_SCHEITERKRITERIEN_2026-08-13.md` § „R6-3" — **korrespondenzfreier Anteil**.
**Vorlauf:** Teil 5 `../../DRAFT__Joshi_ATS_Substance_Verification/_proof-notes/P2_SOCKEL_S18_S16_S17_2026-08-13.md` § 2 (S16: D-3, R-3, IL-2) und `.../P1_FNEU1_VOLLTEXT_2026-08-13.md` § 3/§ 5 (D-1, Trilemma); Teil 6 `R6-2_S17_RESTRIKTION_2026-08-13.md` § 4 (Asymmetrie-Befund).
**Datum:** 2026-08-13 · **Agent:** independent-review-pass (Opus 5), R6-3a-Worker · **Host:** <compute-host>

**Kurzfassung.** Die Zitierlücke IL-2 ist schließbar — aber **nicht** durch ein Zitat auf
Artin–Whaples 1945, sondern nur als eigener Satz (K5) mit klassischen Zutaten. Der geschlossene Import
**rettet das Korollar nicht**: derselbe Starrheitssatz, der die Eindeutigkeit liefert, macht die
erzwungene Renormierung **uniform** und entwertet damit genau die beworbene j²-Struktur. Der stärkste
Kandidat (K1, Eindeutigkeit des Exponenten zwischen äquivalenten Beträgen) wirkt sogar **gegen** die
Behauptung, weil er die vorausgesetzte Wahlfreiheit ausschließt. Neu entschieden: **D-2** (Reichweite von
V_L) — die nicht-archimedische Lesart ist intern unmöglich; unter ihr hat die Produktformel für **keinen**
Arithmeticoid eine positive Lösung, auch nicht für j = 1.

### Datei-Sigel

| Sigel | Datei |
|---|---|
| `III:` | arXiv:2401.13508v4 — `../../abc_forensik/_sources/2026-05-20_creative_innovation/joshi_ats_III_corollary_312_2401.13508.txt` |
| `II½:` | arXiv:2305.10398v12 (= [Joshi, 2023a]) — `../../DRAFT__Global_Normalization_Contract_Lemma/_sources/2026-08-12_p1_joshi_quellen/joshi_ats_II_half_deformations_2305.10398.txt` |
| `IV:` | ATS IV — zitiert **nur mittelbar** über Teil-5-Fundstellen (P1_FNEU1 § 4); eigener Extrakt nicht geöffnet, s. § 6 E3 |

**Verifikationsmarker für Referenzen (§ 2 und § 5):**
**[V]** am Original bzw. an einer autoritativen Online-Fassung selbst eingesehen (Seite/Satznummer gelesen) ·
**[M]** nur Metadaten verifiziert (Titel/Journal/Band/Seiten), Volltext nicht zugänglich ·
**[S]** Standardsatz, Aussage sicher, **Fundstelle nicht verifiziert** — nicht zitierfähig ohne eigene Prüfung.

---

## 1. Was Cor 4.2.2.4 mathematisch behauptet — zeilengenau

### 1.1 Der Wortlaut

Statement (III:1600–1609), vollständig:

> „**Corollary 4.2.2.4.** Suppose that the notations and assumptions of Theorem 4.2.2.1 remain in force.
> Then the non-trivial scaling relationship established by **Theorem 4.2.2.1(3)** at primes w ∈ V_odd,ss,
> **forces that suitable (re)normalization of valuations must be introduced at primes
> w ∈ V_{L′} − V_odd,ss** so that the product formula to continue to hold for each normalized
> arithmeticoid arith(L)^nor_{y′_j} given by (y′₁, y′₂, …, y′_{ℓ∗})."

Beweis (III:1613–1614), vollständig:

> „**Proof.** This is clear from Theorem 4.2.2.1 and the global constraint placed by the requirement
> that the product formula holds."

Vorspann (III:1596–1598):

> „The scaling relationship established in Theorem 4.2.2.1 (at the primes of semi-stable reduction) has
> fundamental consequences for global arithmetic. Mochizuki asserts the content of the next corollary as
> [Mochizuki, 2021a, Theorem A(ii)]:"

### 1.2 Die Eingänge, wörtlich

| Zeichen | Inhalt | Anker |
|---|---|---|
| **(2.1.1)** | Produktformel: `∏_{v∈V_L} \|x\|_{K_v} = 1` für x ∈ L\*, unter der stehenden Konvention „all arithmeticoids arith(L)_y are normalized … so that the Artin-Whaples product formula ([Lang]) holds" | III:858–863 |
| **4.2.2.1(4) = (4.2.2.2)** | `\|−\|_{K′_{y_{w,j}}} = \|−\|^{j²}_{K′_{y_{w,1}}}` für j = 1,…,ℓ∗, an w ∈ V_odd,ss | III:1544–1560 |
| **4.2.2.1(5) = (4.2.2.3)** | `\|−\|_{K′_{y_{w,j}}} = \|−\|_{K′_{y_{w,1}}}` für w ∈ V_{L′} − V_odd,ss | III:1565–1570 |
| **(5.3.3)** | `(L_v, \|−\|_v) = (L_v, \|−\|^{λ_v}_{K_v})`, „there exist, for each v ∈ V_L, real numbers λ_v ∈ R such that …", wobei `\|−\|_v` die Artin–Whaples-Standardnormierung ist | II½:1855–1859, mit II½:1842–1845 |
| **(5.3.5)** | `λ_y = (λ_v)_{v∈V_L} ∈ ∏_{v∈V_L} R_{>0}` — „the normalization coordinate of y" | II½:1867–1876 |
| **V_odd,ss** | Stellen ungerader Restcharakteristik mit schlechter, halbstabiler Reduktion, geschnitten mit V: „V^{odd,ss} = V ∩ V^{odd,ss}_{L′}" | III:1240–1242, III:1299–1300 |
| **ℓ∗ ≥ 2** | ℓ ≥ 5 prim, ℓ∗ = (ℓ−1)/2 | III:1266–1267 |

### 1.3 Formalisierung der Behauptung

Sei `S := V_odd,ss` (endlich, s. § 2 K6-Vorbemerkung) und `V := V_{L′}`. Gesucht sind zu jedem
j ∈ {1,…,ℓ∗} positive Exponenten `a_{j,w}` — das ist die „(re)normalization of valuations" —, sodass

  (∗)  `∏_{w∈V} |x|^{a_{j,w}}_{K′_{y_{w,j}}} = 1` für alle x ∈ L*.

Mit (4.2.2.2)/(4.2.2.3) rechnet sich das auf die erste Komponente um, und mit (5.3.3) weiter auf die
Artin–Whaples-Standardbeträge. Setzt man `μ_{j,w} := a_{j,w}·j²/λ_{1,w}` für w ∈ S und
`μ_{j,w} := a_{j,w}/λ_{1,w}` sonst, so ist (∗) **äquivalent** zu

  (∗∗)  `Σ_{w∈V} μ_{j,w} · log |x|^{std}_w = 0` für alle x ∈ L*,  mit μ_{j,w} > 0.

Das ist die Normalform, auf die jeder Kandidat in § 2 zu beziehen ist.

### 1.4 Die fünf Teilbehauptungen

| ID | Behauptung | Charakter |
|---|---|---|
| **B1** | Auslöser: „the non-trivial scaling relationship established by Theorem 4.2.2.1(3)" | Referenz |
| **B2** | **Notwendigkeit:** eine Renormierung **muss** eingeführt werden | logisch: (∗) hat keine Lösung mit `a_{j,·} = a_{1,·}` |
| **B3** | **Verortung:** und zwar **an den Stellen w ∈ V − S** | Lokalisierung |
| **B4** | **Existenz:** eine „suitable" Renormierung existiert, sodass die Produktformel weitergilt | Lösbarkeit von (∗∗) |
| **B5** | **Eindeutigkeit** (implizit): sonst ist „arith(L)^nor_{y′_j}" — und mit ihm H_{y_j}, deg_{y_j}, h_{y_j} — nicht wohldefiniert | Eindeutigkeit der Lösung von (∗∗) |

**Zu B1 (Referenzdrift, eingegrenzt).** Die Skalierungsrelation steht in 4.2.2.1**(4)**, nicht in (3);
(3) ist die (L′)\*-Stabilität (III:1542–1543). Die Drift ist **auf zwei Stellen begrenzt**: das
Korollar-Statement (III:1601) und Rem 4.2.3.2(2) („the valuation scaling property established here as
Theorem 4.2.2.1(3)", III:1640–1643). Der Vorspann III:1596–1597 nennt bewusst **keine** Nummer, und der
Beweisblock in 4.2.2.1 leitet zwar mit „Let me give a proof of (3)" ein (III:1577), beweist dann aber
(4.2.2.2) (III:1586–1591). Das Ziel ist eindeutig identifizierbar. → **N-Befund** (aus P2 T16-1
übernommen, hier auf zwei Fundstellen eingegrenzt).

**Zu B2 (Notwendigkeit ist baselinerelativ — und das ist der Kern).** Die Rechnung selbst trägt: hält
man `λ = λ_{y′₁}` überall fest, so liefert (4.2.2.2)/(4.2.2.3) für x ∈ L\*
`∏_v |x|^{λ_v}_{K_{y_{j,v}}} = (∏_{w∈S}|x|^{std}_w)^{j²−1}`, und für j ≥ 2 ist das ≠ 1, sobald ein
x ∈ L\* mit `∏_{w∈S}|x|^{std}_w ≠ 1` existiert (P2 § 2(b), Rekonstruktion R-2; existiert für S ≠ ∅ über
Klassenzahl und Hauptideal). Damit steht fest: *irgendetwas* muss sich ändern.

**Was daraus aber gerade nicht folgt, ist B3.** (∗∗) ist **eine** Bedingung an den Gesamtvektor
(μ_{j,w})_{w∈V}. Eine solche Bedingung schränkt die Menge zulässiger Vektoren ein; sie enthält keinerlei
Information darüber, **welche Koordinaten festgehalten** und welche nachgezogen werden. Die
Lokalisierung „at primes w ∈ V − S" ist deshalb keine Konsequenz der Nebenbedingung, sondern die Wahl
einer Basislinie — und diese Wahl steht im gelesenen Text nirgends. Der Beweis-Einzeiler
(„the global constraint placed by the requirement that the product formula holds", III:1613–1614) nennt
präzise dasjenige Argument, das B2 trägt und B3 **nicht** tragen kann.

> **Präzisierung gegenüber Teil 5.** P2 hatte die Baselinerelativität von B2 bereits notiert
> („nur relativ zu der Basislinie ‚λ bleibt überall wie bei y′₁'", P2 § 2(b)). Der hier ergänzte Punkt
> ist schärfer: **genau die Verortung ist der Teil, den die Produktformel prinzipiell nicht liefern
> kann** — nicht, weil der Text lückenhaft ist, sondern weil eine skalare Nebenbedingung keine
> Koordinatenauswahl enthält.

**Zu B5 (was die Eindeutigkeit trägt).** Ohne Eindeutigkeit ist „arith(L)^nor_{y′_j}" kein Objekt. Die
Höhe von Def 8.2.1 setzt sie ausdrücklich voraus („work with the normalization coordinate λ_y of y
(section 5.3)", II½:2947–2952), und Lemma 8.2.3 begründet die Wohldefiniertheit der Höhe **mit** der
Normierung (II½:2985–2986). Eindeutigkeit ist also nicht Kosmetik, sondern Existenzbedingung des
Höhenbegriffs.

**Nebenbefund (nicht hier zu lösen).** Das Korollar spricht von „arith(L)^nor_{y′_j}" — Arithmeticoide
von **L** —, während die y′_j Punkte über **L′** sind (III:1746, III:1749–1751). Das ist die in
R6-2 § 3.1 als **D-4** registrierte Grundkörperlücke; sie berührt, über welchem Stellenraum (∗∗)
überhaupt gestellt wird, blockiert die folgende Analyse aber nicht (alle Argumente laufen in beiden
Lesarten von D-4).

> **NACHTRAG [P 2026-09-05] — IRREFÜHREND**
> Die Normalform kombiniert Stellen von L′ mit Tests nur auf L*. K5 erzwingt konstante Einzelgewichte nur im passenden Same-field-Vertrag; über zerfallenden Stellen können nichtkonstante Gewichte auf L* unsichtbar bleiben. D4 ist vor dieser Anwendung ausdrücklich aufzulösen.
> Beleg: [P05-Detailreview §6.1](../../../.RH/ROUTENINVENTUR_P05_DETAILREVIEW_2026-09-05.md).


### 1.5 Zwei Hebel, eine Lücke — Verhältnis zu R6-2 § 4

Der Text sagt an keiner Stelle vollständig, **was λ ist**. Daraus folgen **zwei voneinander unabhängige**
offene Fragen. Beide sind Ausprägungen derselben D-Lücke, sie entscheiden aber Verschiedenes, und sie
dürfen nicht in eine Alternative zusammengezogen werden:

- **Hebel (A) — Bestimmtheit.** Ist λ_y durch y festgelegt (5.3.3), oder ist es ein nur durch die
  Produktformel eingeschränkter Multiplikator? **Entscheidet, ob Cor 4.2.2.4 überhaupt Gehalt hat** (die
  Einfrier-Lesart braucht, dass λ *nicht* bestimmt ist) und ob der Skalar c fixiert ist. **Das ist der
  Hebel dieser Note.**
- **Hebel (B) — Platzierung.** Steht λ als Koeffizient im Funktional deg_y (II½-Fassung 5.10.1(4),
  II½:2212–2219), oder ist es in das Symbol |·|_{K_v} absorbiert (III-Fassung: λ-freie Formeln
  III:1760/1772/1781 unter der Konvention III:858–860)? **Entscheidet über Wahrheit oder Falschheit von
  Thm 4.6.1(6):** unter dem III-Wortlaut ist deg_{y_j}(z) = Σ_v z_v und H_{y_j} für jedes z dieselbe
  Hyperebene, die Abbildung also konstant. Das ist P2 N-1 / D-1 und die Voraussetzung V1 von R6-2.

**Konsistenz mit R6-2 § 4, präzise:** Die dort ausgesprochene Asymmetrie („unter II½-Lesart beweisbar,
unter III-Wortlaut **falsch**") ruht auf Hebel **(B)**. Die hier untersuchte Asymmetrie ruht auf Hebel
**(A)**. Es ist dieselbe Wurzel — der Text definiert λ nicht abschließend —, aber **nicht dieselbe
Alternative**; diese Note behauptet das auch nicht.

Für Hebel (A) sind drei Stellungen zu unterscheiden, nicht zwei:

| | **A-N** — λ durch y bestimmt (5.3.3); Zweig (a) | **A-F ohne Einfrieren** — λ nur PF-gebunden; Zweig (b) | **A-F mit Einfrieren an S** |
|---|---|---|---|
| Grundlage | (5.3.3)/(5.3.5) + K1 | III:858–863 wörtlich (`^nor` = PF-Bedingung) | wie A-F, plus ungenannte Konvention „an S bleibt λ_{1,w}" |
| λ der j-ten Komponente | λ_{j,w} = λ_{1,w}/j² an S, λ_{j,v} = λ_{1,v} sonst | λ_j = c·λ^{(5.3.3)}(y_j) mit freiem c > 0 (K5) | μ_j ≡ j², d. h. λ_{y_j} = j²·λ_{y_1} |
| Produktformel für j ≥ 2 | gilt **automatisch** | für jedes c erfüllt | erfüllt |
| **Cor 4.2.2.4** | **leer**, Verortung falsch (Änderung sitzt an S) | bzgl. Verortung leer; zusätzlich c unbestimmt | **nicht leer** — aber die erzwungene Änderung ist **uniform** über V − S |
| **H_y** | y-abhängig | y-abhängig (c fällt nach Lemma 5 heraus) | H_{y_j} = H_{y_1} über j; z ↦ H_{y_1} bleibt y-abhängig |
| **Thm 4.6.1(6)** | **wahr** (R6-2 Satz R-4′) | **wahr** | **wahr** — was stirbt, ist die j²-Struktur (III:1841–1843), nicht die Nicht-Konstanz |
| Höhe | auf P^n(L) = klassische Höhe (D-1) | h_y = c·h_klassisch, c unbestimmt | h_{y_j} = j²·h_klassisch — stellenblind |
| Greift | **S3.2(a)** | **S3.1** | **S3.2(b)** |

> **NACHTRAG [P 2026-09-05] — WIDERLEGT**
> Die Freeze-Spalte verwechselt effektive Multiplikatoren mit Renormierungsexponenten: a_j=λ_1 auf S und a_j=j²λ_1 außerhalb, also a_j=j²λ_can,j, nicht j²λ_1. Für nichtleeres echtes S und j≥2 gilt in festen V1-Koordinaten H_freeze,j=H_can,j≠H_1; die gültige Höhenrelation auf L-Punkten bleibt davon getrennt.
> Beleg: [P05-Detailreview §6.2](../../../.RH/ROUTENINVENTUR_P05_DETAILREVIEW_2026-09-05.md).


**Was die Tabelle zeigt:** Keine Stellung von Hebel (A) lässt Cor 4.2.2.4 als **stellenselektive** Aussage
überleben. In A-N ist nichts zu erzwingen; in A-F ohne Einfrieren fehlt die Skala; in A-F mit Einfrieren
wird zwar an V − S geändert — B3 ist dort also wörtlich erfüllt —, aber **uniform**, und damit gerade
nicht so, wie § 8 und IV § 1.5 die Renormierung gebrauchen. Die verbleibende Möglichkeit wäre die
stellenselektive Regel des Trilemma-Zweigs (c); sie wird von K5 gesperrt (§ 3). Das ist R6-4.

*Anmerkung zu Thm 4.6.1(6):* Dass die Nicht-Konstanz in allen drei A-Stellungen wahr bleibt, ist kein
Widerspruch zu R6-2 § 4 — dort wird sie unter Hebel **(B)** falsch, nicht unter (A).

---

## 2. Kandidatenkatalog für IL-2

Vorbemerkung zur Endlichkeit von S: Die Menge der Stellen schlechter Reduktion einer elliptischen Kurve
über einem Zahlkörper ist endlich (klassisch; in R6-2 als **IL-K2** registriert, Referenz Silverman
GTM 106, Kap. VII Prop. 5.4(a) — **[S]**, dort ausdrücklich als ungeprüft markiert). Für alles Folgende
wird nur gebraucht, dass S ≠ V und S endlich ist.

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> Für den nichttrivialen Freeze-Schluss werden zusätzlich S ungleich leer und j≥2 benötigt. Endlichkeit und Echtheit allein reichen nicht; die Nichtleerheit der tatsächlichen Initialdaten ist am Primärvertrag zu belegen.
> Beleg: [P05-Detailreview §6.2](../../../.RH/ROUTENINVENTUR_P05_DETAILREVIEW_2026-09-05.md).


### K1 — Eindeutigkeit des Exponenten zwischen äquivalenten Beträgen

**Aussage.** Seien |·|₁, |·|₂ Beträge auf einem Körper K, |·|₁ nichttrivial. Dann sind äquivalent:
(a) beide erzeugen dieselbe Topologie; (b) |α|₁ < 1 ⟹ |α|₂ < 1; (c) |·|₂ = |·|₁^a für ein a > 0.
Der Exponent a ist **eindeutig** — der Beweis konstruiert ihn als a = log|y|₂ / log|y|₁ für ein y mit
|y|₁ > 1, und jedes solche y liefert denselben Wert.

**Referenz.** Milne, *Algebraic Number Theory*, Version 3.08 (19. Juli 2020), **Proposition 7.8, S. 108**
— **[V]**, Volltext eingesehen (`jmilne.org/math/CourseNotes/ANT.pdf`, abgerufen 2026-08-13; Milnes
Nummerierung ist versionsabhängig, deshalb Version und Seite mitzitieren). Derselbe Satz steht in
Neukirch, *Algebraische Zahlentheorie*, Kap. II § 3, und Bourbaki, *Commutative Algebra* VI — **[S]**,
Nummern dort **nicht** verifiziert.

**Trägt:** die **Wohldefiniertheit von λ_v** in (5.3.3). Weil |·|_v (AW-Standard) und |·|_{K_{y_v}}
äquivalent und nichttrivial sind, gibt es genau ein λ_v > 0 mit (5.3.3). Das ist der Satz hinter der
Formulierung „**the** normalization coordinate" (II½:1871) und hinter P1 Befund 2.1 („keine Restfreiheit").

**Trägt NICHT:** weder Existenz noch Eindeutigkeit einer *Renormierung* im Sinne von B4/B5 — er sagt
nichts über (∗∗).

**SPERRT (das Informative an diesem Eintrag):** K1 ist der Satz, der die von 4.2.2.4 **vorausgesetzte
Wahlfreiheit ausschließt**. Der Ausdruck „(re)normalization … must be introduced" setzt voraus, dass es
an einer Stelle w noch etwas zu wählen gibt. Ist |·|_w der AW-Standard und |·|_{K_{y_w}} durch y
gegeben, so ist der Exponent durch K1 festgelegt — es gibt nichts einzuführen. Damit ist **D-3 aus
Teil 5 keine bloße Textspannung mehr, sondern ein Satz gegen die Voraussetzung**: Stellung A-N ist
nicht eine mögliche Lesart neben anderen, sondern diejenige, die (5.3.3) beim Wort nimmt.

### K2 — Ostrowski (Klassifikation der Beträge von Q) und die Stellenliste eines Zahlkörpers

**Aussage.** Jeder nichttriviale Betrag auf Q ist äquivalent zu |·|_∞ oder zu genau einem |·|_p. Für
einen Zahlkörper K gibt es genau eine Stelle je Primideal, je reeller Einbettung und je Paar konjugierter
komplexer Einbettungen.

**Referenz.** Milne, ANT v3.08, **Theorem 7.12 (Ostrowski), S. 110** und **Theorem 7.14, S. 111** —
**[V]**. Original: A. Ostrowski, „Über einige Lösungen der Funktionalgleichung φ(x)·φ(y) = φ(xy)",
*Acta Mathematica* 41 (1916), 271–284, DOI 10.1007/BF02422947 — **[M]** (Metadaten geprüft, Volltext
nicht eingesehen).

**Trägt:** die **Abgeschlossenheit des Stellenraums**, über den (∗∗) läuft. Ohne sie wäre nicht
ausgeschlossen, dass „an anderen Stellen kompensiert" wird, die in V_L gar nicht vorkommen — der
Kompensationsdiskurs von § 8.5 (II½:3166–3172) und von 4.2.2.4 setzt diese Abgeschlossenheit
stillschweigend voraus. Zusammen mit Milne **Theorem 7.13 (Product Formula), S. 111** **[V]** ist das
genau der Rahmen, in dem Teil 4 die L = Q-Rechnung führt (P1_FNEU1 § 3.2).

**Trägt NICHT:** Existenz oder Eindeutigkeit der Renormierung. Ostrowski klassifiziert Stellen, er sagt
nichts über zulässige Exponentenvektoren.

### K3 — Artin–Whaples-Approximationssatz

**Aussage.** Sind |·|₁,…,|·|_n paarweise inäquivalente nichttriviale Beträge auf K, a₁,…,a_n ∈ K und
ε > 0, so gibt es x ∈ K mit |x − a_i|_i < ε für alle i.

**Referenz.** E. Artin & G. Whaples, „Axiomatic characterization of fields by the product formula for
valuations", *Bull. Amer. Math. Soc.* **51** (1945), 469–492 — **[M]** (Metadaten über Project Euclid
verifiziert; Volltext **nicht** zugänglich: AMS-PDF liefert HTTP 403, Project Euclid Volltext hinter
Zugangsschranke → **Satznummer nicht verifiziert, nicht zitierfähig**). Milne führt die schwache
Variante als „the weak approximation theorem", Kap. 7, S. 113 — **[S]** (Abschnittstitel im
Inhaltsverzeichnis gesehen, Satz nicht eingesehen).

**Trägt NICHT — mit Begründung.** Der Approximationssatz liefert die **Unabhängigkeit endlich vieler
Stellen**: die Diagonale von K liegt dicht in ∏_{i≤n} K_i. Die Bedingung (∗∗) läuft dagegen über
**alle** Stellen und wird nur an Elementen von L\* ausgewertet. Das Bild von L\* unter
x ↦ (log|x|^{std}_v)_v ist **nicht dicht** in ⊕_v R, sondern die Gruppe der Hauptdivisoren, ergänzt um
das Einheitengitter — und genau diese **Diskretheit** erzeugt die Starrheit. Approximation sagt über
diskrete Untergruppen nichts. Wer IL-2 mit dem Approximationssatz schließen wollte, verwechselte lokale
Unabhängigkeit mit globaler Bestimmtheit.

*Zur Produktformel-Charakterisierung von Artin–Whaples:* Sie ist die Aussage, dass ein Körper mit einem
Produktformel-System von Beträgen ein Zahl- oder Funktionenkörper ist. Auch sie trägt B4/B5 nicht: sie
charakterisiert den Körper, nicht die Multiplikatoren. Ob AW 1945 zusätzlich eine Eindeutigkeitsaussage
über die Multiplikatoren enthält, war **nicht feststellbar** (s. § 6 E4) — deshalb wird K5 unten
**nicht** als AW-Zitat geführt.

### K4 — Eindeutigkeit der Betragsfortsetzung über vollständigen Körpern

**Aussage.** Ist K vollständig bezüglich |·|_K und L/K endlich separabel vom Grad n, so setzt sich |·|_K
**eindeutig** fort, mit |β|_L = |Nm_{L/K}β|_K^{1/n}; und die Fortsetzung auf eine beliebige, auch
unendliche, separable algebraische Erweiterung Ω ist ebenfalls eindeutig.

**Referenz.** Milne, ANT v3.08, **Theorem 7.38, S. 123** und **Corollary 7.40, S. 124** — **[V]**.
**Remark 7.39, S. 124** hält fest, dass Diskretheit und Nicht-Archimedizität für 7.38 entbehrlich sind
(Beweis in Kap. 8). (In R6-2 als **IL-K1** mit Bosch–Güntzer–Remmert/Neukirch-Nummern registriert; jene
Nummern bleiben **[S]**, diese hier sind **[V]** und ersetzen sie als zitierfähiger Beleg.)

> **Anwendungsgrenze, ausdrücklich.** Die unten gezogene Folgerung wird **nur an nicht-archimedischen
> Stellen** geführt. Grund: für λ > 1 ist `|·|^λ` an einer archimedischen Stelle **kein Betrag mehr**
> (Dreiecksungleichung), sodass „die eindeutige Fortsetzung von |·|^{λ_v}" dort nicht ohne Weiteres
> formulierbar ist. Die Einschränkung kostet nichts: die von Joshi angerufene Variation
> (Rem 2.7.1, y ↦ |p|_{K_y}) lebt vollständig an den nicht-archimedischen Stellen, und II½ setzt
> „no real embeddings" voraus, sodass die archimedischen Komplettierungen C sind.

**Trägt:** (i) den in R6-2 Lemma 2 gebrauchten Schritt (jede Einbettung E′_w ↪ K ist isometrisch);
(ii) **neu hier** die Schärfung von D-1 auf P^n(L̄) an den nicht-archimedischen Stellen — § 3.2.

**Trägt NICHT:** Existenz oder Eindeutigkeit der Renormierung; K4 ist ein lokaler Satz, (∗∗) ist global.

### K5 — Starrheit des Produktformel-Multiplikators (= R-3 aus Teil 5)

**Aussage.** Sind (μ_v)_{v∈V_L} reelle Zahlen mit `Σ_{v∈V_L} μ_v · log|x|^{std}_v = 0` für **alle**
x ∈ L\*, so sind alle μ_v gleich.

**Beweis.** Vollständig in P2 § 2(b) (Rekonstruktion R-3): für Einheiten x ∈ O_L\* verschwinden alle
endlichen Terme, und nach dem Dirichletschen Einheitensatz spannen die (log|x|_v)_{v arch} die
Spurnull-Hyperebene auf, also ist (μ_v)_{v arch} konstant = c; für endliches v mit Klassenzahl h und
Erzeuger π von p_v^h liefert Einsetzen −μ_v·h·log N(p_v) + c·h·log N(p_v) = 0, also μ_v = c. ∎

**Referenz.** **Keine verifizierte Publikationsstelle gefunden.** Suchweg in § 6 E4 dokumentiert.
Zutaten, jeweils klassisch: Dirichletscher Einheitensatz (Milne, ANT v3.08, Kap. 5 „The Unit Theorem",
Statement S. 85 — **[S]**, Inhaltsverzeichnis eingesehen, Satznummer nicht) und Endlichkeit der
Klassenzahl (ebd., Kap. 4, S. 68/79 — **[S]**, ebenso).

**Trägt:** die **Eindeutigkeit** (B5) — und zwar exakt bis auf einen globalen positiven Skalar. In der
Einfrier-Lesart trägt K5 zusätzlich die **Existenz** (B4), aber nur, wenn V_L die archimedischen Stellen
umfasst (dazu K6).

**Trägt B3 nur in entwerteter Form.** In der Einfrier-Stellung A-F erzwingt K5 μ ≡ j², also **findet**
außerhalb S tatsächlich eine Änderung statt — B3 ist dort wörtlich erfüllt. Sie ist aber **uniform**:
K5 sagt „alle Multiplikatoren gleich", die maximal unselektive Aussage, die es gibt. B3 ist damit nicht
*falsch*, sondern **gehaltlos** gegenüber dem, wofür die Renormierung in § 8 und IV § 1.5 gebraucht wird.
In A-N und in A-F ohne Einfrieren wird an V − S gar nichts erzwungen.

**Passung zu IL-2:** Dies **ist** IL-2. Der in P2 als „benötigt, nirgends referenziert" typisierte
Import ist genau K5. Er ist benennbar, elementar beweisbar und mit zwei klassischen Zutaten belegt —
**die Zitierlücke ist damit schließbar**, aber als eigener Satz, nicht als Fremdzitat.

### K6 — Nichtexistenz positiver Lösungen über nur nicht-archimedischen Stellen (neu)

**Aussage.** Sei V^non_L die Menge der endlichen Stellen von L. Gilt
`Σ_{w∈V^non_L} μ_w · log|x|^{std}_w = 0` für alle x ∈ L\*, so ist μ ≡ 0.

**Beweis (elementar, eigen).** Sei v ∈ V^non_L, h die Klassenzahl von L und π ein Erzeuger des
Hauptideals p_v^h. Dann ist log|π|^{std}_w = 0 für alle endlichen w ≠ v und
log|π|^{std}_v = −h·log N(p_v) ≠ 0. Einsetzen liefert μ_v·(−h·log N(p_v)) = 0, also μ_v = 0. Da v
beliebig war, folgt μ ≡ 0. ∎ (Benutzt: **nur** die Endlichkeit der Klassenzahl.)

**Trägt:** die **Auflösung von D-2**. Nimmt man III § 3.2(5) wörtlich — „Let V_L (resp. V_{L_mod}) be
the sets of equivalence classes of **non-archimedean** valuations of L" (III:1237–1238) — so hat (2.1.1)
mit positiven Exponenten **keine Lösung**, und zwar **für jedes j, auch für j = 1**. Damit wäre die
stehende Konvention III:858–860 („all arithmeticoids arith(L)_y are normalized") für keinen einzigen
Arithmeticoid erfüllbar. Die Lesart ist also nicht bloß ungünstig, sondern **intern unmöglich**.

**Korroborierend — textlich, aber nicht beweiskräftig.** III § 3.4 definiert „V^arc_L = V ∩ V^arc_L"
(III:1307–1308) und ebenso V^arc = V ∩ V^arc_{L′} (III:1293–1294); II½:1690–1691 sagt ausdrücklich
„tilting makes sense for every v ∈ V_L i.e. for every valuation of L", II½:813 spricht von „the
archimedean primes". Das passt zur Auflösung, **trägt sie aber nicht allein**: „V^arc_L" lässt sich auch
als „die archimedischen Stellen von L, geschnitten mit V" lesen, gebildet aus der vollen Stellenmenge,
ohne dass V_L selbst archimedische Stellen enthalten müsste. **Das Gewicht trägt K6**, das nur die
Endlichkeit der Klassenzahl benutzt.

**Folge:** III § 3.2(5) ist eine lokale Notationsungenauigkeit, kein konkurrierender Zweig. **Operativ
gilt: V_L umfasst alle Stellen** — die Lage aus P2 T16-4 ist damit **Zweig A**, und der dort offene
Zweig „Existenz nicht gegeben" entfällt. → NACHTRAG-Anmeldung, § 6 E7.

### 2.1 Trägt/Trägt-nicht/Sperrt-Matrix

| Kandidat | Verifikation | B2 Notwendigkeit | **B3 Verortung** | B4 Existenz | **B5 Eindeutigkeit** | Nebenwirkung |
|---|---|---|---|---|---|---|
| **K1** Exponenten-Eindeutigkeit | **[V]** Milne 7.8 | — | — | — | trägt λ_v *gegeben y* | **SPERRT** die vorausgesetzte Wahlfreiheit (D-3) |
| **K2** Ostrowski / Stellenliste | **[V]** Milne 7.12/7.13/7.14 · **[M]** Ostrowski 1916 | — | — | Rahmenbedingung | — | schließt „Kompensation außerhalb V_L" aus |
| **K3** AW-Approximation | **[M]** AW 1945 (Nummer **unverifiziert**) | — | — | **trägt nicht** (lokal ≠ global, s. o.) | **trägt nicht** | — |
| **K4** Fortsetzungs-Eindeutigkeit | **[V]** Milne 7.38 + Cor 7.40 + Rem 7.39 | — | — | — | — | schärft D-1 auf P^n(L̄) (§ 3.2) |
| **K5** Multiplikator-Starrheit (= IL-2) | **[S]** Zutaten; Beweis eigen (R-3) | — | **nur uniform**, nicht selektiv | trägt (nur mit arch. Stellen) | **trägt — bis auf globalen Skalar** | entwertet die j²-Struktur (§ 3.2b) |
| **K6** keine Lösung ohne arch. Stellen | Beweis eigen | — | — | **entscheidet D-2** | — | schließt P2-Zweig B aus |

**Lesart der Matrix in einem Satz:** Kein Kandidat trägt B3 als **selektive** Aussage — der einzige, der
sie überhaupt erfüllt (K5 unter Einfrieren), erfüllt sie uniform und entwertet damit genau das, wofür sie
gebraucht wird; und der stärkste verifizierte Satz des Katalogs (K1) arbeitet gegen die Voraussetzung der
Behauptung.

---

## 3. Scheiterprüfung

### 3.1 S3.1 — „Existenz beweisbar, Eindeutigkeit NICHT (freier Parameter bleibt)"

**Verdikt: TRITT EIN — in Stellung A-F, solange keine Skalen-Konvention ergänzt wird.**

**Rechnung.** Nach K5 ist die Lösungsmenge von (∗∗) genau `{ μ ≡ c : c ∈ R }`; mit der Positivitäts-
forderung aus (5.3.5) bleibt `{ μ ≡ c : c > 0 }`. Also:

- **Existenz:** ✓ — c = 1 ist die Artin–Whaples-Standardlösung.
- **Eindeutigkeit:** ✗ — **Parameterraum R_{>0}, eindimensional.**

**Was c fixieren würde, und dass es fehlt.** Eine Skalenfestlegung („welche Bewertung bleibt beim
Übergang von y′₁ zu y′_j eingefroren?") wurde gesucht und nicht gefunden: P2 E4(ii) hat 4.2.2.4,
4.2.2.1, Rem 4.2.3.2 und II½ § 5.3 abgesucht; ich habe zusätzlich III § 2.1 (III:847–876) und
III § 3.2/§ 3.4 (III:1236–1316) gelesen — auch dort keine.

**Schärfung (Eigenbeitrag).** Der freie Parameter ist **im projektiven Objekt unsichtbar und im
Höhenobjekt sichtbar**:

- **H_y ist skaleninvariant.** `H_y = {z ∈ ⊕_v R : Σ_v λ_v z_v = 0}` ändert sich nicht, wenn λ mit c > 0
  multipliziert wird — das ist genau R6-2 Lemma 5 („gleiche Kerne nichttrivialer Linearformen ⟺
  Proportionalität"). c fällt heraus.
- **h_y skaliert linear.** `h_{arith(L)^nor_y}(P) = Σ_v max_j log|x_j|^{λ_v}_{K_{y_v}}` (Def 8.2.1,
  II½:2956–2962) geht unter λ ↦ c·λ über in c·h. Die Höhe ist also **ohne Zusatzregel nicht
  wohldefiniert**.

Damit trifft die Unbestimmtheit **genau die diophantische Nutzlast** — § 8 (Höhen, stabilisierte Höhen,
Thm 8.7.1) und IV § 1.5 (abc-Heuristik) — und **nicht** die Periodenabbildung. „Eindeutig bis auf
Skalar" ist für eine Hyperebene harmlos und für eine Höhe fatal. Das präzisiert die knappe Bemerkung
„zudem c unbestimmt, h_y also nicht wohldefiniert" in P1_FNEU1 § 5.2, Zweig (b).

**Abgrenzung.** Ergänzt man die (nirgends stehende) Einfrier-Konvention μ_{j,w} = j² an w ∈ S, so wird
c = j² fixiert und S3.1 tritt **nicht** ein — dafür tritt dann S3.2 in der Form 3.2(b) ein. Es gibt keine
Wahl, die beide Kriterien vermeidet.

### 3.2 S3.2 — „Starrheit erzwingt λ_v-Werte, die dem Gebrauch in § 8 widersprechen (h_y würde y-unabhängig)"

**Verdikt: TRITT EIN — in beiden Stellungen von Hebel (A), auf verschiedenen Wegen. Zweig (a) bestätigt
sich.**

#### (a) Stellung A-N: h ist auf P^n(L) exakt die klassische Höhe

Nach (5.3.3) gilt `|x|^{λ_v}_{K_{y_v}} = |x|^{std}_v` für alle x ∈ L_v. Einsetzen in Def 8.2.1 liefert
für P = (x₀,…,x_n) ∈ P^n(L)

  `h_{arith(L)^nor_y}(P) = Σ_v max_j log|x_j|^{std}_v = h_klassisch(P)` — **für jedes y**.

Das ist **D-1 aus Teil 5** (P1_FNEU1 § 3.1), hier nicht neu und nur zur Vollständigkeit wiederholt.

**Zwei Schärfungen, die neu sind:**

**(i) Auch auf P^n(L̄) ist die Restabhängigkeit an den nicht-archimedischen Stellen nur diskret — über
K4.** Ein Arithmeticoid gibt an jeder Stelle ein Untilt: „Giving an arithmeticoid arith(L)_y means that
for each v ∈ V_L one is given an untilt (L̄_v ↪ K_v, K_v^♭ ≃ L̄_v^♭)" (Def 5.1.1, II½:1693–1706);
Lemma 5.1.3 liefert daraus eine Einbettung ι_v : L̄ ↪ K_v (II½:1732–1745, mit ι_L̄ : L̄ → arith(L),
II½:1751–1753). Sei **v nicht-archimedisch** (Anwendungsgrenze von K4, § 2). Dann ist
`|·|^{λ_v}_{K_v}` ein nicht-archimedischer Betrag, und seine Einschränkung auf L̄_v ist nach
**K4** (Milne Cor 7.40) **die eindeutige** Fortsetzung von `|·|^{std}_v`. Folglich hängt
`|ι_v(z)|^{λ_v}_{K_v}` **nur von der Einbettung ι_v** ab — nicht vom Untilt-Parameter |p|_{K_{y_v}}.
Zwei Einbettungen über demselben v unterscheiden sich um Gal(L̄/L)-Konjugation, und für ein festes
algebraisches z gibt es je Stelle nur endlich viele Fortsetzungen; zudem trägt nur eine endliche
Stellenmenge bei.

**Ergebnis:** Der gesamte **nicht-archimedische** Beitrag zu h_{arith(L)^nor_y}(P) durchläuft, wenn y
variiert, eine **endliche** Wertemenge; auf P^n(L) ist er konstant. Die archimedischen Beiträge sind hier
**nicht** untersucht. Das genügt für den Befund, um den es geht: Die Restabhängigkeit ist an genau den
Stellen diskret, an denen der Mechanismus von IV § 1.5(6) („shaves off powers of p") angesiedelt ist —
ein diskretes Datum kann kein Abschleifen von p-Potenzen erzeugen.

*Konditional angemerkt:* Der Schritt setzt voraus, dass die Einbettung L̄ ↪ K_v Teil des Datums y_v ist.
Def 5.1.1 + Lemma 5.1.3 belegen das für II½; III Def 2.1.2 (III:882–889) gibt an derselben Stelle nur
einen geometrischen Basispunkt M(K_{y_v}) → X^an_{L_v} an. Sollte III davon abweichen, bleibt die
Aussage in der Form bestehen: **die Restabhängigkeit ist diskret und kann den in IV § 1.5(6) gebrauchten
Mechanismus des „Abschleifens von p-Potenzen" nicht erzeugen.**

> **NACHTRAG [P 2026-09-05] — WIDERLEGT**
> Endliche oder diskrete lokale Werte schließen eine Verringerung eines p-Exponenten nicht aus. Für ungerades p und e∈Z_{≥1} haben die beiden p-adischen Wurzeln von X²−X+p^e Bewertungen 0 und e; dies widerlegt die abstrakte Diskretheitsfolgerung, ist aber kein behaupteter Joshi-Mechanismus.
> Beleg: [P05-Detailreview §6.3](../../../.RH/ROUTENINVENTUR_P05_DETAILREVIEW_2026-09-05.md).


**(ii) Der Beweis von Prop 8.3.1 ist unter A-N ein Fehlschluss — nicht nur die Aussage falsch.** Der
Beweis lautet vollständig (II½:2998–3005):

> „As remarked in Remark 2.7.1, y ↦ |p|_{K_y} is a non-constant function on Y_{L̄_v,L_v}. This means that
> the function h_{arith(L)} : P^n(L̄) → R depends on the choice of the arithmeticoid arith(L) in a
> non-trivial way."

Die Prämisse ist die Variation von `|p|_{K_y}` — genau die Größe, die (5.3.3) durch λ_v wieder
herausdividiert; und Def 8.2.1 verlangt ausdrücklich, **mit** λ zu rechnen („work with arith(L)^nor_y
… work with the normalization coordinate λ_y", II½:2947–2952). Der Schluss von der Variation der
**un-normierten** Größe auf die Variation der **normierten** Funktion ist damit nicht gültig. Dasselbe
gilt für § 8.5: dort wird aus der Frobenius-bedingten Änderung an p_i über „changes … must be compensated
by changes at other primes" (II½:3166–3172) auf `H_{arith(L)} ≠ H_{n·arith(L)}` und auf
`h_{n·arith(y₀)} ≤ h_{arith(y₀)}`, „strict in general" (II½:3179–3185), geschlossen — unter A-N ist die
Kompensation lokal und automatisch (P1_FNEU1 § 3.4), die Ungleichung auf L-Punkten also eine Gleichheit.

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> Die Primärquelle II½ §8.5 hat an dieser Stelle ≥ statt ≤; der P06-Abgleich von HTML und PDF v12 korrigiert die gleichlautende P1-Wiedergabe mit. Die bereits in P05 markierte Grenze zwischen L- und L̄-Punkten bleibt unverändert.
> Beleg: [P06-Detailreview §5](<../../../.RH/ROUTENINVENTUR_P06_DETAILREVIEW_2026-09-05.md>).


> **NACHTRAG [P 2026-09-05] — IRREFÜHREND**
> Die Kritik am Übergang von unnormierter Betragsvariation zu normierter Höhenvariation ist begründet. Daraus und aus Konstanz auf L-Punkten folgt nicht schon die Widerlegung der Aussage von Prop. 8.3.1 auf ganz P^n(L̄).
> Beleg: [P05-Detailreview §6.3](../../../.RH/ROUTENINVENTUR_P05_DETAILREVIEW_2026-09-05.md).


#### (b) Stellung A-F mit Einfrieren: die Höhe wird stellenblind

Nach K5 (mit K6 für die Reichweite) folgt μ_j ≡ j², also für x ∈ L\*
`|x|^{λ_{j,v}}_{K_{y_{j,v}}} = (|x|^{std}_v)^{j²}` und damit `h_{y_j} = j² · h_klassisch`.

Das ist nicht wörtlich „y-unabhängig" — der Faktor hängt von j ab —, aber es ist **stellenblind**, und
genau die Stellenselektivität ist das, was der Gebrauch verlangt. Der Konflikt, zeilengenau (Fundstellen
nach P1_FNEU1 § 4, ATS-IV-Extrakt selbst nicht geöffnet):

- IV Z. 573–580: die L\*-Wirkung „raises the absolute |x|_v of x ∈ L\*, **but only at the primes v in the
  support of z**" — ausdrücklich stellenselektiv.
- IV Z. 608–616: iteriertes φ „**shaves off powers of p** from the exponent of p in |a·b·c|_v" — ein
  globaler Faktor j² schleift keine p-Potenzen ab, er multipliziert alle Beiträge gleich.
- III:1841–1843 (gleichlautend II½:2285–2287): „the hyperplane H_{y_j} comes equipped with a scaling
  factor of j² **for appropriate coordinate v ∈ V_L**" — „für geeignete Koordinate" ist die Verneinung
  von „global". Zudem ist unter (b) nach R6-2 Lemma 5 **H_{y_j} = H_{y_1}**, die beworbene Struktur also
  gar nicht vorhanden.

> **NACHTRAG [P 2026-09-05] — WIDERLEGT**
> Die Berufung auf R6-2 Lemma 5 ergibt gerade H_freeze,j=H_can,j, nicht H_1, sofern S nichtleer und echt und j≥2 ist. Die behauptete Vernichtung der j²-Hyperebenenstruktur trägt dieses S3.2-Unterargument nicht.
> Beleg: [P05-Detailreview §6.2](../../../.RH/ROUTENINVENTUR_P05_DETAILREVIEW_2026-09-05.md).


**Zusammenfassung S3.2.** In A-N verliert der § 8-Apparat seinen Gegenstand, weil die Höhe auf L-Punkten
die klassische ist und der Beweis von Prop 8.3.1 nicht trägt. In A-F mit Einfrieren verliert er ihn, weil
die erzwungene Lösung stellenblind ist. **Zweig (a) des Trilemmas bestätigt sich**, und die Alternative
A-F führt über einen anderen Weg auf dieselbe Entwertung.

---

## 4. Zwischenverdikt

### 4.1 Was IL-2-schließbar ist

**IL-2 ist geschlossen — als eigener Satz, nicht als Fremdzitat.** Der fehlende Import ist **K5**
(Starrheit des Produktformel-Multiplikators) mit dem Beweis R-3 aus P2 § 2(b) und den beiden klassischen
Zutaten Dirichletscher Einheitensatz und Endlichkeit der Klassenzahl. **Ein Zitat auf Artin–Whaples 1945
trägt IL-2 nicht** — eine Eindeutigkeits-/Starrheitsaussage über die Produktformel-Multiplikatoren war
dort nicht verifizierbar (Volltext nicht zugänglich, § 6 E4). Wer K5 publizieren will, führt ihn als
eigenen Satz mit Import-Ledger; ein AW-Zitat wäre an dieser Stelle unbelegt.

**Ausgang nach P0-Typologie:**

| Gegenstand | Ausgang |
|---|---|
| B5 Eindeutigkeit / Zitierlücke IL-2 | **A** — eigene Schließung (K5 = R-3, Beweis vorhanden, Zutaten verifiziert), *aber nur bis auf globalen Skalar* |
| B4 Existenz | **A** — gegeben, sobald D-2 aufgelöst ist (K6); der Existenz-Ausfallzweig aus P2 T16-4 entfällt |
| **B3 Verortung** | **C** — als **selektive** Aussage von keinem Kandidaten getragen; unter Einfrieren wörtlich erfüllt, aber **uniform** (§ 2 K5, § 1.5). Eine skalare Nebenbedingung kann eine Koordinatenauswahl strukturell nicht liefern (§ 1.4) |
| Rettbarkeit des Korollars als substanzielle Aussage | **C** — der Import, der B5 trägt, erzwingt die Entwertung (§ 3.2) |
| D-2 Reichweite von V_L | **entschieden**: alle Stellen — tragend **K6**; III:1293–1294/1307–1308 nur korroborierend |
| D-3 Wahlfreiheit | **verschärft**: von „Textspannung" zu „Satz gegen die Voraussetzung" (K1) |

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> Same-field-K5 und die zugehörigen klassischen Zutaten bleiben verwendbar; die Anwendung auf die gemischte Normalform sowie die vollständige S3.1-oder-S3.2-Abdeckung sind nach den P05-Befunden nicht abgenommen. Die gezielte heutige Milne-Prüfung ersetzt keinen rückwirkenden historischen Volltext-Verifikationsmarker.
> Beleg: [P05-Detailreview §6](../../../.RH/ROUTENINVENTUR_P05_DETAILREVIEW_2026-09-05.md).


### 4.2 Stärkster und schwächster Kandidat

- **Stärkster: K1** (Milne Prop 7.8, **[V]**). Er ist der einzige verifizierte Satz, der eine der
  Teilbehauptungen unmittelbar entscheidet — und er entscheidet sie **negativ**: er schließt die
  Wahlfreiheit aus, die 4.2.2.4 voraussetzt.
- **Schwächster: K3** (AW-Approximation). Er stand als Kandidat im Auftrag, trägt aber nichts: lokale
  Unabhängigkeit endlich vieler Stellen ist nicht globale Bestimmtheit über einer diskreten Untergruppe.
  Zusätzlich ist er die einzige Position, für die keine Satznummer verifiziert werden konnte.

### 4.3 Was zweigabhängig bleibt (S3.3 / R6-4)

1. **Welche Stellung von Hebel (A) gilt** (A-N, A-F mit oder ohne Einfrieren) — das ist die
   Korrespondenzfrage aus P1_FNEU1 § 7, wörtlich dieselbe Alternative. **Nur durch Joshis Antwort
   entscheidbar** (S3.3). Am Text ist sie es nicht: (5.3.3)/(5.3.5) sagen A-N, III:858–863 zusammen mit
   4.2.2.4 sagen A-F.
   *Getrennt davon* bleibt **Hebel (B)** (λ-Platzierung, § 1.5) offen; er gehört zu D-1/N-1 und
   entscheidet über Thm 4.6.1(6), nicht über S16. Beide Hebel sind eigenständig zu klären.
2. **Ob eine ungenannte Einfrier-/Skalenkonvention existiert**, die c fixiert und B3 begründet. Gesucht
   und nicht gefunden (§ 3.1); eine solche Konvention wäre die einzige textinterne Rettung von B3.
   → S3.3.
3. **Ob eine stellenselektive Regel (Trilemma-Zweig c) mit K5 verträglich ist.** Nach dem hier Gezeigten
   müsste sie mindestens eine der beiden Bindungen aufgeben: entweder die Produktformel als Bindung an
   *arith(L)^nor* oder die AW-Standardbindung (5.3.3). Das ist **R6-4/S4.1** und gehört nicht hierher —
   die Vorarbeit dazu ist: der Zielkorridor ist durch K5 auf `{μ ≡ c}` verengt, eine stellenselektive
   Regel muss also außerhalb dieses Korridors ansetzen.
4. **D-4 (Grundkörperwechsel L ↔ L′)** aus R6-2 § 3.1 — berührt, über welchem Stellenraum (∗∗) gestellt
   wird. Offen, blockiert die hiesigen Argumente nicht.

### 4.4 Lagebeurteilung

S16 bleibt das Zentrum des Programms, aber die Beschreibung präzisiert sich: **Es ist nicht so, dass der
Existenz-/Eindeutigkeitsnachweis fehlt und nachgereicht werden könnte.** Existenz und Eindeutigkeit sind
nach K5/K6 klärbar — und das Ergebnis der Klärung ist, dass das Korollar in A-N leer und falsch verortet
ist, in A-F ohne Einfrieren skalenunbestimmt bleibt und in A-F mit Einfrieren zwar wörtlich zutrifft,
aber nur uniform und damit selbstentwertend. Die verbleibende Substanzfrage
ist nicht „wie beweist man 4.2.2.4?", sondern „gibt es überhaupt eine λ-Auswahlregel, unter der 4.2.2.4
und der § 8-Gebrauch gleichzeitig bestehen?" — und das ist R6-4.

---

## 5. Import-Ledger

**Typologie** (wie Teil 5/6): **G** = im gelesenen Text nicht begründet · **Z** = auf Fremdquelle
gestützt, dort nicht bewiesen oder Passung offen · **D** = Definitions-/Konventionslücke · **N** =
Notations-/Präzisionsbefund · **IL-K** = klassischer publizierter Satz (von mir eingeführt).

### 5.1 Klassische Sätze — mit Verifikationsweg

| ID | Satz | Referenz | Verifikationsweg | Gebraucht für |
|---|---|---|---|---|
| **IL-K5** | Äquivalente Beträge ⇒ eindeutiger positiver Exponent | Milne, *Algebraic Number Theory*, **v3.08 (2020-07-19), Prop. 7.8, S. 108** | **[V]** PDF von `jmilne.org/math/CourseNotes/ANT.pdf` geladen, Seiten 107–111 gelesen, Satz im Wortlaut geprüft (2026-08-13) | K1 — Wohldefiniertheit von λ_v; D-3-Verschärfung |
| **IL-K6** | Ostrowski: vollständige Betragsliste von Q | Milne, ebd., **Thm. 7.12, S. 110**; Original: Ostrowski, *Acta Math.* 41 (1916) 271–284, DOI 10.1007/BF02422947 | **[V]** Milne-Seite gelesen · **[M]** Ostrowski-Metadaten über Wikipedia-Referenzliste, Volltext nicht eingesehen | K2 — Abgeschlossenheit des Stellenraums |
| **IL-K7** | Produktformel für Q; Stellen eines Zahlkörpers | Milne, ebd., **Thm. 7.13 und Thm. 7.14, S. 111** | **[V]** gelesen | K2 — Rahmen der L=Q-Rechnung (P1_FNEU1 § 3.2) |
| **IL-K8** | Eindeutige Fortsetzung eines Betrags über vollständigem Körper, auch auf unendliche algebraische Erweiterungen | Milne, ebd., **Thm. 7.38, S. 123; Cor. 7.40, S. 124; Rem. 7.39, S. 124** | **[V]** Seiten 123–124 gelesen | K4 — Schärfung von D-1 auf P^n(L̄) |
| **IL-K9** | Dirichletscher Einheitensatz | Milne, ebd., Kap. 5 „The Unit Theorem", Statement S. 85 | **[S]** nur Inhaltsverzeichnis eingesehen — **Satznummer nicht verifiziert** | Zutat zu K5 (R-3) |
| **IL-K10** | Endlichkeit der Klassenzahl | Milne, ebd., Kap. 4, S. 68/79 | **[S]** nur Inhaltsverzeichnis eingesehen — **Satznummer nicht verifiziert** | Zutat zu K5 (R-3) und zu K6 |
| **IL-K11** | Artin–Whaples: Produktformel-Charakterisierung + Approximationssatz | Artin & Whaples, *Bull. AMS* **51** (1945) 469–492 | **[M]** Metadaten über Project Euclid verifiziert; AMS-Volltext HTTP 403, Project Euclid hinter Schranke → **keine Satznummer, nicht zitierfähig** | K3 — als **nicht tragend** eingestuft |
| **IL-K2** | Endlich viele Stellen schlechter Reduktion | Silverman, GTM 106, Kap. VII Prop. 5.4(a) — Übernahme aus R6-2 § 5.2 | **[S]** dort selbst als ungeprüft markiert | Endlichkeit von S |

### 5.2 Joshi-interne Anker

| ID | Aussage | Anker | In 4.2.2.4 zitiert? | Typ |
|---|---|---|---|---|
| J1 | Cor 4.2.2.4 Statement + Beweis | III:1600–1614 | — | Gegenstand |
| J2 | (4.2.2.2)/(4.2.2.3) | III:1544–1570 | ja (über 4.2.2.1) | trägt B2 |
| J3 | (2.1.1) + stehende Normierungskonvention | III:858–863 | ja | trägt B2, Reichweite über D-2 |
| J4 | V_L „non-archimedean" | III:1237–1238 | nein | **D-2 — durch K6 als unhaltbar entschieden** |
| J5 | V^arc_L = V ∩ V^arc_L | III:1293–1294, III:1307–1308 | nein | textlicher Gegenbeleg zu J4 |
| J6 | (5.3.3)/(5.3.5) λ pro Stelle, positiv | II½:1855–1876 | nein | trägt K1-Anwendung; **D-3** |
| J7 | Def 8.2.1 Höhe **mit** λ; Lemma 8.2.3 | II½:2947–2986 | nein | S3.1-Schärfung, S3.2 |
| J8 | Prop 8.3.1 + Beweis | II½:2990–3005 | nein | S3.2(a)(ii) — Fehlschluss-Befund |
| J9 | § 8.5 Kompensationsargument, Ungleichung | II½:3166–3185 | nein | S3.2(a)(ii) |
| J10 | Def 5.1.1 Untilt-Datum; Lemma 5.1.3 Einbettung L̄ | II½:1693–1706, 1732–1753 | nein | Voraussetzung der K4-Schärfung |
| J11 | „scaling factor of j² for appropriate coordinate v" | III:1841–1843 | nein | S3.2(b) Konflikt |
| J12 | ITD (14), ℓ∗ ≥ 2 | III:1279, III:1266–1267 | mittelbar | Nichtvakuität |

### 5.3 Lücken-Register dieser Position

| ID | Typ | Aussage | Status |
|---|---|---|---|
| **IL-2** | Z→A | Starrheit des Produktformel-Multiplikators, in 4.2.2.4 nicht referenziert | **geschlossen** als K5 (eigener Satz, Zutaten IL-K9/IL-K10 **[S]**); **nicht** durch AW-Zitat |
| **D-2** | D | Reichweite von V_L | **entschieden**: alle Stellen (K6 tragend, J5 korroborierend) |
| **D-3** | D | „(re)normalization" setzt Wahlfreiheit voraus, die (5.3.3) ausschließt | **verschärft** durch K1 **[V]** |
| **B3** | G | Verortung an V − S als **selektive** Aussage unbegründet | **offen und strukturell**: keine skalare Nebenbedingung liefert eine Koordinatenauswahl; unter Einfrieren nur uniform erfüllt |
| **S3.1-Parameter** | D | globaler Skalar c > 0 unbestimmt; unsichtbar in H_y, linear in h_y | **offen**, Parameterraum R_{>0} |
| **P8.3.1** | N/G | Beweis von Prop 8.3.1 schließt von der un-normierten auf die normierte Größe | **neuer Befund**, gehört sachlich zu Teil 4/5 |
| **D-4** | D | Grundkörper L ↔ L′ | vorbestehend (R6-2), unberührt |

---

## 6. Ehrlichkeitsblock

**E1 — Was ich behaupte und was nicht.** Ich behaupte: (i) der in Teil 5 als IL-2 typisierte Import ist
benennbar, elementar beweisbar und mit klassischen Zutaten belegt; (ii) er trägt die Eindeutigkeit nur
bis auf einen globalen Skalar; (iii) die Verortung B3 wird von keinem klassischen Starrheitsresultat
getragen und kann es strukturell nicht werden; (iv) die nicht-archimedische Lesart von V_L ist intern
unmöglich. Ich behaupte **nicht**, dass Cor 4.2.2.4 falsch ist. Ich behaupte auch nicht, welche
Stellung von Hebel (A) Joshi meint — das ist die offene Korrespondenzfrage. Kein Claim über abc, IUT oder
Mochizuki.

**E2 — Was mein Beitrag ist und was Teil 4/5 gehört.** **Nicht meins:** D-1 (h auf P^n(L)
y-unabhängig) = P1_FNEU1 § 3.1; das Trilemma (a)/(b)/(c) = P1_FNEU1 § 5.2; R-2 (Notwendigkeit) und R-3
(Starrheit) = P2 § 2(b); T16-1…T16-5 und D-3 = P2 § 2; Lemma 5 (Hyperebene bestimmt λ bis auf Skalar)
= R6-2 § 2.5; die Asymmetrie-Diagnose = R6-2 § 4. **Meins in dieser Note:** (1) der Kandidatenkatalog mit
Richtungsangabe (trägt / trägt nicht / **sperrt**) und verifizierten Referenzen; (2) **K6** und damit die
Auflösung von D-2 in beide Richtungen (mathematisch und textlich); (3) die **K4-Schärfung** von D-1 auf
P^n(L̄) und der daraus folgende **Fehlschluss-Befund zum Beweis von Prop 8.3.1**; (4) die
Ein-Hebel-Identifikation (§ 1.5), die R6-2 § 4 und das S16-Trilemma als **eine** Frage ausweist; (5) die
Beobachtung, dass der freie Parameter c genau dort sitzt, wo die diophantische Nutzlast liegt (§ 3.1);
(6) die Feststellung, dass B3 nicht bloß unbelegt, sondern von einer skalaren Nebenbedingung
prinzipiell nicht belegbar ist.

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> §1.5 trennt ausdrücklich zwei Hebel, nicht einen. Auch der Slogan über eine skalare Nebenbedingung ist kein allgemeiner Unmöglichkeitssatz: K5 verwendet eine ganze, durch alle x indizierte Gleichungsfamilie unter einem bestimmten Feldvertrag.
> Beleg: [P05-Detailreview §6.1](../../../.RH/ROUTENINVENTUR_P05_DETAILREVIEW_2026-09-05.md).


**E3 — Lektüre über den Auftrag hinaus, offengelegt.** Der Auftrag nannte P0, P2_SOCKEL, R6-2 § 4, ATS III
§ 4.2 und die Teil-4-Quellen zu § 5.3. Zusätzlich **lesend** geöffnet: `DRAFT__Joshi_ATS_Repair/KONZEPT.md`
und `PROJEKTPLAN.md` (Positionsabgrenzung R6-3 ↔ R6-4), `GAP-SERIE.md`,
`DRAFT__Joshi_ATS_Substance_Verification/BEWEISNOTIZ.md`, `.../P1_FNEU1_VOLLTEXT_2026-08-13.md` § 2–§ 7,
`DRAFT__Global_Normalization_Contract_Lemma/_proof-notes/P1_QUELLENPRUEFUNG_NORMIERUNG_2026-08-12.md`
(nur die Trilemma-Stellen), R6-2 vollständig; aus II½ zusätzlich § 5.1 (1690–1790), § 5.3/§ 5.4
(1838–1937) und § 8.2–§ 8.6 (2940–3199); aus III § 2.1 (838–897) und § 3.1–§ 3.4 (1230–1319).
**Grund:** Ohne P1_FNEU1 wäre die Konsistenzforderung des Auftrags („muss zum Asymmetrie-Befund passen")
nicht prüfbar gewesen, und ohne II½ § 8 wäre S3.2 nicht belegbar, sondern nur behauptbar gewesen. **Web
ausschließlich zur Referenzverifikation**, wie erlaubt: `projecteuclid.org` (AW-1945-Metadaten),
`ams.org` (AW-1945-Volltext — HTTP 403), `en.wikipedia.org/wiki/Ostrowski's_theorem` (Ostrowski-Original-
metadaten), `math.mit.edu` (ergebnislos), `jmilne.org/math/CourseNotes/ANT.pdf` (Volltext, ausgewertet).
**Keine Preprints und keine Forschungsarbeiten ab 2015 herangezogen.** Ausdrücklich offengelegt: Die
Belege IL-K5–IL-K10 nennen **Milne, ANT v3.08 (2020)** — das ist kein Verstoß gegen diese Grenze und
soll auch nicht so gelesen werden: Der **mathematische Inhalt** ist klassisch (Ostrowski 1916,
Artin–Whaples 1945, Dirichlet, Endlichkeit der Klassenzahl); Milne wird **ausschließlich als
verifizierbare Auflage und Fundstellen-Locator** für diese klassischen Sätze benutzt, nie als Quelle
eines Resultats. Wer die Sätze in einem Manuskript zitiert, kann statt Milne jede Standardauflage
angeben — dann aber mit eigener Nummernprüfung.

**E4 — „Gesucht, nicht gefunden."**
(i) *Eine publizierte Eindeutigkeits-/Starrheitsaussage über Produktformel-Multiplikatoren.* Gesucht in
Artin–Whaples 1945 (Volltext nicht zugänglich: AMS-PDF 403, Project Euclid Schranke) und über zwei
gezielte Suchen nach der Aussage „∏|x|_v^{c_v} = 1 ∀x ⇒ c_v konstant". **Nicht gefunden.** Konsequenz:
K5 wird als eigener Satz geführt; niemand sollte ihn als AW-Zitat schreiben, ohne das Original gesehen zu
haben.
(ii) *Eine Skalen-/Einfrierkonvention in ATS III oder II½.* Gesucht in 4.2.2.4, 4.2.2.1, Rem 4.2.3.2,
III § 2.1, III § 3.2/§ 3.4, II½ § 5.3. **Nicht gefunden** (bestätigt P2 E4(ii) mit erweitertem Suchraum).
(iii) *Eine Begründung für die Verortung an V − S.* **Nicht gefunden.**
(iv) *Neukirch-Satznummern* für K1 und K4 zur Absicherung der R6-2-Angaben: die Volltextquelle war zu
groß für den Abruf; die Angaben in R6-2 § 5.2 bleiben **[S]** und sind durch die Milne-Belege **[V]**
ersetzbar, nicht bestätigt.

**E5 — OCR-Vorbehalt, präzise abgegrenzt.** Der II½-Extrakt verliert griechische Buchstaben
flächendeckend (P2 Q1): λ_v erscheint in (5.3.3) als leere Stelle (II½:1859 `(Lv, |-|v) = (Lv, |-|Kvv )`),
in Def 8.2.1 als `|xj |v Kyv` (II½:2960). Ich habe daraus **keine Formel abgetippt**, sondern nur die
Struktur benutzt, die auch ohne den Buchstaben eindeutig ist: (5.3.3) setzt einen pro Stelle
existierenden positiven **Exponenten** an (II½:1857 „there exist, for each v ∈ V_L, real numbers … such
that"; II½:1867 „∈ ∏_{v∈V_L} R_{>0}"), und Def 8.2.1 sagt im Klartext, dass mit λ_y gerechnet wird
(II½:2947–2952). Der III-Extrakt ist unicode-treu (Beleg III:1558 `|−|^{j²}_{K′}`), die III-Zitate sind
unbelastet. Die IV-Zitate in § 3.2(b) stammen **nicht** aus einem von mir geöffneten Extrakt, sondern aus
P1_FNEU1 § 4 — sie sind als Zweitzitat gekennzeichnet und vor einer Publikation am IV-Extrakt zu prüfen.

**E6 — Reichweite und Konfidenz.** Hoch: K1/K2/K4-Referenzen (**[V]**, selbst gelesen), K6 (elementar,
braucht nur die Endlichkeit der Klassenzahl), die Zwei-Hebel-Trennung (§ 1.5), die Aussage „kein Kandidat
trägt B3 als selektive Aussage". Mittel bis
hoch: die K4-Schärfung (hängt an J10, für III nicht unabhängig belegt — als konditional markiert) und der
Fehlschluss-Befund zu Prop 8.3.1 (hängt an der OCR-unabhängigen Lesung von Def 8.2.1, die durch
II½:2947–2952 im Klartext gestützt ist). Mittel: alles, was auf **[S]**-Referenzen ruht (Dirichlet,
Klassenzahl — Aussagen sicher, Fundstellen ungeprüft). Nicht geprüft: Fargues–Fontaine, [Joshi 2023b]
über die in R6-2 zitierten Stellen hinaus, III § 5–§ 12, ATS IV im Volltext.

**E7 — NACHTRAG-Anmeldungen (kann ich nicht selbst setzen).** Nach `.RESEARCH/NACHTRAG-SYSTEM.md` wird
eine überholte Aussage **am Fundort** markiert. Der Auftrag erlaubt genau eine zu schreibende Datei;
die Marken sind hiermit angemeldet (Präzedenz: R6-2 § 6 E9):

| Fundort | Marke | Grund |
|---|---|---|
| P2 § 2, T16-4 „Zweig B … keine Lösung für j ≥ 2, **falls** die archimedischen Stellen die Standardnormierung behalten" (P2:330–340) sowie Verdikt-Zeile T16-4 (P2:363) | **PRÄZISIERT** | Zweig B versagt **für jedes j, auch j = 1** (K6) und ist damit intern unmöglich, nicht bloß ungünstig; die Rolle der archimedischen Stellen ist damit entschieden, nicht offen |
| P2 § 2, D-2-Zeile (P2:365) und § 5 Priorität 2 (P2:584–585) | **ÜBERHOLT** | D-2 ist entschieden: V_L umfasst alle Stellen — mathematisch (K6) und textlich (III:1293–1294, III:1307–1308). Die Klärung „am Volltext von III § 3.1/§ 3.2" ist erfolgt |
| P2 § 4, Ledger-Zeile IL-2 („Starrheit … hier als R-3 rekonstruiert", P2:500) | **PRÄZISIERT** | IL-2 ist **nicht** durch Artin–Whaples zitierbar; Volltextprüfung ergebnislos. K5/R-3 ist als eigener Satz mit den Zutaten Dirichlet + Klassenzahl zu führen |
| P1_FNEU1 § 5.2, Zweig (a) „h_y auf P^n(L) y-unabhängig" (P1_FNEU1:331) und § 3.1 | **PRÄZISIERT** | Auf P^n(L) exakt; auf P^n(L̄) bleibt eine **diskrete** Galois-Abhängigkeit (K4). Zusätzlich: unter (a) ist nicht nur die Aussage von Prop 8.3.1 betroffen, sondern ihr **Beweis** ein Fehlschluss (§ 3.2(a)(ii)) |

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> Die Anmeldung zu P2-Zweig B verwechselt zwei Verträge: P2 hält die archimedischen Gewichte in der vollen Produktformel fest, sodass bei j=1 die Standardlösung möglich ist. K6s Unmöglichkeit für eine ausschließlich endliche Produktformel widerlegt diesen j=1-Fall nicht; K6 selbst bleibt im eigenen Vertrag gültig.
> Beleg: [P06-Detailreview §5](<../../../.RH/ROUTENINVENTUR_P06_DETAILREVIEW_2026-09-05.md>).


**E8 — Was ich nicht getan habe.** Keine Bestandsdatei geändert; die einzige geschriebene Datei ist
diese. Kein Registereintrag in `BEWEISNOTIZ.md`, `CHECKS-REG.md` oder `CHECKS-LOG.txt`, kein `<workspace-lock>`
gesetzt — der Auftrag erlaubt genau eine Datei (Präzedenz P2 E8, R6-2 E8). Keine Preprints und keine
Forschungsarbeiten ab 2015 herangezogen oder zitiert; zur Milne-Auflage als Fundstellen-Locator siehe E3.
Kein Autoritätsargument: weder Joshis Selbsteinschätzung noch die
Mochizuki-Zuschreibung „Mochizuki asserts the content of the next corollary as [Mochizuki, 2021a,
Theorem A(ii)]" (III:1596–1598) geht in ein Verdikt ein — sie ist eine Herkunftsangabe, keine
Beweisgrundlage. Keine unverifizierte Referenz ohne Marker aufgenommen.

---

## § 7 ABNAHME-VERMERK [Fable, 2026-08-13 ~14:45 — Reviewer, append-only]

Abnahme mit Anker-Verifikation: III:1600–1614 (Cor-4.2.2.4-Statement + Zwei-Zeilen-Beweis
„This is clear from … the requirement that the product formula holds") wörtlich PASS;
Milne-ANT-v3.08-Referenzen mit dokumentiertem [V]-Abrufweg. Besonders anzuerkennen:
Artin–Whaples 1945 wurde mangels zugänglichen Volltexts NICHT zitiert, sondern IL-2 als
eigener Satz K5 (R-3-Beweis + verifizierte klassische Zutaten) geschlossen — exakt die
nach dem Fabrikations-Vorfall geforderte Referenzdisziplin. **Verdikt akzeptiert:**
B5/B4 = A (Eindeutigkeit bis auf globalen Skalar; Existenz via K6), **B3 Verortung = C**
(keine klassische Stütze für Selektivität; K1/Milne 7.8 entscheidet die vorausgesetzte
Wahlfreiheit NEGATIV; D-3 verschärft zu „Satz gegen die Voraussetzung"). Dreifach-
Konsistenz mit R6-2-Asymmetrie und Teil-4-Trilemma: Die verbleibende Entscheidung ist
wörtlich die versandte Korrespondenzfrage (A-N vs. A-F). Register-Pflicht: R6-3 bleibt
als Position OFFEN (zweigabhängiger Rest S3.3/R6-4); dieser Lauf schließt nur Stufe 1.

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> Die historische Abnahme bleibt als solche erhalten, wird aber durch die P05-Fehler bei Feldquantor, Freeze und Diskretheitsfolgerung begrenzt. R6-3/R6-4 und die tatsächliche arithmetische Passung bleiben offen; keine Aufhebung von Korrespondenz-, D018/L4- oder Compute-Holds.
> Beleg: [P05-Detailreview §6.3](../../../.RH/ROUTENINVENTUR_P05_DETAILREVIEW_2026-09-05.md).
