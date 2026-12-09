# BEWEISNOTIZ (Teil 3) — abc via Theta-Tamagawa auf Frey-Kurven

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Companion Atlas Concept DOI: `10.5281/zenodo.21916900` (v2.1 Record `24978074`)
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **Aktive Fortsetzung seit 2026-07-12.** Diese Datei wurde nach der
> Längenregel frisch angelegt. Direkter Vorläufer und Archiv des älteren
> Registers:
> `ABC_EXPEDITION_PROOFNOTE_02_THETA_TAMAGAWA_PART2.md`.
> Einzelrechnungen bleiben in `_proof-notes/`; hier stehen nur Status,
> Kernergebnis und Pfad.

## Aktuelle Wasserlinie

- Kein `abc`-Beweis und kein Upload-Claim.
- Der endliche K1-Brückenvertrag besitzt neun geschlossene Targets.
- AT-2R/V-EXT ist auf neun echten Operatormatrizen ambient und
  assoziiert-graduiert realisiert; der direkte HCT-Ko­invariantenkanal ist
  9/9 als Negativkontrolle bestätigt. AT-2R insgesamt bleibt partial.
- Alle neun Source-Hälften samt ihren speziellen Surjektionen nach `T_eff`
  sind geschlossen. `240/3` ist dabei ein reduzierbarer universeller
  Pseudodeformationsfall ohne `R=T`-Behauptung; `1056/3` ist Wiles-strikt.
  K1U besitzt neun Instanzen, vier Source-Strata und sechs getrennte globale
  Signaturen. Eine uniforme Frey-Basisänderung bleibt offen.
- K2 ist als spur-erzeugter, basisfreier und funktorieller Quellquotient
  definiert. Seine uniforme Nilpotenzordnung bleibt der Durchbruchsstein.
- V-ODD-R2 ist operational. Eine explizite unendliche R3′-Zweiarmefamilie
  realisiert wachsenden Träger und Exponententiefe und ist zugleich eine
  Perioden-Negativkontrolle. Getrennt davon ist eine präregistrierte
  viergliedrige verschachtelte Kette als endliche exakte
  Perioden-Positivkontrolle geschlossen; der Holdout bleibt negativ. P2
  ergänzt auf einer offiziellen externen S-Unit-Domäne zwei exakte
  Ein-Schritt-Endpunkterweiterungen. Die vorselektierte externe Siebenerkette
  scheitert jedoch am ersten exakten Schritt durch `|u|=2`.
- Der DAG v5 besitzt 24 Knoten und 62 Kanten. P1, P2 und die unendliche
  Negativkontrolle sind getrennte Nullgewicht-Familien;
  P7/CFR-3.4/IKM-3.5 zählen gemeinsam als exakt eine Hecke-Evidenzeinheit.

## [2026-07-12] K1S8/K1S9 — letzte Sources 240/3 und 1056/3 geschlossen

**Status:** Endlicher K1-Korpus Source/Target `9/9`; keine uniforme
Familienaussage.

Für `1056/3` liegt der strikte ausgezeichnet-ordentliche Wiles-Fall vor.
Bei `2` gilt Typ `(C)`, bei `11` Typ `(A)`; der residuale prime-to-3-Leiter
ist `352`, das Zielniveau `1056`. Der gute Frobenius `5` erzeugt den
zweidimensionalen cuspidalen Zielquotienten.

Bei `240/3` ist die Residualdarstellung reduzierbar und semisimplifiziert zu
`χ₃⊕ωχ₃`. Daher wird kein Wiles-`R=T`-Satz beansprucht. Geschlossen ist die
kanonische Surjektion des universellen festen-Determinanten-
Pseudodeformationsrings, unverzweigt außerhalb `{2,3,5}`, auf das
trace-erzeugte `T_eff`; der gute Frobenius `7` erzeugt das Ziel. Beide
cuspidalen Audits, Brückenverifier und Fehlmutationen sind grün.

