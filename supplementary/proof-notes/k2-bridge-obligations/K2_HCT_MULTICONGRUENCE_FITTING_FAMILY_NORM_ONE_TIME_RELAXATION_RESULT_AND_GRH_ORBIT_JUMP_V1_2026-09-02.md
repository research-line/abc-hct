# K2 — Ergebnis der einmaligen Fitting-Familiennorm-Lockerung und Sprung zur GRH-Orbitgradroute

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

Stand: 2026-09-02, 16:02 CEST
Marker: `FORSCHER-ABC-MULTICONG-FAMILY-NORM-RELAX-RESULT-20260902T1602CEST`
GLOBAL_GOAL: active
Primärereignis: `BLOCKED_INPUT`
Unterverdikt: Der Ersatz durch elliptischen Modulargrad oder skalare
Kongruenzzahl ist `TERMINAL_METHOD`; der multiplikitätssensitive Fitting-Ast
selbst ist nicht widerlegt.

## 1. Gebundenes Ziel und Ergebnis

Die vorab gebuchte einmalige Lockerung suchte genau eine echte unbeschränkte
Frey/HCT-Familie und eine gerichtete familienuniforme Schranke für

\[
 \prod_{q\in Q_\tau(E)}
 N\!\left(\operatorname{Fitt}^{\mathbf Z}_0(M_{E,q})\right),
 \qquad
 M_{E,q}=G_{E,\mathfrak m}/\mathfrak mG_{E,\mathfrak m},
\]

deren Logarithmus exakt

\[
 \sum_q\mu_{E,q}\log q
\]

ist. PASS hätte eine reale unbeschränkte Familie plus eine sublogarithmische
Obergrenze für diese Größe benötigt. Dieses PASS-Signal wurde weder in den
Primärquellen noch im proof-carrying Projektbestand gefunden.

Der stärkste neue Befund ist negativ, aber scharf: Die naheliegende
Modulargrad-/Kongruenzzahl-Brücke kontrolliert im elliptischen Fall einen
**zyklischen** Kongruenzmodul. Sie kann daher die volle, beliebig breite
Normalisierungsfaser nicht universal dominieren. Die richtige
multiplikitätssensitive Größe bleibt der volle Normalisierungs-/Fittingindex;
für ihn fehlt weiterhin genau die gesuchte Familienabschätzung.

## 2. Primärquellenabgleich

### 2.1 Agashe–Ribet–Stein: Exponent und voller Modul sind zu trennen

Agashe–Ribet–Stein definieren den allgemeinen Kongruenzmodul als endlichen
Quotienten der ganzzahligen Spitzenformen beziehungsweise dual als

\[
 (T_1\oplus T_2)/T.
\]

Sein Exponent ist der Kongruenzexponent, seine Ordnung die Kongruenzzahl im
allgemeinen höherdimensionalen Sinn. Für einen rationalen elliptischen
Eigenfaktor ist der Spitzenformquotient jedoch ein Quotient von `Z` und damit
zyklisch; Kongruenzexponent und Kongruenzzahl fallen dort zusammen.

Quellen:

- Agashe–Ribet–Stein, *The Modular Degree, Congruence Primes and Multiplicity
  One*, Definition 3.5 und Lemma 4.3:
  https://www.wstein.org/papers/ars-congruence/current.pdf
- Agashe, *The Modular number, the Congruence number, and Multiplicity One*,
  insbesondere die explizite Zyklizitätsaussage für elliptische `A_f`:
  https://arxiv.org/html/0810.5176v2

Für eine optimale elliptische Kurve `E/Q` vom Führer `N` gilt nach
Agashe–Ribet–Stein

\[
 m_E\mid r_E,
 \qquad q\nmid N\Longrightarrow v_q(m_E)=v_q(r_E).
\]

Dies ist eine Gleichheit **skalaren Kongruenztiefen**, keine Surjektion auf den
vollen Normalisierungsfaserkopf und keine Schranke seiner minimalen
Erzeugerzahl.

### 2.2 Pasten: auch die Größenskala wäre noch zu schwach

Pastens Modulargradvermutung ist eine Schranke der Form

\[
 \log\delta_{1,N}(E)\ll\log N_E.
\]

Sie ist für Frey–Hellegouarch-Kurven eng mit Szpiro/abc verbunden, liefert aber
nur eine `O(log N_E)`-Skala. LSQG verlangt dagegen

\[
 \sum_q\mu_{E,q}\log q=o(\log N_E).
\]

Selbst eine korrekte Trägerabbildung zum gesamten Modulargrad würde daher ohne
eine zusätzliche sublineare Verfeinerung das aktuelle Gate nicht schließen.

Quelle: H. Pasten, *Shimura curves and the abc conjecture*, Conjecture 3.2 und
Remark 3.3, https://arxiv.org/abs/1705.09251 sowie
https://people.math.harvard.edu/~hpasten/preprints/ShABC.pdf.

### 2.3 Begrenzter Literatur-No-Hit

Die gezielte Suche nach `congruence module`, `Fitting ideal`, `modular degree`,
`normalization index` und Frey-Familien ergab keinen Primärsatz, der zugleich

