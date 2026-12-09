# BEWEISNOTIZ (Teil 5) — UGC-Holdouts und Frey-Uniformität

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Companion Atlas Concept DOI: `10.5281/zenodo.21916900` (v2.1 Record `24978074`)
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **Abgeschlossene Vorgängerfassung.** Aktive Fortsetzung ab Tomograph v49:
> `ABC_EXPEDITION_PROOFNOTE_06_PNEW_AGGREGATE_HCT_LOSS_GATE.md`.
>
> **Frische aktive Fassung gemäß Längenregel.** Direkter Vorläufer und
> Historie:
> `ABC_EXPEDITION_PROOFNOTE_04_TOMOGRAPH_FREY_UNIFORMITY.md`.
> Teil 4 enthält die vollständigen Ableitungen bis einschließlich
> `UGC-SEARCH1`. Einzelrechnungen bleiben in `_proof-notes/`; diese Datei
> führt ab jetzt nur Wasserlinie, neue Kernergebnisse und nächste Gates.

## Aktuelle Wasserlinie — Tomograph v49

- Kein `abc`-Beweis und kein Upload-Claim.
- Der Tomograph bleibt topologisch auf DAG v8 mit 27 Knoten, 73 Kanten,
  neun Views und 35 gebundenen DAG-Eingaben. Registry v49 bindet die
  theorem-level UGC‑MD1‑A-Brücke, den endlichen Optimalitätstransfer, den
  verlustfreien `MD1‑NR`-Provenienzrouter und die korrigierte
  Manin-Semistabilitätsgrenze, die exakte klassische
  MD1‑Gesamtlängenidentität sowie die basisfreie Alt/Neu-Projektion und
  deren Subtraktions-Kill. Neu geschlossen ist die scharfe
  PNEW-Zweigdichotomie; es entsteht keine zusätzliche Evidenzeinheit.
- Für jeden augmentationskompatiblen Aggregate-HCT-Quotienten gilt jetzt
  exakt `L_new=L_HCT+delta_loss`. Eine Hypersurface-/Gorenstein-Familie mit
  festem regulärem Ziel hat `L_HCT=0`, aber beliebigen Verlust. Damit sind
  TR1/TR3 und reine Gorenstein-/CM-/IKM-Shortcuts als Größenrücktransport
  ausgeschlossen; aktiv ist die unabhängige `J_E/Fitt_0(Q_E)`-Verlustbrücke.
- Der externe PNEW-Zensus enthält 28 Paare auf 25 Frey-Kurven. Kraus'
  exaktes Leiterlemma für additive Reduktion und Restprimzahl `q>=5`
  schließt den gesamten 2-lokalen Pending-Ast. Aktueller Endstand: 17
  saubere PNEW-Anker, elf multiplikative Altlevel-Carrier, null offene
  2-lokale Fälle. Alle 17 sauberen Anker haben aggregiert `L_new=1`; beide
  Fälle mit `L_total>1` tragen weiterhin Carrier. Eine davon disjunkte,
  outcome-blind eingefrorene v2-Familie von 64 Kurven enthält jetzt zwei
  saubere externe `q=5`-Zeugen mit aggregiert `L_new=2`. Beide Befunde sind
  isogenieklassenfest; sie liegen auf verschiedenen Stützen und liefern
  weder Replikations- noch Uniformitätsgewicht. Ihre zwölf eingefrorenen
  Hecke-Spuren modulo 5 unterscheiden sich an zehn Primzahlen; ein
  gemeinsames residuales Eigensystem ist damit ausgeschlossen. Das
  Zweig-Sandwich zeigt für `L_new=2`: entweder ein Zweig trägt Tiefe zwei
  oder mindestens zwei Zweige tragen positive Tiefe. Beide Fälle sind
  abstrakt scharf realisierbar; individuelle Allokation bleibt offen.
- K1 ist im endlichen Korpus Source/Target `9/9` geschlossen. K1U bindet
  Einjet-/Spurlinie und vollständigen theorem-matched Quell-Kotangentenraum
  in drei bekannten `Se_A`-Fasern; eine uniforme ungesehene Frey-Familie
  bleibt offen.
- K2 ist basisfrei und funktoriell definiert. Die echte
  dihedrisch-antizyklotomische `G_Q`-Spurleiter widerlegt jede generische
  Schranke für `D_tr`, aber keine Gewicht-zwei-/Wiles-lokale
  Frey-spezifische Schranke.