K1U v5 führt nun neun Instanzen in vier Source-Strata (`fl`, `Se`, `str`,
`ps-red`) und sechs globalen Signaturen. Offen bleiben nur die uniforme
Frey-Basisänderung und K2.

**Detail:**
`_proof-notes/MG_EXTGR5RK1S8S9_final_sources_2026-07-12.md`.

## [2026-07-12] V-ODD-R2 und wachsende-Träger-R3′

**Status:** V-ODD auf Stufe R2 operational; `I-EXP-R3′` realisiert;
uniforme Odd-Support- und Periodengates offen.

V-ODD trennt nun Carrierprimzahl `p` und Koeffizienten-/Defektprimzahl `q`.
`1056/5` mit `(p,q)=(3,5)` und `240/3` mit `(p,q)=(5,3)` sind echte
nichtminimale Positivkontrollen. Sieben weitere K1-Zeilen wirken als
No-Escape-Kontrollen; vier M*-Level sind an ihre Odd-Support-Artefakte
gebunden. Im endlichen Korb überlebt kein externer Fall, aber MC-1 und
MC-5/CR-2b sind nicht uniform bewiesen.

Für den `n`-ten ungeraden Primwert `r_n` sei
`c_n=2^n∏_{i≤n}r_i`. Die beiden primitiven Arme
`(1,c_n−1,c_n)` und `(c_n/2−1,c_n/2+1,c_n)` besitzen denselben wachsenden
erzwungenen Träger und `v₂(c_n)=n`. Damit ist eine unendliche R3′-
Stressfamilie bewiesen; das Sage-Präfix `2≤n≤12` umfasst 22 verifizierte
Frey-Zeilen. Es handelt sich nicht um eine abc-Gegenfamilie.

**Details:**
`_proof-notes/MG_abc_tomograph_VODD_R2_2026-07-12.md` und
`_proof-notes/MG_abc_tomograph_R3prime_family_2026-07-12.md`.

## [2026-07-12] Perioden, gemeinsame Hecke-Kopplung und DAG v3

**Status:** Daten- und Abhängigkeitsbuchhaltung geschlossen; positive
Periodenroute und sechs uniforme Hecke-Gates offen.

Auf exakt denselben 22 R3′-Frey-Zeilen stimmen die Sage-Periodengitter und
die unabhängige AGM-Formel bis etwa `1.31·10^−54` relativ überein. Die
absolute reelle Néron-Periode fällt auf beiden Armen streng. Dagegen zeigen
`Ω√rad(abc)` und `Ω√N_E` im Präfix keinen Kollaps. Diese Familie ist daher
eine Negativkontrolle für `I-PERIOD-R3′`, kein positiver Periodenkanal und
kein asymptotischer Satz.

P7, CFR-3.4 und IKM-3.5 sind im gemeinsamen Knoten
`HC-P7-CFR34-IKM35` zusammengeführt. Die drei Rollen bilden eine
Konjunktion und zählen exakt einmal. Der aktualisierte DAG v3 hat 22 Knoten,
54 Kanten und neun Views; er markiert zusätzlich das gemeinsame K1-Ledger
von V-ODD/V-EXT und dieselbe R3′-Familie hinter
V-ODD/V-PERIOD/V-SZPIRO. AT-1 ist geschlossen, AT-2 bleibt teilweise und
AT-3 bis AT-5 bleiben offen.

**Details:**
`_proof-notes/MG_abc_tomograph_R3prime_periods_2026-07-12.md`,
`_proof-notes/MG_abc_tomograph_shared_Hecke_coupling_2026-07-12.md` und
`_proof-notes/MG_abc_tomograph_AT1_DAG_v3_refresh_2026-07-12.md`.

## [2026-07-12] I-PERIOD-R3′ — endliche positive Viererkette geschlossen

**Status:** Endliche R2-Positivkontrolle geschlossen; Holdout-Replikation
und explizite unendliche positive Familie offen.

