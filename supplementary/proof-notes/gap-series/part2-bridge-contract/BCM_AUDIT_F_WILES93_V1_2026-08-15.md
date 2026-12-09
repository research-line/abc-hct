# BCM — Fall-Audit F (Wiles 1993 via Rubin–Silverberg), Erstaudit V1

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21960476` · Version v0.3 DOI: `10.5281/zenodo.23095881`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS [independent-review-pass 2026-09-24, R22-E10]:** Der ursprüngliche Audittext bleibt erhalten. Direkt unter §5/L10 korrigiert ein fundortnaher Nachtrag die falsche Kurzformel „durchweg E+“ anhand der eigenen §3.1-Tabelle (vier E+, zwei E−); die Quellenart-Asymmetrie F↔P bleibt davon unberührt.

**Datum:** 2026-08-15 · **Auditor:** independent-review-pass (Worker BCM-AUDIT-F, independent-review-pass), Erstkodierung
**Bindendes Protokoll:** `_proof-notes/BCM_G3_EVALUATIONSPROTOKOLL_V1_2026-08-15.md` (eingefroren)
**Fallbegründung:** `_proof-notes/BCM_G4_TESTFALL_AUSWAHL_2026-08-15.md`
**Gegenstand:** Der 1993er Beweisstand von A. Wiles, **wie berichtet von** K. Rubin und
A. Silverberg, „A report on Wiles' Cambridge lectures".
**Rolle dieser Note:** Erstaudit. Sie enthält **kein Gesamtverdikt über das
Br$_\xi$-Zertifikat** — das ist ausschließlich Sache der Operator-Synthese (Protokoll §8).

---

## 1. Hindsight-Vorregistrierung (VOR der Detaillektüre; unveränderlich)

**Zeitpunkt/Verfahren:** Dieser Abschnitt wurde geschrieben, nachdem die Quelle beschafft,
gehasht und der Text mechanisch extrahiert war, aber **bevor eine einzige Zeile des
extrahierten Textes gelesen wurde** (Extraktion erfolgte mit unterdrückter Ausgabe in ein
Scratchpad). Er wird nach Beginn der Lektüre nicht mehr geändert; Abweichungen zwischen
Vorhersage und Befund werden in §3/§4 als Abweichung ausgewiesen, nicht rückwirkend geglättet.

### 1.0 Deklaration meiner Vorwissensquellen (Ehrlichkeitsvermerk)

Zwei Vorwissensquellen sind sauber zu trennen, weil die zweite mir bereits einen Teil des
Befundes vorwegnimmt:

- **(V1) Eigenes Sekundärwissen** über den historischen Vorgang: Wiles kündigte im Juni 1993
  in Cambridge die Modularität semistabiler elliptischer Kurven über $\mathbb{Q}$ an (und damit
  FLT über Frey-Kurve + Ribets Level-Lowering/Serres $\varepsilon$); die Beweisstrategie war
  Deformationstheorie Galois'scher Darstellungen mit dem Ziel $R \cong T$; der kritische Schritt
  war eine **obere Schranke für eine Selmer-Gruppe**, die 1993 über ein **Euler-System**
  (Methode von Flach, in der Linie Kolyvagin) gewonnen werden sollte; genau diese Konstruktion
  trug nicht in der benötigten Allgemeinheit. 1994 wurde sie durch das Patching-Verfahren
  (Taylor–Wiles, Hilfsprimzahlen) ersetzt (Annals 141, 1995).
- **(V2) Aus der Auftragslage/G4 bereits zugetragen:** die wörtliche Formulierung
  „the final calculation of a precise upper bound for the Selmer group in the semistable case …
  is not yet complete as it stands" sowie die Ortsangabe „§5.3/§5.4". **Diese beiden Angaben
  sind mir also vorgegeben und zählen NICHT als unabhängige Auditleistung.** Ich verifiziere sie
  in §3 wörtlich am Text; eine Abweichung in Wortlaut oder Abschnittsnummer wird als Befund in
  §5 vermerkt (G4 selbst wird nicht geändert — Änderungsverbot).

### 1.1 Festlegung der Zeilen-Zuordnung (die tragende Vorentscheidung)

Der auditierte Brücken-/Transportschritt ist: **vom Euler-System (konstruierte
Kohomologieklassen) zur oberen Schranke der Selmer-Gruppe** und weiter zum numerischen
Kriterium, das $R \cong T$ liefert.

Es gibt zwei verteidigbare Zuordnungen des Euler-Systems, und ich lege mich **vor** der Lektüre
fest, weil sonst jede feuernde Zeile nachträglich als Treffer gelesen werden könnte und
Kernfrage F unfalsifizierbar würde:

- **Primärer Sitz der historischen Lücke: R4b.**
  *Begründung:* Das historische Scheitern war **kein Formulierungsdefizit des Transportgesetzes**
  — Wiles hatte die benötigte Schranke als Aussage klar vor Augen —, sondern ein
  **Existenzdefizit des Apparats, der sie liefern sollte**: das System von Kohomologieklassen mit
  den geforderten lokalen Eigenschaften ließ sich in der verlangten Allgemeinheit nicht
  konstruieren. In der Ledger-Semantik ist das Euler-System der **Kompensations-/
  Normalisierungsmechanismus** (R4a: benannt und lokalisiert), dessen **Existenz/
  Wohldefiniertheit** (R4b) im Text bewiesen sein müsste. Genau dort erwarte ich den Bruch.
- **Benannter Zweitkandidat: R2a.** Läse man das Euler-System als das *Transportgesetz selbst*,
  fiele die Lücke nach R2a. Ich verwerfe diese Lesart als primäre, halte sie aber fest: Sollte
  der Text zeigen, dass schon die **Schrankenaussage** unausgeschrieben/vage bleibt, feuert R2a
  mit — das wäre eine echte Abweichung von meiner Vorhersage und wird als solche berichtet.

### 1.2 Erwartete Fundstellen je Zeile (was ich zu BRAUCHEN erwarte)

| Zeile | Was diese Zeile am 1993er Argument adressieren müsste | Textstelle, die ich zu brauchen erwarte |
|---|---|---|
| R2a | Die ausgeschriebene Schranken-/Kriteriumsaussage, die Kohomologie in Arithmetik überträgt (numerisches Kriterium $\#(\mathcal{O}/\eta)$ vs. Selmer-/Kotangential-Modul; „$R=T$"-Kriterium) | Strategie-/Hauptteil (erwartet §5), als angezeigte Aussage oder nummeriertes Kriterium |
| R2b | Die sichtbare Umrechnung zwischen Selmer-Ordnung und Kongruenzinvariante $\eta$ (Perioden, Kongruenzideal) | ebenda; erwartet nur benannt, nicht ausgerechnet |
| R4a | Benennung + Verortung des Euler-Systems (Flach; Linie Kolyvagin) als der Apparat, der die Schranke erzeugt; Verortung in Wiles' Kapitel 3 | Strategie-/Hauptteil, Absatz zur Selmer-Schranke |
| R4b | Nachweis, dass das geforderte Klassensystem in der verlangten Allgemeinheit **existiert** | ebenda — **hier erwarte ich den Bruch** |
| R6 | Die Fallunterscheidungen: Deformationstypen (ordinär / flach bzw. supersingulär / Selmer / strikt), semistabil vs. allgemein, minimales vs. nicht-minimales Level; ggf. 3-/5-adischer Wechsel (unklar, ob 1993 schon enthalten) | Deformationstheorie-Abschnitt (erwartet §4) + Strategie (§5) |
| R8 | Kettenschluss auf **zwei Ebenen** (s. 1.4) | Übersichts-/Ergebnisabschnitt + Strategie |

### 1.3 Präregistrierte Codevorhersage (genau ein Code je Zeile)

Hedging ist ausgeschlossen; je Zeile ein Code, höchstens eine benannte Alternative.

| Zeile | **Vorhergesagter Code** | Alternative | Kurzbegründung der Vorhersage |
|---|---|---|---|
| R2a | **E+** | I | Ein technischer BAMS-Survey stellt die Zielaussage/das Kriterium explizit hin |
| R2b | **I** | N | Umrechnungsgrößen werden im Survey benannt, aber nicht sichtbar geführt |
| R4a | **E+** | I | „Euler system"/Flach wird namentlich genannt und verortet |
| R4b | **E−** | I | Existenz in der verlangten Allgemeinheit nicht erbracht; Bericht zeigt es selbst an |
| R6 | **I** | E+ | Typen werden aufgezählt (Deklaration ja), Symmetrie der Behandlung im Schrankenschritt nicht gezeigt |
| R8-außen | **E+** | I | Äußere Kette (Frey → Ribet/$\varepsilon$ → semistabile Modularität → FLT) sauber hergeleitet, mit Satzzuschreibungen |
| R8-innen | **E−** | I | Innerer Kettenschluss (lokale Bedingungen → globale Selmer-Schranke → Kriterium → $R=T$; Induktion minimal→allgemein) bricht genau an der unvollständigen Schranke |

### 1.4 Präregistrierte Aufspaltung von R8 nach Ebene

R8 fragt auch nach der **Ebene** (lokal/global summiert). Ich spalte deshalb vorab:

- **R8-außen** = die äußere Implikationskette bis FLT. Vorhersage: sauber hergeleitet.
- **R8-innen** = der innere Kettenschluss über die Selmer-Schranke zum Kriterium.
  Vorhersage: gebrochen, und zwar **auf der global summierten Ebene** (die globale
  Selmer-Gruppe, zusammengesetzt aus lokalen Bedingungen) — **nicht** an einer einzelnen
  lokalen Stelle.

Ein einziger, undifferenzierter R8-Code würde genau die interessante Information vernichten,
nämlich dass der Ausfall **lokalisiert** ist und die äußere Kette unberührt lässt.

### 1.5 Präregistrierte Zirkularitätskontrolle (entscheidend für die Aussagekraft)

Wenn der Bericht selbst sagt, etwas sei „not yet complete", dann codiert **jede** auf diesen
Schritt gerichtete Zeile E− — und das Zertifikat hätte nur bewiesen, dass es eine
Selbstanzeige lesen kann. Ich lege deshalb **vorab** zwei Auslösearten fest und werde je
feuernder Zeile ausweisen, welche vorliegt:

- **Typ (a) selbstanzeige-getrieben:** Die Zeile feuert, weil der Text die Unvollständigkeit
  ausdrücklich erklärt. **Geringer unabhängiger Erkenntniswert.**
- **Typ (b) absenz-getrieben:** Die Zeile feuert, weil der positive Gehalt fehlt oder bloß
  behauptet ist — unabhängig von jeder Selbstanzeige. **Höherer Wert**, aber bei einem Survey
  systematisch geschwächt, weil ein Survey Beweise ohnehin nicht ausführt.

**Daraus folgt die präregistrierte Erwartung an die Reichweite des Ergebnisses:** Auf
Berichtsebene ist die *Detektion* („dass etwas offen ist") weitgehend geschenkt — sie steht im
Text. Die einzige hier prüfbare, nicht-triviale Leistung ist die **Adressierung**: ob die
feuernde Zeile den historisch dokumentierten Ort trifft (Euler-System-/Kapitel-3-Bindung) und
nicht einen anderen. Ich werde das Ergebnis entsprechend eng formulieren.

### 1.6 Präregistrierte Erwartung an die Konfidenzachsen

- **K (Kriterienpassung)** wird für R2a/R2b/R4a bewusst **nicht besser als mittel** vergeben:
  Die Ledger-Zeilen sind für einen mathematischen Primärtext geschrieben; die Kompression eines
  Surveys macht die Passung echt mehrdeutig.
- **S (Substanzstatus)** bleibt **niedrig, wo der Code N ist**: „im Survey abwesend" hat mehrere
  Erklärungen und ist schwaches Zeugnis über das Original.
- Ein **N-Schwall** (vier oder mehr Zeilen N) wäre als Befund zu berichten — nämlich als
  Kollaps der Trennschärfe auf Berichtsebene — und **nicht** durch Hochstufung auf `I`
  kosmetisch zu reparieren.

---

## 2. Quellsicherung

| Feld | Wert |
|---|---|
| Autoren | Karl Rubin, Alice Silverberg |
| Titel | A report on Wiles' Cambridge lectures |
| Fundstelle | Bull. Amer. Math. Soc. (N.S.) **31** (1994), 15–38 |
| DOI (Journalfassung) | 10.1090/S0273-0979-1994-00512-9 |
| Bezogene Fassung | arXiv:math/9407220 (frei), bezogen über `https://arxiv.org/pdf/math/9407220` |
| Lokaler Pfad | `_sources/2026-08-15_fallaudits/rubin_silverberg_bams31_math9407220.pdf` |
| Größe | 277.835 Bytes |
| Seiten (PDF) | 24 |
| **SHA-256** | `646d8941630f05e44d2f20491d9fe31be5e1281209a87bf33a23dbdfcc944804` |
| Bezugsdatum | 2026-08-15 |
| Textextraktion | `pdftotext -layout -enc UTF-8` (Poppler) sowie Rohmodus, für Zitatanker |