- V‑ODD‑R2, der vollständige `q^n`-Tate-Turm und die ungerade residuale
  Supportformel schließen die lokalen Frey-Äste. Offen bleibt die globale
  HCT-/FAQS-Größenbrücke.
- HC0F-F0 besitzt vollständige endliche Anker für alle fünf Zellen. F1‑T
  und F2‑T sind nach OLDNIL-Deflation endlich `4/4` geschlossen. Der rohe
  lokale F2‑R-Längenpfad hat positiven Rang; der strikte lokale Ring bei
  `590/5` ist glatt und sein höherer Defekt null. Weder Befund liefert eine
  uniforme globale Kongruenzschranke.
- `HC0F-UGC/590-template` beweist bedingt auf einen vollständigen
  Zweizweig-Pullback über den Restkörper `eta=(varpi)` und
  `length Psi=1`. Der Tiefenfalsifikator `A_n` verwirft alle `n>1`.
- `UGC-SEARCH1` ist geschlossen: Der präregistrierte Holdout `33/11` hat
  nur einen integral isolierten Frey-Zweig, also `T_m^int=Z_11`, `Psi=0`
  und Gluing-Tiefe null. Dies ist `UGC-SINGLE`, keine positive Replikation
  und keine Falsifikation des bedingten Pullback-Lemmas.
- SEARCH2–4 ergeben auf 50 outcome-blind geordneten `(N,q)`-Fällen und 720
  rationalen Faktoren 50/50 Single-Branch. Sechzehn q-denominatorische
  Faktorbasisfälle sind durch vollständige Charakterpolynome ausgeschlossen.
  Dieser endliche Befund hat Häufigkeits-/Uniformitätsgewicht null. Das
  danach geschlossene Gate `UGC-EXC1` ist ein konditionaler
  Modulargradteilbarkeits-Holdout.

## [2026-07-13] UGC-SEARCH1 — kanonischer Registereintrag

Vor Einsicht in Integralordnung, Primärdimension, `eta`, `Psi` oder
Gluing-Tiefe wählte die eingefrorene Suchregel aus zehn Kandidaten

```text
(a,b,c)=(11,16,27), N=33, q=11, E=33a1.
```

Der Präregistrierungs-Hash ist

```text
1273e46737b6b36d95f5098c96c95be7dd30f11d87c7f88693d3540fa4411172.
```

Im vollständigen cuspidalen Raum gilt:

```text
neuer Frey-Faktor:  dimension 1, T_2=1,
alter Faktor:       dimension 2, T_2=-2,
1-(-2)=3 in Z_11^×.
```

Das 11-adisch integrale Idempotent `e=(T_2+2)/3` hat Rang eins und spaltet
den Frey-Zweig ab. Daher

```text
T_m^int=Z_11,
I=0, Ann(I)=Z_11,
eta=Z_11, Psi=0,
Fitt_0(Psi)=Z_11,
Gluing-Tiefe=0.
```

U1/U2 lösen den vorab zugelassenen Nicht-Zweizweig-Reroute aus; U3–U10
schließen Sturm-Adresse, Rang‑1-Ordnung, Augmentation, `U_3/U_11`, PNEW,
strikte Wiles-Quelle und portablen Export. Die abhängigen Ansichten zählen
gemeinsam als eine Evidenzeinheit.

**Verifikation:** Sage 17/17; portabel 38/38 plus 23 Mutationen; Registry
v38 plus zwölf Mutationen, jeweils grün.

**Details:**
`_proof-notes/MG_HC0F_UGC_SEARCH1_N33_Q11_single_branch_reroute_2026-07-13.md`,
`_results/abc_hc0f_ugc_search1_n33_q11_evaluation_2026-07-13.json`,
`_results/abc_hc0f_ugc_search1_n33_q11_verify_2026-07-13.json` und
`_results/abc_shadow_tomograph_registry_v38_verify_2026-07-13.json`.

## [2026-07-13] UGC-Support-Seltenheit — 50er-Präfix

SEARCH2 prüfte die neun restlichen SEARCH1-Kandidaten vollständig und fand
9/9 Single-Branch. SEARCH3 erweiterte die selection-only Domäne auf
`a,b≤64`, `N≤12000`, cuspidale Dimension höchstens 120 und fror 40 neue
Kandidaten ein. Beim fünften Fall `205/5` erzwang B4 wegen einer
5-denominatorischen Sage-Faktorbasis den Ambiguitätsstopp.