Ein vor dem ersten Lauf eingefrorenes AGM-Vorsieb auf 6.394 Korpuszeilen
findet im Discovery-Split eine starke Kette mit verschachtelten Trägern

```text
{2,3,7} ⊂ {2,3,5,7} ⊂ {2,3,5,7,13} ⊂ {2,3,5,7,13,17}.
```

Die Tripel sind `(1,63,64)`, `(32,343,375)`,
`(2401,4160,6561)` und `(303264,390625,693889)`. Nach globaler
Minimalisierung beider `a/b`-Orientierungen fällt
`max(Ω_a,Ω_b)√rad(abc)` exakt
`22,523→9,615→9,055→3,955`; die End-/Startrate ist `0,17558`.
Sage-Gitter und AGM stimmen bis etwa `1,31·10^−54` relativ überein.

Eine andere modellselektierte Kette stirbt durch die Zweierskalierung des
Minimalmodells; das exakte Kill-Gate ist daher wirksam. Im supportweisen
Holdout existiert unter denselben Grenzen keine moderate Kette. Der neue
Kontrollknoten hat Zählgewicht null und bleibt von der unendlichen
Negativkontrollfamilie getrennt. DAG v4 und Registry v33 sind grün.

**Detail:**
`_proof-notes/MG_abc_tomograph_R3prime_positive_period_generator_2026-07-12.md`.

## [2026-07-12] I-PERIOD-R3′ P2 — externe Endpunkterweiterung

**Status:** `P2_EXTENSION_EXACT`; externe endliche R2-Erweiterung positiv,
vorselektierte Replikationskette negativ.

Der hashgebundene Snapshot von Bart de Smits 160 ungeschlagenen abc-Tripeln
liefert zehn vollständig faktorisierte Zeilen im präregistrierten
40-Stellen-Fenster; alle bestehen Identität, Primitivität und
Qualitätsabgleich, acht haben Trägergröße mindestens sieben. Keine der zehn
Zeilen überschneidet sich exakt mit dem P1-Starcore-Korpus.

Unter unveränderten P1-Schwellen selektiert das AGM-Vorsieb die starke Folge
der Quellenränge `1→2→3→4→6→10→11`. Sage verwirft sie ohne
Neuoptimierung: Der erste exakte Quotient ist `1,211559…`, weil die robuste
Orientierung von Rang 2 durch `|u|=2` von Modellwert `1,040029…` auf
`2,080058…` springt. Der AGM-/Periodengitterfehler bleibt kleiner als
`1,31·10^−54`; der Bruch ist daher arithmetisch, nicht numerisch.

Die präregistrierten Einzel-Erweiterungen der P1-Endpunktstütze
`{2,3,5,7,13,17}` überleben dagegen exakt. Quellenrang 6 hat Trägergröße 13
und Verhältnis `0,000548703`, Rang 11 Trägergröße 15 und Verhältnis
`0,0000178150` zum alten exakten Endpunkt. Das ist keine replizierte Kette
und keine unendliche Familie. DAG v5 und Registry v34 führen P2 als
quellenseitig unabhängigen, nicht vollständig verblindeten Nullgewicht-Knoten.

**Detail:**
`_proof-notes/MG_abc_tomograph_R3prime_external_period_P2_2026-07-12.md`.

## [2026-07-12] AT-2R/V-EXT — reale Operatorrealisierung 9/9 geschlossen

**Status:** Endliche V-EXT-Realisierung geschlossen; AT-2R insgesamt nicht
geschlossen.

Der ältere Plan eines positiven direkten Abstiegs nach `M/R_HCT` wurde gemäß
dem No-Go korrigiert: `E_ext(M)=Soc_m(M)∩mM` liegt definitionsgemäß in
`R_HCT=mM` und verschwindet im Quotienten. Stattdessen wurden alle neun echten
lokalisierten Hecke-Operatorpakete auf der ambienten und
assoziiert-graduierten Ebene ausgewertet.