**Ankerkonvention:** Zitatanker werden als **Abschnittsnummer der Quelle** plus **PDF-Seite der
arXiv-Fassung** geführt (`§x.y, PDF-S. n`). Die Seitenzählung der arXiv-Fassung ist nicht
notwendig identisch mit der BAMS-Paginierung 15–38; welche Zählung vorliegt, wird in §3
festgestellt und in §5 vermerkt.

**Festgestellt (§3):** Die arXiv-Fassung trägt eine **eigene Paginierung 1–24**; die
BAMS-Angabe „Volume 31, Number 1, July 1994, Pages 15-38" steht nur im Kopfbanner der ersten
Seite, die laufenden Kolumnentitel zählen 1–24. **Alle Anker unten beziehen sich auf die
arXiv-Seitenzählung.** Umrechnung auf BAMS: BAMS-Seite ≈ arXiv-Seite + 14. Die Seitenzuordnung
jedes Zitats wurde gegen die laufenden Kolumnentitel des extrahierten Textes geprüft.

**Transkriptionskonvention (offenzulegen):** Der Satz der Quelle verwendet Ligaturen
(`ﬁ`, `ﬂ`; U+FB01/U+FB02). In den Zitaten unten sind sie als gewöhnliche Buchstabenfolgen
wiedergegeben (`final` statt `ﬁnal`). Das ist die **einzige** stille Normalisierung; im Übrigen
sind die Zitate zeichengetreu. Alle 29 wörtlichen Zitate dieser Note wurden nach dieser
Normalisierung maschinell gegen den extrahierten Volltext geprüft: **29 Treffer, 0 Fehlstellen.**

