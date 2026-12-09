# K2: Beschränkte Orbitmultiplizität — exakte Hochkernelimination

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-08-24):** Dieses Dokument enthält 3 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT (Status und Satz 5(c)).

**Datum:** 2026-08-23 (Session ox-alpha/Hermes, Loop #3)
**Status:** UNTER ORBITMULTIPLIZITÄT `<=2`: ALLE HOCHKERNE EXAKT NULL,
SCHNITTBILANZ = WALDFORM OHNE WALDHYPOTHESE / SUPREMUM DES
VERHÄLTNIS-GATES DANN EXAKT 1/3 / ARITHMETISCHE REALISIERBARKEIT OFFEN /
α, β, abc UNVERÄNDERT OFFEN

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Bei `m_o<=2` ist das definierte Dreierverhältnis `R=0`, nicht `1/3`.
> Außerdem gilt die Wald-Schnittformel mit der Summe aller entfernten
> Kanten nicht auf beliebigen Graphen.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.4

**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 0. Importierter Ausgangspunkt

Gebunden sind

```text
K2_RATIO_GATE_UNBOUNDED_FAMILY_V1_2026-08-23.md   (Gate tot auf K_m)
K2_K4_FREE_RATIO_BOUND_V1_2026-08-23.md           (bedingte Majorante)
```

Offen blieb: Verhältnisschranken unter kontrollierten Graphbedingungen.
Diese Note behandelt den zweiten Kandidaten: **beschränkte Orbit-
multiplizität**, und liefert dort eine vollständig explizite Auflösung.

## 1. Satz 5 — Multiplizität `<=2` eliminiert alle Hochkerne

Sei die Orbitmultiplizität beschränkt:

```text
m_o(Q):=#{q in Q: o in O_q} <= 2  für jeden Orbit o.      (11)
```

**Satz 5.** Unter (11) gilt exakt:

```text
(a) sigma_k(B)=0 für alle k>=3 und alle B subset Q;
(b) r_B=sum_(q in B)r_q - sum_(e in E(Gamma_E[B]))a_e     (12)
    für alle B — die Waldformel ohne Waldhypothese;
(c) sum_(D in P(Gamma_E,S))r_D=r_Q+sum_(e in S)a_e        (13)
    für alle Schnitte S;
(d) R_E(S):=sigma_3^cut(S)/sum_(e in S)a_e=0,
    insbesondere sup R_E(S)=0 < 1/3.                      (14)
```

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Teil (c) ist für redundante entfernte Kanten falsch. Korrekt ist
> `sum_D r_D=r_Q+sigma_2^cut(S)=r_Q+sum_(e in S_sep)a_e`,
> wobei `S_sep` nur Kanten mit Endpunkten in verschiedenen Komponenten
> von `Gamma_E-S` enthält. Im Wald ist `S_sep=S`.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.4

Der Überlappungsgraph kann dabei beliebig viele Dreiecke enthalten.

**Beweis.**
(a) Ein nichtleerer Kern `cap_(q in S')O_q` mit `#S'>=4` erfordert
einen Orbit auf mindestens vier Trägern, im Widerspruch zu (11).
Also sind alle Gewichte `w(S')=0` für `#S'>=4`, und `sigma_k=0` für
`k>=4`. Für `k=3`: Ein Dreikern mit Gewicht `w>0` erfordert einen
Orbit auf drei Trägern — ebenfalls Widerspruch zu (11). Also auch
`sigma_3=0`.

(b) folgt aus Lemma 1 der Vorgängerkette mit verschwindenden
Hochkernsummen; dies ist exakt Formel (27) von Proposition 23, nun
aber **ohne jede Graphhypothese** — der Graph darf Dreiecke enthalten,
weil kein einzelner Orbit sie erzeugt (die drei Kanten eines Dreiecks
kommen dann von drei verschiedenen Orbits).

(c) ist Satz 2 bei verschwindenden geschnittenen Hochkernen.

(d) unmittelbar. `qed`

**Bemerkung (scharfer Kontrast zum Cliquenfall).** Auf `(Q_m,K_m)`
mit einem Orbit auf allen `m` Knoten gilt `m_o=m`; dort wächst das
Verhältnis wie `(m-2)/3`. Die Multiplizitätsschranke (11) ist also
genau die Bedingung, die den Hochkerneinfluss tötet — nicht die
Dreiecksfreiheit selbst: Dreiecke aus **paarweisen verschiedenen**
Orbits sind unschädlich.

## 2. Zwischenstufe: Multiplizität `<=k` und endliche Korrekturordnung

Allgemein gilt unter `m_o<=k`:

```text
sigma_j(B)=0 für alle j>k,                                (15)
```

und die Inklusion--Exklusion bricht nach endlich vielen Termen ab.
Für `k=3` bleibt genau ein Hochkernterm (`sigma_3`), der durch
Lemma 3 der Majorisierungsnote kontrolliert ist. Damit liegt die
vollständige Skala bereit:

| Bedingung | Hochkernterme | Verhältnis-Gate |
|---|---|---|
| `m_o<=2` | keine | `R=0` exakt |
| `m_o<=3` | nur `sigma_3` | durch `(n-2)/3`-Majorante kontrolliert |
| unbeschränkt | alle | `R=(m-2)/3 -> infinity` (tot) |

Scharfheit der Stufen: `m_o<=2` wird realisiert vom Wald und vom
Dreieck aus drei verschiedenen Orbits (dort `R=0`, obwohl Dreiecke
vorliegen); die Grenze `m_o=3` wird vom Uniform-Dreieck erreicht
(`R=1/3`, also kann keine Schranke unter 1/3 unter bloßer Dreier-
Zulässigkeit gelten); `m_o>=4` wächst auf der Cliquenfamilie
unbeschränkt. Die Tabelle ist damit in beiden Richtungen belegt:
Jede Lockerung der Bedingung ändert das Gate exakt an der angegebenen
Stelle.

## 3. Arithmetische Einordnung: was (11) bedeuten würde

Übersetzt man (11) in die Sprache des Familienvertrags: Kein
tatsächlicher Ausnahmezweigorbit `[g]` trägt auf mehr als zwei
Ausnahmeprimzahlen `q in Q_tau(E)`. Das ist eine starke
Verteilungsaussage über die Hecke-Orbitstruktur; ob sie familienuniform
gilt (oder unter welchen lokalen Typen `tau`), ist eine arithmetische
Frage, die hier weder bewiesen noch widerlegt wurde. Bemerkenswert:
Im Waldfall von Proposition 23 war dieselbe Formel nur unter der
Graphbedingung verfügbar; Satz 5 zeigt, dass die **echte** treibende
Größe die Orbitmultiplizität ist, nicht die Dreiecksfreiheit — der
Wald war ein Spezialfall davon.

## 4. Fortschritt und Restpflicht

Neu und exakt:
- Satz 5: Unter Orbitmultiplizität `<=2` verschwinden alle
  Hochkerne exakt; Waldformeln gelten auf beliebigen Graphen inklusive
  Dreiecken; Verhältnis-Gate identisch null.

> **NACHTRAG [P 2026-08-24] — PRÄZISIERT**
> Die Rangformel (12) gilt; die Schnittformel gilt nur mit
> `sigma_2^cut(S)` beziehungsweise `S_sep`, nicht mit allen Kanten aus `S`.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.4
- Endliche Abbruchskala für `m_o<=k` (15) mit scharfen Stufenbeispielen.
- Strukturelle Einordnung: Die treibende Größe hinter Proposition 23
  ist die Orbitmultiplizität, nicht die Dreiecksfreiheit.

Weiterhin offen (unverändert): arithmetische Realisierbarkeit der
Multiplizitätsbedingungen im Familienvertrag; familienuniforme
Schranken für Graphgröße, Kerne, Ränge, Ersttrennradien; damit α, β,
FAQS, JBOUND und abc.