In jedem Fall gilt `dim E_ext=1`; damit erkennt V-EXT die nicht-split
Verklebung 9/9. Die Profile sind achtmal `(1,1)` und einmal `(1,1,1)`. Im
direkten Quotienten `M/mM` überlebt 9/9 keine Extension. Diese Null ist jetzt
eine reale Negativkontrolle und kein synthetischer Smoke mehr. Sieben Fälle
sind inzwischen an theoremische Source-Brücken gebunden: sechs über Wiles und
einer über Diamonds nichtminimale Erweiterung. Portabler Verifier und fünf
Fehlmutationen sind grün.

**Detail:**
`_proof-notes/MG_AT2R_VEXT_real_operator_realization_2026-07-12.md`.

**Artefakte:**

- `_results/abc_shadow_tomograph_at2r_vext_realization_2026-07-12.json`
- `_results/abc_shadow_tomograph_at2r_vext_verify_2026-07-12.json`
- `_results/abc_shadow_tomograph_registry_v21_2026-07-12.json`

## [2026-07-12] EXT-GR5R-K1S1 — Wiles-Brücke 590/5 geschlossen

**Status:** Bewiesen für das einzelne Paar `(N,ℓ)=(590,5)`; nicht uniform.

Für die Kurve `E=[1,−1,0,−79,285]` ergibt das Serre/Tate-Kriterium aus
`Δ_min=2⁴·5²·59²` den prime-to-5-Leiter `N(ρ̄)=118`. Bei `2` und `59`
liegt Wiles-Typ `(A)` vor; bei `5` ist die Residualdarstellung strikt,
split-multiplikativ und ausgezeichnet-ordentlich. Wiles’ Level-Formel gibt
`M=118·5=590`.

Das globale Bild ist `GL₂(F₅)`. Nach Einschränkung auf `Q(√5)` enthält es
`SL₂(F₅)` und bleibt absolut irreduzibel. Zusammen mit der Modularität der
semistabilen Kurve sind damit die Hypothesen von Wiles’ Theorem 3.3 erfüllt:

```text
R_D ≅ T_D.
```

Ein separater Sage-Audit zeigt mittels primitiver Smith-Einbettung, dass der
bereits exportierte dreidimensionale Primärraum vollständig cuspidal ist. Über den trivialen Diamantcharakter-Faktor
und den mod-5-Aktionsquotienten entsteht die Kette

```text
R_D → T_D → T_0(590)_m → T_eff ≅ F_5[t]/(t³).
```

Die Abbildung ist surjektiv, weil
`tr_D(Frob₃)−a₃ ↦ T₃−a₃` und dieses Target-Element das maximale Ideal
erzeugt. Der portable Verifier und fünf präregistrierte Fehlmutationen sind
grün.

**Detail:**
`_proof-notes/MG_EXTGR5RK1S1_wiles_bridge_n590_l5_2026-07-12.md`.

**Artefakte:**

- `_results/ext_gr5rk1s1_cuspidal_target_audit_2026-07-12.json`
- `_results/ext_gr5rk1s1_wiles_bridge_n590_l5_2026-07-12.json`
- `_results/ext_gr5rk1s1_wiles_bridge_verify_2026-07-12.json`
- `_results/abc_shadow_tomograph_registry_v19_2026-07-12.json`

## [2026-07-12] EXT-GR5R-K1S2 — Wiles-Flat-Brücke 590/3 geschlossen

**Status:** Bewiesen für das einzelne Paar `(N,ℓ)=(590,3)`; nicht uniform.

Dieselbe Kurve hat bei `3` gute supersinguläre Reduktion mit `a₃=0`.
Bei `2,5,59` ist sie multiplikativ und die Diskriminantenbewertungen
`4,2,2` sind sämtlich ungleich null modulo `3`. Daher liegt bei `3` Wiles’
flat-Fall und an allen schlechten Primzahlen Typ `(A)` vor. Der residuale
prime-to-3-Leiter ist `590`, `τ=0`, und Wiles’ Level bleibt exakt `590`.