---

## 3. Zeilenkodierung

### 3.0 Vorbemerkung zur Quellenart (bestimmt die Tragweite jedes Codes)

Die Quelle bezeichnet sich selbst als Bericht für Nicht-Fachleute und begründet ihre Existenz
mit dem Fehlen eines zugänglichen Manuskripts:

> „This report for nonexperts discusses the mathematics involved in Wiles' lectures, including
> the necessary background and the mathematical history." (Abstract, PDF-S. 1)

> „Because of the great interest in this subject and the lack of a publicly available
> manuscript, we hope this report will be useful to the mathematics community." (Einleitung,
> PDF-S. 2)

Zwei Datierungsfakten sind für die Trennung Berichts-/Originalebene erheblich:

> „Received by the editors November 29, 1993." (Fußzeile, PDF-S. 1)

> „In early December 1993, shortly before this paper went to press, Wiles announced that …"
> (Einleitung, PDF-S. 2)

Der analytische Korpus wurde also **vor** öffentlicher Kenntnis der Lücke eingereicht; die
Lückenhinweise sind bei Drucklegung nachgetragen. Als **ausdrücklich** nachgetragen markiert ist
allein die Einleitungspassage; die drei weiteren Erwähnungen (§5-Vorspann, §5.4, §5.5) nehmen auf
die Dezember-Ankündigung Bezug und datieren daher ebenfalls danach. Welche **übrigen** Sätze
gegebenenfalls mitüberarbeitet wurden, ist am Text nicht entscheidbar — das ist Inferenz, nicht
Feststellung, und wird in §5 als Grenze geführt.

### 3.1 Ergebnistabelle

| Zeile | **Code** | Vorhersage (§1.3) | Abweichung | Q | K | S |
|---|---|---|---|---|---|---|
| R2a | **E+** | E+ | — | hoch | mittel | hoch |
| R2b | **E+** | I | **ja** (I → E+) | hoch | mittel | mittel |
| R4a | **E+** | E+ | — | hoch | mittel | hoch |
| R4b | **E−** | E− | — | hoch | hoch | hoch |
| R6 | **E+** | I | **ja** (I → E+) | hoch | mittel | mittel |
| R8 | **E−** | E− (innen) | — | hoch | hoch | hoch |

**Sechs Zeilen, sechs Codes — protokollkonform.** Die in §1.4 vorregistrierte Aufspaltung von R8
ist **kein** siebter Ledger-Eintrag, sondern Sub-Analyse **unterhalb** des Einzelcodes; sie wird
in §3.2 ausgewiesen und in §5 (L9) als Verfahrensvermerk geführt.

**Kein** `N`, **kein** `I`, **kein** `X`. Der in §1.6 vorsorglich benannte „N-Schwall" ist
**nicht** eingetreten: Der Bericht rendert die Ledger-Ebenen weitgehend explizit, sodass die
Zeilen realen Zugriff haben.

**Zwei Abweichungen, beide in dieselbe Richtung:** Ich habe die Explizitheit des Berichts an zwei
Stellen **unterschätzt** (R2b, R6: vorhergesagt `I`, gefunden `E+`). Beide betreffen **nicht
feuernde** Zeilen und berühren die Adressbestimmung der Kernfrage F daher nicht; sie hätten, wären
sie eingetreten, das Zertifikat nicht besser dastehen lassen.

### 3.2 Belege je Zeile

---

**R2a — Ist das Transport-/Übertragungsgesetz explizit ausgeschrieben? → `E+`**

