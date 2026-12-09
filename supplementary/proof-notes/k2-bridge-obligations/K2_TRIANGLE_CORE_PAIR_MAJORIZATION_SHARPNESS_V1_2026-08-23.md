# K2: Dreieckskern-Majorisierung durch Paarüberlappungen und exakte Trenninstanz

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-08-24):** Dieses Dokument enthält 2 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT (Abschnitte 2 und 3).

**Datum:** 2026-08-23 (Session ox-alpha/Hermes)
**Status:** DREIECKSKERN DURCH MIN-MUTTERMAJORANTE EXAKT BESCHRÄNKT /
SCHÄRFSTE TREENNINSTANZ KONSTRUIERT (GLEICHHEITSFALL) / UNIFORMES
WACHSTUM OFFEN
**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 0. Importierter Ausgangspunkt

Gebunden ist

```text
K2_GENERAL_ORBIT_RANK_INCLUSION_EXCLUSION_TRIANGLE_CORRECTION_V1_2026-08-23.md
```

dort: Lemma 1 (`r_B=sum_(q in B)r_q+sum_(k>=2)(-1)^(k+1)sigma_k(B)`)
und Satz 2 (exakte Schnittbilanz mit zergeschnittenen Hochkernen).
Offene Frage am Ende jener Note: Lassen sich die zergeschnittenen
Hochkerne `sigma_k^cut(S)` für `k>=3` durch Paardaten majorisieren?
Falls ja, wäre die Partitionsroute trotz Dreiecken wieder rein
kantendatengestützt.

## 1. Majorisierung des Dreieckskerns durch Paardaten

Sei `B subset Q` fest. Für drei Träger gilt die exakte
Mengenidentität

```text
O_q ∩ O_q' ∩ O_q'' ⊆ O_q ∩ O_q'  für alle Tripel.        (1)
```

Da `d_o>0` und alle Summanden positiv sind, folgt punktweise pro
Tripel

```text
w({q,q',q''}) <= w({q,q'}),                              (2)
```

und nach Wahl der günstigsten der drei Kanten sogar

```text
w({q,q',q''})
 <= min( w({q,q'}), w({q,q''}), w({q',q''}) ).            (3)
```

Summation über alle Tripel liefert den ersten Hauptsatz dieser Note.

**Lemma 3 (Dreieckskern-Majorante).** Exakt gilt

```text
sigma_3(B)
 <= (1/3) sum_(q<q'<q'') [ w({q,q'})+w({q,q''})+w({q',q''}) ]
 = (1/3) sum_(e in E(Gamma_E[B])) a_e * (|B|-2).          (4)
```

**Beweis.** Für jedes Tripel `T={q,q',q''}` gilt nach (3)

```text
w(T) <= min_(e subset T) w(e) <= (1/3) sum_(e subset T) w(e).
```

Summation über alle `binom(|B|,3)` Tripel:

```text
sigma_3(B) = sum_T w(T)
 <= (1/3) sum_T sum_(e subset T) w(e).
```

Vertauschung der Summationsordnung: Jede feste Kante
`e={q,q'}` liegt in genau `|B|-2` Tripeln (Wahl des dritten Knotens).
Daher

```text
sum_T sum_(e subset T) w(e)
 = sum_(e in E(Gamma_E[B])) w(e)*(|B|-2),
```

was die Faktorform von (4) ergibt. `qed`

**Bemerkung (Gültigkeitsbereich).** Die Schranke ist nichtnegativ,
auch wenn `Gamma_E[B]` weniger Kanten als Tripel hat; Kanten mit
`w(e)=0` existieren per Definition nicht im Graphen. Für `|B|<3`
ist `sigma_3(B)=0` und die rechte Seite von (4) ist ebenfalls null;
die Formel bleibt korrekt.

Damit ist der geschnittene Dreiecksanteil der Schnittbilanz (Satz 2)
durch reine Kantendaten kontrollierbar:

```text
sigma_3^cut(S)
 <= (1/3) sum_(e in E_cut3(S)) a_e*(n_S-2),               (5)
```

wobei `E_cut3(S)` die Kanten sind, die in mindestens einem
zergeschnittenen Tripel liegen und `n_S<=|Q|` die Knotenzahl.

## 2. Die Grenze der Paar-Majorisierung: Gleichheits-Trenninstanz

