# K2: Wachstumsfamilie für das Verhältnis-Gate — Supremum ist unbeschränkt

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-08-24):** Dieses Dokument enthält 3 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT (Abschnitt 4).

**Datum:** 2026-08-23 (Session ox-alpha/Hermes, Loop #1)
**Status:** VERHÄLTNIS-GATE NEGATIV GESCHLOSSEN: `sup sigma_3^cut(S) /
sum_(e in S)a_e = +infinity` über die Familie / Konsequenz für die
Partitionsroute exakt / α, β, abc unverändert offen

> **NACHTRAG [P 2026-08-24] — PRÄZISIERT**
> Bewiesen ist die Unbeschränktheit nur über abstrakten Stützmodellen.
> Für tatsächliche Frey--HCT-Familienmitglieder fehlt eine
> Realisierbarkeitsbrücke; deren Supremum bleibt offen.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §§3.2 und 3.7
**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 0. Importierter Ausgangspunkt

Gebunden ist

```text
K2_TRIANGLE_CORE_PAIR_MAJORIZATION_SHARPNESS_V1_2026-08-23.md
```

dort Lemma 3 (Dreieckskern-Majorante, scharf) und die offene Frage nach
dem Verhältnis-Gate

```text
R_E(S):=sigma_3^cut(S) / sum_(e in S)a_e,
R_*:=sup_(E,S) R_E(S).                                   (0)
```

Diese Note beantwortet das Gate: `R_*=+infinity`. Die Konstruktion ist
rein kombinatorisch und benötigt keine arithmetischen Daten jenseits
der bereits im Standardvertrag erlaubten Orbitträger.

## 1. Konstruktion der Familie

Für `m>=3` sei `Q_m={q_1,...,q_m}` und es gebe genau einen Orbit `o`
mit `d_o=1`, dessen Träger alle `m` Knoten umfasst; keine weiteren
Orbits. Das ist ein zulässiges Überlappungsmuster (jeder Teilmenge
`S' subset Q_m` mit `#S'>=2` hat Gewicht `w(S')=1`).

Der Graph `Gamma` ist die vollständige Clique `K_m`. Wähle als
Schnittmenge `S_m:=E(Gamma)` (alle Kanten geschnitten); dann sind alle
Blöcke Singletons.

```text
sum_(e in S_m)a_e = binom(m,2)*1 = m(m-1)/2.             (1)

sigma_3^cut(S_m): Alle Tripel sind zergeschnitten,
 = binom(m,3)*1 = m(m-1)(m-2)/6.                         (2)
```

## 2. Exakte Auswertung des Verhältnisses

```text
R(Q_m,S_m) = [m(m-1)(m-2)/6] / [m(m-1)/2] = (m-2)/3.     (3)
```

Also

```text
sup_(E,S) R_E(S) >= sup_m (m-2)/3 = +infinity.
```

Das Verhältnis-Gate ist negativ geschlossen: Es gibt **keine**
familienuniforme Schranke an `R_E(S)` — selbst nicht unter
Beschränkung auf vollständige Duplikationsschnitte.

## 3. Konsistenz mit der Majorante von Lemma 3

Lemma 3 liefert bei `B=Q_m`:

```text
(1/3)*sum_e a_e*(m-2) = (1/3)*(m(m-1)/2)*(m-2)
 = binom(m,3),                                           (4)
```

exakt gleich `sigma_3(Q_m)=binom(m,3)`: Auch auf der ganzen Familie
ist die Majorante scharf, nicht nur am Einzeltripel. Damit ist
bestätigt, dass das Wachstum von `R` nicht an einer Verbesserung der
Majorante hängen bleiben kann — die Schrankenkette ist zugleich im
Limit exakt.

## 4. Konsequenz für die Partitionsroute

Die Schnittbilanz (Satz 2 der Vorgängernote) enthält den Term
`+sigma_3^cut(S)`. Auf `Q_m` gilt beim Vollschnitt

```text
sum_D r_D - r_Q = m - 1 = sum_(e in S_m)a_e - sigma_3^cut(S_m)
 = [m(m-1)/2] - [m(m-1)(m-2)/6],
```

was man direkt nachrechnet: Für `m=3`: `3-1=2=3-1`. `=`
stimmt. Für großes `m` dominiert der kubische Dreieckskernterm den
quadratischen Kantenterm; jede Kontrollstrategie, die nur
`sum_(e in S)a_e` sieht, unterschätzt die wahre Blockrangsumme
beliebig stark.

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Der Dreierkern hat in Satz 2 ein Minuszeichen. Die angegebene
> Identität ist für `m>=4` falsch, weil alle höheren Kerne fehlen
> (bei `m=4`: `3 != 6-4`). Korrekt ist
> `m-1=sum_(k=2)^m(-1)^k binom(m,k)`; die höheren Kerne heben
> die großen Einzelterme alternierend auf. Daher folgt keine
> beliebige Unterschätzung der wahren Blockrangsumme.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.2

**Präzisierte Restpflicht.** Da das rohe Verhältnis-Gate tot ist,
lautet die nächste beweisbare Frage: Gibt es eine natürliche
Graphbedingung (z.B. `K_4`-Freiheit, maximale Orbitmultiplizität
`<=k`, oder Degeneriertheit) unter der `R_E(S)` familienuniform
beschränkt wird? Ohne eine solche Bedingung bleibt die Hochkern-
korrektur unkontrolliert; α, β und abc bleiben davon unberührt offen.
Keine dieser Bedingungen ist bisher aus dem Familienvertrag
hergeleitet.

## 5. Fortschritt und Restpflicht

Neu und exakt:
- Explizite Familie `(Q_m,K_m,ein Orbit)`, auf der
  `R=(m-2)/3 -> infinity`: das Verhältnis-Gate ist negativ
  geschlossen.

> **NACHTRAG [P 2026-08-24] — PRÄZISIERT**
> „Familie“ bezeichnet hier nur die abstrakte Modellfamilie. Die
> entsprechende Aussage für tatsächliche Vertragsmitglieder ist nicht bewiesen.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.7
- Nachweis, dass die Lemma-3-Majorante auf der ganzen Familie scharf
  bleibt — das Wachstum ist nicht durch bessere Paar-Majorisierbarkeit
  zu beseitigen.
- Exakte Reduktion der nächsten offenen Frage auf kontrollierte
  Graphklassen (`K_4`-frei, beschränkte Orbitmultiplizität,
  Degeneriertheit).

Weiterhin offen (unverändert): familienuniforme Schranken für
Graphgröße, Kerne, Ränge, Überlappungen, Ersttrennradien; damit α, β,
FAQS, JBOUND und abc.