SAT205 fror danach alle 42 Charakterpolynomzeilen ein. Für den
problematischen dreidimensionalen Faktor gilt bereits
`P_2(a_2)=3 mod 5`; 39/42 Zeilen schließen ihn aus. SEARCH4 setzte die
verbleibenden 35 Kandidaten mit diesem basisinvarianten Fallback fort. Alle
35 sind single-branch; 15 weitere nichtintegrale Faktorbasisblöcke wurden
vollständig ausgeschlossen.

Gesamt:

```text
50 verschiedene (N,q)-Fälle,
720 rationale Faktoren,
16 Charakterpolynom-Fallbacks,
50 Single-Branch, 0 Mehrzweig.
```

Der Präfix ist endlich, lexikographisch und niedrigdimensional geprägt. Er
beweist weder Begleitzweigfrequenz noch uniforme Zweigfreiheit; `590/5`
bleibt der zertifizierte Mehrzweig-Gegenanker. Registry v39 zählt die Studie
gemeinsam als eine Evidenzeinheit mit Häufigkeits-/Uniformitätsgewicht null.

**Details:**
`_proof-notes/MG_HC0F_UGC_SUPPORT_SCARCITY_50_single_branch_2026-07-13.md`
und `_results/abc_shadow_tomograph_registry_v39_verify_2026-07-13.json`.

## [2026-07-13] UGC‑EXC1 — Grad‑5-Tiefe‑1-Replikation

Vor jeder neuen Modulargradinspektion wurden Domäne, Ausschlüsse,
Kandidatenordnung und das alleinige Auswahlprädikat `q|deg(phi_E)`
eingefroren. Von 75 neuen Paaren war erst Position 61 positiv:
`(N,q)=(1605,5)`, Tripel `(27,80,107)`, Kurve `1605b2`.

Nach unabhängig verifiziertem Kandidaten-Freeze ergab der vollständige
D1–D9-Supporttest 25 rationale Faktoren und genau zwei Überlebenszweige:
den eindimensionalen Frey-Faktor 3 und einen neuen Grad‑5-Faktor 10. Erst
nach einem zweiten Freeze wurden U1–U10 geöffnet. Alle 432 Heckezeilen
liegen im Restklassen-Pullback; `T_1,T_2,T_4,T_7,T_8,T_11` besitzen dort
Determinante `4 mod 5`. Der globale Gitterindex ist 5, also lokal

`T_m^int=Z_5×_(F_5)O_(K,P)`.

Damit `eta=(5)`, `Psi=Z_5/(5)`, Kongruenzlänge und Gluing-Tiefe eins. Der
Grad‑5-Begleitzweig hat an der ausgewählten Primstelle Restgrad und
Ramifikationsindex eins. Der finite strict/type-(A)-Quellfall ist
theorem-matched. Portabler Abschluss: 24/24 Checks und 16/16 Mutationen.

Der Befund ist eine positive konditionale Mechanismusreplikation, aber kein
Frequenz- oder Uniformitätssatz. Er zählt gemeinsam als eine Evidenzeinheit
mit Gewicht null.

**Details:**
`_proof-notes/MG_HC0F_UGC_EXC1_1605_degree5_depth1_2026-07-13.md` und
`_results/abc_hc0f_ugc_exc1_1605_integral_verify_2026-07-13.json`.

## [2026-07-13] UGC‑MD1 — theorem-level Begleitzweig-Brücke

Agashe–Ribet–Stein Theorem 2.2 gibt für den optimalen elliptischen
Neuformquotienten `m_E | r_E`. Teilt `q` den Modulargrad, so ist die volle
Kongruenzzahl an `m=(q,I_f)` nicht invertierbar. Da die volle kuspidale
Hecke-Algebra in Charakteristik null reduziert ist, kann die Lokalisierung
nicht nur den rationalen Frey-Minimalzweig besitzen; sonst wäre sie über
`pi_f` isomorph zu `Z_(q)` und die Kongruenzzahl lokal eine Einheit. Somit
existiert ein zweiter Charakteristik‑0-Zweig über demselben residualen
Maximalideal.

Für diese Existenzrichtung sind weder Manin-Konstante noch
Multiplizitäts‑1, Gorenstein/CI oder eine integrale Sage-Faktorbasis nötig.
Der zweite Zweig liegt im vollen kuspidalen Raum; N‑Neuheit folgt zusätzlich
unter der expliziten Hypothese, dass `m` nicht im old-Support liegt.