1. den vollständigen Frey-lokalisierten Normalisierungsfaserkopf erfasst,
2. für eine echte unbeschränkte HCT-Familie gilt und
3. seine aggregierte Norm als `N_E^{o(1)}` beschränkt.

Agashes Normalisierungsindex-Arbeit charakterisiert Primteiler von
Einzelorbitdefekten, nicht die benötigte familienuniforme Vollfaserobergrenze:
https://arxiv.org/abs/2602.02954. Dieser No-Hit ist kein
Nichtexistenzbeweis.

## 3. Exaktes Minimalmodell gegen den skalaren Ersatz

Für `r>=2` und eine Primzahl `q` setze

\[
 A_{r,q}=\{(x_0,\ldots,x_r)\in\mathbf Z^{r+1}:
 x_i\equiv x_0\pmod q\},
 \qquad B=\mathbf Z^{r+1},
\]

mit rationaler Augmentation `lambda(x)=x_0`. Die bereits gebundene
Gitterrechnung gibt

\[
 B/A_{r,q}\cong(\mathbf Z/q\mathbf Z)^r,
 \qquad
 \Psi_\lambda(A_{r,q})\cong\mathbf Z/q\mathbf Z.
\]

Damit gilt lokal

\[
 \dim_{\mathbf F_q}(B/A_{r,q})/q(B/A_{r,q})=r,
 \qquad
 \dim_{\mathbf F_q}\Psi_\lambda(A_{r,q})/q\Psi_\lambda(A_{r,q})=1.
\]

Insbesondere scheitern für jedes `r>1` sowohl eine universelle Surjektion vom
elliptischen Kongruenzmodul auf die volle Faser als auch die Kandidatenform

\[
 \mu_{E,q}\le v_q(r_E)
\]

ohne eine neue Hecke-/HCT-spezifische Starrheitshypothese. Der exakte
read-only Regressionstest für `(r,q)=(2,5),(3,5),(8,5)` meldete
`PASS_EXACT_MINIMAL_BARRIER`; die vollen Köpfe hatten Dimension `2,3,8`, der
zyklische Kopf und die skalare Bewertung jeweils `1`.

Das Modell widerlegt nicht die Existenz eines speziellen HCT-Satzes. Es
widerlegt den **formalen** Übergang von der skalaren Modulargrad- oder
Kongruenzzahlgleichheit zur vollen Fittingbreite.

## 4. Acht Ideenschürftechniken

1. **Wiedererkennung.** Das Problem ist die bekannte Trennung von Exponent und
   Determinante: Ein Exponent misst die tiefste zyklische Richtung, die
   Fittingnorm summiert alle Elementarteiler. Idee: Modulargrad nur als
   Tiefenindikator, vollen Normalisierungsindex als Massenträger verwenden.
2. **Fern-Disziplin.** In der Kodierungstheorie ist eine einzelne Prüfsumme
   kein Ersatz für den Rang eines Syndromraums. Das führt direkt zum
   Kopfbreitentest statt zu einem weiteren Größenvergleich skalarer Zahlen.
3. **Alltags-Allegorie.** Ein Stempel auf einem gemeinsamen Ticket beweist,
   dass mindestens ein Zugang verbunden ist; er zählt nicht die Zahl paralleler
   Zugänge. Der volle Index ist dagegen das Register aller Zugänge.
4. **Störgefühl / Frosch→Prinz.** Unschön war die Vermischung von
   Frey-gegen-Komplement-Verklebung mit der inneren Normalisierung des
   Komplements. Schön wird die Darstellung erst durch die Kette
   `A subset T_1 x T_2 subset B` und zwei getrennte Indizes.
5. **Märchen-Reframing.** Die Hydra besitzt `r` Köpfe, der Spiegel zeigt aber
   nur den tiefsten Schatten. Der Helfer ist kein schärferer Spiegel, sondern
   ein Inventar, das jeden Kopf als Elementarteiler verbucht.
6. **Recherche.** ARS/Agashe klären Zyklizität, Modulargradvergleich und
   Multiplicity-One-Grenze; Pasten klärt die nur lineare Logskala; kein
   Vollfaser-Familiensatz wurde gefunden.
7. **Geschwisterprojekte.** Die FAQS/BrXi-Familie enthält bereits die Idee,
   eine volle cuspidale Hecke-Order mit ihrer Normalisierung zu vergleichen.
   Dort ist gerade die familienuniforme Längenschranke offen; die spezielle
   2-adische Familie liefert keinen übertragbaren HCT-Gesamtsatz.
8. **Bestandsquerlauf.** Die vorhandenen Noten beweisen bereits die exakte
   Indexzerlegung und den Unterschied zwischen Augmentationsmodul und
   Vollfaser. Der q3863-Bestand liefert nur einen festen, unvollständigen
   Datenanker. Damit bleibt kein ungetesteter Bestandsweg zum geforderten
   Familien-PASS.

## 5. Filter und Kandidatentest

