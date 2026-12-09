# K2: Allgemeines Orbitrang-Gesetz und exakte Schnittbilanz auf beliebigen Überlappungsgraphen

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-08-24):** Dieses Dokument enthält 3 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT (Abschnitt 3).

**Datum:** 2026-08-23 (Session ox-alpha/Hermes)
**Status:** EXAKTE GEWICHTETE INKLUSION--EXKLUSION BELIEBIGER ORDNUNG /
EXAKTE SCHNITTBILANZ MIT GESCHNITTENEN HOCHKERNEN / UNIFORMES WACHSTUM OFFEN

> **NACHTRAG [ox-alpha 2026-08-23] — NUMERIK IST KEIN BELEG:** Die unten
> genannten Brute-Force-/Simulationsläufe sind ein heuristischer
> Plausibilitätscheck und KEINE Verifikation im Sinne der Pipeline.
> Getragen wird Lemma 1 und Satz 2 ausschließlich durch die geschriebenen
> Beweise (Abschnitte 2 und 3).
**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 0. Importierter Ausgangspunkt

Gebunden sind

```text
K2_FOREST_ORBIT_RANK_CUT_LAW_V1_2026-08-22.md
SHA-256 7499a247fc2c330bf9368756a974939054d10014fe1b88d30ee131d5de907ef8

K2_Bridge_Obligations_v0_en.tex v0.24
SHA-256 d1bacc4e8d7569a30cc2200da91ecbcb22b9c179465ec23debc90d8116c7b020

K2_Bridge_Obligations_v0_ger.tex v0.24
SHA-256 bd18654274410c8d7152e7cbcdbc0911e9dfdecf1b15e6a26e9bd6a79367fea4
```

Fixiere `E`, setze `Q=Q_tau(E)`. Für einen tatsächlichen Zweigorbit
`o=[g]` sei `d_o=[K_g:Q]>0`; für `B subset Q` sei

```text
O_B=union_(q in B)O_q,   r_B=sum_(o in O_B)d_o.
```

Der Überlappungsgraph `Gamma_E` verbinde genau die Paare mit
`O_q intersection O_q' != emptyset`. Im Waldfall gilt nach
Proposition 23 die zweiteilige Formel (27)/(28):

```text
r_B=sum_(q in B)r_q - sum_(e in E(Gamma_E[B]))a_e,      (W)
sum_(D in P(Gamma_E,S))r_D = r_Q + sum_(e in S)a_e.
```

## 1. Gewichte und Hochkerne

Für `k>=2` definiere die gewichteten K-Kerne

```text
sigma_k(B):=sum_(S subset B, #S=k) w(S),
w(S):=sum_(o in cap_(q in S)O_q) d_o,
w(S)>0 falls der Durchschnitt nichtleer ist.            (1)
```

`w({q,q'})=a_e` ist genau der gewichtete Kantengrad aus
Proposition 23. Ein Orbit mit Knotenmultiplizität `m_o(B)=#{q in B:
o in O_q}` trägt zu `sigma_k(B)` exakt `binom(m_o,k)*d_o` bei.

## 2. Allgemeines Ranggesetz (beliebige Graphen)

**Lemma 1.** Für jedes `B subset Q`, auch mit Dreiecken und hohen
Cliquen, gilt exakt

```text
r_B = sum_(q in B)r_q
      + sum_(k>=2)(-1)^(k+1) sigma_k(B).                (2)
```

Also `r_B=sum_(q in B)r_q-sigma_2+sigma_3-sigma_4+...`.

**Beweis.** Orbitweise: Der Beitrag eines festen Orbits zu
`sum_(q in B)r_q-r_B` ist `(m_o(B)-1)d_o`. Sein Beitrag zur rechten
Seite von (2), von `sum_(q in B)r_q` aus gesehen, ist

```text
-d_o*sum_(k=2)^(m_o)(-1)^k binom(m_o,k)
 = -d_o*(m_o-1),
```

weil `sum_(k=0)^(m_o)(-1)^k binom(m_o,k)=0` die Summe ab `k=2` auf
`m_o-1` normiert. Beide Seiten stimmen Orbit für Orbit. `qed`

**Waldspezialfall.** Ist `Gamma_E` dreiecksfrei, liegt jeder Orbit auf
höchstens zwei Trägern, alle `sigma_k` mit `k>=3` verschwinden, und
(2) ist exakt (W). Konsistenz belegt.

**Explizite erste Korrekturstufen:** siehe (2); jede Dreiecks-
überlappung wird zurückaddiert, jede Vierfachüberlappung wieder
abgezogen usw. — klassische Inklusion--Exklusion auf dem
Orbit-Hypergraphen.

## 3. Exakte Schnittbilanz mit geschnittenen Hochkernen

Sei `S subset E(Gamma_E)` eine Schnittmenge und `P(Gamma_E,S)` die
Komponentenpartition von `Gamma_E - S`. Für eine Teilmenge
`S' subset Q` sage `S'` **zergeschnitten**, wenn `S'` in keinem Block
der Partition enthalten ist. Definiere

```text
sigma_k^cut(S)
 := sum_(S' subset Q, #S'=k, S' zergeschnitten) w(S').   (4)
```

Ein zerschnittener Kern kann nichtleeres Gewicht haben: Der gemeinsame
Orbit zweier durch `S` getrennter Endpunkte bleibt real, auch wenn
seine Kante entfernt wurde.

**Satz 2 (allgemeine Schnittbilanz).** Exakt gilt

```text
sum_(D in P(Gamma_E,S)) r_D
 = r_Q + sum_(k>=2)(-1)^k sigma_k^cut(S).
                                                        (5)
```