Der neue Optimalitätsaudit prüft alle 61 eingefrorenen EXC1-Zeilen:

```text
61/61 Boolesche Werte am optimalen Quotienten unverändert,
36 Kurvenklassen,
0 q-haltige Isogeniefaktoren,
1605b2 -> 1605b1: 480 -> 240, Faktor 2,
590b2  -> 590b1:  120 ->  60, Faktor 2.
```

Portabler Abschluss: 8/8 Checks und 12/12 Mutationen. Registry v41:
21/21 Checks und 16/16 Mutationen. `UGC‑MD1‑A` ist damit theorem-level
geschlossen und `UGC‑MD1‑O` im Präfix geschlossen. Die damalige offene
`MD1‑N`-Formulierung ist inzwischen durch `MD1‑NR`/`MD1‑N+` präzisiert.

**Details:**
`_proof-notes/MG_HC0F_UGC_MD1_modular_degree_companion_bridge_2026-07-13.md`,
`_results/abc_ugc_md1_optimality_audit_verify_2026-07-13.json` und
`_results/abc_shadow_tomograph_registry_v41_verify_2026-07-13.json`.

## [2026-07-13] UGC‑MD1‑NR — verlustfreier Neu/Alt-Provenienzrouter

Atkin–Lehner-Neuformtheorie weist jedem vorhandenen Charakteristik‑0-Zweig
ein primitives exaktes Level `M|N` zu. `M=N` ist der neue Ast; `M<N` ist der
alte Ast. Im alten Ast teilt der prime-zu-`q` residuale Leiter `M`, sodass
jede abgesenkte Stelle als Leiterdrop an V‑ODD/MC‑5/CR‑2b weitergeht. Für
ungerades multiplikatives `p≠q` liefert das geschlossene Tate-Turmlemma exakt
`q|v_p(Delta_min)` und die maximale Tiefe `v_q(v_p(Delta_min))`; `p=2` und
`p=q` bleiben getrennte lokale Äste.

Damit ist eine uniforme No-old-Aussage für die Datenvollständigkeit des
Tomographen nicht nötig. `MD1‑N+`, die stärkere Existenz eines N‑neuen
Begleiters in jeder Frey-Faser, bleibt offen, ist aber nicht mehr
routingkritisch.

Endliche Anker:

```text
590/5: 20 ambient Faktoren, davon 9 alt;
       Survivor 2 und 6 mit Dimension 1 und 2, beide neu, 0 alt.
1605/5: Survivor 3 und 10 mit Dimension 1 und 5, beide neu.
```

Portabler Abschluss: Audit 9/9; Verifier 14/14 plus 12/12 Mutationen.
Registry v42: 20/20 plus 19/19 Mutationen. Nächstes echtes Größen-Gate ist
`UGC‑MD1‑L`.

Zugleich ist die frühere globale Aussage „primitive Frey-Kurve ⇒ semistabil
⇒ `c_E=1`“ korrigiert: Am Ort `2` kann additive Reduktion auftreten.
Česnavičius gilt im semistabilen Ast; `MD1‑A/NR` benötigen die
Manin-Konstante nicht.

**Details:**
`_proof-notes/MG_HC0F_UGC_MD1_NR_provenance_router_2026-07-13.md`,
`_results/abc_ugc_md1_provenance_routing_verify_2026-07-13.json` und
`_results/abc_shadow_tomograph_registry_v42_verify_2026-07-13.json`.

## [2026-07-13] UGC‑MD1‑LΣ — klassische Gesamtlänge

Für den vollen Hecke-Bildring auf dem gesättigten Gitter integraler
q-Entwicklungen identifiziert die perfekte Paarung
`(T,g)↦a_1(Tg)` den ringseitigen Quotienten

```text
Psi_lambda=T_q/(I+Ann(I))
```

mit dem skalaren Formkongruenzquotienten `Z_q/(r_E)`. ARS Theorem 2.2 gibt
bei `ord_q(N)≤1` zusätzlich `v_q(r_E)=v_q(m_E)`. Daher

```text
length_Zq(Psi_lambda)=v_q(m_E).
```

Im 61er-Präfix gilt durchgehend `ord_q(N)=1`; 60 Zeilen haben Bewertung
null, nur `1605/5` hat Bewertung eins. Die adressierten Anker erfüllen
`v_5(60)=length(Psi_590)=1` und `v_5(240)=length(Psi_1605)=1`.