Das globale Bild ist `GL₂(F₃)`; auf `Q(√−3)=Q(ζ₃)` ist das Bild
`SL₂(F₃)` und absolut irreduzibel. Wiles’ Theorem 3.3 liefert

```text
R_D ≅ T_D = T_0(590)_m.
```

Der cuspidale Sage-Audit ergibt einen zweidimensionalen Primärraum mit
`I²=0` und `T_eff≅F₃[t]/(t²)`. Für die Galois-Hecke-Abbildung wird nicht der
Operator am Residualprim `3`, sondern der gute Frobenius `7` benutzt:

```text
tr_D(Frob₇)−4 ↦ T₇−4 = [[2,2],[1,1]] mod 3.
```

Dieser nichtnullige quadrat-nullige Operator erzeugt das eindimensionale
maximale Ideal. Portabler Verifier und fünf Fehlmutationen sind grün.

Der zunächst offene Fall `494/17` ist im nachfolgenden K1S4-Audit durch die
präzise Bindung der ausgezeichnet-ordentlichen Selmer-Komponente geschlossen.

**Detail:**
`_proof-notes/MG_EXTGR5RK1S2_wiles_flat_bridge_n590_l3_2026-07-12.md`.

**Artefakte:**

- `_results/ext_gr5rk1s2_n590_l3_source_identity_2026-07-12.json`
- `_results/ext_gr5rk1s2_n590_l3_source_identity_verify_2026-07-12.json`
- `_results/ext_gr5rk1s2_cuspidal_target_audit_N590_l3_2026-07-12.json`
- `_results/ext_gr5rk1s2_wiles_flat_bridge_n590_l3_2026-07-12.json`
- `_results/ext_gr5rk1s2_wiles_flat_bridge_verify_2026-07-12.json`
- `_results/abc_shadow_tomograph_registry_v20_2026-07-12.json`

## [2026-07-12] K1S3 1961/3 und K1U/K2-Schema

**K1S3:** Für `E=[1,−1,0,−46,87]` liegt bei `3` der Wiles-flat Fall und bei
`37,53` Typ `(A)` vor. `N(ρ̄)=M=1961`, das Residualbild ist `GL₂(F₃)`, und
Wiles’ Theorem 3.3 gibt `R_D≅T_D=T₀(1961)_m`. Der cuspidale Quotient ist
`F₃[t]/t²`; `tr_D(Frob₂)−1` bildet auf den Generator `T₂−1` ab. Voll- und
Cuspidalmatrix sind durch `P=[[1,0],[1,1]]` explizit konjugiert. 65
Frobeniuszeilen, Cuspidalaudit, Verifier und fünf Mutationen sind grün.

**K1U:** Drei Fälle wurden in `flat_A` und `ordinary_A` zerlegt. Flat ist mit
`590/3` und `1961/3` über zwei Level repliziert; Ordinary besitzt erst
`590/5`. Daher ist nur das endliche Schema, nicht die uniforme Familie,
geschlossen.

**K2:** Targettiefe `d` und Quellordnung `D` sind getrennt. Bewiesen ist
`d≤D`; offen ist eine uniforme obere Schranke für einen noch exakt zu
fixierenden trace-erzeugten artinschen Quellquotienten. Die bekannten
Tangentendimensions-, CI-, Cayley–Hamilton- und finite-Jet-Scheinargumente
sind ausdrücklich ausgeschlossen.

**Details:**

- `_proof-notes/MG_EXTGR5RK1S3_wiles_flat_bridge_n1961_l3_2026-07-12.md`
- `_proof-notes/MG_EXTGR5RK1U_family_schema_K2_work_object_2026-07-12.md`
- `_results/abc_shadow_tomograph_registry_v23_2026-07-12.json`

## [2026-07-12] K1S4, K1U, K2 und AT-2R/R3