Die Majorisierung (4) ist aber **nicht herabstufbar** zu einer Formel,
die nur `a_e` ohne Multiplizitätsfaktor benutzt — und wichtiger: Der
Hochkernterm kann nicht generisch verschwinden gemacht werden.

**Konstruktion (Uniform-Dreieck).** Sei `Q={q_1,q_2,q_3}` und ein
einziger Orbit `o` mit `d_o=1` auf allen drei Trägern; sonst keine
weiteren Orbits. Dann:

```text
r_q_i=1, r_Q=1, sigma_2=3, sigma_3=1, sigma_k=0 (k>=4).   (6)
```

Lemma 1: `r_B=3-3+1=1`. `=` stimmt. Schnitt aller drei Kanten:
Blockrangsumme `3`; Satz 2:
`3 = 1 + 3 - 1`. `=` stimmt. Der geschnittene Dreieckskern trägt hier
exakt `+1`, also denselben Betrag wie eine ganze Duplikation eines
Orbits — er ist von derselben Größenordnung wie ein Kantenterm und
nicht vernachlässigbar.

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> In der unmittelbar davor stehenden Gleichung trägt der Dreierkern
> `-1`, nicht `+1`. Nur die Aussage über den Betrag bleibt richtig.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.1

**Schärfe von (4).** In (6) ist `sigma_3=1` und
`(1/3)*sum_e a_e*(3-2)=(1/3)*3*1=1`: Die Majorante (4) ist im
Uniform-Dreieck **scharf** (Gleichheit in jedem Schritt von (3) und im
Mittelwert-Schritt, da alle drei Kantengewichte gleich sind). Sie kann
somit nicht ohne Informationsverlust verbessert werden.

## 3. Konsequenz: Keine Herabstufung auf reine Kantendaten

Aus Lemma 3 plus Konstruktion folgt die präzise Zwischenbilanz:

(a) **Positiv:** Der Hochkerneinfluss in der Schnittbilanz lässt sich
exakt durch `(n-2)/3`-fache gewichtete Kantensummen kontrollieren;
die Partitionsroute bleibt damit endlich-kombinatorisch in den
Paardaten plus Knotenzahl lesbar.

(b) **Negativ:** Der Faktor `(n-2)/3` hängt von der Graphgröße ab.
Da Graphgröße familienuniform unkontrolliert bleibt (unveränderte
Restpflicht), liefert (5) **keine** familienuniforme Kontrolle der
Schnittbilanz — und damit weiterhin kein α-, β- oder abc-Schluss.
Im Uniform-Dreieck ist (5) scharf, eine Verbesserung unter
reinen Kantendaten existiert nicht.

(c) **Neue offene Präzisierung:** Das β-relevante Gate lautet nun:
Gibt es eine familienuniforme Schranke an
`sup_(E,S) sigma_3^cut(S)/sum_(e in S)a_e`, d.h. ein Verhältnis-Gate?
Das Uniform-Dreieck zeigt: Dieses Supremum ist ohne
Graphgrößenkontrolle mindestens `1/(n_S-2)`-skaliert und daher
genau so offen wie die bisherige Restpflicht. Keine Verschärfung
von α oder β wurde bewiesen; die Route ist aber jetzt exakt auf das
Verhältnis-Gate reduziert.

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Das Verhältnis kontrolliert nur den isolierten Dreierkern. Auf
> allgemeinen Graphen bleiben alle Kerne `k>=4` in der Schnittbilanz;
> außerdem ist die arithmetische Realisierbarkeit der Modellmuster offen.
> Eine exakte Reduktion der gesamten Route auf dieses Verhältnis folgt nicht.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §§3.2 und 3.7

## 4. Fortschritt und Restpflicht

Neu und exakt:
- Lemma 3: Dreieckskern-Majorante durch `(n-2)/3`-fache gewichtete
  Kantensumme, mit Beweis.
- Konstruktion Uniform-Dreieck: Schärfe der Majorante belegt
  (Gleichheitsfall), Hochkernterme von Kantentermgrößenordnung.
- Exakte Reduktion der verbleibenden offenen Frage auf das
  Verhältnis-Gate `sup sigma_3^cut(S)/sum_(e in S)a_e`.

Weiterhin offen (unverändert): familienuniforme Schranken für
Graphgröße, Kerne, Ränge, Überlappungen, Ersttrennradien; damit α, β,
FAQS, JBOUND und abc.