Dies ist eine Identifikation, keine neue Schranke. Eine obere Schranke für
die Gesamtlänge ist exakt wieder eine obere Schranke für den Modulargrad.
Zudem kann der orthogonale Kongruenzzeuge eine Linearkombination mehrerer
Eigenzweige sein; ARS weist die volle Tiefe keinem einzelnen Zweig zu.

Audit 7/7; Verifier 15/15 plus 14/14 Mutationen; Registry v43 17/17 plus
18/18 Mutationen. Offen bleiben `MD1‑LB` (branchweise Allokation), `MD1‑LH`
(HCT-Quelltransport) und `MD1‑LU` (uniforme primitive-neue Restschranke).

**Details:**
`_proof-notes/MG_HC0F_UGC_MD1_Ltotal_identity_2026-07-13.md`,
`_results/abc_ugc_md1_ltotal_verify_2026-07-13.json` und
`_results/abc_shadow_tomograph_registry_v43_verify_2026-07-13.json`.

## [2026-07-13] CR‑2b‑b / UGC‑MD1‑LB0 — Provenienzprojektion

Die alte Arbeitsphrase „Gesamtlänge minus lokal bezahlte Altleveltiefe“ ist
als Definition des primitiven Neurestes verworfen. Für die durch `MD1‑NR`
nach exaktem Quelllevel partitionierten generischen Faktoren werden
kanonisch die Bildordnungen `T_(f,old)` und `T_(f,new)` gebildet. Mit ihren
Kongruenzidealen gilt

```text
eta_old eta_new ⊆ eta_total ⊆ eta_old∩eta_new,
max(L_old,L_new) ≤ L_total ≤ L_old+L_new.
```

Somit ist `max(0,L_total−L_old)` nur eine untere Schranke für die
aggregierte primitive Neulänge `L_new`. Die abstrakte reduzierte
Ordnungsfamilie

```text
A_n={(x,y,z):x≡y mod pi^n, x≡z mod pi^n}
```

hat `L_total=L_old=L_new=n`, während die naive Subtraktion null ergibt.
Der präregistrierte Präfix `1≤n≤32` ist vollständig grün. An `590/5`,
`1605/5` und Reyssat `240672/3863` gilt jeweils aggregiert
`L_old=0,L_new=1`.

Audit 12/12; Verifier 21/21 plus 18/18 Mutationen; Registry v44 20/20 plus
19/19 Mutationen. `MD1‑LB0` ist geschlossen. Individuelle Neuast-Allokation,
HCT-Transport und eine uniforme obere Schranke für das direkt projizierte
`L_new` bleiben offen.

**Details:**
`_proof-notes/MG_CR2bb_provenance_projection_subtraction_kill_2026-07-13.md`,
`_results/abc_cr2bb_provenance_projection_verify_2026-07-13.json` und
`_results/abc_shadow_tomograph_registry_v44_verify_2026-07-13.json`.

## [2026-07-13] CR‑2b‑b‑PNEW — externer 28-Paare-Zensus

Aus einem unveränderten 60-Zeilen-Frey-Watkins-Korpus wurden ohne
nachträgliche Ausschlüsse alle externen Primteiler `q>=5` der gespeicherten
Modulargrade eingefroren: 25 Kurven und 28 `(E,q)`-Paare. Freeze und
Auswertung sind vollständig grün.

Ein Detailaudit entdeckte vor Freigabe, dass `startswith("I")` auch Kodaira
`II`, `III` und `IV` fälschlich als multiplikativ behandelte. Nach der
Korrektur auf echte `I_n`, `n>=1`, und einer neuen Kill-Mutation lautet die
Endklassifikation:

```text
5  PNEW_FORCED_CLEAN,
11 OLDLEVEL_CARRIER_PRESENT,
12 A1_2LOC_PENDING.
```

Die fünf neuen sauberen Anker sind `6162/11`, `4094/11`, `16382/79`,
`24594/5` und `714/5`; jeweils gilt aggregiert `L_old=0,L_new=L_total=1`.
Die einzigen Zeilen mit höherer Gesamtlänge sind `W15-Q5` mit Länge drei
und `W57-Q7` mit Länge zwei; beide besitzen explizite multiplikative
Carrier und sind daher keine sauberen Neutiefenanker.

Reyssat `240672/3863` bleibt im konservativen Zensus 2-lokal offen. Sein
separates älteres CR‑3c-Zertifikat erhält den 2-Leiter und den v44-Anker;
der neue Zensus zählt ihn nicht doppelt.

