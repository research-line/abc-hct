# BCM-AUDIT-P — Erstaudit Fall P (Prasad 1989), V1

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21960476` · Version v0.3 DOI: `10.5281/zenodo.23095881`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-15 · **Auditor:** independent-review-pass (Worker BCM-AUDIT-P, independent-review-pass), <compute-host>
**Bindendes Protokoll:** `_proof-notes/BCM_G3_EVALUATIONSPROTOKOLL_V1_2026-08-15.md` (EINGEFROREN)
**Fallauswahl:** `_proof-notes/BCM_G4_TESTFALL_AUSWAHL_2026-08-15.md` (P = P3 Prasad)
**Rolle:** Erstaudit. Kein Gesamtverdikt über das Br$_\xi$-Zertifikat (Protokoll §8:
Verdikt-Wortlaut ausschließlich in der Operator-Synthese).

---

## 1. Hindsight-Vorregistrierung (Protokoll §2, VOR der Detaillektüre)

> **Nachträglich hinzugefügte Kopfnotiz (keine Inhaltsänderung):** Die Unterabschnitte
> **1.0 bis 1.4 sind gegenüber der Erstfassung wortgleich**; nachträglich eingefügt wurde
> ausschließlich dieser als solcher gekennzeichnete Kasten. Die Erstfassung entstand vor dem
> Download der Quelle; mtime-Nachweis in 2.3.

### 1.0 Nachweis der Reihenfolge

Protokoll §2.2 verlangt, dass der Auditor je Zeile dokumentiert, **welche Textstelle er
ERWARTET zu brauchen, bevor er sie sucht**. Um diese Kontrolle materiell prüfbar statt bloß
behauptet zu machen, wurde dieser Abschnitt 1 als **erste Dateiaktion** auf Platte geschrieben —
**vor** dem Download der Quelle, vor jeder Textextraktion und vor jeder Lektüre. Die
Datei-mtime dieser Erstfassung liegt damit nachweislich vor der mtime des Quell-PDF.

Das weicht von der Schrittnummerierung des Arbeitsauftrags ab (dort: Schritt 1 Quellsicherung,
Schritt 2 Hindsight-Kontrolle). Die Abweichung ist bewusst und geht zugunsten des bindenden
Protokolls: Sie verschärft §2, sie schwächt es nicht. Abschnitt 1 bleibt nach der Lektüre
**unverändert**; alles Nachgetragene steht in den Abschnitten 3–5.

**Wissensbasis dieser Vorregistrierung:** ausschließlich Sekundärwissen über die
Prasad'sche Volumenformel (Struktur der Arbeit, Standardaufbau von Tamagawa-Maß-Rechnungen).
Zum Zeitpunkt des Schreibens war weder das PDF geladen noch eine Zeile des Textes gesehen.

### 1.1 Der auditierte Schritt

Auditiert wird — wie vom Operator instanziiert — der **zentrale lokal-zu-global-Summations-
bzw. Normalisierungsschritt** der Volumenformel: der Übergang von lokal an jeder Stelle $v$
normierten Haar-Maßen zu einem globalen Volumen, samt der produktformel-artigen
Kompatibilität, die diesen Übergang wohldefiniert macht.

Erwartete Grobstruktur der Quelle (Sekundärwissen, ungeprüft): eine frühe Notations-/
Maß-Sektion fixiert die Normalisierung; ein mittlerer Teil berechnet die lokalen Faktoren
(Bruhat–Tits, parahorische Gruppenschemata, Reduktion über dem Restklassenkörper); ein
Hauptsatz montiert daraus das globale Volumen mit Diskriminanten- und L-Funktions-Faktoren.

### 1.2 Erwartungen je Zeile — VOR der Suche notiert

| Zeile | Welche Stelle müsste das adressieren? | Erwartete Fundstelle | Erwartete Kodierung (Prognose) |
|---|---|---|---|
| R2a | Die Volumenformel selbst, als ausgeschriebene Gleichung mit Satznummer — nicht als Beschreibung. Das „Transportgesetz" ist hier: invariante $k$-rationale Differentialform $\omega$ vom Grad dim $G$ $\rightarrow$ lokales Haar-Maß $\omega_v$ an jeder Stelle $\rightarrow$ globales Maß. | Hauptsatz (erwartet in einem mittleren/späteren Abschnitt, Nummer unbekannt) + Maß-Definitionsstelle in der Notations-Sektion. | `E+` — bei einer Volumen*formel* ist die explizite Formel der Existenzgrund des Papers. |
| R2b | Die sichtbaren Umrechnungsfaktoren: lokale Dichten/Faktoren $e(P_v)$ bzw. $q_v^{\dim}/\#\overline{M}_v(\mathfrak{f}_v)$, Diskriminanten-Potenzen $D_k^{\dim G/2}$, $D_\ell$-Faktoren, Werte von Dedekind-/Artin-L-Funktionen. | Lokale Rechnung (Bruhat–Tits-Teil) + Faktorenliste im Hauptsatz. | `E+` — diese Faktoren sind der Inhalt der Formel; sie können nicht implizit bleiben. |
| R4a | Der Kompensationsmechanismus, der die Willkür der Wahl von $\omega$ neutralisiert: die **Produktformel** $\prod_v \lvert\lambda\rvert_v = 1$ für $\lambda \in k^\times$, zusammen mit der selbstdualen/Tamagawa-Normierung inkl. Diskriminantenfaktor. | Notations-/Maß-Sektion, dort wo das Tamagawa-Maß eingeführt wird. | `E+` — benannt und lokalisiert erwartet, weil ohne diese Aussage die Definition nicht trägt. |
| R4b | Der **Beweis** (nicht die Behauptung) der Wohldefiniertheit: dass das globale Maß von der Wahl von $\omega$ unabhängig ist und das Euler-Produkt konvergiert. | Gleiche Stelle wie R4a, ggf. mit Verweis auf Weil, *Adeles and algebraic groups*. | **Offen — der kritische Punkt.** Wenn im Text hergeleitet: `E+`. Wenn per Zitat auf Weil importiert: `I` (dokumentierte Rekonstruktion mit ausgewiesener Prämisse). Ich erwarte eher den Zitatweg, weil das in dieser Literatur Standardgut ist. |
| R6 (Wortlaut Protokoll §2: Zweitmodi/Fallunterscheidungen ausgewiesen und **symmetrisch** behandelt) | Erwartete Fallunterscheidungen: (a) Zahlkörper vs. Funktionenkörper; (b) innere vs. äußere Formen / Zerfällungskörper $\ell$; (c) verschiedene Klassen parahorischer bzw. prinzipaler $S$-arithmetischer Untergruppen. | Über die Arbeit verteilt; Rahmen-/Voraussetzungssektion + Fallbehandlung im Hauptteil. | `E+` erwartet, mit Restrisiko einer **Asymmetrie**: der Funktionenkörperfall wird in dieser Literatur oft knapper geführt. Falls knapper, aber vollständig: weiterhin `E+` mit Vermerk; falls Lücke: `I`. |
| R8 (Wortlaut Protokoll §2: kettenschließende Kompatibilität **hergeleitet**, nicht gesetzt — und auf welcher Ebene, lokal/global summiert) | Der Schluss vom Produkt der lokalen Größen auf das globale Volumen. Dieser Schritt braucht als globale Eingabe die **Tamagawa-Zahl** $\tau_k(G)=1$ für einfach zusammenhängende halbeinfache $G$ (Weil-Vermutung; Langlands/Lai/Kottwitz). | Direkt vor/in der Ableitung des Hauptsatzes. | **Zweiter kritischer Punkt.** $\tau=1$ ist mit hoher Wahrscheinlichkeit **per Zitat importiert**, nicht im Text bewiesen. Dann: auf lokaler Ebene `E+`, auf global summierter Ebene `I` mit ausgewiesener Prämisse. Konservative Gesamtkodierung der Zeile: `I`. |

### 1.3 Vorregistrierte Erwartung an das Gesamtbild

Erwartet wird ein Bild, das mit Erfolgskriterium (b) des Protokolls **vereinbar** ist: keine
Zeile `E−`, keine Zeile `N`. Erwartet werden aber **zwei `I`-Kodierungen** (R4b, R8), und zwar
nicht als Mangel, sondern als korrekte Abbildung dessen, was ein Transportschritt *innerhalb
eines etablierten Rahmens* leistet: Er stützt sich an genau zwei Stellen auf global importierte,
per Zitat hereingereichte Ergebnisse (Produktformel-/Tamagawa-Normierung; $\tau=1$).

**Ausdrücklich vorregistriert:** `I` ist nach Protokoll §3 **kein Fehlerbefund** und steht in
§4 (b) **nicht** unter den kritischen Codes. Ein `I` bei R4b/R8 lässt P also bestehen. Ich
protokolliere das hier, damit später nicht der Eindruck entsteht, ich hätte `E+` erzwungen, um
den Kontrollfall passieren zu lassen, oder `E−` konstruiert, um nicht gefällig zu wirken.

### 1.4 Vorregistrierter Vorbehalt zur Zeilensemantik (vor der Lektüre festgestellt)

Bei der Vorbereitung — ebenfalls vor jeder Quellenlektüre — fiel auf, dass die in Protokoll §2
eingefrorenen Formulierungen für **R6 und R8 gegenüber der publizierten Ledger-Familie
vertauscht** sind (Belege in Abschnitt 5.2). Der **Satz** der sechs Fragen ist davon unberührt;
nur die Zuordnung der beiden Labels differiert. Ich kodiere **strikt nach dem eingefrorenen
Protokoll-Wortlaut** (§7 verbietet jede Änderung) und weise die Transposition in Abschnitt 5.2
für die Operator-Synthese aus.

---

## 2. Quellsicherung

### 2.1 Bibliographische Angabe (aus der Titelseite des PDF verifiziert)

Gopal Prasad, *Volumes of S-arithmetic quotients of semi-simple groups*, mit einem Anhang von
Moshe Jarden und Gopal Prasad. **Publications mathématiques de l'I.H.É.S., tome 69 (1989),
p. 91–114.** Numdam-Kennung: `PMIHES_1989__69__91_0`.

Die Titelseite trägt die Widmung „Dedicated to the memory of Harish-Chandra." — die
Identität der Quelle ist damit am Objekt selbst und nicht nur über die URL belegt.

### 2.2 Abruf und Integrität

| Feld | Wert |
|---|---|
| Abruf-URL | `http://www.numdam.org/item/PMIHES_1989__69__91_0.pdf` |
| HTTP-Status / Content-Type | `200` / `application/pdf` |
| Abrufdatum | 2026-08-15, 22:23 (MESZ) |
| Ablage | `_sources/2026-08-15_fallaudits/prasad_pmihes69_volumes.pdf` |
| Größe | 2 770 612 Bytes |
| **SHA-256** | `5c853ded6150218f232bb93d44f23b731897205972ac4f1a36098a27ff287ceb` |
| PDF-Seiten | 25 (S. 1 = Numdam-Deckblatt; S. 2–25 = Druckseiten 91–114) |
| Textextraktion | `_sources/2026-08-15_fallaudits/prasad_pmihes69_volumes.txt` (`pdftotext -layout`, 62 530 Bytes) |