**K1S4 — geschlossen für `(N,ℓ)=(494,17)`:** Für
`E=[1,−1,0,−16,12]` gilt `Δ_min=2²·13²·19²`, bei `17` gute ordentliche
Reduktion mit `a₁₇=2`, und das Residualbild ist `GL₂(F₁₇)`. An `2,13,19`
liegt Wiles-Typ `(A)` vor. Der ausgezeichnet-ordentliche Selmer-Funktor `Se`
hat die eindeutige Unit-Root-Verzweigung `α≡2 mod 17`; die beiden
Trägheitscharaktere sind verschieden. Mit `N(ρ̄)=M=494` und absolut
irreduzibler Einschränkung auf `Q(√17)` liefert Wiles’ Theorem 3.3
`R_D≅T_D`. Im cuspidalen Primärraum gilt
`T_eff≅F₁₇[t]/t²`; `T₃−a₃` erzeugt das maximale Ideal, und
`T₁₇−a₁₇` ist derselbe Operator. Damit bindet der Hecke-Operator bei `17`
die ordinary-Komponente explizit.

**K1U — stratifiziertes Map-Schema geschlossen:** Für jeden der fünf zertifizierten
Deformationsdatensätze `D` existiert die natürliche Kette

```text
R_D^tr → T_D → T_eff,       tr_D(Frob_q) ↦ T_q.
```

Sie ist funktoriell für Morphismen, die Residualdaten, Determinante und die
lokale Komponente innerhalb eines der Strata `fl`, `Se` oder `str` erhalten.
Es wird keine falsche Identifikation verschiedener Strata behauptet. Eine
uniforme Frey-Basisänderung, die alle Niveaus und lokalen Strata kontrolliert,
bleibt offen.

**K2 — Definition geschlossen, Schranke offen:** Basisfrei wird

```text
R_D^tr = Abschluss von O[tr_D(Frob_q) : q∉Σ] in R_D,
A_D^tr = R_D^tr/ℓR_D^tr,   n_D = ker(A_D^tr→k),
D_tr(D) = min{n : n_D^n=0}
```

gesetzt. Die Definition verwendet alle unverzweigten Frobeniusspuren; eine
endliche Primliste dient nur als Erzeugungszertifikat. Surjektive,
spurverträgliche Morphismen können die Nilpotenzordnung nicht erhöhen, und
für den zertifizierten Targetquotienten gilt `d(E,ℓ)≤D_tr(D)`. Offen bleibt
eine familienuniforme obere Schranke für `D_tr(D)`.

**AT-2R/R3 — feste Daten ausgeschlossen:** Bei festem endlichem Primträger
würde eine primitive Folge `a+b=c` eine unendliche Menge von Lösungen der
S-Unit-Gleichung `x+y=1` erzeugen; das widerspricht ihrer Endlichkeit. Bei
festem schlechten Reduktionssatz gäbe die zugehörige Frey-Familie unendlich
viele elliptische Kurven mit guter Reduktion außerhalb einer festen Menge;
dies widerspricht der Shafarevich-Faltings-Endlichkeit. Die korrekten offenen
R3-Ziele sind daher wachsende Primträger für Exponententiefe und wachsende
Leiterträger mit gematchten diskreten Ansichten für Periodenkollaps.

**Details:**

- `_proof-notes/MG_EXTGR5RK1S4_wiles_selmer_bridge_n494_l17_2026-07-12.md`
- `_proof-notes/MG_EXTGR5RK1U_stratified_map_K2_trace_source_2026-07-12.md`
- `_proof-notes/MG_AT2R_R3_finiteness_reclassification_2026-07-12.md`
- `_results/abc_shadow_tomograph_registry_v24_2026-07-12.json`
- `_results/abc_shadow_tomograph_registry_v24_verify_2026-07-12.json`

## [2026-07-12] K1S5 — Wiles-Selmer-Brücke 1961/19 geschlossen