Portabler Abschluss: Freeze 13/13 plus 14/14 Mutationen; Zensus 20/20 plus
22/22 Mutationen; Registry v45 22/22 plus 21/21 Mutationen. Der damals
nächste lokale Schritt `PNEW‑2LOC` ist inzwischen in Registry v46
geschlossen; aktiv bleibt die präregistrierte tiefenangereicherte
`PNEW‑DEPTH`-Familie.

**Details:**
`_proof-notes/MG_CR2bb_PNEW_external_census_2026-07-13.md`,
`_results/abc_cr2bb_pnew_external_census_verify_2026-07-13.json` und
`_results/abc_shadow_tomograph_registry_v45_verify_2026-07-13.json`.

## [2026-07-13] PNEW‑2LOC — additiver residualer 2-Leiter geschlossen

Der transparente, nicht-blinde Theoremvertrag friert genau die zwölf
`A1_2LOC_PENDING`-Zeilen aus v45 ein. Kraus, Dissertationes Mathematicae
364 (1997), II.A, Proposition (c)(i), beweist für additive Reduktion in
`l` und Restprimzahl `q>=5` die Gleichheit

```text
n(l,rho_bar_E,q)=f_l(E).
```

Mit `l=2` bleibt daher in allen zwölf Fällen der volle 2-Leiter erhalten.
An allen ungeraden schlechten Stellen gilt bereits der exakte Tate-Carrier;
da die eingefrorenen Zeilen dort Tiefe null haben, folgt der vollständige
residuale Level `M=N`. `MD1-NR`, `MD1-LSigma` und `MD1-LB0` geben somit
PNEW sowie `L_old=0,L_new=L_total=1`.

Der Scan wurde lokal hashgebunden und vollständig OCR-konvertiert. Eine
wichtige Quellenfalle ist dokumentiert: Die OCR liest `q>5`, während das
Originalbild auf Druckseite 28 eindeutig `q>=5` zeigt. Damit sind auch die
vier `q=5`-Zeilen erfasst.

Gesamtklassifikation nach der Anwendung:

```text
17 PNEW_FORCED_CLEAN,
11 OLDLEVEL_CARRIER_PRESENT,
 0 A1_2LOC_PENDING.
```

Freeze 16/16 plus 16/16 Mutationen; 2LOC-Verifier 21/21 plus 21/21
Mutationen; Registry v46 24/24 plus 22/22 Mutationen. `W15-Q3863`
überlappt den älteren CR3c-Anker und wird nicht als neue unabhängige
Evidenzeinheit gezählt. Da alle 17 sauberen Längen eins sind, verschiebt
sich das aktive Gate vollständig zu `PNEW-DEPTH`.

**Details:**
`_proof-notes/MG_CR2bb_PNEW_2local_residual_conductor_2026-07-13.md`,
`_results/abc_cr2bb_pnew_2loc_verify_2026-07-13.json` und
`_results/abc_shadow_tomograph_registry_v46_verify_2026-07-13.json`.

## [2026-07-13] PNEW‑DEPTH v2 — zwei endliche Tiefe-zwei-Zeugen

Die outcome-informierte Discovery auf 981 Watkins-Zeilen wählte den
input-only Score `green_var_logp`; sie besitzt selbst Evidenzgewicht null.
Die erste Freeze-Fassung ist rückwirkend ungültig, weil 13/48 Tripel bereits
in der Discovery geöffnet waren. Ihre scheinbaren Treffer zählen nicht.

Die korrigierte v2-Familie schließt vor jeder Modulgradrechnung alle 981
Discovery-Tripel, alle 48 v1-Tripel und alle Tripel aus acht früheren
Outcome-Artefakten aus. Aus 1136 verbleibenden Preflight-Zeilen wurden 64
Kurven in 35 Stützklassen outcome-blind eingefroren. Unter 21 externen
Paaren sind 19 flach und zwei carrier-freie Tiefe-zwei-Zeugen:

```text
PD2-08-Q5: (2,187,189),       N=125664, deg(phi)=153600,  L_old=0, L_new=2
PD2-39-Q5: (686,2187,2873),   N=148512, deg(phi)=4300800, L_old=0, L_new=2
```

Beide residualen Bilder sind surjektiv. Kein multiplikativer schlechter Ort
trägt 5-adische Tate-Tiefe; der additive Typ `III` in 2 behält nach Kraus
seinen residualen Leiter. Der Isogenieguard berechnet beide rationalen
Viererklassen vollständig: Bei allen acht Kurven gilt
`v_5(modularer Grad)=2`, und kein Isogeniegrad ist durch 5 teilbar.

