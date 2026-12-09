# K2-Multi-Basen-Residuenfingerabdruck-Sonde und Routen-Reranking

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

Marker: `FORSCHER-ABC-MULTIBASE-FINGERPRINT-COUNTERMODEL-20260901T2115CEST`
Zeit: 2026-09-01 21:15 CEST
Ereignis: `COUNTEREXAMPLE_TARGET`

## Fragestellung

Geprüft wird die vom User ausdrücklich angestoßene Nebenroute: Kann das
Übereinanderlegen der Schreibweisen einer Primzahl oder eines skalaren
Kongruenzinvariants in mehreren Zahlensystemen eine neue Größe liefern, die
die Zahl außergewöhnlicher generischer Zweige oder die Breite einer vollen
Faser kontrolliert?

Der Test trennt zwei Interpretationen:

1. die vollständige Positionsdarstellung eines Integers in mehreren Basen;
2. einen endlichen Fingerabdruck aus Resten modulo Basispotenzen.

## Exakter Reduktionsschritt

Die vollständige Darstellung eines nichtnegativen Integers in einer Basis
`p>=2` ist eine injektive Umkodierung desselben Integers. Mehrere solche
Darstellungen enthalten daher ohne eine zusätzliche mathematische Operation
keine neue Invariante.

Für den endlichen Fingerabdruck wurden die paarweise teilerfremden Basen
`2,3,5,7` und die Tiefen `k=1,2` eingefroren. Der chinesische Restsatz gibt
kanonische Bijektionen

`Z/210Z  -> Z/2Z x Z/3Z x Z/5Z x Z/7Z`

und

`Z/44100Z -> Z/4Z x Z/9Z x Z/25Z x Z/49Z`.

Das Übereinanderlegen der Endziffern ist somit exakt eine gewöhnliche
Restklasse modulo `210` beziehungsweise `44100`, keine zusätzliche
arithmetische Größe. Producer und unabhängiger Verifier haben beide
CRT-Rekonstruktionen exakt wiederholt.

## Gegenmodell A: feste Primzahl und festes skalares Kongruenzideal

Die bereits zertifizierte Familie

`T_b={(x_0,...,x_{b-1}) in O^b : x_i congruent x_0 mod pi}`

wurde für `q=5` und `b=2,...,8` wiederverwendet. In allen Fällen sind die
Lokalisierungsprimzahl und die Norm des skalaren projizierten
Kongruenzideals gleich `5`. Folglich sind ihre vollständigen Darstellungen
und sämtliche eingefrorenen Multi-Basen-Fingerabdrücke identisch. Trotzdem
nimmt die außergewöhnliche Zweigzahl die Werte `1,...,7` an.

Damit ist jede universelle Schranke widerlegt, die nur von diesem festen
Primzahl-/Skalarfingerabdruck abhängt. Dies ist ein abstraktes DVR-Algebra-
Gegenmodell und kein tatsächliches HCT-Hecke-Gegenbeispiel.

## Gegenmodell B: fester Modul und festes skalares Augmentationsmodul

In der zertifizierten Familie `A_{r,M}` ist für festes `M` das skalare Modul
`Psi_lambda(A)` stets `Z/MZ`, während die volle Faser `(Z/MZ)^r` besitzt.
Die eingefrorenen Gruppen sind

- `M=6` mit `r=2,3,5,8`,
- `M=10` mit `r=2,4,7`,
- `M=30` mit `r=3,6,8`.

Innerhalb jeder Gruppe bleibt der Multi-Basen-Fingerabdruck von `M` und des
skalaren Invariantfaktors unverändert, die `q`-Kopfdimension der vollen Faser
ändert sich jedoch mit `r`. Auch diese Breite kann daher nicht aus der
Darstellungsüberlagerung des skalaren Inputs gewonnen werden.

## Positivkontrolle und genaue Grenze des Negativergebnisses

Das multiplikitätssensitive Fitting-/Normalisierungsinvariant besteht die
Positivkontrolle: Seine Norm ist in `T_b` gleich `5^(b-1)`, also gilt exakt
`v_5(Fitt)=b-1`. In Basis 5 erscheint dies als eine `1` mit `b-1` folgenden
Nullen. Das ist aber nur die bereits bekannte Bewertungsidentität in einer
anderen Schreibweise; es ist keine neue Multi-Basen-Invariante.