| Kandidat | Trägergate | Familiengate | Verdikt |
|---|---|---|---|
| elliptischer Modulargrad/Kongruenzexponent | FAIL am `A_{r,q}`-Kopf | nur `O(log N)` conjectural | `TERMINAL_METHOD` als universeller Ersatz |
| allgemeine Kongruenzzahl des rationalen Frey-Faktors | FAIL: im elliptischen Fall zyklisch | keine sublogarithmische Vollfaserhülle | ausgesiebt |
| modular number `#(E\cap B)=m_E^2` | beschränkter zweidimensionaler Torsionsträger, keine `r`-Kopfkontrolle | keine LSQG-Skala | ausgesiebt |
| voller Normalisierungs-/Fittingindex | PASS als multiplikitätssensitiver Träger | reale unbeschränkte Familiennorm fehlt | bestehender Ast, `BLOCKED_INPUT` |
| zweistufige Zerlegung `A subset T_1 x T_2 subset B` | PASS und bereits bewiesen | beide Indexsummanden unkontrolliert | keine neue Route |
| hochdimensionaler modularer Quotient aus Ausnahmeorbits | möglicher voller Träger | verliert den rationalen Frey-Modulargrad und besitzt keine uniforme Gradschranke | ausgesiebt |
| FAQS/BrXi-Spezialfamilie | diagnostisch | kein bewiesener HCT-Familiensatz | Geschwisterhinweis, kein Transfer |
| `GRH-ORBIT-DEGREE-1` | vorhandene korrekte bedingte Kette | GRH plus offenes Orbitgradwachstum | überlebt; neuer operativer Rang 1 |

Die ausgewählte Idee ist daher nicht ein neuer Name für LSQG, sondern der
vorab festgelegte Sprung zum bereits theorematisch gebundenen konditionalen
Fallback.

## 6. Vollständiges Reranking

1. **abc / `GRH-ORBIT-DEGREE-1` — neuer globaler operativer Rang 1.** Die
   Implikationskette ist bewiesen konditional; offen sind die relevanten
   Rankin–Selberg-GRHs und
   `r_Q log(3+log N_E)=o(log N_E)`.
2. **RH / direkter K2/V11-Zweitableauweg.** Theoremennah, aber
   `BLOCKED_INPUT`; eigene Lockerung verbraucht und kein Produktions-Retry.
3. **RH / Diagonal-K3.** Ein nichtquantifizierter Positive-h-Kragen ist
   bewiesen, aber ohne effektive V11-Reichweite.
4. **abc / `HCT-MULTI-CONGRUENCE-FITTING-1`.** Der richtige
   multiplikitätssensitive Träger bleibt offen, aber nach erfolgloser einmaliger
   Lockerung blockiert; keine zweite unveränderte Runde.
5. **RH H-MG-ADJ18, RH L-COVER und abc Same-Level.** Blockiert oder von
   fehlenden Brücken abhängig; ihre bisherigen Lockerungsstände bleiben
   unverändert.
6. **Skalare Modulargrad-/Kongruenzzahl-, CI-/Gorenstein- und
   Multi-Basen-Abkürzungen.** `TERMINAL_METHOD` oder
   `COUNTEREXAMPLE_TARGET`.

## 7. Nächstes Gate und Sprungregel

`NEXT_GATE`: Vor neuer Facharbeit auf `GRH-ORBIT-DEGREE-1` genau eine eigene
Lockerung für den offenen tatsächlichen HCT-Ausnahmeorbitgrad buchen. Danach
nur prüfen, ob eine reale unbeschränkte Frey/HCT-Familie oder ein
Hecke-spezifischer Satz

\[
 r_Q\log(3+\log N_E)=o(\log N_E)
\]

trägt, ohne Zellendimension, lokales Restgradmaß oder Differenzidealnorm
zirkulär als `r_Q` einzusetzen.

`JUMP_IF`: Ein zielkompatibles Gegenmodell oder eine Primärquelle widerlegt
den Orbitgradinput und löst vollständiges RH/abc-Reranking aus. Eine bloße
Blockade erlaubt genau eine vorab dokumentierte Lockerung; bleibt sie danach
bestehen, wird erneut zur aussichtsreichsten Route gesprungen. Neue vollständige
V11-Startgates können den direkten RH-Weg wieder öffnen.

## 8. Claim-Grenze und Negativscope

Bewiesen beziehungsweise bestätigt sind:

- die exakte lokale Fittingidentität und `LSQG => beta` aus den Vorstufen;
- die Zyklizitätsgrenze des elliptischen Kongruenzmoduls aus den
  Primärquellen;
- die abstrakte Kopfbreitenbarriere `1<r` im gebundenen Modell;
- die Unzulänglichkeit einer bloßen `O(log N_E)`-Modulargradskala für LSQG;
- der methodische Sprung zur bestehenden bedingten GRH-Orbitgradroute.

Nicht bewiesen sind eine reale HCT-Familiennormschranke, LSQG, `beta`,
`alpha`, K2, abc, ein globaler RH-Schluss oder RH. Der begrenzte
Literatur-No-Hit ist kein Nichtexistenzsatz. Es gab keine Queue-, State-,
Prozess-, Cache-, Git-, Push-, Upload-, Paper-, Publikations- oder
Releaseaktion.