Portabler Abschluss: v2-Auswertung 20/20 plus 21 Mutationen,
Optimalitätsguard 15/15 plus 16 Mutationen, Registry v47 22/22 plus 27
Mutationen. Die Zeugen liegen auf verschiedenen Stützen; deshalb ist
`PNEW-DEPTH` nur **endlich positiv**, nicht familienuniform geschlossen.
Das aktive Gate ist `PNEW-ALLOC/TRANSPORT`.

**Details:**
`_proof-notes/MG_CR2bb_PNEW_DEPTH_v2_2026-07-13.md`,
`_results/abc_cr2bb_pnew_depth_v2_verify_2026-07-13.json`,
`_results/abc_cr2bb_pnew_depth_v2_optimality_verify_2026-07-13.json` und
`_results/abc_shadow_tomograph_registry_v47_verify_2026-07-13.json`.

## [2026-07-13] PNEW‑ALLOC‑D — scharfe Zweigdichotomie

Für die paarweisen Frey-/Neuast-Bildordnungen seien `eta_i,L_i` die
einzelnen Leitideale und Längen; `eta_new,L_new` bezeichnen das Aggregat
über alle primitiven Neuäste. Multiplikation geeigneter Lifts und
Projektion liefern theorem-level

```text
product_i eta_i ⊆ eta_new ⊆ intersection_i eta_i,
max_i L_i ≤ L_new ≤ sum_i L_i.
```

Bei `L_new=2` folgt vollständig:

```text
ein L_i=2  oder  mindestens zwei verschiedene L_i sind positiv.
```

Beide Alternativen sind scharf. Neben der einzelnen Tiefe-zwei-Ordnung
realisiert die reduzierte Ordnung mit Basis

```text
(1,1,1), (0,-pi,pi), (0,0,-pi²)
```

bei ungerader Restcharakteristik paarweise Tiefen `(1,1)`, aber aggregierte
Tiefe zwei. Somit ist `L_new=max_i L_i` falsch und die beiden endlichen
PNEW-Zeugen dürfen nicht automatisch einem tiefen Einzelzweig zugeordnet
werden. Audit: 13/13; portabler Verifier 18/18 plus 14 Mutationen.

Die vorgelagerte Spurprüfung ergibt neue Dimensionen `1920` und `2304`.
Die zwölf mod‑5-Fingerprints unterscheiden sich an zehn guten Primzahlen;
die Hypothese eines gemeinsamen residualen Hecke-Eigensystems ist getötet,
nicht jedoch ein gemeinsamer lokaler `q=5`-/Typ‑`III`-Mechanismus. Die
exakte residuale Socle-Rechnung ist mit sieben Abhängigkeiten Mac-only
eingereiht. Ihr Ergebnis ist noch nicht Teil der Beweiskette; insbesondere
würde Socle-Dimension eins keinen eindeutigen Charakteristik‑0-Zweig
beweisen.

Registry v48: 28/28 Checks und 23/23 Mutationen. Aktiver Hauptpfad ist nun
`PNEW‑AGG‑HCT`: den bereits kanonischen Quotienten
`Psi(T_(f,new),lambda_new)` ohne Einzelzweigwahl durch TR1, TR3,
Bildring- und Fitting-Gate transportieren. `PNEW‑ALLOC‑CHAR0` bleibt als
parallele Diagnostik offen.

**Details:**
`_proof-notes/MG_CR2bb_PNEW_ALLOC_branch_sandwich_2026-07-13.md`,
`_results/abc_cr2bb_pnew_alloc_preflight_verify_2026-07-13.json`,
`_results/abc_cr2bb_pnew_alloc_branch_sandwich_verify_2026-07-13.json` und
`_results/abc_shadow_tomograph_registry_v48_verify_2026-07-13.json`.

## [2026-07-13] PNEW‑AGG‑HCT‑Q0 — exakte Quotientenverlustfolge

Für eine surjektive augmentationskompatible Abbildung
`alpha:(A,lambda_A)->>(B,lambda_B)` gilt elementar

```text
eta_A ⊆ eta_B,
0 -> eta_B/eta_A -> O/eta_A -> O/eta_B -> 0,
L_A = L_B + delta_loss,
delta_loss=length_O(eta_B/eta_A).
```