Für dieselbe semistabile Kurve wie bei `1961/3` gilt bei `19` gute
ordentliche Reduktion mit `a₁₉=−4`. Das Residualbild ist `GL₂(F₁₉)`;
an `37,53` liegt Typ `(A)` vor. Die Unit-Root-Verzweigung
`α≡15 mod 19` ist eindeutig und ausgezeichnet. Mit
`N(ρ̄)=M=1961`, `Γ_H=Γ₀(1961)` und absolut irreduzibler Einschränkung auf
`Q(√−19)` liefert Wiles’ Theorem 3.3 erneut `R_D≅T_D` für den
Selmer-ordinary-Funktor `Se`.

Der volle Plusraum hat Dimension `172`, der Cuspidalraum `169`; die
Cuspidaleinbettung ist primitiv und 19-saturiert. Auf dem zweidimensionalen
cuspidalen Primärraum gilt `T_eff≅F₁₉[t]/t²` und

```text
T₁₉−a₁₉ = 11·(T₂−a₂).
```

Der ordinary-Operator spannt damit dieselbe Generatorlinie wie der gute
Frobenius bei `2`. Der gemeinsame Basiswechsel `P=[[1,0],[6,18]]`
intertwint beide Operatoren zwischen vollem und cuspidalem Primärraum.
Source-, Cuspidal- und Brückenprüfung sind grün; fünf Fehlmutationen werden
verworfen.

K1 steht nun bei `5/9`. Neben `fl` ist jetzt auch `Se` levelübergreifend
repliziert (`494/17`, `1961/19`). Die uniforme Frey-Basisänderung bleibt
offen.

**Details:**

- `_proof-notes/MG_EXTGR5RK1S5_wiles_selmer_bridge_n1961_l19_2026-07-12.md`
- `_results/abc_shadow_tomograph_registry_v25_2026-07-12.json`
- `_results/abc_shadow_tomograph_registry_v25_verify_2026-07-12.json`

## [2026-07-12] K1S6 — Wiles-Selmer-Brücke 645/11 geschlossen

Für `E=[1,1,0,−43,88]` gilt `N_E=645` und
`Δ_min=3²·5²·43²`. Bei `11` liegt gute ausgezeichnet-ordentliche Reduktion
mit `a₁₁=4` und eindeutiger Unit Root `α≡4 mod 11` vor. Das Residualbild ist
`GL₂(F₁₁)`; die drei schlechten Stellen `3,5,43` sind vom Typ `(A)`. Mit
`N(ρ̄)=M=645`, `Γ_H=Γ₀(645)` und absolut irreduzibler Einschränkung auf
`Q(√−11)` liefert Wiles’ Theorem 3.3 `R_D≅T_D` für `Se`.

Der volle Plusraum hat Dimension `92`, der Cuspidalraum `85`; die
Cuspidaleinbettung ist primitiv und 11-saturiert. Auf dem zweidimensionalen
cuspidalen Primärraum gilt

```text
T_eff≅F₁₁[t]/t²,       T₁₁−a₁₁=4·(T₂−a₂).
```

Der Basiswechsel `P=[[0,1],[5,0]]` intertwint zugleich die Operatoren bei
`2` und `11`. Source-, Cuspidal- und Brückenprüfung sowie fünf
Fehlmutationen sind grün.

K1 steht nun bei `6/9`. Das `Se`-Stratum ist auf drei Leveln repliziert:
`494`, `645`, `1961`. Die uniforme Frey-Basisänderung bleibt offen.

**Details:**

- `_proof-notes/MG_EXTGR5RK1S6_wiles_selmer_bridge_n645_l11_2026-07-12.md`
- `_results/abc_shadow_tomograph_registry_v26_2026-07-12.json`
- `_results/abc_shadow_tomograph_registry_v26_verify_2026-07-12.json`

## [2026-07-12] K1S7 — Diamond-nichtminimale Brücke 1056/5 geschlossen

Für `E=[0,1,0,−19602,1049760]=1056d1` liegt bei `5` gute
ausgezeichnet-ordentliche Reduktion mit `a₅=2` vor. Das Residualbild ist
`GL₂(F₅)`. Bei `2` liefert die rationale 2-Torsionsnormalform nach einem
`−1`-Twist Wiles-Typ `(C)`; bei `11` liegt Typ `(A)` vor.

