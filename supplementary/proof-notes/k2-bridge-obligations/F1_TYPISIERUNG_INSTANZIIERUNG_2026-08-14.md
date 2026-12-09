# F1 — Typisierungs-Fusion: Br_xi einmal auf die Same-Level-Kongruenzmasse instanziiert

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Stand:** 2026-08-14 · **Autor:** LG / independent-review-pass (Subagent „f1-typisierung")
**Art:** Papierschritt (Instanziierung eines publizierten Prüfrahmens), kein Compute, kein Beweis
**Status:** F1 TRÄGT — eingeschränkt, mit 3 gezählten neuen Posten (Bilanz § 6)

> **Claim-Grenze (hart, gilt für dieses ganze Dokument).** Keine Beweisbehauptung, kein
> abc-Claim, keine Statusänderung an `ROUTENKARTE_2.md` oder an der Paper-A-Routenkarte —
> beide wurden ausschliesslich **gelesen**. Die Grenzen des instanziierten Instruments
> gelten mit: Das Zertifikat „cannot distinguish an unmet obligation from an unmeetable
> one … Nothing in the instrument licenses the step from ‚not derived here' to ‚not
> derivable'" (`CERT` Z. 635–637) und „cannot decide mathematical questions of substance"
> (Z. 625–630). Jede Aussage unten der Form „Kandidat X scheidet aus" ist deshalb eine
> Aussage über die **Vertragsfähigkeit** eines Kandidatentyps, nie über die Existenz einer
> Ungleichung.

**Kurzverweise.** `CERT` = `abc_forensik/paper_bridge_certificate/BRIDGE_CERTIFICATE_v0_en.tex`
(publiziert 2026-08-14, DOI 10.5281/zenodo.21925804) · `BCM` =
`DRAFT__BridgeContract_Method/KONZEPT.md` · `GNC-BN` =
`DRAFT__Global_Normalization_Contract_Lemma/BEWEISNOTIZ.md` · `PA` =
`abc/PAPER_A__abc_landscape/abc_landscape_EN.tex` · `GP` = `abc/GESAMTPLAN.md` ·
`K2` = `abc/_proof-notes/G1_ABC_PASTEN_SHIMURA_JBOUND_FEASIBILITY_V1_OUTCOME_2026-08-13.md` ·
`KONV` = `abc/_results/KONVERGENZ_ROUTEN_FORENSIK_2026-08-13.md`

---

## 1. Auftrag und Herkunft

`KONV` § 4.2 führt F1 als stärksten der drei Fusions-Kandidaten, „weil dokumentarisch
angeschlossen". Zutaten laut Auftrag: Br_xi-Vertragstypologie + Kriterium K aus dem
GNC-Lemma + die eigene Route „Global valuation-product mass" (closed as transfer) +
der K2-Pasten-Digest. Erster prüfbarer Schritt wörtlich: „Br_xi einmal auf die
Same-Level-Kongruenzmasse instanziieren — ein Papierschritt ohne Compute." Kill-Kriterium
wörtlich: „Wenn die Instanziierung nur bekannte Aussagen umbenennt, ohne **ein einziges
neues Ausschlusskriterium oder eine prüfbare Anforderung** zu erzeugen, ist sie
Umetikettierung und wird verworfen."

### 1.1 Korrektur an der Auftragsformulierung (vor der Arbeit zu klären)

Der Auftrag listet als auszufüllende Felder „Container, Zielhalbgerade,
Indeterminacy-Budget, Ordnungskompatibilität, Trägertyp, Normalisierung, Nachweisform".
Nur die ersten vier davon sind Pflichten des publizierten Zertifikats. Die **kanonischen
sieben** stehen in `CERT` Z. 348–381 und lauten:

| # | Pflicht (`CERT` Z. 348–381) |
|---|---|
| O1 | Objekt `Obj_q` mit konkretem log-volumetrischen Readout `ν_q` |
| O2 | Objekt `Obj_Θ` mit Zielhalbgerade `H_Θ = ℝ_{≤ −\|log Θ\|}` |
| O3 | Gemeinsamer Container `C` mit **typisierten** Einbettungen `i_q`, `i_Θ` |
| O4 | Linkage-Daten `L`: nicht Namensgleichheit, sondern dass eine Identifikation **erlaubt** ist |
| O5 | Getrenntes Indeterminacy-Budget `I` (absorbierbar / Verschmierung / unabsorbierter Rest) |
| O6 | Auswertung `ν_C` im Container **oder** beweisbare Kompatibilität `ν_C ∘ i_q = ν_q` |
| O7 | Ordnungskompatibilität: aus der erlaubten Linkage **folgt** `ν_q(Obj_q) ∈ H_Θ` |

Die drei zusätzlich im Auftrag genannten Begriffe sind keine eigenen Pflichten, sondern
Aspekte innerhalb dieser sieben; sie werden dort mitbehandelt und hier explizit zugeordnet,
damit nichts verlorengeht: **Trägertyp** → O1 (Objektidentität des Readouts; das ist genau
das Risiko, das Zeile R2 fangen soll, `CERT` Z. 431) · **Normalisierung** → O6 (dort sitzt
auf der fremden Seite die N1′-/Maßpinnung aus `GNC-BN`) · **Nachweisform** → O7 (das
Zertifikat definiert die zulässige Form: „a separately identifiable derivation, a named
lemma, or an explicitly delegated result", `CERT` Z. 399–401).

### 1.2 Der Beweislast-Massstab, der jede Zeile prüfbar macht

`CERT` Z. 393–401 legt fest, **womit** eine Pflicht als erfüllt gilt, und diese Abstufung
ist der Grund, warum die Instanziierung überhaupt Anforderungen erzeugen kann statt nur
Etiketten:

- **O1–O5** dürfen durch Festsetzung erfüllt werden (Definition, deklarierte Eigenschaft,
  fixierte Konvention).
- **O6** verlangt mehr als ein geteiltes Symbol — „an inspectable assignment of both sides
  to one evaluation, **not merely the observation that both are real numbers**".
- **O7** gilt nur bei einer separat identifizierbaren Herleitung, einem benannten Lemma
  oder einem ausdrücklich delegierten Resultat als erfüllt.

---

## 2. Die Ziel-Aussage, auf die instanziiert wird

Beide Stränge benennen den Rest wortgleich. Paper A: „no typed inequality for fixed
same-level congruence mass" (`PA` Z. 1188–1190); der Pasten-Digest: „liefert aber keine
typisierte Ungleichung zur festen q-adischen Same-Level-Kongruenzmasse" (`GP` Z. 106–109).
Die gemeinte Aussage ist die FAQS-Schranke (`PA` Z. 970–974):

```
Σ_{q ∤ 2N_E}  v_q( Q_ad^exc(E) ) · log q   ≤   ε · log N_E  +  C_ε
```

lokal am CR-2b-b-Vertrag zusätzlich `log|D_ker(E)| = o(log N)` (`K2` Z. 89–91), und in der
Zellenauflösung `Σ_q L_new^exc(E,q) log q ≤ ε log N + C_ε` (`K2` Z. 95–98, `GP` Z. 108–109).
Der konkrete Anker: `N = 240672`, `q = 3863`, Same-Level-Atkin–Lehner-Zelle mit `D ≤ 306`,
generische Hülle `L_new ≤ 1104`, beobachtete Ankerlänge `1` (`K2` Z. 100–107).

Der Kandidat, der die Ungleichung liefern sollte und dessen Transfer geschlossen wurde:
eine **globale Produktabschätzung für Bewertungsexponenten** vom Pasten-Typ (`K2` Z. 69–79):

```
∏_{p | N*} v_p(Δ)     ≤  κ_{S,ε} · N^{11/2+ε}
∏_{p | abc} v_p(abc)  ≤  κ_ε · rad(abc)^{8/3+ε}
```

### 2.1 Baseline — wogegen „neu" gemessen wird (G3 für einen Papierschritt)

Bevor gezählt wird, wird der Stand deklariert, der **schon ausgesprochen ist**. Alles, was
1:1 auf einen dieser Posten fällt, zählt null.

**(a) Paper A, Schliessungsgrund** (`PA` Z. 452–458): „The transfer nevertheless fails at
the level of the object: what the landscape needs is a typed inequality for the mass
attached to a *fixed* residual prime at the *same* level, together with an `N^{o(1)}`
orbit-repulsion statement and an aggregation step to the sparsity estimate. A global
product over valuation exponents supplies none of the three."

**(b) K2, fünf fehlende Brückenpflichten** (`K2` Z. 115–133): 1. Ungleichung von
`L_new^exc(E,q)`/`log|D_ker(E)|` zu Shimura-Parametrisierungsquotienten oder integralen
quaternionischen Formnormen · 2. Uniformität in `q` und im Frey-Leiter bei festen lokalen
Typen · 3. echte Same-Level-Orbit-Repulsion statt globaler Bewertungsexponentenabschätzung ·
4. rechte Seite unabhängig von Modulargrad, Ziel-Kongruenzideal, `L(Ad E,1)` und
Periodenziel · 5. Aggregation zur FAQS-Schranke.

**(c) GNC-Lemma** (`GNC-BN`, Zeilen P1/P2/R-E2): Kriterium K (Faktorisierung über φ-feste
Daten vs. direktes Lesen der Bewertungsskala), „Äquivarianz statt Invarianz", N1′-Pinnung,
Maßpinnung über zahlkörper-intrinsische Daten.

### 2.2 Gate-Vorabklärung (QUALITY_RULES § 7, soweit auf einen Papierschritt anwendbar)

**G1 (Zweiseitigkeit).** Der Schritt kann ausgehen wie er will: Fällt jede Pflicht in
Baseline (a)–(c), ist das Ergebnis „F1 VERWORFEN". Das ist ein realer, hier ausdrücklich
offengehaltener Ausgang und war bis zum Nullmodell-Durchgang in § 5 nicht entschieden.

**G2 (Nullmodell).** Ein Vertragsschema erzeugt bei **jeder** Anwendung Zeilen. Eine
Anforderung, die auch bei einer beliebigen anderen geschlossenen Route herausfällt, ist ein
Merkmal des Schemas und **kein Befund über diese Route**. Das Nullmodell läuft in § 5 gegen
zwei weitere geschlossene Routen derselben Tabelle.

**G3 (Bezugsgrösse).** Für jeden Posten wird die nächstliegende Baseline-Aussage zitiert und
gesagt, was die Instanziierung darüber hinaus liefert. Für die Grössenordnungsaussage (B1)
wird die Bezugsgrösse als Zahl ausgewiesen.

---

## 3. Die sieben Pflichten, instanziiert

### 3.1 Übersicht

| # | Was hier konkret stehen müsste | Stand | Ergebnis der Instanziierung |
|---|---|---|---|
| O1 | `Obj_q = Q_ad^exc(E)`; `ν_q = Σ_q v_q(Q_ad^exc(E)) log q` | einsetzbar per Festsetzung, aber **Readout-Typ ungeklärt** | Methodenbefund M1 (nicht gezählt, Artefakt — § 5) |
| O2 | `H_Θ` = die FAQS-Schranke | **keine feste Halbgerade** — ε-Familie mit `C_ε`, skaliert mit `log N_E` | **NEUE ANFORDERUNG A1** (Quantorenordnung) + Träger von B1 |
| O3 | Container = das disjunkte Ledger; Typisierung = Erlaubnis-/Restmasse | Container vorhanden, **Typisierung überlebt die Aggregation nicht** | **NEUE ANFORDERUNG A2** |
| O4 | `L` = erlaubte Identifikation Shimura-Seite ↔ Same-Level-Seite | blockiert durch die Zirkularitätswand | = Baseline (b) Nr. 4 — **nicht gezählt**, aber § 4 |
| O5 | `I` = lokale Erlaubnisse / ε-Verschmierung / `C_ε` + Dimensionsfaktor `D` | `D` in keinem Slot gebucht | Schärfung von (b) Nr. 3 — **nicht gezählt** |
| O6 | `ν_C ∘ i_q = ν_q` über beide Seiten | zwei **verschiedene Funktionale** auf disjunkten Primstellenmengen | **NEUES AUSSCHLUSSKRITERIUM B1** (Schwelle); Funktional-Befund selbst = Schliessungsvokabular |
| O7 | Herleitung der Ordnungsrelation | Trichotomie ist „conditional routing statement", kein Satz | Selbstanwendung bestätigt, **nicht gezählt** |

### 3.2 O1 — q-Seite mit Readout

Einsetzbar: `Obj_q = Q_ad^exc(E)`, der residuale Good-Prime-Adjoint-/Kongruenzquotient
nach Buchung der lokalen, Oldlevel-, Eisenstein-, Rand- und beschränkt-wilden Beiträge
(`PA` Z. 965–968); `ν_q = Σ_{q ∤ 2N_E} v_q(Q_ad^exc(E)) log q`. Das ist per Festsetzung
zulässig (O1 gehört zu den Pflichten, die durch Definition erfüllt werden dürfen).

**Was dabei auffällt und in keinem Dokument entschieden ist:** Das Zertifikat verlangt einen
„concrete **log-volumetric** readout" (`CERT` Z. 349–350). `ν_q` ist kein Volumen, sondern
ein log-gewichtetes Längen-/Bewertungsfunktional — ein arithmetischer Grad. Ob Br_xi
ausserhalb der log-Volumen-Situation überhaupt anwendbar ist, entscheidet weder `CERT`
noch `BCM` noch `KONV`. Die Instanziierung erzwingt hier eine Festlegung (Methodenbefund
M1, § 6.2) — die aber, wie das Nullmodell zeigt, **jede** abc-seitige Route betrifft und
daher kein Befund über diese Route ist.

### 3.3 O2 — Θ-Seite mit Zielhalbgerade

Hier bricht die wörtliche Instanziierung zuerst. Das Zertifikat setzt eine **feste,
abgeschlossene** Halbgerade `H_Θ = ℝ_{≤ −|log Θ|}` voraus, und Zeile R3 existiert genau
gegen das Risiko „the half-line is moved after the fact" (`CERT` Z. 432). Das FAQS-Ziel ist
keine feste Halbgerade: `ε log N_E + C_ε` ist eine **ε-Familie**, deren Schranke mit `log N_E`
wächst — also mit einer Grösse des zu beschränkenden Objekts.

Die Instanziierung hat genau einen sauberen Ausweg: **Normalisieren**. Man geht zum
normalisierten Readout `ν̃_q := ν_q / log N_E` über und erhält die feste Halbgerade
`H̃_Θ = ℝ_{≤ ε}`, sofern `C_ε / log N_E → 0`. Damit wird die Halbgerade fix — aber nur um
den Preis einer Bedingung, die vorher nirgends ausgesprochen war:

> **NEUE ANFORDERUNG A1 (Quantorenordnung).** Die Instanziierung ist erst zulässig, wenn
> die Quantorenordnung **vor** der Linkage festgeschrieben wird: `∀ε>0 ∃C_ε` mit `C_ε`
> unabhängig von `E`, von `q` und vom Frey-Leiter `N_E`. Jeder Kandidat, dessen Konstante
> in irgendeiner Weise von `N_E` abhängt, erfüllt O2 formal und ist inhaltlich leer, weil
> die Zielhalbgerade dann mit dem beschränkten Objekt mitwandert — der von R3 benannte
> Fehlermodus in Reinform.

*Bezugsgrösse (G3).* Nächstliegende Baseline: `K2` Nr. 2 verlangt „Uniformität in `q` und im
Frey-Leiter bei festen lokalen Typen". Das ist eine Forderung an die **linke** Seite, an die
Reichweite des zu beweisenden Satzes. A1 ist eine Forderung an die **Gestalt der rechten
Seite** und daran, dass die Zielmenge überhaupt erst durch eine Normalisierungsentscheidung
zu einer Halbgeraden wird. Diese Entscheidung trifft kein vorhandenes Dokument.

### 3.4 O3 — Container mit typisierten Einbettungen

Container-Kandidat ist das **disjunkte Ledger** aus Paper A: jeder positive Restblock wird
in genau ein terminales Regime geroutet — allowance-terminal, certificate-terminal oder
side-basin-terminal (`PA` Z. 1002–1022). Die Typisierung der Einbettungen ist damit real
vorhanden und nicht bloss behauptet: `i_q` bettet Restmasse ein, `i_Θ` bettet das Budget ein,
und die Ledger-Typen unterscheiden Erlaubnismasse von Restmasse.

Genau hier liegt die vom Zertifikat **selbst als offen markierte** Stelle: „obligation 3
(container typing) currently enters the ledger only through R1, which asks whether a
container is *present*. … the interesting question is whether the typing is *sustained
through the conclusion*, which is a different question and deserves its own row"
(`CERT` Z. 474–478). Diese Zeile existiert im publizierten Instrument noch nicht. Für die
Same-Level-Masse ausgefüllt ergibt sie:

> **NEUE ANFORDERUNG A2 (typerhaltende Aggregation).** Der Aggregationsschritt `Σ_q` ist eine
> **typvernichtende** Operation: Er summiert über alle `q ∤ 2N_E` und liefert eine einzige
> reelle Zahl, in der die Unterscheidung „lokal erlaubte Masse / residuale externe Masse"
> nicht mehr sichtbar ist. Ein Kandidat erfüllt O3 nur, wenn er zeigt, dass die Summe
> ausschliesslich über residuale Blöcke läuft **und** dass die Ledger-Typisierung in die
> Schlussungleichung mitgeführt wird. Wer die Typisierung vor der Summation fallenlässt,
> hat einen Container ohne Skala — genau das Risiko, das R1 fangen soll (`CERT` Z. 430).

*Bezugsgrösse (G3).* Nächstliegende Baseline: `K2` Nr. 5 verlangt „Aggregation zur
FAQS-Schranke", also **dass** ein Aggregationsschritt existiert. A2 sagt etwas anderes:
dass dieser Schritt eine Typ-Erhaltungspflicht trägt und ohne sie den Container entwertet,
selbst wenn er ausgeführt wird. Die Neuheit der Zeile als solcher ist publiziert belegt
(`CERT` Z. 474–478 führt sie als noch nicht adoptiert).

### 3.5 O4 — Linkage-Daten: die Identifikation muss *erlaubt* sein

Auszufüllen wäre: eine Identifikation zwischen der Shimura-/quaternionischen Seite
(Parametrisierungsquotienten, integrale quaternionische Formnormen) und der Same-Level-Seite
(`L_new^exc(E,q)`, `D_ker(E)`) — und zwar nicht als Namensgleichheit, sondern als erlaubte
Identifikation (`CERT` Z. 362–365).

Das ist blockiert, und zwar aus dokumentiertem Grund: „Der lokale Multi-Prim-Inhalt misst
denselben Kongruenzideal-/Modulargrad-Support und ist deshalb keine unabhängige Obergrenze.
Ein Shimura-Transfer müsste diese Zirkularitätswand durch eine neue integrale Norm- oder
Gradrelation tatsächlich überwinden" (`K2` Z. 130–133). Paper A sagt dasselbe von der
anderen Seite: die verschiedenen Koordinaten sind „operationally organised as different
coordinates for the same external congruence mass", und diese Identifikation ist „at present
a working hypothesis rather than a proved equality" (`PA` Z. 462–468).

**Zählung: nicht gezählt.** Der Inhalt ist Baseline (b) Nr. 4, wörtlich. Was die
Instanziierung leistet, ist eine **Verortung**, keine neue Anforderung — aber diese
Verortung ist der Ertrag von § 4 und dort ausgewertet.

### 3.6 O5 — getrenntes Indeterminacy-Budget

Die Dreiteilung des Zertifikats (absorbierbare Renormierung / Verschmierung / unabsorbierter
Rest, `CERT` Z. 367–370) lässt sich hier fast vollständig belegen: **absorbierbar** = die
lokalen Erlaubnisse (Tamagawa, Level-Lowering bei 2, Eisenstein, Rand, beschränkt wild,
`PA` Z. 1003–1005); **Verschmierung** = der `ε log N_E`-Spielraum, der mit dem Objekt
skaliert; **unabsorbierter Rest** = `C_ε`.

Ein Posten bleibt ungebucht: der **Dimensionsfaktor `D`** der Same-Level-Zelle (`D ≤ 306` am
Reyssat-Anker). `K2` hält fest, dass Pastens Abschätzung „den Dimensionsfaktor `D` nicht
durch eine effektive externe Orbitmasse von `N^{o(1)}`-Grösse" ersetzt (Z. 111–113). Unter
O5 wird daraus eine erzwungene Dreiwahl: `D` muss in genau einen Slot — absorbierbar (dann
ist `D = N^{o(1)}` zu zeigen), Verschmierung (dann muss `D` mit `log N` skalieren) oder
unabsorbierter Rest (dann fällt die Schranke).

**Zählung: nicht gezählt.** Das ist eine Schärfung von Baseline (b) Nr. 3 und liegt zu nah
daran, um als eigener Posten zu gelten. Notiert, weil die Dreiwahl gegen einen Kandidaten
mechanisch prüfbar ist.

### 3.7 O6 — Auswertung im Container

Das ist die Pflicht mit dem strengsten Massstab: „not merely the observation that both are
real numbers" (`CERT` Z. 397–399). Verlangt ist eine inspizierbare Zuordnung **beider**
Seiten zu **einer** Auswertung.

Der Befund ist elementar und lässt sich in einer Zeile hinschreiben. Die beiden Seiten
kontrollieren nicht dasselbe Funktional derselben Daten:

```
Pasten-Seite  (kontrolliert wird das Produkt):   ∏_{p | abc}  v_p(abc)      ≤ κ_ε rad(abc)^{8/3+ε}
  → logarithmierte Konsequenz:                   Σ_{p | abc}  log v_p(abc)
FAQS-Ziel:                                       Σ_{q ∤ 2N_E} v_q(Q) · log q ≤ ε log N_E + C_ε
```

Drei Unterschiede, alle prüfbar. (i) **Wachstum in der Vielfachheit.** Kontrolliert wird
auf der Pasten-Seite ein *Produkt* der Vielfachheiten; die logarithmierte Konsequenz
dieser Schranke ist damit in jedem `v_p` nur **logarithmisch**, während das Ziel in `v_q`
**linear** ist (gewichtet mit `log q`). Formuliert ist das ausdrücklich als Eigenschaft
der *Konsequenz der Schranke*, nicht als eine von Pasten getroffene Funktionalwahl —
die Quelle beansprucht keine Schranke für `Σ log v_p`. (ii) Die Indexmengen sind
**disjunkt** — links schlechte Primstellen `p | abc` bzw. `p | N*`, rechts gute
Primstellen `q ∤ 2N_E`. (iii) Das bewertete Objekt ist links die Diskriminante bzw. das
abc-Tripel, rechts der Restquotient `Q_ad^exc(E)`.

Die Grössenordnung dieses Bruchs lässt sich beziffern, und daraus wird ein Filter.
Verwendet wird die **zweite** der beiden in `K2` Z. 74–79 angeschriebenen Ungleichungen,
also die über den Indexbereich `p | abc`; dort gilt `v_p(abc) ≥ 1` für jeden beteiligten
Faktor per Definition der Teilbarkeit, es treten also keine Faktoren `v_p = 0` auf, die
das Produkt trivial erfüllbar machten. Aus `∏_{p|abc} v_p(abc) ≤ κ_ε rad(abc)^{8/3+ε}`
folgt deshalb durch Weglassen der übrigen (jeweils `≥ 1`-wertigen) Faktoren für jede
einzelne Stelle `v_p(abc) ≤ κ_ε rad(abc)^{8/3+ε}`. Auf der Zielseite ist umgekehrt
`v_q(Q) log q ≤ ε log N_E` eine **notwendige Bedingung** dafür, dass die Gesamtsumme das
Budget einhält (die Einzelterme sind nichtnegativ; das volle Budget steht keinem einzelnen
Term zu). Also notwendig `v_q(Q) ≤ ε log N_E / log q`:

> **NEUES AUSSCHLUSSKRITERIUM B1 (Grössenordnungsschwelle).** Ein Kandidat kann O6 für das
> FAQS-Ziel nur erfüllen, wenn seine Konsequenz **pro Stelle** von der Ordnung
> `O(log N_E / log q)` ist — nicht polynomial in `rad(abc)` oder `N_E`. In der aggregierten
> Form: nach der Normalisierung aus A1 muss die gelieferte Schranke geteilt durch `log N_E`
> **beschränkt** bleiben; eine Schranke der Gestalt `κ_ε rad(abc)^{8/3+ε}` normalisiert zu
> einem unbeschränkten Ausdruck und erreicht die Halbgerade `ℝ_{≤ε}` nie.
> **Der Filter ist unabhängig vom Objektabgleich:** Er feuert auch dann, wenn ein Kandidat
> die Indexmenge und das Objekt korrekt trifft, solange sein kontrolliertes Funktional
> logarithmisch in den Vielfachheiten ist.

*Bezugsgrösse (G3).* Gefordert pro Stelle: `≤ ε log N_E / log q`. Geliefert vom
Produkttyp pro Stelle: `≤ κ_ε rad(abc)^{8/3+ε}`. Am Reyssat-Anker (`N = 240672`,
`q = 3863`) ist die geforderte Grösse zweistellig-logarithmisch, die gelieferte
polynomial in `rad` — der Abstand ist exponentiell in `log N`, nicht ein Faktor.

*Was daran nicht neu ist.* Der Funktional-Befund selbst (i)–(iii) ist die explizite Form
des bereits gebuchten Schliessungsgrundes „fails at the level of the object" (Baseline (a))
und teilt sogar das Vokabular mit einer zweiten geschlossenen Zeile derselben Tabelle
(„Unweighted component data underpays the prime-weighted Szpiro sum", `PA` Z. 1161–1162).
Neu ist allein die **Schwelle mit Zahl**: ein Vorfilter, der vor jedem Transferversuch
mechanisch anwendbar ist.

### 3.8 O7 — Ordnungskompatibilität

Zulässige Nachweisformen sind nach `CERT` Z. 399–401 nur: separat identifizierbare
Herleitung, benanntes Lemma, ausdrücklich delegiertes Resultat. Paper A benennt als Quelle
der FAQS-Schranke die No-Escape-Trichotomie plus portable Rangzertifikate
(`PA` Z. 975–976). Die Trichotomie selbst ist aber ausdrücklich „a conditional routing
statement. It does not assert that the no-escape hypothesis holds, that any side basin is
excluded, or that the *abc* conjecture follows" (`PA` Z. 1023–1025).

Instanziiert heisst das: Eine Routing-Aussage kann den O7-Slot **besetzen**, aber nicht
**füllen** — sie leitet die Ordnungsrelation nicht her, sie sortiert Blöcke. Jede
FAQS-förmige Beweisroute muss O7 aus einer anderen Quelle als der Trichotomie beziehen.

**Zählung: nicht gezählt.** Paper A sagt selbst, dass die Trichotomie kein Satz ist; die
Instanziierung wiederholt das an der zuständigen Stelle. Das ist die von `KONV` Empfehlung 8
verlangte Selbstanwendung des Tors und insofern erledigte Arbeit, aber kein neuer Posten.

---

## 4. Test gegen die eigene Route: „Global valuation-product mass" (closed as transfer)

### 4.1 Wo die Route scheitert — Durchgang in Pflichtreihenfolge

| Pflicht | Erfüllt die Route sie? | Woran genau |
|---|---|---|
| O1 | nein | Readout ist über schlechte Primstellen und über `Δ`/`abc` gebildet, nicht über `Q_ad^exc(E)` bei `q ∤ 2N_E` |
| O2 | nur nach Normalisierung, dann Verstoss | `κ_ε rad(abc)^{8/3+ε} / log N_E` ist unbeschränkt → B1 |
| O3 | nein | keine Ledger-Typisierung auf der Produktseite; Aggregation nicht typerhaltend |
| O4 | **nein** | Zirkularitätswand: dieselbe Kongruenzideal-/Modulargrad-Unterlage (`K2` Z. 130–133) |
| O5 | teilweise | Dimensionsfaktor `D` in keinem Slot |
| O6 | nein | verschiedene Funktionale, disjunkte Indexmengen (§ 3.7) |
| O7 | nein | kein Lemma, das die Ordnungsrelation herleitet |

### 4.2 Ist das derselbe Punkt, an dem die Route geschlossen wurde?

Geschlossen wurde sie am **Objekt**: „fails at the level of the object … A global product
over valuation exponents supplies none of the three" (Baseline (a)). In der
Pflichtensprache ist das O1 zusammen mit dem Funktional-Teil von O6.

Der entscheidende Test ist deshalb ein Reparatur-Gedankenexperiment: **Man nehme an, der
Objektabgleich sei hergestellt** — ein hypothetischer Kandidat, der tatsächlich die feste
`q`-adische Same-Level-Masse bei `q ∤ 2N_E` kontrolliert, also O1 erfüllt. Was passiert dann?

- **O2** wird durch Deklaration reparierbar (A1 festschreiben) — kein Hindernis, sondern
  eine Auflage.
- **O6** bleibt gesperrt, **solange** das kontrollierte Funktional logarithmisch in den
  Vielfachheiten ist (B1 feuert objektunabhängig). Ein Kandidat, der zugleich das Objekt
  trifft und linear in den Vielfachheiten ist, käme hier durch.
- **O3** bleibt offen: Der Objektabgleich sagt nichts darüber, ob die Aggregation die
  Ledger-Typisierung mitführt (A2).
- **O4 bleibt gesperrt, und zwar unverändert.** Die Zirkularitätswand ist keine Aussage über
  den *Typ* der bewerteten Grösse, sondern über ihre *Unterlage*: Wer die Same-Level-Masse
  über Modulargrad-/Kongruenzideal-Daten beschränkt, beschränkt sie durch sich selbst.
  Ein besserer Objektabgleich verschärft dieses Problem eher, als dass er es löste.

**Ergebnis: Nein, es ist nicht derselbe Punkt.** Nach Reparatur des Schliessungsgrundes ist
die **bindende** Obstruktion O4 (Erlaubtheit der Identifikation), nicht O1. Das ist der
eigentliche Ertrag dieses Abschnitts — mit einer Einschränkung, die zur Ehrlichkeit gehört:
O4 ist **nicht neu im Korpus**, es ist wörtlich `K2` Nr. 4. Neu ist die **Relokation**: Die
Routenkarten-Zelle nennt als Schliessungsgrund den Objekttyp und erwähnt die Zirkularität
nicht; der K2-Digest nennt die Zirkularität, ohne sie als die bindende Stelle auszuweisen.
Die Instanziierung setzt beides in eine Reihenfolge und zeigt, dass der genannte Grund der
oberflächlichere ist.

---

## 5. G2-Nullmodell: dieselbe Instanziierung an zwei anderen geschlossenen Routen

Ein Vertragsschema produziert immer Zeilen. Um zu trennen, was Befund über *diese* Route ist
und was Artefakt des Schemas, werden dieselben Pflichten grob gegen zwei weitere
**geschlossene** Zeilen derselben Tabelle gefüllt:

- **N-A: „Uniform Frey trace-source bound"** (closed; `PA` Z. 1186–1187, Detail Z. 438–446).
  Readout = Nilpotenzordnung der guten Hecke-Spuren; geschlossen, weil diese „grows without
  bound along the family".
- **N-B: „Tamagawa and component budgets"** (closed; `PA` Z. 1161–1162). Geschlossen, weil
  „Unweighted component data underpays the prime-weighted Szpiro sum".

| Posten | Feuert bei N-A? | Feuert bei N-B? | Konsequenz |
|---|---|---|---|
| **M1** — Readout nicht log-volumetrisch | **ja** (Nilpotenzordnung) | **ja** (Komponentendaten) | **Artefakt.** Betrifft jede abc-seitige Route; kein Befund über F1 → nicht gezählt |
| **A1 generisch** — „Ziel ist keine feste Halbgerade" | **ja** (asymptotisches Ziel) | ja | generischer Teil ist **Artefakt** |
| **A1′ Quantorenklausel** — `C_ε` unabhängig von `E`, `q`, `N_E` | **nein** (kein ε-Familien-Ziel mit Konstante) | nein | **überlebt** → gezählt |
| **A2** — typerhaltende Aggregation | **nein** (keine Aggregation über `q`; Einzeluniformitätsaussage) | nein (Budgetvergleich, keine Ledger-Summation) | **überlebt** → gezählt |
| **B1 generisch** — „geliefert muss kleiner sein als gefordert" | ja | ja | trivial, **Artefakt** |
| **B1 Schwelle mit Zahl** — pro Stelle `O(log N_E / log q)` | **nein** (keine Primstellensumme) | nein | **überlebt** → gezählt |
| **O6-Funktionalbefund** — verschiedene Funktionale | — | **ja, wörtlich** („unweighted" vs. „prime-weighted") | bestätigt: **etabliertes Schliessungsvokabular**, nicht neu |

Der Durchgang hat zwei Posten entwertet, die zunächst wie Funde aussahen (M1 und die
generische Hälfte von A1), und einen Verdacht bestätigt (der Funktional-Befund ist die
Hausschliessungsform dieser Tabelle, keine Entdeckung). Das ist der Zweck des Gates.

---

## 6. Bilanz

### 6.1 Gezählte Posten

| Kennung | Art | Inhalt in einem Satz | Nächste Baseline und Delta |
|---|---|---|---|
| **A1′** | NEUE ANFORDERUNG | Quantorenordnung `∀ε ∃C_ε` mit `C_ε` unabhängig von `E`, `q`, `N_E` muss vor der Linkage festgeschrieben werden, sonst wandert die Zielhalbgerade mit dem beschränkten Objekt | (b) Nr. 2 fordert Uniformität der **linken** Seite; A1′ fordert die Gestalt der **rechten** und die Normalisierungsentscheidung, die O2 überhaupt erst instanziierbar macht |
| **A2** | NEUE ANFORDERUNG | Der Aggregationsschritt `Σ_q` ist typvernichtend und muss als typerhaltend nachgewiesen werden, sonst ist der Container ohne Skala | (b) Nr. 5 fordert, **dass** aggregiert wird; A2 fordert, **wie** — und die Zeile ist im publizierten Instrument selbst als noch nicht adoptiert markiert (`CERT` Z. 474–478) |
| **B1** | NEUES AUSSCHLUSSKRITERIUM | Pro Stelle `O(log N_E / log q)`; Kandidaten mit polynomialer Konsequenz in `rad`/`N_E` scheiden aus — **unabhängig vom Objektabgleich** | (a) nennt den Objektbruch qualitativ; B1 nennt die Schwelle als Zahl und ist damit als Vorfilter anwendbar, bevor ein Transfer versucht wird |

**Zahl der neuen Anforderungen/Ausschlusskriterien: 3** (2 Anforderungen, 1
Ausschlusskriterium).

**Warum A1′ und B1 getrennt zählen.** Beide betreffen die Zielseite und sehen deshalb wie
zwei Hälften desselben Postens aus. Sie sind es nicht, und der Unterschied ist operativ:
**A1′ bindet die Konstante** und ist durch **Deklaration** erfüllbar — man schreibt die
Quantorenordnung vor der Linkage fest, und die Pflicht ist abgegolten, ohne dass sich am
Kandidaten etwas ändern muss. **B1 bindet die Wachstumsrate** und ist durch keine
Deklaration erfüllbar — ein Kandidat, dessen Konsequenz polynomial in `rad`/`N_E` ist,
bleibt ausgeschlossen, gleichgültig wie sauber die Quantoren gesetzt sind. Eine Auflage,
die man erfüllen kann, indem man sie aufschreibt, und ein Filter, den man nur durch einen
anderen Satz passiert, sind verschiedene Posten. Hielte diese Trennung nicht, wäre die
Zählung 2 statt 3 — das Verdikt in § 7 bliebe davon unberührt.

### 6.2 Ausdrücklich nicht gezählt

- **M1 (Readout-Typ, O1):** Br_xi verlangt einen log-volumetrischen Readout; alle
  abc-seitigen Grössen sind arithmetische Grad-/Längenfunktionale. Am Nullmodell als
  Artefakt erkannt. **Als Methodenbefund festgehalten:** Eine Anwendung von Br_xi im
  abc-Programm ist nur nach einer ausdrücklichen Verbreiterung von O1 auf „konkreter
  additiver Readout auf deklarierter Skala" gedeckt; diese Verbreiterung ist bisher
  nirgends beschlossen und gehört, wenn sie beschlossen wird, in `BCM`.
- **O4 / Zirkularität:** wörtlich `K2` Nr. 4.
- **O5 / Dimensionsfaktor `D`:** Schärfung von `K2` Nr. 3.
- **O6 / Funktional- und Indexmengenbruch:** explizite Form von Baseline (a); teilt das
  Vokabular mit der Tamagawa-Zeile.
- **O7 / Trichotomie:** Paper A führt sie selbst als conditional.

---

## 7. Verdikt

**F1 TRÄGT — eingeschränkt.**

Das Kill-Kriterium lautete: null neue Ausschlusskriterien oder prüfbare Anforderungen ⇒
verworfen. Nach Abzug aller Posten, die auf die deklarierte Baseline fallen, und nach dem
Nullmodell-Durchgang, der zwei weitere Posten als Schema-Artefakte entwertet hat, bleiben
**drei**. Damit ist die Instanziierung keine Umetikettierung.

Sie ist aber auch kein grosser Fund, und das gehört ins Verdikt: Zwei der drei Posten
(A1′, A2) sind **Auflagen an die Form** eines künftigen Beweises, keine mathematischen
Hindernisse; nur B1 schliesst eine Kandidatenklasse aus, und tut das mit einer Schwelle,
die im Nachhinein elementar ist. Der inhaltlich wichtigste Ertrag steht nicht in der
Zählung, sondern in § 4.2: Die Route scheitert nach Reparatur ihres gebuchten
Schliessungsgrundes an einer **anderen** Pflicht (O4, Erlaubtheit der Identifikation) als
an der, die die Routenkarte nennt.

Was F1 ausdrücklich **nicht** liefert, in Übereinstimmung mit `KONV` § 4.2: keinen
Beweisweg, keine radikalsensitive Grösse, keine Aussage darüber, ob eine typisierte
Ungleichung existiert. Die Instanziierung hat den Rest der Route von einer Negativformel in
eine Spezifikation überführt — genau das, was der Kandidat versprochen hat, und nicht mehr.

---

## 8. Nächster prüfbarer Schritt und sein Kill-Kriterium

**Schritt (Papierschritt, kein Compute).** Den O4-Befund aus § 4.2 zu einem **Prädikat**
machen und als Vorfilter über die noch nicht geschlossenen Zeilen der Paper-A-Routenkarte
laufen lassen. Das Prädikat ist bereits ausformuliert vorhanden (`K2` Z. 125–127): Die
rechte Seite eines Kandidaten darf nicht von Modulargrad, Ziel-Kongruenzideal, `L(Ad E,1)`
oder dem Periodenziel abhängen. Zu prüfende Zeilen: *Adjoint Fitting/Selmer channel*
(living), *Composite content and primitive structure* (open), *Frey period / modular-degree
scale* (surviving target). Ergebnis wäre je Zeile: Prädikat erfüllt / verletzt / nicht
entscheidbar am vorhandenen Text.

**Warum dieser Schritt und nicht ein anderer.** Er verwertet den einzigen Befund, der nicht
Formauflage ist, er kostet keine Rechenzeit, und er ist zweiseitig (G1): Beide Ausgänge sind
informativ und keiner ist vorhersehbar.

**Kill-Kriterium.** Schliesst das Prädikat **keine** der geprüften Zeilen aus (alle
vermeiden die vier Grössen ohnehin) **oder** schliesst es **alle** aus (jede offene Route
ist zirkulär), trägt es null Information und wird als Filter verworfen — im zweiten Fall
allerdings mit einer eigenen, dann gesondert zu prüfenden Konsequenz für die
Zirkularitäts-Triage. Ein Zwischenergebnis (mindestens eine Zeile erfüllt, mindestens eine
verletzt) macht das Prädikat zu einem brauchbaren Vorfilter.

**Zweiter, nachgeordneter Schritt.** A2 gegen ein zweites Ziel instanziieren (No-Escape-
Trichotomie / FAQS-M\*, entspricht `KONV` Empfehlung 8). Kill-Kriterium dort: Feuert A2
identisch und ohne routenspezifischen Inhalt, ist es eine Eigenschaft der FAQS-Formelgestalt
und gehört in die Zieldefinition von Paper A, nicht in ein Routenregister.

---

*Erstellt unter `<concurrency-guard>` (abc/). Register-Nachtrag in `ABC_EXPEDITION_PROOFNOTE_10_SCLASS_METHOD_DECISION.md`.*


---

## Abnahme-Vermerk (Operator, 2026-08-14)

Abgenommen. Geprüft: (1) Kernbefund § 4.2 gegengelesen — das Reparatur-Gedankenexperiment
(„angenommen, O1 ist erfüllt — was bindet dann?") ist methodisch sauber und trägt das
Ergebnis: Nach Reparatur des gebuchten Schliessungsgrundes bindet **O4 (Erlaubtheit der
Identifikation)**, nicht O1; die Routenkarten-Zelle nennt also den oberflächlicheren Grund.
Die Selbsteinschränkung („O4 ist nicht neu im Korpus, neu ist die Relokation") ist genau die
Ehrlichkeit, die hier zählt. (2) Kill-Kriterium ehrlich angewandt: 3 Posten nach Abzug der
Baseline UND nach einem G2-Nullmodell-Durchgang, der zwei weitere Posten als Schema-Artefakte
entwertet hat — dass der Bericht sein eigenes Ergebnis kleinrechnet, statt es aufzublasen,
erhöht seine Belastbarkeit. (3) Claim-Disziplin eingehalten: kein Beweisweg behauptet, keine
Statusänderung an ROUTENKARTE_2, Registerzeile korrekt in `ABC_EXPEDITION_PROOFNOTE_10_SCLASS_METHOD_DECISION.md`.

**Operator-Einordnung:** F1 hat geleistet, was der Konvergenzbericht ihm zugetraut hat — den
Rest der Route von einer Negativformel in eine Spezifikation zu überführen — und nicht mehr.
Der praktisch wertvollste Ausgang ist B1 (Schwelle `O(log N_E / log q)` als objektunabhängiger
**Vorfilter**) und der O4-Relokationsbefund. Der vorgeschlagene Folgeschritt (O4 als Prädikat
über die offenen Routenkarten-Zeilen) ist billig, zweiseitig und hat ein sauberes
Kill-Kriterium — er ist damit ein legitimer nächster autonomer Kandidat, aber KEIN
Selbstläufer: Er berührt die Routenkarten-Bewertung, deshalb wird sein Ergebnis vorgelegt,
bevor Statuszellen angefasst werden.