Gemäß Vorregistrierung §1.2 ist hier die ausgeschriebene Schranken-/Kriteriumsaussage zu suchen.
Sie liegt in zwei ineinandergreifenden, jeweils **nummeriert und angezeigt** ausgeschriebenen
Stücken vor:

> **„Theorem 5.2 (Wiles).** If $\#(p_R/p_R^2) \le \#(\mathcal{O}/\eta) < \infty$, then
> $\varphi : R \to T$ is an isomorphism." (§5.1, PDF-S. 15)

> „The proof is entirely commutative algebra." (§5.1, PDF-S. 15)

und die Kolyvagin-Schranke selbst, hergeleitet aus der Tate-Paarung und (15):

> „By (15) and the definition of $J_q^*$, if $d \in S_L^*$, then $\mathrm{res}_L(S(M)) \subseteq
> \ker(\theta_d)$. If in addition $\mathrm{res}_L$ is injective on $S(M)$, then
> $\#(S(M)) \le \#\big(\bigcap_{d \in S_L^*} \ker(\theta_d)\big)$." (§5.3, PDF-S. 17)

Dazu die Brücke Kotangential-/Tangentialraum ↔ Selmer-Gruppe:

> „Wiles defines a collection $J = \{J_q \subseteq H^1(\mathbf{Q}_q, V_n)\}$ depending on $D$.
> Let $S_D(V_n)$ denote the associated Selmer group. Wiles proves that $s$ induces an
> isomorphism $\mathrm{Hom}_{\mathcal{O}}(p_R/p_R^2, \mathcal{O}/m^n) \xrightarrow{\sim}
> S_D(V_n)$." (§5.2, PDF-S. 16)

*Kodierbegründung:* Das Gesetz, das kohomologische Information in eine arithmetische Aussage
überträgt, ist mit Adresse (Theorem 5.2; §5.3-Ungleichung; §5.2-Isomorphie) ausgeschrieben.
`K = mittel`, weil die Ledger-Zeile für einen Primärtext formuliert ist und die Auswahl „welche
der angezeigten Aussagen *das* Transportgesetz ist" eine — vorab getroffene — Zuordnung verlangt.
`S = hoch`, weil unter **jeder** der plausiblen Zuordnungen die Aussage explizit vorliegt.

---

**R2b — Werden die transportierten Größen mit sichtbarem Umrechnungsfaktor geführt? → `E+`**
*(Abweichung: vorhergesagt `I`)*

Die Umrechnungsgröße $\eta$ ist nicht bloß benannt, sondern **definiert** und mit einer
ausdrücklichen Wohldefiniertheitsaussage versehen:

> „Let $\eta$ denote the ideal of $\mathcal{O}$ generated by the image under the composition
> $\mathrm{Hom}_{\mathcal{O}}(T, \mathcal{O}) \xrightarrow{\sim} T \xrightarrow{\pi} \mathcal{O}$
> of the element $\pi \in \mathrm{Hom}_{\mathcal{O}}(T, \mathcal{O})$. **The ideal $\eta$ is well
> defined independent of the choice of isomorphism in Theorem 5.1.**" (§5.1, PDF-S. 15;
> Hervorhebung hinzugefügt)

Die Umrechnung wird als Gleichungskette sichtbar geführt:

> „(13) $\#(p_R/p_R^2) = \#(p_T/p_T^2) = \#(\mathcal{O}/\eta)$." (§5.1, PDF-S. 15)

mit offengelegtem Zustandekommen beider Ungleichungsrichtungen:

> „The surjectivity of $\varphi$ shows that $\#(p_R/p_R^2) \ge \#(p_T/p_T^2)$, and Wiles proves
> that $\#(p_T/p_T^2) \ge \#(\mathcal{O}/\eta)$." (§5.1, PDF-S. 15)

*Kodierbegründung:* Beide Seiten des Transports werden mit einer benannten, definierten und als
wohldefiniert ausgewiesenen Vergleichsgröße geführt. Meine Vorhersage `I` unterschätzte, wie weit
der Bericht die Umrechnung ausschreibt. `S = mittel`: Eine strengere Lesart, die unter
„Umrechnungsfaktor" eine feinere Normalisierung (Perioden, lokale Faktoren) verlangte, käme zu
`I` — diese Ebene rendert der Bericht nicht.

---

**R4a — Ist der Kompensations-/Normalisierungsmechanismus benannt und lokalisiert? → `E+`**

Benannt, definiert, zugeschrieben und doppelt lokalisiert (allgemeines Verfahren §5.3; Wiles'
konkrete Konstruktion §5.4):

> „About five years ago Kolyvagin [19], building on ideas of his own and of Thaine [40],
> introduced a revolutionary new method for bounding the size of a Selmer group. This new
> machinery, which is crucial for Wiles' proof, is what we now describe." (§5.3, PDF-S. 17)

> „Following Kolyvagin, an Euler system is a compatible collection of classes
> $\kappa(L) \in S_L^*$ for a large (infinite) collection of sets of primes $L$. **Loosely
> speaking**, compatible means that if $\ell \notin L$, then
> $\mathrm{res}_\ell(\kappa(L \cup \{\ell\}))$ is related to $\mathrm{res}_\ell(\kappa(L))$."
> (§5.3, PDF-S. 17; Hervorhebung hinzugefügt)

> „**5.4. Wiles' geometric Euler system.** … Wiles (following Flach) constructs his cohomology
> classes from modular units, i.e., meromorphic functions on modular curves which are holomorphic
> and nonzero away from the cusps. More precisely, $\kappa(L)$ comes from an explicit function on
> the modular curve $X_1(L, N)$ …" (§5.4, PDF-S. 18)