Die Stelle `3` ist der entscheidende Sonderfall: `E` hat dort splittend
multiplikativen Typ `I₁₀`, aber `5|v₃(Δ_min)`. Daher ist `E[5]` residual
unverzweigt, während der 5-adische Lift Steinberg ist. Der Fall wird nicht
als Wiles-Typ `(A)/(B)/(C)` ausgegeben, sondern über Diamonds
nichtminimales `Σ`-Deformationsproblem mit `St₃⁺`-Targetquotient behandelt.
Der residuale Leiter ist `352`, das Targetlevel `1056=3·352`.

Der volle Plusraum hat Dimension `200`, der primitive 5-saturierte
Cuspidalraum Dimension `177`. Auf dem zweidimensionalen Primärraum gilt

```text
T_eff≅F₅[t]/t²,
T₁₇−a₁₇=U₃−a₃,
T₅−a₅=3(T₁₇−a₁₇).
```

Der gute Frobenius `17` erzeugt somit das Target; `P=[[1,2],[0,2]]`
intertwint die Voll- und Cuspidalmatrizen bei `3,5,17`. Alle Source-,
Cuspidal-, Brücken-, K1U- und Registry-Prüfungen sowie sechs
Fehlmutationen sind grün. K1 steht bei `7/9`, der Tomograph bei v27.

**Details:**

- `_proof-notes/MG_EXTGR5RK1S7_diamond_nonminimal_bridge_n1056_l5_2026-07-12.md`
- `_results/abc_shadow_tomograph_registry_v27_2026-07-12.json`
- `_results/abc_shadow_tomograph_registry_v27_verify_2026-07-12.json`

## [2026-07-12] Nächste Gates

1. **I-PERIOD-R3′ P3:** Den orientierungsabhängigen 2-adischen
   Minimalisierungsfaktor `u` lokal klassifizieren und eine frische,
   ungesehene Domäne mit `max(|u_a|M_a,|u_b|M_b)` präregistrieren. P2 darf
   nicht nachträglich neu optimiert werden.
2. **V-ODD-R2+:** Aus den beiden Carrier-Positivkontrollen ein lokales
   Carrierlemma formulieren und an neuen `(p,q)`-Paaren falsifizieren.
3. **K1U uniformisieren:** Eine echte Frey-Basisänderung innerhalb eines
   replizierten Stratums konstruieren; keine unzulässige
   `fl`/`Se`/`str`/`ps-red`-Identifikation.
4. **K2 beschränken:** Eine arithmetische, familienuniforme obere Schranke
   für `D_tr(D)` beweisen oder durch eine wachsende Frey-Familie falsifizieren.
5. **Hecke-Kopplung:** P7-B2 oder CFR-3.4-odd-Hebung als nächsten kleinen,
   entscheidbaren Teil der sechs gemeinsamen Gates bearbeiten.

## Weiter geltende Negativgrenzen

- Feste endliche Jetfenster beschränken die Loewy-Tiefe nicht.
- Zweidimensionalität, feste Determinante und absolute residuale
  Irreduzibilität beschränken die Spur-Nilpotenz nicht.
- Tangentendimension eins plus eine CI-Relation erlaubt beliebige Länge.
- `R_D↠T_d` überträgt nur `d≤D`; es liefert keine uniforme Schranke für `D`.

Die vollständigen Herleitungen und älteren Routenstände stehen im direkten
Vorläufer `ABC_EXPEDITION_PROOFNOTE_02_THETA_TAMAGAWA_PART2.md` und dessen dort genanntem Vorläufer
`ABC_EXPEDITION_PROOFNOTE_01_THETA_TAMAGAWA_PART1.md`.

**Aktive Fortsetzung:** `ABC_EXPEDITION_PROOFNOTE_04_TOMOGRAPH_FREY_UNIFORMITY.md` (P3‑U2 und Tomograph ab v35).