Deshalb wird ausschließlich der Ast
`MULTIBASE-REPRESENTATION/SCALAR-FINGERPRINT` als
`COUNTEREXAMPLE_TARGET` beendet. Die offene Route
`HCT-MULTI-CONGRUENCE-FITTING-1` ist nicht widerlegt. Ihr nächstes Gate
bleibt die Bindung einer kleinsten realen zulässigen Hecke-Familie an eine
familienuniforme Normschranke für das multiplikitätssensitive
Fitting-/Normalisierungsinvariant.

## Maschinenbelege

- Contract: `K2_MULTIBASE_RESIDUE_FINGERPRINT_PROBE_CONTRACT_V1_2026-09-01.json`, SHA-256 `5d25e863494a03dae72f6574f8ac59fe7b2a0a9972a19a9a53de81fc3a419cb2`.
- Producer: `certify_k2_multibase_residue_fingerprint_probe_v1.py`, SHA-256 `ddcc9d7f383aa1c6508703a4b9b3e8339c6ee3db1a864b84bd21543d32d4919d`.
- Verifier: `verify_k2_multibase_residue_fingerprint_probe_v1.py`, SHA-256 `33f9219d9ac387478c8f4b5e7edd1c605a80d56dffd50f49d4ae8d142ea46ae6`.
- Resultat: `PASS_MULTIBASE_COUNTERMODEL_PROBE`, SHA-256 `f33f9f26914ecf1cab1d23292aadcb3710d00e0d93d7ccd18682be124a6b25f2`.
- Verifikation: `PASS_INDEPENDENT_MULTIBASE_VERIFICATION`, SHA-256 `41c8878028202bb4765f897b028a4b893e5bfcfe41360433fa67fb35ce3ff445`.
- Negativkontrollen: `2/2` verworfen (`corrupt_fixed_branch_fingerprint`, `corrupt_augmentation_width`).
- Unabhängiger statischer Audit: `PASS_STATIC_MULTIBASE` mit 15/15 Live-SHA-Bindungen, vier korrekten Statusbindungen, Windows-eindeutigen Namen und ohne unbeabsichtigte Aktionsoberfläche.
- Unabhängiger mathematischer Audit: `PASS_MATH_MULTIBASE` ohne Abweichung; CRT, beide Gegenmodellfamilien, Positivkontrolle und Claim-Grenze bestätigt.

## Vollständiges Reranking nach dem Evidenzereignis

1. `RH/H-MG-R-BAND/ADJ15` bleibt global Rang 1; dies ist das kleinste bereits vorbereitete produktive Gate.
2. Der direkte `K2/V11`-Tensorweg bleibt global Rang 2.
3. `RH/L-COVER` bleibt global Rang 3.
4. `abc/HCT-MULTI-CONGRUENCE-FITTING-1` bleibt abc-lokal Rang 1 und global nachrangig; die Darstellungssonde liefert keinen Ranggewinn.
5. `abc/GRH-ORBIT-DEGREE-1` bleibt abc-lokal Rang 2 und konditional.
6. `abc/HCT-SAME-LEVEL-RIGIDITY-1` bleibt `BLOCKED_INPUT`; seine einzige Lockerungsrunde ist verbraucht.
7. Der hier getestete Multi-Basen-/Skalarfingerabdruck sowie die früheren skalaren, CI- und Gorenstein-Abkürzungen sind `COUNTEREXAMPLE_TARGET` oder `TERMINAL_METHOD`.

## Claim-Grenze und ausgeschlossene Aktionen

Bewiesen ist nur das exakte Negativergebnis für die beiden gebundenen
abstrakten Familien und die CRT-Reduktion der eingefrorenen Fingerabdrücke.
Nicht bewiesen sind eine reale HCT-Hecke-Normschranke, ein K2- oder
abc-Schluss sowie ein neuer RH-, beta- oder alpha-Schluss. Die bestehende
RH-Grenze bleibt unverändert: `R<1` nur auf
`[1/8,17/128] x [271/128,286/128] x [0,1/64]`.

Keine zweite Same-Level-Lockerung, keine Web-/Literaturrunde, keine Queue-,
State-, Cache-, Git-, Push-, Upload-, Publikations- oder Release-Aktion wurde
ausgeführt. `GLOBAL_GOAL` bleibt aktiv.