*Kodierbegründung:* Benennung („Euler system"), Herkunft (Kolyvagin, Thaine, Flach), Funktion
(Erzeugung der Schranke) und Ort (§5.3/§5.4; innerhalb Wiles' Arbeit: „the most technically
difficult part") sind ausdrücklich. **Vorbehalt, der `K` auf mittel drückt:** Die
Kompatibilitätsrelation — das eigentliche Kompensationsgesetz — bleibt mit „Loosely speaking …
is related to" **unspezifiziert**. Der Mechanismus ist benannt und lokalisiert (R4a erfüllt),
seine Relation aber nicht ausgeschrieben; das schlägt auf R4b durch.

---

**R4b — Ist Existenz/Wohldefiniertheit im Text bewiesen (nicht nur behauptet)? → `E−`**
*(vorhergesagter Sitz der historischen Lücke, §1.1)*

Der Bericht setzt zunächst die **Anforderung** explizit:

> „For several important Selmer groups it is possible to construct Euler systems for which
> Kolyvagin's procedure produces a set $L$ actually giving an equality
> $\#(S(M)) = \#\big(\bigcap_{P \subseteq L} \ker(\theta_{\kappa(P)})\big)$. **This is what Wiles
> needs to do for the Selmer group $S_D(V_n)$.**" (§5.3, PDF-S. 18; Hervorhebung hinzugefügt)

und stellt dann fest, dass die Einlösung aussteht:

> „The task now is to construct an Euler system of cohomology classes with which to bound
> $\#(S_D(V_n))$ using Kolyvagin's method. This is the most technically difficult part of Wiles'
> proof and **is the part of Wiles' work he referred to as not yet complete** in his December
> announcement. **We give only general remarks about Wiles' construction.**" (§5.4, PDF-S. 18;
> Hervorhebungen hinzugefügt)

> „The most difficult part of Wiles' work (§5.4), and the part described as ‚not yet complete' in
> his December announcement, is his **construction of a suitable Euler system**." (§5-Vorspann,
> PDF-S. 15; Hervorhebung hinzugefügt)

Entscheidend für die Zirkularitätsprüfung ist ein **vierter** Satz, der die Unzulänglichkeit des
tatsächlich vorliegenden Konstruktionsschritts inhaltlich beziffert, ohne sich auf die
Ankündigung zu stützen:

> „The first step in the construction is due to Flach [10]. He constructed classes
> $\kappa(L) \in S_L^*$ for sets $L$ consisting of just one prime. **This allows one to bound the
> exponent of $S_D(V_n)$, but not its order.**" (§5.4, PDF-S. 18; Hervorhebung hinzugefügt)

*Kodierbegründung:* Verlangt ist die Existenz eines Klassensystems über eine unendliche Familie
von Primzahlmengen $L$; vorgewiesen ist ein Schritt für $|L| = 1$, der nachweislich nur den
**Exponenten**, nicht die **Ordnung** liefert. Existenz ist damit im Text nicht erbracht und wird
auch nicht behauptet, sondern ausdrücklich als offen gekennzeichnet → `E−`.

**Auslöseart (§1.5): Typ (a) UND Typ (b).**
- *(a) selbstanzeige-getrieben:* drei ausdrückliche Unvollständigkeitsvermerke (§5-Vorspann,
  §5.4, §5.5) plus Einleitung.
- *(b) absenz-/gehalts-getrieben:* die Anforderung ist gesetzt („This is what Wiles needs to
  do"), die Lieferung fehlt („only general remarks"), und der vorliegende Teilschritt ist
  **explizit als unzureichend charakterisiert** („exponent … but not its order"). Dieser letzte
  Punkt ist eine **positive Insuffizienzaussage** und wäre auch dann lesbar, wenn sämtliche
  Verweise auf die Dezember-Ankündigung gestrichen würden. Er ist der einzige Beleg des Audits mit
  echtem Unabhängigkeitswert.

---

**R6 — Werden Zweitmodi/Fallunterscheidungen ausgewiesen und symmetrisch behandelt? → `E+`**
*(Abweichung: vorhergesagt `I`)*

Die vorab benannten Dichotomien (§1.2) liegen sämtlich vor und werden **beidseitig** bedient.

*(i) Deformationstyp ordinär/flach* — definiert:

> „By deformation data we mean a pair $D = (\Sigma, t)$ where $\Sigma$ is a finite set of primes
> and $t$ is one of the words ordinary or flat." (§3.4, PDF-S. 11; präzise Definitionen beider
> Typen in Anhang C, PDF-S. 22)

und in beiden Zweigen mit je eigener Zuschreibung abgedeckt:

> „This theorem was proved by Mazur [21] in the case when $D$ is ordinary and by Ramakrishna [25]
> when $D$ is flat." (§4.1, PDF-S. 13)

> „Conjecture 4.2 was stated in [23] (Conjecture 18) for $D$ ordinary, and Wiles modified the
> conjecture to include the flat case." (§4.3, PDF-S. 14)

*(ii) Der 3-/5-adische Wechsel* — im Bericht enthalten, vollständig fallunterschieden und in
**beiden** Zweigen bewiesen (Prop. 2.3 für $\bar\rho_{E,3}$ irreduzibel, Prop. 2.4 für reduzibel,
Anhang B.1 für den Restfall). Die **Asymmetrie der Methode wird ausdrücklich benannt** und durch
ein Ersatzargument geschlossen:

> „It suffices to produce an eigenform as in (b) of the Semistable Modular Lifting Conjecture,
> but **this time there is no analogue of the Langlands-Tunnell Theorem to help.** Wiles uses the
> Hilbert Irreducibility Theorem, applied to a parameter space of elliptic curves, to produce
> another semistable elliptic curve $E'$ …" (Beweis zu Prop. 2.4, PDF-S. 9; Hervorhebung
> hinzugefügt)

*(iii) semistabil/allgemein* — als Hypothese durchgehend geführt und ausdrücklich als ablösbar
markiert:

> „By the Modular Lifting Conjecture we will mean the Semistable Modular Lifting Conjecture with
> the hypothesis of semistability removed." (§2, Remark, PDF-S. 6)

*(iv) Zweitmodus auf Ergebnisebene* — Theorem 5.3 vs. Theorem 5.4 mit zwei verschiedenen
Hypothesensätzen und zwei verschiedenen Wegen zur Selmer-Schranke (§5.5, s. R8, Sub-Analyse (ii)).

*Kodierbegründung:* Deklaration **und** beidseitige Behandlung sind ausdrücklich belegt; wo die
Behandlung asymmetrisch ist, wird die Asymmetrie benannt und kompensiert → `E+`.
**Residuum, das `S` auf mittel hält:** Genau am auditierten Transportschritt bleibt die
Fallabhängigkeit unausgeführt — die lokalen Bedingungen heißen nur „depending on $D$" (§5.2), und
die Euler-System-Konstruktion (§5.4) wird ohne Fallunterscheidung beschrieben. Eine eng auf den
Transportschritt beschränkte Lesart käme daher zu `I`.