Also `r_Q` minus der geschnittenen Paarüberlappungen, plus die
geschnittenen Dreieckskerne, minus die geschnittenen Vierkerne usw.

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Die Vorzeichenprosa ist invertiert. Formel (5) gibt für `k=2,3,4`
> die Folge Plus, Minus, Plus: Paarüberlappungen erhöhen, Dreierkerne
> senken und Viererkerne erhöhen die Blockrangsumme.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.1

**Beweis.** Lemma 1 angewandt auf jeden Block `D` und summiert:

```text
sum_D r_D
 = sum_(q in Q)r_q
   + sum_(k>=2)(-1)^(k+1) sum_D sigma_k(D).
```

Jeder nicht zerschnittene Kern liegt in genau einem Block, jeder
zerschnittene in keinem; daher ist
`sum_D sigma_k(D) = sigma_k(Q) - sigma_k^cut(S)`. Andererseits liefert
Lemma 1 bei `B=Q` wegen `sigma_k^cut(emptyset)=0`:

```text
r_Q = sum_(q in Q)r_q + sum_(k>=2)(-1)^(k+1) sigma_k(Q).
```

Subtraktion beider Identitäten ergibt (5). `qed`

**Waldfall.** Dort sind nur Kerne vom Grad zwei vorhanden; ein
zergeschnittener Zweikern ist genau eine geschnittene Kante mit
Gewicht `a_e`, also ist `sum_(k>=2)(-1)^k sigma_k^cut(S)
=sigma_2^cut(S)=sum_(e in S)a_e`, und (5) ist exakt Gleichung (28)
von Proposition 23 (`sum_D r_D = r_Q + sum_(e in S)a_e`). Die neue
Bilanz verallgemeinert das Schnittduplikationsgesetz ohne Annahme an
die Graphstruktur.

**Interpretation.** Der Schnitt bezahlt im Waldbild die Duplikation
`+sum_(e in S)a_e`; auf beliebigen Graphen kommen alternierend die
geschnittenen Hochkerne hinzu — geschnittene Dreieckskerne erhöhen
die Blockrangsumme zusätzlich, geschnittene Vierkerne senken sie
wieder usw.

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Auch diese Deutung vertauscht die Vorzeichen. Korrekt ist:
> `+sigma_2^cut-sigma_3^cut+sigma_4^cut-...`.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.1

**Prüffälle (Illustration, kein Beleg).**
(a) Zwei Knoten, ein Orbit gemeinsam, alle `d=1`:
`O_q={o,a}`, `O_q'={o,b}`: `r_q=r_q'=2`, `r_Q=3`,
`sigma_2=w({q,q'})=1`, höhere Kerne leer.
Lemma 1 bei `B={q,q'}`: `3 = 4 - 1`. `=` stimmt.
Schnitt `S={e}`: Blöcke `{q},{q'}`, `sigma_2^cut=1`,
(5): `2+2 = 3 + 1`. `=` stimmt.
(b) Dreieck `q,q',q''` mit einem Orbit `o` auf allen drei Trägern,
`d_o=1`, sonst disjunkt je `d=1`: `r_q=r_q'=r_q''=2`, `r_Q=4`,
`sigma_2=3`, `sigma_3=1`. Lemma 1:
`r_B=6-3+1=4`. `=` stimmt.
Schnitt aller drei Kanten: drei Singleton-Blöcke, Summe `6`;
`sigma_2^cut=3, sigma_3^cut=1`, (5):
`6 = 4 + 3 - 1`. `=` stimmt.

## 4. Konsequenz für die Kostenoptimierung

Die exakte Partitionsformel wird zu

```text
U_E^part = min_(S subset E(Gamma_E))
 sum_(D in P(Gamma_E,S)) F_E(r_D, Xi_D),
r_D nach (2) mit den blockweisen Kernen.                (6)
```

Anders als im Waldfall hängen die `r_D` nun von allen Hochkernen ab —
insbesondere von Dreiecksdaten `sigma_3`. Das ist echter
struktureller Mehraufwand, ändert aber nichts an der offenen
Restpflicht: Weder Waldhypothese noch Graphgröße, Kerngewichte,
Ränge oder Ersttrennradien sind familienuniform kontrolliert.
Daher kein α-, β- oder abc-Abschluss.

**Prüffall (Illustration, kein Beleg).**
`O_q={o,a}`, `O_q'={o,b}`, alle `d=1`: `r_q=r_q'=2`,
`sigma_2=w({q,q'})=1`, höhere Kerne leer.
(2) bei `B={q,q'}`: `3 = 4 - 1`. `=` stimmt.
Schnitt `S={e}`: Blöcke `{q},{q'}`, `sigma_2^cut=1`,
(5): `2+2 = 3+1`. `=` stimmt. Waldfall konsistent.

## 5. Fortschritt und Restpflicht

Neu und exakt:
- Allgemeine gewichtete Inklusion--Exklusion (2) für `r_B` auf
  beliebigen Überlappungsgraphen mit expliziten Hochkerngewichten (1);
  Rückführung der Waldformel als Spezialfall.
- Exakte Schnittbilanz (5) mit zerschnittenen Hochkernen (4);
  Verallgemeinerung des Schnittduplikationsgesetzes ohne
  Strukturannahmen.
- Explizite Kostenform (6) der Partitionsroute auf beliebigen
  Graphen inklusive Dreiecksdaten.

Weiterhin offen (unverändert): familienuniforme Schranken für
Graphgröße, Kerne, Ränge, Überlappungen, Ersttrennradien; damit α, β,
FAQS, JBOUND und abc.
