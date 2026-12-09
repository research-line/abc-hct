# K2: Verhältnisschranken unter K_4-Freiheit — positive Schranke und Schärfe

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-08-24):** Dieses Dokument enthält 3 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT (Abschnitte 1 und 2).

**Datum:** 2026-08-23 (Session ox-alpha/Hermes, Loop #2)
**Status:** UNTER K_4-FREIHEIT EXAKTE VERHÄLTNISSCHRANKE BEWIESEN /
SCHÄRFE DURCH DISJUNKTE DREIECKE BELEGT / ARITHMETISCHE REALISIERBARKEIT
DER BEDINGUNG OFFEN / α, β, abc UNVERÄNDERT OFFEN
**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 0. Importierter Ausgangspunkt

Gebunden ist

```text
K2_RATIO_GATE_UNBOUNDED_FAMILY_V1_2026-08-23.md
```

dort: `sup_(E,S) sigma_3^cut(S)/sum_(e in S)a_e = +infinity` auf der
Cliquen-Familie `(Q_m,K_m)`; offene Frage: Verhältnisschranken unter
kontrollierten Graphbedingungen, Kandidat `K_4`-Freiheit.

## 1. Satz 4 — Verhältnisschranke unter K_4-Freiheit

Sei `Gamma_E` `K_4`-frei (keine vier pairwise adjacenten Knoten), sei
`B subset Q` mit `|B|>=3` und sei `T(B)` die Menge der Dreiecke von
`Gamma_E[B]`.

**Satz 4.** Unter `K_4`-Freiheit gilt exakt

```text
sigma_3(B) = sum_(T in T(B)) w(T),
sigma_3^cut(S) = sum_(T in T(S)) w(T),                    (7)
```

wobei `T(S)` die Dreiecke sind, die mindestens eine geschnittene Kante
enthalten; und es gilt die Majorante

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Ein Dreieck mit einer entfernten Kante kann in `Gamma_E-S` weiterhin
> zusammenhängend sein. Korrekt ist
> `T_cut(S)={T: T liegt in keinem Komponentenblock}`.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.3

```text
sigma_3^cut(S)
 <= sum_(e in S) a_e * tau(e),                            (8)
tau(e):=#{Dreiecke von Gamma_E, die e enthalten}<=m-2.
```

Insbesondere ist `sigma_3^cut(S)` unter `K_4`-Freiheit durch
kantengebundene Daten plus lokale Dreieckszahlen kontrolliert.

**Beweis von (7).** Ein nichtleerer Kern `cap_(q in S')O_q` mit
`#S'>=4` erzeugte eine `K_4`, im Widerspruch zur Hypothese. Also
verschwinden alle Kerne der Ordnung `>=4` exakt, und die Definition
von `sigma_3` reduziert sich auf die Summe über die Dreiecke.
Zerschnitten ist ein Kern genau dann, wenn sein Dreieck eine
geschnittene Kante enthält (sonst läge es vollständig in einem Block).
`qed`

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Nur die Hinrichtung gilt: Ein zerschnittenes Dreieck enthält mindestens
> eine entfernte Kante zwischen Komponenten. Die Umkehrung scheitert schon
> beim Dreieck mit genau einer entfernten Kante.
> Mit `T_cut(S)` bleibt die nachfolgende Majorante beweisbar.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.3

## 2. Beweis der Schranke (8)

Jedes zergeschnittene Dreieck `D` enthält mindestens eine geschnittene
Kante. Ordne jedem Dreieck `D` eine solche Kante `e(D)` zu (z.B. die
kleinste). Dann

```text
sum_(T in T(S)) w(T)
 <= sum_(e in S) sum_(D: e(D)=e) w(D)
 <= sum_(e in S) sum_(D supseteq e) w(D).
```

Für feste Kante `e={q,q'}` gilt nach (1)-Typ Mengenidentität

```text
O_q ∩ O_q' ∩ O_q'' ⊆ O_q ∩ O_q',
```

also `w(D)<=a_e` für jedes Dreieck `D supseteq e`. Die Zahl der
Dreiecke durch `e` ist höchstens `m-2`. Somit

```text
sum_(T in T(S)) w(T)
 <= sum_(e in S) a_e*min(tau(e), m-2),
```

was (8) beweist. `qed`

**Wichtige Präzisierung:** Anders als im Cliquenfall ist hier
`tau(e)` lokal begrenzt, aber **nicht** konstant. Die Schranke (8)
liefert daher noch keine rein kantendatengestützte Kontrolle; sie
benötigt zusätzlich die lokale Dreiecksstruktur.

## 3. Schärfeanalyse und korrigierte Supremumsaussage

Sei `Gamma_E` die disjunkte Vereinigung von `t` Dreiecken, jeder Orbit
auf genau einem Dreieck (`d_o=1`), Schnitt = alle Kanten eines
Dreiecks. Dann pro Dreieck: `sigma_3^cut=1`, `sum_(e in S)a_e=3`,
also global exakt

```text
R = t/(3t) = 1/3.                                        (9)
```

Vergleich mit (8): Hier ist `tau(e)=1` für jede Kante, also
`sum_(e in S)a_e*tau(e)=3t >= t=sigma_3^cut`: Die Schranke (8) ist auf
dieser Familie nicht scharf (Faktor 3); sie bleibt aber endlich und
kantengebunden.

**Korrekte Supremumsaussage unter `K_4`-Freiheit.** Die in einer
früheren Fassung dieser Note formulierte Schranke
`R<=max(1/3, sup_e tau(e)/3)` ist so **falsch** und wird hiermit
zurückgezogen: Ein zergeschnittenes Dreieck kann drei geschnittene
Kanten haben, deren `a_e` alle kleiner als `w(D)` sind (nur eine von
ihnen liegt mit dem Dreieckskern zusammen); die Zuordnung im Beweis
von (8) liefert nur `w(D)<=a_(e(D))` für die **gewählte** Kante,
nicht Summengleichheit. Exakt beweisbar bleiben:

```text
(i)   sigma_3^cut(S) <= sum_(e in S) a_e*tau(e)          (8)
      mit tau(e)<=m-2;
(ii)  R_E(S) <= sigma_3^cut/1 nach unten durch die
      disjunkten Dreiecke beliebig nahe an 1/3,
      nach oben durch (8) kontrolliert, solange
      sup_e tau(e) familienuniform beschränkt ist.
```

Eine geschlossene Formel für das Supremum unter `K_4`-Freiheit wurde
**nicht** bewiesen; insbesondere ist der Wert des Supremums bei
unbeschränktem lokalem `tau(e)` offen. Die Konstruktion zeigt
lediglich Endlichkeit der Dreiecksbeiträge pro Kante — nicht die
Endlichkeit des Verhältnisses ohne weitere Kontrolle von `tau`.

> **NACHTRAG [ox-alpha 2026-08-23] — KORREKTUR:** Eine frühere Fassung
> behauptete `R<=max(1/3,sup tau(e)/3)` als "exakte Bestimmung". Diese
> Ungleichung ist unbewiesen und im Allgemeinen falsch; sie wurde
> gestrichen. Maßgeblich ist allein Satz 4 in der Form (7)/(8).

## 4. Arithmetische Realisierbarkeit: offen, aber vertraglich eingeordnet

Ob `K_4`-freie Überlappungsgraphen in der Standard-Frey--HCT-Familie
tatsächlich auftreten (oder gar generisch sind), ist eine arithmetische
Frage an den Familienvertrag; sie wurde hier weder bewiesen noch
widerlegt. Solange das offen ist, ist (10) eine bedingte Strukturaus-
sage über zulässige Graphklassen, keine Aussage über tatsächliche
`Q_tau(E)`.

## 5. Fortschritt und Restpflicht

Neu und exakt:
- Satz 4: Unter `K_4`-Freiheit verschwinden alle Kerne der Ordnung
  `>=4`; `sigma_3^cut` ist dreieckweise und durch
  `sum_(e in S)a_e*tau(e)` majorisiert (Beweise komplett).
- Disjunkte-Dreiecke-Konstruktion: `R=1/3` erreichbar; die Schranke
  (8) ist dort nicht scharf (Faktor 3).
- Zurückgezogen: eine zu optimistische geschlossene Supremumsformel;
  das Supremum unter `K_4`-Freiheit bei unbeschränktem lokalem
  `tau(e)` ist offen.
- Präzise Einordnung: Bedingte Strukturaussage; Realisierbarkeit der
  Graphbedingung im Familienvertrag offen.

Weiterhin offen (unverändert): familienuniforme Schranken für
Graphgröße, Kerne, Ränge, Überlappungen, Ersttrennradien sowie die
Realisierbarkeit von Graphbedingungen; damit α, β, FAQS, JBOUND und abc.