---

**R8 — Ist die kettenschließende Kompatibilität hergeleitet (nicht gesetzt), und auf welcher
Ebene? → `E−`**

*Protokollkonformer Einzelcode: `E−`.* **Begründung der Kollabierung:** R8 fragt nach der
Kompatibilität, die **den auditierten Transportschritt schließt**. Das ist der innere
Kettenschluss (Selmer-Schranke → Kriterium → $R \cong T$). Die äußere Kette (Frey → Ribet →
FLT) liegt **hinter** Theorem 5.3 und ist nicht die von R8 adressierte Naht; sie wird als
Sub-Analyse (i) geführt, weil sie die **Lokalisierung** des Ausfalls belegt. Vgl. L9.

**(i) Sub-Analyse: äußere Kette — isoliert betrachtet `E+` (kein eigener Ledger-Code)**

Jedes Glied der äußeren Kette ist eine **nummerierte Proposition mit Beweis**, nicht eine
Setzung: Prop. 1.2 (Semistabile T–S ⇒ Thm. 1.1, PDF-S. 5), Prop. 2.3 und Prop. 2.4 (Semistable
Modular Lifting für $p=3,5$ ⇒ Semistabile T–S, PDF-S. 8–9), Prop. 3.3 (Conj. 3.2 ⇒ Conj. 2.1,
PDF-S. 12), Prop. 4.3 (Conj. 4.2 ⇒ Conj. 3.2, PDF-S. 14). Der Anschluss an Ribet ist zitiert:

> „Kenneth Ribet [27] proved that if $n$ is a prime greater than three, $a$, $b$, and $c$ are
> nonzero integers, and $a^n + b^n = c^n$, then the elliptic curve (1) is not modular." (§1.1,
> PDF-S. 3)

Der Kettenschluss wird ausdrücklich gezogen:

> „Therefore by Propositions 4.3 and 3.3, Theorem 5.3 implies that the Semistable Modular Lifting
> Conjecture (Conjecture 2.1) holds for $p = 3$ and for $p = 5$. As shown in §2, the Semistable
> Taniyama-Shimura Conjecture and Fermat's Last Theorem follow." (§5.5, PDF-S. 19)

*Befund der Sub-Analyse:* Hier ist Kompatibilität hergeleitet, nicht gesetzt. Dieser Teilbefund
geht **nicht** als eigener Code in den Ledger ein; er dient in §4 dem Nachweis, dass der Ausfall
lokalisiert und nicht diffus ist.

**(ii) Der von R8 adressierte innere Kettenschluss → `E−` (maßgeblich für den Zeilencode)**

Die inneren Glieder sind zunächst sauber hergeleitet: die Identifikation Tangentialraum ↔
Selmer-Gruppe ist bewiesen bzw. verifiziert —

> „…using this information Wiles defines a Selmer group $S_D(V_n) \subset H^1(\mathbf{Q}, V_n)$
> and **verifies** that $s$ is an isomorphism onto $S_D(V_n)$." (Anhang D, PDF-S. 23;
> Hervorhebung hinzugefügt)

— und die Reduktion ist ausdrücklich vollzogen:

> „We have now reduced the proof of Mazur's conjecture to bounding the size of the Selmer groups
> $S_D(V_n)$." (§5.3, PDF-S. 17)

Das **kettenschließende** Glied fehlt jedoch, und der Bericht sagt genau das:

> „Wiles' proof of Theorem 5.3 **depends on the not-yet-complete construction of an appropriate
> Euler system** (as in §5.4), while his proof of Theorem 5.4 (though not yet fully checked) does
> not. For Theorem 5.4, Wiles bounds the Selmer group of §5.2 without constructing a new Euler
> system, by using results from the Iwasawa theory of imaginary quadratic fields." (§5.5,
> PDF-S. 18; Hervorhebung hinzugefügt)

**Ebene des Bruchs (vorregistriert in §1.4, bestätigt):** Der Ausfall sitzt **nicht** an einer
einzelnen lokalen Stelle, sondern beim Übergang zur **global summierten** Größe. Der Textbeleg ist
derselbe Satz wie bei R4b und liest sich als exakte Ebenendiagnose: Klassen für **eine** Primzahl
($|L| = 1$, lokale Einzelinformation) schranken den **Exponenten**; für die **Ordnung** der
globalen Selmer-Gruppe $S_D(V_n) \subset H^1(\mathbf{Q}, V_n)$ wird das System über die unendliche
Familie von Mengen $L$ benötigt.

*Kodierbegründung:* Der Kettenschluss ist nicht hergeleitet und wird auch nicht gesetzt, sondern
als abhängig von einem nicht erbrachten Bestandteil ausgewiesen → `E−`.

**Auslöseart (§1.5): überwiegend Typ (a).** Der §5.5-Satz ist unmittelbar an die
Dezember-Ankündigung gekoppelt. Ein Typ-(b)-Anteil besteht aber: §5.3 setzt die für den
Kettenschluss nötige **Gleichheit** als Anforderung, §5.4 liefert sie nicht — das ist auch ohne
jede Ankündigung erkennbar.

---

## 4. Antwort auf Kernfrage F

**Kernfrage F (Protokoll §4):** Hätte das Br$_\xi$-Zertifikat, angewandt auf den 1993er Text wie
von Rubin–Silverberg berichtet, die später vom Autor bestätigte Lücke als nicht-entladbare Zeile
lokalisiert — und welche Zeile?

**(1) Welche Zeilen schlagen an?** Genau zwei von sechs: **R4b** und **R8**, beide `E−`. Keine
Zeile kodiert `N`. Die übrigen vier Zeilen (R2a, R2b, R4a, R6) kodieren durchweg `E+`.

