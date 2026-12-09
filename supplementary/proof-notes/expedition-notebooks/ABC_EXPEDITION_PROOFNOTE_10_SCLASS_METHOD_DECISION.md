# BEWEISNOTIZ (Teil 10) — abc/HCT ab S-Klassen-Methodenentscheid

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Companion Atlas Concept DOI: `10.5281/zenodo.21916900` (v2.1 Record `24978074`)
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-09-20):** 2 Nachträge; Suche nach NACHTRAG [. Der jüngste aktualisiert den Fortsetzungszeiger.

> **NACHTRAG [P 2026-09-20] — ÜBERHOLT (Aktivzeiger):** Nach der Überlängenregel ist die aktive kurze Fortsetzung jetzt [ABC_EXPEDITION_PROOFNOTE_11_DERIVATION_AND_SECTOR_ROUTE.md](ABC_EXPEDITION_PROOFNOTE_11_DERIVATION_AND_SECTOR_ROUTE.md), vollständig unter ABC_EXPEDITION_PROOFNOTE_11_DERIVATION_AND_SECTOR_ROUTE.md. Die fachlichen Einträge dieses Teils bleiben erhalten; die ältere Angabe „Aktive Datei“ bezeichnet den damaligen Stand.

> **Cut-and-Clue / Überlängenregel:** Diese Datei ist die aktuelle kurze
> Fortsetzung. Direkter Vorläufer:
> `ABC_EXPEDITION_PROOFNOTE_09_TERMINAL_PNEW_SPLIT.md`.
> Teil 9 bleibt unverändert als historisches Register erhalten. Detaillierte
> Herleitungen liegen in `_proof-notes/`; hier stehen nur Wasserlinie,
> Kernergebnis und Evidenzpfad.

**Projekt:** `.LAB/.HCT/abc`
**Stand:** 2026-08-22 23:30 CEST
**Status:** aktive Beweissuche — `23/36 = 63,9 %`; kein abc-Beweis, kein
uniformes JBOUND und kein geschlossenes AT-Endgate
**Aktive Datei:** `ABC_EXPEDITION_PROOFNOTE_10_SCLASS_METHOD_DECISION.md`
**Vorläufer:** `ABC_EXPEDITION_PROOFNOTE_09_TERMINAL_PNEW_SPLIT.md`
**Kanonischer Ausführungsplan:** `GESAMTPLAN.md`

## 2026-08-22 23:10 CEST — exakte Orbitgrad- und Schnittgesetze im Waldfall

Unter der zusätzlichen Hypothese, dass der Ausnahmeorbit-
Überlappungsgraph `Gamma_E` ein Wald ist, kann ein tatsächlicher Zweigorbit
höchstens zwei Knotenträger treffen. Für

~~~text
a_e=sum_(o in O_q intersection O_q')[K_o:Q]
~~~

gilt deshalb für jede Knotenmenge `B` und jede Kantenschnittmenge `S` exakt

~~~text
r_B=sum_(q in B)r_q-sum_(e in E(Gamma_E[B]))a_e,
sum_(D in C(Gamma_E-S))r_D=r_Q+sum_(e in S)a_e.
~~~

Das zweite Gesetz misst die durch einen Schnitt duplizierte gemeinsame
Orbitdimension. Für eine beibehaltene Kante `e` eines Optimalblocks
`D=A union C` gilt notwendig

~~~text
r_D=r_A+r_C-a_e,
F_E(D)<=F_E(A)+F_E(C).
~~~

Mit `X=Xi_D` und `G_X(r)=2r log(4r²sqrt(X))` folgt daraus eine strikt
positive notwendige Überlappungsschwelle für `a_e`. Sie ist nicht
hinreichend für globale Optimalität. Weder wird die Waldhypothese uniform
bewiesen noch werden Graphgröße, Ränge, Überlappungen oder Trennerradien
uniform kontrolliert; α, β und abc bleiben offen.

Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_FOREST_ORBIT_RANK_CUT_LAW_V1_2026-08-22.md`,
SHA-256
`7499a247fc2c330bf9368756a974939054d10014fe1b88d30ee131d5de907ef8`.

Proposition 23 ist bilingual in v0.24 integriert. Statisch je 23
Propositionen und 23 Beweise; SHA-256 EN
`d1bacc4e8d7569a30cc2200da91ecbcb22b9c179465ec23debc90d8116c7b020`,
DE `bd18654274410c8d7152e7cbcdbc0911e9dfdecf1b15e6a26e9bd6a79367fea4`.
Claude Fables `PASS` in Sitzung
`265eac46-9746-459e-b6ba-d90dc6475a62` ist eingearbeitet.
Der Mac-Studio-Quellhash- und Strukturreadback ist bytegleich belegt durch
`DRAFT__K2_Bridge_Obligations/_results/STUDIO_SOURCE_HASH_READBACK_V024_2026-08-22.json`,
SHA-256
`13161db20ddca614c54b78e4974e02101a4dc323408915310b3e5ee3f160992b`.
Kein Laptop-Build, keine Installation und keine PDF-Änderung; die letzten
gebauten PDFs bleiben v0.17. `23/36`, `TOTALSPERRE`.

## 2026-08-22 22:47 CEST — verbundene Blöcke und exakte Spannwaldreduktion

Ist ein nichtleerer Partitionsblock `B` im induzierten Graphen `Gamma_E[B]`
unverbunden und sind `B_i` seine Zusammenhangskomponenten, so sind deren
Orbitträger disjunkt. Folglich gilt `r_B=Σ_i r_(B_i)` und `Xi_(B_i)≤Xi_B`.
Für die Blockkosten `F_E` liefert die strikte Superadditivität von `r log r`

~~~text
F_E(B) > sum_i F_E(B_i).
~~~

Damit besitzt jede minimierende Partition ausschließlich induziert
verbundene Blöcke. Für einen Spannwald `T` von `Gamma_E` definiere

~~~text
U_T := min_(S subseteq E(T)) sum_(C in pi(T-S)) F_E(C).
~~~

Jeder Schnitt erzeugt eine zulässige verbundene Partition, und jede
verbundene Partition entsteht als Schnitt eines geeigneten Spannwalds:

~~~text
U_E^part = min_T U_T,
U_E^part <= U_T <= min(U_E^cc,U_E^loc).
~~~

Für einen Wald mit `n` Knoten und `m` Komponenten einschließlich isolierter
Knoten sind genau `2^(n-m)` Schnittmengen zu prüfen. Die Aussage ist eine
exakte endliche Strukturreduktion. Sie kontrolliert jedoch weder `n` noch die
Blockgrade oder Ersttrennradien familienuniform; α, β und abc bleiben offen.

Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_CONNECTED_BLOCK_SPANNING_FOREST_REDUCTION_V1_2026-08-22.md`,
SHA-256
`01b1bfbfc9af11f90a0af2199e1070aa24fe46ae598e479e232555a114d02bfb`.

Proposition 22 ist bilingual in v0.23 integriert. Statisch je 22
Propositionen und 22 Beweise; SHA-256 EN
`21c5cc42c503e8cef2a7b75dc5178dfc0d9278a90cc0e68eac9228811d2e508f`,
DE `a5ea09c3d213f04f9a09caa8dd2142ce770b8c5d6d7e8259cc5bd10ab213f005`.
Der Mac-Studio-Readback war bytegleich; Ergebnisbeleg
`DRAFT__K2_Bridge_Obligations/_results/STUDIO_SOURCE_HASH_READBACK_V023_2026-08-22.json`,
SHA-256
`a9913c94e4b88185533fcf6ab2fbaef4fba80e73d3fb3cf8b1034a6310f4abbe`.
Kein Build, keine Installation und keine PDF-Änderung; die letzten gebauten
PDFs bleiben v0.17. Ein direkter Claude-Fable-Auditversuch in Sitzung
`a6716c6b-ba73-4410-a12b-831d22a365ac` scheiterte vor der Inferenz mit API
429 und null Ein-/Ausgabetokens. Daher liegt kein Fable-Verdikt vor.
`23/36`, `TOTALSPERRE`.

## 2026-08-22 22:05 CEST — exakte Überlappungskomponenten-Zerlegung

Sei `Gamma_E` der Graph auf `Q_τ(E)`, in dem `q` und `q'` genau dann
benachbart sind, wenn ihre tatsächlichen Ausnahmezweigträger einen Orbit
teilen. Für nichtleere Blöcke `B⊆C` gelten

~~~text
r_B<=r_C,
Xi_B<=Xi_C.
~~~

Die Gradmonotonie folgt aus der Orbitvereinigung; die Radiusmonotonie daraus,
dass eine größere Vermeidungsmenge die zulässigen Ersttrenner nur ausdünnt
und zugleich die Einbettungsmenge wächst. Starke Multiplizität eins liefert
für jede echte nicht-freysche Einbettung unendlich viele Trenner.

Trifft ein Block `B` genau `k≥2` Zusammenhangskomponenten in nichtleeren
Schnitten `B_i`, sind deren Orbitmengen disjunkt und
`r_B=Σ_i r_(B_i)`. Für

~~~text
F_E(B)=2r_B log(4r_B^2sqrt(Xi_B))
~~~

kürzen sich beim Aufspalten die `2r log4`-Terme, der Radiusterm kann nur
fallen, und

~~~text
r_B log r_B-sum_i r_(B_i)log r_(B_i)
 =sum_i r_(B_i)log(r_B/r_(B_i))>0.
~~~

Daher ist jeder komponentenübergreifende Block strikt suboptimal. Das
Partitionsminimum zerfällt exakt:

~~~text
U_E^part(Q)=sum_C U_E^part(C),
Mass_E<=U_E^part<=U_E^cc:=sum_C F_E(C).
~~~

Bei mindestens zwei Komponenten gilt strikt
`U_E^cc<F_E(Q)` und damit eine echte Verbesserung gegenüber der
Einblock-/Vollzellenroute. Für die leere Menge sind alle Werte null; bei einer
Komponente ist `U_E^cc=F_E(Q)`. Das explizite Komponentengate ist genau

~~~text
sum_C r_C log(2+r_C)=o(log N_E),
sum_C r_C log Xi_C=o(log N_E).
~~~

Es ist hinreichend für β, aber nicht als notwendig für β oder das feinere
Partitionsminimum bewiesen. Komponentenradien und -grade bleiben
familienuniform unkontrolliert.

Claude Fables `PASS_WITH_REPAIR` ist vollständig eingearbeitet. Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_EXCEPTIONAL_ORBIT_OVERLAP_COMPONENT_DECOMPOSITION_V1_2026-08-22.md`,
SHA-256
`375c1f81338706c2b338dd8d2ae97aa6629568d108f474f18c8f54f0f7648b51`.

Proposition 21 ist bilingual in v0.22 integriert. Statisch je 21
Propositionen und 21 Beweise; SHA-256 EN
`ce0109548114b44e26730370647c7ff1d9bbd93e5b0402f22bd58f0a45c70781`,
DE `6d55947bf676159109e1f3aef4c7a3b0573ea81628d3ba8a0671ffbb87b6596d`.
Der Studio-Hashreadback war bytegleich; 840 echte Umlaut-/ß-Zeichen und null
Mojibake in DE. Kein Build, keine Installation und keine PDF-Änderung; die
letzten gebauten PDFs bleiben v0.17. `23/36`, `TOTALSPERRE`; α, β und abc
offen.

## 2026-08-22 21:14 CEST — partitionsoptimierte Ausnahmezweigträger-Majorante

Für eine Partition `P` von `Q_τ(E)` und einen Block `B` sei
`O_B=union_(q in B)O_br(E,q)` sowie
`r_B=sum_([g] in O_B)[K_g:Q]`. Die blockweise Bildorder besitzt Rang
`1+r_B`. Ein gemeinsamer Same-Level-Träger außerhalb
`N_E*product_(q in B)q` liefert

~~~text
D_B=|P_B'(t_B)| in Z_(>0),
product_(q in B)q^w_E(q) divides D_B,
D_B <= [4r_B^2sqrt(Xi_B)]^r_B.
~~~

Damit gilt

~~~text
Mass_E <= U_E^part
 :=min_P 2sum_(B in P)r_B log(4r_B^2sqrt(Xi_B)).
~~~

Die Singletonpartition reproduziert die primlokale Majorante, die
Einblockpartition liegt unter der Vollzellenmajorante. Das Minimum ist
daher nie schlechter als beide Vorgänger. `U_E^part=o(log N_E)` ist exakt
äquivalent zur Existenz von Partitionsfolgen mit
`sum_B r_B log(2+r_B)=o(log N_E)` und
`sum_B r_B log Xi_B=o(log N_E)`. Diese Bedingungen sind nur hinreichend
für β und bleiben familienuniform offen.

Claude Fables `PASS_WITH_REPAIR` ist vollständig eingearbeitet. Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_PARTITION_OPTIMIZED_EXCEPTIONAL_CARRIER_MAJORANT_V1_2026-08-22.md`,
SHA-256
`505c74570c6595b502dc5a1279b72db0f5f5a9ea84d6aed85c69fc52617f2240`.

Proposition 20 ist bilingual in v0.21 integriert. Statisch je 20
Propositionen und 20 Beweise; SHA-256 EN
`8eab98cd9de925059e6b29965abb8a4859480dee01c518e59c5000c8393d17b8`,
DE `79bc9153bebe74d83edfa4d145b9034d73804d507cd94e09f97f1cbac0b9ff81`.
Der Studio-Hashreadback war bytegleich. Kein Build, keine Installation
und keine PDF-Änderung; die letzten gebauten PDFs bleiben v0.17.
`23/36`, `TOTALSPERRE`; α, β und abc offen.

## 2026-08-22 20:13 CEST — q-lokaler Ausnahmezweig und lokales Summengate

Für `q∈Q_τ(E)` sei

~~~text
O_br(E,q)
 := { [g] != [f_E] : es gibt lambda|q mit m_(g,lambda)=m(E,q) }.
~~~

Im Standard-Frey--HCT-Vertrag gilt
`O_br(E,q)=O_exc(E,q)`. Die H4-Richtung ist unmittelbar; die Rückrichtung
folgt aus allen Away-Spuren, gemeinsamer Determinante sowie
Tschebotarew und Brauer--Nesbitt. Für

~~~text
r_(E,q)=sum_([g] in O_br(E,q))[K_g:Q]
~~~

hat die lokale Bildorder Rang `1+r_(E,q)`. Gittervermeidung und die
Charakteristikableitung liefern

~~~text
q^w_E(q) divides D_(E,q)^loc,
D_(E,q)^loc
 <=[4r_(E,q)^2sqrt(Xi_(E,q)^loc)]^r_(E,q),
sum_q b(E,q)log q
 <=2sum_q r_(E,q)log(4r_(E,q)^2sqrt(Xi_(E,q)^loc)).
~~~

Die Sublogarithmizität dieser expliziten Majorante ist exakt äquivalent
zu einer lokalen Grad- und einer lokalen Ersttrenner-Summenbedingung.
Beide bleiben familienuniform offen. Sie sind hinreichend für β, nicht
als notwendig für β bewiesen; unterschiedliche `q` dürfen unterschiedliche
lokale Elemente verwenden.

Claude Fable prüfte die Route direkt read-only. Sein `PASS_WITH_REPAIR`
verlangte die intrinsische Trägerdefinition und die explizite
Rückinklusion; beides ist eingearbeitet. Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_Q_LOCAL_EXCEPTIONAL_SLICE_CHARACTERISTIC_DERIVATIVE_GATE_V1_2026-08-22.md`,
SHA-256
`ab704f4fd4bcceae34d6eeca2cab25fb957393d516e4f7554e3551b1544a3138`.

Proposition 19 ist bilingual in den Quellen v0.20 integriert. Statisch je
19 Propositionen und 19 Beweise; SHA-256 EN
`f7e5dc84df4c5a87060c979bc922796ca8369dcb1079db50903f24b8097519ff`,
DE `1f93961fa101c98e0a1385db802c640247f4e7ba73bc408c344eba476ec59c2e`.
Der Studio-Hashreadback war bytegleich. Kein Build, keine Installation
und keine PDF-Änderung; die letzten gebauten PDFs bleiben v0.17.
`23/36`, `TOTALSPERRE`; α, β und abc offen.

## 2026-08-22 19:08 CEST — Frey-einfache Charakteristikableitung und Ersttrenner-Gate

Sei `θ_0` die rationale Frey-Einbettung der generischen Hecke-Zellalgebra
und

```text
Xi_E=max_(σ!=θ_0)ℓ_(θ_0,σ)^(1),
```

wobei nur gute, `Q_τ(E)`-vermeidende Primzahlen gezählt werden. Starkes
Multiplizitätseins macht jeden ersten Trenner endlich. Die Vereinigung einer
ersten Wahl pro Frey-Paar besitzt höchstens `d_E-1` Primzahlen. Die höchstens
`d_E-1` echten Einbettungshyperebenen überdecken das Gitter
`{0,...,d_E-1}^|S|` nicht, so dass ein integrales Element `Θ_E^F` die
Frey-Einbettung von allen anderen Einbettungen trennt.

Für das charakteristische Polynom der Multiplikation gilt

```text
P_E^F(X)=(X-t_E)H_E^F(X),
D_E^F=|H_E^F(t_E)|=|(P_E^F)'(t_E)| in Z_{>0}.
```

Kollisionen zwischen nicht-freyschen Wurzeln sind unschädlich. Das lokale
Normargument mit sämtlichen Restklassengraden liefert

```text
B_E^br | B_E^fd | D_E^F,
D_E^F <= [4(d_E-1)^2sqrt(Xi_E)]^(d_E-1),
sum_q b(E,q)log q
 <=2(d_E-1)log(4(d_E-1)^2sqrt(Xi_E)).
```

Folglich sind die weiterhin offenen Bedingungen

```text
(d_E-1)log d_E=o(log N_E),
(d_E-1)log Xi_E=o(log N_E)
```

hinreichend für β. Es gilt `Xi_E≤Omega_E=Pi_E^log`, und unter
`A_E(delta)<∞` folgt
`Xi_E≤p_(ceil((A_E(delta)+1)/delta))`. Der Satz beweist keine uniforme
Dimensions- oder Ersttrennerkontrolle und daher weder α, β noch abc.

Claude Fable prüfte den Kern direkt read-only. Seine drei
Kontextvorbehalte wurden am bereits `Q_τ(E)`-vermeidenden Zählpool und an
der bewiesenen Bedingung `b(E,q)≥2` aufgelöst. Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_FREY_SIMPLE_CHARACTERISTIC_DERIVATIVE_AND_FIRST_SEPARATOR_GATE_V1_2026-08-22.md`,
SHA-256
`97e30cf19d3bebf8670653c6b0ac325c079a9b06c939a5897ef8ef0b485ad23a`.

Proposition 18 ist bilingual in den Quellen v0.19 integriert. Statisch je
18 Propositionen und 18 Beweise; SHA-256 EN
`9739827ebf34c6aaf39f5a6769c6f18f0cc0667c882770b5cfb1df4667ec4932`,
DE `e5912419a0a7600b0ece78c43ba7fd2f87d4b9a8ec85ebc3395443baf7e07697`.
Der Studio-Hashreadback war bytegleich. Kein Build, keine Installation und
keine PDF-Änderung; die letzten gebauten PDFs bleiben v0.17. `23/36`,
`TOTALSPERRE`; kein Registerbooking, Upload oder Release.

## 2026-08-22 15:42 CEST — logarithmische Paartrenner-Multiplizität

Für `h_E=binom(d_E,2)` und

```text
k_E=2+floor(log_2 h_E),
Π_E^log=max_({σ,ρ})ℓ_({σ,ρ})^(k_E)
```

besitzt jedes Einbettungspaar unterhalb `Π_E^log` mindestens `k_E`
gute, `Q_τ(E)` vermeidende Trenner. Bei unabhängiger Rot-Blau-Färbung ist
ein festes Paar mit Wahrscheinlichkeit höchstens `2^(1-k_E)` schlecht.
Da `h_E*2^(1-k_E)<1`, gibt es eine Färbung, in der jede Farbe alle Paare
trennt. Partitionverfeinerung dünnt beide Farbklassen auf disjunkte Träger
mit je höchstens `d_E-1` Primzahlen aus. Deshalb

```text
Λ_E≤Π_E^log≤Π_E.
```

Kapsel v0.17: EN/DE je zweimal gebaut, 29/30 Seiten und sechzehn
Propositionen. Harter Logscan je `0`; Proposition 16 EN S. 23--24 und DE
S. 24--25 visuell sauber; DE-TeX mit 627 echten Umlaut-/ß-Zeichen und null
Mojibake. PDF-SHA-256 EN
`bf15e06719b68f0525d4002488adf22201590dedfe0e50c63b0863b99f727c35`,
DE `d1485b0f6f17c9514a27b4b5c527394102d429b111dba57fb508149343cad922`.
Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_LOGARITHMIC_PAIRWISE_SEPARATOR_MULTIPLICITY_V1_2026-08-22.md`,
SHA-256
`f234d013b579b13d8e4df0e5b431052cc7d73e2230d490db4d9cf537496b854e`.

**Claim-Grenze:** Proposition 16 schärft die Ordnungsstatistik, beweist
aber kein uniformes Wachstum von `Π_E^log` und daher nicht β. α, FAQS,
JBOUND, CR-2b-b, L3 und abc bleiben offen. Kein Compute, Registerbooking,
Upload oder Release. Rechenintensive Folgeläufe ausschließlich auf dem local compute server und nur mit klar abgegrenztem Ziel; `23/36`, `TOTALSPERRE`.

## 2026-08-22 15:06 CEST — paarweiser d-ter Hecke-Trenner und Doppelträgergate

Für jedes verschiedene Einbettungspaar `{σ,ρ}` seien
`ℓ_(σ,ρ)^(j)` die aufsteigend geordneten guten Primzahlen außerhalb von
`Q_τ(E)` mit `σ(T_ℓ)≠ρ(T_ℓ)`. Setze

```text
Π_E=max_({σ,ρ})ℓ_(σ,ρ)^(d_E).
```

Starkes Multiplizitätseins macht die Folgen mitgliedsweise unendlich.
Partitionverfeinerung liefert aus den Primzahlen bis `Π_E` einen ersten
Träger mit höchstens `d_E-1` Elementen. Seine Entfernung kann von den
mindestens `d_E` Trennern eines festen Paars höchstens `d_E-1` löschen.
Die Restmenge trennt daher weiterhin alle Paare und liefert einen zweiten
disjunkten Träger. Folglich

```text
Λ_E≤Π_E,
G_E^opt≤[4 binom(d_E,2)(d_E-1)sqrt(Π_E)]^(d_E-1).
```

Die entsprechende `Π_E`-Wachstumsbedingung ist ein hinreichendes β-Gate,
aber nicht bewiesen. Auch α, FAQS, JBOUND, CR-2b-b, L3 und abc bleiben
offen.

Kapsel v0.16: EN/DE je zweimal gebaut, 28/29 Seiten und fünfzehn
Propositionen. Harter Logscan je `0`; Proposition 15 EN S. 22--23 und DE
S. 23--24 visuell sauber; DE-TeX mit 599 echten Umlaut-/ß-Zeichen und null
Mojibake. PDF-SHA-256 EN
`2e73b21681a1f5fd01b4d47849be53d508a995fc870f61ec3e817cb5f757a5e5`,
DE `2f6b4b324a742bff29f99daaf55a12081fa4bb6bd196071d9b7256e770aa671c`.
Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_PAIRWISE_DTH_HECKE_SEPARATOR_RADIUS_V1_2026-08-22.md`,
SHA-256
`eda9828253bdb3cc1a7ff9cc7a21af3de57debe370d80ec84edd28006c86c86f`.

**Claim-Grenze:** Die Proposition reduziert das Doppelträgergate, beweist
aber keine uniforme Schranke für `Π_E` und daher nicht β. Kein Compute,
Registerbooking, Upload oder Release. Rechenintensive Folgeläufe gehören
ausschließlich auf den local compute server und benötigen eine gesonderte Freigabe;
`23/36`, `TOTALSPERRE`.

## 2026-08-22 14:18 CEST — effektiver Hecke-Separationsradius und β-Gate

Für `d_E=d_cell(E,τ)` und `h_E=binom(d_E,2)` sei `Λ_E` der kleinste
Radius zweier disjunkter, `Q_τ(E)` vermeidender Mengen guter Primzahlen,
von denen jede alle Einbettungspaare trennt. Starkes Multiplizitätseins
beweist die mitgliedsweise Endlichkeit. Partitionverfeinerung reduziert
jeden Träger auf höchstens `d_E-1` Primzahlen, und die höchstens `h_E`
Einbettungshyperebenen überdecken das Gitter `{0,...,h_E}^m` nicht. Mit
Delignes Gewichts-2-Schranke folgt

```text
G_E^opt ≤ [4 h_E (d_E-1) sqrt(Λ_E)]^(d_E-1),
M_E ≤ 2(d_E-1) log(4 h_E (d_E-1) sqrt(Λ_E)).
```

Damit genügt exakt

```text
(d_E-1)log(4 binom(d_E,2)(d_E-1)sqrt(Λ_E))=o(log N_E)
```

für β. Die benötigte uniforme Wachstumskontrolle von `Λ_E` ist nicht
bewiesen; ebenso bleiben α, FAQS, JBOUND, CR-2b-b, L3 und abc offen.

Kapsel v0.15: EN/DE je zweimal gebaut, 27/28 Seiten und vierzehn
Propositionen. Harter Logscan je `0`; Proposition 14 EN S. 21--22 und DE
S. 22--23 visuell sauber; DE-Textspur mit 587 echten Umlaut-/ß-Zeichen und
null Mojibake. PDF-SHA-256 EN
`4b659569817daa85f90a3992c8da11b27b42d1b58c7e3736b32fdb4c8353881a`,
DE `327eaa7b443e57b4ade2cfb5bc72b59f5dedd1eb7b8e2b542b0c8a1d79ae882e`.
Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_EFFECTIVE_HECKE_SEPARATION_RADIUS_AND_BETA_GATE_V1_2026-08-22.md`,
SHA-256
`2af5496f0006a008bf07d605cf440b80928986f5d31d1a3b28b7798400d8daeb`.

**Claim-Grenze:** Der Satz macht das bisher qualitative Trägergate
quantitativ, beweist aber keine uniforme Schranke für `Λ_E` und daher nicht
β. Kein Compute, Registerbooking, Upload oder Release. Rechenintensive
Folgeläufe gehören nach Uservorgabe auf den local compute server und benötigen eine
gesonderte Freigabe; `23/36`, `TOTALSPERRE`.

## 2026-08-22 13:21 CEST — uniforme Leiter-/Zellenhülle und Exzessgate

Aus Proposition 12 folgen mit
`s_E=Σ_qlog q` und `δ_E=max_q(c_E(q)-w_E(q))` die globalen Schranken

```text
log B_E^br=M_E-s_E,
log X_E^fd≤(d_E-2)s_E,
log X_E^dep≤δ_Es_E.
```

Damit gilt exakt

```text
β + (d_E+δ_E)s_E=o(log N_E)  ==>  G_E^opt=N_E^{o(1)}.
```

Für die standardmäßigen Same-Level-Zellen ist `d_E` bei beschränktem
ganzzahligem Leiter uniform beschränkt. Definiert man
`r_τ(X)=sup_{d_E≥X}log(2+log N_E)/log d_E`, so liefert
`r_τ(X)→0` zusammen mit β eine Funktion `η_τ(X)→0` mit
`b(E,q)≤d_E^{η_τ(d_E)}`. Dies beweist nur den bedingten Transfer
`β+Hülle⇒α`; weder die Hülle noch α oder β ist geschlossen.

Kapsel v0.14: EN/DE je zweimal gebaut, je 26 Seiten und dreizehn
Propositionen. Finaler Zielscan je `0`; Proposition 13 EN S. 20--21 und DE
S. 20--22 visuell sauber; DE-Textspur mit 543 echten Umlaut-/ß-Zeichen und
null Mojibake. PDF-SHA-256 EN
`200928f47b4d5185a309f8fabc72a337edc82eb874bfbca366a79cc484f1c637`,
DE `ada7c397b0a9f8bd5ea26d2ba1e73d4a08f8f71e95eb9d450f08f0ce31db15ee`.
Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_UNIFORM_CONDUCTOR_CELL_ENVELOPE_AND_EXCESS_GATE_V1_2026-08-22.md`,
SHA-256
`e974227f3e2f782167e27d97da58e6ed4e234e58c87293edbe04c04507ada1fe`.

**Claim-Grenze:** Die beiden HCT-spezifischen Hüllen, α, β, FAQS, JBOUND,
CR-2b-b, L3 und abc bleiben offen. Kein Compute, Registerbooking, Upload
oder Release; `23/36`, `TOTALSPERRE`.

## 2026-08-22 12:00 CEST — Drei-Faktor-Defekt und α/β-Skalengate

Schreibe `w_E(q)=Σf_λ` über die nicht-freyschen Zweige und
`c_E(q)=min_Θv_q(D_E(Θ))`. Das Restklassengradbudget der Zelle gibt

```text
b(E,q)-1≤w_E(q)≤d_cell(E,τ)-1.
```

Mit

```text
X_E^fd=product q^(w_E(q)-(b(E,q)-1)),
X_E^dep=product q^(c_E(q)-w_E(q))
```

folgt die exakte kanonische Zerlegung

```text
G_E^opt=C_E^sep=B_E^br X_E^fd X_E^dep.
```

Das zweiparametrige abstrakte Modell
`T_(d,h)={(a,b)∈Z×O:b-a∈q^hO}` realisiert bei zwei Zweigen
`w=d`, `c=hd`, also `X^fd=q^(d-1)` und
`X^dep=q^((h-1)d)`. Es ist kein behauptetes HCT-Hecke-Modell; es beweist
nur, dass die bisherigen abstrakten Zweighypothesen weder den
Restklassengrad- noch den Tiefenexzess kontrollieren.

β erzwingt `Σlog q=o(log N_E)` und
`max_q b(E,q)=o(log N_E)`. α folgt daraus auf der Zellskala nur unter
einer zusätzlichen uniformen Skalenbrücke. Damit ist die mathematische
Restpflicht schärfer lokalisiert, aber weder α noch β bewiesen.

Kapsel v0.13: EN/DE je zweimal gebaut, 24/25 Seiten und je zwölf
Propositionen; finaler Zielscan ohne LaTeX-/Paketwarnungen, Fehler,
undefinierte Zitate/Referenzen, Overfull-Boxen oder Rerun-Aufforderung.
Proposition 12 EN S. 18--20 und DE S. 19--20 visuell sauber; DE-Textspur
mit 509 echten Umlaut-/ß-Zeichen und null Mojibake. PDF-SHA-256 EN
`011b1404c6666993e210e84f09bed30f359dcc512895c77b970100373f0db791`,
DE `59e0db1d84c5ad2e44f84bcdea5dfc6a267ecb8e8299820ea1a2fb2c1b491e2d`.
Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_THREE_FACTOR_DEFECT_AND_ALPHA_BETA_SCALE_GATE_V1_2026-08-22.md`,
SHA-256
`590afdd39014e8891ebff18df4109a9e7f31f240ec3dde972eda497a6c9d8657`.

**Claim-Grenze:** `B_E^br=N_E^{o(1)}`, beide Exzessfaktor-Gates, die
Zell-/Leiterskalenbrücke, α, β, FAQS, JBOUND, CR-2b-b, L3 und abc bleiben
offen. Meilenstein `23/36`, `TOTALSPERRE`; kein Compute, Retry,
Queueeingriff, Upload oder Release.

## 2026-08-22 10:45 CEST, Präzisierung 10:55 CEST — optimaler Resultanteninhalt und Restklassengradbarriere

Für die nichtleere Klasse `A_E` zulässiger primitiver Hecke-Elemente setze

```text
c_E(q)=min_{Θ∈A_E}v_q(D_E(Θ)),
C_E^sep=product_{q∈Q_τ(E)}q^c_E(q).
```

Die lokalen Minima können gleichzeitig angenommen werden: Nach Vereinigung
der endlich vielen Träger erzwingt der chinesische Restsatz die gewünschten
Bewertungen auf einer vollen Gitternebenklasse. Die endlich vielen echten
Einbettungshyperebenen überdecken diese Nebenklasse nicht, so dass darin ein
primitives `Θ_*` liegt. Ein zweites primitives Element kann auf einem zu
`Θ_*` und `Q_τ(E)` disjunkten Träger gewählt werden. Daher gilt exakt

```text
G_E^opt=C_E^sep.
```

Für jeden nicht-freyschen Zweig trägt die Normbewertung mindestens seinen
Restklassengrad `f_λ` bei. Mit
`w_E(q)=Σf_λ` und `B_E^fd=∏q^{w_E(q)}` folgt

```text
B_E^br | B_E^fd | C_E^sep = G_E^opt.
```

Ein abstraktes Faserproduktmodell mit zwei generischen Zweigen besitzt
`B^br=q`, aber `C^sep=q^d` für beliebiges `d≥2`. Es trägt keine
Hecke-Primträgerstruktur und ist kein behauptetes HCT-Hecke-Beispiel. Es zeigt
nur, dass ein rangunabhängiger Rückvergleich zusätzliche HCT-spezifische
Kontrolle der Restklassengrade und Kongruenztiefen benötigt.

Kapsel v0.12: EN 22 Seiten, DE 23 Seiten; je zwei `pdflatex`-Läufe.
PDF-SHA-256 EN
`6058d3669a1231e6ebea578b051e042e5cccf14ab88fa1f792ff1d583b762330`,
DE `1b7c8c1f8d0a10514f9589382bdf50bbb1a10a7b99673cecc6007399d5c3c756`.
Finaler Zielscan ohne LaTeX-/Paketwarnungen, Fehler, undefinierte
Zitate/Referenzen, Overfull-Boxen oder Rerun-Aufforderung; Proposition 11 auf
EN/DE S. 17--18 visuell sauber. Die DE-Textspur enthält 476 echte
Umlaut-/ß-Zeichen und null Mojibake. Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_OPTIMAL_RESULTANT_CONTENT_AND_RESIDUE_DEGREE_BARRIER_V1_2026-08-22.md`,
SHA-256
`76b33e87c9cbeaeef52ee0f1921d547856320471e86c17638d7d4163bc31060d`.

**Claim-Grenze:** Das exakte β-Gate `B_E^br=N_E^{o(1)}`, das stärkere
hinreichende Gate `G_E^opt=C_E^sep=N_E^{o(1)}`, α, β, FAQS, JBOUND,
CR-2b-b, L3 und abc bleiben offen. Meilenstein `23/36`, TOTALSPERRE und
alle Ausführungsgates bleiben unverändert; kein Compute, Retry,
Queueeingriff, Upload oder Release.

## 2026-08-22 09:49 CEST, Randfallpräzisierung 10:19 CEST — kanonischer Zweigdefekt

Setze

```text
B_E^br=product_{q∈Q_τ(E)}q^(b(E,q)-1).
```

Da jedes `q∈Q_τ(E)` den rationalen Frey-Zweig und mindestens einen
außergewöhnlichen Zweig trägt, gilt

```text
log B_E^br≤Σ_{q∈Q_τ(E)}b(E,q)log q≤2log B_E^br.
```

Damit ist β exakt äquivalent zu `B_E^br=N_E^{o(1)}`. Dies beweist β nicht,
sondern identifiziert erstmals ihr intrinsisches, wahlfreies Restgate.

Für jedes zulässige Paar gilt `B_E^br|G_E^exc(Θ_1,Θ_2)`. Dieser
Resultantenmajorant ist jedoch nicht invariant. Für
`d_E=dim_Q T_{E,Q}` und positives, auf `Q_τ(E)` getragenes `m` gilt

```text
D_{E,i}(mΘ_i)=m^(d_E-1)D_{E,i}(Θ_i),
G_E^exc(mΘ_1,mΘ_2)=m^(d_E-1)G_E^exc(Θ_1,Θ_2).
```

Hecke-Primträger, generische Algebra und Zweige bleiben unverändert. Bei
nichtleerem `Q_τ(E)` gilt `d_E≥2`, so dass Potenzen eines festen
`q_0∈Q_τ(E)` den Majoranten beliebig aufblähen; bei leerer Ausnahmemenge
sind Defekt und Masse trivial. Daher ist eine Wachstumsforderung für jedes
beliebige Repräsentantenpaar falsch quantifiziert. Das wahlfreie Minimum
`G_E^opt` existiert,
`B_E^br|G_E^opt`, und `G_E^opt=N_E^{o(1)}` wäre hinreichend für β; auch
dieses Wachstum ist offen.

Kapsel v0.11: EN 20 Seiten, DE 21 Seiten; je zwei `pdflatex`-Läufe,
harter Logscan `0`. PDF-SHA-256 EN
`c354ccf181f7e65119db6dde9215b6dc5b2316c1f08050702897b9005dd7be2b`,
DE `76388dc446ee23ac556939b7fce81a3a03310003c5e32a55938c7b0be462561d`.
Proposition 10 EN S. 14--15 und DE S. 16--17 visuell geprüft; DE-Textspur
mit 430 echten Umlaut-/ß-Zeichen und null Mojibake. Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_CANONICAL_BRANCH_DEFECT_AND_RESULTANT_SCALING_OBSTRUCTION_V1_2026-08-22.md`,
SHA-256
`46eb93d1b38d097eb347aea2dcc97ca341d0b6d2cce4fba07e6cfc1cfb737101`.

**Claim-Grenze:** Das Wachstum von `B_E^br` beziehungsweise hinreichend
`G_E^opt`, α, β, FAQS, JBOUND, CR-2b-b, L3 und abc bleiben offen.
Meilenstein `23/36`, TOTALSPERRE und alle Ausführungsgates bleiben
unverändert; kein Compute, Retry, Queueeingriff, Upload oder Release.

## Historischer Zwischenstand 2026-08-22 09:10 CEST — durch 09:49 präzisiert

> Die gcd-Identifikation für das gewählte Paar bleibt richtig. Supersediert
> ist nur die damalige Bezeichnung seines Wachstums als exaktes β-Gate.

Die Endlichkeit von `Q_τ(E)` ist bereits bewiesen, bevor die zwei
trennenden Hecke-Supports gewählt werden. Starke Multiplizität eins liefert
für jedes Paar verschiedener Einbettungen unendlich viele gute trennende
Primzahlen. Nach Entfernung der endlichen Menge `Q_τ(E)` bleiben genügend
Primzahlen, um zwei disjunkte trennende Supports vollständig außerhalb von
`Q_τ(E)` zu wählen.

Damit gilt an jeder Ausnahmeprimzahl gleichzeitig

```text
b(E,q)-1≤v_q(D_{E,1}),
b(E,q)-1≤v_q(D_{E,2}),
G_E^exc=product_{q∈Q_τ(E)}q^min(v_q(D_{E,1}),v_q(D_{E,2}))
       =gcd(D_{E,1},D_{E,2})^{(Q_τ(E))}.
```

Folglich

```text
L_new^exc(E,q)≤b(E,q)-1≤min_i v_q(D_{E,i}),
Σ L_new^exc(E,q)log q≤log G_E^exc,
Σ b(E,q)log q≤2log G_E^exc.
```

Die Träger- und Koeffizientenwahl ist mitgliedsweise und existenziell; sie
enthält keine familienuniforme Höhenkontrolle. Dieser historische Stand
bezeichnete `G_E^exc=N_E^{o(1)}` als exaktes β-Gate; die Bezeichnung ist
durch den Nachtrag 09:49 supersediert. α und β bleiben unbewiesen.

Kapsel v0.10: EN 18 Seiten, DE 20 Seiten; je zwei `pdflatex`-Läufe. Der
finale Zielscan findet keine LaTeX-/Paketwarnung, keinen Fehler, keine
undefinierten Zitate/Referenzen, keine Overfull-Box und keinen
Rerun-Hinweis. PDF-SHA-256 EN
`b0e46fd195b8ac684ae5735872f0aa23ec5243b331786a701cab7845ac1e2e7a`,
DE `5fcca46c0109c2b7d40d85ba14a27ca076682198ec0ad2d3adc9a090af68dd09`.
Proposition 9 EN S. 13--14 und DE S. 15--16 visuell geprüft; DE-Textspur mit
388 echten Umlaut-/ß-Zeichen und null Mojibake. Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_EXCEPTIONAL_SUPPORT_AVOIDANCE_AND_RESULTANT_GCD_V1_2026-08-22.md`,
SHA-256
`c3914fc5a735537cdb01b5c05e6c3b659c1452e56d46a91d868860dd1b7f5713`.

**Claim-Grenze:** Das uniforme Wachstum von `G_E^exc`, α, β, FAQS,
JBOUND, CR-2b-b, L3 und abc bleiben offen. Meilenstein `23/36`, TOTALSPERRE
und alle Ausführungsgates bleiben unverändert; kein Compute, Retry,
Queueeingriff, Upload oder Release.

## Historischer Zwischenstand 2026-08-22 08:17 CEST — durch 09:49 präzisiert

Der rationale Frey-Orbit trägt in der lokalen Paarmenge genau
`([f_E],(q))` und ist nicht außergewöhnlich. Die bereits geschlossene
Orbit-/Primstellenzerlegung liefert daher stärker

```text
L_new^exc(E,q)≤b(E,q)-1.
```

Für die zwei disjunkten trennenden Primträger definiere

```text
e_E(q)=min_{i:q∉S_{E,i}}v_q(D_{E,i}),
J_E^safe=product_{q∈Q_τ(E)}q^{e_E(q)}.
```

Mindestens ein sicherer Index existiert, und das Normargument gilt für jeden
solchen Index. Daher

```text
L_new^exc(E,q)≤b(E,q)-1≤e_E(q),
Σ L_new^exc(E,q)log q≤log J_E^safe,
Σ b(E,q)log q≤2log J_E^safe.
```

`J_E^safe` teilt das bisherige partitionierte Produkt der q-primären
Frey-Komplement-Resultanten. Der damalige Stand bezeichnete
`J_E^safe=N_E^{o(1)}` als präziseres Restgate für β; diese Einordnung ist
durch den Nachtrag 09:49 supersediert. Dieses uniforme Wachstum und die
lokale Vermutung α bleiben unbewiesen.

Kapsel v0.9: EN 17 Seiten, DE 18 Seiten; je zwei `pdflatex`-Läufe. Der
finale Zielscan findet keine LaTeX-/Paketwarnung, keinen Fehler, keine
undefinierten Zitate/Referenzen, keine Overfull-Box und keinen
Rerun-Hinweis; verbleibende Underfull-Boxen sind nicht blockierend.
PDF-SHA-256 EN
`70e93f62fb51aba726efeeb2a98c105dc1d300188ca8a3e3c6f82cb32ff1465b`,
DE `9f829322e3297d821bd145fd7bab0491872827e1cc6655c6622de23f61812bc0`.
Proposition 8 EN S. 12--13 und DE S. 13--14 visuell geprüft; DE-Textspur mit
351 echten Umlaut-/ß-Zeichen und null Mojibake. Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_SAFE_MIN_RESULTANT_AND_ALPHA0_MINUS_ONE_V1_2026-08-22.md`,
SHA-256
`422bbaaddb8f75869e3ff37433740e00211c18132a93e7d06c61edf1e669a74d`.

**Claim-Grenze:** Das uniforme Wachstum von `J_E^safe`, α, β, FAQS,
JBOUND, CR-2b-b, L3 und abc bleiben offen. Meilenstein `23/36`, TOTALSPERRE
und alle Ausführungsgates bleiben unverändert; kein Compute, Retry,
Queueeingriff, Upload oder Release.

## 2026-08-22 07:36 CEST — K2-Zwei-Resultanten-Schranke bewiesen

Für jedes nicht-freysche Zweigpaar des lokalen Away-Faktors gilt auf der
zugewiesenen monogenen Order
`Θ_{E,i}(g)-t_{E,i}∈λ`. Die Normformel zählt diese Primstellen mit ihrem
Restgrad und ergibt

```text
b(E,q)-1 ≤ v_q(D_{E,i}).
```

Mit den `Q_i`-primären Teilen
`D_{E,i}^{(Q_i)}=product_{q∈Q_i}q^{v_q(D_{E,i})}` folgt deshalb

```text
Σ_{q∈Q_τ(E)} b(E,q)log q
  ≤ Σ_i[log rad_{Q_i}(D_{E,i})+log D_{E,i}^{(Q_i)}]
  ≤ 2Σ_i log D_{E,i}^{(Q_i)}.
```

Das ist stärker als die vorangehende Voll-Diskriminantenschranke: Es werden
nur tatsächliche Frey-zu-Nicht-Frey-Kollisionen an den Ausnahmeprimzahlen
gemessen. Zusätzlich zeigt Minkowski für jede volle monogene Order vom Rang
`d≥2`, dass `log|disc R|≥(d-2)log(4π/9)`. Die alte uniforme
Voll-Diskriminantenroute würde damit notwendig `d_E=o(log N_E)` verlangen;
für die HCT-Familie wird keine solche Rangbehauptung gebucht.

Kapsel v0.8: EN 16 Seiten, DE 17 Seiten; je zwei `pdflatex`-Läufe. Finale
Logs ohne LaTeX-Warnungen, Fehler, undefinierte Zitate/Referenzen,
Overfull-Boxen oder Rerun-Hinweise. PDF-SHA-256 EN
`d830b4b4986dfba078f6addfd521a1982df3a005d042bc3f71435bb664d7421c`,
DE `3d7575e835093b5e33b37e3435e726635d903087bbc59a85f060c610e25ed620`.
Proposition 7 EN S. 11 und DE S. 12 visuell geprüft; DE-Textspur mit 324
echten Umlaut-/ß-Zeichen und null Mojibake. Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_TWO_RESULTANT_BRANCH_MASS_AND_DISCRIMINANT_RANK_BARRIER_V1_2026-08-22.md`,
SHA-256
`321ec8db2f8b224516a6226f6f08cb41f81189b5962e5af927526d5e76388cf7`.

**Claim-Grenze:** Das uniforme Resultantenwachstum, α, β, FAQS, JBOUND,
CR-2b-b, L3 und abc bleiben offen. Meilenstein `23/36`, TOTALSPERRE und alle
Ausführungsgates bleiben unverändert; kein Compute, Retry, Queueeingriff,
Upload oder Release.

## 2026-08-22 06:38 CEST — K2-Zwei-Order-Diskriminantenkollaps bewiesen

Die Einbettungen der vollen generischen Hecke-Algebra werden durch unendlich
viele gute Primzahlen paarweise getrennt. Daher existieren zwei disjunkte
endliche Träger `S_{E,1}`, `S_{E,2}` und ganzzahlige Kombinationen
`Θ_{E,i}`, für die `R_{E,i}=Z[Θ_{E,i}]` die volle generische Algebra besitzt.
Mit der rationalen Frey-Einbettung `t_{E,i}` gilt

```text
P_{E,i}(X)=(X-t_{E,i})H_{E,i}(X),
D_{E,i}=|H_{E,i}(t_{E,i})|,
D_{E,i}² | |disc R_{E,i}|.
```

Eine Ausnahmeprimzahl wird stets einer Order zugewiesen, in deren
Operatorträger sie nicht liegt. Dann gelten zugleich `q|D_{E,i}` und die
Spur-Diskriminantenschranke
`b(E,q)-1≤v_q(disc R_{E,i})`. Summation liefert

```text
Σ_{q∈Q_τ(E)} b(E,q)log q
  ≤ (3/2)(log|disc R_{E,1}|+log|disc R_{E,2}|).
```

Damit sind Supportinteger und Erzeugerprimkosten in zwei Diskriminanten
aufgegangen. Dies ist memberweise und beweist nicht deren uniformes Wachstum.

Kapsel v0.7: EN/DE jeweils 15 Seiten; je zwei `pdflatex`-Läufe. Finale Logs
ohne Warnungen, Fehler, undefinierte Zitate/Referenzen, Overfull-Boxen oder
Rerun-Hinweise. PDF-SHA-256 EN
`5ec50853e7c39d7e550c7c3b20f128f778570a6fc326ce4137b8f841f58ed0c1`,
DE `b2060259f75cbf101511639b269366628969b4dac99416945251e7ed1e9300df`.
Proposition 6 EN S. 10 und DE S. 11 visuell geprüft; echte Umlaute, kein
Mojibake. Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_TWO_MONOGENIC_ORDER_DISCRIMINANT_COLLAPSE_V1_2026-08-22.md`,
SHA-256
`e0e8bdffee24b73b0b519e3f3c17e15fadd99a7ddcde6706aadbf5e25fecd1d3`.

**Claim-Grenze:** α, β, FAQS, JBOUND, CR-2b-b, L3 und abc bleiben offen.
Meilenstein `23/36`, TOTALSPERRE und alle Ausführungsgates bleiben
unverändert; kein Compute, Retry, Queueeingriff, Upload oder Release.

## 2026-08-22 06:10 CEST — K2-Spur-Diskriminantenreduktion bewiesen

Sei `A` ein vollständiger lokaler Faktor einer endlichen torsionsfreien
Hecke-Order, `b` die Zahl seiner separablen generischen Feldzweige und `f`
sein Restgrad. Das nilpotente Radikal der reduzierten Spurpaarung begrenzt
deren Rang durch `f`; Smith-Normalform und `rank A≥bf` ergeben

```text
(b-1)f ≤ v_q(disc A).
```

Für jedes feste Vertragsmitglied `E` wird auf einer `q`-unabhängigen Zelle
eine volle Hecke-Order `R_E` gewählt. Zwei verschiedene unterscheidende
Frobeniusprimzahlen je Nicht-Frey-Orbit definieren einen positiven
Supportinteger `M_E`, der jede Primzahl in `Q_τ(E)` trägt. Daraus folgt
mitgliedsweise

```text
Σ_{q∈Q_τ(E)} b(E,q) log q
  ≤ log|disc R_E| + log M_E
    + (rank R_E-1) Σ_{q∈S_E} log q.
```

Dies ist eine einseitige Reduktion, kein Beweis von β. Offen bleibt die
familienuniforme Abschätzung der rechten Seite durch
`ε log N_E+C_{τ,ε}`; α verlangt separat lokale Diskriminantenkontrolle.

Kapsel v0.6: EN/DE jeweils 14 Seiten; je zwei `pdflatex`-Läufe, finale Logs
ohne Fehler, undefinierte Zitate/Referenzen oder Overfull-Boxen. SHA-256 EN
`a15e169c4f5a98444af5796fab14a0fae31161fbb952db9d548ab72c454a2fd8`,
DE `8c0fb848d2d72ab377c32b97eb952ec853b66931208be491851cf6e1ef343b67`.
Die DE-Extraktion enthält 283 echte Umlaut-/ß-Zeichen und kein Mojibake.
Detailbeleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_TRACE_DISCRIMINANT_BRANCH_MASS_REDUCTION_V1_2026-08-22.md`,
SHA-256
`80075448af4fa43d42d7d00bdb92b0c59e82a8280a3da645f6ec9b3b797e94fb`.

**Claim-Grenze:** α, β, FAQS, JBOUND, CR-2b-b, L3 und abc bleiben offen.
Meilenstein `23/36`, TOTALSPERRE und alle Ausführungsgates bleiben
unverändert; kein Compute, Retry, Queueeingriff, Upload oder Release.

## 2026-08-22 05:08 CEST — K2 α0 im Standard-Frey--HCT-Vertrag bewiesen

Der Vertrag quantifiziert über die Standard-Frey-Kurven primitiver positiver
abc-Tripel einer festen lokalen Typregel `τ`. Das mitgliedsweise Label
`κ_τ(E)` hält alle verwendeten `U_p`-, Atkin--Lehner- und
Neu-/Same-Level-Daten fest; `N_E` ist der tatsächliche Leiter. Die
außergewöhnlichen Orbits sind die `[g]≠[f_E]` derselben Neuzelle mit
residualer Galois-Isomorphie an einer Primstelle `λ|q`.

Für festes `E` ist die Neuzelle endlich. Starke Multiplizität eins liefert
für jeden anderen Orbit zwei verschiedene gute Primzahlen mit
nichtverschwindender Eigenwertdifferenz. Delignes Frobeniusspuren zwingen
jedes zulässige `q`, die rationale Norm mindestens einer Differenz zu teilen;
damit ist `Q_τ(E)` endlich. Die Spurkongruenzen gelten auf allen Erzeugern der
Away-Algebra und schließen H3--H4 mitgliedsweise. Zusammen mit H1--H2 und der
bereits bewiesenen Zweigzerlegung folgt

```text
L_new^exc(E,q) ≤ b(E,q)   (E∈F_τ, q∈Q_τ(E)).
```

Das schließt α0 im erklärten Standard-Frey--HCT-Vertrag, nicht α oder β.
Kapsel v0.5: EN 12 Seiten, SHA-256
`ddf9dc1efaad1e4c5d242376262de549a365b7c1cc6d88799717380f6a6a2574`;
DE 13 Seiten, SHA-256
`0438e50a787cd908a2cdee8e4c92ca8fd114c2225d38eca3d3ec9609627f660a`.
Je zwei `pdflatex`-Läufe; finale Logs ohne Fehler, undefinierte
Zitate/Referenzen oder Overfull-Boxen. DE-Extraktion: 255 echte
Umlaut-/ß-Zeichen, kein Mojibake. Beleg:
`DRAFT__K2_Bridge_Obligations/_proof-notes/K2_FREY_HCT_FAMILY_CONTRACT_ALPHA0_V1_2026-08-22.md`.

**Claim-Grenze:** α, β, FAQS, JBOUND, CR-2b-b, L3 und abc bleiben offen.
Meilenstein `23/36`, TOTALSPERRE und alle Ausführungsgates bleiben
unverändert; kein Compute, Retry, Queueeingriff, Upload oder Release.

## Historischer Zwischenstand 2026-08-22 04:07 CEST — durch den Familienschluss 05:08 überholt

Sei `M_{N,ε}` ein volles Gitter der festen Gewicht-2-Neuzelle und
`T^(Nq)` die von den `T_l` für `l∤Nq` erzeugte Bildalgebra. Als
Untermodul von `End_Z(M_{N,ε})` ist sie endlich und torsionsfrei. Die
Neuformzerlegung und starke Multiplizität eins liefern

```text
T^(Nq)⊗Q ≅ ∏_[g] K_g.
```

Damit sind H1--H2 für dieses präzise Algebraobjekt geschlossen. Lokale
Typdaten bleiben äußere Zelllabels; weggelassene `U_p`-Operatoren werden
nicht in `m` hineingelesen.

Beim Reyssat-Anker

```text
E_R:y²=x(x-2)(x+3^10·109),  N=240672,  q=3863,
Atkin--Lehner (+,-,-,+), Zellendimension 288
```

bedeutet positive Paartiefe Unterstützung am vollständigen residualen
Away-Hecke-Charakter. Dadurch gelten H3--H4, und das abstrakte
Zweigzerlegungslemma gibt
`L_new^exc(E_R,3863)≤b(E_R,3863)`. Dies schließt α0 am einzelnen Anker,
nicht für die HCT-Familie.

Die EN/DE-Kapsel v0.4 wurde je zweimal gebaut. `pdfinfo`: EN 11 Seiten,
DE 12 Seiten; finale Logs ohne Fehler, undefinierte Referenzen/Zitate oder
Overfull-Boxen. SHA-256: EN
`2f82343f2a24323423c23569fcc266c233796b088a64cae604646776fe9526e2`,
DE `a31ada396af8c7d1a23fc4a70c21c2cb909c530b107cf21e8141d5d221c5c902`.
Die DE-Extraktion enthält 248 echte Umlaut-/ß-Zeichen ohne Mojibake.

Belege:

- `DRAFT__K2_Bridge_Obligations/_proof-notes/K2_ALPHA0_REYSSAT_ANCHOR_INSTANTIATION_V1_2026-08-22.md`
- `DRAFT__K2_Bridge_Obligations/BEWEISNOTIZ.md`
- `DRAFT__K2_Bridge_Obligations/K2_Bridge_Obligations_v0_en.pdf`
- `DRAFT__K2_Bridge_Obligations/K2_Bridge_Obligations_v0_ger.pdf`

**Claim-Grenze:** Familienvertrag, α, β, FAQS, JBOUND, CR-2b-b, L3 und abc
bleiben offen. Meilenstein `23/36` und `TOTALSPERRE` unverändert; kein
Compute, Retry, Queueeingriff, Upload oder Release.

## Historischer Zwischenstand 2026-08-22 03:30 CEST — durch den Familienschluss 05:08 überholt

Für eine endliche torsionsfreie integrale Hecke-Algebra mit orbitgetrennter
semisimpler generischer Faser und vollständigem residualem Hecke-Charakter
gilt

```text
A_m[1/q] ≅ ∏_{([g],λ):m_{g,λ}=m} K_{g,λ}.
```

Damit sind die generischen lokalen Zweige kanonisch die Paare
`([g],λ|q)`; die Projektion auf Orbits hat exakt die Faser
`r_m([g])=#{λ|q:m_{g,λ}=m}`. Unter den ausdrücklich benannten H1--H4 folgt
`L_new^exc(E,q) ≤ b(E,q)`. Nicht kanonisch ist im Allgemeinen nur die
umgekehrte Auswahl einer Primstelle pro Orbit.

Die konkrete HCT-Anwendung bleibt offen, bis Vertrag, lokale Operatoren,
H1/H2 und die residuale Charakteridentifikation am tatsächlichen Zellobjekt
verifiziert sind. Die EN/DE-Kapsel v0.3 wurde in je zwei `pdflatex`-Läufen
gebaut (10/11 Seiten); finale Logs 0 Fehler, 0 undefinierte
Zitate/Referenzen, 0 Overfull-Boxen; DE-Extraktion 222 echte Umlaute und 0
geprüfte Ersatz-/Encoding-Treffer.

Belege:

- `DRAFT__K2_Bridge_Obligations/_proof-notes/K2_ALPHA0_GENERIC_BRANCH_DECOMPOSITION_V1_2026-08-22.md`
- `DRAFT__K2_Bridge_Obligations/BEWEISNOTIZ.md`
- `DRAFT__K2_Bridge_Obligations/K2_Bridge_Obligations_v0_en.pdf`
- `DRAFT__K2_Bridge_Obligations/K2_Bridge_Obligations_v0_ger.pdf`

**Claim-Grenze:** Kein HCT-α0-Abschluss, kein α-, β-, FAQS-, JBOUND-, L3-
oder abc-Claim. Meilenstein `23/36`, TOTALSPERRE und alle Ausführungsgates
bleiben unverändert; kein Compute, Retry, Queueeingriff, Upload oder Release.

## 2026-08-22 02:58 CEST — K2-Brückenpflichten v0.2 quellengebunden und zweisprachig gesetzt

Die K2-Kapsel importiert den autoritativen HCT-Kern nur teilweise und lässt
die fehlenden theorem-level Definitionen, Quantoren und lokalen Bedingungen
offen. Die frühere S6-Sockel-zu-Zweig-Ungleichung ist anhand der Familie
`A_r = O[x]/prod_{i=0}^{r-1}(x-i varpi)` widerlegt: `r` reduzierte generische
Zweige können mit einem eindimensionalen Spezialfasersockel zusammenfallen.
S2 ist repräsentativ an Prasanna, Theoreme 2.4 und 3.2, S5 repräsentativ an
Yuan--Zhang--Zhang, Theorem 1.2, gebunden. Das sind Objektfehlerbefunde für
die vorgeschlagene Route, keine universellen No-go-Sätze.

Die EN- und DE-Fassung wurden direkt mit `pdflatex` neu gesetzt und
extraktionsseitig geprüft: EN 8 Seiten, DE 9 Seiten, beide `%PDF-`; keine
LaTeX-Fehler, undefinierten Referenzen oder Overfull-Boxen. Die deutsche
Extraktion enthält 189 echte Umlaute und keine geprüften Ersatz-/Encoding-
Treffer. SHA-256 der aktuellen PDFs: EN
`1762272919169f62186594117d59622537438117b94b6368f3ed77fab91fc446`, DE
`42a328802fc4fbcd93f28b265794c863dba9247053e2a0f09578a4816f02ea3e`.

Belege:

- `DRAFT__K2_Bridge_Obligations/BEWEISNOTIZ.md`
- `DRAFT__K2_Bridge_Obligations/CORPUS_MANIFEST_2026-08-22.md`
- `DRAFT__K2_Bridge_Obligations/_proof-notes/K2_HCT_CONTRACT_AND_S2_S5_BINDING_V1_2026-08-22.md`
- `DRAFT__K2_Bridge_Obligations/K2_Bridge_Obligations_v0_en.pdf`
- `DRAFT__K2_Bridge_Obligations/K2_Bridge_Obligations_v0_ger.pdf`

**Claim-Grenze:** α0, α, β, FAQS, JBOUND und abc bleiben offen. Kein
Rechenlauf, Retry, Queueeingriff, Registerbooking, Upload oder Release.

## 2026-08-16 ~15:20 CEST — K2-B3 Dichtesatz: Chebotarev-Route UNBEDINGT AUSGESCHLOSSEN, Härte reklassifiziert

Beweisversuch zum Level-Raising-Dichtesatz (Platz 2 der Routen-Rangliste 2026-08-16)
durchgeführt und operatorseitig abgenommen. **Kernresultat (S5), unbedingt bewiesen:**
Die Level-Raising-Primzahlen bilden eine **Chebotarev-Klasse positiver Dichte** — für die
komplexe Konjugation `c` erzwingen `ρ̄_m(c)² = 1` und `det ρ̄_m(c) = −1` die Eigenwerte
`{+1,−1}`, also `tr = 0` und `q ≡ −1`, womit Ribets Kriterium `a_q ≡ ±(q+1) (mod m)`
**automatisch** erfüllt ist; `C = {g : g hat Eigenwert ±1}` ist konjugationsstabil, also
greift Chebotarev unbedingt. Dichte `δ = 2/p + O(p⁻²)` bei großem Bild, `δ = 1` bei
zerfallend reduzibler Restdarstellung (S8/S9). **Folge:** `Σ_{q ∈ LR} log q = ∞` — die
Fassung des Dichtesatz-Kandidaten **ohne** an `N` gekoppelte Abschneidung ist
**unbedingt falsch**. Weiter bewiesen: (S4) Regime R1 aus B3 §4 ist im ε-Kalkül **leer**
(NACHTRAG dort gesetzt; die Zerlegung trägt allein über R2); (S13) eine `q`-Zählung
kontrolliert `dim W` nicht; (S11) Budgetfenster (`X ≲ εp·log N`) und
Chebotarev-Effektivitätsfenster (`X ≳ p⁸log²(pN)`) sind **disjunkt** — GRH ist auf der
Aggregationsseite nachweislich wirkungslos. Unbedingt trägt allein die Endlichkeitsschranke
aus B3 Lemma 2 (`O(log N)` mit Konstante `dim W/2`, nie `o(log N)`); Sieb und effektiver
Chebotarev tragen nichts bei. **Strategische Reklassifikation:** β2 (Zeugengrad-Repulsion
`dim W = o(log N)`) ist **kein** analytisches Verteilungsproblem vom Lang–Trotter-/
Elkies-Typ, sondern eine **algebraische Repulsionsforderung an `(T_new)_m`** — dieselbe,
in der nach B3 §8 bereits α steckt; α und β2 sind damit endgültig als zwei Gesichter EINER
Forderung ausgewiesen. Kein abc-, JBOUND-, CR-2b-b- oder K2-Schließungs-Claim; G1 für
S1/S2 bleibt unerfüllt (nur Reyssat-Einzelanker). Evidenzabnahme: S5-Beweis vom Operator
nachvollzogen, 9 unsichere Referenzen sind als „[Referenz zu verifizieren]" markiert
(keine erfundenen Autoren/Jahre). Detail:
`_proof-notes/K2_B3_DICHTESATZ_BEWEISVERSUCH_V1_2026-08-16.md` (34,8 KB).

## 2026-08-13 12:27 CEST — q=3863-Canary-Bundle materialisiert und fixture-qualifiziert

Das fail-closed Ausführungspaket V1 ist vollständig materialisiert: Runner,
externer Ressourcen-Watchdog, unabhängiger Checkpoint-Prüfer und
hashgebundener Materialisierungsvertrag. Der Fixture-Lauf endet mit
`FIXTURE_CANARY_CHECKPOINT_PASS`; die unabhängige Klassifikation lautet
`FIXTURE_QUALIFIED_EXECUTABLE_BUNDLE_NO_Q3863_EXECUTION_AUTHORITY`.

Produzent `7/7`, Watchdog `11/11` und unabhängiger Prüfer `7/7` bestehen ihre
Selbst- und Mutationstests. End-to-End über den Watchdog, `py_compile` mit
externem Cache, Ruff `--no-cache`, unabhängige Payload-/Artefakthashes und
koordinierte Vertrags-, Checkpointbyte- und Autorisierungsangriffe sind
PASS/fail-closed. Ein Actual-Mode-Angriff mit gesetzten Umgebungsvariablen
wurde an allen drei falschen Autorisierungsgates verworfen und erzeugte weder
Checkpoint noch Resultat. Die realen q=3863-Quellen wurden nur gehasht; keine
Source-Zeile ging in SparseRank ein.

Belege:

- `_compute-contracts/ABC_Q3863_N240672_SPARSE_PRODUCTION_V4_BOUNDED_CANARY_BUNDLE_V1_2026-08-13.json`
- `_results/ABC_Q3863_N240672_SPARSE_PRODUCTION_V4_BOUNDED_CANARY_BUNDLE_V1_FIXTURE_RESULT_2026-08-13.json`
- `_results/ABC_Q3863_N240672_SPARSE_PRODUCTION_V4_BOUNDED_CANARY_BUNDLE_V1_FIXTURE_VERIFY_2026-08-13.json`
- `_proof-notes/MG_Q3863_N240672_SPARSE_PRODUCTION_V4_BOUNDED_CANARY_BUNDLE_V1_OUTCOME_2026-08-13.md`

**Claim-Grenze:** Der Materialisierungsvertrag setzt
`execution_authorized=false`, `q3863_replay_authorized=false` und
`bounded_canary_authorized=false`. Offen ist allein die getrennte
Nutzer-/Operatorentscheidung. Selbst bei Freigabe wären ein neuer
ausführungsermächtigender Nachtrag und frische Livegates nötig. Kein
q=3863-Replay, Canary, Retry, Transfer, Queueeingriff, `bnfisprincipal`,
Enddimensions-, Relations-, Buchungs-, JBOUND-, L3-, abc- oder
Publikationsclaim.

## 2026-08-13 11:25 CEST — q=3863-Canary-Quellenpräregistrierung statisch geschlossen

Der tatsächliche q=3863-Terminalsnapshot ist für einen späteren begrenzten
Replay-Canary bytegenau präregistriert. Gebunden und vollständig strukturell
geprüft sind 506.784 Basis-Zeilenhashes, 15.270 p=5-Zeilenhashes und 98.667
kanonische Rangzeugen. Alle 84.464 Basiszeugen sowie 13.765 p=5-Zeugen
stimmen mit dem geflushten Präfix überein. Weitere 438 p=5-Zeugen liegen
außerhalb des Präfixes; sie werden validiert, aber ausdrücklich nicht als
Checkpointfortschritt verbucht.

Der V3R-Manifeststand enthält erwartungsgemäß nur den Basis-Eintrag. Deshalb
ist die p=5-Datei direkt per SHA-256 gebunden und aus dem Manifest wird keine
Vollständigkeit abgeleitet. Die Vorgängerwerte Basisrang 84.464,
gebundener p=5-Quotientenrang 13.765 und erwartete
Checkpoint-Quotientendimension 28.491 sind Zielwerte für einen späteren
Replay, kein neues Rechenergebnis. Der Kandidatenwert 28.053 unter Einbezug
des nicht geflushten Tails ist nicht checkpointfähig.

Der statische Prüfer validiert acht Vorgänger- und vier Snapshotbindungen,
das vollständige JSONL-Inventar und die Claim-/Ressourcengrenzen. Compile mit
externem Cache, Ruff, realer Snapshot und frische externe Kopie sind PASS;
`12/12` Mutationen wurden verworfen. Ein neutraler Byteangriff auf die p=5-
Zeilenhashdatei wurde vor jeder Inhaltsannahme fail-closed abgewiesen. Es
wurde kein Sparse-Rang replayt, kein Checkpoint erzeugt und kein q=3863-Lauf
autorisiert.

Belege:

- `_compute-contracts/ABC_Q3863_N240672_SPARSE_PRODUCTION_V4_BOUNDED_CANARY_PREREGISTRATION_V1_2026-08-13.json`
- `_results/ABC_Q3863_N240672_SPARSE_PRODUCTION_V4_BOUNDED_CANARY_PREREGISTRATION_V1_VERIFY_2026-08-13.json`
- `_proof-notes/MG_Q3863_N240672_SPARSE_PRODUCTION_V4_BOUNDED_CANARY_PREREGISTRATION_V1_OUTCOME_2026-08-13.md`

**Claim-Grenze:** `execution_authorized=false`, kein q=3863-Replay, kein
Canary, Retry, Transfer, Queueeingriff oder `bnfisprincipal`; keine
Enddimension, Relation, Buchung, JBOUND-, L3-, abc- oder
Publikationsaussage. Offen sind tatsächlicher Runner, externer Watchdog und
unabhängiger Checkpoint-Prüfer, deren Fixture-Qualifikation und ein neuer
hashgebundener Contract-Nachtrag. Erst danach darf eine getrennte
Ausführungsfreigabe angefragt werden.

## 2026-08-13 10:38 CEST — q=3863-V4-Replay/Resume fixture-qualifiziert

Die ausgewählte Source-Row-Replay-/Resume-Implementierung ist als reines
Fixture-Instrument abgeschlossen. Sie verarbeitet strikt kanonische
UTF-8-JSONL-Zeilen, verwirft doppelte JSON-Schlüssel, bindet jede akzeptierte
Zeile an Stufe, Index, Metadaten, kanonischen Zeilenhash und den vollständigen
Rowhash-Präfix und replayt zuerst die Basis-, danach die Quotientenränge.
Gültige Source-Witness-Zeilen hinter dem committed Präfix werden vollständig
geprüft, aber nicht in den Checkpointzustand übernommen.

Der Checkpoint entsteht in einem eindeutigen Staging-Verzeichnis, persistiert
Dateien und Pivotzeugen mit `fsync`, schreibt das Manifest zuletzt und wird
atomar auf ein frisches Ziel umbenannt. Der Loader prüft exakte Dateimenge,
Payload, Inventar, Präfix, Ränge und Pivotzeugen erneut. Im F_101-Fixture
setzt Resume bei Index 4 fort; der Endzustand stimmt bytegenau mit dem
ununterbrochenen Lauf überein. Das dabei erreichte `qdim=0` ist ausschließlich
ein Fixture-Ergebnis und keine Aussage über q=3863.

Produzent und unabhängiger Prüfer bestehen `21/21` beziehungsweise `22/22`
Mutationen einschließlich koordinierter Checkpoint-Neuversiegelung und
vollständiger Claim-Grenzmutation;
`py_compile` mit externem Cache, Ruff `--no-cache`, unabhängige Payloadhashes,
workspace-readback `17/17` und neutraler Quellenbyteangriff sind
PASS/fail-closed. Der reale q=3863-Snapshot wurde nur read-only betrachtet.

Belege:

- `_proof-notes/MG_Q3863_N240672_SPARSE_PRODUCTION_V4_REPLAY_RESUME_V1_OUTCOME_2026-08-13.md`
- `_results/ABC_Q3863_N240672_SPARSE_PRODUCTION_V4_REPLAY_RESUME_V1_RESULT_2026-08-13.json`
- `_results/ABC_Q3863_N240672_SPARSE_PRODUCTION_V4_REPLAY_RESUME_V1_VERIFY_2026-08-13.json`

**Claim-Grenze:** kein q=3863-Canary oder Produktionslauf, kein Retry,
Transfer, Queueeingriff oder `bnfisprincipal`; keine Enddimension, keine
Relation, Buchung, JBOUND-, L3-, abc- oder Publikationsaussage. Offen ist als
nächster Schritt nur eine getrennte begrenzte Canary-Präregistrierung mit
anschließender ausdrücklicher Autorisierung.

## 2026-08-13 09:42 CEST — q=3863-V4-Ressourcenentscheid statisch geschlossen

Das bytegebundene Ressourcenoptionen-Audit weist im V3R-Terminalsnapshot
15.270 p=5-Zeilenhashes, 84.464 persistierte Rangzuwachszeilen der
Manin-Basis und 14.203 persistierte p=5-Rangzuwachszeilen bis Stufenindex
15.821 nach. Die Quellzeilen, ihre kanonischen Hashes und Metadaten sind
konsistent. Sie bilden einen Replay-Kandidaten, aber weder einen
abgeschlossenen Checkpoint noch ein Relationsergebnis oder eine unabhängig
reproduzierte Enddimension.

Der eingefrorene V3-Pfad kann diese Akte nicht fortsetzen: Schema und Code
schalten Resume und Checkpoint-Reuse aus, erzwingen ein frisches Ziel und
öffnen Teilakten im Schreibmodus. Primstufen und Sparse-Rangupdates sind
zustandsabhängig. Wegen der beobachteten gesunden Speicherlage ist mehr RAM
allein nicht begründet; ein blinder längerer Lauf, unqualifizierter
Hostwechsel und Primlisten-Fanout sind nicht empfohlen.

Ausgewählt ist
`IMPLEMENT_AND_QUALIFY_SOURCE_ROW_REPLAY_CHECKPOINT_BEFORE_ANY_NEW_Q3863_COMPUTE`.
Produzent `9/9`, unabhängiger Prüfer `12/12` Mutationen sowie ein neutraler
Quellenbyteangriff PASS/fail-closed. Offen bleiben Implementierung,
Fixture-Äquivalenz, atomarer Batch-Checkpoint und erst danach ein getrennt
präregistrierter und ausdrücklich autorisierter q=3863-Canary.

Belege:

- `_proof-notes/MG_Q3863_N240672_SPARSE_PRODUCTION_V4_RESOURCE_OPTIONS_AUDIT_V1_OUTCOME_2026-08-13.md`
- `_results/ABC_Q3863_N240672_SPARSE_PRODUCTION_V4_RESOURCE_OPTIONS_AUDIT_V1_RESULT_2026-08-13.json`
- `_results/ABC_Q3863_N240672_SPARSE_PRODUCTION_V4_RESOURCE_OPTIONS_AUDIT_V1_VERIFY_2026-08-13.json`

**Claim-Grenze:** kein Lauf, kein Retry, keine Queueänderung, kein
`bnfisprincipal`, keine Buchung, kein JBOUND-/L3-/abc- oder
Publikationsclaim.

## 2026-08-13 08:43 CEST — q=3863-V3R terminal ohne Ergebnis, Integrität bestätigt

Der genau einmal ausgeführte, ressourcenüberwachte Fremdoperatorlauf endete
ordnungsgemäß am 12-h-Deckel mit `phase=wall_limit`. Er erreichte
`rank=84464` und `qdim=42256`, blieb anschließend aber bis zum Deckel in
der Hecke-Stufe `p=5`. Da weder Manifest noch Verifikation erzeugt wurden,
liegen kein Relationsergebnis und keine Enddimension vor.

Das rückgeführte Archiv hat SHA-256
`2d2ac8972794ab0e302e42013ebfc611eaabf5960e7b562c7edc98188a641fd7`.
Ein unabhängiger Verifier bestätigt die Übereinstimmung des Transferhashs,
aller 25 archivierten und materialisierten Dateien, der Wächtergrenzen mit dem
V3R-Ressourcenvertrag sowie die eingehaltenen Laufzeit-Ressourcengates. Sein
Selbsttest verwirft `22/22` Mutationen; der Receipt-Payloadhash ist
`fdd2e5c6b3ff93e22c914fa0fa8408bfc855c2674e6340338ae89b5f01e3f395`.

`RELATION_OK` und `register_booking` bleiben falsch. Kein Retry ist
autorisiert. Der nächste mögliche Lauf erfordert einen neuen
präregistrierten V4-Ressourcenvertrag, eine explizite Wahl der
Wallzeit-/Checkpoint-/Parallelisierungs-/Hoststrategie und eine gesonderte
Autorisierung.

Belege:

- `_results/V3R_TERMINAL_2026-08-13/TERMINAL_AUSWERTUNG.md`
- `_results/V3R_TERMINAL_2026-08-13/TERMINAL_INDEPENDENT_VERIFY.md`
- `_results/V3R_TERMINAL_2026-08-13/V3R_TERMINAL_INDEPENDENT_VERIFY_2026-08-13.json`

## Aktuelle Wasserlinie

- Der JBOUND-b2c1-Ersatzanker bleibt terminal
  `INDEPENDENT_LANE_INDETERMINATE`; `h=3` und `r3=0` sind ungebucht.
- Der alte A1-`bnfsunit`-Vertrag bleibt nach
  `PARI_STACK_OVERFLOW` bei 8 GiB terminal und darf nicht wiederholt werden.
- Eine rein lokale, hashgebundene Auswertung zeigt jetzt präzise den
  methodischen Anschluss: Akzeptierte man allein die vorhandenen
  Lane-A-Koordinaten `[0],[2],[1]` in `C3`, erzeugten die Primidealklassen
  über 2 die gesamte gewöhnliche Klassengruppe; der Kandidatenquotient wäre
  trivial und der Kandidaten-3-Rang null.
- Dieser Quotient ist **nicht gebucht**. Die G1-Ausführungsserie V1–V3 ist
  abgeschlossen, aber formal `TERMINAL_ERROR_EXACT_RELATION_UNVERIFIED`:
  V1 stoppte vor dem Hauptaufruf bei einem Reihenfolgendrift; V2 und V3
  lieferten jeweils `[1]`, scheiterten jedoch vor der exakten HNF-Gleichheit
  am kompakten PARI-Hauptidealfaktor (`overflow in lg()`).
- Der anschließend präregistrierte rekursive Kleinfeldvertrag ist
  `SYNTHETIC_RECURSIVE_PASS`: drei C3-Relationsfälle und eine echte
  verschachtelte `t_MAT`-Kontrolle bestanden exakte HNF-Gleichheit und den
  unabhängigen Verifikator. Damit ist der Instrumentenblocker geschlossen.
- Offen ist im G1-Strang eine Nutzer-/Operatorentscheidung über einen reinen
  V6-Metadatenvertrag; genau ein neuer Realaufruf wäre nötig und ist nicht
  autorisiert. Kein Real-Rerun wurde daraus abgeleitet.
- Meilenstein `23/36`, D-Kappe und TOTALSPERRE bleiben unverändert.

## Beweiskette (Fortsetzungsregister)

| # | Schritt | Status | Kernergebnis | Detail/Evidenz |
|---|---|---|---|---|
| 44 | S-Klassenquotientenroute nach A1-Stackabbruch abgrenzen | vorbereitet, keine Messung und keine Buchung | Der lokale Preflight bindet den terminalen Anker und den A1-Fehlerdatensatz. Aus den Lane-A-Koordinaten folgt rein algebraisch der **Kandidatenquotient** `C3/<0,2,1>=0`; `register_booking=false`. Die alte Lane B war unnötig stark, weil sie Gleichheit konkreter Ideal-HNFs statt Gleichheit der Idealklassen verlangte. Empfohlen ist eine neue G1-Lane mit `bnfisprincipal(...,flag=4)` und exakter idealarithmetischer Rückkomposition; explizite S-Einheiten werden bis zu einem belegten Bedarf zurückgestellt. Lokaler Selbsttest PASS, `3/3` Fehlmutationen verworfen. | `_proof-notes/ABC_SCLASS_METHOD_RESOURCE_DECISION_PREP_2026-08-12.md`; `_results/abc_sclass_quotient_route_preflight_2026-08-12.json`; `_scripts/abc_sclass_quotient_route_preflight.py` |

## Offene Anschlussgates

1. Nutzer-/Operatorentscheidung: Quotientenroute mit kompakter exakter
   Relationsspur oder explizite S-Einheiten mit eigenem `bnfunits`-Vertrag.
   **→ ENTSCHIEDEN 2026-08-12 (Operator, Avatar-gestützt): Option B —
   kompakte exakte Relationsspur; `bnfunits` nur bei belegtem späterem
   Bedarf als eigener Vertrag. Begründung, akzeptierte BNF-Abhängigkeits-
   grenze und Upgrade-Pfad:
   `_proof-notes/ABC_SCLASS_G1_METHOD_DECISION_2026-08-12.md`. Kein Lauf
   gestartet, keine Buchung.**
2. Danach neue G1-Präregistrierung, Hashkopie im Zustand
   `NICHT_AUSGEFUEHRT`, Compute-Preflight und ausdrücklicher Startschalter.
   **→ TEILERFÜLLT 2026-08-12 (Operator): Präregistrierung
   `_proof-notes/G1_PRAEREG_SCLASS_RELATION_LANE_2026-08-12.md` geschrieben
   (Gate `AFB-FREY-L3-SCLASS-G1-RELATION-LANE`; Ein-Zeugen-Reduktion auf das
   dritte Primideal über 2, ein einziger `bnfisprincipal(...,4)`-Aufruf,
   Gate 3600 s, RSS 12 GiB, Stack max 8 GiB) und Hashkopie
   `_results/abc_sclass_g1_relation_lane_prereg_hash_2026-08-12.json`
   (Zustand `NICHT_AUSGEFUEHRT`) abgelegt; Hashkopie am selben Tag erneuert
   (SHA-256 `31e800a2…`, supersedes `36c30c67…`), nachdem die
   PARI-Bit-Semantik gegen die Primärquelle präzisiert wurde: tatsächlicher
   Aufruf `flag=5` = Bit 1 (`[e,t]`) + Bit 4 (kompaktes `t`); „flag=4" war
   die projektübliche Kurzbezeichnung für Bit 4. **Startbedingung 1 erfüllt
   (2026-08-12): Produzent
   `_scripts/abc_sclass_g1_relation_lane_sage.py` (SHA-256 `dd6f169f…`,
   Selbsttest ohne Sage: 4 Checks, 4/4 Bindungsmutationen verworfen) und
   unabhängiger Verifikator
   `_scripts/abc_sclass_g1_relation_lane_verifier.py` (SHA-256 `e561035e…`,
   3 synthetische Ausgänge akzeptiert, 6/6 Mutationen verworfen).**
   **→ ERLEDIGT ALS AUSFÜHRUNGSAUFTRAG 2026-08-12:** Startbedingungen 3 und
   4 wurden durch einen vom Präregistrierungsverfasser verschiedenen
   Operator live revalidiert; die V1–V3-Serie ist beendet und formal
   unverwertbar. Das wissenschaftliche Relationsgate bleibt offen; siehe
   Abschlussbeleg unter Punkt 3.**
3. **Ausführungsstand 2026-08-12:** Präregistrierung, Hashkopie,
   Compute-Preflight, ausdrückliche Fremdoperator-Freigabe, Produzenten,
   externe Wächter und unabhängige Verifikatoren wurden ausgeführt. V1–V3
   sind terminal dokumentiert; kein Lauf bestand die exakte
   Rückkompositionsprüfung. Abschlussbeleg:
   `_proof-notes/ABC_SCLASS_G1_RELATION_LANE_OUTCOME_2026-08-12.md`.
4. Erst ein neu präregistrierter und bestandener exakter Relationsnachweis
   darf Gate 3 beziehungsweise die Buchungsfrage für `h=3` und `r3=0`
   öffnen. JBOUND, L3, Phase 4 und Endkaskade bleiben offen.

## Claim-Grenze

Kein abc-Beweis, keine Beweiswahrscheinlichkeit, kein uniformes JBOUND,
kein Charakteristik-0-Lift und kein geschlossenes AT-Endgate.
Publikationsstatus bleibt **TOTALSPERRE**.


## 2026-08-12 — unabhängiger Startvermerk für G1-Relationslane

**Status beim Nachtrag:** Startbedingungen 1–4 erfüllt; genau ein
präregistrierter Direct-Run freigegeben; noch keine Buchung und kein Claim.

Ein vom Präregistrierungsverfasser verschiedener Operator
(`automated-verifier`) hat BNF-Länge und -Hash, Sage 10.8, freien Speicher,
Prozesslage, frisches Remoteziel, Skripthashes und beide Selbsttests live
revalidiert. Der zusätzliche externe Wächter ist auf 3720 Sekunden, 60
Sekunden KILL-Nachlauf und 12 GiB Prozessgruppen-RSS gebunden. Seine
SHA-256 lautet
`31c6b395cea3229a46207649a8c90fe54baf596f03f8132f7e9fd334075456fe`.
Freigegeben ist ausschließlich der Ein-Zeugen-Lauf mit `flag=5`; die
bestehende abc-Queue bleibt unberührt. Vollständiger Startbeleg:
`_proof-notes/ABC_SCLASS_G1_DIRECT_RUN_AUTHORIZATION_2026-08-12.md`.


## 2026-08-12 — G1-V1 fail-closed; HNF-kanonische V2 freigegeben

Der erste Direct-Run endete vor `bnfisprincipal` mit `INPUT_DRIFT`, weil der
Produzent die rohe PARI-Reihenfolge `[2,2,4]` mit der im Vorgängeranker durch
HNF-Hashsortierung definierten kanonischen Reihenfolge `[2,4,2]`
verwechselte. Der unverwertbare V1-Datensatz und Wrapperstatus sind
hashgebunden erhalten; der unabhängige Verifikator akzeptiert den
fail-closed Ausgang. Es existieren keine Relationsexponenten oder
Hauptidealkomponenten aus V1.

V2 reproduziert ausschließlich die gebundene Vorgänger-HNF-Reihenfolge und
bindet das unveränderte Zielideal zusätzlich an HNF-SHA-256 `ebc59aaa…`.
Produzent `305f93d2…`, Verifikator `f7051a92…` (`8/8` Mutationen verworfen)
und externer Wächter `e3441712…` sind lokal und remote geprüft. Nach erneutem
Live-Preflight ist genau ein V2-Lauf ausdrücklich freigegeben. Details:
`_proof-notes/ABC_SCLASS_G1_INPUT_DRIFT_REMEDIATION_2026-08-12.md`.
Keine Buchung und kein Claim-Upgrade.


## 2026-08-12 — V2-Relation formal unverwertbar; V3 idealarithmetisch gebunden

V2 lieferte am unveränderten Ziel zwar in 0,103 Sekunden den erwarteten
Exponenten `[1]`, brach aber anschließend bei der HNF-Rückkomposition mit
`overflow in lg()` ab. Der Code hatte die kompakte Faktorisierung von
Zahlkörperelementen fälschlich direkt an `idealfactorback` übergeben, obwohl
PARI dort Idealfaktoren erwartet. HNF-Gleichheit blieb `null`; V2 ist formal
`ERROR`, und der Exponent wird nicht gebucht.

V3 setzt die PARI-Primärdokumentation ohne Elementexpansion um: jeden
kompakten Faktor einzeln zum Hauptideal abbilden, Ideale potenzieren und
multiplizieren, dann `g^e` und exakte Ziel-HNF vergleichen. Produzent
`bc20db87…`, Verifikator `df0639a5…` (`10/10` Mutationen) und Wächter
`6069f60d…` sind lokal und remote grün. Genau eine V3-Wiederholung ist nach
frischem Preflight ausdrücklich freigegeben. Details:
`_proof-notes/ABC_SCLASS_G1_COMPACT_T_RECOMPOSITION_REMEDIATION_2026-08-12.md`.
Keine Buchung und kein Claim-Upgrade.


## 2026-08-12 — V3 terminal; Relationsgate bleibt geschlossen

V3 reproduzierte am unveränderten, HNF-hashgebundenen Zielideal den
Exponenten `[1]` in 0,110 Sekunden. Bereits der erste Versuch, einen Faktor
der kompakten `nf_GENMAT`-/Famat-Darstellung als Hauptideal abzubilden,
endete jedoch erneut mit `PariError: overflow in lg()`. Es entstanden keine
Faktor-HNFs, keine Rückkompositions-HNF und keine Gleichheitsentscheidung.
Der unabhängige V3-Verifikator akzeptiert diesen Datensatz korrekt als
terminalen `ERROR`.

Die Ausführungsserie ist damit abgeschlossen, der wissenschaftliche
Relationsnachweis jedoch nicht. Kein unveränderter V1/V2/V3-Rerun ist
zulässig. Offen bleibt ein neuer, vor Messbeginn gehashter und an kleinen
Zahlkörpern typgeprüfter Zertifikatspfad für das kompakte PARI-Element oder
ein eigener Methodenwechsel. Gate 3 bleibt geschlossen; `h=3`, `r3=0`,
JBOUND, L3 und abc bleiben ungebucht.

Beleg:
`_proof-notes/ABC_SCLASS_G1_RELATION_LANE_OUTCOME_2026-08-12.md`.
V3-Ergebnis-SHA-256
`5527fa6221f589efe61e2eedc316b41f289b49c362d62252c5bbd29d886b6d61`;
Wrapper-SHA-256
`77e08f388978a30fc84914548cd970b39996ae4d2641afe9ca774728d7fcae3e`.


## 2026-08-12 — rekursives Famat-Instrument synthetisch bestätigt

Der vorab gehashte Kleinfeldvertrag endete
`SYNTHETIC_RECURSIVE_PASS`. Drei festgelegte C3-Relationsfälle und eine
bewusst verschachtelte `t_MAT`-Einheitenkontrolle bestanden jeweils die
exakte HNF-Gleichheit. Der unabhängige Verifikator akzeptiert den
hashgleichen Remote-/Lokal-Datensatz; Produzent `3 + 4/4`,
Verifikator `1 + 6/6` Selbsttest-/Mutationskontrollen.

Ergebnis:
`_results/abc_sclass_g1_famat_recursive_synthetic_2026-08-12.json`,
SHA-256
`6faca59887dfa97b1ca33afde77711d1cfe276fe1767f2c1ee98d0c8fa5c33b9`.
Detail:
`_proof-notes/G1_FAMAT_RECURSIVE_SYNTHETIC_OUTCOME_2026-08-12.md`.

Dieser PASS verifiziert nur das Instrument. Offen ist ein neuer,
separat präregistrierter V4-Realvertrag; er benötigt einen frischen
externen Wächter und einen vom Vertragsverfasser verschiedenen
Startoperator. Bis zu einem realen `RELATION_OK` bleiben `h=3`,
`r3=0`, JBOUND, L3, Phase 4 und abc ungebucht.


## 2026-08-12 — V4-Realvertrag und Werkzeugkette vorbereitet

**Status:** `NICHT_AUSGEFUEHRT`; `register_booking=false`.

Der bestandene rekursive Famat-Instrumentenpfad wurde in das neue Gate
`AFB-FREY-L3-SCLASS-G1-RELATION-LANE-V4` übertragen. Vertrag, Realproduzent,
unabhängiger Verifikator und externer Wächter binden BNF-Hash und -Länge,
Zielideal-HNF, Sage/Python/PARI-Versionen, Rekursions- und Zeilenlimits,
Zeit, Prozessgruppen-RSS, Stack und Terminalstatus. Nur Exponent `[1]` plus
vollständige exakte Ziel-HNF kann `RELATION_OK` erzeugen.

Selbst- und Mutationstests sind grün: Produzent sieben Bindungsmutationen,
Verifikator fünfzehn Mutationen bei sechs akzeptierten synthetischen
Terminalausgängen, Wächter sechs Mutationen. Es gab keinen V4-Realaufruf,
keinen Remote-Transfer und keine Buchung. Offen sind frisches Mac-Ziel,
Remote-Hashreadback, Live-Ressourcen-/Versionspreflight, ausdrücklicher Start
durch einen vom Vertragsverfasser verschiedenen Operator sowie genau eine
Realrechnung mit unabhängiger Ergebnisprüfung.

Beleg:
`_proof-notes/G1_SCLASS_RELATION_LANE_V4_PREP_2026-08-12.md` und
`_results/abc_sclass_g1_relation_lane_v4_prereg_hash_2026-08-12.json`.

## 2026-08-12 — V4-Realaufruf ausgeführt: RECURSION_LIMIT, Verifikator-Reject

Fremdoperatorgate erfüllt (Freigeber/Starter `automated-verifier` ≠
Verfasser `automated-verifier`; Startbedingungen 1–4 unabhängig revalidiert,
Beleg `_proof-notes/ABC_SCLASS_G1_V4_DIRECT_RUN_AUTHORIZATION_2026-08-12.md`,
SHA-256 `04e5c2a0…`). Der eine erlaubte Realaufruf lief 2,17 s: Exponent
erneut exakt `[1]` (dritte unabhängige Reproduktion), die rekursive
FAMAT-Rückkomposition riss jedoch eine Vertragsgrenze → terminal
`RECURSION_LIMIT`; der unabhängige Verifikator verwarf das Payload zusätzlich
(`RECURSION_LIMIT without exceeded cap` — Produzenten-Grenzprotokoll
unvollständig). Kein Retry (§9.6). Rückführung hashidentisch (`344ac8df…`).
Offen: V5-Vertrag mit repariertem Grenzprotokoll und iterativer statt
rekursiver Rückkomposition (oder datenbegründeten Grenzen); Verfasser ≠
Freigeber. Keine Buchung; `h=3`, `r3=0`, JBOUND, L3, Phase 4, abc ungebucht.
Detail: `_proof-notes/ABC_SCLASS_G1_V4_OUTCOME_2026-08-12.md`.

## 2026-08-12 — V5-Vertrag und Werkzeuge stehen; wartet auf Fremdoperatorgate

V5-Präregistrierung `_proof-notes/G1_PRAEREG_SCLASS_RELATION_LANE_V5_2026-08-12.md`
(SHA-256 `2174a36e…`, Zustand `NICHT_AUSGEFUEHRT`, **Verfasser
automated-verifier**): datenbegründete Grenzen (Wurzel-FAMAT real 1583×2 →
5000/FAMAT, 20000 gesamt, 25000 Knoten, Tiefe 8), **iterative
Worklist-Rückkomposition** statt Rekursion, **strukturiertes
`limit_exceeded`-Protokoll** (cap_name/cap_value/observed/depth + persistierte
Endzähler inkl. worklist_peak) — behebt die V4-Verifikator-Reject-Ursache.
Werkzeuge gebaut und abgenommen: Produzent v5 (SHA `c6a748c4…`, Selbsttest 10
Checks / 7 Mutationen / 4 Grenzarten-Belege), Verifikator v5 (SHA `e01b54d9…`,
6 synthetische akzeptiert / 23 Mutationen verworfen). **Freigabe und Start
dürfen NICHT durch den Verfasser erfolgen** — vorgesehen: automated-verifier
oder User, nach eigener unabhängiger Revalidierung (Vertrag §8). Kein Lauf
gestartet, keine Buchung; TOTALSPERRE unverändert.

> **NACHTRAG [C 2026-08-12 ~06:15] — PRÄZISIERT: finale V5-Werkzeughashes.**
> Die im vorigen Abschnitt genannten Tool-Hashes (`c6a748c4…`/`e01b54d9…`)
> trafen einen AP8-Zwischenstand; die finale Fassung (Platte 05:15/05:16,
> eigenständig neu gemessen und Selbsttests reproduziert) lautet: Produzent
> `51d6ca49…` (unverändert 10 Checks / 7 Mutationen / 4 Grenzarten-Belege),
> Verifikator `9d43eeb1…` (jetzt zusätzlich **2 Cross-File-Integrations-
> Payloads** aus den echten Produzentenfunktionen akzeptiert; 6 synthetische;
> 23 Mutationen verworfen). Der Verifikator bindet `EXPECTED_PRODUCER_SHA256`
> an den Produzenten-Hash — jede weitere Byteänderung am Produzenten braucht
> einen Verifikator-Nachzug. Hashkopie entsprechend korrigiert. Ehrlich
> benanntes Residualrisiko: `max_famat_rows`-Verletzungen sind nur
> schema-konsistent, nicht zähler-verankert prüfbar.


## 2026-08-12 06:20 CEST — V5-Livestand unabhängig revalidiert

Ohne Realaufruf wurden die finalen V5-Artefakte am Plattenstand erneut
geprüft. Die Hashes stimmen mit der korrigierten Hashkopie überein:
Präregistrierung `2174a36eb68df40f42cce824c3a8738b3f872b6796a668ee5b3ca63c8cd53029`,
Produzent `51d6ca49ed2d9b2afc90b43a4a604c66204bfbc1bb46275a1ec1f40207491279`
und Verifikator
`9d43eeb1b9f01956d4c33afaa18351bdf50aa9061f1265113089d5ee7374ad21`.
Der Produzent reproduziert 10 Checks, 7 verworfene Mutationen und 4
Grenzartenbelege; der Verifikator akzeptiert 2 Cross-File-Payloads und 6
synthetische Fälle sowie verwirft 23 Mutationen.

Status bleibt `NICHT_AUSGEFUEHRT`. Frisches Remoteziel, Live-Preflight,
V5-Wächter/Ausführungsbeleg, Fremdoperatorfreigabe und genau ein
V5-Realaufruf sind offen. Keine Buchung; `h=3`, `r3=0`, JBOUND, L3,
Phase 4 und abc bleiben unbewiesen beziehungsweise ungebucht.


## 2026-08-12 06:45 CEST — V5 einmal ausgeführt: atomarer PARI-Fehler

Das Fremdoperatorgate wurde erfüllt und genau ein V5-Realaufruf nach
frischem Remote-, Hash-, Runtime-, Ressourcen- und Prozesspreflight
gestartet. Der Aufruf reproduzierte Exponent `[1]`; das `1583 × 2`-
Wurzel-FAMAT bestand die neuen Grenzen und wurde von der iterativen
Worklist expandiert. Beim ersten Kindknoten endete die atomare
Faktor-zu-Ideal-Konversion mit `PariError: overflow in lg()`.

Formaler Status: `ERROR`, vom unabhängigen Verifikator remote und lokal
als fail-closed Ausgang akzeptiert. Ergebnis-SHA-256
`75d259a1284509b4ef0fd740c794f7eb6cb10f9504feb9d6bedba07dc0d39385`;
Verifikationsbeleg-SHA-256
`6de846f8043f9c63ab1e1acacab1fdfd16ecbfe29422807a8d8fd0f7675e5641`.
Der eine V5-Aufruf ist verbraucht; kein Retry.

Damit sind Python-Rekursion, Wurzelzeilenzahl und fehlendes
Grenzprotokoll als aktueller Blocker geschlossen. Offen ist ein isolierter
Instrumententest für atomare kompakte Faktoren und eine native
PARI-/GP-Methodenentscheidung vor jedem V6-Vertrag. `register_booking=false`;
kein `h=3`, `r3=0`, JBOUND, L3, Phase 4, abc oder Publikationsclaim.
Vollbericht:
`_proof-notes/ABC_SCLASS_G1_V5_OUTCOME_2026-08-12.md`.


## 2026-08-12 07:24 CEST — BNF-Faktordiagnosen V1/V2 abgeschlossen

Nach dem terminalen V5-`ERROR` wurden zwei getrennt präregistrierte
Diagnosen ohne neuen realen Relationsaufruf ausgeführt.

V1 (`AFB-FREY-L3-SCLASS-G1-BNF-UNIT-FACTOR-DIAGNOSTIC-V1`) untersuchte
alle 3167 Faktoren der drei kompakten BNF-Einheiten
(`1583×2`, `1583×2`, `1×2`). Direkter `idealhnf`-Weg,
String-Rundlauf und `nfbasistoalg` bestanden jeweils 3167/3167 mit
identischen HNF-Hashes. Status `ALL_ROUTES_AGREE`, unabhängiger
Verifikator akzeptiert. Ergebnis-SHA
`8e349a2bec8efdb38211f690e3e67afa0144797c0f861385df792ae6bce5cc6a`.

V2 (`AFB-FREY-L3-SCLASS-G1-BNF-BULK-DOUBLE-ROUNDTRIP-V2`) reproduzierte
die V5-Reihenfolge mit vollständiger Bulk-Erfassung und doppeltem
String-Rundlauf am ersten Faktor jeder Einheit. Alle drei Wege bestanden.
Keiner der drei Einheiten-Top-Hashes entspricht jedoch dem realen V5-Top-Hash
`41d9975f…`. Status `NO_TOP_HASH_MATCH_ROUTE_PASS`, unabhängiger
Verifikator akzeptiert. Ergebnis-SHA
`c242af9d843f6b9b616eee0cb9a4196c6e409bd373aaa62e72819fbb623c5205`.

Damit sind allgemeiner kompakter Einheitenfaktor, Wurzelgröße,
Bulk-Erfassung und Doppelrundlauf als Fehlerursache ausgeschlossen. Nicht
beobachtet wurde der spezielle reale V5-Erstfaktor; dessen Typ, Länge und
Hash wurden vor dem V5-Fehler nicht persistiert. Ohne einen neuen realen
Relationsaufruf ist diese Information nicht rekonstruierbar.

Offen ist deshalb eine Nutzer-/Operatorentscheidung über einen reinen
V6-Metadatenvertrag: genau ein neuer `bnfisprincipal(...,5)`-Aufruf,
atomare Persistierung von Top- und Erstfaktor-Metadaten, danach Ende vor
jeder Idealarithmetik. Dieser Lauf ist nicht autorisiert und wurde nicht
gestartet. `register_booking=false`; keine H-/R3-Buchung, kein JBOUND-,
L3-, Phase-4- oder abc-Claim; Publikation `TOTALSPERRE`.

Details:
`_proof-notes/G1_BNF_UNIT_FACTOR_DIAGNOSTIC_V1_OUTCOME_2026-08-12.md` und
`_proof-notes/G1_BNF_BULK_DOUBLE_ROUNDTRIP_V2_OUTCOME_2026-08-12.md`.


## 2026-08-12 07:40 CEST — q=3863-Sparse-Auftrag im aktiven Plan wiederhergestellt

Der Rohentscheid D-20260810-002 wählt ausdrücklich die Prüfung des
q=3863-Sparse-Pfads. Dieser offene Auftrag war beim Kürzen der aktiven
TODO-/Gesamtplan-Dateien versehentlich nur noch im historischen Vorläufer
sichtbar. Er ist nun wieder als offene Priorität geführt: Sparse-
Repräsentierbarkeit von Atkin-Lehner-Zellzerlegung und Kernelentscheidung,
evidenzgebundener Vergleich mit dem Dense-Pfad sowie späterer Anschluss des
Produktionskernels/CR-2b-b an PNEW/Fitting. Die direkte Dense-Beobachtung mit
RSS-Plateau belegt keine Dense-Unmöglichkeit. Vor einem r=5077-Anschluss ist
die Live-Divergenz der Queue-Spiegel neu aufzulösen. Kein Lauf, kein
Kernelbefund und kein Claim wurden durch diese Registerkorrektur erzeugt.


## 2026-08-12 08:10 CEST — q=3863 Sparse-/Produktionsvertrag abgegrenzt

**Status:** `SOURCE_AND_ARTIFACT_AUDIT_COMPLETE`; unabhängiger
Verifikator `PASS`; kein Produktionslauf und kein Claim-Upgrade.

Die Sparse-Rohkurve
`y²=x(x-2)(x+3^10·109)` expandiert exakt zu den im Produktionswrapper
gebundenen Koeffizienten `[0,6436339,0,-12872682,0]`. Level
`240672`, `q=3863`, Plus-Vorzeichen und die gemeinsamen Spuren
`(2,0,0,-6)` für `p=(5,7,11,13)` stimmen. Die unabhängige Punktzählung
bestätigt zusätzlich `a_17=6`, `a_19=0`, `a_29=-2`,
`a_31=4`.

Der historische Sparse-Kill `qdim 42256→1→0` ist trotzdem nicht
verwendbar: Er stammt aus der ungültigen Standard-Hecke-Familie, die in
`syms.apply()` Nicht-Heilbronn-Matrizen einsetzte. Sein verbindlicher
Status ist `INVALID_STANDARD_HECKE_FAMILY_NOT_BOOKABLE`.

Der korrigierte Cremona-Witness isoliert bei `q=3863` im
witness-erzeugten Quotienten eine Dimension eins. Er liefert aber nicht den
Produktionsvertrag aus cuspidalem Neuraum, fester Atkin–Lehner-Zelle und
lokalisiertem Kernel. Gesamt:
`SAME_ARITHMETIC_TARGET_DIFFERENT_OPERATOR_AND_SPACE_CONTRACT`.

Die grundsätzliche Sparse-Darstellbarkeit ist damit als erledigt aus der
offenen Liste entfernt. Nächster offener Schritt ist eine gemeinsame
Kleinstufen-Kalibrierung von Cremona-Operator, Altteilquotient,
Atkin–Lehner-Zelle, Unterraum-/Quotientendualität und Kerndimension gegen
den dichten Sage-Pfad. Kein `N=240672`-Port vor diesem Abgleich.

Beleg:
`_proof-notes/MG_Q3863_SPARSE_PRODUCTION_COMPATIBILITY_V1_OUTCOME_2026-08-12.md`.
Ergebnis-SHA-256:
`0ffbd96be71aed6d3367e831c5a79497a1fc934fcd5178f315bbca8d9d5d2363`.
Verifikationsbeleg-SHA-256:
`f4a2d642774977d34d7a75c231f27097642b95d8d4aca9d1c371937cbe7f1218`.
Kein Produktionskernel, kein CR-2b-b-, PNEW-, Fitting-, JBOUND-, L3- oder
abc-Claim; `TOTALSPERRE` unverändert.


## 2026-08-12 09:20 CEST — q=3863-Sparse-Produktionsvertrag auf Kleinstufe kalibriert

**Status:** `SMALL_LEVEL_SPARSE_PRODUCTION_CONTRACT_CALIBRATED`;
unabhängiger Verifikator `PASS`; kein `N=240672`-Produktionslauf und
kein Claim-Upgrade.

Der feste Sage-10.8-Fall bei `N=192` bindet die Kurve
`y²=x(x-2)(x+6)`, Leiter `q=3863`, Plus-Vorzeichen, `U_3` und die
Cremona-Hecke-Operatoren `T_5,T_7,T_11,T_13`. Sparse Quotienten und
dichter Sage-Pfad stimmen exakt überein:

- Basisdimension `36`;
- volle Operatorleiter `[14,3,1,1,1]`;
- Good-Prime-Leiter `[8,4,1,1]`;
- cuspidaler Raum `21` als direkte Summe aus Altteil `17` und Neuraum
  `4`, Schnittdimension `0`;
- Atkin–Lehner-Zelle `+-` mit Dimensionen `4→3→2`, involutiv und
  kommutierend;
- lokalisierte Kerndimension `1` nach `T_5`, von
  `T_7,T_11,T_13` erhalten;
- Unterraum- und Quotientendualberechnungen stimmen in jeder Stufe überein.

Ergebnis-SHA-256:
`496a755ab9c79a3bb48d5e208cde1167a5e57b9be7433b974915be531fe7e930`;
Payload-SHA-256:
`5566199e420a1c2bf5ee6277d60dec7fa22c8ed1cc25d64f8a02407c7e77bede`;
Verifikationsbeleg-SHA-256:
`cfa785a0cea89f90cb4c00b2f6a3e20598757c9387731ee251ce0837d4fd1224`.
Der unabhängige Verifikator akzeptierte den echten Datensatz und verwarf
`18/18` Bindungs- und Semantikmutationen.

Damit ist nur die Kleinstufenkalibrierung geschlossen. Offen bleibt die
Materialisierung des `N=240672`-Produktionsvertrags mit erwartetem
cuspidalem Neuraum `4752`, fester Atkin–Lehner-Zelle `+--+` der
erwarteten Dimension `288`, acht Cremona-Hecke-Operatoren, unveränderlichen
Checkpoints, unabhängigem Verifikator und Ressourcenwächter. Kein Lauf,
keine Queueänderung, kein Produktionskernel, kein CR-2b-b-, PNEW-, Fitting-,
JBOUND-, L3- oder abc-Claim; `TOTALSPERRE` unverändert.

Detailbericht:
`_proof-notes/MG_Q3863_SPARSE_PRODUCTION_SMALL_LEVEL_CALIBRATION_V2_OUTCOME_2026-08-12.md`.


## 2026-08-12 — q=3863 ambient-sparse Produktionsvertrag V3 materialisiert

**Status:** Vertrags- und Instrumentenschritt abgeschlossen; Produktionslauf
nicht ausgeführt.

Die feste Acht-Prim-Enginekalibrierung bei `N=192` liefert mit
Cremona-Hecke und `quotient-python-sparse` exakt die Leiter
`[36,8,4,1,1,1,1,1,1]`; der unabhängige Prüfer meldet PASS und verwirft
`10/10` Mutationen. Für `N=240672` sind Präregistrierung,
Checkpoint-/Ressourcen-/Claim-Fragmente, Produzent, unabhängiger Verifikator,
Mac-Ressourcenwächter und Ausführungsbundle hashgebunden. Der unabhängige
Bundle-Prüfer bestätigt `MATERIALIZED_NOT_EXECUTED`.

V3 berechnet einen ambienten Cremona-Manin-Quotienten. Neuraumdimension
`4752`, Atkin–Lehner-Wort `+--+` und Zelldimension `288` sind
Kompatibilitätswachen und werden am Ziellevel nicht neu rekonstruiert. Diese
Produktionsraum-Brücke beziehungsweise die ausdrückliche Annahme der
ambient-sparse Zertifikatssemantik bleibt offen. Es gab keinen
`N=240672`-Lauf, keine Queueänderung und keine Buchung. Belege:
`_proof-notes/MG_PRAEREG_Q3863_N240672_SPARSE_PRODUCTION_CONTRACT_V3_2026-08-12.md`,
`_results/ABC_Q3863_N240672_SPARSE_PRODUCTION_V3_EXECUTION_BUNDLE_2026-08-12.json`
und
`_results/ABC_Q3863_N240672_SPARSE_PRODUCTION_V3_BUNDLE_VERIFY_2026-08-12.json`.


## 2026-08-12 10:43 CEST — q=3863 ambient-sparse Produktionsraum-Brücke V4

**Ergebnis:** `PASS` für die strukturelle Brücke; Meilenstein `20/36`.
Kein `N=240672`-Produktionslauf, keine Queueänderung und kein Claim-Upgrade.

Die V4-Brücke bindet die normierte, modulo 3863 nicht verschwindende
Eigenform der eingefrorenen Frey-Kurve an den ambienten
Cremona-Manin-Heckequotienten. Für `N=240672` sind Leiter,
`q∤2N`, die acht Hecke-Spuren und die lokalen Wurzelzahlen `+--+`
arithmetisch belegt. Unter den explizit ausgewiesenen Standardtheoremen
(Modularität und mod-q-Modulsymbolrealisierung) gilt für einen später
terminal verifizierten V3-Endwert eins: Die eindeutige residuale
Quotientenlinie ist die N-neue Frey-Linie in ihrer Atkin–Lehner-Zelle.

Die Logik wurde bei `N=192` gegen den bereits explizit konstruierten
dichten Plus-Neuraum, die Atkin–Lehner-Zelle und die lokalisierte
eindimensionale Linie kalibriert. Der unabhängige Python-Prüfer zählt die
acht Spuren beider Kurven direkt über endlichen Körpern nach und verwirft
`21/21` gezielte Mutationen.

**Claim-Grenze:** Die strukturelle Zuordnung ist geschlossen, ihre Anwendung
am Ziel bleibt konditional auf einen noch nicht ausgeführten und unabhängig
verifizierten V3-Lauf mit Enddimension eins. Neuraumdimension `4752` und
Zelldimension `288` wurden nicht rekonstruiert. Produktionskernel,
CR-2b-b, PNEW/Fitting, JBOUND, L3 und abc bleiben offen.

Belege und SHA-256:

- Präregistrierung:
  `_proof-notes/MG_PRAEREG_Q3863_AMBIENT_TARGET_BRIDGE_V4_2026-08-12.md`
  — `42601a2ef27bc6f07c88454f5e3cdbd8e197ce8b7ea85025ecc1f679f96784a1`
- Erzeuger:
  `_scripts/abc_q3863_ambient_target_bridge_v4.sage`
  — `2e82848f73ecdc78973db90687f8be5a5c65939b537025e4d6972276cb350190`
- Ergebnis:
  `_results/ABC_Q3863_AMBIENT_TARGET_BRIDGE_V4_2026-08-12.json`
  — `fead95a98ce848d15cc6842963a863ce42dbe53848d85980c0ce910ada990d21`
- unabhängiger Prüfer:
  `_scripts/verify_abc_q3863_ambient_target_bridge_v4.py`
  — `f44876c1d2715fb64fe9044e22e4975ef47edcd4098b36e7f6c92eed9beb2109`
- Prüfbeleg:
  `_results/ABC_Q3863_AMBIENT_TARGET_BRIDGE_V4_VERIFY_2026-08-12.json`
  — `c01a4baea6af89aeeb909ce1a301f6612e2e20140aed161ea9c49f9d2e9c4a13`


## 2026-08-12 12:43 CEST — q=3863-Ressourcenvertrag V3R statisch geschlossen

**Status:** `STATIC_RESOURCE_CONTRACT_READY_NOT_EXECUTED`; kein
Produktionslauf, keine Queueänderung und kein Claim-Upgrade.

Der alte V3-Wächter benannte sein Startgate als „free memory“, las auf
macOS aber `psutil.virtual_memory().available`. In psutil 7.2.2 ist dieser
Wert dort `inactive + free`. Der fremdoperatorisch gemeldete Hostzustand
(ungefähr 19–20 GiB psutil-available, 84 Prozent
`memory_pressure -Q`, 2,25/3,0 GiB Swap) zeigt deshalb einen
falsch-negativ-anfälligen 24-GiB-Startblocker, nicht die Unmöglichkeit des
32-GB-Hosts. Die Momentaufnahme wurde von <compute-host> nicht selbst
nachgemessen und ist keine Startfreigabe.

V3R ändert ausschließlich den Ressourcenwächter. Produzent und
mathematischer Verifikator von V3 bleiben hashidentisch. Neue Startgates:
31 GiB physischer Speicher, 18 GiB psutil-available, 50 Prozent
Memory-Pressure und höchstens 3 GiB Swap. Während des Laufs gelten
18 GiB Prozessbaum-RSS, 4 GiB Mindest-available, 15 Prozent
Mindest-Memory-Pressure, höchstens 4 GiB Swap und zwei aufeinanderfolgende
System-Memory-Verletzungen bis zum kontrollierten Abbruch. Metrikfehler
zählen fail-closed.

Wächter-Selbsttest PASS (12/12), unabhängiger Vertragsprüfer PASS,
`23/23` Mutationen verworfen. Der alte V3-Ressourcenvertrag ist
hashidentisch und für neue Starts historisch supersediert. Belege:

- Ergebnis:
  `_proof-notes/MG_Q3863_N240672_SPARSE_PRODUCTION_RESOURCE_V3R_OUTCOME_2026-08-12.md`
  — SHA-256
  `2d842ffba9bd9a8df03721f9fc624e2029a00498f0621ef69ff54b523e13af46`
- Materialisierung:
  `_results/ABC_Q3863_N240672_SPARSE_PRODUCTION_RESOURCE_V3R_2026-08-12.json`
  — SHA-256
  `ccd38b737f7ee9de361730d0da333b6bddc6aea1ed65dc7156257f61bb4c6235`
- unabhängiger Prüfbeleg:
  `_results/ABC_Q3863_N240672_SPARSE_PRODUCTION_RESOURCE_V3R_VERIFY_2026-08-12.json`
  — SHA-256
  `a0ba7cb9902794055fbcedf650ee5f4fafec8c1614bc6929403ba04c8ab005e9`

Nächster erlaubter Schritt: erst nach terminalem RH-V4R-Ende und eigener
V3R-Autorisierung Mac-Quellen, Live-Gates, frische Ziele, Locks,
Konkurrenzfreiheit und Queue neu prüfen. Bis zu einem unabhängig
verifizierten Endwert eins bleiben Produktionskernel, CR-2b-b,
PNEW/Fitting, JBOUND, L3 und abc offen; `TOTALSPERRE` bleibt bestehen.


## 2026-08-13 01:23 CEST — K2 Pasten-/Shimura-Machbarkeitsprüfung abgeschlossen

**Status:** `PASTEN_MECHANISM_RELEVANT_NO_DIRECT_CR2BB_JBOUND_TRANSFER`;
Literatur-Digest und endliche Transferprüfung geschlossen, CR-2b-b und
JBOUND offen.

Die Inventiones-Arbeit `2312.03566v1` ist von der separaten
Shimura-Kurven-Arbeit `1705.09251v1` getrennt gebunden. Der
Inventiones-Mechanismus kombiniert Exponententrennung, Frey-Kurve, eine
Shimura-seitige globale Produktabschätzung für Bewertungsexponenten und
anschließend lineare Formen in Logarithmen. Der frühere Kurzsatz
„modulare Methoden statt Siebe“ war daher zu grob.

Der Mechanismus ist als globale arithmetische Massenkontrolle relevant,
liefert aber keinen Satz für die feste q-adische Same-Level-Größe
`L_new^exc(E,q)`, keine Frey-Orbit-Repulsion und keine Aggregation zu
`sum_q L_new^exc(E,q) log q <= epsilon log N + C_epsilon`. Ein Transfer
müsste insbesondere unabhängig von Modulargrad, Ziel-Kongruenzideal,
`L(Ad E,1)` und Periodenziel eine integrale Shimura-seitige Norm oder
einen Parametrisierungsquotienten kontrollieren.

Zwei Primärquellen-PDFs und fünf lokale CR-2b/JBOUND-Notizen sind
bytegebunden. Produzent `22/22`, unabhängiger Verifikator `24/24`
Mutationen, Ruff und `py_compile` PASS; ein semantisch neutraler
Quellenbyteangriff wird von beiden fail-closed verworfen.

Belege:

- `_proof-notes/G1_ABC_PASTEN_SHIMURA_JBOUND_FEASIBILITY_V1_OUTCOME_2026-08-13.md`
- `_results/ABC_PASTEN_SHIMURA_JBOUND_FEASIBILITY_V1_2026-08-13.json`
- `_results/ABC_PASTEN_SHIMURA_JBOUND_FEASIBILITY_V1_VERIFY_2026-08-13.json`

**Claim-Grenze:** Kein Produktionslauf, kein q=3863-Eingriff, kein
CR-2b-b-/JBOUND-/L3-/abc-Abschluss und keine Publikationsfreigabe.

## 2026-08-14 — F1 Typisierungs-Fusion: Br_xi auf die Same-Level-Kongruenzmasse instanziiert

**F1 TRÄGT (eingeschränkt)** — Papierschritt aus `_results/KONVERGENZ_ROUTEN_FORENSIK_2026-08-13.md` § 4.2: die sieben Br_xi-Pflichten (`abc_forensik/paper_bridge_certificate/BRIDGE_CERTIFICATE_v0_en.tex` Z. 348–381) einmal auf `Σ_q v_q(Q_ad^exc(E)) log q ≤ ε log N_E + C_ε` ausgefüllt; nach Baseline-Abzug (Paper A Z. 452–458, K2 fünf Brückenpflichten, GNC P1/P2/R-E2) und G2-Nullmodell gegen zwei weitere geschlossene Routen bleiben **3 neue Posten**: A1′ Quantorenordnung (`C_ε` unabhängig von `E`, `q`, `N_E`), A2 typerhaltende Aggregation (O3-Zeile, im Zertifikat Z. 474–478 selbst als noch nicht adoptiert markiert), B1 Grössenordnungsschwelle pro Stelle `O(log N_E / log q)` als objektunabhängiger Vorfilter. Kernbefund ausserhalb der Zählung: Nach Reparatur des gebuchten Schliessungsgrundes (Objekttyp) ist die bindende Pflicht **O4 (Erlaubtheit der Identifikation, Zirkularitätswand K2 Z. 130–133)**, nicht O1 — Relokation, kein neuer Inhalt. **Claim-Grenze:** kein Beweisweg, kein abc-Claim, keine Statusänderung an `ROUTENKARTE_2.md` oder der Paper-A-Routenkarte (nur gelesen); keine Aussage über Existenz einer typisierten Ungleichung. Beleg: `_proof-notes/F1_TYPISIERUNG_INSTANZIIERUNG_2026-08-14.md`

## 2026-08-14 — O4-Zirkularitätsprädikat als Vorfilter: VERWORFEN (null Information)

**FILTER VERWORFEN** — Folgeschritt aus `F1` § 8. Das Prädikat (`K2` Z. 125–126: „eine rechte Seite, die unabhängig von Modulargrad, Ziel-Kongruenzideal, `L(Ad E,1)` und dem abc-äquivalenten Periodenziel kontrolliert wird") schliesst **0 von 5** geprüften nicht geschlossenen Zeilen aus (Bezug: 5 kandidaten-/objekttragende Zeilen aus 22 in `ROUTENKARTE_2.md` geführten Routen) — erster Zweig des vorab festgeschriebenen Kill-Kriteriums. Verdikte: *Adjoint Fitting/Selmer channel* erfüllt **unter enger (syntaktischer) Lesart**, unter weiter Lesart nicht entscheidbar (K-L-Konditional; zwei geschlossene Untervarianten verletzen belegbar — Selmer-Volumen „balance identity … no independent size information", Paper A Z. 628–630, und CI-/Wiles-Defekt „Kongruenz- und Kotangentenideal … denselben globalen Exponenten `h_b`", `ROUTENKARTE_2.md` Z. 948–952) · *Composite content and primitive structure* erfüllt, aber **vakuum** (keine ausformulierte rechte Seite) · *Frey period / modular-degree scale* **nicht entscheidbar**, weil Zielzeile und damit **Referent** des Prädikats (das Periodenziel ist selbst abc-äquivalent, Paper A Z. 241–248) — identisch behandelt: FAQS/`M*`. Der Filter ist kalibriert und feuert an vier von der Herkunft unabhängigen geschlossenen Zeilen (u. a. Gross–Zagier „requires the period bound it is supposed to deliver", Paper A Z. 405–407). **Grund des Nullergebnisses:** Die prädikatsverletzenden Routen sind bereits mit genau dieser Begründung geschlossen — `ROUTENKARTE_2.md` Z. 1364 führt „DMASS/Modulargrad als unabhängige Schranke" als **gesperrt** („misst denselben Hecke-Kongruenzkanal"). Das Prädikat ist zudem für drei seiner vier Grössen Teilmenge des publizierten Triage-Filters (Paper A Z. 1061–1064) und übersieht belegbar zwei Zirkularitätswege ohne diese Grössen (Vojta-Stärke, Paper A Z. 1050–1052; S-Unit-Höhenschranke, `ROUTENKARTE_2.md` Z. 1371). Restnutzen nur als Eingangsprüfung neuer Transferkandidaten. **Claim-Grenze:** keine Aussage, ob eine Route zirkulär *ist*; kein Beweisweg, kein abc-Claim, keine Statusänderung an `ROUTENKARTE_2.md` oder Paper A (nur gelesen); Statusvorschläge liegen dem Nutzer vor, sind aber nicht vollzogen. Beleg: `_proof-notes/O4_PRAEDIKAT_VORFILTER_2026-08-14.md`
