# K2: sicherer Minimalexponent und die geschärfte α0-Schranke

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 08:02 CEST
**Status:** ZWEI-RESULTANTEN-GATE GESCHÄRFT / UNIFORMES WACHSTUM OFFEN
**Claim-Grenze:** Kein Beweis von `α`, `β`, FAQS, JBOUND, CR-2b-b oder
`abc`; kein Registerbooking, Upload oder Release.

## 1. Vorarbeit

Die Notiz
`K2_TWO_RESULTANT_BRANCH_MASS_AND_DISCRIMINANT_RANK_BARRIER_V1_2026-08-22.md`
liefert für zwei disjunkte trennende Hecke-Primträger `S_{E,1}` und
`S_{E,2}` primitive Elemente `Theta_{E,i}` sowie positive
Frey-Komplement-Resultanten

```text
D_{E,i}=|H_{E,i}(t_{E,i})|.
```

Sobald `q∉S_{E,i}` gilt, zählt die Normbewertung jedes nicht-freysche
Orbit-/Primstellenpaar und ergibt

```text
b(E,q)-1 ≤ v_q(D_{E,i}).
```

Die bisherige Partition wählte für jedes `q` nur eine sichere Resultante.
Außerhalb beider Träger sind jedoch beide Resultanten sicher; dort darf der
kleinere ihrer zwei Bewertungswerte verwendet werden.

## 2. Geschärftes α0: Der rationale Frey-Zweig kostet genau eins

Im Standard-Frey--HCT-Vertrag ist `f_E` rational. Über dem maximalen
Hecke-Ideal bei `q` trägt der Frey-Orbit daher genau das Paar
`([f_E],(q))`. Dieses Paar gehört zur gesamten Primstellenfaser
`P_m`, aber nicht zur außergewöhnlichen Orbitmenge. Mit den exakten
Faserzahlen `r_m([g])` folgt deshalb

```text
L_new^exc(E,q)
  ≤ sum_{[g] exceptional} r_m([g])
  ≤ b(E,q)-1.
```

Die letzte Eins ist keine asymptotische Verbesserung, sondern die exakt
abzutrennende rationale Frey-Komponente. Zusätzliche nichtaußergewöhnliche
Zweige können die rechte Seite nur vergrößern. Damit wird die bisherige
Schranke `L_new^exc≤b` innerhalb desselben Vertrags strikt präzisiert. □

## 3. Sicherer Minimalexponent

Für `q∈Q_tau(E)` sei

```text
I_E(q)={i∈{1,2}: q∉S_{E,i}}.
```

Weil die zwei Träger disjunkt sind, ist `I_E(q)` nie leer. Definiere

```text
e_E(q)=min_{i∈I_E(q)} v_q(D_{E,i}),
J_E^safe=product_{q∈Q_tau(E)} q^{e_E(q)}.
```

Für jedes `i∈I_E(q)` gilt die Resultantenbewertung der Vorarbeit. Folglich

```text
L_new^exc(E,q) ≤ b(E,q)-1 ≤ e_E(q),
b(E,q) ≤ 1+e_E(q).
```

Da `Q_tau(E)` nur Primzahlen mit mindestens einem außergewöhnlichen Orbit
enthält, gilt `e_E(q)≥1`; der eingeschränkte Radikalteiler
`rad_{Q_tau(E)}(J_E^safe)` ist daher ein Teiler von `J_E^safe`.

## 4. Zwei exakte Massenschranken

Die tatsächlich anvisierte außergewöhnliche Orbitmasse erfüllt

```text
sum_{q∈Q_tau(E)} L_new^exc(E,q) log q
  ≤ sum_q e_E(q) log q
  = log J_E^safe.
```

Für die stärkere zweiggewichtete Vermutung `β` folgt

```text
sum_{q∈Q_tau(E)} b(E,q) log q
  ≤ log rad_{Q_tau(E)}(J_E^safe)+log J_E^safe
  ≤ 2 log J_E^safe.
```

Die v0.8-Partition war
`Q_1={q:q∉S_{E,1}}`, `Q_2=Q_tau(E)∩S_{E,1}`. Für `q∈S_{E,1}` stimmt
`e_E(q)` mit der sicheren Bewertung von `D_{E,2}` überein; für
`q∉S_{E,1}` ist `e_E(q)≤v_q(D_{E,1})`. Daher gilt die echte
Teilerbeziehung

```text
J_E^safe | D_{E,1}^{(Q_1)} D_{E,2}^{(Q_2)}.
```

Das neue Gate ist somit nie stärker und kann außerhalb beider
Generatorträger strikt kleiner sein.

## 5. Verbleibende uniforme Pflichten

Für die außergewöhnliche Orbitmasse und für `β` genügt nun jeweils die
schmalere Familienpflicht

```text
J_E^safe=N_E^{o(1)}.
```

Der konstante Faktor zwei ändert die `o(log N_E)`-Aussage nicht. Für `α`
bleibt separat eine uniforme subpolynomielle Kontrolle von
`1+e_E(q)` in der Zellendimension nötig. Weder das uniforme Wachstum von
`J_E^safe` noch diese lokale Kontrolle wird hier bewiesen.

## 6. Verdikt

```text
ALPHA0_SHARPENS_TO_L_EXC_LE_B_MINUS_ONE;
SAFE_MIN_OF_TWO_RESULTANT_VALUATIONS_CONTROLS_LOCAL_AND_AGGREGATE_MASS;
UNIFORM_SAFE_RESULTANT_GROWTH_ALPHA_BETA_OPEN
```