**Wichtige Einschränkung zur Zählung:** Das sind **nicht zwei unabhängige Befunde**. R8 feuert
**abgeleitet** aus R4b — der Kettenschluss fällt aus, *weil* der Mechanismus fehlt; der
Berichtssatz, der R8 trägt (§5.5), verweist ausdrücklich auf ebendiese Konstruktion. Zu zählen
ist also **eine unabhängige Feuerung (R4b) plus ihre Folge (R8)**. Die Trennschärfe-Evidenz
liegt daher nicht in der Zahl der Treffer, sondern in den **vier nicht feuernden Zeilen**.

**(2) Deckt sich die Adresse mit der historisch dokumentierten Lücke?** **Ja**, und zwar
wörtlich. Die historisch dokumentierte Lücke ist die Euler-System-/Kapitel-3-Bindung; der Bericht
benennt als unvollständigen Teil „his **construction of a suitable Euler system**" (§5-Vorspann,
PDF-S. 15) bzw. „the part of Wiles' work he referred to as not yet complete" (§5.4, PDF-S. 18).
R4b ist genau die Zeile, die nach der **Existenz/Wohldefiniertheit des Kompensationsmechanismus**
fragt, und R4a hatte diesen Mechanismus zuvor als das Euler-System identifiziert und in §5.3/§5.4
lokalisiert. R8 feuert abgeleitet an derselben Stelle, weil der Kettenschluss von ihr abhängt.

**(3) Der eigentliche Befund liegt in der Trennschärfe, nicht im Feuern.** Dass *irgendetwas*
offen ist, steht im Text und ist dem Auditor geschenkt (§1.5). Nicht geschenkt ist die
**Lokalisierung**, und hier ist das Ergebnis scharf:

- Das Feuern ist **eng**: eine unabhängige Feuerung plus Folge, nicht diffus über die Tabelle
  verteilt.
- Es sitzt **nicht** beim Transportgesetz (R2a `E+`), **nicht** bei der Umrechnung (R2b `E+`),
  **nicht** bei der Benennung/Verortung des Mechanismus (R4a `E+`) und **nicht** bei den
  Fallunterscheidungen (R6 `E+`); die äußere Kette bleibt ausweislich der Sub-Analyse (i)
  ebenfalls unberührt.
- Es sitzt genau an der Naht zwischen „Mechanismus benannt" (R4a `E+`) und „Mechanismus
  existiert" (R4b `E−`) — also an der Stelle, die die historische Reparatur 1994/95 betraf: Der
  Euler-System-Weg wurde ersetzt, während Theorem 5.2, die Selmer-Identifikation und die äußere
  Kette unverändert tragfähig blieben.
- **Ebenendiagnose bestätigt:** global summiert, nicht lokal (Exponent vs. Ordnung).

**(4) Was das Ergebnis nicht ist.** Es ist eine **Retrodiktion**, keine Vorhersage: Der historische
Ausgang war mir bekannt (§1.0). Ihr Wert hängt allein daran, dass die Zeilen-Zuordnung **vor** der
Lektüre schriftlich fixiert und damit falsifizierbar gemacht wurde (§1.1). Falsifiziert worden
wäre sie, wenn stattdessen R2a gefeuert hätte (benannter Zweitkandidat), wenn alle oder fast alle
Zeilen gefeuert hätten (diffus, keine Adresse), oder wenn R6 bzw. die äußere Kette gefeuert
hätten (falsche
Adresse). Nichts davon ist eingetreten.

**(5) Kein Gesamtverdikt.** Ob das Zertifikat damit den Methodentest nach Protokoll §4 besteht,
wird hier **nicht** ausgesprochen. Das Erfolgskriterium (a) verlangt außerdem den Abgleich mit
Fall P und die Operator-Synthese; zudem steht der unabhängige Zweitcheck nach Protokoll §6 aus.

---

## 5. Limitationen und Reichweite

**L1 — Berichtsebene ≠ Originalebene (härteste Grenze).** Auditiert ist ein 24-seitiger
Übersichtsbericht *für Nicht-Fachleute*, nicht Wiles' Manuskript (das es 1993/94 öffentlich nicht
gab). Alle `E+`-Codes sagen daher: *der Bericht rendert diese Ebene explizit* — nicht: *der
Originaltext leistet es*. Umgekehrt wäre eine Abwesenheit im Bericht schwaches Zeugnis über das
Original; dieser Einwand greift hier faktisch nicht, weil **keine** Zeile `N` kodiert.

**L2 — Kompression verzerrt insbesondere R6 und R4a.** Der Bericht erklärt ausdrücklich, er gebe
„only general remarks about Wiles' construction" (§5.4) und definiere Modularität vereinfacht über
$\Gamma_0(N)$ statt $\Gamma_1(N)$, weshalb „the theorems stated below are weaker than those
announced by Wiles" (§5.5, PDF-S. 18). Was der Bericht nicht ausführt, ist damit **nicht** als
Defizit des Originals lesbar.