**Seitenabbildung (durchgehend verwendet):** PDF-Seite $n$ = Druckseite $89 + n$
(PDF 2 = S. 91 … PDF 25 = S. 114).

### 2.3 mtime-Nachweis der Hindsight-Reihenfolge

```
2026-08-15 22:23:00.184  _proof-notes/BCM_AUDIT_P_PRASAD_V1_2026-08-15.md   (Abschnitt 1)
2026-08-15 22:23:53.587  _sources/2026-08-15_fallaudits/prasad_pmihes69_volumes.pdf
```

Die Vorregistrierung liegt **53 Sekunden vor** der Quellsicherung auf Platte. Protokoll §2.2
ist damit materiell und nicht nur behauptet erfüllt.

### 2.4 Zitierweise und Textgrundlage — Einschränkung

Der Numdam-Scan von 1989 trägt einen OCR-Layer **stark schwankender Qualität**: Fließtext ist
überwiegend sauber, **Formelsatz und Indizes sind vielfach verstümmelt** (Beispiel aus der
Rohextraktion: „ofGg:==n,,gg G(A,,)"). Konsequenz für dieses Audit:

- Die Extraktion wurde **nur zur Navigation** benutzt (Auffinden der Abschnitte).
- **Alle wörtlichen Zitate unten stammen aus der direkten Lektüre der PDF-Seiten**, nicht aus
  dem OCR-Text. Formeln werden in LaTeX wiedergegeben; wo der Druck mehrdeutig ist, wird das
  gekennzeichnet statt geglättet.
- In §1.1 ist das Wort nach „left-invariant exterior" im Scan nicht zweifelsfrei lesbar
  (Druck bzw. Scan legt „form" nahe, die Ligatur ist unscharf). Der Satz wird deshalb unten
  **nur mit seiner zweiten, eindeutig lesbaren Hälfte** zitiert; die tragende Aussage liegt
  ohnehin dort.

---

## 3. Zeilenkodierung

### 3.1 Übersicht

| Zeile | Kodierung | Q | K | S | Tragender Beleg (Adresse) |
|---|---|---|---|---|---|
| R2a | **`E+`** | hoch | hoch | hoch | §3.2 (S. 109); Thm 3.7 (S. 111); Thm 1.6 (S. 96) |
| R2b | **`E+`** | hoch | hoch | hoch | §1.3 (S. 95); Thm 1.6 (S. 96); Thm 3.7 (S. 111) |
| R4a | **`E+`** | hoch | hoch | hoch | §0.1 (S. 92, Produktformel (0.1)); §3.3 (S. 109) |
| R4b | **`E+`** | hoch | hoch | **mittel** | Beweis Thm 1.6 (S. 96–99), insbes. S. 97; §3.3 (S. 109) |
| R6 | **`I`** | hoch | **mittel** | **mittel** | §0.2 (S. 93); §1.2 (S. 95); S. 98; §3.8/§3.9 (S. 112) |
| R8 | **`E+`** | hoch | hoch | hoch | §3.4 (S. 110); Beweis Thm 3.7 (S. 111–112) |

**Kein `E−`, kein `N`, kein `X`; ein `I` (R6).** Nach Protokoll §3 ist `I` **kein
Fehlerbefund**, sondern ein Form-/Auditierbarkeitsbefund, und nach §4 (b) **kein kritischer
Code**. Zwei Zeilen tragen reduzierten Substanzstatus (S = mittel) wegen dokumentierter, im
Text selbst offengelegter weicher Stellen; diese sind in 3.5 bzw. 3.6 ausgeschrieben und nicht
wegerklärt.

### 3.2 R2a — Ist das Transport-/Übertragungsgesetz explizit ausgeschrieben (Formel/Satz mit Adresse)?

**Kodierung: `E+`** (Q hoch, K hoch, S hoch)

Das Übertragungsgesetz ist an drei Adressen ausgeschrieben, nicht beschrieben.

*Ausgangsobjekt* (§1.1, S. 95) — eine einzige global-rationale Form:

> „…such a form is unique up to multiplication by an element of $k^\times$ and is called a
> *Tamagawa form* on $\mathscr{G}/k$."

*Das Transportgesetz selbst* (§3.2, S. 109) — von der einen $k$-Form zum globalen Maß über
das Produkt der lokalen Maße:

> „$\omega^*$ determines a Haar measure $\omega^*_{\mathrm{A}}$ on $\mathrm{G}(\mathrm{A})$,
> which coincides with the product measure
> $\prod_{v\in\mathrm{V}_\infty}\omega^*_v\cdot\prod_{v\in\mathrm{V}_f}(\omega^*_v|_{\mathrm{P}_v})$
> on the open subgroup
> $\prod_{v\in\mathrm{V}_\infty}\mathrm{G}(k_v)\cdot\prod_{v\in\mathrm{V}_f}\mathrm{P}_v$…"

*Das Zielresultat* (Theorem 3.7, S. 111) — als nummerierter Satz mit vollständiger Gleichung:

> „**3.7. Theorem.** — *We have the following*
> $$\mu_{\mathrm{S}}(\mathrm{G_S}/\Lambda)=\mathrm{D}_k^{\frac12\dim\mathrm{G}}\Big(\mathrm{D}_\ell/\mathrm{D}_k^{[\ell:k]}\Big)^{\frac12\mathfrak{s}(\mathscr{G})}\Big(\prod_{v\in\mathrm{V}_\infty}\Big|\prod_{i=1}^{r}\frac{m_i!}{(2\pi)^{m_i+1}}\Big|_v\Big)\tau_k(\mathrm{G})\,\mathscr{E};$$
> *where* $\mathscr{E}=\prod_{v\in\mathrm{S}_f}\frac{q_v^{(r_v+\dim\overline{\mathscr{M}_v})/2}}{\#\overline{\mathrm{T}}_v(\mathfrak{f}_v)}\cdot\prod_{v\notin\mathrm{S}}\frac{q_v^{(\dim\overline{\mathrm{M}}_v+\dim\overline{\mathscr{M}_v})/2}}{\#\overline{\mathrm{M}}_v(\mathfrak{f}_v)},$ *and* $\mathrm{S}_f=\mathrm{S}\cap\mathrm{V}_f$."

Ergänzend liefert **Theorem 1.6 (S. 96)** das globale Produktgesetz der lokalen Faktoren
selbst als eigenen Satz. Die Zeile ist damit im stärksten Sinn erfüllt: Satznummer, Gleichung,
Adresse.

*Prognoseabgleich:* Prognose war `E+`; getroffen.

### 3.3 R2b — Werden die transportierten Größen mit sichtbarem Umrechnungsfaktor geführt?

**Kodierung: `E+`** (Q hoch, K hoch, S hoch)

Der lokale Umrechnungsfaktor wird eingeführt, benannt und auf Wohldefiniertheit geprüft
(§1.3, S. 95):

> „It is obvious that such a $c_v$ exists and is unique up to multiplication by a unit. In
> particular, $\gamma_v:=|c_v|_v$ is a well-defined positive real number; it is equal to 1 for
> all but finitely many $v$'s."

Der letzte Halbsatz ist doppelt relevant: er macht den Faktor sichtbar **und** liefert die
Endlichkeitsbedingung, ohne die das globale Produkt nicht existierte.

Das globale Produkt dieser Faktoren ist als eigener Satz ausgeschrieben (**Theorem 1.6**,
S. 96):

$$\prod_{v\in\mathrm{V}}\gamma_v=\Big(\mathrm{D}_\ell/\mathrm{D}_k^{[\ell:k]}\Big)^{\frac12\mathfrak{s}(\mathscr{G})}\prod_{v\in\mathrm{V}_\infty}\Big|\prod_{i=1}^{r}\frac{m_i!}{(2\pi)^{m_i+1}}\Big|_v.$$

**Besonders bemerkenswert für diese Zeile:** In Theorem 3.7 wird die Tamagawa-Zahl
$\tau_k(\mathrm{G})$ **als sichtbarer Faktor mitgeführt** und *nicht* stillschweigend durch 1
ersetzt — obwohl §3.3 direkt zuvor referiert, dass $\tau_k(\mathrm{G})=1$ für Zahlkörper gilt.
Der Verzicht auf diese naheliegende Vereinfachung hält die Herkunft der globalen Eingabe im
Formelbild sichtbar. Das ist genau das Verhalten, das die Zeile prüft.

*Prognoseabgleich:* Prognose war `E+`; getroffen. Die konkret erwarteten Faktortypen
(Diskriminantenpotenzen, lokale Dichten $\#\overline{\mathrm{M}}_v(\mathfrak{f}_v)$,
archimedische Exponenten-Produkte) sind sämtlich vorhanden.

### 3.4 R4a — Ist der Kompensations-/Normalisierungsmechanismus benannt und lokalisiert?

**Kodierung: `E+`** (Q hoch, K hoch, S hoch)

Der Mechanismus ist **benannt, nummeriert und in seiner Funktion erklärt**.

*Benannt und nummeriert* (§0.1, S. 92):

> „We have the *product formula*: For all $x\in k^\times$, $\prod_{v\in\mathrm{V}}|x|_v=1$."

*Lokalisiert und in seiner kompensierenden Funktion ausgesprochen* (§3.3, S. 109):

> „The *Tamagawa number* $\tau_k(\mathrm{G})$ of $\mathrm{G}/k$ is by definition the positive
> real number $\mathrm{D}_k^{-\frac12\dim\mathrm{G}}\,\omega^*_{\mathrm{A}}(\mathrm{G}(\mathrm{A})/\mathrm{G}(k))$;
> **in view of the product formula (see 0.1), it depends only on $\mathrm{G}/k$ and not on the
> choice of the invariant exterior $k$-form $\omega$.**"

Das ist die Zeile im Kern: Die Willkür in der Wahl von $\omega$ (nach §1.1 nur bis auf
$k^\times$ bestimmt) wird durch die Produktformel exakt neutralisiert — und der Text sagt
das an der Verwendungsstelle, mit Rückverweis auf die Nummer (0.1).

Flankierend ist auch die **lokale** Normierung explizit fixiert (§0.1, S. 93):

> „For $v\in\mathrm{V}$, $k_v$ is assumed to carry the Haar measure with respect to which the
> measure of $\mathfrak{o}_v$ is 1 if $v$ is nonarchimedean, the measure of the unit interval
> $[0,1]$ is 1 if $v$ is real, and the measure of any square in $k_v(\cong\mathbf{C})$, with
> sides of length 1, is 2 if $v$ is complex."

Ebenso der Diskriminanten-Normierungsfaktor $\mathrm{D}_k^{-\frac12\dim\mathrm{G}}$ in der
Definition selbst. Benennung und Lokalisierung sind vollständig.

*Prognoseabgleich:* Prognose war `E+` mit genau der Produktformel als erwartetem Mechanismus;
getroffen, an der vorhergesagten Stelle (Notations-/Maß-Sektion) und zusätzlich an der
Verwendungsstelle.

### 3.5 R4b — Ist Existenz/Wohldefiniertheit im Text bewiesen (nicht nur behauptet)?

**Kodierung: `E+`** (Q hoch, K hoch, **S mittel**)

Das war der erste vorregistrierte Risikopunkt. Befund: Der Text **beweist** den tragenden
Teil, statt ihn zu zitieren — meine Prognose („eher Zitatweg") war falsch.

*Der Mechanismus wird in einer Herleitung angewandt, nicht nur behauptet.* Theorem 1.6 hat
einen ausgeführten Beweis über die Seiten 96–99. In dessen Verlauf wird die Produktformel als
Rechenschritt gezogen (S. 97):

> „$=\prod_{v\in\mathrm{V}_f}\gamma_v^2\cdot\prod_{v\in\mathrm{V}_f}|\alpha^2|_v^{-1}\cdot\prod_{v\in\mathrm{V}_\infty}\Big|\prod_{i=1}^{r}\frac{m_i!}{(2\pi)^{m_i+1}}\Big|_v^2$
> **(by the product formula (0.1); recall that $\alpha^2\in k^\times$)**"

Die Klammer nennt zugleich die Prämisse, die den Schritt trägt ($\alpha^2\in k^\times$) — die
Anwendungsbedingung wird also mitgeprüft und nicht unterstellt. Zuvor wird $\alpha^2\in k^\times$
im selben Beweis eigens hergeleitet (S. 96: „…we conclude that $\gamma(\alpha)^2=\alpha^2$ for
all $\gamma\in\mathrm{Gal}(\mathfrak{L}/k)$ and hence $\alpha^2\in k^\times$").

Zusammen mit §3.3 („in view of the product formula…, it depends only on $\mathrm{G}/k$")
ist die Wohldefiniertheit des globalen Objekts damit im Text etabliert.

**Zwei weiche Stellen — ausgewiesen, nicht wegerklärt:**

1. **§1.3 (S. 95): „It is obvious that such a $c_v$ exists and is unique up to multiplication
   by a unit."** Existenz und Eindeutigkeit des lokalen Skalars werden als evident deklariert,
   nicht bewiesen. Sachlich ist das eine Standard-Trivialität (Eindimensionalität des Raums
   invarianter Formen höchsten Grades plus Ganzheitsbedingung); als *Textbefund* bleibt es
   eine Behauptung.
2. **§3.2 (S. 109): die Konvergenzaussage für den Funktionenkörperfall.** Wörtlich:

   > „…the product $\prod_{v\in\mathrm{V}_f}\omega^*_v(\mathrm{P}_v)$ is absolutely convergent
   > and hence the product measure … is a Haar measure on … **(cf. [26: § 1] where this is
   > proved over number fields; a similar proof applies in the case of global function
   > fields).**"

   Für Zahlkörper liegt ein präziser Fremdbeleg vor; für Funktionenkörper steht
   „a similar proof applies" — eine Analogiebehauptung ohne eigene Adresse.

**Warum dennoch `E+` und nicht `I`:** Die Zeile fragt nach Existenz/Wohldefiniertheit des
*Kompensationsmechanismus*. Diese ist im Text hergeleitet (Beweis Thm 1.6 + §3.3); eine eigene
Rekonstruktion meinerseits ist dafür nicht nötig, was `I` per Protokoll-§3-Definition
ausschließt. Die beiden weichen Stellen betreffen eine als evident geführte lokale Trivialität
und eine *Hilfsaussage* (Konvergenz) im Funktionenkörperzweig.

**Ausgewiesene Spannung:** Ein Zweitprüfer könnte die Stelle §3.2 vertretbar als `I` für den
Funktionenkörperzweig kodieren (Analogiebehauptung ⇒ Rekonstruktion nötig). Das ist der
einzige Ort im gesamten Fall P, an dem ich ein `I` für verteidigbar halte. Nach Protokoll §6
(Dissensregel) zählte im Dissensfall die ungünstigere Kodierung — hier also `I`, was nach
§4 (b) gleichwohl **kein** kritischer Code wäre. Deshalb S = mittel.

*Prognoseabgleich:* Prognose war „`E+` wenn hergeleitet, sonst `I`; erwarte eher `I`."
**Prognose verfehlt zugunsten des Textes** — der Text leistet mehr als erwartet.

### 3.6 R6 — Werden Zweitmodi/Fallunterscheidungen ausgewiesen und symmetrisch behandelt?

*(Wortlaut nach eingefrorenem Protokoll §2; zur Label-Frage siehe 5.2.)*

**Kodierung: `I`** (Q hoch, **K mittel**, **S mittel**)

Die Zeile ist eine **Konjunktion**: „ausgewiesen **und** symmetrisch behandelt". Das erste
Glied ist zweifelsfrei erfüllt, das zweite nach dem Zeugnis des Textes selbst **nicht**. Damit
ist die Zeile weder ausdrücklich erfüllt (`E+`) noch vom Text als offen angezeigt (`E−`),
sondern nur über eine **dokumentierte eigene Rekonstruktion** entladbar — genau der
Anwendungsfall von `I` nach Protokoll §3. Die Rekonstruktion samt Prämisse steht unten und ist
als solche markiert.

**Teilfrage „ausgewiesen": klar erfüllt.** Die Fallunterscheidungen werden durchgehend offen
markiert, an mindestens vier Stellen:

- **Zahlkörper vs. Funktionenkörper, parallel definiert** (§0.2, S. 93):
  > „If $k$ is a number field, let $\mathrm{D}_k$ (resp. $\mathrm{D}_\ell$) be the absolute
  > value of the discriminant of $k/\mathbf{Q}$ (resp. $\ell/\mathbf{Q}$)."
  >
  > „If $k$ is the function field of a curve over a finite field, let $q_k$ (resp. $q_\ell$)
  > be the cardinality of the finite field of constant functions in $k$ (resp. $\ell$) and
  > $g_k$ (resp. $g_\ell$) be the genus of $k$ (resp. $\ell$). Let
  > $\mathrm{D}_k=q_k^{2g_k-2}$, $\mathrm{D}_\ell=q_\ell^{2g_\ell-2}$."

  Beide Zweige erhalten eine eigene, gleichrangige Definition derselben Größe — das ist
  symmetrische Behandlung im engeren Sinn.
- **Sonderfall Trialitätsform** $^6\mathrm{D}_4$ (§0.2) sowie $\mathfrak{s}(\mathscr{G})$-Fallwerte (§0.4).
- **Zwei Fälle der parahorischen Wahl** (§1.2 (i)/(ii), S. 95: zerfällt über unverzweigter
  Erweiterung — oder nicht, dann *special* mit Zusatzbedingung für äußere Formen vom Typ
  $\mathrm{A}_r$ mit geradem $r$).
- **Explizite Zweiteilung im Beweis** (S. 98): „Then $\mathscr{R}$ is finite. Let $v\in\mathscr{R}$;
  then there are two possibilities: 1. … 2. …" — beide werden durchgerechnet.

**Teilfrage „symmetrisch behandelt": eingeschränkt — und die Einschränkung ist deklariert.**
Der Funktionenkörperzweig ist an drei Stellen schwächer versorgt:

1. Konvergenz nur per Analogie (§3.2, siehe 3.5).
2. $\tau_k(\mathrm{G})=1$ wird **ausdrücklich nur für Zahlkörper** geschlossen (§3.3, S. 109):
   > „Hence, the work of Kottwitz ([17]) implies that $\tau_k(\mathrm{G})=1$ **if $k$ is a
   > number field**."

   Für Funktionenkörper referiert der Text nur Harders Teilresultat („G. Harder ([13]) proved
   the conjecture for all split groups over global function fields").
3. Die Endlichkeitsschranke $f$ in §4.2 (S. 113) existiert nur im Zahlkörperfall, sonst
   $f=\infty$.

Entscheidend: **Der Text verschweigt keine dieser Asymmetrien, sondern schreibt sie aus.**
§3.9 (S. 112) benennt die Abhängigkeit als Bedingung:

> „Thus, in principle, $\mu_{\mathrm{S}}(\mathrm{G_S}/\Lambda)$ can be computed, using the
> formula given by the above theorem, **when $\tau_k(\mathrm{G})$ is known, for example, if
> $k$ is a number field** (see 3.3)."

Ebenso §3.8: „If $\mathrm{V}_\infty\neq\emptyset$, i.e. if $k$ is a number field, then…" und
§3.11/§4.1 mit vorangestellter Zahlkörper-Voraussetzung.

**Dokumentierte Rekonstruktion (Protokoll §3, `I`) — mit ausgewiesener Prämisse.**

> *Prämisse:* Die Zeile wird auf den **auditierten Transportschritt** bezogen gelesen, nicht
> auf die Verfügbarkeit nachgelagerter Eingaben.
>
> *Rekonstruktion:* Theorem 3.7 ist für **beide** Körpertypen gleichermaßen gültig, weil es
> $\tau_k(\mathrm{G})$ als Symbol führt und keinen Zahlwert behauptet (siehe 3.3). Die
> Asymmetrie schlägt daher nicht auf den Transportschritt durch, sondern erst auf dessen
> *numerische Auswertung*. Unter dieser Lesart ist die Fallbehandlung des Transportschritts
> symmetrisch, und die Zeile wäre entladen.

Diese Rekonstruktion stammt von mir, nicht vom Text — deshalb `I` und nicht `E+`. Der Text
selbst stellt nirgends fest, dass beide Zweige symmetrisch behandelt seien; er stellt im
Gegenteil wiederholt fest, dass sie es nicht sind.

**Warum nicht `E+`.** `E+` verlangt nach Protokoll §3, dass „der Text die Zeile **ausdrücklich**
erfüllt". Bei einer Konjunktion hieße das: beide Glieder ausdrücklich. Das zweite Glied wird
vom Text ausdrücklich **verneint** (§3.9, §3.8, §4.2). Die obige Rekonstruktion argumentiert,
dass die Asymmetrie *unschädlich* ist — das ist eine andere Aussage als *die Zeile ist wie
formuliert entladen* und trägt `E+` nicht.

**Warum nicht `E−`.** `E−` verlangt, dass „der Text selbst anzeigt, dass **die Zeile** offen
ist". Angezeigt ist hier eine Reichweitengrenze eines importierten Fremdresultats, keine
offene Fallunterscheidung: Prasads Fallbehandlung ist vollständig, und dass $\tau=1$ für
Funktionenkörper nicht allgemein vorlag, ist zutreffende Wiedergabe des damaligen
Kenntnisstands, kein Mangel des Textes. Eine `E−`-Kodierung wäre hier zudem nicht durch
Protokoll §4 gedeckt: Dessen Falsifikationskriterium zielt auf Zeilen, „die der akzeptierte
Beweis nach Fachkonsens **entlädt**" — die symmetrische Behandlung beider Zweige entlädt
Prasad nach Fachkonsens gerade nicht, weil sie zum Zeitpunkt der Publikation niemand
entladen konnte.

**Ausgewiesene Spannung (nicht wegerklärt):** `I` ist hier die mittlere von drei vertretbaren
Kodierungen. Ein Zweitprüfer kann bei strikter Konjunktionslesart und Verweis auf §3.9 zu
`E−` kommen; nach Protokoll §6 (Dissensregel) gäbe diese ungünstigere Kodierung dann den
Ausschlag und berührte Erfolgskriterium (b). Ich halte `E−` aus den genannten Gründen für die
schwächere Lesart, melde sie aber ausdrücklich als die entscheidungsrelevante Alternative.
Daher K = mittel und S = mittel.

*Prognoseabgleich:* Die Vorregistrierung enthielt für diese Zeile eine **Entscheidungsregel**:
„Falls knapper, aber vollständig: weiterhin `E+` mit Vermerk; **falls Lücke: `I`**." Befund:
Der Funktionenkörperzweig ist nicht nur knapper, sondern weist bei $\tau_k(\mathrm{G})=1$ eine
echte, vom Autor deklarierte Lücke auf. Nach der eigenen vorregistrierten Regel ergibt das
`I`. **Prognose getroffen** — einschließlich des vorhergesagten Risikos und an der
vorhergesagten Stelle.

### 3.7 R8 — Ist die kettenschließende Kompatibilität hergeleitet (nicht gesetzt), und auf welcher Ebene?

*(Wortlaut nach eingefrorenem Protokoll §2; zur Label-Frage siehe 5.2.)*

**Kodierung: `E+`** (Q hoch, K hoch, S hoch)
**Ebene: global summiert/montiert** (Adele-Ebene), aufgesetzt auf lokal berechnete Faktoren.

Das war der zweite vorregistrierte Risikopunkt, und hier ist meine Prognose am deutlichsten
verfehlt worden — zugunsten des Textes.

**Die Kettenschließung wird hergeleitet.** §3.4 (S. 110) leitet die tragende Identität aus der
starken Approximation und einer expliziten Faserung ab, nicht per Setzung:

> „…the strong approximation property ([27], [21]) implies that
> $\mathrm{G_S}\cdot\prod_{v\notin\mathrm{S}}\mathrm{P}_v\cdot\mathrm{G}(k)=\mathrm{G}(\mathrm{A})$."

und weiter:

> „$\mathrm{G}(\mathrm{A})/\mathrm{G}(k)$ has a natural identification with
> $\mathrm{G_S}\prod_{v\notin\mathrm{S}}\mathrm{P}_v/(\mathrm{G}(k)\cap\mathrm{G_S}\prod_{v\notin\mathrm{S}}\mathrm{P}_v)$,
> and so there is a (principal) fibration
> $\mathrm{G}(\mathrm{A})/\mathrm{G}(k)\rightarrow\mathrm{G_S}/\Lambda$ with fiber
> $\prod_{v\notin\mathrm{S}}\mathrm{P}_v$. Hence,
> $\mathrm{D}_k^{\frac12\dim\mathrm{G}}\tau_k(\mathrm{G})=\omega^*_{\mathrm{A}}(\mathrm{G}(\mathrm{A})/\mathrm{G}(k))=\omega^*_{\mathrm{S}}(\mathrm{G_S}/\Lambda)\cdot\prod_{v\notin\mathrm{S}}\omega^*_v(\mathrm{P}_v)$."

Das „Hence" trägt: die lokal-global-Kompatibilität folgt aus der Faserung, sie wird nicht
postuliert.

**Der Beweis von Theorem 3.7 ist eine adressierte Gleichungskette.** Jeder Schritt nennt seine
Rechtfertigung (S. 111–112):

| Schritt | Rechtfertigung im Text |
|---|---|
| Zerlegung in $\gamma_v$ und Iwahori-/Parahorik-Volumina | Definition $\mu_v$ (§3.6) |
| Einsetzen der globalen Identität | „(cf. 3.4)" |
| Ersetzen von $\prod_{v\in\mathrm{V}}\gamma_v$ | „(by Theorem 1.6)" |
| Auswertung des Euler-Faktors $\mathscr{E}$ | „(by Proposition 2.10)" |

Abschließend: „This proves the theorem." (S. 112) Es gibt an keiner Stelle einen gesetzten
Kompatibilitätsschritt.

**Die globale Eingabe wird offengelegt, nicht versteckt.** $\tau_k(\mathrm{G})$ bleibt als
Symbol in der Endformel stehen; §3.3 gibt seine vollständige Provenienz über eine ganze
Absatzlänge (Weil/Tamagawa, Demazure, Mars, Langlands, Harder, Lai, Kottwitz, mit dem
Hasse-Prinzip-Vorbehalt und Chernousovs Ankündigung für $\mathrm{E}_8$) und benennt die
Reichweitengrenze ausdrücklich („if $k$ is a number field").

**Warum `E+` und nicht das prognostizierte `I`.** Ich hatte erwartet, der Text werde
$\tau=1$ einsetzen und damit die Kette nur unter importierter Prämisse schließen — dann wäre
eine eigene Rekonstruktion zur Offenlegung nötig gewesen (`I`). Tatsächlich ist keine
Rekonstruktion nötig: Der Text führt die Kompatibilität selbst vor, trägt die importierte
Größe sichtbar mit und deklariert ihren Status separat. Ein Import als *Eingabe* einer
ausgeführten Herleitung ist nicht dasselbe wie eine *gesetzte* Kompatibilität; die Zeile fragt
nach Letzterem.

*Prognoseabgleich:* Prognose war `I`. **Prognose verfehlt zugunsten des Textes.** Ich
protokolliere das ausdrücklich als Beleg dafür, dass die Vorregistrierung nicht rückwirkend an
den Befund angepasst wurde (Abschnitt 1 ist unverändert).

---

## 4. Kernfrage P — Antwort

> **Kernfrage P (Protokoll §4):** Entlädt der publizierte Prasad-Text alle instanziierten
> Zeilen?

**Antwort: Ja — fünf Zeilen ausdrücklich, eine über dokumentierte Rekonstruktion.**

Fünf der sechs instanziierten Zeilen (R2a, R2b, R4a, R4b, R8) sind am publizierten Text als
**`E+`** kodierbar, jede mit wörtlichem Zitat und Adresse. Die sechste (**R6**) ist als
**`I`** kodiert: Ihre zweite Teilbedingung („symmetrisch behandelt") ist nur über eine
Rekonstruktion entladbar, die in 3.6 ausgeschrieben und als eigene Zuarbeit markiert ist.

Entscheidend für die Kernfrage: Es gibt **keine** Zeile mit `E−` und **keine** mit `N` — und
nur diese beiden Codes sind nach Protokoll §4 (b) kritisch. `I` ist nach §3 ausdrücklich
**kein Fehlerbefund**, sondern ein Form-/Auditierbarkeitsbefund. Der in Protokoll §1
vorgesehene Rahmen-Vorbehalt musste **nicht** als `X` in Anspruch genommen werden: keine Zeile
erwies sich für diesen Fall als gegenstandslos.

**Zwei Einschränkungen gehören zur Antwort und werden nicht wegverhandelt:**

1. **Der Funktionenkörperzweig ist schwächer versorgt als der Zahlkörperzweig** (dies ist der
   Grund für das `I` bei R6) — bei der
   Konvergenzaussage (§3.2: „a similar proof applies"), bei $\tau_k(\mathrm{G})=1$ (§3.3: nur
   für Zahlkörper geschlossen) und bei der Endlichkeitsschranke (§4.2: sonst $f=\infty$).
   Diese Asymmetrie ist vom Autor **durchgehend deklariert** (§3.8, §3.9, §3.11, §4.1) und
   trifft nicht den auditierten Transportschritt selbst, sondern die Verfügbarkeit einer
   nachgelagerten Eingabe.
2. **Ein `I` wäre an genau einer Stelle verteidigbar:** die Analogiebehauptung zur Konvergenz
   im Funktionenkörperfall (§3.2). Sie berührt R4b und mittelbar R6. Nach Protokoll §4 (b)
   wäre auch dieses `I` **kein** kritischer Code.

**Bemerkenswerter Nebenbefund zur Trennschärfe des Zertifikats:** Der Fall zeigt an zwei
Stellen genau das Verhalten, dessen Fehlen die Zeilen bei einem Negativfall anzeigen sollen —
$\tau_k(\mathrm{G})$ wird als sichtbarer Faktor mitgeführt statt stillschweigend durch 1
ersetzt (R2b), und die Kettenschließung wird über eine adressierte Gleichungskette geführt
statt als „folgt formal" behauptet (R8). Das ist die inhaltliche Gegenprobe zum
Kontrastverhalten, das im Ledger-Bestand für den Mochizuki-Fall an R6/R8 notiert ist.

**Ausdrücklich KEIN Gesamtverdikt.** Ob damit Erfolgskriterium (b) des Protokolls erfüllt ist
und was das zusammen mit Fall F für das Br$_\xi$-Zertifikat bedeutet, ist nach Protokoll §8
allein Sache der Operator-Synthese. Diese Note trifft dazu keine Aussage.

---

## 5. Limitationen und Reichweite

### 5.1 Rahmen-Vorbehalt (Protokoll §1)

Auditiert wurde ein Transport-/Summationsschritt eines **akzeptierten, seit 1989 vielfach
nachgenutzten Beweises**. Der Auditor kannte diesen Status vorher. Das begrenzt die
Aussagekraft in zwei Richtungen:

- **Kein blinder Test.** Anders als bei einem echten Blindaudit wusste ich, dass ein
  Passieren erwartet wird. Die Hindsight-Kontrolle (Abschnitt 1, mtime-belegt) mildert das,
  hebt es aber nicht auf. Der belastbarste Gegenbeleg gegen Anpassung ist die Prognosebilanz:
  **vier Treffer, zwei Fehlprognosen.** Getroffen: R2a, R2b, R4a (je `E+`) und R6 (`I`, über
  die vorregistrierte Entscheidungsregel „falls Lücke: `I`"). **Verfehlt: R4b und R8** — dort
  war `I` prognostiziert und `E+` gefunden, also **zugunsten des Textes** geirrt. Die
  Vorregistrierung wurde nicht an das Ergebnis angeglichen; sie hat in beide Richtungen
  danebengelegen und einmal die spätere Kodierung sogar vorentschieden.
- **Ein Positivbefund testet die Trennschärfe nicht.** Dass ein anerkannter Beweis alle Zeilen
  entlädt, zeigt nur, dass das Zertifikat **nicht überempfindlich** ist. Ob es *empfindlich
  genug* ist, entscheidet allein Fall F.
- **Ein Fall ist keine Statistik.** Protokoll §4 („Präregistrierte Formulierungsgrenze") gilt
  unverändert: zulässig ist „consistent with the certificate's design intent", nicht
  „validated".

### 5.2 Zeilensemantik: R6/R8 im Protokoll gegenüber der publizierten Ledger-Familie vertauscht

**Vor der Quellenlektüre festgestellt (siehe 1.4), hier belegt.** Die in Protokoll §2
eingefrorenen Fragen für R6 und R8 sind gegenüber allen auffindbaren Ledger-Fassungen
gegeneinander getauscht:

| Quelle | R6 | R8 |
|---|---|---|
| `abc_forensik/XI_BRIDGE_LEDGER_2026-05-20.md` (Teil 1, Z. 35/37) | „Ordnungserhaltung bewiesen?" | „Zweiter Modus sichtbar oder ausgeschlossen?" |
| Teil-2-Paper `Bridge_Contract_Criterion_v0_en.tex` (§ Ledger form, Z. 138/140) | „Is order preservation *proven* (contract components 6–7)?" | „Is a second mode visible or excluded?" |
| `abc_forensik/JOSHI_ATS_BR_XI_LEDGER_TEST_2026-08-12.md` (Z. 420/421) | Ordnungserhaltung | zweiter Modus |
| `DRAFT__BrXi_Self_Application/_proof-notes/FAQS_BRXI_LEDGER_CONTRACT_2026-08-15.md` (Z. 83/85) | „Ist Ordnungskompatibilität bewiesen?" | „Ist ein zweiter Beweismodus sichtbar oder ausgeschlossen?" |
| **Protokoll BCM-G3 §2 (eingefroren)** | **„Zweitmodi/Fallunterscheidungen ausgewiesen und symmetrisch behandelt?"** | **„kettenschließende Kompatibilität hergeleitet…?"** |

**Gegenprobe zur naheliegenden Entwarnung:** Die Content-Note in Teil 2 vermerkt zu §4.3, R6
sei „refined by Part-4 source audit" — man könnte die Abweichung also für eine beabsichtigte
Verfeinerung halten. Das trägt nicht: Die Teil-4-Datei
(`FAQS_BRXI_LEDGER_CONTRACT_2026-08-15.md`) führt R6 und R8 mit **derselben** Zuordnung wie
Teil 1 und Teil 2. Die Verfeinerung betraf also den *Inhalt* von R6, nicht seine *Position*.
Die Transposition im Protokoll bleibt damit unerklärt.

**Wirkung auf dieses Audit: keine inhaltliche.** Der **Satz** der sechs geprüften Fragen ist
in beiden Fassungen identisch; getauscht sind nur die beiden Labels. Beide Fragen wurden
gestellt und beantwortet, die Abdeckung ist vollständig.

**Vorgehen:** Ich habe **strikt nach dem eingefrorenen Protokoll-Wortlaut kodiert** (§7
verbietet jede Änderung nach dem Einfrieren; eine „Korrektur" durch den Worker wäre selbst
eine Protokollverletzung). In den Abschnitten 3.6/3.7 ist der jeweils zugrunde gelegte
Wortlaut deshalb mitzitiert.

**Handlungsbedarf beim Operator (nicht beim Worker):** Bei der Zusammenführung mit Fall F und
beim Übertrag in Teil 2 §4/§5 muss geprüft werden, welche Label-Konvention die Synthese
verwendet — sonst entstünde eine Kreuzvertauschung zwischen Audit-Ergebnis und
Paper-Ledger-Tabelle. Ob das als datierter NACHTRAG nach Protokoll §7 zu führen ist, ist
Operator-Entscheidung.

### 5.3 Textgrundlage

Der OCR-Layer des Scans ist stellenweise unzuverlässig (2.4). Alle Zitate wurden aus der
direkten Seitenlektüre genommen; die Rohextraktion diente nur der Navigation. Eine
Ligatur-Unschärfe in §1.1 ist in 2.4 offengelegt; die betroffene Stelle wurde nicht als
tragendes Zitat verwendet.

Nicht vollständig gelesen wurden: §2 (Bruhat–Tits-Lokalrechnung, S. 99–108) — die daraus
verwendete **Proposition 2.10** wurde als *Adresse* im Beweis von Theorem 3.7 registriert,
ihr Inhalt aber nicht nachgeprüft; ferner §4 ab S. 113 (Klassenzahlen) über die zitierten
Stellen hinaus und der Anhang von Jarden–Prasad. Für den auditierten Transportschritt ist das
unschädlich, weil dieser über §0, §1 und §3 läuft; für eine Aussage über die *Korrektheit* der
lokalen Faktoren wäre es nicht ausreichend — eine solche Aussage trifft diese Note auch nicht.

### 5.4 Was diese Note ausdrücklich nicht sagt

- Sie prüft **nicht** die mathematische Korrektheit der Volumenformel. Auditiert wurde die
  **Auditierbarkeitsform** des Transportschritts (Teil-4-Disziplin: „the proof as written does
  not show" wird nie zu „is false" — und umgekehrt heißt `E+` hier „der Text weist es aus",
  nicht „es ist wahr").
- Sie spricht **kein Gesamtverdikt** über das Br$_\xi$-Zertifikat aus (Protokoll §8).
- Sie nimmt **keine** Wertung zu Fall F vorweg.

---

## 6. Verfahrensvermerke

- **Lock:** `LOCK<agent-config>.audit-p.txt` (dateigenauer Scope, angelegt vor Arbeitsbeginn). Der
  parallele `LOCK<agent-config>.audit-f.txt` sperrt das **gesamte** Verzeichnis
  `_sources/2026-08-15_fallaudits/`, in das auftragsgemäß auch die P-Quelle gehört. Es wurde
  ausschließlich die eigene, eindeutig benannte Datei geschrieben; keine Datei von Fall F
  wurde berührt. Der Scope-Zuschnitt ist dem Operator gemeldet.
- **Geschriebene Dateien (vollständig):** diese Note; `prasad_pmihes69_volumes.pdf`;
  `prasad_pmihes69_volumes.txt`; `LOCK<agent-config>.audit-p.txt`. Protokoll, Paper und alle übrigen
  Projektdateien wurden **nicht** verändert.
- **Nächster Schritt nach Protokoll §6:** unabhängiger Zweitcheck, der nur Quelle und
  eingefrorenes Protokoll erhält — **nicht** diese Kodierung. Ablage:
  `BCM_AUDIT_P_PRASAD_V1_2026-08-15_ZWEITCHECK.md`.