Die Richtung ist für den HCT-Rücktransport entscheidend: Eine kleine
Zielkongruenzlänge ist nur eine untere Information über die Quelllänge.
Die Familie

```text
A_n=O[t]/(t(t-pi^n)) ->> B=O
```

hat eine endliche flache generisch reduzierte Gorenstein-/CI-Quelle und ein
reguläres CM-Ziel, aber

```text
L_A=n, L_B=0, delta_loss=n.
```

Somit reichen TR1/TR3, gute lokale Algebraeigenschaften und die formale
IKM-Faktorisierung ohne separate Größenaussage nicht. IKM lokalisiert den
Verlust in diesem Modell korrekt in `J_n=(pi^n)`, beschränkt ihn aber nicht.

Audit: 128 Modelle über `3,5,7,11`, 11/11 Checks. Portabler Verifier:
18/18 plus 16 Mutationen. Registry v49: 22/22 plus 19 Mutationen.
`PNEW‑AGG‑HCT‑Q0` ist geschlossen; aktiv ist
`PNEW‑AGG‑HCT‑LOSS`, also

```text
eta_B/eta_A  <->  J_E  <->  Fitt_0(Q_E)
```

identifizieren und unabhängig von der Modulargradidentität beschränken.
TR1/TR3 und die echte Bildringrealisierung bleiben parallel als
`PNEW‑AGG‑HCT‑REAL` offen.

**Details:**
`_proof-notes/MG_PNEW_AGG_HCT_quotient_loss_2026-07-13.md`,
`_results/abc_pnew_agg_hct_quotient_loss_verify_2026-07-13.json` und
`_results/abc_shadow_tomograph_registry_v49_verify_2026-07-13.json`.

## Nächste Gates

1. **PNEW‑AGG‑HCT‑LOSS/REAL / MD1‑LH:** Für den kanonischen aggregierten
   Quotienten ist `L_new=L_HCT+delta_loss` geschlossen. Nun
   `delta_loss` mit `J_E/Fitt_0(Q_E)` identifizieren und unabhängig
   beschränken; parallel TR1, TR3 und die Bildringidentifikation beweisen.
   Die Mac-Socle-Rechnung bearbeitet `PNEW‑ALLOC‑CHAR0`, ist aber keine
   Voraussetzung für den Aggregatepfad.
   Vor einer neuen Familie muss ein Mechanismus aus `q=5`, additivem Typ
   `III` in 2 und der carrier-freien ungeraden Reduktion eine ungesehene
   Vorhersage liefern.
2. **HC0F-F2‑R/F3/F4:** Den relativen lokalen Deformationsvergleich und den
   Fitting-/Längenvergleich beweisen oder eine wachsende adressierte
   Frey-Defektfamilie bauen; PNEW vorher abtrennen.
3. **OLDNIL/Familie:** Familienweit Erhaltung von `eta/Psi` und Kontrolle
   des Konormalterms `N/(N∩I²)` beweisen oder falsifizieren.
4. **K1U/K2-Frey:** Höhere integrale Relationskontrolle auf ungesehene
   Frey-Objekte übertragen; nur Gewicht-zwei-/Wiles-lokale K2-Information
   weiterverfolgen.
5. **Hecke-Kopplung:** P7‑B2 beziehungsweise CFR‑3.4‑odd und danach den
   vollen CR‑3c-/CQ‑3w-/CR‑2b-b-Vergleich schließen.
6. **Periodenroute:** Keine neue P4-Quelle ohne mechanistische Invariante,
   ungesehene Vorhersage und vorab bestandenen Powertest.

## Weiter geltende Claim-Grenzen

- Der positive UGC‑EXC1-Holdout misst einen zweizweigigen Tiefe‑1-Block,
  beweist aber keine Häufigkeit oder Familienuniformität.
- Das `590/5`-Lemma ist bedingt und behauptet keine uniforme
  Begleitzweigexistenz.
- Alt- und Neuverklebung sind nicht additiv; lokale Altlevel-Allowances
  liefern keine obere Schranke für die primitive Neulänge.
- Endliche Zellabdeckung, lokale Glattheit, Rang‑1-Kotangenten oder ein
  einzelnes `R=T` liefern keine Familienuniformität.
- Die K2-Spurleiter ist keine Frey-Gegenfamilie.
- Ohne uniforme UGC-/HC0F-Brücke, AT‑3, Starrheit und AT‑5 folgt kein
  `abc`-Schluss.