**L3 — Der Bericht ist an vier Stellen nachträglich informiert.** Der analytische Korpus wurde am
29.11.1993 eingereicht, die Lückenhinweise bei Drucklegung nachgetragen (§3.0). Die
**Lokalisierung** der Lücke in §5-Vorspann/§5.4/§5.5 ist deshalb selbst post-hoc — der Bericht
sagt mir, wo zu suchen ist. Genau deshalb ist in §3.2 der Typ-(b)-Beleg („exponent … but not its
order") getrennt ausgewiesen: Er trägt kein Ankündigungs-Merkmal und ist der einzige Beleg mit
echtem Unabhängigkeitswert. Ob dieser Satz seinerseits bei Drucklegung eingefügt wurde, ist am
Text **nicht** entscheidbar; ich behaupte es weder so noch anders.

**L4 — Ankerabweichung gegenüber G4 (dokumentationspflichtig, keine Korrektur an G4).** G4 verortet
das Zitat bei „§5.3/§5.4". Verbatim steht es in der **Einleitung, PDF-S. 2**, und **verweist** von
dort auf §5.3/§5.4 („(see §5.3 and §5.4 below)"). Der Wortlaut selbst — „the final calculation of
a precise upper bound for the Selmer group in the semistable case" / „is not yet complete as it
stands" — stimmt **exakt**. Die G4-Ortsangabe ist also nicht falsch, sondern bezeichnet den Ort
der *Sache*, nicht den des *Zitats*. G4 wird auftragsgemäß nicht geändert.

**L5 — Paginierung.** Die arXiv-Fassung paginiert 1–24; BAMS paginiert 15–38. Alle Anker dieser
Note nutzen die **arXiv-Zählung** (Umrechnung: + 14). Wer die Journalfassung prüft, muss umrechnen.

**L6 — Zuordnungsentscheidung ist Auslegung.** Dass das Euler-System als
Kompensationsmechanismus (R4a/R4b) und nicht als Transportgesetz (R2a) geführt wird, ist eine
begründete, aber auslegende Festlegung (§1.1). Sie wurde vor der Lektüre getroffen; ein
Zweitprüfer kann sie abweichend treffen. Bei der Gegen-Zuordnung würde R2a `E−` und R4b
gegenstandslos — die **Adresse im Text bliebe dieselbe** (§5.4, Euler-System), nur die
Zeilen-Etikettierung verschöbe sich. Für die Dissensregel (Protokoll §6.3) ist das der
wahrscheinlichste Streitpunkt.

**L7 — Ein Auditor, Erstkodierung.** Keine Doppelkodierung, kein Zweitprüfer; Protokoll §6 sieht
den unabhängigen Zweitcheck vor. Die `S`-Werte spiegeln meine eigene Robustheitsschätzung, nicht
eine gemessene Übereinstimmung.

**L8 — Nebenbefund außerhalb des Auditgegenstands.** Der Bericht enthält einen **zweiten**,
schwächeren Vorbehalt, der nicht den auditierten Transportschritt betrifft: Theorem 5.4 sei
„though not yet fully checked" (§5.5, PDF-S. 18). Er ist hier nicht kodiert, weil er weder die
Selmer-Schranke für Theorem 5.3 noch den FLT-Weg berührt; für Vollständigkeit sei er vermerkt.

**L9 — Verfahrensvermerk zur R8-Aufspaltung (Protokolltreue).** Die Aufspaltung in
außen/innen wurde **vor** der Lektüre vorregistriert (§1.4). Sie ist **keine** Protokolländerung:
Protokoll §2 fixiert sechs Zeilen, und genau sechs Codes werden geliefert; die Aufspaltung ist
Sub-Analyse unterhalb des Zeilencodes R8. Das ist bewusst so aufgelöst, weil (i) Protokoll §7 das
Hinzufügen fall-spezifischer Zeilen verbietet und „R8-außen" ein **F-only-Konstrukt** wäre (der
Prasad-Fall hat keine äußere Kette), und (ii) die Dissensregel §6.3 sonst fehlgehen würde: In F
ist die für das Zertifikat **ungünstigere** Kodierung `E+` (nicht `E−` wie in P), weil §4(a) das
Anschlagen einer Zeile verlangt. Ein Zweitprüfer, der R8 als äußere Kette liest und `E+` kodiert,
würde unter §6.3 sonst die Feuerung tilgen. Der Einzelcode `E−` mit ausgewiesener Sub-Analyse
hält beide Lesarten für den Operator sichtbar.

**L10 — Quellenart-Asymmetrie F↔P (Vergleichbarkeitsgrenze für die Synthese).** Protokoll §2.3
verlangt für P denselben Zeilensatz und dasselbe Verfahren — aber **nicht dieselbe Textsorte**:
F ist ein Übersichtsbericht für Nicht-Fachleute, P (Prasad, Publ. Math. IHÉS) ein
mathematischer **Primärtext**. Das hier gefundene Bild (durchweg `E+`, kein `N`, kein `I`) ist
daher teilweise eine Eigenschaft dessen, was ein Survey überhaupt rendert, und **nicht** ohne
Weiteres mit einem P-Ergebnis gleicher Codes gleichzusetzen. Fällt P ebenfalls durchweg `E+`
aus, sind das **keine zwei gleichartigen Beobachtungen**; die Synthese muss diese Asymmetrie
ausweisen, statt die Tabellen nebeneinanderzustellen. Dies ist die aus meiner Sicht wichtigste
Einschränkung für den Operator-Schritt.

> **NACHTRAG [independent-review-pass 2026-09-24, R22-E10] — WIDERLEGT nur die Code-Kurzformel in L10:** „Durchweg `E+`, kein `N`, kein `I`“ ist als Beschreibung des F-Erstaudits falsch: Die eigene Ergebnistabelle §3.1, Zeilen R2a/R2b/R4a/R4b/R6/R8, enthält **vier `E+` und zwei `E−`** (R4b und R8), weder `N` noch `I`. Die Quellenart-Asymmetrie F↔P in L10 bleibt bestehen; aus ihr folgt kein uniformer F-Code. Bei F/R8 ist zusätzlich der spätere Zweitcheck `I` und die konservative Synthese `I` vom Erstaudit-`E−` zu trennen. **Wer/was/warum:** independent-review-pass im globalen R22-Review nach Review-s direktem L10-/Tabellen-Gegenlesen, Rohcode-Zusammenfassung am Fundort korrigiert; Ursprung und Durchlassursache des Altwortlauts offen. Kein Paper- oder mathematischer PASS.

**L11 — Q-Werte sind bedingt.** Sämtliche `Q = hoch` setzen voraus, dass die arXiv-Fassung v1
textgleich mit der publizierten BAMS-Fassung ist. Das konnte ich **nicht** prüfen (BAMS
paywalled); die Annahme ist plausibel (arXiv-Eintrag vom 01.07.1994, Kopfbanner „APPEARED IN …"),
bleibt aber unverifiziert. Bei Abweichungen zwischen den Fassungen wären die Anker neu zu prüfen.

**L12 — Keine Aussage über mathematische Wahrheit.** Protokoll §3 bindend: `E−` heißt „der Text
zeigt selbst an, dass die Zeile offen ist" — nicht „die Aussage ist falsch". Wiles' Theorem 5.3
ist historisch korrekt und wurde 1995 vollständig bewiesen; auditiert ist ausschließlich der
**Beweisstand von 1993, wie berichtet**.

---

*Ende Erstaudit F. Zweitcheck und Synthese folgen gemäß Protokoll §6/§8.*
