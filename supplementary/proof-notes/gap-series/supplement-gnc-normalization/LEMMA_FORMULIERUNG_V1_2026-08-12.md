# Das globale Normierungs-Vertragslemma — Formulierung V1

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21924253` · Version v1.2 DOI: `10.5281/zenodo.23092166`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-08-24): 5 Nachträge, Suche nach `NACHTRAG [`.**
> P1 ist ausgeführt; die „nicht lokal vorliegend"-Passagen sind überholt. Ergebnis:
> `P1_QUELLENPRUEFUNG_NORMIERUNG_2026-08-12.md` (M-1 → N1′ definitorisch, N2 widerlegt,
> N3 gegenstandslos; Vertragslemma löst sich auf L-Ebene auf).

**Status: FORMULIERUNGSARBEIT (Phase 1). Kein Beweis, kein Beweisversuch, kein Claim über
die Richtigkeit oder Unvollständigkeit von Joshis Arbeit.**

Dieses Dokument tut genau dreierlei: es definiert die beteiligten Objekte in ATS-IV-Notation
mit Fundstellen, es formuliert die Lemma-Frage in zwei Präzisionsstufen, und es kartiert
Invarianzklassen und Obstruktionen. Es entscheidet nichts.

- **Bearbeiter:** LG-Forschung (Agent LEMMA-P1)
- **Datum:** 2026-08-12
- **Auftrag:** Phase 1 laut `../PROJEKTPLAN.md`; Phase 2 (Beweisversuch) ist gegated und wird
  hier ausdrücklich **nicht** betreten.
- **Adresse der Frage:** `../../abc_forensik/JOSHI_ATS_BR_XI_LEDGER_TEST_2026-08-12.md`,
  Abschnitte R6 und „Der präziseste offene Punkt"
- **Methode:** Textarbeit an lokalen Primärextrakten. Keine Websuche, keine Rechnung.

**Abgrenzung, die durchgehend gilt.** Der Ledger-Test hält in seiner Abgrenzung 5 fest, dass
die Sachfrage — ob eine identische globale Normierung zweier isomorpher Kopien desselben
Zahlkörpers als Kompatibilitätsnachweis genügt — eine *mathematische* Frage ist, die er nicht
entscheidet. Dieses Dokument entscheidet sie ebenfalls nicht. Es formuliert sie so, dass ihre
Antwort prüfbar wird. Wo unten eine Spannung zwischen zwei Textstellen benannt wird, ist das
eine **Aufforderung zur Auflösung**, keine Behauptung, dass sie unauflösbar sei — die
auflösende Stelle kann in den nicht lokal vorliegenden Vorgängerarbeiten stehen (siehe (f)).

**Zitierweise.** `ATS III` = `joshi_ats_III_corollary_312_2401.13508.txt`, `ATS IV` =
`joshi_ats_IV_abc_2403.10430.txt`, beide unter
`../../abc_forensik/_sources/2026-05-20_creative_innovation/`. `FAQ` =
`joshi_mochizuki_faq_2025_11.txt` ebendort. Zeilenangaben (`Z.`) beziehen sich auf die
`.txt`-Extrakte und sind Auffindhilfe, nicht Paginierung des Papers.

---

## (a) Setup in ATS-IV-Notation

### a.1 Die Objekte

**Zahlkörper und Parameterraum.** `L` ist ein Zahlkörper ohne reelle Einbettungen
(vereinfachende Annahme, ATS IV Z. 409–412). `Y_L` ist der von Joshi konstruierte
metrisierbare Parameterraum von *Deformationen der Arithmetik* von `L` (ATS IV Z. 411–415,
Referenz [Joshi, 2023a]).

**Arithmeticoid.** Ein Punkt `y ∈ Y_L` liefert ein Arithmeticoid `arith(L)_y` — einen
„Avatar" desselben Zahlkörpers ([Joshi, 2023a, Definition 5.1.1], zitiert ATS IV Z. 411,
Z. 418). Schreibweise `y = (y_v)_{v∈V_L}` (ATS III Z. 886).

**Holomorphoid.** `hol(X/L)_y` bündelt ein Arithmeticoid mit einem Schema `X/L` und
Berkovich-analytischen Daten (ATS IV Z. 416–420; ATS III Definition 2.1.2, Z. 882–889).
Entscheidend für alles Weitere:

> „the schemes underlying these holomorphoids are isomorphic to X/L" (ATS IV Z. 426–427,
> Referenz [Joshi, 2024c, Theorem 2.3.1])

Die *Schemata* sind also isomorph; verschieden sind die analytischen Strukturen und —
tragend für unsere Frage — die **Bewertungsskalen**:

> „arithmetic (and geometry) provided by the holomorphoids hol(X/L)_y and hol(X/L)_{y′} …
> occur at intrinsically different valuation scales" (ATS IV Z. 450–453)

**Globaler Frobenius.** `φ : Y_L → Y_L` ist der globale Frobenius-Morphismus
([Joshi, 2023a, Definition 5.9.1], zitiert ATS IV Z. 444–449, Z. 3185). Er ist mit
Mochizukis log-Link identifiziert ([Joshi, 2024c, § 8.9], zitiert ATS IV Z. 447–449,
Z. 3172–3174). Wirkung auf die für uns relevanten Größen:

> „the absolute values of Tate parameters rise under global Frobenius ϕ" (ATS IV § 1.4(2),
> Z. 567–569; Referenz [Joshi, 2023b, Theorem 10.20.1](3,4))

**Standardpunkt `y0` und sein Bild.** `y0` ist der in § 4.1 fixierte Standard-Arithmeticoid
(ATS IV Z. 3181–3182); `y0′ := φ(y0)` (ATS IV Z. 3185). Die Wahl von `y0` ist nicht kanonisch:

> „there are countably infinite possible choices for the standard point y0 … Any one of the
> countably many choices for y0 are equally valid choices" (ATS III Remark 4.4.2,
> Z. 1723–1729)

### a.2 Die Normierung

**Normierter Arithmeticoid.** ATS III setzt durchgehend voraus, dass *alle* Arithmeticoide
normiert sind:

> „I will also assume throughout this paper that all arithmeticoids arith(L)_y are normalized
> i.e. arith(L)_y = arith(L)^nor_y [Joshi, 2023a, § 5.3] i.e. the valuations on each component
> of y are normalized so that the Artin-Whaples product formula ([Lang]) holds for each
> x ∈ L*:  ∏_{v∈V_L} |x|_{K_v} = 1"  (ATS III Z. 858–863, Gleichung (2.1.1))

Die Produktformel-Gültigkeit ist damit **keine unterscheidende Eigenschaft** — sie gilt per
Konvention für jeden Arithmeticoid im Text.

**Die Produktformel als Periodenabbildung.** Genau hier sitzt Joshis eigene Innovation, und
sie ist für unsere Frage die wichtigste Struktur überhaupt. Jeder normierte Arithmeticoid
liefert einen Grad-Homomorphismus und eine Hyperebene:

> „(2) Each normalized arithmeticoid arith(L)_y provides a degree homomorphism
> … (x_v) ↦ Σ_{v∈V_L} log(|x_v|_{K_{y_v}}) = deg_{y_j}((x_v)_{v∈V_L}).
> (3) As a consequence, each normalized arith(L)^nor_y provides a hyperplane H_{y_j} ⊂ V_L
> given by the logarithm of product formula equation (2.1.1):
> H_{y_j} : deg_{y_j}((x)_{v∈V_L}) = Σ_v log|x|_{K_{y_{j,v}}} = 0 (for all x ∈ L*)"
> (ATS III Theorem 4.6.1(2),(3), Z. 1762–1783)

Und — das ist die Stelle, an der sich die spätere Frage entscheidet — **diese Hyperebene ist
nicht fix**:

> „the above arithmetic period mapping is a highly non-trivial global arithmetic period
> mapping in which an arithmetic avatar arith(L)_y provides a hyperplane H_y (as above)
> **which moves under symmetries (such as the actions of the absolute Galois group, global
> Frobenius and L*)**" (ATS III § 1.7, Z. 518–522)

sowie

> „the global arithmetic period mapping is non-constant" (ATS III Z. 869–870, Referenz
> [Joshi, 2023a, Remark 5.10.2])

Der Grund für die Nicht-Trivialität wird ebenfalls genannt:

> „the valuations on untilts parameterized by a Fargues-Fontaine curve at some arbitrary prime
> … cannot be all simultaneously normalized and on the other hand, local changes of valuations
> are globally constrained by the validity of the product formula" (ATS III Z. 515–518)

**Die Normierungswahl in Theorem 6.10.1.** Der für uns tragende Satz lautet:

> „Choose the same global normalization for the number field provided by the arithmeticoids
> y0′ and y0. With this choice of simultaneous global normalization one has …"
> (ATS IV Theorem 6.10.1, Z. 3185–3187)

Vorbereitet in § 1.5:

> „Each arithmeticoid y0′ = ϕ(y0), y0 provides an isomorphic copy of our number field and hence
> one has chosen the same global normalization for both the copies, the [sic] it does not
> matter which arithmeticoid is used for global computations." (ATS IV Z. 740–743)

### a.3 Die Auswertung: log Vol

**Lokales Log-Volumen.** Die Auswertungsskala ist konkret und referenziert die Beträge:

> „LogVol_{L′_w}(S) = log(Vol_{L′_w}(S)) … LogVol_{L′_w}(O_{L′_w}) = 0 … Vol(πO_{L′_w}) =
> |π|_{L′_w} und so LogVol_{L′_w}(πO_{L′_w}) = log(|π|_{L′_w})" (ATS III § 9.10.2,
> Z. 6587–6596)

**Globales Log-Volumen als Summe.** Der Übergang zum globalen Wert ist eine Summe über alle
Stellen:

> „Since each of the sets Θ̃^{y0′}_{Mochizuki}, Θ̃^{y0}_{Mochizuki} is an adelic set by
> construction and most primes contribute zero to the log-volume, one can compute
> log Vol(Θ̃^{y0′}_{Mochizuki}) by taking the sum log Vol(Θ̃^{y0′}_{Mochizuki,p}) of the local
> contributions at all primes" (ATS IV Z. 763–770)

**Der Tate-Divisor und sein normierter arithmetischer Grad.** Für `w ∈ V^{odd,ss}_M` ist
`q_M = Σ_w ord_w(q_w)·w` der Tate-Divisor (ATS IV Definition 4.4.2, Z. 1831–1837), und

> `log(q_M) = (1/[M:Q]) · deg(q_M)`  (ATS IV Z. 1851–1853)

mit `deg(a_M) = Σ_{v∈V^{non}} c_v·log v + Σ_{v∈V^{arc}} c_v` (ATS IV Gl. (4.2.1), Z. 1757)
und `log v` = Logarithmus der Restklassenkörper-Kardinalität (ATS IV Z. 1763, Z. 1818–1820).

**`q_ℓ`.** In Theorem 6.10.1: `q_ℓ^{y0} = (1/2ℓ)·log(q)`, berechnet mit `y0` (ATS IV
Z. 3182–3184).

### a.4 Mehrdeutigkeiten — markiert, nicht geglättet

Fünf Stellen, an denen der lokale Text die Frage nicht eindeutig festlegt. Sie sind das
eigentliche Arbeitsmaterial von Phase 1.

**M-1 — „same global normalization" ist dreifach lesbar.** Die Wendung trägt die gesamte
Beweislast der mittleren Gleichheit, ist aber im lokal vorliegenden Material nicht definiert.
Drei Lesarten:

| Lesart | Inhalt | Befund am lokalen Text |
|---|---|---|
| **N1** | Beide Arithmeticoide sind normiert im Sinne von ATS III § 2.1 (Produktformel gilt in jedem) | ATS III Z. 858–859 setzt das für **alle** Arithmeticoide pauschal voraus. Unter N1 fügte der Satz in Thm 6.10.1 nichts hinzu, was nicht ohnehin gälte. |
| **N2** | Beide haben *dieselbe* Produktformel-Hyperebene, `H_{y0} = H_{φ(y0)}` | Steht in Spannung zu ATS III Z. 518–522 („moves under … global Frobenius") und zur Nicht-Konstanz der Periodenabbildung (Z. 869–870). |
| **N3** | Koordinierte Wahl innerhalb der **Restfreiheit**, die die Normierungsbedingung offenlässt: `∏_v |x|_{K_v} = 1` legt die einzelnen `|·|_{K_v}` nicht eindeutig fest | Lokal **nicht definiert**. Die Definition von `arith(L)^nor` liegt in [Joshi, 2023a, § 5.3] und ist nicht Teil der lokalen Quellen. |

Die belastbare Aussage lautet: N1 ist automatisch und trägt daher nichts; N2 kollidiert mit
dem eigenen Text; also trägt vermutlich N3 — und N3 ist genau die Lesart, deren Definition
lokal fehlt. **Einschränkung, die mitzuführen ist:** Dass `H_y` sich unter φ *im Allgemeinen*
bewegt, schließt nicht aus, dass der konkrete Standardpunkt `y0` ein Fixpunkt ist oder in
einer φ-stabilen Faser liegt. Eine Aussage über Fixpunkte von φ auf `Y_L` findet sich in den
lokalen Quellen nicht (gesucht, nicht gefunden). N2 ist damit **nicht widerlegt**, sondern
belegt-unwahrscheinlich.

> **NACHTRAG [C 2026-08-13] — ÜBERHOLT.** P1 hat die Definition beschafft und M-1 anders
> entschieden als hier vermutet: Es trägt **nicht N3** — § 5.3 lässt keine Restfreiheit, die
> Normierung ist pro y eindeutig (N3 gegenstandslos). Es trägt **N1′**, eine verschärfte Form
> von N1: „same global normalization" = beide Kopien in ihrer kanonischen ^nor-Form, wodurch
> Zahlkörper-Elemente in beiden Kopien standard-bewertet sind — definitorisch, kein fehlendes
> Lemma. N2 ist inzwischen **widerlegt** (Herleitung D-1: λ ↦ p_v·λ, kein gemeinsamer
> Skalar), der Fixpunkt-Vorbehalt damit entlastet.
> **Beleg:** `_proof-notes/P1_QUELLENPRUEFUNG_NORMIERUNG_2026-08-12.md` § 5.

**M-2 — Die `y`-Abhängigkeit ist für `Tate(C/M)` belegt; ob sie auf `q` übergeht, ist lokal
nicht entschieden.** Joshi hält fest — und zwar ausdrücklich über `Tate(C/M)`, nicht über `q`:

> „an important point of the theory is that Tate(C/M) depends on the choice of a holomorphoid
> hol(C/L)_y and one should write Tate(C/M)_y to indicate this choice" (ATS IV Z. 681–684)

Die definierende Formel von `Tate(C/M)` (ATS IV Z. 670–672) enthält jedoch nur `ord_w(q_w)`
und `log w` — beides Größen ohne expliziten `y`-Slot. Die Abhängigkeit muss also über den
Tate-Parameter `q_w` selbst laufen, dessen *Ordnung* mit dem Holomorphoid variiert.

**Der Übertrag auf `q` ist genau das, was hier nicht zulässig ist.** `q = q(C/M)` ist ein
*anderer* Divisor, den Joshi eigens einführt, weil `Tate` eine Stabilitätseigenschaft fehlt:

> „The divisors Tate(C/M), Tate_2(C/M) are not stable under passage to field extensions … so
> one replaces Tate(C/M)_2 by the normalized arithmetic degree of another divisor q = q(C/M)
> (§ 4.4), which is similar to the divisor Tate, but which receives contributions only from
> primes of M lying over a prime … of semi-stable reduction … By Proposition 4.4.4, this new
> divisor q is stable under base-field extensions." (ATS IV Z. 698–705)

Die Indexmengen unterscheiden sich entsprechend: `Tate` summiert über `V^{non}` (Z. 670–672),
`q_M` über `V^{odd,ss}_M` (Definition 4.4.2, Z. 1831–1837). **Und die nachgewiesene Stabilität
von `q` ist die unter Körpererweiterung, nicht die unter φ** — Proposition 4.4.4 sagt über
`y ↦ φ(y)` nichts.

Der lokale Text lässt damit offen: (i) ob `ord_w(q_w)` unter φ variiert — das entscheidet
[Joshi, 2023b, Theorem 10.20.1](3,4), nicht lokal vorliegend; (ii) ob die für `Tate`
dokumentierte Holomorphoid-Abhängigkeit auf `q` durchschlägt. Bestätigend für die Existenz
solcher Abhängigkeiten, aber wieder für eine dritte Größe: `z ↦ log(TI_{C/arith(L)_z})` ist
ausdrücklich **nicht konstant** (ATS IV Proposition 4.5.12, Z. 2066–2075).

**Konsequenz:** `q_ℓ` lässt sich derzeit nicht sicher einordnen — nicht weil seine
`y`-Abhängigkeit belegt wäre, sondern weil sie **weder belegt noch ausgeschlossen** ist
(siehe (c), Klasse F).

**M-3 — Vorzeichen und Betragsstriche in der ersten Gleichung.** Thm 6.10.1 setzt
`− log(q_ℓ^{φ(y0)}) = − |log(q_ℓ^{y0})|` (Z. 3188–3189) — links ohne, rechts mit
Betragsstrichen. Joshi selbst erklärt, dass er Vorzeichenkonventionen zur Entlastung der
Notation vereinfacht („I will simply pretend that log Vol(Θ̃_{Mochizuki}) > 0", Z. 721–722).
**Aus dieser Asymmetrie wird hier nichts abgeleitet.** Sie ist als Klärungspunkt notiert.

> **NACHTRAG [external-review 2026-08-24] — WIDERLEGT.** Die behauptete Asymmetrie stammt
> nicht aus der Quellformel. Die visuell geprüfte ATS-IV-PDF, S. 66, zeigt auf
> beiden Seiten von E1 Betragsstriche; das linke Paar ging im pdftotext-Extrakt
> verloren. M-3 ist damit als Extraktionsartefakt geschlossen; auch die alte
> Niedrig-Konfidenz-Zeile zu M-3 in der Tabelle unten ist überholt.
> **Beleg:** ../_review/A5_A8_SOURCE_HARDENING_2026-08-24.md §3.

**M-4 — Menge oder Auswertung?** `Θ̃_{Mochizuki}` ist stabil unter Iterierten von φ (ATS IV
Z. 516–519). Die Superskript-Notation `Θ̃^{y0}` / `Θ̃^{φ(y0)}` legt dagegen zwei verschiedene
Objekte nahe. Ob die mittlere Gleichheit (i) dieselbe Menge in zwei Skalen oder (ii) zwei
transportierte Mengen in ihren jeweiligen Skalen vergleicht, ist notationell nicht entschieden
— und der Unterschied ist für die Frage konstitutiv (siehe (b), Kovarianz-Fassung).

**M-5 — OCR-Vorbehalt.** Die Textbasis besteht aus PDF-Extrakten; Exponenten und Indizes
stehen teils versetzt. Keine der hier formulierten Fragen hängt an einer Exponentenstellung.

---

## (b) Die Lemma-Frage, formal

### b.0 Vorbemerkung zur richtigen Fassung: Kovarianz statt Invarianz

Eine naive Fassung („ist `F` unter Wechsel des Arithmeticoids invariant?") verfehlt die
Struktur. In `log Vol(Θ̃^{φ(y0)}) = log Vol(Θ̃^{y0})` bewegen sich **beide** Argumente: das
ausgewertete Objekt und die Skala, in der ausgewertet wird. Die Aussage hat daher die Form
einer **Äquivarianz**: „φ wirkt für `F` isometrisch."

Das ist der entscheidende formale Punkt dieser Formulierungsphase. Denn Aussagen dieses Typs
sind einerseits **nicht automatisch trivial** (Isometrie ist eine Sachaussage), andererseits
**nicht automatisch inhaltsleer**, wenn sie zutreffen — anders als eine bloße Umbenennung.
Ob die Wendung „identically normalized" eine solche Isometrie *behauptet* oder sie durch eine
Identifikation *definitorisch herstellt*, ist genau M-1.

### b.1 (L-schwach) — Die Invarianzklasse

> **Frage (L-schwach).** Sei `N` eine feste Wahl identischer globaler Normierung für die von
> `y0` und `φ(y0)` gelieferten Kopien von `L` (im Sinne von M-1/N3, sobald diese definiert
> ist). Charakterisiere die Klasse
>
> `G := { F : F(y0) = F(φ(y0)) ist unter N BEWEISBAR }`,
>
> wobei `F` kovariant ausgewertet wird (Objekt und Skala werden gemeinsam transportiert) und
> „beweisbar" ausdrücklich **ausschließt**, dass die Gleichheit aus der Definition von `N`
> oder aus einer Notationskonvention folgt.

**Was wäre ein Beweis?** Ein Beweis für „`F ∈ G`" hätte die Gestalt: eine Kette von
Gleichungen, die `F(φ(y0))` in `F(y0)` überführt und dabei **nur** solche Schritte benutzt,
die entweder (i) über Daten laufen, die φ nachweislich fest lässt, oder (ii) eine
nachgewiesene Kompensation zweier Änderungen ausnutzen. Das Muster für (i) liegt im Text
selbst vor: der Beweis von Proposition 4.4.4 (ATS IV Z. 1870–1928) führt
`log(q_M) = log(q_{L_mod})` auf die Gradformel `Σ_{w|v} e_{w|v}·f_{w|v} = [M : L_mod]` zurück
— das ist ein echter Beweis mit klassischem Mittel. **Wichtige Einschränkung:** Prop. 4.4.4
zeigt Invarianz unter *Körpererweiterung*, **nicht** unter φ. Sie ist hier Formvorbild, nicht
Ergebnis.

**Was wäre ein Gegenbeispiel?** Eine Größe `F`, die die Normierungsbedingung respektiert und
für die dennoch `F(y0) ≠ F(φ(y0))` gilt. **Solche Größen sind bereits belegt** — das ist der
wichtigste Anker dieser Formulierung, weil er `G` nach oben begrenzt:

- `|q_w|` steigt unter φ (ATS IV Z. 567–569);
- `z ↦ log(TI_{C/arith(L)_z})` ist nicht-konstant (ATS IV Prop. 4.5.12, Z. 2066–2075);
- die Höhe `h_y(x)` hängt von `y` ab und ändert sich unter `y ↦ φ(y)` (ATS IV Z. 545–571);
- die Hyperebene `H_y` bewegt sich (ATS III Z. 518–522).

`G` ist damit **echt kleiner** als „alles, was die Normierung respektiert". Die Lemma-Frage
ist die Frage nach der Trennlinie — und sie ist nicht leer, weil beide Seiten belegt besetzt
sind.

### b.2 (L-stark) — Ordnungskompatibilität nach Summation

> **Frage (L-stark).** Gib ein Kriterium an, unter dem globale Invarianz
> **Ordnungskompatibilität** im Sinne von `Br_xi` Punkt 7 liefert, obwohl stellenweise
> Vergleichbarkeit ausgeschlossen ist. Formal: unter welchen Bedingungen an zwei Familien
> `(a_p)_p`, `(b_p)_p` lokaler Beiträge folgt aus `Σ_p a_p = Σ_p b_p` eine belastbare
> Ordnungsaussage zwischen den zugehörigen globalen Auswertungen, wenn `a_p ≤ b_p` für einzelne
> `p` **nicht** behauptet werden darf?

Die Zusatzbedingung ist nicht erfunden, sondern wörtlich Joshis:

> „one cannot claim that `z_p ≤ z_p′` holds for all primes p without violating the middle
> equality of (1.5.1)" (ATS IV Z. 817–819)

**Was wäre ein Beweis?** Ein Satz, der eine Klasse zulässiger lokaler Verteilungen benennt
(etwa: alle Familien, die eine gegebene Summenbedingung erfüllen und einer
Kopplungsbedingung des Produktformel-Typs genügen) und für diese Klasse zeigt, dass die
Summenordnung stabil ist — unabhängig davon, wie die einzelnen Beiträge verteilt sind.

**Was wäre ein Gegenbeispiel?** Zwei zulässige Verteilungen mit identischen Summen, deren
globale Auswertungen die gewünschte Ordnung verletzen. Der Text liefert dafür bereits das
Freiheitsmaß: die `z_p, z_p′` sind **frei gewählte** reelle Zahlen, deren einzige Bedingung
die beiden Summen-Ungleichungen sind (ATS IV Z. 798–819). Wo eine Größe so frei ist, ist die
Frage nach unbeabsichtigten Verteilungen legitim und billig prüfbar.

**Präzisierungsbedarf.** (L-stark) ist derzeit die schwächer ausgearbeitete der beiden
Fragen: Sie benennt die Struktur, aber noch keine Kandidatenklasse. Das ist ehrlich zu
notieren, siehe (f).

---

## (c) Invarianzklassen-Katalog (Startbestand)

Vier Klassen. Die Zuordnung folgt einem **Kriteriums-Kandidaten**, der hier als Hypothese
formuliert und nicht bewiesen wird:

> **Kriteriums-Kandidat K.** Eine Größe ist umso eher lemma-fähig invariant, je vollständiger
> sie über Daten faktorisiert, die φ nachweislich fest lässt (unterliegendes Schema,
> Körpergrade, Restklassenkörper-Kardinalitäten), und umso weniger, je direkter sie die
> **Bewertungsskala** `|·|_{K_{y_v}}` des Arithmeticoids liest.

Die Trennkraft von K lässt sich am Text selbst ablesen: **Theorem 6.10.1 enthält beide
Typen nebeneinander.** Die erste Gleichung (E1) betrifft `q_ℓ`, dessen definierende Formel
über `ord_w(q_w)` und `log w` läuft; die mittlere Gleichheit (E2) betrifft `log Vol`, das über
`LogVol(πO) = log|π|` unmittelbar die Skala liest. Der Ledger-Test hatte nur E2 (dort „T-d")
isoliert; die Trennung beider ist ein Ergebnis dieser Formulierungsphase.

| | E1 | E2 |
|---|---|---|
| Aussage | `− log(q_ℓ^{φ(y0)}) = − \|log(q_ℓ^{y0})\|` | `log Vol(hull(Θ̃^{I,φ(y0)})) = log Vol(hull(Θ̃^{I,y0}))` |
| Fundstelle Behauptung | ATS IV Z. 3188–3189 | ATS IV Z. 3192–3196 |
| Fundstelle Begründung | Z. 3262–3266 | Z. 3272–3273 („tautology") |
| Bauart | divisor-kombinatorisch (`ord_w`, `log w`) | skalenreferenzierend (`LogVol`) |
| Einordnung nach K | Klasse F wegen M-2 | Klasse F |

> **NACHTRAG [external-review 2026-08-24] — WIDERLEGT.** Die in der E1-Zelle
> wiedergegebene einseitige Betragsformel ist nicht die Quellformel. Der visuelle
> Readback der ATS-IV-PDF, S. 66, zeigt Betragsstriche auf beiden Seiten:
> `−|log(q_ℓ^{φ(y0)})| = −|log(q_ℓ^{y0})|`. Das linke Paar ging nur im
> Textextrakt verloren; M-3 ist damit geschlossen.
> **Beleg:** ../_review/A5_A8_SOURCE_HARDENING_2026-08-24.md §3.

### Klasse T — trivial/definitorisch invariant (die Tautologie-Falle)

**Nicht lemma-fähig.** Wer hier eine Invarianz „beweist", beweist nichts über die Brücke.

| Größe | Warum trivial | Fundstelle |
|---|---|---|
| Alles, was über das unterliegende Schema faktorisiert | Die Schemata der Holomorphoide sind isomorph | ATS IV Z. 426–427, ref. [Joshi, 2024c, Thm 2.3.1] |
| Körpergrade `[M:Q]`, `[M:L_mod]`, Restklassengrade `f_{w\|v}`, Verzweigungsindizes `e_{w\|v}` | rein körpertheoretisch, ohne Bezug auf `y` | ATS IV Z. 1814–1821 |
| `log w` = log der Restklassenkörper-Kardinalität | dito | ATS IV Z. 1818–1820 |
| „Die Produktformel gilt in beiden Arithmeticoiden" | gilt per Konvention für **alle** Arithmeticoide | ATS III Z. 858–863 |
| Die Aussage „beide liefern isomorphe Kopien von `L`" | Definitionsgehalt des Arithmeticoid-Begriffs | ATS IV Z. 740–741 |

**Diagnostischer Wert:** Die letzte Zeile ist die eigentliche Falle. Genau sie ist es, die in
ATS IV Z. 740–743 als Begründung angeboten wird („provides an isomorphic copy … hence one has
chosen the same global normalization"). Eine Invarianz, die allein aus der Isomorphie der
Kopien folgt, kann per Konstruktion keine Information über die *Skalen* tragen, in denen die
Kopien ausgewertet werden.

### Klasse B — beweisbar invariant mit klassischen Mitteln

Alle Einträge hier sind **Formvorbilder**, keine Antworten auf die Lemma-Frage: sie zeigen
Invarianz unter Körpererweiterung oder Struktur-Gültigkeit, nicht Invarianz unter φ.

| Größe | Beweismittel | Fundstelle | Standardreferenz |
|---|---|---|---|
| `log(q_M) = log(q_{L_mod})` unter endlicher Erweiterung | Gradformel `Σ_{w\|v} e·f = [M:L_mod]` | ATS IV Prop. 4.4.4, Z. 1866–1928 | Gradformel: Standardreferenz nachzutragen (Joshi zitiert sie nicht) |
| `log d_M = log disc_{M/Q}` | Different-Diskriminanten-Relation | ATS IV Prop. 4.3.5, Z. 1804–1810 | wie in ATS IV zitiert: [Bombieri und Gubler, 2006, Prop. B.1.19] |
| Artin–Whaples-Produktformel `∏_v \|x\|_{K_v} = 1` | klassisch | ATS III (2.1.1), Z. 860–863 | wie in ATS III zitiert: [Lang] |
| Grad-Homomorphismus `deg_{y_j}` wohldefiniert; `H_{y_j}` stabil unter `L*`-Multiplikation | direkt aus (2.1.1) | ATS III Thm 4.6.1(2),(3),(5), Z. 1762–1796 | — |
| Höhe als Summe aller lokalen Beiträge | Definitionsgleichheit zur klassischen Höhe | ATS IV Z. 545–550 | wie in ATS IV zitiert: [Bombieri und Gubler, 2006, § 1.5.1] |
| Arakelov-Grade / adelische Grade allgemein | — | im lokalen Material nicht behandelt | **Standardreferenz nachzutragen** |

**Wichtig zur letzten Zeile:** `KONZEPT.md` und `TODO.md` nennen Arakelov-Grade als
Katalogkandidaten. Die lokalen Quellen enthalten dazu keine verwertbare Aussage; der Eintrag
bleibt bis zur Quellenbeschaffung leer statt geraten.

### Klasse F — fraglich (skalenreferenzierend oder unentschieden)

Das ist die Klasse, um die es geht.

| Größe | Warum fraglich | Fundstelle |
|---|---|---|
| `log Vol`, `LogVol_{L′_w}` | liest die Skala unmittelbar: `LogVol(πO) = log\|π\|` | ATS III § 9.10.2, Z. 6587–6596 |
| E2 (die mittlere Gleichheit) | Begründung ist die Normierungswahl, nicht eine Ableitung | ATS IV Z. 3272–3273 |
| `q_ℓ = (1/2ℓ)·log(q)` | Bauart divisor-kombinatorisch; `y`-Abhängigkeit **weder belegt noch ausgeschlossen** (M-2). Die für `Tate` dokumentierte Abhängigkeit ist nicht auf `q` übertragbar; die für `q` bewiesene Stabilität betrifft Körpererweiterung, nicht φ | ATS IV Z. 3182–3184; Z. 681–684 vs. Z. 698–705, Prop. 4.4.4 |
| `ord_w(q_w)` | ob unter φ konstant, entscheidet eine nicht lokal vorliegende Quelle | ATS IV Z. 565–569, ref. [Joshi, 2023b, Thm 10.20.1](3,4) |
| Die Hilfsgrößen `z_p, z_p′` | frei gewählt, nur summenbeschränkt | ATS IV Z. 798–819 |

### Klasse N — nachweislich nicht invariant (das Gegenbeispielfeld)

Diese Klasse begrenzt `G` nach oben und ist deshalb Teil des Katalogs, nicht sein Gegenteil.

| Größe | Befund | Fundstelle |
|---|---|---|
| `\|q_w\|` (Beträge der Tate-Parameter) | steigen unter φ | ATS IV § 1.4(2), Z. 567–569 |
| `z ↦ log(TI_{C/arith(L)_z})` | nicht-konstante Funktion auf `Y_L` | ATS IV Prop. 4.5.12, Z. 2066–2075 |
| `h_y(x)` (Höhe) | Funktion auf `L* × Y_L`, nicht auf `L*` | ATS IV Z. 550–559 |
| `H_y` (Produktformel-Hyperebene) | bewegt sich unter u. a. globalem Frobenius | ATS III Z. 518–522, Z. 869–870 |
| Lokale Bewertungen bei φ-Transport | „y0′ presents quite distinct arithmetic and geometry" | ATS IV Z. 772–773 |

**Diese Klasse ist konstitutiv für die Theorie, nicht ihr Defekt.** Wären diese Größen
invariant, gäbe es nichts zu mitteln, und die Konstruktion verlöre ihren Zweck (ATS IV
Z. 457–459: „It is precisely the existence of such intrinsic differences in valuation scales
which the averaging techniques … exploit").

---

## (d) Obstruktionsliste

### O-1 — Joshis eigene Begründung für das stellenweise Verbot (wörtlich)

> „Locally, however, at each prime p, y0′ presents quite distinct arithmetic and geometry from
> that of y0 (because of the relationship y0′ = ϕ(y0)). Hence one cannot make local term by
> term comparisons at each prime as one may naively hope to do without violating concurrent
> global choice of normalizations for the arithmeticoids arith(L)_{y0′} = arith(L)_{ϕ(y0)} and
> arith(L)_{y0} given by y0′, y0." (ATS IV Z. 772–775)

Verschärfend, weil hier die Bindung an die tragende Gleichheit explizit wird:

> „one cannot claim that z_p ≤ z_p′ holds for all primes p **without violating the middle
> equality of (1.5.1)** because the local data for y0′ and y0 differ by Frobenius at each prime
> number p" (ATS IV Z. 817–819)

Und als eigene Bemerkung zum Theorem:

> „as arithmeticoids y0′ ≠ y0 as they differ by Frobenius at each prime v ∈ V_L and this,
> together with choice of concurrent global normalization … precludes direct comparison of
> various local quantities." (ATS IV Remark 6.10.2, Z. 3208–3211)

### O-2 — Strukturelle Einordnung: warum das kein Versehen ist

Drei unabhängige Textbefunde erklären, warum das Verbot notwendig und nicht bloß vorsichtig
ist:

1. **Simultane Normierung ist lokal unmöglich.** „the valuations on untilts … cannot be all
   simultaneously normalized" (ATS III Z. 515–517). Eine stellenweise Vergleichsbasis
   existiert also gar nicht erst.
2. **Lokale Änderungen sind global gekoppelt.** Eine Skalierung an den semistabilen Stellen
   erzwingt Renormierung anderswo: „forces that suitable (re)normalization of valuations must
   be introduced at primes w ∈ V_{L′} − V^{odd,ss} so that the product formula … continue to
   hold" (ATS III Corollary 4.2.2.4, Z. 1600–1609; ebenso Thm 4.6.1(4), Z. 1786–1791). Eine
   stellenweise Aussage ist damit nie isoliert.
3. **Die Hyperebene bewegt sich.** ATS III Z. 518–522. Es gibt keinen gemeinsamen festen
   Bezugsrahmen, in dem stellenweise Beträge beider Arithmeticoide gleichzeitig lesbar wären.

**Anmerkung zur Konfliktlage in der Literatur.** ATS III Z. 522–525 hält fest, dass
[Scholze und Stix, 2018, Subsection 2.2] die Beweglichkeit von `H_y` bestreiten. Das ist hier
nur als Hinweis vermerkt, dass die Beweglichkeit ein *umstrittener* Punkt ist; die
Scholze-Stix-Quelle wurde für dieses Dokument nicht ausgewertet, und es wird keine Position
bezogen.

### O-3 — Bekannte Mechanismen, die Nur-global-Aussagen tragen

Die Struktur „stellenweise nicht verfügbar, erst nach Summation über alle Stellen gültig" ist
kein Sonderfall dieser Konstruktion. Drei Träger, davon zwei aus dem Text selbst:

1. **Die Produktformel selbst** — der Prototyp. `∏_v |x|_{K_v} = 1` (ATS III (2.1.1)) macht
   über einzelne `|x|_v` keinerlei Aussage und ist dennoch die tragende globale Bindung. Joshi
   nennt sie ausdrücklich „global glue" (FAQ Z. 180, Z. 319–321).

2. **Joshis eigenes zweites Beispiel im selben Beweisgang:**

   > „A′ = C · A. **This is a global equation, which only appears after one sums over all
   > primes**" (ATS IV Z. 834–836)

   Damit steht im Text bereits eine zweite Größe derselben Bauart — was zeigt, dass es sich um
   ein wiederkehrendes Muster handelt und nicht um eine Eigenheit der mittleren Gleichheit.

3. **Weil-Positivität als Strukturanalogon.** Die Kombinationszeile B2×Teil-4-Lemma des
   Registers `<cross-programme-archive>` (Zeile 88) beschreibt genau
   dieses Projekt:

   > „Das globale Normierungs-Vertragslemma (Tor-Familie Teil 4) ist strukturgleich zur
   > Weil-Positivität (‚nur nach Summation über alle Stellen') — ein Beweis wäre direkter
   > B2-Baustein"

   **Ausdrücklich kein RH-Claim.** Der Verweis behauptet eine Strukturähnlichkeit als
   Arbeitshypothese des eigenen Programms, keine mathematische Verbindung und keine Aussage
   über die Riemannsche Vermutung. Die Rückwirkungsfrage (Granville–Stark) ist laut
   `../KONZEPT.md` notiert und wird hier nicht aufgegriffen.

### O-4 — Die Asymmetrie-Beobachtung, als offene Alternative geführt

Drei Textbefunde stehen in einem bemerkenswerten Verhältnis:

- die untere Schranke ist **unabhängig** von der Arithmeticoid-Wahl (ATS IV Z. 736–738),
- die obere ist es **nicht** („the upper bound is not independent of this choice", Z. 740),
- der Frobenius-Shift wurde **nachgetragen**: „[The previous release of this paper had omitted
  this Frobenius-shifting.]" (Z. 755).

Der Shift leistet also etwas, das eine frühere Fassung nicht hatte. **Daraus folgt hier
nichts.** Zwei Auflösungen sind gleichermaßen offen und werden beide als Kandidaten geführt:

- **(A)** Die Arbeit sitzt im **Ort** der Randberechnung: die untere Schranke wird in der
  `φ(y0)`-Skala berechnet (Thm 9.11.1, angewandt auf `y0′`, ATS IV Z. 3266–3267), während die
  Identifikation der beiden Auswertungen definitorisch bleibt. Dann ist E2 tatsächlich eine
  Tautologie und trägt trotzdem, weil die Substanz woanders liegt.
- **(B)** Die Identifikation selbst trägt Gehalt, und dann wäre sie mehr als eine Konvention —
  also lemma-bedürftig.

Welche Auflösung zutrifft, entscheidet das Material, nicht dieses Dokument.

---

## (e) Was Phase 2 bräuchte — Arbeitspakete (Vorlage für das Gate, NICHT ausgeführt)

Fünf Pakete, je mit Erfolgs- und Abbruchkriterium. **Keines wird hier begonnen.** P1 ist
Vorbedingung für alle übrigen.

### P1 — Quellenbeschaffung und Prüfung von N3 gegen die echte Definition
*Ziel:* [Joshi, 2023a, § 5.3] (Definition `arith(L)^nor`), [Joshi, 2023a, Thm 5.10.1 /
Rem 5.10.2] (Periodenabbildung) und [Joshi, 2023b, Thm 10.20.1(3,4)] (Verhalten unter φ)
beschaffen und M-1 entscheiden.
*Erfolg:* N1/N2/N3 sind entschieden; „same global normalization" hat eine Definition.
*Abbruch — und zugleich Ergebnis:* Macht die Definition E2 **definitorisch**, löst sich das
Vertragslemma auf. Dann endet das Projekt mit einem Formulierungs-/Einordnungspapier, das
diesen Befund dokumentiert. Das ist ein zulässiger und publikationsfähiger Ausgang, kein
Fehlschlag.

### P2 — E1 und E2 sauber trennen; die `y`-Abhängigkeit von `ord_w(q_w)` klären (M-2)
*Ziel:* Entscheiden, ob `log(q)` eine Größe der Klasse T/B oder der Klasse N ist.
*Erfolg:* `q_ℓ` ist eindeutig einer Klasse zugeordnet; E1 ist von E2 unabhängig beurteilbar.
*Abbruch:* Erweist sich `ord_w(q_w)` als φ-variabel **und** E1 dennoch als gültig, ist der
Kompensationsmechanismus zu benennen — gelingt das nicht, wird P2 als offener Punkt notiert
statt weiterverfolgt.

### P3 — Die Kovarianz-Fassung an einem Minimalmodell prüfen
*Ziel:* Die Frage „wirkt φ isometrisch für `LogVol`?" an einem Fall durchrechnen, der klein
genug ist, um vollständig kontrolliert zu werden (eine Stelle, `Q_p`-Fall, ein einzelner
Ball). Positiv- und Negativkontrolle beide vorsehen.
*Erfolg:* Es existiert entweder ein expliziter Fall mit `LogVol(φ·S) ≠ LogVol(S)` bei
gemeinsamer Normierung, oder ein Argument, warum die Änderungen sich exakt aufheben.
*Abbruch:* Lässt sich kein Minimalmodell formulieren, das die globale Normierungsbedingung
sinnvoll trägt (die Bedingung ist wesentlich global — genau das ist O-2.1), ist P3 nicht
durchführbar und wird gestrichen statt gestreckt.
*Gate-Hinweis:* Erst hier entstünde erstmals rechnerische Substanz. Präregistrierung und
Fremdoperator-Disziplin nach dem Muster des abc-Programms sind **vor** P3 zu klären, nicht
danach — so bereits in `../PROJEKTPLAN.md` Phase 2 vorgesehen.

### P4 — Fixpunktfrage
*Ziel:* Klären, ob φ auf `Y_L` Fixpunkte besitzt und ob `y0` einer sein kann. Dies entscheidet,
ob N2 nur unwahrscheinlich oder ausgeschlossen ist (siehe Einschränkung in M-1).
*Erfolg:* Eine Aussage über die Fixpunktmenge von φ liegt vor.
*Abbruch:* Ist die Frage in der Literatur offen, wird sie als solche notiert und N2 bleibt
dauerhaft „belegt-unwahrscheinlich, nicht widerlegt".

### P5 — Katalog der Nur-global-Mechanismen (B2-Anschluss)
*Ziel:* Die in O-3 gesammelten Träger (Produktformel, `A′ = C·A`, Weil-Struktur) auf ein
gemeinsames Kriterium hin prüfen: Was haben Aussagen gemeinsam, die stellenweise falsch oder
undefiniert und nach Summation richtig sind?
*Erfolg:* Ein Kriteriums-Kandidat für (L-stark), der über die bloße Beobachtung hinausgeht.
*Abbruch:* Bleibt es bei einer Analogie ohne gemeinsames Merkmal, wird das als negatives
Ergebnis dokumentiert und die B2-Kombinationszeile im Kandidatenregister entsprechend
herabgestuft — **nicht** stillschweigend weitergeführt.

---

## (f) Ehrlichkeitsblock

### Was diese Formulierung NICHT leistet

1. **Sie beweist nichts.** Weder ein Vertragslemma noch dessen Unmöglichkeit. Kein Schritt
   dieses Dokuments ist ein Beweisversuch.
2. **Sie sagt nichts über Joshis Korrektheit.** Keine Beweiszeile wurde nachvollzogen, keine
   Rechnung nachgerechnet. Wo eine Spannung zwischen Textstellen benannt ist (M-1, M-2, O-4),
   ist das eine Aufgabe für P1/P2, keine Diagnose eines Fehlers. Die auflösende Passage kann
   in den ungelesenen Vorgängerarbeiten stehen.
3. **Sie sagt nichts über IUT, abc oder Scholze–Stix.** Auch nicht implizit.
4. **Sie ruht auf ungelesenen Quellen an der tragenden Stelle.** [Joshi, 2023a, § 5.3] —
   die Definition von `arith(L)^nor` und damit die Bedeutung von „identically normalized" —
   liegt **nicht** lokal vor. Ebenso wenig [Joshi, 2023b, Thm 10.20.1(3,4)], das über M-2
   entscheidet. Beide sind in den lokalen Quellen nur zitiert. **Die zentrale Begriffsklärung
   dieses Dokuments ist damit vorläufig.** Sie wurde bewusst nicht aus dem Netz beschafft:
   der Auftrag beschränkt Phase 1 auf lokale Quellen.

   > **NACHTRAG [C 2026-08-13] — ÜBERHOLT.** Beide Quellen sind seit P1 lokal beschafft
   > (`_sources/2026-08-12_p1_joshi_quellen/`: 2305.10398v12, 2303.01662v3) und an den
   > tragenden Stellen gelesen. Die Begriffsklärung ist nicht mehr vorläufig; Ergebnis und
   > neue Befunde (u. a. F-NEU-1, § 8-Spannung) in
   > `_proof-notes/P1_QUELLENPRUEFUNG_NORMIERUNG_2026-08-12.md`.
5. **(L-stark) ist schwächer ausgearbeitet als (L-schwach).** Die Frage ist strukturell
   benannt, aber ohne Kandidatenklasse. Das ist der größte inhaltliche Rückstand.
6. **Der Invarianzkatalog ist ein Startbestand, keine Vollständigkeitsaussage.** Insbesondere
   Arakelov-/adelische Grade sind unbesetzt, weil die lokalen Quellen dazu schweigen und
   Referenzen nicht geraten wurden.
7. **Textbasis sind PDF-Extrakte** mit möglichen Versetzungen bei Exponenten und Indizes.
   Keine der formulierten Fragen hängt daran (M-5).

### Konfidenz je Abschnitt

| Abschnitt | Konfidenz | Begründung |
|---|---|---|
| (a) Objekte und Fundstellen | **hoch** | Alle Zitate im Wortlaut aus den lokalen Extrakten geprüft, jede Zeilenangabe selbst gelesen. |
| (a.4) M-1, Lesarten N1/N2 | **hoch** | Beide Befunde ruhen auf wörtlichen Stellen (ATS III Z. 858–859 bzw. Z. 518–522). |
| (a.4) M-1, „also trägt N3" | **mittel** | Schlussfolgerung aus Ausschluss, nicht aus Definition; N3 selbst ist lokal undefiniert. Fixpunkt-Vorbehalt ausdrücklich offen (P4). |
| (a.4) M-2 | **hoch für die Objekttrennung, offen für die Sache** | Dass Z. 681–684 `Tate` betrifft und `q` ein anderer Divisor mit anderer Indexmenge ist (Z. 698–705, Def. 4.4.2), ist textlich eindeutig. Ob `q` `y`-abhängig ist, bleibt unentschieden — ein Übertrag von `Tate` auf `q` wäre ein Fehlschluss und wird hier ausdrücklich nicht gezogen. |
| (a.4) M-3 (Vorzeichen) | **niedrig** | Bewusst nicht ausgewertet; Joshi vereinfacht Vorzeichenkonventionen ausdrücklich. |

> **NACHTRAG [external-review 2026-08-24] — ÜBERHOLT.** Die M-3-Zeile ist durch den
> visuellen Readback der ATS-IV-Quell-PDF, S. 66, überholt. Beide Seiten von E1
> stehen unter Betragsstrichen; die frühere Unsicherheit war ein
> Textextraktionsartefakt, keine offene Vorzeichenkonvention.
> **Beleg:** ../_review/A5_A8_SOURCE_HARDENING_2026-08-24.md §3.

| (b) Kovarianz-Fassung | **mittel-hoch** | Formal saubere Umformulierung; dass sie die *intendierte* Lesart trifft, hängt an M-1/M-4. |
| (b.1) Obergrenze für `G` | **hoch** | Die Gegenbeispiel-Klasse ist durch vier unabhängige Textstellen belegt. |
| (b.2) (L-stark) | **niedrig-mittel** | Struktur benannt, Kandidatenklasse fehlt. |
| (c) Klassen T und N | **hoch** | Jeder Eintrag durch wörtliche Stelle gedeckt. |
| (c) Klasse B | **hoch für die Einträge, mittel für die Zuordnung** | Die Sätze sind bewiesen; dass sie *Vorbilder für φ-Invarianz* sind, ist Analogie — Prop. 4.4.4 betrifft Körpererweiterung, nicht φ. Ausdrücklich markiert. |
| (c) Kriteriums-Kandidat K | **niedrig-mittel** | Hypothese. Ihre Trennkraft ist am Nebeneinander von E1/E2 plausibel, nicht bewiesen. |
| (c) Klasse F | **mittel** | Die Einordnung „fraglich" ist gerade das Eingeständnis fehlender Entscheidung. |
| (d) O-1, O-2, O-3 | **hoch** | Durchgehend wörtliche Zitate; O-3.2 (`A′ = C·A`) ist Joshis eigene Formulierung. |
| (d) O-3.3 (B2-Analogon) | **niedrig** | Programm-interne Arbeitshypothese laut Kandidatenregister Zeile 88, keine mathematische Aussage. |
| (d) O-4 (Asymmetrie) | **mittel für die Beobachtung, offen für die Deutung** | Die drei Textbefunde sind gesichert; beide Auflösungen (A) und (B) bleiben gleichrangig offen. |
| (e) Arbeitspakete | **nicht anwendbar** | Vorschlag, kein Befund. |

### Ertrag dieser Phase, nüchtern benannt

Drei Dinge, die vor diesem Dokument nicht formuliert waren:

1. **Die Bedeutungs-Trichotomie N1/N2/N3** und der Befund, dass die tragende Lesart lokal
   undefiniert ist — die Frage ist damit nicht diffus, sondern an einer benannten Definition
   aufgehängt.
2. **Die Trennung von E1 und E2** innerhalb desselben Theorems, mitsamt der Beobachtung, dass
   beide Bauarten (divisor-kombinatorisch vs. skalenreferenzierend) unmittelbar nebeneinander
   stehen. Der Ledger-Test hatte nur E2 isoliert.
3. **Die Kovarianz-Fassung von (L-schwach)** plus die Feststellung, dass `G` durch ein bereits
   belegtes Gegenbeispielfeld nach oben begrenzt ist — die Frage ist also nicht leer und nicht
   trivial, sondern hat auf beiden Seiten besetzte Ränder.

---

*Ende der Formulierung V1. Erstellt 2026-08-12 als Phase-1-Arbeit des Projekts*
*`DRAFT__Global_Normalization_Contract_Lemma`. Keine Beweis- oder Widerlegungsbehauptung.*
*Phase 2 bleibt gegated.*
