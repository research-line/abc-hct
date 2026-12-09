# BEWEISNOTIZ (Teil 7) — endlicher Fittingabschluss und uniformer Restkern

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Companion Atlas Concept DOI: `10.5281/zenodo.21916900` (v2.1 Record `24978074`)
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> Kanonischer End-to-End-Plan: [GESAMTPLAN_ABC_BEWEIS.md](GESAMTPLAN_ABC_BEWEIS.md).

> **Aktive Fortsetzung gemäß Cut-and-Clue-Regel.** Direkter Vorläufer:
> `ABC_EXPEDITION_PROOFNOTE_06_PNEW_AGGREGATE_HCT_LOSS_GATE.md`.
> Teil 6 dokumentiert Tomograph v49–v68. Einzelrechnungen stehen weiterhin
> in `_proof-notes/`; diese Datei beginnt mit Registry v69.

## Wasserlinie — Tomograph v118

- Das lokale Doppelklassenfasergate
  `AFB-FREY-L3-V144-LOCAL-DOUBLE-COSET-FIBER-CHEVALLEY-R1-EXACT`
  beweist für jede zyklische kubische Kante
  `r_m(p)=(3g_m(p)-g_(m+1)(p))/2` und nach Summation
  `r_m=(3|S_m^fin|-|S_(m+1)^fin|)/2`. Aus den zertifizierten
  Zerlegungsprofilen von `F_(2,1)` und `F_(2,2)` folgen
  `|S_1^fin|=21`, `|S_2^fin|=35` und exakt `r_1=14`. Damit lautet
  die v143-Identität am ersten Anker
  `alpha_1=v3(h_(E_1,S_1))+13-q_1`. Hauptaudit 36/36 über 2.046
  Faserprofile; unabhängiger Verifikator 20/20, 42/42 Daten- und
  4/4 Hypothesenmutationen verworfen. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V144_LOCAL_DOUBLE_COSET_FIBER_CHEVALLEY_R1_EXACT_2026-07-18.md`.

- Das dihedrale ambige Klassenreduktionsgate
  `AFB-FREY-L3-V143-DIHEDRAL-AMBIGUOUS-CLASS-REDUCTION-CHEVALLEY-RANK-BARRIER`
  beweist für die zyklische Kante `E_(m+1)/E_m` scharf
  `delta_(b,m+1)<=a_m^+ +2a_m^-`, wobei `a_m^±` die signierten
  Dimensionen der modulo drei ambigen Klassen sind. Die
  Kohomologiefolge
  `0->A^C/(3A)^C->(A/3A)^C->K_m->0` ergibt
  `delta<=2(alpha_m+kappa_m)`. Chevalley liefert exakt
  `alpha_m=v3(h_(E_m,S_m))+r_m-1-q_m`; damit sind die vier
  analytischen Restgrößen explizit. Der Zeuge auf `(Z/9Z)^2` hat
  `kappa^-=1`, also ist die Hebungsobstruktion echt. Hauptaudit
  29/29; unabhängiger Verifikator 16/16, 396 direkte Summen und 81/81
  Mutationen. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V143_DIHEDRAL_AMBIGUOUS_CLASS_REDUCTION_CHEVALLEY_RANK_BARRIER_2026-07-18.md`.

- Das Iwasawa-Branch-No-go
  `AFB-FREY-L3-V142-CYCLIC-EDGE-NONGALOIS-TOWER-IWASAWA-SHORTCUT-NOGO`
  zeigt für `E_m=F_(b,m)(zeta_3)`: Jede einzelne Erweiterung
  `E_(m+1)/E_m` ist zyklisch vom Grad drei, aber jede
  `E_(m+r)/E_m` mit `r>=2` ist nicht galoissch. Damit sind die
  `E_m` keine Schichten einer klassischen `Z_3`-Erweiterung; deren
  einvariable Iwasawa- und Stabilitätssätze können nicht direkt den
  v131-Defekt binden. Hauptaudit 26/26; unabhängiger Verifikator
  15/15, 66/66 Mutationen verworfen. Das zweistufige
  Permutationsbild hat Ordnung 81, Zentrum der Ordnung drei und
  nichtnormalen Punktstabilisator der Ordnung neun. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V142_CYCLIC_EDGE_NONGALOIS_TOWER_IWASAWA_SHORTCUT_NOGO_2026-07-18.md`.

- Das Grad‑12-Wurzeldiskriminanten-No-go
  `AFB-FREY-L3-V141-B2-DEGREE12-ROOT-DISCRIMINANT-ODLYZKO-LOW-RD-NOGO`
  wertet die exakte v134-Körperdiskriminante aus. Für
  `L=F_(2,2)` gilt `rd(L)=6,56938742042276...*10^18`; für
  `E=L(zeta_3)` daher `rd(E)>=rd(L)>45`. Somit greifen weder die
  unbedingte v140-Schwelle `22,3816...` noch ihre Turm-GRH-Variante
  `44,7632...`. Hauptaudit 21/21; unabhängiger Verifikator 13/13 und
  40/40 Mutationen verworfen. Das ist nur das Scheitern eines
  hinreichenden Kriteriums, kein unendlicher-Turm- oder Defektclaim.
  Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V141_B2_DEGREE12_ROOT_DISCRIMINANT_ODLYZKO_LOW_RD_NOGO_2026-07-18.md`.

- Das Klassenturmdichotomiegate
  `AFB-FREY-L3-V140-GOLOD-SHAFAREVICH-ODLYZKO-ROOT-DISCRIMINANT-DICHOTOMY`
  zeigt: Endlichkeit des unverzweigten 3‑Klassenturms von
  `E=F_(b,m)(zeta_3)` impliziert
  `delta_(b,m)<=ceil(2+2*sqrt(4*3^(m-1)+1))-1`, mithin
  `O(3^(m/2))=o(3^m)`. Umgekehrt erzwingt ein größerer Defekt einen
  unendlichen Turm. Die Poitou–Odlyzko-Schwelle
  `rd(E)<4*pi*exp(gamma)=22,3816...` ist ein unbedingtes
  hinreichendes Endlichkeitsgate; unter GRH aller Turmstufen lautet
  sie `44,7632...`. Hauptaudit 21/21; unabhängiger Verifikator 12/12
  und 47/47 Mutationen verworfen. Noch keine Diskriminantenrechnung
  für die tatsächliche Familie und kein höherer Claim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V140_GOLOD_SHAFAREVICH_ODLYZKO_ROOT_DISCRIMINANT_DICHOTOMY_2026-07-18.md`.

- Das kubische Resolventenzählgate
  `AFB-FREY-L3-V139-STRICT-KUMMER-S3-CUBIC-RESOLVENT-DISCRIMINANT-COUNT`
  übersetzt v138 exakt in
  `N_str(L,E,S_L)=(3^delta_(b,m)-1)/2`. Gezählt werden
  nicht-galoissche kubische `K/L` mit quadratischem Resolventenfeld
  `E=L(zeta_3)`, deren `S_3`-Abschluss `M/E` überall unverzweigt ist
  und `S_E` vollständig zerlegt. Es gilt
  `D(K/L)=D(E/L)` und `D(M/L)=D(E/L)^3`. Die strikte Lokalbedingung
  ist `D_vtilde(M/L) intersect A_3=1`; sie erzwingt in `K` nicht immer
  vollständige Zerlegung. Hauptaudit 20/20; unabhängiger Verifikator
  12/12 und 51/51 Mutationen verworfen. Noch keine Zähl- oder
  Rangschranke und kein höherer Claim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V139_STRICT_KUMMER_S3_CUBIC_RESOLVENT_DISCRIMINANT_COUNT_2026-07-18.md`.

- Das zyklotomische Klassenkörpergate
  `AFB-FREY-L3-V138-STRICT-KUMMER-CYCLOTOMIC-MINUS-CLASSFIELD-DUALITY`
  identifiziert für `E=F_(b,m)(zeta_3)` den v131-Defekt exakt als
  `delta_(b,m)=dim_F3(Cl(O_(E,S_E))/3)^-`. Der strikte Kummerraum ist
  kanonisch der Dualraum dieses Minusanteils. Das Vorzeichen entsteht,
  weil die quadratische Involution Ideale konjugiert, auf `mu_3` aber
  invertierend wirkt. Damit messen die v136-Matrix und die neue
  klassenkörpertheoretische Route dasselbe `delta`; eine künftige
  uniforme Minus‑3‑Rangschranke würde den offenen Defekt kontrollieren.
  Hauptaudit 21/21 mit 252 vollständig geprüften Involutionen;
  unabhängiger Verifikator 12/12 und 35/35 Mutationen verworfen. Noch
  keine Rangschranke und kein höherer Claim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V138_STRICT_KUMMER_CYCLOTOMIC_MINUS_CLASSFIELD_DUALITY_2026-07-18.md`.

- Das Provenienzgate
  `AFB-FREY-L3-V137-B2-DEGREE12-STRICT-KUMMER-CHECKPOINT-PROVENANCE-HARDENING`
  bestätigt anhand der offiziellen Sage-Semantik, dass der spätere
  `pSelmerGroup`-Lauf genau `K(S,3)` und wegen der exakten S-Kummerfolge
  einen Raum der Dimension `29+rank_3 Cl_(K,S)` liefert. Der dabei
  gefundene schwache Resume-Pfad des noch ungestarteten v136-Jobs ist
  durch Checkpointprotokoll v2 ersetzt: versiegelte, runner- und
  elterngebundene Globaldaten, geprüfter Basisrundlauf und eine an
  Labels und geordnete Repräsentanten gebundene `F_3`-Spaltenhashkette.
  Selbsttest 16/16 mit 37/37 verworfenen Korruptionen; Hauptaudit 31/31;
  unabhängiger Verifikator 12/12 mit 48/48 verworfenen Mutationen. Kein
  Langlauf oder mathematisches Ergebnis. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V137_B2_DEGREE12_STRICT_KUMMER_CHECKPOINT_PROVENANCE_HARDENING_2026-07-18.md`.

- Der gesperrte globale Jobvertrag
  `AFB-FREY-L3-V136-B2-DEGREE12-STRICT-KUMMER-GLOBAL-JOB-CONTRACT`
  führt die v135-Lokalengine in einen checkpointbaren externen
  `proof=True`-Lauf über. Globaler Klassen-/S-Klassen-/pSelmerblock und
  die einzelnen Spalten der `47×d`-Matrix werden getrennt atomar
  gespeichert und fortgesetzt. Nach v137 sind sämtliche Resume-Stände
  durch Checkpointprotokoll v2 versiegelt und an Runner, Eltern,
  Repräsentanten, Labels und Spaltenkette gebunden. Der Vertrag ist
  `blocked`, Mac-only, nicht Fast Track und P3.2b-nachgeordnet. Audit
  35/35, unabhängiger Verifikator 12/12, 38/38 Mutationen verworfen. Der Langlauf wurde
  nicht gestartet; `delta_(2,2)` bleibt unbekannt. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V136_B2_DEGREE12_STRICT_KUMMER_GLOBAL_JOB_CONTRACT_2026-07-18.md`.

- Die strikte lokale Kummerengine
  `AFB-FREY-L3-V135-B2-DEGREE12-STRICT-LOCAL-KUMMER-ENGINE-PREFLIGHT`
  koordiniert alle 23 Supportkomplettierungen des v133-Felds. Außerhalb
  von drei entstehen 34 Bewertungs-/Restklassenrichtungen. Am einzigen
  3‑adischen Ort liefert das Grad‑12-Eisensteinmodell aus 18
  Hauptseinheitenerzeugern modulo `U_19` einen 12-dimensionalen
  Einheitenquotienten; mit Bewertung ist der lokale Kummerquotient
  13-dimensional. Insgesamt besitzt die spätere strikte
  Lokalisierungsmatrix 47 Zeilen. Sage 24/24, Hauptaudit 27/27,
  unabhängiger Neuaufbau 18/18 und 35/35 Mutationen verworfen. Noch
  keine globale Kummerbasis, Matrix oder `delta_(2,2)`. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V135_B2_DEGREE12_STRICT_LOCAL_KUMMER_ENGINE_PREFLIGHT_2026-07-18.md`.

- Das kurze Arithmetikgate
  `AFB-FREY-L3-V134-B2-DEGREE12-ARITHMETIC-PREFLIGHT` bestimmt für das
  v133-Feld `F_(2,2)` den maximalen Ganzheitsring, Signatur `(2,5)`,
  Einheitenrang sechs, die exakt auf dem bekannten Support getragene
  Körperdiskriminante und sämtliche `(e,f)`-Zerlegungsprofile. Über
  den sieben rationalen Supportprimes liegen 23 Primideale; daher hat
  der unlokalisierte S-Einheitenkanal modulo Kuben Dimension 29. Sage
  17/17, Hauptaudit 25/25, unabhängiger Sage-Neuaufbau 15/15 und 41/41
  Mutationen verworfen. Keine S-Klassengruppe, lokale Kubenmatrix oder
  `delta_(2,2)` und kein L3-/JBOUND-/abc- oder Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V134_B2_DEGREE12_ARITHMETIC_PREFLIGHT_2026-07-18.md`.

- Das explizite Feldmodellgate
  `AFB-FREY-L3-V133-B2-DEGREE12-LINE-FIELD-EXPLICIT-MODEL` setzt für
  `b=2` die primitive Ordnung‑9-Geradeninvariante
  `z(P)=x(P)+x(2P)+x(4P)` ein. Die exakte Resultante über dem
  ungetwisteten v126-Modell ist der Kubus eines monischen
  Grad‑12-Polynoms. Seine Reduktion modulo fünf ist irreduzibel;
  deshalb erzeugt `z` exakt das in v132 adressierte Feld
  `F_(2,2)`. Sage 21/21, Hauptaudit 25/25, unabhängiger
  Mod‑5-Verifikator 14/14 und 31/31 Mutationen verworfen. Noch nicht
  bestimmt sind die Grad‑12-Arithmetik und `delta_(2,2)`; kein
  Defekt-, L3-, JBOUND-, abc- oder Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V133_B2_DEGREE12_LINE_FIELD_EXPLICIT_MODEL_2026-07-18.md`.

- Das Turm- und Kontrollgate
  `AFB-FREY-L3-V132-NONGALOIS-LINE-TOWER-FINE-SELMER-CONTROL-BARRIER`
  berechnet die Wirkung auf den drei Geraden über einer Geraden modulo
  `3^n` als volle affine Gruppe `AGL_1(F_3)≅S_3`. Daher ist jede
  relative Grad-drei-Stufe nicht galoissch; ihr Normalabschluss hat
  Gruppe `S_3`. Der v131-Defekt ist die endliche Fine-Selmer-
  Kummerdimension des oberen Felds. Für `n=1` ist dieses Feld
  `F_(b,2)` vom Grad zwölf, sodass der vorbereitete Quartiklauf über
  `F_(b,1)` den ersten Defekt nicht entscheiden kann. Audit 23/23;
  unabhängiger Verifikator 13/13, 39/39 Mutationen verworfen. Keine
  Defektschranke und kein Wachstums-, L3-, JBOUND-, abc- oder
  Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V132_NONGALOIS_LINE_TOWER_FINE_SELMER_CONTROL_BARRIER_2026-07-18.md`.

- Das direkte lokale Normgate
  `AFB-FREY-L3-V131-DIRECT-LOCAL-KUMMER-NORM-STRICT-DEFECT` benutzt
  die lange lokale v127-Folge einschließlich ihres `H^0`-Korrekturterms.
  Die dadurch definierte lokale Bedingung besitzt als Quotient exakt
  den lokalen Kummer-Normkern. Ihr globaler Selmerraum ist der Schnitt
  des v129-Normkerns mit der strikten Kummergruppe des oberen
  Geradenfelds. Der Lokalisierungsrang ist damit exakt globaler
  Normkernrang minus strikter Schnittdimension und mindestens
  `4·3^(n−1)−delta_(b,n+1)`. `delta` zerfällt in einen lokalen
  S-Einheiten-Kubendefekt und striktes S-Klassengruppen-3-Torsion.
  Audit 22/22; unabhängiger Verifikator 12/12, 25/25 Mutationen
  verworfen. Kein L3-/JBOUND-/abc- oder Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V131_DIRECT_LOCAL_KUMMER_NORM_STRICT_DEFECT_2026-07-18.md`.

- Das lokale No-go-Gate
  `AFB-FREY-L3-V130-QUOTIENT-PULLBACK-LOCAL-CONE-NOGO` beweist: Zieht
  man eine beliebige lokale Bedingung auf dem adjungierten Quotienten
  ausschließlich entlang `M_(b,n)/3 -> A_b` zurück, so ist die dadurch
  auf `C_(b,n)/3` und anschließend auf `D_(b,n)/3` induzierte
  Bedingung voll. Grund ist allein die verschwindende Komposition
  `q_* i_*=0`; Injektivität oder Surjektivität auf `H^1` wird nicht
  benötigt. Sämtliche relativen lokalen Quotienten sind deshalb null,
  der quotient-only Selmerraum ist die ganze globale Kohomologie und
  wächst nach v129 mindestens wie `4·3^(n−1)`. Audit 22/22;
  unabhängiger Verifikator 12/12, 27/27 Mutationen verworfen. Benötigt
  werden nun zusätzliche, auf `Ad^0` unsichtbare lokale Daten direkt
  auf den Geradenfeld-Normkernen. Kein L3-/JBOUND-/abc- oder
  Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V130_QUOTIENT_PULLBACK_LOCAL_CONE_NOGO_2026-07-18.md`.

- Das arithmetische Restgate
  `AFB-FREY-L3-V129-ARITHMETIC-RELATIVE-KUMMER-NORM-KERNEL-GROWTH`
  identifiziert die relative globale Kohomologie exakt als
  Kummer-Normkern zwischen den Geradenfeldern:
  `H^1(G_(Q,S_b),D_n/3)=ker(F_(b,n+1)(S,3)->F_(b,n)(S,3))`.
  Die Felder haben Grade `4·3^(n−1)`, aufeinanderfolgenden Grad drei
  und Signatur `(2,2·3^(n−1)−1)`. Schon die relativen S-Einheiten
  erzwingen daher Dimension mindestens `4·3^(n−1)`; nach dem
  eindimensionalen endlichen v128-Term bleiben mindestens
  `4·3^(n−1)−1` arithmetische Klassen. Ein kleiner oder
  verschwindender arithmetischer Rest ist ausgeschlossen. Audit 22/22;
  unabhängiger Verifikator 12/12, 25/25 Mutationen verworfen. Offen
  bleibt eine funktorielle relative Selmerbedingung samt entsprechend
  wachsendem Lokalisierungsrang. Kein L3-/JBOUND-/abc- oder
  Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V129_ARITHMETIC_RELATIVE_KUMMER_NORM_KERNEL_GROWTH_2026-07-18.md`.

- Das positive Bild-/Kohomologiegate
  `AFB-FREY-L3-V128-FULL-3ADIC-IMAGE-HS-COLLAPSE` beweist für jedes
  v126-Familienglied das volle Bild
  `Gamma_infinity=GL_2(Z_3)`. Die Modulo-neun-Stufe folgt aus der
  nilpotenten `U(6)`-Trägheit, der residualen Surjektivität und dem
  Widerspruch zwischen der residualen Abelianisierung `C_2` und der
  zyklotomischen Determinantenbildordnung sechs; eine explizite
  Potenzhebung schließt alle Tiefen. Auf der relativen v127-Schicht
  verschwinden anschließend sämtliche
  `G_n`-Invarianten von `H^1(K_n,D_n/3)`. Die Fünftermfolge und
  Shapiro ergeben uniform
  `dim H^1(G_(n+1),D_n/3)=dim H^1(B_n,F_3(det))=1`, erzeugt durch
  `kappa([[a,c],[0,d]])=c·d^(-1) mod 3`. Audit 20/20;
  unabhängiger Verifikator 13/13, 18/18 Mutationen verworfen. Der
  arithmetische Galoiskern, lokale Selmerkegel und integrale Längen
  bleiben offen. Kein L3-/JBOUND-/abc- oder Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V128_FULL_3ADIC_IMAGE_HS_COLLAPSE_2026-07-18.md`.

- Das relative Strukturgate
  `AFB-FREY-L3-V127-BOREL-CORRECTION-RELATIVE-LAYER-OBSTRUCTION`
  zerlegt den v126-Korrekturkern exakt nach Tiefen. Der natürliche
  Pushforward der Geradenorbits und Prinzipalreihenmodule ergibt
  `0 -> D_n -> Cbar_(n+1) -> C_n -> 0` und
  `rank D_n=|X_(n+1)|−|X_n|`. Im Vollbild ist jede Faser dreipunktig,
  also `rank D_n=8·3^(n−1)`. Für
  `K_n=ker(GL_2(Z/3^(n+1)Z)->GL_2(Z/3^nZ))≅(C_3)^4` besteht
  `D_n/3` aus Dreier-Augmentationsidealen. Exakt gelten
  `dim (D_n/3)^(K_n)=4·3^(n−1)` und
  `dim H^1(K_n,D_n/3)=16·3^(n−1)`. Damit scheitert eine formale
  Azyklizitätsabkürzung; globale Hochschild-Serre-/Poitou-Tate-Terme
  und lokale Selmerkegel bleiben offen. Audit 21/21; unabhängiger
  Verifikator 13/13, 14/14 Mutationen verworfen. Kein
  L3-/JBOUND-/abc- oder Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V127_BOREL_CORRECTION_RELATIVE_LAYER_OBSTRUCTION_2026-07-18.md`.

- Das positive Strukturgate
  `AFB-FREY-L3-V126-CORRECTED-BOREL-PRINCIPAL-SERIES-QUOTIENT`
  konstruiert die richtige integrale Fortsetzung des residualen
  Quartik-Vergleichs. Mit `theta_n([[a,c],[0,d]])=a·d^(-1)` gilt
  `Ind_(H_n)^(Gamma_n) theta_n ->> Ad^0(E[3^n])`; der freie Kern hat
  Rang `[Gamma_n:H_n]−3`. Bei `n=1` ist
  `theta_1=det=mu_3`, sodass der Quellrang vier und der Kernrang eins
  die bekannte quartische direkte Summe liefern. Für
  `GL_2(Z/9Z)` ist der Quellrang zwölf, der Kernrang neun und der
  Quotient nicht äquivariant gespalten. Zugleich sieht der wachsende
  Turm die am festen Feld verlorene Tate-Trägheit: `U(6)` hat modulo
  `3^n` exakte projektive und adjungierte Ordnung `3^(n−1)`. Audit
  28/28; unabhängiger Verifikator 12/12, 17/17 Mutationen verworfen.
  Offen bleiben `H^1` des Wurzelcharakters, `H^2(C_n)`, lokale
  Selmerkegel und alle integralen Längenschranken. Kein
  L3-/JBOUND-/abc- oder Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_CORRECTED_BOREL_PRINCIPAL_SERIES_QUOTIENT_2026-07-18.md`.

- Das Negativgate
  `AFB-FREY-L3-V126-NAIVE-INTEGRAL-SHAPIRO-LIFT-NOGO` zeigt, dass die
  residuale quartische Zerlegung nicht naiv über demselben festen Feld
  integral angehoben werden kann. Am `I₆`-Ort `q_b` wirkt tame
  Trägheit auf `Ad⁰T₃/9` nichttrivial:
  `H↦H−12E₊=H+6E₊`, obwohl die Wirkung modulo drei verschwindet. Auf
  dem festen quartischen Augmentationsgitter ist dieselbe Trägheit in
  jeder Tiefe trivial. Der lokale Gitterisomorphismus scheitert daher
  bereits modulo neun. Audit 22/22; unabhängiger Verifikator 10/10,
  14/14 Mutationen verworfen. Nicht widerlegt sind ein
  `3`-Potenzteilungsturm, korrigierte Selmerkomplexe oder
  deformationstheoretische Kontrolle. Kein L3-/JBOUND-/abc- oder
  Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_NAIVE_INTEGRAL_SHAPIRO_LIFT_NOGO_2026-07-18.md`.

- Das positive Teilgate
  `AFB-FREY-L3-V126-QUARTIC-SCLASS-ANALYTIC-BUDGET` kontrolliert den
  reinen `3`-primären `S`-Klassengruppenanteil im quartischen
  Shapiro-Feld. Aus
  `disc(Y⁴−Y³−(s/4)Y+s/16)=−(27/256)s²(s+1)²`, der
  Ordnungsindexformel, Minkowski und der elementaren Schranke
  `sum_(m≤X)d₄(m)≤X(1+log X)³` folgt
  `log h_K≤(1/2)log|D_K|+3loglog|D_K|+O(1)`. Mit
  `s=Cq³` und `N₀=2·41·521·q(s+1)` ergibt sich
  `length_Z3 Cl(O_K,S)[3∞]·log3≤(3/2+o(1))log N₀`. Audit 24/24;
  unabhängiger Verifikator 13/13 und 16/16 verworfene Mutationen. Das
  ist noch kein integraler Selmerabschluss: Der naive feste Lift ist
  durch das vorstehende Gate sogar negativ geschlossen. Residuale Dimension
  kontrolliert wegen `Z₃/3^t` keine integrale Länge; integrale
  Shapiro-/Kummer-Übertragung, Einheitenlokalisierung und `3`-adischer
  Regulator bleiben offen. Kein L3-/JBOUND-/abc- oder Prozentclaim.
  Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_QUARTIC_SCLASS_ANALYTIC_BUDGET_2026-07-18.md`.

- Das positive Gate
  `AFB-FREY-L3-V126-UNIFORM-SQUAREFREE-PRIME-SELECTION-TZ-REUSS`
  verstärkt den punktweisen Reuss-Abschluss uniform in `b`. Für
  `X=M_b^K` wird der feste kleine Quadratdivisorblock mit
  Thorner–Zamans Corollar 1.4 gezählt. Mögliche Ausnahmecharaktere
  stammen aus einer festen endlichen Familie primitiver reeller Leiter,
  sodass ihr klassenabhängiger Faktor gleichmäßig gegen eins geht.
  Brun–Titchmarsh kontrolliert die erste mittlere Zone, die elementare
  Ganzzahlzählung die zweite und Reuss' Determinantenmethode die große
  Zone. Für ein festes symbolisches
  `K>max(12,4,1/delta_0,1/eta_0)` und ein festes `A>0` existiert daher
  für jedes `b≥2` eine zulässige Primzahl mit quadratfreiem `s_b+1` und
  `q_b≤A M_b^K`. Damit `log q_b=Theta(b)`,
  `log N_0,b=Theta(b)` und `A_loc(b)=3`. Audit 28/28;
  unabhängiger Verifikator 11/11, 17/17 Mutationen verworfen. Nicht
  numerisch bestimmt sind `A,K`; globaler Selmerkern, L3, JBOUND und
  abc bleiben offen. Kein Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_UNIFORM_SQUAREFREE_PRIME_SELECTION_TZ_REUSS_2026-07-18.md`.

- Das positive Gate
  `AFB-FREY-L3-V126-SQUAREFREE-PRIME-SELECTION-REUSS` schließt die
  Existenz einer guten Hilfsprimzahlauswahl. Reuss' Satz für
  potenzfreie Polynomwerte an Primzahlargumenten gilt für das
  irreduzible kubische `f(X)=128·41·521³X³+1` und liefert
  Quadratfreiheit. Für jedes festgehaltene `b` lässt sich die
  v126-Restklasse in den Möbius-/Siegel–Walfisz-Schritt seines Beweises
  einfügen; die übrigen Fehlerzählungen werden durch die Einschränkung
  nur kleiner. Die lokalen Faktoren an `2,3,5` und allen weiteren
  Primzahlen sind positiv. Es existieren daher unendlich viele
  zulässige `q_b` mit quadratfreiem `s_b+1`. Auf der verfeinerten
  Familie gilt exakt `Omega₃^exp=N₃^scalar=0` und `A_loc(b)=3`. Audit
  30/30; unabhängiger Verifikator 16/16, 171/171 Feld-, 6/6 Formel- und
  15/15 Hypothesenmutationen. Der Corollar allein war punktweise; die
  vorstehende Thorner–Zaman-/Reuss-Synthese liefert inzwischen die
  uniforme polynomiale Hülle, jedoch ohne numerische Konstanten. Kein
  Selmer- oder Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_SQUAREFREE_PRIME_SELECTION_REUSS_2026-07-18.md`.

- Das negative Gate
  `AFB-FREY-L3-V126-DIRICHLET-SELECTION-MULTIPLICITY-NOGO` entscheidet,
  was die bisherige freie Wahl von `q_b` nicht leisten kann. Für jedes
  feste `b≥2` und jedes `T≥1` wird modulo `11^(3^T+1)` eine Klasse mit
  exakt `v₁₁(s_b+1)=3^T` konstruiert und per CRT mit
  `q_b≡1 mod 20`, `v₃(q_b+1)=b` verbunden. Die kombinierte Klasse ist
  teilerfremd zum Modul, sodass Dirichlet unendlich viele Primzahlen
  liefert. Am Ort 11 gilt dann exakt `(m₁₁,n₁₁)=(T,0)` und folglich
  `Omega₃^exp(s_b+1)≥T`, `A_loc(b)≥3+T`. Schon bei festem `b` ist der
  lokale Term über den nur durch die Grundprogression eingeschränkten
  Wahlen unbeschränkt. Audit 24/24 auf 35 Klassen; unabhängiger
  Hensel-Verifikator 15/15, 385/385 Feld-, 7/7 Formel- und 14/14
  Hypothesenmutationen. Das widerlegt weder eine gute verstärkte Auswahl
  noch die kleinste Primzahlauswahl; genau dafür ist nun ein eigenes
  Auswahltheorem nötig; das vorstehende Reuss-Gate liefert genau diese
  gute Auswahl; das vorstehende Uniformitätsgate ergänzt
  `q_b≤A M_b^K`. Kein
  Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_DIRICHLET_SELECTION_MULTIPLICITY_NOGO_2026-07-18.md`.

- Das technische Gate
  `AFB-FREY-L3-V126-B2-LOCALIZATION-ENGINE-PREFLIGHT` implementiert den
  nachstehenden `11×11`-Vertrag fail-closed. In `U1/U6` des quartischen
  3-adischen Feldes verbleiben die Kummerlagen `1,2,4,5`; nach
  Herausquotientieren der skalaren Klassen und der Gerade
  `<1+pi^5>` entstehen zwei explizite Zeilen. Zusammen mit den neun
  Zeilen an `2,41,383,521,1061` und der großen Minimalprimstelle ergibt
  dies exakt elf. Präflight 17/17; unabhängiger Verifikator 12/12 und
  42/42 verworfene Mutationen. Der lange Klassenranglauf ist nun bis zu
  Basis, Matrix, Rang und Determinante spezifiziert, aber nicht gestartet.
  Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_B2_LOCALIZATION_ENGINE_PREFLIGHT_2026-07-18.md`.

- Das positive Gate
  `AFB-FREY-L3-V126-B2-MINRAM-LOCALIZATION-SQUARE-MATRIX-CONTRACT`
  bestimmt die bislang fehlenden minimal verzweigten Lokalkoordinaten.
  An `41` und an jedem einfach auftretenden Primteiler von `s_b+1` ist
  das quartische Lokalprodukt `Q_r×F_r` mit total verzweigtem
  Kubikfaktor. Der adjungierte Selmerquotient ist unabhängig von
  `r mod 3` die Bewertungsgerade `<P_v(v_3)>`; bei `r≡1 mod 3` wird nur
  die zusätzliche unramifizierte Residueinheitengerade als residuale
  IKM-Bedingung herausgeteilt. Für `b=2` summieren sich die lokalen
  Quotientenränge zu elf. Da die globale Quelle Dimension `11+c₂` hat,
  ist quartischer `S`-Klassenrang null notwendig; dann und nur dann ist
  der Restvertrag eine quadratische `11×11`-Matrix, deren Vollrang das
  Selmerverschwinden entscheidet. Audit 49/49; Verifikator 9/9, 63/63
  Feld-, 8/8 Formel- und 12/12 Hypothesenmutationen. Klassenrang und
  Matrixrang sind noch nicht berechnet; kein Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_B2_MINRAM_LOCALIZATION_SQUARE_MATRIX_CONTRACT_2026-07-18.md`.

- Das positive Gate
  `AFB-FREY-L3-V126-ALL-IKM-LOCAL-EXPONENT-CUBEFREE-PROFILE` ersetzt die
  pauschale Restbezeichnung „variable lokale Terme“ durch die exakte
  Formel
  `A_loc(b)=3+Omega₃^exp(s_b+1)+N₃^scalar(b)`. Hier ist
  `Omega₃^exp=sum_(r^e||s_b+1)v₃(e)` und
  `0<=N₃^scalar<=Omega₃^exp`. Dies folgt aus
  `m_r=v₃(v_r(Delta_min))`, der vollen projektiven Skalaritätstiefe
  `n_r` und IKM `a_r=m_r+n_r`. Variable Beiträge erfordern `3|e`; bei
  kubikfreiem `s_b+1` ist `A_loc=3`. Die sieben gespeicherten Zeilen
  sind quadratfrei und erfüllen dies exakt. Audit 32/32 auf 1.089
  Profilen; Verifikator 17/17, 35/35 Feld-, 6/6 Formel- und 12/12
  Hypothesenmutationen. Die lokale Typisierung ist geschlossen; offen
  Für freie Wahlen bleibt die Multiplizitätsfunktion unbeschränkt; das
  vorstehende Reuss-Gate wählt eine quadratfreie Teilfamilie und setzt
  sie dort auf null. Das vorstehende Uniformitätsgate liefert nun die
  polynomiale Größenkontrolle; offen bleibt der globale residuale
  Selmerkern. Kein
  Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_ALL_IKM_LOCAL_EXPONENT_CUBEFREE_PROFILE_2026-07-17.md`.

- Das positive Gate
  `AFB-FREY-L3-V126-UNTWISTED-SQUAREFREE-IKM-CONTRACT` schließt die im
  vorigen Gate wieder geöffnete Zweierblockade für den AFB-Weg. Der
  natürliche Vertreter `E_{0,b}:y²=x(x+1)(x−s_b)` hat bei `2`
  split-multiplikativen Typ `I₆` und insgesamt den quadratfreien Leiter
  `2 rad_odd(s_b(s_b+1))`. Weil der feste quadratische Twist skalar ist,
  gilt integral `Ad⁰T₃(E_b)≅Ad⁰T₃(E_{0,b})`; alle adjungierten
  Selmer-, Fitting- und Shapiro-/Kummerobjekte bleiben identisch. IKM
  Satz 6.3 ist somit im eigenen quadratfreien Satzrahmen anwendbar. Am
  Zweierort gilt `(m₂,n₂)=(1,0)`, lokaler Exponent eins und residuales
  Urbild `<P₂(v_−)>`; `<u₂>` ist die unramifizierte Komponente. Die
  benannte Teilsumme der Exponenten an `2,521,q_b` ist drei, nicht die
  unbekannte Gesamtsumme über alle variablen schlechten Primstellen.
  Audit 37/37; Verifikator 20/20, 110/110 Feld- und 12/12
  Hypothesenmutationen. Der K2-Zweig behält den Twist. Kein
  Selmerverschwindens- oder Prozentclaim. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_UNTWISTED_SQUAREFREE_IKM_CONTRACT_2026-07-17.md`.

- Das Gate
  `AFB-FREY-L3-V126-IKM-HF-RESIDUAL-NAKAYAMA-REDUCTION` identifiziert
  für `M=A[3]` die Selmergruppe mit den exakt induzierten residualen
  Lokalbedingungen mit `H_f¹(Q,A)[3]`. Das volle Restbild tötet
  `H⁰(Q,M)` und `H⁰(Q,A)`; Endlichkeit plus Nakayama geben
  `Fitt_O H_f¹(Q,A)=O` genau dann, wenn die residuale Gruppe verschwindet.
  Bei `521,q_b` ist das lokale Urbild die Steinberggerade
  `<P(v_−)>`, bei `3` die Gerade `F₃·[1+π_b⁵]`. Am Zweierort liefert die
  Tate-Randrechnung dagegen `<P₂(v_−)>`, verschieden von der zuvor
  notierten unramifizierten Minimalgeraden `<u₂>`. Deshalb wurden der
  BKM-Zweierblock und sein lokaler IKM-Faktor in diesem Zwischenstand
  wieder geöffnet; der vorstehende untwisted quadratfreie Vertrag
  schließt sie für AFB durch `R_2^uni` mit Exponent eins. Audit
  30/30 auf 165 Modellen; Verifikator 16/16, 83/83 Feld- und 11/11
  Hypothesenmutationen. Kein Selmerverschwinden und keine
  Prozentänderung. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_IKM_HF_RESIDUAL_NAKAYAMA_REDUCTION_2026-07-17.md`.

- Das positive Reparaturgate
  `AFB-FREY-L3-V126-IKM-DIVISIBLE-TORSION-SPLIT-B18-REPAIR` gleicht den
  Kartesianitäts-No-Go mit dem tatsächlich in IKM Satz 6.3 verwendeten
  Selmervertrag ab. Bei `521` und `q_b` gilt für die
  `R_uni`-Augmentationskotangente
  `C_r≅O^3⊕O/(3)` und damit
  `C_r^vee≅(E/O)^3⊕O/(3)`. IKM Lemma 6.9 identifiziert das Bild des
  teilbaren Anteils `(E/O)^3` mit der lokalen Bloch–Kato-Bedingung; der
  endliche Quotient `O/(3)` ist dual zur Kotangententorsion und wird in
  Proposition 6.10 beziehungsweise Satz 6.3 als eigener lokaler
  Fitting-/Kongruenzfaktor verbucht. Die volle endliche Tangente bleibt
  wegen der Nullübergänge ihrer Torsionsgerade nichtkartesisch, ist aber
  keine Hypothese des IKM-Faktorisierungsbeweises. Der lokale IKM-Exponent
  ist eins je benanntem Ort, zusammen zwei; die volle primale
  Poitou–Tate-Teilsumme vier ist anders typisiert. Audit 29/29;
  unabhängiger Verifikator 14/14, 82/82 Feld- und 16/16
  Hypothesenmutationen. B18 ist im nativen IKM-Weg technisch repariert.
  Offen bleibt unverändert die globale Obergrenze für
  `Fitt_O H_f^1(Q,Ad f tensor E/O)`; keine Prozentänderung. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_IKM_DIVISIBLE_TORSION_SPLIT_B18_REPAIR_2026-07-17.md`.

- Das Gate
  `AFB-FREY-L3-V126-RUNI-CARTESIANITY-NOGO-PT-PROFILE` lokalisiert die
  integrale Poitou–Tate-Blockade exakt. Für die kanonische
  `R_uni`-Augmentationstangente bei `521` und `q_b` gilt in jeder
  `3^m`-Schicht
  `length H⁰(Q_r,M_m)=1` und `length L_{r,m}^uni=2`. Daher ist
  `lambda_r(m)=length H⁰−length L^uni=−1` konstant. Mazur–Rubin Lemma
  1.1.5 verlangt für eine kartesische Quotientenbedingung lineare
  Additivität; bereits `lambda_r(2)=−1≠−2=2lambda_r(1)` widerlegt sie.
  `R_phi-uni` hat bei `(m_r,n_r)=(1,0)` dasselbe Profil. Die reine
  Steinberg-Bedingung hat `lambda=0` und besteht damit nur den
  notwendigen Längentest; sie darf das kanonische `X_0(N)`-Problem nicht
  ersetzen. Unter lokaler Tate-Dualität ist der primale
  Poitou–Tate-Quotient exakt von Länge zwei je Ort und Schicht; der
  deformationstheoretische Quotient hat Länge `min(m,b_r)`. Audit
  25/25; unabhängiger Verifikator 14/14, 74/74 Feld- und 15/15
  Hypothesenmutationen. Für eigenständige volle endliche Selmerprobleme
  bleiben eine Selmerkomplex-/Fittingrechnung oder ein
  Automorphievergleich für den kartesischen Abschluss der Länge `m+1`
  offen. Im nativen IKM-Weg ist diese technische Verzweigung durch den
  vorstehenden Teilbar-/Torsionssplit supersediert; offen bleibt dort der
  globale Fittingfaktor. Keine Prozentänderung. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_RUNI_CARTESIANITY_NOGO_PT_PROFILE_2026-07-17.md`.

- Das positive Gate
  `AFB-FREY-L3-V126-P3-FL-ARTIN-HASSE-U5-GENERATOR` identifiziert die
  finite-flat-Gerade bei `3` konkret. Nach Restriktion auf `Q₉` haben
  beide konjugierten Gewicht‑2-Offdiagonalklassen
  Bartlett–Steinmetz-Tiefe zehn; ihre quadratische Deszendenz ist eine
  Gerade. Im quartischen Feld ist dies `U⁵/U⁶`. Für den Uniformisierer
  `π_b=y−1` gilt für jedes `b≥2`
  `L₃^fl=F₃·[1+π_b⁵]=F₃·[E_AH(π_b⁵)]`. Direkte Resultantenrechnung
  zeigt, dass die Norm wegen `s_b≡1 mod 9` ein `Q₃`-Kubus ist; die
  Ausgangseinheit ist in `K_b` kein Kubus. Audit 37/37; unabhängiger
  Verifier 10/10, 99/99 Feld- und 7/7 Hypothesenmutationen. Keine
  globale oder integrale Längenschranke; 15/35 unverändert. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_P3_FL_ARTIN_HASSE_U5_GENERATOR_2026-07-17.md`.

- Das Gate `AFB-FREY-L3-V126-QUARTIC-LOCAL-FL-UNI-LINES` ist teilweise
  positiv geschlossen. In der quartischen Basis
  `(v_minus,v_plus,v_degree2,u_degree2)` bildet der Rang-drei-Projektor
  `P=1−res·cor` die ausgewählte Steinberg-Richtung auf `P(v_minus)` und
  die unramifizierte Richtung auf `u_degree2` ab. Daher ist bei `521`
  und allen sieben gespeicherten `q_b` die UNI-Ebene
  `<u_degree2,P(v_minus)>` explizit. Am Ort `3` liefern Eisensteinheit,
  `(e,f)=(4,1)` und das Fehlen von `μ₃` einen dreidimensionalen
  Norm-eins-Einheitenraum; BKM Proposition 4.6 und
  `H⁰(Ad⁰)=0` geben darin `dim L₃^fl=1`. Die damals noch nicht
  identifizierte Artin–Hasse-/Kummergerade ist durch den vorstehenden
  `U⁵`-Folgeabschluss supersediert. Audit 36/36;
  Verifier 9/9, 99/99 Feld- und 7/7 Hypothesenmutationen. Kein
  integraler oder globaler Längenclaim; 15/35 unverändert. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_QUARTIC_LOCAL_FL_UNI_LINES_2026-07-17.md`.

- Das Korrekturgate
  `AFB-FREY-L3-V126-ADD2-SHAPIRO-LOCAL-CORRECTION` ist geschlossen.
  Für v126 gilt `v₂(s_b)=7`; Diamond–Kramer Lemma 3 für den additiven
  Ast `k∈{1,2,3}` war daher nicht anwendbar. Der untwisted Vertreter ist
  bei 2 multiplikativ mit `v₂(Δ_min)=6`, und der skalare `(-1)`-Twist
  ändert `Ad⁰` nicht. Die lokale Restdarstellung ist absolut reduzibel;
  Frobenius wirkt auf `Ad⁰` mit Eigenwerten `1,2,2`. Exakt gelten
  `dim H¹(Q₂,Ad⁰)=3`, `dim L₂^min=1` und für die Tate-duale primale
  Bedingung `dim H¹/F₂=1`. Im quartischen Shapiro-Kummermodell ist die
  minimale Linie die `μ₃`-Einheitengerade im unverzweigten
  quadratischen Faktor. BKM bleibt über seine dritte
  Minimalstellenalternative und den unabhängigen globalen Bildsatz
  gültig. Audit 55/55, Verifier 40/40, 37/37 Feldmutationen und 17/17
  Hypothesenmutationen. Die alte volle endliche
  Poitou–Tate-Nullsummandenbegründung war dadurch widerlegt; der
  vorstehende IKM-Teilbar-/Torsionssplit repariert die Schnittstelle, weil
  der volle endliche Quotient nicht der lokale IKM-Torsionsfaktor ist.
  L3, JBOUND und abc bleiben offen; keine Prozentänderung. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_ADD2_SHAPIRO_LOCAL_CORRECTION_2026-07-17.md`.

- Das positive Gate
  `AFB-FREY-L3-V126-ADJOINT-SHAPIRO-KUMMER-REDUCTION` ersetzt die
  Grad‑24-Klassenkörper-Blackbox exakt durch quartische Kummertheorie.
  Die vollständige `S_4`-Modulrechnung ergibt
  `Ad^0≅Std_3⊗sgn`, `Ad^0(1)≅Std_3` und daher nach Shapiro
  `H^1(K_b,S_Kb,mu_3)=H^1(Q,S,mu_3)⊕H^1(Q,S,Ad^0(E_b[3]))`.
  Für `b=2` ist der vollständige rationale Support
  `{2,3,41,383,521,1061,2314485018667986943}`; über dem quartischen
  Feld liegen 16 Primstellen. Signatur `(2,1)` und Einheitenrang zwei
  geben die exakte Restformel
  `dim H^1(Q,S,Ad^0(E_2[3]))=11+dim Cl(O_K2,S)[3]`. Die kleinere
  Normalform `y^4-y^3-(s/4)y+s/16` ist über eine explizite
  Generatorabbildung an `psi_3` gebunden. Audit 23/23, Präflight 54/54,
  Verifier 26/26, Fehlmutationen 18/18 und Hypothesenmutationen 12/12.
  Offen bleiben der quartische `S`-Klassengruppen-3-Rang, die lokale
  Selmerprojektion und alle integralen Schichten. Der zertifizierte
  `b=2`-Rechenlauf ist fail-closed für einen freien Mac-Slot vorbereitet,
  jedoch nicht eingereiht oder gestartet; keine Prozentänderung.
  Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_ADJOINT_SHAPIRO_KUMMER_REDUCTION_2026-07-17.md`.
  Compute-Handoff:
  `_proof-notes/MG_AFB_FREY_L3_V126_QUARTIC_SCLASS_B2_COMPUTE_HANDOFF_2026-07-17.md`.

- Das positive Gate
  `AFB-FREY-L3-V126-RESIDUAL-ADJOINT-INFLATION-RESTRICTION` lokalisiert
  den residualen globalen Rest erstmals außerhalb der Bildgruppe. Für
  `GL_2(F_3)`, `SL_2(F_3)` und `PGL_2(F_3)≅S_4` gilt mit und ohne Twist
  exakt `H^0=H^1=0`. Für das projektive Grad‑24-Feld
  `L_b=Q(x(E_b[3]))` injiziert Inflation–Restriction globale
  mod-3-Klassen daher in
  `Hom(G_{L_b,S}^ab/3,Ad^0(E_b[3]))^PGL2(F3)`. Exakt gilt
  `disc(psi_3)=-2^8*3^3*s_b^4*(s_b+1)^4`; der Sage-Präflight am ersten
  Familienglied bestätigt `Gal(L_b/Q)=S_4`. Auditlogik 22/22, sechs
  Fälle 6/6, Präflight 9/9, Verifier 13/13, Fehlmutationen 40/40 und
  Hypothesenmutationen 9/9. Nicht bewiesen sind das Verschwinden des
  Klassenkörper-/Kummerziels, die Kartesizität der lokalen
  Selmerbedingungen oder eine integrale Längenschranke. L3, JBOUND und
  abc bleiben offen; keine Prozentänderung. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_RESIDUAL_ADJOINT_INFLATION_2026-07-17.md`.

- Das Gate
  `AFB-FREY-L3-V126-P3-SUPERSINGULAR-SYM2-EULER-SHORTCUT`, also der
  supersinguläre Sym²-/Euler-System-Shortcut zur integralen
  v126-Selmer-Fitting-Obergrenze ist für die aktuell geprüften
  Primärquellen negativ geschlossen. v126 liegt bei `p=3`, Gewicht zwei,
  guter supersingulärer Reduktion und `a_3=0`. Die nicht-gewöhnliche
  Theorie von Büyükboduk–Lei–Venkat setzt `p>=7` voraus; ihre stärkste
  Idealrelation wird nach Invertieren von p formuliert und verliert damit
  jede endliche `O/pi^t`-Länge. Ray setzt `p>=5` voraus und kontrolliert
  nur Parität beziehungsweise Kongruenz von λ-Invarianten. Die am
  14.07.2026 eingereichte Arbeit von Kundu–Ray–Vigni setzt `p>=7` und
  Gewöhnlichkeit voraus. Verbleibende globale p-adische L-Funktionen
  liefern ohne eine eigene Leiterobergrenze keinen nichtzirkulären
  Selmerabschluss. Drei Modellfamilien trennen p-Inversion, Parität und
  L-Wert-Träger exakt von einer absoluten Längenschranke. Quellenclaims
  11/11, Logik 16/16, Modelle 192/192; unabhängiger Verifier 252/252,
  Fehlmutationen 237/237 und Hypothesenmutationen 8/8. Der Befund ist
  kein allgemeines Nichtexistenzresultat und konstruiert keine wachsende
  v126-Selmerfamilie. Direkte integrale p=3-Kontrolle, L3, JBOUND und abc
  bleiben offen; keine Prozentänderung. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_SUPERSINGULAR_SYM2_EULER_AUDIT_2026-07-17.md`.

- Der Shortcut von festem oder vollem 3-adischem Bild plus uniformer
  Newton–Thorne-Vergleichskonstante zur integralen v126-Selmer-
  Fittingobergrenze ist negativ geschlossen. Propositionen 2.7 und
  2.15–2.17 kontrollieren die Vergleichsverluste, enthalten aber keine
  Längenschranke für `q/q²`. Unter der bewusst stärkeren gewährten
  Annahme eines festen vollen Bildes und `c=0` hat
  `R_t=O[[X]]/(X(X−pi^t))` bei `X->0` exakt
  `q/q²≅O/(pi^t)` und in Tiefe `m` duale Länge `min(t,m)`; die
  Identitätsabbildung hat Kern und Kokern null, während `t` unbeschränkt
  wächst und der generische Tangentialraum verschwindet. Das widerlegt
  nur die formale Implikation, konstruiert aber keine Galois-/Frey-
  Gegenfamilie und beweist kein volles v126-3-adisches Bild. Kim 2025 ist
  wegen `p=3` statt `p>=5` und additivem Typ `I10*` bei 2 nicht direkt
  anwendbar; seine Integralgleichheit importiert zudem eine globale
  Lokalisierungs-/Modulargradgröße. Fong 2026 identifiziert Kotangente
  und Selmergruppe, gibt aber eine Untergrenze. Primärquellen 12/12,
  Logik 20/20, Modelle 4096/4096; unabhängiger Verifier 128/128,
  Fehlmutationen 308/308 und explizite Hypothesenmutationen 7/7. Direkte
  integrale Kontrolle, L3, JBOUND und abc bleiben offen; keine
  Prozentänderung. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_NT_IMAGE_CONSTANT_AUDIT_2026-07-17.md`.

- Der Shortcut von rationaler adjungierter Bloch–Kato-Verschwindung zur
  integralen v126-Selmer-Fittinglänge ist negativ geschlossen. Positiv
  gilt nach Newton–Thorne Satz 5.5 für jedes Familienmitglied bei
  (p=3)

  \[
  H_f^1(\mathbf Q,\operatorname{Ad}^0V_3(E_b))=0.
  \]

  Der echte Nenner des vollständig gekürzten rationalen
  (j)-Invarianten schließt CM aus. Der IKM-Restfaktor hat jedoch
  Koeffizienten
  (A_b=\operatorname{Ad}^0(V_3)/\operatorname{Ad}^0(T_3)).
  Das Modell (R_t=\mathcal O[[X]]/(X(X-\varpi^t))) ist generisch am
  Augmentationszweig étale, besitzt aber
  (I/I^2\cong\mathcal O/(\varpi^t)). Thorne 2022 und die neue Arbeit
  von A’Campo–Hevesi–Thorne–Whitmore 2026 bestätigen rationale
  Tangentenverschwindung, nicht die benötigte Torsionslänge.
  Primärquellen 9/9, logische Prüfungen 15/15, Modelle 64/64,
  unabhängiger Verifier 116/116 und 114/114 Fehlmutationen. Direkt
  integrale 3-adische Kontrolle, L3, JBOUND und abc bleiben offen;
  keine Prozentänderung. Volltext:
  _proof-notes/MG_AFB_FREY_L3_V126_ADJOINT_BK_TORSION_AUDIT_2026-07-17.md.

- Der v126-\(j\)-Höhen-/Gesamtmodulargrad-Shortcut zur globalen
  Selmer-Fitting-Obergrenze ist negativ geschlossen. Für die
  vollständig reduzierte rationale \(j\)-Invariante gilt exakt
  \(h(j(E_b))=3\log(s_b^2+s_b+1)=6\log s_b+O(1)\). Der feste additive
  Zweiertyp und der uniforme rationale Isogeniegraphabgleich erhalten
  die führende Höhe auch auf der optimalen Kurve; damit
  \(h_F(E_b)=\frac12\log s_b+O(\log\log s_b)\). Selbst unter der günstig
  gewährten Übertragung \(h_b\le v_3(m(E_b))\) benötigt das Zielbudget
  \(s_b\le N(E_b)^{1+o(1)}\). Wegen
  \(N(E_b)=8\operatorname{rad}(1\cdot s_b\cdot(s_b+1))\) ist dies exakt
  die abc-starke Radikalschranke für dasselbe Tripel. Quellen-/
  Vorgängerclaims 14/14, logische Checks 16/16, unabhängiger Verifier
  43/43 und 64/64 Fehlmutationen. Nur der Gesamtgrößenweg ist negativ
  geschlossen; eine direkte 3-adische Selmer-/Kongruenzabschätzung
  bleibt offen. L3, JBOUND und abc bleiben offen; keine
  Prozentänderung. Volltext:
  _proof-notes/MG_AFB_FREY_L3_V126_JHEIGHT_MODULAR_DEGREE_AUDIT_2026-07-17.md.

- Der CI-/Wiles-Defekt-Shortcut zur globalen Selmer-Fitting-Obergrenze
  ist negativ geschlossen. IKM faktorisiert Kongruenz- und
  Kotangentenideal mit demselben globalen
  \(\operatorname{Fitt}_{\mathcal O}H_f^1\)-Faktor. Mit dessen Exponenten
  \(h_b\) lauten die beiden Gesamtbewertungen \(h_b+a_b\) und
  \(h_b+c_b\); der BKM-Wiles-Defekt \(c_b-a_b\) eliminiert \(h_b\).
  Die explizite Complete-Intersection-Familie
  \(A_t=\mathcal O[[X]]/(X(X-\varpi^t))\) hat für beliebiges \(t\)
  Defekt null und trotzdem Kongruenz- sowie Kotangentenlänge \(t\).
  Primärquellen 10/10, logische Checks 12/12, unabhängiger Verifier
  27/27 und 90/90 Fehlmutationen. Damit ist nur dieser formale Shortcut
  geschlossen; benötigt wird weiterhin ein neuer globaler
  arithmetischer Input. L3, JBOUND und abc bleiben offen; keine
  Prozentänderung. Volltext:
  _proof-notes/MG_AFB_FREY_L3_GLOBAL_CI_DEFECT_SHORTCUT_AUDIT_2026-07-17.md.

- `AFB-FREY-L3-V126-BKM-HYPOTHESES` ist geschlossen. Für jedes
  Der frühere Audit meldete für \(b\ge2\), dass die ursprüngliche v126-Frey-Darstellung sämtliche
  expliziten Voraussetzungen von BKM §6. Die BKM-Augmentation ist nicht
  der separate K2-Lift vorgeschriebenen Typs. Ein fester unverzweigter
  Basiswechsel auf \(\mathcal O=W(\mathbf F_9)\) schließt die
  Eigenwert-im-Restkörper-Annahme, erhält 3-primäre Längen und erweitert
  Fittingideale treuflach. Die damals notierte lokale Partition lautete: `min` bei 2 und
  allen residual verzweigten ungeraden schlechten Orten, `uni` bei allen
  residual unverzweigten multiplikativen Orten; insbesondere
  \(2,41\in\Sigma_{\min}\) und \(521,q_b\in\Sigma_{\mathrm{uni}}\).
  Am Ort 2 greift korrigiert die absolute lokale Reduzibilität als dritte
  BKM-Minimalstellenalternative; die globale absolute Irreduzibilität
  folgt aus dem unabhängigen v126-Bildsatz.
  Audit 20/20, sieben Spezialisierungen, 81/81 Matrizen über
  \(\mathbf F_3\); unabhängiger Verifier 18/18 und 50/50
  Fehlmutationen. Der neue Nakayama-/Lokaltypecheck öffnet diesen Schluss
  am Zweierort wieder: `R_min` parametrisiert nach Normalisierung
  unramifizierte Lifts, der Frey-Punkt ist aber Tate-Steinberg.
  Offen bleibt die globale adjungierte Selmer-Fitting-Obergrenze; keine
  Prozentänderung. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_V126_BKM_HYPOTHESES_2026-07-17.md`.
- AFB-FREY-L3-ADDITIVE2-POITOU-TATE-BRIDGE ist nach dem neuen
  residualen Urbild-Typecheck erneut **offen**. Abgelöst bleiben die
  Aussagen `H¹=0`, `L₂=0` und
  „Poitou–Tate-Lokalisierungsterm null“; residual gelten die Dimensionen
  `3`, `1`, `1`. Die unramifizierte Gerade `<u₂>` ist jedoch nicht das
  IKM-Urbild am Frey-Punkt; dieses ist `<P₂(v_−)>`. Der richtige lokale
  Ring und sein Fittingexponent müssen neu gebunden werden. Die globale
  Selmer-Fitting-Obergrenze, L3, JBOUND und abc bleiben offen. Keine
  Prozentänderung.
  Volltext:
  _proof-notes/MG_AFB_FREY_L3_ADDITIVE2_POITOU_TATE_BRIDGE_2026-07-17.md.
- `AFB-FREY-L3-LOCAL-CONDITION-SELECTION` ist geschlossen. Für den
  ursprünglichen \(X_0(N)\)-/Old-New-Kongruenz- und Tamagawaweg wählt IKM
  an den ungeraden Niveauprimstellen \(R^{\mathrm{uni}}\);
  \(R^{\varphi\text{-}\mathrm{uni}}\) ist die eigenwertmarkierte
  Voll-Hecke-Variante, während die reine Steinberg-Komponente zum anderen
  \(D\)-Globalproblem gehört. Der korrigierte Koeffizientenvertrag trennt
  die volle endliche Augmentationstangente
  \(L^{\mathrm{uni}}_{q,m}\subset
  H^1(\mathbf Q_q,\operatorname{Ad}^0(E[3^m]))\) und ihr endliches
  Orthogonalkomplement von der IKM-Bloch–Kato-Bedingung. Letztere ist das
  Bild des teilbaren Anteils der dualen integralen Kotangente; die
  endliche Kotangententorsion bleibt ein lokaler Fittingfaktor. Am
  v126-Typprim hat
  der unverdrehte Deformationsquotient Länge \(\min(m,b)\), der primale
  AFB-Lokalquotient aber Länge zwei; der Tamagawa-Exponent bleibt eins.
  Generator 21/21 auf 53 Profilen, unabhängiger Verifier 17/17 und 69/69
  Fehlmutationen. Die damals offene additive 2-adische Erweiterung und
  das globale Poitou–Tate-/Fitting-Theoremschema waren durch den
  vorstehenden Folgeaudit als geschlossen notiert, sind durch den
  neuesten Nakayama-/Zweierort-Typecheck aber wieder geöffnet.
  Die globale Selmer-Obergrenze, L3, JBOUND und abc bleiben offen. Keine
  Prozentänderung. Volltext:
  `_proof-notes/MG_AFB_FREY_L3_LOCAL_CONDITION_SELECTION_2026-07-17.md`.
- Der v126/q=3-Lokalbedingungs-Typecheck ist fail-closed abgeschlossen.
  Residual ist der unramifizierte Minimalraum die Frobenius-Diagonallinie,
  die feste Frey–Steinberg-Komponente dagegen die obere Trägheitslinie;
  die unipotente Vereinigung spannt beide. Für
  \(M_m=\operatorname{Ad}^0(E_b[3^m])\) ergeben IKM Satz 5.13 und die
  direkte Tangentenrechnung exakt: reine Steinberg-Bedingung Länge eins
  und Quotient \(\min(m,b)+1\); unipotente Vereinigungsbedingung Länge
  zwei und Quotient \(\min(m,b)\). Zugleich ist die reine
  Steinberg-Kotangententorsion null, die unipotente Kotangententorsion
  eins, der adjungierte Tamagawa-Exponent eins und die unnormalisierte
  divisible lokale Kotorsionslänge \(b+1\). Der Character-Term wird also
  im Eulerfaktor normalisiert, verschwindet aber nicht aus der rohen
  lokalen Kohomologie. Generator 25/25, direkte Restzählung
  \(|Z^1|=3^5,|B^1|=3^2,|H^1|=3^3\), unabhängiger Verifier 14/14 und
  63/63 Fehlmutationen. Der Folgeaudit wählt für den ursprünglichen
  modularen AFB-Weg \(R^{\mathrm{uni}}\) und fixiert die
  Tate-duale Koeffizientenkonvention; globale Kerne, L3, JBOUND und abc
  bleiben offen. Keine Prozentänderung. Ausführlich:
  _proof-notes/MG_AFB_FREY_L3_V126_Q3_LOCAL_CONDITION_TYPECHECK_2026-07-17.md.
- Kein `abc`-Beweis und kein Upload-Claim.
- Der feste kleine Koeffizientenprim `3` macht den v126-Lokalvollraum
  nicht sublogarithmisch. Die integrale Tate-Normalform liefert für jede
  Tiefe `m` am variablen Typprim exakt
  `length H¹(Q_{q_b},Ad⁰(E_b[3^m]))=min(m,b)+2min(m,1)`, also stabile
  Länge `b+2`; an `41` ist die stabile Länge eins. Für
  `N(E_b)=2⁴rad_odd(s_b(s_b+1))` gilt `N(E_b)≤Cq_b⁴`. Wählt man ab
  `b≥3` den kleinsten Primwert der v126-CRT-Klasse, gibt Xylouris
  `log N(E_b)≤(518/25)b log 3+O(1)` und damit
  `liminf full-local-H¹-weight/log N≥25/518`. Die frühere `B_23`-Hülle
  bleibt als Tamagawa-/Monodromiehülle gültig, erfasst aber den wachsenden
  Character-Term `v₃(q_b²−1)=b` nicht. Generator `22/22`, 24 direkte
  Ringzählungen, unabhängiger Verifier `15/15`, `55/55` Fehlmutationen.
  Negativ geschlossen ist nur
  `V126-Q3-SMALL-COEFFICIENT-FULL-LOCAL-H1-OLOGN-SHORTCUT`; der
  beiden zulässigen v126-Augmentationstangentenquotienten sind inzwischen
  exakt berechnet; der Folgeaudit wählt nun \(R^{\mathrm{uni}}\) für das
  L3-Skelett. Offen bleiben alle globalen Selmerkerne. Keine
  Prozentänderung. Ausführlich:
  `_proof-notes/MG_AFB_FREY_L3_V126_Q3_EXCEPTION_DEPTH_2026-07-17.md`.
- Der naheliegende Transfer der bestätigten K2-v126-Spurtiefe in eine
  wachsende L3-Selmerlänge ist negativ geschlossen. Der K2-Zeuge lebt in
  der Loewy-Filtration von `R_Σ_b/3` und eines ramifizierten
  Charakteristik-0-Quotienten; L3 verlangt dagegen die augmentierte
  Fitting-/Selmerlänge der ursprünglichen Frey-Komponente. Am variablen
  Typprim `q_b` ergeben direkte `Ad⁰(F₃²)`-Rechnungen
  `(dim H⁰,dim H⁰(1),dim H¹)=(1,2,3)`; zugleich gelten sowohl
  `3|q_b²−1` als auch `3|v_{q_b}(Δ_min)=6`. An `41` gilt das Profil
  `(0,1,1)` und ebenfalls die Character-Ausnahme. Die Familie ist daher
  kein sauberer L3-Kandidat. Scharf zeigt
  `B_L=Z₃[x]/(x^L−3x)`: `D_tr(B_L/3)=L→∞`, aber an der Augmentation
  `x↦0` haben sowohl `I/I²` als auch der Kongruenzmodul konstant Länge
  eins, selbst mit `R=T` und treuer Wirkung. Somit ist nur
  `K2-TRACE-DEPTH-TO-L3-SELMER-LENGTH-SHORTCUT` negativ geschlossen;
  eine neue arithmetische Augmentations-/Fitting-Brücke bleibt möglich.
  Generator `33/33`, unabhängiger Verifier `20/20`, 21 direkte
  Gegenmodelle und `41/41` Fehlmutationen. Clean-Masse, Ausnahme-Tiefe,
  L3, JBOUND und `abc` bleiben offen; keine Prozentänderung. Ausführlich:
  `_proof-notes/MG_AFB_FREY_L3_K2_TO_SELMER_TRANSFER_2026-07-17.md`.
- Der vollständige vorhandene 41-Fälle-Crosswalk für das globale saubere
  L3-Restgate ist klassifiziert. Genau fünf Fälle besitzen einen externen
  Modulargradprimfaktor `q≥5`; davon sind `494/17` und `2064/5` lokal
  sauber und theorem-matched. Direkte lokale Vollzählungen geben am
  gesamten Originalsupport jeweils `H¹=0`, während die vorhandenen
  Wiles-Brücken auf `F₁₇[t]/(t²)` beziehungsweise `F₅[t]/(t²)` einen
  nichttrivialen globalen Tangentialvektor liefern. Wegen der
  Einheitskorrekturen `2²−1=3 mod 17` und `3²−1=3 mod 5` stimmen
  Wiles-`Se` und die projektinterne endliche Bedingung in Tiefe eins
  überein. Daher gelten zusätzlich zum Reyssat-Anker exakt
  `D_{17,1}=R_{17,1}≠0` und `D_{5,1}=R_{5,1}≠0`. Nun sind drei feste
  saubere unsichtbare globale Kernanker zertifiziert. Generator `35/35`,
  unabhängiger Verifier `21/21`, sechs direkte lokale Vollzählungen und
  `35/35` Fehlmutationen. Das Massengate bleibt mangels wachsender Familie
  oder uniformer Obergrenze offen; keine Prozentänderung. Ausführlich:
  `_proof-notes/MG_AFB_FREY_L3_CLEAN_INVISIBLE_KERNEL_CENSUS_2026-07-17.md`.
- Auch der tatsächliche multiplikative Minimalquotient kann nicht
  `o(log N)` sein. Im projektinternen Fixed-Support-Ziel ist
  `M_q^*=Ad⁰`; Calegari–Geraghtys minimale Lokalbedingung lautet
  `L^*_{p,q,1}=H¹(G_p/I_p,(Ad⁰(E[q]))^{I_p})`. Für `q|p−1` und
  `q∤v_p(Δ_min)` ist diese Bedingung eindimensional, während der volle
  lokale Raum Dimension zwei hat. Daher besitzt `H¹/L^*` exakt Dimension
  eins. Auf der Linnik-Familie `E_{1,p(q)}` trägt schon dieser Quotient
  `log q`, während `log N≤(259/25)log q+O(1)`; somit
  `liminf quotient-weight/log N≥25/259`. Generator `31/31` auf 48
  Spezialisierungen und 124 Frobeniusparameterfällen; unabhängiger
  Verifier `23/23`, 36 vollständige lokale Zählungen und `73/73`
  Fehlmutationen. Negativ geschlossen ist nur
  `FREY-MULTIPLICATIVE-LOCAL-CONDITION-QUOTIENT-SHARP-PAYMENT`; Bild und
  Kern der globalen Lokalisierungsabbildung, Clean-Masse, L3, JBOUND und
  `abc` bleiben offen. Keine Prozentänderung. Ausführlich:
  `_proof-notes/MG_AFB_FREY_L3_MULTIPLICATIVE_LOCAL_QUOTIENT_NOGO_2026-07-17.md`.
- Die kombinierte multiplikative Vollraumhülle kann nicht `o(log N)` sein.
  Schon auf `E_{1,p}:y²=x(x−1)(x+p)` ist ihr einzelner Ortssummand
  mindestens `2log(p−1)`, während `N(E_{1,p})<64p²`; damit ist die
  angezeigte Hülle selbst von Größenordnung `log N`. Stärker: Ist `p(q)`
  die kleinste Primzahl `1 mod q`, so gibt Xylouris
  `p(q)≤Cq^(259/50)`. Der externe Koeffizientenprim `q` erzeugt am Ort
  `p(q)` bereits in Tiefe eins die exakte volle lokale Länge `2`. Daher
  gilt entlang dieser Frey-Familie
  `liminf full-local-H¹-weight/log N≥50/259`. Somit ist auch jeder
  `o(log N)`-Ersatz negativ geschlossen, der weiterhin den gesamten
  lokalen `H¹`-Raum bezahlt. Der damals offene kleinere Quotient nach
  Abzug der tatsächlichen dualen minimalen Lokalbedingung ist durch den
  vorstehenden Folgeaudit ebenfalls negativ geschlossen; offen bleibt der
  globale Kern. Generator `25/25` auf 48 Spezialisierungen,
  Verifier `18/18`, 36 direkte Kernzählungen, Fehlmutationen `67/67`.
  Keine Prozentänderung. Ausführlich:
  `_proof-notes/MG_AFB_FREY_L3_MULTIPLICATIVE_ENVELOPE_NOGO_2026-07-17.md`.
- Das lokale Gate `FREY-ADDITIVE-LOCAL-TARGET-DEPTH` ist für den
  kanonisch Diamond–Kramer-normalisierten primitiven Frey-Vertreter mit
  voller rationaler 2-Torsion geschlossen. Mit `k=v₂(B)` gilt: Für
  `k=1,2,3` ist die Trägheit auf `E[q]` absolut irreduzibel und
  `H¹(Q₂,Ad⁰(E[q^m]))=0` in jeder Tiefe; `k=4` ist nach dem expliziten
  Modellwechsel gut und gehört nicht in die relaxierte schlechte Stütze;
  `k≥5` ist multiplikativ mit
  `length H¹=2min(m,v_q(2k−8))`. Der Guard ist wesentlich: Würde man den
  guten `k=4`-Ort trotzdem voll relaxieren, entstünde tatsächlich die
  unbeschränkte Linie `length H¹=m`. Generator `18/18` mit 512
  Restklassen, 72 Kohomologieprofilen und 195 Tate-Fällen; unabhängiger
  Verifier `16/16`, 14 direkte Kernzählungen, Fehlmutationen `59/59`.
  Die damals offene `o(log N)`-Asymptotik der kombinierten
  Vollraumhülle ist durch den vorstehenden Gegenast negativ geschlossen;
  der schärfere lokale Bedingungsquotient ist durch den vorstehenden
  Folgeaudit als `o(log N)`-Zahlungsweg negativ geschlossen; beide
  globalen Kern-/Massegates bleiben offen.
  Keine Prozentänderung. Ausführlich:
  `_proof-notes/MG_AFB_FREY_L3_ADDITIVE_FREY2_LOCAL_DEPTH_2026-07-17.md`.
- Auch der resonante multiplikative Fall `q|r−1` besitzt keinen
  unbeschränkten vertikalen lokalen Korang. In der allgemeinen
  Tate-Kummer-Normalform `F_u=[[r,u],[0,1]]` enthalten die
  Invariantengleichungen in `Ad⁰` und `Ad⁰(1)` unabhängig von `u`
  3×3-Minoren der Bewertung
  `2v_q(v_r(Δ_min))+v_q(r−1)`. Daher gilt für jede Tiefe mit
  `s=v_q(v_r(Δ_min))`, `d=v_q(r−1)` die gleichmäßige Schranke
  `length H¹≤4s+2d`; für `s=0` sogar exakt
  `length H¹=2min(m,d)`. Gemeinsam mit der nichtresonanten Formel ist die
  gesamte ungerade multiplikative lokale Kohomologie auf
  `log(r+1)+2log(r−1)+4log(v_r(Δ_min))` pro Stelle reduziert. Die
  Vollraum- und Minimalquotienten-`o(log N)`-Wege sind durch die beiden
  vorstehenden Gegenäste inzwischen negativ geschlossen. Beim
  Reyssat-Anker hat der einzige Resonanzfall `(23,11)` exakt Länge `2`;
  die vollständigen ungeraden multiplikativen Längen sind damit `5` bei
  `q=5` und `3` bei `q=11`. Generator `16/16` mit 516 Ringfällen,
  unabhängiger Verifier `14/14`, Fehlmutationen `52/52`. Offen bleiben die
  Asymptotik der Hülle, globale Ausnahme-Kerne und die unsichtbare
  Clean-Masse. Die damals noch offene additive lokale Tiefe ist durch den
  vorstehenden normalisierten Folgeaudit geschlossen. Keine
  Prozentänderung. Ausführlich:
  `_proof-notes/MG_AFB_FREY_L3_RESONANT_MULTIPLICATIVE_EXCEPTION_DEPTH_2026-07-17.md`.
- Der nichtresonante Teil des exzeptionellen L3-Lokalasts ist jetzt exakt
  bezahlt. Für jede ungerade multiplikative Stelle `r`, jeden externen
  Koeffizientenprim `q≥5` mit `q∤r−1` und jede Tiefe `m` gilt mit
  `s_m=min(m,v_q(v_r(Δ_min)))` und
  `d_m=min(m,v_q(r²−1))` exakt
  `length H¹(Q_r,Ad⁰(E[q^m]))=d_m+2s_m`. Die Rechnung folgt direkt aus
  der integralen Tate-Normalform: In `Ad⁰` hat der Invariantenraum Länge
  `s_m`, nach Tate-Twist Länge `s_m+d_m`; lokale Euler-Charakteristik und
  Tate-Dualität liefern die Formel. Damit ist jeder lokale
  Bedingungsquotient dieses Astes stabil durch
  `v_q(r+1)+2v_q(v_r(Δ_min))` beschränkt und gewichtet durch
  `log(r+1)+2log(v_r(Δ_min))` bezahlt. Beim Reyssat-Anker beträgt das
  nichtresonante volle ungerade Budget Länge `5` bei `q=5` und Länge `1`
  bei `q=11`; `(r,q)=(23,11)` bleibt als Resonanzfall ausgeschlossen.
  Generator `18/18` mit 36 direkten Ringzählungen, unabhängiger Verifier
  `14/14`, Fehlmutationen `54/54`. Geschlossen ist nur
  `FREY-NONRESONANT-MULTIPLICATIVE-LOCAL-TARGET-DEPTH`; Resonanz,
  additive Stellen, globale Ausnahme-Kerne und die unsichtbare Clean-Masse
  bleiben offen. Keine Prozentänderung. Ausführlich:
  `_proof-notes/MG_AFB_FREY_L3_NONRESONANT_MULTIPLICATIVE_EXCEPTION_DEPTH_2026-07-17.md`.
- Der Folgeaudit zum generischen externen Ast zeigt theorematisch: Für eine
  nichtgespaltene multiplikative Stelle bleibt in `Ad⁰` unter der Trägheit
  nur die obere Nilpotentenlinie; Frobenius wirkt darauf mit `r`, nach
  Tate-Twist mit `r²`. Aus `q∤r²−1` und
  `q∤v_r(Δ_min)` folgt daher `H¹(Q_r,Ad⁰(E[q]))=0`. Sind auch alle
  additiven Stellen separat durch `H⁰=H⁰(1)=0` zertifiziert, ist der volle
  Originalsupport-Zielraum in jeder Tiefe null und
  `D_{q,m}=R_{q,m}`. Der additive Ast ist nicht automatisch sauber;
  `2064/3` mit Profil `(1,2,3)` bleibt die gebundene Gegenkontrolle.
  Reyssat/3863 liegt außerhalb der ungeraden Ausnahmemenge `{5,11}` und
  liefert dennoch `D_{3863,1}≠0`: Eine echte globale Klasse kann am
  gesamten Originalsupport unsichtbar sein. Damit ist positiver lokaler
  Rang als Mechanismus auf dem sauberen Ast negativ geschlossen. Das alte
  Familiengate bleibt offen, nun exakt gespalten in
  `FREY-CLEAN-EXTERNAL-INVISIBLE-GLOBAL-ADJOINT-SELMER-MASS` und
  `FREY-EXCEPTIONAL-LOCAL-RANK-AND-KERNEL-DEPTH`. Generator `17/17`,
  Verifier `12/12`, Fehlmutationen `45/45`; keine Prozentänderung.
  Ausführlich:
  `_proof-notes/MG_AFB_FREY_L3_GENERIC_EXTERNAL_INVISIBLE_KERNEL_2026-07-17.md`.
- Der globale Reyssat-Folgeaudit schließt das feste q=3863-Gate positiv.
  Die L3-Koeffizientenorientierung stimmt mit Wiles' Spur-null-Modul
  `W=Ad⁰(ρ)` überein. Das volle Restbild `GL₂(F₃₈₆₃)`, die
  Taylor–Wiles-Irreduzibilität und das bereits bewiesene lokale
  `H¹=0` an `2,3,23,109` erfüllen Theorem 3.3 mit vier Stellen vom Typ
  `(C)`. Bei `3863` gilt `a_q=-24` und
  `α²−1≡575≠0 mod 3863`; Wiles' Indexformeln zwingen deshalb die
  ordentliche `Se`- und die projektinterne Bloch–Kato-Bedingung in jeder
  Tiefe zur Gleichheit. Der primitive New-Support macht das Wiles-Ideal
  `η_{D,f}` nichtinvertierbar, der skalare adjungierte Summand ist null,
  und somit `R_{3863,1}≠0`. Da der vollständige Fixed-Support-Zielraum
  bereits null ist, folgt exakt
  `D_{3863,1}=R_{3863,1}≠0` und
  `dim_F3863 D_{3863,1}≥1`. Generator `19/19`, unabhängiger Verifier
  `13/13`, Fehlmutationen `41/41`. Dies ist nur eine feste positive
  Kalibrierung; die familienuniforme gewichtete Kernschranke bleibt offen,
  kein JBOUND-Schluss und keine Prozentänderung. Ausführlich:
  `_proof-notes/MG_AFB_FREY_L3_REYSSAT_Q3863_GLOBAL_CLASS_2026-07-17.md`.
  Der vorgelagerte lokale Nullrangnachweis bleibt dokumentiert in
  `_proof-notes/MG_AFB_FREY_L3_REYSSAT_Q3863_LOCALIZATION_2026-07-17.md`.
- Der nächste `AFB-FREY-L3`-Primärquellen-Audit schließt auch die
  Standardshortcuts über Unobstruiertheit und Hilfsprimstellen negativ.
  Weston lässt für jede feste quadratfreie Neuform `Cong(f)` ausdrücklich
  als globale Ausnahmemenge stehen; ihre familienweite gewichtete Tiefe ist
  gerade unbeschränkt. Khare–Ramakrishna töten Dual-Selmer durch
  klassenabhängig gewählte neue Primstellen außerhalb des ursprünglichen
  Trägers; die minimale Anzahl bezahlt mindestens die anfängliche duale
  Dimension. Dieser Audit bezeichnete das Restgate noch als
  `FREY-FIXED-SUPPORT-DUAL-SELMER-RANK-EXPANSION`. Der spätere lokale
  Nullrangaudit hat es präziser in die unsichtbare globale Clean-Masse und
  den exzeptionellen lokalen Rang-/Kernast aufgespalten. Generator
  `9/9`, Verifier `14/14`, Fehlmutationen `37/37`. Kein JBOUND-Schluss und
  keine Prozentänderung. Ausführlich:
  `_proof-notes/MG_AFB_FREY_L3_UNOBSTRUCTEDNESS_SHORTCUT_AUDIT_2026-07-17.md`.
- Der Primärquellen-Audit zu `IKM-GLOBAL-SELMER` schließt die drei
  naheliegenden Standardabkürzungen negativ. Loeffler–Zerbes liefert eine
  obere Iwasawa-Teilbarkeit nur durch `p^t·L_p(ad f)^cy`; damit bleiben
  globale adjungierte L-Funktion, `p^t`, Spezialisierung und
  Lokalbedingungsvergleich unbezahlt. Fong Satz 4.26 liefert eine **untere**
  Selmerschranke und zudem einen CM-Feld-Satzrahmen. Kim
  arXiv:2403.01500v6 identifiziert die Selmerlänge unter
  semistabilen/minimalen Voraussetzungen mit dem Modulargrad; der aktive
  Reyssat-Anker ist bei `2` additiv. Generator `8/8`, Verifier `13/13`,
  Fehlmutationen `31/31`. Nicht ausgeschlossen ist ein neuer
  Frey-spezifischer Satz: `AFB-FREY-L3` bleibt offen und ist durch den
  Folgeaudit auf Fixed-Support-Rangexpansion reduziert. Kein JBOUND-Schluss
  und keine Prozentänderung. Ausführlich:
  `_proof-notes/MG_PHASE4_IKM_GLOBAL_SELMER_SHORTCUT_AUDIT_2026-07-17.md`.
- Der exakte IKM-Primärquellenabgleich ist abgeschlossen. Satz 6.3
  faktorisiert das Kongruenzideal einer Gewicht-2-Neuform quadratfreien
  Niveaus `N=DΣ` in den globalen adjungierten Bloch–Kato-Selmerfaktor und
  explizite lokale `m_q,n_q`-Faktoren. Das ist eine Gleichheit, aber keine
  automatische obere Schranke. Der aktive Reyssat-Leiter
  `240672=2^5·3·23·109` mit additivem Typ `III` bei `2` liegt außerhalb
  des wörtlichen Satzrahmens. Offen bleiben daher vier echte Gates:
  additive/Hochpotenz-Lokalerweiterung samt Patching und `R=T`, globale
  Selmerkontrolle, uniforme Zahlung der lokalen Faktoren und die richtige
  Idealrichtung. Audit `12/12`, Fehlmutationen `22/22`; freigegeben ist
  nur die quadratfreie Faktorisierungsschablone. Kein JBOUND-Schluss und
  keine Prozentänderung. Ausführlich:
  `_proof-notes/MG_PHASE4_IKM_CONGRUENCE_IDEAL_THEOREM_MATCH_AUDIT_2026-07-17.md`.
- Der verifizierte Anhang v126 schließt die Frey-spezifische K2-Frage
  negativ, ohne die wegen des aktiven v119-Zweigs kanonische Registry v118
  umzuschreiben. Für jedes `b≥2` liefert eine reparierte primitive
  Frey-Familie volles Restbild `GL₂(F₃)` und gute supersinguläre Reduktion
  bei `3`. Gees Satz erzeugt einen modularen Gewicht‑2-Lift mit
  vorgeschriebenem `3^b`-Trägheitstyp an `q_b`; Diamonds Theorem 6.1
  identifiziert den Typ-`Σ_b`-Ring über `Z₃` mit der Hecke-Algebra. Der
  Parameter `u_b=ζ+ζ⁻¹−2` liegt durch Gute-Spuren-Dichtheit in der
  globalen Frobeniusspuralgebra und hat modulo drei exakte
  Nilpotenzordnung `3^(b−1)`. Daher ist `D_tr` unbeschränkt und die
  uniforme K2-Schranke falsch. Verifier `21/21`, Fehlmutationen `26/26`;
  v126a schließt den lokalen Tate–Kummer-Vergleich zusätzlich mit
  `15/15` Prüfungen und `18/18` Fehlmutationen: `q_b≡−1 mod 3` macht die
  Einheitengruppe 3-divisibel, Typ `I6` spaltet residual, Typ `I2` bei
  `41` liefert die Transvektion. Die v126-Aussage ändert sich nicht.
  Das unabhängige Fable‑5-Review ist inzwischen mit sieben bestandenen
  feindlichen Prüfpunkten bestätigend abgeschlossen; es trägt
  `K2: NEGATIV GESCHLOSSEN` und verlangt keine Reparatur. Kein JBOUND- oder
  abc-Schluss; DAG, Gewicht und 15/35 unverändert. Reviewvolltext:
  `_proof-notes/REVIEW_CLAUDE_K2_V126_2026-07-17.md`. Ausführlich:
  `_proof-notes/MG_K2_PRESCRIBED_TYPE_GLOBAL_SURVIVAL_V126_2026-07-17.md`.
  Lokale Härtung:
  `_proof-notes/MG_K2_V126_TATE_KUMMER_HARDENING_2026-07-17.md`.
- Registry v118 bewahrt Registry v117 und DAG v13 payloadgenau. Für
  `E=8592q2` ist `E[5]` surjektiv; BCDT liefert residuale Modularität, und
  die Einschränkung auf `Q(√5)` ist absolut irreduzibel. Bei `3` liegt
  splittend multiplikative Reduktion `I₁₀` vor. Weil `5|10`, ist die
  Restdarstellung dort unverzweigt, während der Lift Steinberg-Monodromie
  trägt. Diamonds nichtminimaler Satz mit `Σ={3}` liefert daher die Brücke
  vom residualen Leiter `2864=2⁴·179` zum Zielniveau `8592`. Der Träger ist
  3-alt. Ein erster Vollraumlauf mit `W₃=-1` und `U₃=1` war überbestimmt
  und wurde vor jeder Tiefeninterpretation fail-closed gebunden. Die
  verifizierte Korrektur benutzt `W₁₆=-1`, `W₁₇₉=+1`, generalisiertes
  `U₃=1` und keinen `W₃`-Projektor. Im vollen 1.429-dimensionalen
  mod‑5-Kuspidalraum ist der Primärblock dreidimensional, die Zielkomponente
  zweidimensional und die unital erzeugte Spurzielalgebra
  `F_5[t]/(t²)` mit Profil `[2,1,0]`. Deshalb gilt nur
  `D_tr(8592/5)≥2`, nicht exakt. Freeze 17/13, Brücke 23/16,
  Zielkorrektur 13/12, Matrix 23/15, Tiefe 16/13 und Registry v118 21/28
  sind grün. Kein `L≥4`; vier lokale Zeilen bleiben offen. Gewicht, DAG
  und 15/35 unverändert. Ausführlich:
  `_proof-notes/MG_K2_8592_5_DIAMOND_NONMINIMAL_KAMPAGNE_V118_2026-07-16.md`.
- Registry v117 bewahrt Registry v116 und DAG v13 payloadgenau. Für
  `1248/3`, `168/3`, `354/3`, `6384/3` war das v116-Gate zu streng:
  Wiles `(1.2)` verlangt keine verzweigte residuale Erweiterungsklasse,
  sondern erlaubt die halbeinfache ordinary Einschränkung mit verschiedenen
  Charakteren `omega` und `1`. Der passende festdeterminantige Typ ist
  `Se`; Wiles `(2.24)` gibt `tau=1` und damit `M=M_0·3=N`. Zusammen mit den
  bereits grünen Außenprimstellen, residualer Modularität und absoluter
  Irreduzibilität über `Q(sqrt(-3))` greift Satz 3.3 und liefert `R_D≅T_D`.
  Technisch werden alle Operatoren in die kanonische Integralstruktur des
  Newspace transportiert; die Atkin–Lehner-Zeichenteile sind dort
  3-integrale direkte Summanden. Alle 96 festen guten Spurabweichungen sind
  vollständig berechnet. Jeder simultane Primärblock ist eindimensional,
  jede unital erzeugte Zielalgebra ist `F_3`, jedes Modulprofil `[1,0]` und
  jede Loewy-Länge eins. Amendment 16/14, Brücke 17/14, Matrix 13/15, Tiefe
  15/18 und Registry v117 23/32 sind grün. Es gibt kein `L≥4` und keine neue
  nichttriviale Quelltiefenuntergrenze. Fünf lokale Zeilen bleiben offen;
  Gewicht, DAG und 15/35 unverändert. Ausführlich:
  `_proof-notes/MG_K2_RESIDUAL_PRIME_ORDINARY_KAMPAGNE_V117_2026-07-16.md`.
- Registry v116 bewahrt Registry v115 und DAG v13 payloadgenau. Der
  outcome-blinde Zusatz bindet alle 13 v115-Brücken-nichtgrünen Zeilen und
  klassifiziert ihre lokalen Pakete vor jeder neuen Matrix. Genau
  `1120/3`, `1560/3`, `1704/3`, `264/3` sind über
  Diamond–Kramer/Wiles Typ `(C)` bei `2` theorematisch grün. Für `2064/3`
  liefert die Tate-Adjungiertenkohomologie dagegen die Dimensionen
  `(1,2,3)`, also keinen Standardtyp `(A)`, `(B)` oder `(C)`. Die vier
  festen Spurquotienten sind dreimal `F_3[t]/(t²)` und für `1704/3`
  `F_3[t]/(t³)`. Damit folgt `D_tr(1704/3)≥3`, aber ohne Quellobergrenze
  keine Exaktheit; `L≥4` tritt nicht auf. Ergänzungsprüfer 17/15,
  Brückenprüfer 17/17, Matrixprüfer 11/14, Tiefenprüfer 10/14 und Registry
  v116 23/30 sind grün. Neun lokale Brücken bleiben offen; Gewicht, DAG und
  15/35 unverändert. Ausführlich:
  `_proof-notes/MG_K2_L4_ADDITIVE_TYPEC_KAMPAGNE_V116_2026-07-16.md`.
- Registry v115 bewahrt Registry v114 und DAG v13 payloadgenau. Das
  outcome-blinde Manifest bindet vor jeder neuen Messung alle 21 ungeraden
  Modulargradpaare des 41-Kurven-Panels, entfernt vier v102-Überlappungen
  und hält 17 neue Kandidaten mit je 24 festen guten Primzahlen fest. Der
  vorab verifizierte minimale Wiles-Type-`(A)`-Audit gibt genau
  `141/3`, `205/3`, `435/3`, `4326/3` frei. Die Spurquotienten sind
  dreimal `F_3[t]/(t²)` und bei `435/3` einmal `F_3[t]/(t³)`; damit
  `D_tr(435/3)≥3`, aber ohne Quellobergrenze keine Exaktheit. Die
  vollständige Kampagne findet kein `L≥4`; 13 Brücken-nichtgrüne Zeilen
  bleiben ungemessen. Manifestprüfer 21/12, Brückenprüfer 11/10,
  Matrixprüfer 10/14, Tiefenprüfer 10/13 und Registry v115 23/32 sind
  grün. Gewicht, DAG und 15/35 bleiben unverändert. Ausführlich:
  `_proof-notes/MG_K2_L4_CREMONA_KAMPAGNE_V115_2026-07-16.md`.
- Registry v114 bewahrt Registry v113 und DAG v13 payloadgenau. Die zwei
  Leiter‑240‑Zweige entsprechen den Paaren `([3],[10])` und `([2],[10])`;
  die fehlende Quotientenklasse wird durch `[5]⊗[10]` repräsentiert. Das
  explizite `3`‑Isogeniepaar `400c1↔400c2` hat genau `([5],[10])`, Leiter
  `400=2^4·5^2`, gute ordinary Reduktion bei `3` und `a_3=-1`. Es liefert
  daher einen charakteristisch‑null `Z_3`‑Punkt derselben globalen Quelle.
  Die Spurunterschiedsmatrix der vier Punkte bei `7,13,31` hat Determinante
  `2 mod 3`; ihre geschlossene Ordnung besitzt Spezialfaser
  `F_3[e_1,e_2,e_3]/(e_i e_j)` und sieht den gesamten Tangentialraum.
  Audit 47/47, Sidecar‑Verifier 33/33 mit 41/41 Fehlmutationen und Registry
  v114 28/28 mit 37/37 Fehlmutationen sind grün. Der neue Zweig gehört
  nicht zum Leiter‑240‑Heckeziel, und die Spezialfasertiefe bleibt zwei.
  Das gleichcharakteristische Massey‑Problem bleibt als höhere
  Ringstrukturfrage offen; kein `D_tr≥3`, kein `L≥4`, keine Gewichts‑ oder
  Prozentänderung. Ausführlich:
  `_proof-notes/MG_K2_FREY_n240_ordinary_fourth_source_branch_2026-07-16.md`.
- Registry v113 bewahrt Registry v112 und DAG v13 payloadgenau. Für den
  engen ordinary Quotienten `R_ps^ord` ist nach Twist auf `omega⊕1` der
  volle Kummer-Selmerfaktor dreidimensional mit Basis `[2],[3],[5]`; der
  lokal bei `3` triviale Gegenfaktor ist die Gerade `<[10]>`. Der
  diagonale ordinary Feste-Determinanten-Tangentialraum verschwindet.
  Poitou–Tate ergibt aus lokaler Tate-Dualität und der injektiven
  Kummerlokalisierung `H²(G_Q,{2,3,5},F_3)=0`. Die
  quadratnullwertige GMA mit `c=[10]`, `c|G_3=0` und
  `dF=B cup c`, `F|I_3=0` realisiert alle drei Tensor-Richtungen ordinary.
  Daher gilt exakt `dim_F3 t(R_ps^ord/3)=3`. Die Drei-Punkt-Spezialfaser
  aus v112 hat Tangentialdimension zwei; genau eine Quellrichtung bleibt
  dort unsichtbar. Audit 43/43, Sidecar-Verifier 30/30 mit 37/37
  Fehlmutationen und Registry v113 27/27 mit 42/42 Fehlmutationen sind
  grün. Diese erste Ordnung allein lieferte noch keinen vierten
  charakteristisch‑null Zweig; v114 realisiert die offene Klasse durch
  `400c`. Das Massey‑Problem bleibt getrennt offen, und eine Tiefenerhöhung
  folgt weiterhin nicht. Gewicht, DAG und 15/35 bleiben unverändert.
  Ausführlich:
  `_proof-notes/MG_K2_FREY_n240_ordinary_selmer_tangent_2026-07-16.md`.
- Registry v112 bewahrt Registry v111 und DAG v13 payloadgenau. Der engere
  ordinary Quotient `R_ps^ord` besitzt neben `240b` und der Unit‑Root‑
  Stabilisierung von `80b1` den diagonalen Eisenstein‑Punkt
  `(epsilon*chi_minus_1) ⊕ chi_minus_1`. Seine Determinante ist `epsilon`,
  seine ausgezeichnete Restlinie ist `chi_3`, und sein Quotient
  `chi_minus_1` ist an `3` unverzweigt. Die guten Spurtripel
  `tr_7=(4,-2,-8)` und `tr_11=(0,0,-12)` erzeugen exakt die Ordnung
  `B_max={(x,y,z)∈Z_3³:x≡y≡z mod 3}`. Somit besitzt die ordinary Quelle
  einen charakteristische‑Null‑Spurquotienten von Rang mindestens drei;
  ein voller Rang‑zwei‑`R=T`‑Vergleich mit der rein kuspidalen Ordnung ist
  unmöglich. Die Spezialfaser ist jedoch
  `F_3[e_1,e_2]/(e_1,e_2)²`, also quadratnull und von Tiefe zwei. Der
  isolierte `Frob_7`‑Schluss auf `F_3[t]/(t³)` scheitert an der durch
  `Frob_11` aufgedeckten Sättigung. Audit 37/37, Sidecar‑Verifier 25/25 mit
  38/38 Fehlmutationen und Registry v112 26/26 mit 39/39 Fehlmutationen
  sind grün. Kein exakter ordinary Quellrang, kein `L≥4`, keine uniforme
  K2‑Entscheidung und keine Änderung von Gewicht, DAG oder 15/35.
  Ausführlich:
  `_proof-notes/MG_K2_FREY_n240_ordinary_three_branch_trace_order_2026-07-16.md`.
- Registry v111 bewahrt Registry v110 und DAG v13 payloadgenau. Für die in
  K1 verwendete breite `240/3`-Pseudodeformationsquelle konstruiert die
  Iwasawa-Familie
  `chi_3*kappa ⊕ epsilon*chi_3*kappa^(-1)` über `Z_3[[Y]]` einen
  zulässigen Quellpunkt. Die gute Frobeniusspur bei `11` ist modulo drei
  `(1+Y)+2*(1+Y)^(-1)` und besitzt den Einheitenkoeffizienten zwei vor
  `Y`. Daher erzeugt sie `F_3[[Y]]` topologisch und liefert
  `A_ps^tr ->> F_3[[Y]]`. Die breite Spurspezialfaser ist nicht artinsch;
  ihr Maximalideal ist nicht nilpotent und ein endliches `D_tr` existiert
  nicht. Der Brückenbestand besteht nun aus acht exakten endlichen Quellen
  und einer breiten nichtartinschen Quelle. Der getrennte ordinary Quotient
  `R_ps^ord` bleibt offen, weil die Iwasawa-Familie dessen unverzweigte
  lokale Quotientenbedingung verletzt. Audit 29/29, Sidecar-Verifier 18/18
  mit 33/33 Fehlmutationen und Registry v111 23/23 mit 35/35
  Fehlmutationen sind grün. Kein theorem-matched K2-Gegenbeispiel, kein
  `L≥4`-Hecke-Ziel, keine Uniformität und keine Änderung von Gewicht, DAG
  oder 15/35. Ausführlich:
  `_proof-notes/MG_K2_FREY_n240_pseudodeformation_iwasawa_obstruction_2026-07-16.md`.
- Registry v110 bewahrt Registry v109 und DAG v13 payloadgenau. Für die
  bislang nur unteren Fälle `590/3`, `1961/3`, `1961/19` und `1056/5`
  bestimmt die outcome-blinde lokale Primauflösung die vollständige
  Charakteristik-null-Zweiggradmasse jeweils als `1+1=2`: ein rationaler
  Frey-Zweig und genau ein passender einfacher Begleitzweig. Wegen
  `R_D≅T_D` und der Quellsurjektion auf `F_ell[t]/(t²)` folgt aus
  `2≤rank_O(R_D)=rank_O(T_D)≤2`, dass die Spurunteralgebra die volle
  Spezialfaser ist. Also gilt in allen vier Fällen exakt `D_tr=2`.
  Gemeinsamer Audit 24/24, Sidecar-Verifier 24/36 und Registry v110 21/34
  sind grün. Unter dem damaligen v110-Stand waren acht der neun
  Brückenquellen exakt und `240/3` nur als Untergrenze geführt; v111
  supersediert diese letzte Einordnung. Kein `L≥4`, keine Uniformität und
  keine Änderung von Gewicht, DAG oder 15/35. Ausführlich:
  `_proof-notes/MG_K2_FREY_four_source_rank_squeeze_joint_audit_2026-07-16.md`.
- Registry v109 bewahrt Registry v108 und DAG v13 payloadgenau. Der
  vollständige Neuner-Exaktheitsaudit ergibt vier exakte Spurquellentiefen:
  `D_tr(590/5)=3` sowie `D_tr=2` bei `494/17`, `645/11` und neu `1056/3`.
  Für den neuen Fall binden Wiles `R=T`, der triviale Diamantfaktor, die
  vollständige Charakteristik-null-Stütze `1056d/e`, die integrale
  Dualzahlenordnung und der erzeugende gute Spurwert `T_5-2` unmittelbar
  `A_D^tr≅F_3[t]/(t²)`. Die fünf Fälle `590/3`, `1961/3`, `1961/19`,
  `1056/5` und `240/3` bleiben reine Untergrenzen. Der v94-A∞-Ausschluss
  für Verhältnisordnung zwei wird nicht aufgehoben. Audit 18/18,
  Sidecar-Verifier 19/29 und Registry v109 19/32 grün; kein `L≥4`, keine
  Uniformität und keine Änderung von Gewicht, DAG oder 15/35. Ausführlich:
  `_proof-notes/MG_K2_FREY_nine_source_exactness_audit_2026-07-16.md`.
- Registry v108 bewahrt Registry v107 und DAG v13 payloadgenau. Für den
  einzelnen theorem-matched Fall `590/5` werden die vollständige integrale
  Hecke-Ordnung, Wiles `R=T`, die v94-Spurquellengleichheit und der gute
  Frobeniusgenerator bei drei zusammengesetzt. Es folgt exakt
  `A_D^tr≅F_5[t]/(t³)` und `D_tr=3`. Die minimale eindimensionale
  Wang-Erickson-Präsentation ist `F_5[[x]]/(x³)`: kein quadratischer, aber
  ein nichtverschwindender kubischer Relationsanteil. Evidenzlauf 16/16,
  Sidecar-Verifier 18/30 und Registry v108 19/32 grün; kein neuer
  `L≥4`-Fall, keine Uniformität und keine Änderung von Gewicht, DAG oder
  15/35. Ausführlich:
  `_proof-notes/MG_K2_FREY_n590_exact_source_depth_2026-07-16.md`.
- Registry v104 bewahrt Registry v103, DAG v13, Views, Root-Status und die
  Streaming-Spur unverändert. Der unabhängige v103-Auditfund von zwölf
  geerbten Provenienzabweichungen ist vollständig inventarisiert: fünf
  fehlende Dateien wurden am ursprünglichen Pfad mit exakt gebundenem Hash
  wiederhergestellt, sechs frühere Dateiversionen liegen bytegenau im
  v104-Archiv, und eine frühere zeitgestempelte Stop-Verifier-Serialisierung
  bleibt ausdrücklich nicht wiederhergestellt und fail-closed. Die spätere semantische
  Momentaufnahme wird nicht als Ersatz ausgegeben. Reparaturverifier 21/18
  und Registry v104 25/21 sind grün. Historische Registries und aktive
  Queue-Zustände wurden nicht zurückgeschrieben; Gewicht, DAG, 15/35 und alle
  mathematischen Outcomes bleiben unverändert.
- Registry v103 bewahrt Registry v102 und DAG v13 vollständig und bindet
  ausschließlich die neue nullgewichtete Streaming-Ausführungsspur. Der
  reduced-cusp-Legacy-Lauf erreichte den sicheren Präfix `[2]` mit Dimension
  6912, 2.252.368.562 Byte und SHA‑256
  `5463b993730d0cca7f3713b06ad1a7bbe2f72a41975b73bf914ad0ea37b58cb2`,
  endete aber während der `p=3`-Serialisierung ohne finales Artefakt,
  Exitcode oder mathematisches Outcome. Er steht fail-closed auf
  `finished_unverified` und ist blockiert. Die Ersatzspur schreibt jedes neue
  Sage-Objekt durch direkten `SagePickler.dump` in einen zlib-Strom, führt
  `fsync` aus und benennt die temporäre Datei atomar um; nur der exakt
  hashgebundene Legacy-Präfix darf ohne Byteänderung migrieren. Amendment
  22/25, Mac-Sage-Kontrollen 3/3, Kontrollverifier 17/24, Queue 24/30 und
  Registry v103 28/25 sind grün. Die neue Priorität‑40-Spur wartet unter
  18-GB- und Last-≤8-Gates; der abhängige P3.2c-Frontjob liegt auf Priorität
  10. Gewicht, DAG, 15/35 und alle mathematischen Outcomes bleiben
  unverändert.
- Registry v102 bewahrt Registry v101 und DAG v13 historisch. Ein
  SHA-256-Manifest friert alle 1.158 vorbestehenden JSON-Ergebnisse ein; der
  portable Scanner findet 24 vollständige Operatorblöcke und zwölf
  entdoppelte reale Fälle. In den guten Primoperatorfenstern treten exakt
  zehnmal `L=2` und zweimal `L=3` (`240/2`, `590/5`) auf, niemals `L≥4`.
  Der scheinbare Hochtiefenfall `240b6/2` fällt von voller Operatorentiefe
  sechs auf gute Fenstertiefe drei. Die zusätzlichen Fälle `231/5`,
  `2064/5` und `240/2` begründen keinen globalen Spurquellensatz. Scanner
  19 Checks, Verifier 16/13 und Registry v102 29/23 sind grün; Gewicht, DAG
  und 15/35 bleiben unverändert.
- Registry v101 bewahrt Registry v100 und DAG v13 historisch. Der vollständige
  Zensus aller neun vorhandenen EXT-GR5RK1-Quellbrücken liefert acht
  spur-erzeugte Ziele `k[t]/(t²)` und genau ein Ziel `k[t]/(t³)` bei
  `590/5`; kein Fall besitzt Tiefe größer drei. Die eingeschränkte
  Spurunteralgebra surjiziert in jedem Fall, einschließlich der positiv aus
  v94 ausgeschlossenen Fälle `240/3` und `1056/3`. Diese beiden bleiben ohne
  Claim `A^tr=A`, tragen aber rigoros die negative v100-Untergrenze. Zensus
  28 Checks, Verifier 41/25 und Registry v101 30/21 sind grün; Gewicht, DAG
  und 15/35 unverändert. Die nächste negative Kontrollsuche beginnt bei
  `L≥4` außerhalb des alten Neunerbestands.
- Registry v100 bewahrt Registry v99 und DAG v13 historisch. Eine lokale
  Surjektion `A_D^tr ->> k[t]/(t^L)` erzwingt bereits
  `D_tr(A_D^tr)≥L`; der negative K2-Ast benötigt dafür keine vollständige
  Quellzweigmasse. Der theorem-matched strikt-ordentliche Fall `590/5`
  liefert über `tr_D(Frob_3)−a_3` den Quotienten `F_5[t]/(t³)` und damit
  rigoros `D_tr≥3`, aber ohne Exaktheitsclaim. Bei `2064/5` kombiniert sich
  die Untergrenze mit der v97-Massenobergrenze zu exakt `D_tr=2`. Audit 24,
  Verifier 38/25 und Registry v100 27/23 sind grün; Gewicht, DAG und 15/35
  unverändert. Eine wachsende theorem-matched Quotientenfamilie bleibt offen.
- Registry v99 bewahrt Registry v98 und DAG v13 historisch. Für eine
  vollständige endlich-flache lokale Quelle mit reduzierter generischer
  Faser gilt die scharfe Hülle
  `D_tr≤M=Σ_j[K_j:K]=rank_O(R)`. Die Eisenstein-Familie
  `O[T]/(T^d−π)` erreicht sie mit einem Zweig; die Split-Kollisionsfamilie
  `O[T]/∏_(i=1)^b(T−π^i)` erreicht sie mit lokalen Einzelgraden eins.
  Somit genügt keine Koordinate allein. v98 liefert die Nichtumkehrung:
  `M→∞` kann bei `D_tr=2` bleiben. Audit 25 Checks, Verifier 36 Checks/28
  Fehlmutationen und Registry v99 31 Checks/24 Fehlmutationen sind grün.
  Abstrakte Modelle, keine Frey-Gegenfamilie; Gewicht null.
- Registry v98 bewahrt Registry v97 und DAG v13 historisch exakt. Das
  abstrakte Pullback-Modell
  `A_(r,n)={(a_i)∈O^r:a_i≡a_j mod π^n}` ist endlich frei vom Rang `r`,
  hat reduzierte generische Faser `K^r` und paarweise exakte
  Kongruenztiefe `n`. Seine Spezialfaser ist jedoch `k⊕V` mit `V²=0`,
  also stets `D_tr=2`. Damit erzwingen weder unbeschränkte
  Paar-Kongruenztiefe noch Zweigbreite oder Quellrang ein wachsendes
  `D_tr`. Camporino–Pacetti liefert unter seinen Voraussetzungen tiefe
  kongruente Begleiter, aber keine vollständige lokale Ordnungs- oder
  Nilpotenzbeschreibung. Der Hilfsträger-/JBOUND-Kanal bleibt gültig; ein
  K2-Falsifikator folgt daraus nicht. Ablation 20 Checks auf 36
  Parameterfällen, Verifier 34 Checks/26 Fehlmutationen und Registry v98
  33 Checks/29 Fehlmutationen sind grün. Das Modell ist keine Frey-,
  Hecke- oder Galois-Gegenfamilie; Gewicht null.
- Registry v97 bewahrt Registry v96 und DAG v13 historisch exakt. Für die
  vier endlichen aktiven Kontrollen ist die ausgewählte Atkin–Lehner-Zelle
  vollständig partitioniert; alle übrigen Orbits werden durch q-adische
  Einheitenseparatoren ausgeschlossen. Bei `231/5`, `494/17` und `645/11`
  findet die vollständige Primstellenliste über q genau eine passende
  Begleitprimstelle mit `e=f=1`; bei `2064/5` ist der einzige q-aktive
  Begleitorbit rational. Zusammen mit dem Frey-Zweig beträgt die lokale
  generische Masse daher in jedem Fall `1+1=2`. Endliche Flachheit gibt
  `rank_O(R_C)≤2`, während die Dualzahlen-Surjektion Rang mindestens zwei
  erzwingt. Also gilt exakt
  `rank_O(R_C)=dim_k(A_C^tr)=D_tr(A_C^tr)=2`; die Quellfaser ist mit
  `T_eff` isomorph und besitzt über v93 exakte Grad‑2-Coverage. Massenaudit
  36 Checks, Verifier 35 Checks/35 Fehlmutationen und Registry v97 30
  Checks/27 Fehlmutationen sind grün. Diese Aussage ist endlich, nicht
  familienuniform, und trägt Evidenzgewicht null.
- Registry v96 bewahrt Registry v95 und DAG v13 historisch exakt und zieht
  die unbelegte Gleichsetzung der vier aktiven Quellfasern mit ihren
  Dualzahlenzielen zurück. Die konkreten Brücken zertifizieren nur
  `A_C^tr=R_C/ell R_C ->> T_eff`; daher gilt
  `2=D_tr(T_eff)≤D_tr(A_C^tr)≤rank_O(R_C)`. Exaktes Quell-`D_tr`, exakte
  Quell-Coverage `B=2` und vollständige lokale Rangmasse waren auf diesem
  Stand offen; erst v97 schließt sie für die vier endlichen Kontrollen. Die
  globalen Zellgrößen `3,5,6,7` und q-aktiven Orbitgrade `2,3,5,1` sind
  ohne q-adische Primideal- und Lokalisierungsdaten keine Quellränge. Die
  vier endlichen Fitting-Längen eins bleiben gültig. Reparatur-Audit 24
  Checks, Verifier 27/24 und Registry v96 27/23 sind grün.
- Der gültige Rest von Registry v95 bindet die nullgewichtete
  `K2-FREY-FINITE-FLAT-RANK-ENVELOPE`. Für eine endliche flache lokale
  `O`-Algebra vom Rang `r`, deren Spezialfaser die Spurquelle ist, gilt
  `D_tr≤dim_k(A)=rank_O(R)=r`: Wären zwei aufeinanderfolgende
  Maximalidealpotenzen gleich und nicht null, widerspräche dies Nakayama.
  v93 übersetzt die Ranghülle in vollständige Grad‑`r`-Coverage. Eine bloße
  Surjektion auf `T_eff` kehrt die Ungleichung nicht um; 31 endlich freie
  Modelle mit reduzierter generischer Faser halten die Zieltiefe zwei fest
  und lassen die Quelltiefe von zwei bis 32 wachsen.
- Registry v94 bewahrt Registry v93 und DAG v13 exakt und bindet die
  nullgewichtete `K2-FREY-TRACE-SOURCE-EQUALITY`. Cheneviers Theorem
  2.22(i) und Corollary 2.23(ii) identifizieren am split absolut
  irreduziblen Restpunkt Pseudodeformation und gewöhnliche Deformation.
  Wang-Ericksons Theorem 12.3.1 erhält die Spurerzeugung für stabile
  Quotienten, und der v89-Čebotarev-Schritt ersetzt alle Gruppenspuren
  topologisch durch gute Frobeniusspuren. Für ungerade, festdeterminante,
  theorem-matched stabile Bedingungen gilt daher
  `R_C^tr=R_C`, `A_C^tr=R_C/ell R_C` und `A_C^tr ->> T_eff`. Der Pfeil
  benötigt keinen vollen `R=T`-Satz, zielt aber nur auf die
  trace-erzeugte effektive Algebra. Die aktiven Quellen `231/5`, `494/17`,
  `645/11`, `2064/5` sind mit ordinary Verhältnisordnungen `4,16,10,4`
  erfasst. Audit 21 Checks, Verifier 23/21 und Registry v94 24/19 sind
  grün. `1056/3`, `240/3`, nicht stabile Bedingungen, der volle Hecke-Ring
  und die uniforme Initialideal-Coverage bleiben außerhalb beziehungsweise
  offen; kein Outcome wurde ergänzt.
- Registry v93 bewahrt Registry v92 und DAG v13 exakt und bindet die
  nullgewichtete `K2-FREY-AINFINITY-MASSEY-COVERAGE`-Übersetzung. Die
  konditionale Wang-Erickson-Präsentation erzeugt ihr Relationsideal aus
  den Bildern aller höheren `A∞`-Operationen. Für einen theorem-matched
  trace-erzeugten Quotienten sind `n^B=0`, `m^B⊆I`, das Verschwinden der
  Grad-`B`-Komponente des assoziierten graduierten Rings und die Coverage
  aller Grad-`B`-Monomiale durch das `m`-adische Initialideal äquivalent.
  Nur bei Tangentendimension eins ist `D_tr` der Grad des ersten wirksamen
  höheren Produkts; in mehreren Variablen reichen weder diese erste
  Ordnung noch ausschließlich quadratische Erzeuger. Reduktionslauf 15
  Checks, Verifier 22/16 und Registry v93 23/16 sind grün. Der damalige
  Quellenvergleich ist durch v94 für die explizit zulässige stabile Klasse
  geschlossen. Offen bleiben eine uniforme arithmetische Coverage
  beziehungsweise eine echte Frey-Gegenfamilie; kein Outcome wurde ergänzt.
- Registry v92 bewahrt Registry v91 und DAG v13 exakt und bindet die
  nullgewichtete `K2-FREY-GOOD-TRACE-REL`-Reduktion. Für eine minimale
  Präsentation `A_D^tr=k[[x_1,...,x_r]]/I_D` ist die uniforme
  Relationsordnung `D_tr(D)≤B` exakt die Idealinklusion
  `m_D^B⊆I_D`. Der Einparameterfall und das hinreichende
  Erzeuger-Exponenten-Budget sind geschlossen; feste
  Tangenten-/Relationsdimensionen, Complete-Intersection, Gorenstein und
  jeder feste Jet sind als hinreichend ausgeschlossen. Reduktionslauf 14
  Checks, Verifier 20/15 und Registry v92 20/15 sind grün. PAR‑2 ist
  algebraisch reduziert, aber arithmetisch nicht entschieden; kein
  Frey-Bound, keine Frey-Gegenfamilie und kein Outcome wurden ergänzt.
- Registry v91 bewahrt Registry v90 und DAG v13 exakt und bindet die
  nullgewichtete Phase‑4-PAR‑1-Vorbereitung. Vier getrennte, symmetrische
  Zieltheorem-Skizzen besitzen dasselbe outcome-blinde Eintrittsgate:
  `VERTICAL_DEEP` verlangt einen nichtzirkulären integralen
  Deformations-/Einheitenklassen-Bound; `HORIZONTAL_SPLIT` eine uniforme
  Branch-/Separatorgradzahlung; `MIXED_ANCHORS` kombiniert beide nur über
  eine nichtadditive Max-Hülle auf gemeinsamem Familienbereich;
  `INCONSISTENT` ist ausschließlich ein Provenienz-Reparaturpfad. Der
  Skizzen-Verifier ist mit 17 Sachchecks und 11 Fehlmutationen grün,
  Registry v91 mit 18/13. PAR‑1 ist als Vorbereitung abgeschlossen; alle
  Branch-Theoreme, Produktionsoutcomes und globalen Claims bleiben offen.
- Registry v90 bewahrt Registry v89 und DAG v13 exakt und ergänzt nur die
  nullgewichtete Fable-5-Review-Härtung. A1 berechnet auf den drei realen
  Kontrollblöcken 198 paarweise Matrix-Kommutatoren neu und verwirft ein
  absichtlich falsch als kommutativ markiertes Gegenmodell. B1 bindet für
  beide Produktionsanker den benannten Schluss `Altteil am
  Frey-Maximalideal = 0` aus dem vollen Rest-Artinleiter; der konkrete
  Reduktionsabgleich bleibt bis P3.2b/P3.2c offen. C1 definiert `D_tr`
  ausdrücklich auf der von Spuren erzeugten lokalen Algebra und fügt keine
  Aussage über den vollen Deformations-/Hecke-Ring hinzu. Sidecar-Verifier
  und Registry v90 sind lokal mit 16 Checks und 11 Fehlmutationen grün;
  kein DAG-Knoten, keine Evidenzeinheit und kein Outcome wurden ergänzt.
- DAG v13 besitzt 34 Knoten, 87 Kanten, neun Views und 66 hashgebundene
  Eingaben. Registry v89 bewahrt v88 vollständig und ergänzt die
  nullgewichtete Dichtestufe
  `L-K2-GOOD-TRACE-DENSITY→L-K2-FREY-BOUNDARY→V-EXT`: In jedem
  endlichen Artinquotienten realisiert Čebotarev jede Spurklasse durch
  einen guten Frobenius; im vollständigen Ziel stimmen die abgeschlossenen
  Spuralgebren überein. Registry v88 bewahrt v87 vollständig und ergänzt
  die
  nullgewichtete ordinary-/`Se`-Spursicht
  `L-K2-ORD-TRACE-VIS→L-K2-FREY-BOUNDARY→V-EXT`: Die obere lokale
  Erweiterungsklasse ist spurunsichtbar; im residual unterschiedenen Zweig
  wird `U_ell` aus Spur und Determinante rekonstruiert. Ein
  repeated-root-Gegentest begrenzt diese Zweigaussage. Registry v87
  bewahrt v86 vollständig und ergänzt die
  nullgewichtete CM-Zulässigkeitsgrenze
  `F-K2-CM-CYC-TRACE→L-K2-FREY-BOUNDARY`: Eine nichtskalare echte
  `G_Q`-Familie mit festem elliptischem Restbild besitzt zyklotomischen
  Determinanten und `D_tr=L`, verfehlt aber die theorem-matched
  finite-flat-/`Se`-/strict-ordinary-Frey-Schnittstelle. Registry v86
  bewahrt v85 vollständig und ergänzt die
  nullgewichtete K2-Grenze
  `F-K2-GQ-TRACE→L-K2-FREY-BOUNDARY→V-EXT`: Generische echte
  `G_Q`-Trace-Schranken und die skalare Reparatur zum Frey-Determinanten
  sind negativ geschlossen, der Frey-spezifische Entscheid bleibt offen.
  Registry v85 bewahrt v84 mathematisch vollständig und
  supersediert nur deren globale Scheduler-Aussage: Wegen lexikalisch
  früherer `char0cutter`-Gleichstände auf 42/43 laufen nun zwei
  produktionspfadabhängige P3.2c-Frontjobs auf Priorität 10 und der
  gemeinsame P3.2e-Frontjob auf 11. Registry v84 bewahrt v83 vollständig
  und bindet die intern geordnete, global aber nicht kollisionsfreie
  42→43-Zwischenstufe. Registry v83 bewahrt v82 vollständig und bindet zusätzlich den
  atomaren PNEW-DEPTH-v3.1-Zeilenpräfix als nullgewichtiges
  Resilienzledger ohne neuen DAG-Knoten. Registry v82 bindet die
  checkpointbare P3.2b-Ausführung als nullgewichtetes Resilienzledger ohne
  neuen DAG-Knoten. Registry v81 bindet die
  kontrollierte Socle-Supersession als nullgewichtetes Kostensignal ohne
  neuen DAG-Knoten. Registry v80 bindet den residualen
  Produktions-/Adresstrennungsweg sowie den konditionalen Rang‑2-Shortcut
  als zwei nullgewichtete abhängige Hecke-Ledger ein. Das
  `PNEW-CHAR0-LAYER`-Gate ist outcome-blind eingefroren und mit 18
  Sachchecks sowie 21 verworfenen Fehlmutationen grün; sein Registryblock
  wird separat verifiziert.
- Zwei exakte PNEW-Matched-Pairs falsifizieren den groben
  `M5-III-SUPPORT`-Mechanismus: Jeweils gleicher Leiter, gleicher exakter
  Primträger, externer Ort `q=5`, Typ `III` bei 2, Carrierfreiheit und
  surjektives mod-5-Bild liefern dennoch isogeniestabil `L_new=2` gegen
  `L_new=0`. Grobe Support-/2-Lokaldaten können `J` daher nicht bezahlen.
- Die q‑Faser-Ablation verschärft dies: Alle vier Kurven besitzen über
  `F_5` isomorphe gute Spezialfasern, `#E(F_5)=4`, `a_5=2`, ordinary
  Reduktion, `j≡3 mod 25` und dieselbe Unit-Root `12 mod 125`. Auch diese
  q-lokalen Reduktions- und semisimplifizierten Daten unterscheiden Tiefe
  zwei nicht von Tiefe null.
- Die residuale `D_5`-Ablation schließt auch den letzten rein residualen
  q-lokalen Kandidaten. Bei Präzision 30, 50 und 80 besitzen alle vier
  5-Teilungspolynome stabil das Faktormuster `2+10`. Der einzige
  quadratische Kernfaktor liefert genau eine stabile 5-Linie und damit eine
  nichtgespaltene gewöhnliche Erweiterung. Da die gemeinsamen Charaktere
  durch `a_5=2` festliegen und
  `dim H^1(Q_5,chi_5 alpha^(-2))=1` gilt, sind alle vier residualen lokalen
  `D_5`-Darstellungen isomorph. Die Tiefen bleiben dennoch `2,0,2,0`.
- Der erste integrale Radialtest ist ebenfalls negativ: Für alle vier
  Kurven gilt `v_5(j-1728)=2`; nach Quotientieren durch die eindeutige
  stabile 5-Linie gilt bei drei Präzisionen jeweils
  `v_5(j'-1728)=4`. Das Cross-Depth-Paar `PD2-08/PD2-04` ist mit
  `v_5(j_1-j_2)=6` näher als beide Same-Depth-Paare, und seine
  Quotienten-j-Werte stimmen modulo `5^8` überein. Radialer Abstand zum
  kanonischen Lift bezahlt die Neutiefe daher nicht.
- Der vollständige mod‑5-Tate-Fingerprint an allen ungeraden schlechten
  Primstellen isoliert die zwei Tiefe‑2-Zeugen endlich: Im 6.394-Tripel-
  Korpus und in je 4.084.101 beschrifteten S‑Unit-Zuweisungen mit
  Exponentenlifts `0≤k≤6` überlebt nur das ursprüngliche orientierte
  Frey-Modell. Dies ist kein Uniformitätssatz. Eine Fortsetzung außerhalb
  der Box würde eine S‑Unit-Höhenschranke verlangen und droht damit, die
  abc-Barriere zu reproduzieren. Die fixed-support-Kontrollsuche wird
  deshalb depriorisiert.
- Als bessere negative Entscheidungsroute ist die vollständige bislang
  ungeöffnete Hochleiterflanke präregistriert: 225 outcome-blind gewählte
  Frey-Fälle, vier Supportklassen und Leiter von `1.166.880` bis
  `8.168.160`. Der v3-Job sucht carrierfreie primitive Neutiefe mindestens
  drei. Der ursprüngliche Priorität‑46-Job bleibt bytegleich; vor ihm ist
  nun die Priorität‑45-v3.1-Spur mit atomaren Zeilenhüllen und exaktem
  Prefix-Resume eingereiht. Zehn Mac-Sage-Kontrollen und Registry v83 17/31
  sind grün; ein Rechenergebnis liegt weiterhin nicht vor.
- Der globale Queue-Audit hat die v84-Reihenfolge vor jedem Outcome
  nachgeschärft. Der reale Runner sortiert zuerst Dateinamen und danach
  stabil ganzzahlige Prioritäten; daher standen unabhängige
  `char0cutter`-Jobs bei den Gleichständen 42/43 vor den v84-Routern.
  Registry v85 bindet zwei unveränderte P3.2c-Frontjobs auf Priorität 10,
  je einen hinter staged- und Fallback-Produktion, sowie den gemeinsamen
  P3.2e-Frontjob auf 11. Die gemeinsame kanonische Adressergebnisdatei
  erledigt den unbenutzten Pfad automatisch. Front-Lane 27/33 und Registry
  v85 18/36 sind lokal und auf dem Mac grün. Kein Outcome oder neues
  Evidenzgewicht ist hinzugekommen.
- K2 ist als enger negativer Entscheidungsast nachgeschärft. Die bereits
  verifizierte echte `G_Q`-Spurleiter hat
  `A_L=F_13[t]/(t^L)` und `D_tr=L`, ist aber nicht Frey. Ein
  koeffizientenerhaltender skalarer Twist kann ihren bei 13 unverzweigten
  Determinanten nicht zyklotomisch machen: Auf tame Trägheit wäre
  `2a=1 mod 12` nötig. Allgemein ist `2a=1 mod (ell-1)` für ungerades
  `ell` unlösbar. Der neue nichtskalare CM-Aufbau über
  `A_L=F_5[t]/(t^L)` geht weiter: Für
  `rho_L=Ind_{G_Q(i)}^{G_Q}(psi_bar eta_L)` gilt bei festem absolut
  irreduziblem elliptischem Restbild `det(rho_L)=omega_5` und dennoch
  `D_tr=L`. Zyklotomischer Determinant allein ist also ebenfalls
  unzureichend. Die Familie ist aber nicht Frey, weil ihre
  antizyklotomische 5-Potenzträgheit an beiden Primstellen über 5 die
  fixed-unramified-quotient-Wiles-Komponente verfehlt. Familienlauf 756
  Zeilen, Verifier 15/16, DAG v11 17/12 und Registry v87 20/25 sind lokal
  und auf dem Mac grün; sechs Kernresultate sind bytegleich. Offen bleiben
  eine theorem-matched Frey/Frey–Hecke-Familie mit wachsendem `D_tr` oder
  eine Relationsordnungsschranke aus der vollständigen primweisen
  Frey-Lokalsignatur. Das neue ordinary-Trace-Lemma schärft das offene
  Objekt weiter: Für
  `rho(g)=[[delta(g)u(g)^−1,c(g)],[0,u(g)]]` gilt
  `tr(rho(g))=delta(g)u(g)^−1+u(g)`, unabhängig von `c(g)`, und lokal
  `O_delta[tr rho(D_ell)]=O_delta[U_ell]` im ausgezeichneten Zweig.
  36.540 Zeilen und 1.020 repeated-root-Kontrollen, Verifier 15/20,
  DAG v12 17/12 und Registry v88 20/25 sind lokal grün. Die nachfolgende
  Čebotarev-Reduktion zeigt nun, dass alle lokalen Tracewerte bereits von
  guten Frobeniusspuren erzeugt werden. Im ausgezeichneten Zweig liegt
  `U_ell` in dieser Algebra; bei doppelter Restwurzel ist es
  spurunsichtbar und kein `D_tr`-Generator. 273 Abdeckungszeilen und 273
  Kill-Kontrollen, Verifier 16/18, DAG v13 17/12 und Registry v89 19/25
  sind lokal grün. Damit bleibt als einziger trace-sichtbarer K2-Kern die
  Relationsordnung der globalen guten-Frobenius-Spuralgebra. Präzise ist
  für einen endlichen lokalen Artinquotienten der Spurquelle
  `D_tr(T_tr)=min{n>=1:n_tr^n=0}`; ein im repeated-root-Fall außerhalb
  von `T_tr` liegendes `U_ell` sagt nichts über Größe oder Tiefe des
  vollen Deformations-/Hecke-Rings aus.
- Der frühere q-adische Trace-Sandpile-Tiefentest wird am reparierten
  Source-Cokernel nicht reaktiviert: voller Rang modulo `q` erzwingt dort
  bereits q-adische Länge null. Stattdessen misst `PNEW-CHAR0-LAYER` am
  korrekten Integralobjekt die exakten Paarzweiglängen `L_i`. Für
  `L_new=2` entscheidet das Schichtprofil outcome-blind zwischen einem
  tiefen Zweig (`b_2≥1`) und mindestens zwei flachen Zweigen
  (`b_2=0,b_1≥2`). Die Modelle `[2]` und `[1,1]` besitzen beide residualen
  Socle-Rang eins. Der Socle-Job wurde deshalb nach rund 15 Stunden ohne
  abgeschlossene Zeile, wiederverwendbaren Checkpoint oder Resultat
  kontrolliert negativ geschlossen; er darf ohne neuen theorem-level Grund
  nicht automatisch wiederholt werden.
- Der exakte `PNEW-CHAR0-PAIR`-Backend-Preflight ist nun geschlossen. Auf
  den bereits theorem-zertifizierten Längen‑1-Kontrollen `231/5`, `494/17`
  und `645/11` rekonstruiert der vollständige **ungesättigte** Sturm-
  Zeilenverband die Paarideale bei Begleitgraden 2, 3 und 5 exakt mit
  q-adischen Profilen `[1]`, `[1]`, `[1]`. Global lauten
  Normalisierungsindex/Achsenschnittgenerator `5/5`, `17/17`, `44/22`;
  die fremden Faktoren im letzten Paar sind 11-adische Einheiten.
  Portabler Verifier 19/19 plus 28 Mutationen, Registry v76 21/21 plus 26.
  Eine Sättigung zur Normalisierung ist ausdrücklich verboten, weil sie
  den zu messenden Kongruenzindex löschen würde.
- `PNEW-GENERALIZED-LOCAL-CONTROL` operationalisiert nun das richtige
  residuale Lokalisierungsobjekt. Auf `231/5`, `494/17`, `645/11` hat die
  adressprimäre verallgemeinerte Komponente jeweils Dimension zwei, der
  gemeinsame Eigensocle aber nur Dimension eins; die eingeschränkte lokale
  Bildalgebra ist dreimal exakt die Dualzahlenalgebra. Vorwärts- und
  Rückwärtsadresse stimmen überein, 36/36 Einzel-Trace-Mutationen werden
  verworfen. Bei `645/11` springt die globale Plus-Neudimension von 27 in
  Charakteristik null auf 28 über `F_11`, während der lokale Block korrekt
  zweidimensional bleibt. Globale Neudimensionsgleichheit ist daher kein
  zulässiges lokales Akzeptanzgate. Freeze 19/19 plus 24 Mutationen,
  Resultat 13/13 plus 27, Registry v77 23/23 plus 30.
- Der produktionsgeeignete Lokalisierungsbackend ist nun ohne große
  Matrixpotenzen geschlossen: Die stabilisierte Urbildkette
  `K₁=ker(N)`, `K_(j+1)=N⁻¹(K_j)` stimmt auf allen drei Kontrollen exakt
  mit dem Potenzbackend überein (13/13 Checks plus 20 Mutationen). Für
  `PD2-08-Q5` und `PD2-39-Q5` ist outcome-blind eine 12-Prim-Adresse mit
  vier bislang ungesehenen Holdout-Primen eingefroren (18/18 plus 23).
  Beide cusp-first-Spuren sind nach zwei Versuchen ohne serialisierte Stufe
  und ohne Outcome blockiert. Die verifizierte Ersatzspur berechnet zuerst
  die p‑Neu-Schnitte und danach den eingeschränkten Randkern; sie besitzt
  Priorität 40, einen 18-GB-Guard, exaktes Stage-Resume und gestreamte
  Hecke-Caches. Ihr erster atomarer Produktionspräfix `[2]` liegt für
  `PD2-08-Q5` mit Dimension 6912, 2.252.368.562 Byte und SHA‑256
  `5463b993730d0cca7f3713b06ad1a7bbe2f72a41975b73bf914ad0ea37b58cb2`
  vor. Der Legacy-Lauf endete beim `p=3`-Speicherschritt ohne finales
  Artefakt und ist blockiert; die direkte Streaming-Supersession ist unter
  demselben mathematischen Vertrag eingereiht. Holdout-Stabilität wäre nur endliche residuale Evidenz,
  keine vollständige Adresstrennung und keine Freigabe des
  charakteristisch‑nullen Lifts. Registry v78: 26/26 plus 35 Mutationen.
- `PNEW-ADDRESS-SEPARATION` verkürzt das folgende Gate im günstigen Fall
  theorem-level. Ist die Produktionskomponente zweidimensional und erzeugen
  die Adressdifferenzen darauf die Dualzahlen, dann ist der Zentralisator
  lokal und besitzt keine nichttrivialen Idempotenten. Eine Zerlegung in
  mehrere vollständige Hecke-Maximalträger wäre daher unmöglich; ein
  Sturm-Vollscan entfällt genau in diesem Fall. Alle 35 nichtnullen
  quadratnullen `2×2`-Modelle über `F₂`, `F₃`, `F₅` bestehen den
  Zentralisatoraudit. Scalar-, Split- und Oversize-Modelle werden nicht
  zertifiziert. Freeze 19/19 plus 25 Mutationen, Router 19/19 plus 13,
  Queue 13/13 plus 12, Registry v79 27/27 plus 30. Der Router wartet
  outcome-blind hinter dem Produktionsjob und gibt selbst bei günstigem
  Ausgang keinen Charakteristik‑0-Lift frei. Registry v90 prüft die
  Kommutativität bereits auf allen 198 Paaren der realen Kontrollmatrizen;
  dieselbe Prüfung bleibt für die noch nicht vorliegenden
  Produktionsmatrizen fail-closed offen.
- `PNEW-RANK2-VERTICAL` verkürzt den folgenden Charakteristik‑0-Schritt
  konditional. Bei vollem Restleiter liegt der Frey-Maximalträger nicht im
  Altteil eines echten Teilniveaus; der lokalisierte endliche freie
  `Z_5`-Plus-Neuverband hat deshalb generischen Rang gleich der Dimension
  seines vollständigen Restblocks. Ist diese Dimension nach voller
  Adresstrennung zwei, Multiplizität eins in Charakteristik null erfüllt und
  der rationale Frey-Zweig vom Grad eins, bleibt genau ein weiterer
  Grad‑eins-Zweig. Dann ist das volle lokale Bild bereits das einzige
  Frey-Begleiter-Paarbild und `L_1=L_new=2`, also `VERTICAL_DEEP`.
  Überrang, fehlende Trennung, Basiswechsel- oder Multiplizitätsfehler gehen
  fail-closed in den vollständigen integralen Lift. Freeze 27/27 plus 31
  Mutationen, Router 22/22 plus 14, Queue 18/18 plus 16, DAG v9 17/17 plus
  11 und Registry v80 29/29 plus 31. Der Folgejob wartet outcome-blind;
  daher ist noch kein realer Anker klassifiziert und kein uniformes JBOUND
  gewonnen. Das benannte v90-Sidecar schließt die Altteil-null-Brücke aus
  vollem Restleiter für beide Anker statisch; erst Produktion plus
  Adresstrennung dürfen den dynamischen Reduktionsabgleich abschließen.
- `PNEW-ALLOC-SOCLE-SUPERSESSION` schließt die Diagnostikroute operationell
  und negativ. Triage 22/22 plus 23 Mutationen, Blockvertrag 21/21 plus 20,
  Post-Stop 18/18 plus 18 und Prioritätsänderung 14/14 plus 17 sind grün.
  Registry v81 besteht 23/23 Checks plus 31 Mutationen. Log und Checkpoint
  blieben unverändert, PID 71486 wurde mit Exit `−15` gereapt, kein
  Ergebnisartefakt entstand. Das zählt als abgeschlossenes Arbeitsgate,
  aber als null unabhängige Evidenzeinheiten und nicht als Socle-Lemma.
- `PNEW-GENERALIZED-LOCAL-STAGED` repariert den eigentlichen Compute-Engpass.
  Auf den Kontrollen `231/5`, `494/17`, `645/11` stimmen iterierte p‑Neu-
  Schnitte exakt mit `new_subspace()` überein; zwölf serialisierte
  Zwischenräume laden identisch zurück. Vorwärts-/Rückwärtskomponente,
  eingeschränkte Operatoren, Socle und Dualzahlen-Signatur stimmen dreimal
  exakt. Korrupte, veraltete und nicht präfixförmige Stufen sowie
  zurückgehaltene Hecke-Caches fallen. Amendment 20/26, Kontrollverifier
  15/24, Queue 21/22 und Registry v82 23/30 sind grün. Der Produktionslauf
  zeigte danach jedoch, dass der cuspidale Startraum selbst monolithisch
  blieb: PID 92259 endete unter Speicherdruck, PID 27646 wurde identisch neu
  gestartet und nach retry-fester Sperre kontrolliert beendet. Beide blieben
  ohne Stage und Outcome. Die reduced-cusp-Supersession reproduziert auf drei
  Kontrollen Endraum und alle lokalen Daten exakt; Amendment 17/19,
  Kontrollverifier 13/18 und Queue samt neuer Frontspur 20/23 sind grün. Der
  volle cuspidale Alternativraum bleibt wegen Dimensionen 27585/32193 statt
  1920/2304 verworfen. Der spätere Legacy-Lauf endete während der
  `p=3`-Serialisierung `finished_unverified`; nur Präfix `[2]` ist sicher.
  Die Streaming-Supersession besteht Amendment 22/25, Mac-Sage-Kontrollen
  3/3, Kontrollverifier 17/24 und Queue 24/30 und ist auf Priorität 40 unter
  18-GB-/Last-≤8-Gates eingereiht. Kein Produktionsoutcome wurde geöffnet.
- Die vier primitiven Survivor `231/5`, `494/17`, `645/11`, `2064/5`
  besitzen theorem-matched Wiles-Quellen. Die ersten drei liegen in
  `Se_A`, `2064/5` in `Se_CAA`; die Strata werden nicht verschmolzen.
- Für den vollen lokalen primitiven Neu-Hecke-Ring `A`, die Augmentation
  `lambda`, `p=ker(lambda)` und
  `Psi=A/(p+Ann_A(p))≅O/J`, `J=lambda(Ann_A(p))`, gilt in allen vier
  Fällen exakt

  ```text
  length_O(Psi)=1,  J=(q),  Fitt_0(Psi)=(q).
  ```

- Die untere Schranke folgt aus dem zertifizierten nichttrivialen
  Dualzahlen-Zielquotienten: Ein Einheitswert in `J` würde den
  nichttrivialen Augmentationskern töten.
  Die obere Schranke folgt aus der vollständigen Charakteristik‑0-
  Atkin–Lehner-Zelle und ihrem einzigen `q`-aktiven Begleitorbit mit
  Längenobergrenze eins.
- Die Modulargradbewertungen sind ebenfalls viermal eins, zählen aber
  nicht additiv: Orbitinhalte, Fittingideal und Modulargrad gehören zum
  selben Hecke-Kongruenzkanal.
- Die Familie `A_n=O[x]/(x(x-varpi^n))` besitzt trotz Dualzahlen,
  eindimensionaler Kotangente, Faithfulness und `R=T` Länge `n`. Der
  endliche Vier-Quellen-Befund schließt deshalb keine uniforme Schranke.

## Routenentscheidung

```text
FITTING-INT endlich, vier Quellen       geschlossen,
QTRACE-DER als eigener Parallelkanal    absorbiert / nicht zählen,
JBOUND-FREY-CHAR0                       offen und aktiv,
echte wachsende Frey-Falsifikatorfamilie alternative Entscheidungsroute.
M5-III-SUPPORT als hinreichend          negativ geschlossen.
M5-III-SUPPORT-QFIBER als hinreichend   negativ geschlossen.
M5-Q5-RESIDUAL-D5 als hinreichend       negativ geschlossen.
M5-Q5-CANONICAL-RADIAL als hinreichend  negativ geschlossen.
ODDBAD-RESIDUAL-K6 als Kontrolle         endlich isoliert, nicht uniform,
PNEW-DEPTH v3.1 Hochleiterfamilie        atomar eingefroren / compute-wartend.
PNEW-ROUTER globale Front-Lane 10→11     schedulerfest / outcome-blind bereit.
K2 generische G_Q-Trace-Schranke          negativ geschlossen.
K2 skalare Frey-Determinantenreparatur    negativ geschlossen.
K2 zyklotomischer Determinant allein       negativ geschlossen.
K2 reine ordinary Erweiterungstiefe        spurunsichtbar / geschlossen.
K2 lokales U_ell als Extra-Generator        durch Čebotarev absorbiert.
K2 Spurquelle = stabiler Deformationsring   für zulässige Klasse und aktive vier geschlossen.
K2 aktive vier Quellfasern                    via lokaler Zweigmasse exakt Rang 2 / endlich geschlossen.
K2 Tiefe/Zweigbreite/Rang ⇒ D_tr-Wachstum     durch Pullback-Ordnungen negativ geschlossen.
K2 vollständige Zweiggradmassenhülle          D_tr≤Σ lokale Grade / scharf abstrakt.
K2 familienuniforme vollständige Frey-Masse   durch v126 als Entscheidungsweg supersediert.
K2 globale gute Frobeniusspuralgebra          D_tr≥3^(b−1) / uniforme Schranke negativ geschlossen (v126).
PNEW-CHAR0-LAYER Mechanismusrouter       eingefroren / Outcome ungeöffnet.
PNEW-CHAR0-PAIR Backend-Preflight         geschlossen / Produktionslift offen.
PNEW-GENERALIZED-LOCAL Kontrollbackend    geschlossen / Produktionsanker offen.
PNEW-STREAMING-SERIALIZATION              kontrolliert / Queue wartet am Ressourcengate.
PNEW-ADDRESS-SEPARATION Router            geschlossen / Outcome ungeöffnet.
PNEW-RANK2-VERTICAL Shortcut              konditional geschlossen / Folgejob wartet.
FABLE5-A1/B1/C1 Audit-Härtung             Kontrolle/statisch/C1 grün; Produktion A1/B1 offen.
```

Der mathematische Rest ist nicht mehr die Identifikation des endlichen
Quellquotienten, sondern eine familienuniforme, nichtzirkuläre Schranke für
`length(O/J)` beziehungsweise den primitiven Neuanteil. Ein weiterer
endlicher Dualzahlenfall besitzt ohne neuen Mechanismus keinen zusätzlichen
Beweiswert.

## Nächste Gates

1. Der PNEW-ALLOC-Soclejob ist ohne Outcome negativ geschlossen. Der
   reduced-cusp-Legacy-Lauf ist nach `finished_unverified` blockiert; sein
   Stagehash `[2]` mit Dimension 6912 und exaktem SHA‑256 bleibt der einzige
   sichere Präfix. Die kontrollierte Streaming-Priorität‑40-Spur wartet unter
   18-GB- und Last-≤8-Gates. Weitere p‑Neu-/Randkern-Stagehashes und
   Cache-Nullung nach Start fortlaufend prüfen; keinen Parallelstart oder
   Guard-Bypass auslösen. Alle cusp-first- und Legacy-Jobs bleiben blockiert.
   Nach Erfolg läuft genau der neue
   P3.2c-Frontjob auf Priorität 10 und anschließend der
   gemeinsame P3.2e-Frontjob auf 11; unabhängige Jobs ab 12 dürfen erst
   danach folgen. Erst den
   adressprimären verallgemeinerten Anteil der 1920-/2304-dimensionalen
   Neu-Räume isolieren und seine Adressseparation zertifizieren. Im exakten
   Zweierblock danach zuerst den eingefrorenen Rang‑2-Router anwenden; nur
   beim expliziten Fallback diesen Anteil mit dem ungesättigten
   Paarbild-Backend integral/q-adisch heben. Globale
   Neudimensionsgleichheit, Norm-gcd und Normalisierungssättigung sind keine
   lokalen Akzeptanz- beziehungsweise exakten `eta_i`-Gates. Nach den
   kanonischen P3.2b-/P3.2c-Ergebnissen das v90-Härtungsscript erneut
   ausführen; Produktions-A1 und dynamisches B1 müssen vor Verwendung der
   neuen Audit-Härtung grün sein.
2. Danach den eingereihten
   direkten `q=3863`-Produktionskernel und den `r=5077`-Ranglift auswerten.
   Rang 287 aktiviert nur die konditionale Reyssat-Hülle `L_new≤107`, noch
   keinen uniformen Satz.
3. Die danach eingereihte Priorität‑45-PNEW-DEPTH-v3.1-Familie mit
   atomarem Zeilenpräfix vollständig auswerten. Der bytegleiche
   Priorität‑46-Job bleibt Fallback. Ein
   carrierfreier Treffer mit Neutiefe mindestens drei falsifiziert
   `L_new≤2` nur auf der getesteten Klasse; ein endliches Nullresultat
   verwirft nur diesen Generator.
4. `JBOUND-FREY-CHAR0 / CR-2b-b-PNEW-SAMELOCAL-CHAR0CUTTER`: abhängig vom
   `PNEW-CHAR0-LAYER`-Verdikt entweder vertikale integrale
   Deformationstiefe oder horizontale Branch-count-/Cuttermasse angreifen;
   einen
   genuinely globalen Charakteristik‑0-Mechanismus oder einen Satz aus der
   vollständigen Serre–Tate-Einheiten-/integralen 5-adischen
   Erweiterungsklasse bei 5 und den
   **vollen** ungeraden schlechten lokalen Erweiterungsdaten finden. Grobe
   Support-, Typ-III-, q‑Spezialfaser- und residuale `D_5`-Surrogate sind
   ebenso wie reine Canonical-Lift-Radialmaße geschlossen.
5. Falls 4 scheitert, die Negativgates getrennt behandeln: Für JBOUND eine
   explizite wachsende Frey–Hecke-Familie mit unbeschränktem `J`/`L_new`
   konstruieren; für K2 in einer tatsächlichen theorem-matched
   Frey-Spurquellenfamilie direkt unbeschränkte Nilpotenzketten und damit
   `D_tr→∞` zertifizieren. Tiefe Paar-Kongruenz, viele Zweige oder
   Rangwachstum allein falsifizieren K2 nach v98 nicht.
6. `HC0F F2-R/F3/F4` und den Frey-spezifischen K2-Ast nur über denselben
   gemeinsamen Hecke-Kanal einspeisen; keine Evidenz doppelt zählen. Für
   K2 weder die dihedrische `G_Q`-Leiter erneut twisten noch die neue
   CM-Familie als Frey-Familie umdeuten oder reine obere ordinary
   Erweiterungstiefe messen oder `U_ell` separat zu guten Spuren zählen.
   Für die ungeraden, split absolut irreduziblen, festdeterminanten,
   theorem-matched stabilen Bedingungen ist der Vergleich der
   konditionalen Wang-Erickson-`A∞`-Präsentation über die globale gute
   Frobeniusspurquelle mit `T_eff` durch v94 geschlossen. Nun uniform
   beweisen, dass das `m`-adische Initialideal der Bilder aller höheren
   Operationen sämtliche Grad-`B`-Monomiale enthält, oder innerhalb genau
   dieser Schnittstelle eine wachsende Gegenfamilie bauen. Ein uniformes
   vollständiges Erzeuger-Exponenten-Zertifikat ist eine zulässige
   hinreichende Form. Nach v95 genügt für vollständige endlich-flache
   Quellen auch eine uniforme Schranke des gesamten lokalen `O`-Quellrangs.
   v97 führt den von v96 verlangten q-adischen Primideal-, Lokalgrad-,
   Vollständigkeits-, Separator- und Doppelzählungsaudit für die vier
   endlichen Kontrollen aus; dort sind Quellrang, `D_tr` und Coverage nun
   exakt zwei. Für das Gate benötigt wird weiterhin eine familienuniforme
   Fassung dieser Rangmasse, direkte uniforme Coverage oder eine wachsende
   theorem-matched Gegenfamilie. Die Dimension eines bloßen Quotientenziels
   oder einer globalen Charakteristik‑0-Zelle ist weiterhin keine
   Quellobergrenze. v98 zeigt zusätzlich an `A_(r,n)`, dass auch beliebige
   Paar-Kongruenztiefe, reduzierte Zweigbreite und Quellrang zusammen kein
   wachsendes `D_tr` erzwingen. Camporino–Pacetti-Tiefe bleibt deshalb im
   getrennten JBOUND-/Hilfsträgerkanal; eine negative K2-Familie muss
   höhere Maximalidealpotenzen in der tatsächlichen Spurquelle direkt
   nachweisen. v99 identifiziert die positive Ranghülle mit der
   vollständigen Zweiggradmasse `Σ_j[K_j:K]`. Ihre beiden scharfen
   Modellachsen zeigen, dass weder eine uniforme Zweigzahl noch uniforme
   lokale Einzelgrade allein genügen; beide müssen vollständig und ohne
   Doppelzählung gemeinsam beschränkt werden. Unbeschränkte Masse allein
   ist nach v98 weiterhin kein negativer K2-Schluss. v100 zeigt jedoch, dass
   der direkte negative Nachweis in einem theorem-matched Spurquotienten
   erfolgen darf: `k[t]/(t^L)` erzwingt für die Quelle `D_tr≥L`, ohne ihre
   vollständige Zweigmasse zu kennen. `590/5` liefert den Einzelkalibrator
   `L=3`; eine Familie mit `L→∞` fehlt weiterhin. v101 prüft den vollständigen
   alten Neunerbestand und findet nur achtmal `L=2` sowie einmal `L=3`, also
   keinen verborgenen Fall mit `L>3`. Die nächste neue Kontrolltiefe ist
   deshalb `L≥4`. v102 prüft zusätzlich den vollständigen gefrorenen
   Matrixbestand und findet auch dort kein gutes Primfenster mit `L≥4`;
   insbesondere ist die volle Tiefe sechs von `240b6/2` im guten Fenster
   nur drei. v115 prüft erstmals neue Fälle unter der v106-Auswahlregel:
   Von 17 neuen Manifestzeilen werden genau vier vorab theorematisch grüne
   Quellen gemessen; drei besitzen Quotiententiefe zwei und `435/3`
   Quotiententiefe drei, wiederum ohne `L≥4`. Dreizehn lokale Brückengates
   bleiben ausdrücklich offen. Die erste wirksame
   Relationsordnung genügt nur bei
   Tangentendimension eins. Feste Dimensionsdaten oder endliche Jets sind
   es nicht. `1056/3` mit ordinary Verhältnisordnung zwei und der residuell
   reduzible Pseudodeformationsfall `240/3` bleiben von der v94-Gleichheit
   ausgeschlossen, nicht jedoch von der direkt spur-erzeugten negativen
   v100-Untergrenze.
7. AT‑3/AT‑4/AT‑5 bleiben globale Tomograph-Endgates.

## Artefakte

- `_data/abc_qtrace_fitting_4src_contract_2026-07-13.json`
- `_proof-notes/MG_QTRACE_FITTING_4SRC_finite_closure_2026-07-13.md`
- `_results/abc_qtrace_fitting_4src_audit_2026-07-13.json`
- `_results/abc_qtrace_fitting_4src_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v69_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v69_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_DEPTH2_matched_local_ablation_2026-07-13.md`
- `_results/abc_pnew_depth2_matched_ablation_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v70_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v70_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_DEPTH2_qfiber_ablation_2026-07-13.md`
- `_results/abc_pnew_depth2_qfiber_ablation_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v71_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v71_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_DEPTH2_q5_residual_type_ablation_2026-07-13.md`
- `_results/abc_pnew_depth2_q5_residual_type_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v72_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v72_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_DEPTH2_q5_canonical_radial_ablation_2026-07-13.md`
- `_results/abc_pnew_depth2_q5_canonical_radial_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v73_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v73_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_DEPTH2_oddbad_residual_sunit_isolation_2026-07-13.md`
- `_results/abc_pnew_depth2_oddbad_residual_sunit_verify_2026-07-13.json`
- `_data/abc_cr2bb_pnew_depth_freeze_v3_2026-07-13.json`
- `_results/abc_cr2bb_pnew_depth_freeze_v3_verify_2026-07-13.json`
- `_results/abc_cr2bb_pnew_depth_v3_queue_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v74_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v74_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_CHAR0_LAYER_survival_gate_2026-07-13.md`
- `_data/abc_pnew_char0_layer_gate_freeze_2026-07-13.json`
- `_results/abc_pnew_char0_layer_gate_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v75_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v75_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_CHAR0_PAIR_lattice_backend_preflight_2026-07-13.md`
- `_data/abc_pnew_char0_pair_preflight_freeze_2026-07-13.json`
- `_results/abc_pnew_char0_pair_preflight_sage_2026-07-13.json`
- `_results/abc_pnew_char0_pair_preflight_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v76_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v76_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_GENERALIZED_LOCAL_control_backend_2026-07-13.md`
- `_data/abc_pnew_generalized_local_control_freeze_2026-07-13.json`
- `_results/abc_pnew_generalized_local_control_freeze_verify_2026-07-13.json`
- `_results/abc_pnew_generalized_local_control_sage_2026-07-13.json`
- `_results/abc_pnew_generalized_local_control_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v77_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v77_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_ROUTER_global_frontlane_10_11_2026-07-14.md`
- `_data/abc_pnew_router_global_frontlane_amendment_2026-07-14.json`
- `_results/abc_pnew_router_global_frontlane_verify_2026-07-14.json`
- `_results/abc_shadow_tomograph_registry_v85_2026-07-14.json`
- `_results/abc_shadow_tomograph_registry_v85_verify_2026-07-14.json`
- `_proof-notes/MG_K2_FREY_determinant_twist_obstruction_2026-07-14.md`
- `_results/abc_k2_frey_determinant_twist_obstruction_2026-07-14.json`
- `_results/abc_k2_frey_determinant_twist_obstruction_verify_2026-07-14.json`
- `_results/abc_shadow_tomograph_at1_dag_v10_2026-07-14.json`
- `_results/abc_shadow_tomograph_at1_dag_v10_verify_2026-07-14.json`
- `_results/abc_shadow_tomograph_registry_v86_2026-07-14.json`
- `_results/abc_shadow_tomograph_registry_v86_verify_2026-07-14.json`
- `_proof-notes/MG_K2_FREY_CM_cyclotomic_trace_ladder_2026-07-14.md`
- `_sources/k2_cm_cyclotomic_trace_ladder_source_record_2026-07-14.md`
- `_results/abc_k2_cm_cyclotomic_trace_ladder_2026-07-14.json`
- `_results/abc_k2_cm_cyclotomic_trace_ladder_verify_2026-07-14.json`
- `_results/abc_shadow_tomograph_at1_dag_v11_2026-07-14.json`
- `_results/abc_shadow_tomograph_at1_dag_v11_verify_2026-07-14.json`
- `_results/abc_shadow_tomograph_registry_v87_2026-07-14.json`
- `_results/abc_shadow_tomograph_registry_v87_verify_2026-07-14.json`
- `_proof-notes/MG_K2_FREY_ordinary_trace_visibility_2026-07-14.md`
- `_sources/k2_frey_ordinary_trace_visibility_source_record_2026-07-14.md`
- `_results/abc_k2_frey_ordinary_trace_visibility_2026-07-14.json`
- `_results/abc_k2_frey_ordinary_trace_visibility_verify_2026-07-14.json`
- `_results/abc_shadow_tomograph_at1_dag_v12_2026-07-14.json`
- `_results/abc_shadow_tomograph_at1_dag_v12_verify_2026-07-14.json`
- `_results/abc_shadow_tomograph_registry_v88_2026-07-14.json`
- `_results/abc_shadow_tomograph_registry_v88_verify_2026-07-14.json`
- `_proof-notes/MG_K2_FREY_good_frobenius_trace_density_2026-07-14.md`
- `_sources/k2_good_frobenius_trace_density_source_record_2026-07-14.md`
- `_results/abc_k2_good_frobenius_trace_density_2026-07-14.json`
- `_results/abc_k2_good_frobenius_trace_density_verify_2026-07-14.json`
- `_results/abc_shadow_tomograph_at1_dag_v13_2026-07-14.json`
- `_results/abc_shadow_tomograph_at1_dag_v13_verify_2026-07-14.json`
- `_results/abc_shadow_tomograph_registry_v89_2026-07-14.json`
- `_results/abc_shadow_tomograph_registry_v89_verify_2026-07-14.json`
- `_proof-notes/MG_FABLE5_A1_B1_C1_review_hardening_2026-07-14.md`
- `_scripts/abc_fable5_lemma_hardening_verify.py`
- `_results/abc_fable5_lemma_hardening_verify_2026-07-14.json`
- `_scripts/abc_shadow_tomograph_registry_v90.py`
- `_results/abc_shadow_tomograph_registry_v90_2026-07-14.json`
- `_scripts/abc_shadow_tomograph_registry_v90_verify.py`
- `_results/abc_shadow_tomograph_registry_v90_verify_2026-07-14.json`
- `_proof-notes/MG_PHASE4_VERTICAL_DEEP_theorem_sketch_2026-07-14.md`
- `_proof-notes/MG_PHASE4_HORIZONTAL_SPLIT_theorem_sketch_2026-07-14.md`
- `_proof-notes/MG_PHASE4_MIXED_ANCHORS_theorem_sketch_2026-07-14.md`
- `_proof-notes/MG_PHASE4_INCONSISTENT_provenance_repair_2026-07-14.md`
- `_scripts/abc_phase4_outcome_blind_theorem_sketch_verify.py`
- `_results/abc_phase4_outcome_blind_theorem_sketch_verify_2026-07-14.json`
- `_scripts/abc_shadow_tomograph_registry_v91.py`
- `_results/abc_shadow_tomograph_registry_v91_2026-07-14.json`
- `_scripts/abc_shadow_tomograph_registry_v91_verify.py`
- `_results/abc_shadow_tomograph_registry_v91_verify_2026-07-14.json`
- `_proof-notes/MG_K2_FREY_good_trace_relation_order_reduction_2026-07-15.md`
- `_scripts/abc_k2_frey_good_trace_relation_order_reduction.py`
- `_results/abc_k2_frey_good_trace_relation_order_reduction_2026-07-15.json`
- `_scripts/abc_k2_frey_good_trace_relation_order_reduction_verify.py`
- `_results/abc_k2_frey_good_trace_relation_order_reduction_verify_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v92.py`
- `_results/abc_shadow_tomograph_registry_v92_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v92_verify.py`
- `_results/abc_shadow_tomograph_registry_v92_verify_2026-07-15.json`
- `_sources/k2_frey_ainfinity_massey_presentation_source_record_2026-07-15.md`
- `_proof-notes/MG_K2_FREY_ainfinity_massey_coverage_2026-07-15.md`
- `_scripts/abc_k2_frey_ainfinity_massey_coverage.py`
- `_results/abc_k2_frey_ainfinity_massey_coverage_2026-07-15.json`
- `_scripts/abc_k2_frey_ainfinity_massey_coverage_verify.py`
- `_results/abc_k2_frey_ainfinity_massey_coverage_verify_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v93.py`
- `_results/abc_shadow_tomograph_registry_v93_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v93_verify.py`
- `_results/abc_shadow_tomograph_registry_v93_verify_2026-07-15.json`
- `_sources/k2_frey_trace_source_equality_source_record_2026-07-15.md`
- `_proof-notes/MG_K2_FREY_trace_source_equality_2026-07-15.md`
- `_scripts/abc_k2_frey_trace_source_equality.py`
- `_results/abc_k2_frey_trace_source_equality_2026-07-15.json`
- `_scripts/abc_k2_frey_trace_source_equality_verify.py`
- `_results/abc_k2_frey_trace_source_equality_verify_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v94.py`
- `_results/abc_shadow_tomograph_registry_v94_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v94_verify.py`
- `_results/abc_shadow_tomograph_registry_v94_verify_2026-07-15.json`
- `_sources/k2_frey_finite_flat_rank_envelope_source_record_2026-07-15.md`
- `_proof-notes/MG_K2_FREY_finite_flat_rank_envelope_2026-07-15.md`
- `_scripts/abc_k2_frey_finite_flat_rank_envelope.py`
- `_results/abc_k2_frey_finite_flat_rank_envelope_2026-07-15.json`
- `_scripts/abc_k2_frey_finite_flat_rank_envelope_verify.py`
- `_results/abc_k2_frey_finite_flat_rank_envelope_verify_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v95.py`
- `_results/abc_shadow_tomograph_registry_v95_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v95_verify.py`
- `_results/abc_shadow_tomograph_registry_v95_verify_2026-07-15.json`
- `_sources/k2_frey_active_four_source_target_repair_source_record_2026-07-15.md`
- `_proof-notes/MG_K2_FREY_active_four_source_target_repair_2026-07-15.md`
- `_scripts/abc_k2_frey_active_four_source_target_repair.py`
- `_results/abc_k2_frey_active_four_source_target_repair_2026-07-15.json`
- `_scripts/abc_k2_frey_active_four_source_target_repair_verify.py`
- `_results/abc_k2_frey_active_four_source_target_repair_verify_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v96.py`
- `_results/abc_shadow_tomograph_registry_v96_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v96_verify.py`
- `_results/abc_shadow_tomograph_registry_v96_verify_2026-07-15.json`
- `_sources/k2_frey_active_four_local_branch_mass_source_record_2026-07-15.md`
- `_proof-notes/MG_K2_FREY_active_four_local_branch_mass_rank_two_2026-07-15.md`
- `_scripts/abc_k2_frey_active_four_local_branch_mass.py`
- `_results/abc_k2_frey_active_four_local_branch_mass_2026-07-15.json`
- `_scripts/abc_k2_frey_active_four_local_branch_mass_verify.py`
- `_results/abc_k2_frey_active_four_local_branch_mass_verify_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v97.py`
- `_results/abc_shadow_tomograph_registry_v97_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v97_verify.py`
- `_results/abc_shadow_tomograph_registry_v97_verify_2026-07-15.json`
- `_sources/k2_frey_congruence_depth_branch_width_source_record_2026-07-15.md`
- `_proof-notes/MG_K2_FREY_congruence_depth_branch_width_ablation_2026-07-15.md`
- `_scripts/abc_k2_frey_congruence_depth_branch_width_ablation.py`
- `_results/abc_k2_frey_congruence_depth_branch_width_ablation_2026-07-15.json`
- `_scripts/abc_k2_frey_congruence_depth_branch_width_ablation_verify.py`
- `_results/abc_k2_frey_congruence_depth_branch_width_ablation_verify_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v98.py`
- `_results/abc_shadow_tomograph_registry_v98_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v98_verify.py`
- `_results/abc_shadow_tomograph_registry_v98_verify_2026-07-15.json`
- `_sources/k2_frey_branch_degree_mass_sharpness_source_record_2026-07-15.md`
- `_proof-notes/MG_K2_FREY_branch_degree_mass_sharpness_2026-07-15.md`
- `_scripts/abc_k2_frey_branch_degree_mass_sharpness.py`
- `_results/abc_k2_frey_branch_degree_mass_sharpness_2026-07-15.json`
- `_scripts/abc_k2_frey_branch_degree_mass_sharpness_verify.py`
- `_results/abc_k2_frey_branch_degree_mass_sharpness_verify_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v99.py`
- `_results/abc_shadow_tomograph_registry_v99_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v99_verify.py`
- `_results/abc_shadow_tomograph_registry_v99_verify_2026-07-15.json`
- `_sources/k2_frey_trace_nilpotent_quotient_source_record_2026-07-15.md`
- `_proof-notes/MG_K2_FREY_trace_nilpotent_quotient_certificate_2026-07-15.md`
- `_scripts/abc_k2_frey_trace_nilpotent_quotient_certificate.py`
- `_results/abc_k2_frey_trace_nilpotent_quotient_certificate_2026-07-15.json`
- `_scripts/abc_k2_frey_trace_nilpotent_quotient_certificate_verify.py`
- `_results/abc_k2_frey_trace_nilpotent_quotient_certificate_verify_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v100.py`
- `_results/abc_shadow_tomograph_registry_v100_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v100_verify.py`
- `_results/abc_shadow_tomograph_registry_v100_verify_2026-07-15.json`
- `_sources/k2_frey_nine_bridge_trace_quotient_census_source_record_2026-07-15.md`
- `_proof-notes/MG_K2_FREY_nine_bridge_trace_quotient_census_2026-07-15.md`
- `_scripts/abc_k2_frey_nine_bridge_trace_quotient_census.py`
- `_results/abc_k2_frey_nine_bridge_trace_quotient_census_2026-07-15.json`
- `_scripts/abc_k2_frey_nine_bridge_trace_quotient_census_verify.py`
- `_results/abc_k2_frey_nine_bridge_trace_quotient_census_verify_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v101.py`
- `_results/abc_shadow_tomograph_registry_v101_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v101_verify.py`
- `_results/abc_shadow_tomograph_registry_v101_verify_2026-07-15.json`
- `_data/abc_k2_good_trace_matrix_corpus_manifest_v1_2026-07-15.json`
- `_sources/k2_good_trace_matrix_corpus_frontier_source_record_2026-07-15.md`
- `_proof-notes/MG_K2_FREY_good_trace_matrix_corpus_frontier_2026-07-15.md`
- `_scripts/abc_k2_good_trace_matrix_corpus_frontier.py`
- `_results/abc_k2_good_trace_matrix_corpus_frontier_2026-07-15.json`
- `_scripts/abc_k2_good_trace_matrix_corpus_frontier_verify.py`
- `_results/abc_k2_good_trace_matrix_corpus_frontier_verify_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v102.py`
- `_results/abc_shadow_tomograph_registry_v102_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v102_verify.py`
- `_results/abc_shadow_tomograph_registry_v102_verify_2026-07-15.json`
- `_proof-notes/MG_PNEW_STREAMING_SERIALISIERUNG_2026-07-15.md`
- `_results/abc_pnew_generalized_local_reduced_cusp_serialization_incident_2026-07-15.json`
- `_scripts/abc_sage_streaming_zlib_pickle.py`
- `_scripts/abc_pnew_generalized_local_production_streaming_sage.py`
- `_data/abc_pnew_generalized_local_streaming_amendment_2026-07-15.json`
- `_results/abc_pnew_generalized_local_streaming_amendment_verify_2026-07-15.json`
- `_results/abc_pnew_generalized_local_streaming_serialization_control_sage_2026-07-15.json`
- `_results/abc_pnew_generalized_local_streaming_serialization_control_verify_2026-07-15.json`
- `_results/abc_pnew_generalized_local_streaming_queue_verify_2026-07-15.json`
- `_compute_queue/jobs/pnew_generalized_local_production_streaming_2026-07-15.json`
- `_compute_queue/jobs/pnew_address_separation_router_front_streaming_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v103.py`
- `_results/abc_shadow_tomograph_registry_v103_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v103_verify.py`
- `_results/abc_shadow_tomograph_registry_v103_verify_2026-07-15.json`
- `_scripts/abc_registry_v104_historical_provenance_repair.py`
- `_data/abc_registry_v104_historical_provenance_repair_2026-07-15.json`
- `_scripts/abc_registry_v104_historical_provenance_repair_verify.py`
- `_results/abc_registry_v104_historical_provenance_repair_verify_2026-07-15.json`
- `_proof-notes/MG_REGISTRY_V104_HISTORISCHE_PROVENIENZREPARATUR_2026-07-15.md`
- `_scripts/abc_shadow_tomograph_registry_v104.py`
- `_results/abc_shadow_tomograph_registry_v104_2026-07-15.json`
- `_scripts/abc_shadow_tomograph_registry_v104_verify.py`
- `_results/abc_shadow_tomograph_registry_v104_verify_2026-07-15.json`
- `_proof-notes/AUDIT_REGISTRY_V104_HISTORISCHE_PROVENIENZREPARATUR_2026-07-15.md`
- `_proof-notes/WORKSPACE_MERGE_AUDIT_2026-07-15.md`
- `_sources/k2_frey_n590_exact_source_depth_source_record_2026-07-16.md`
- `_proof-notes/MG_K2_FREY_n590_exact_source_depth_2026-07-16.md`
- `_scripts/abc_k2_frey_n590_exact_source_depth.py`
- `_results/abc_k2_frey_n590_exact_source_depth_2026-07-16.json`
- `_scripts/abc_k2_frey_n590_exact_source_depth_verify.py`
- `_results/abc_k2_frey_n590_exact_source_depth_verify_2026-07-16.json`
- `_scripts/abc_shadow_tomograph_registry_v108.py`
- `_results/abc_shadow_tomograph_registry_v108_2026-07-16.json`
- `_scripts/abc_shadow_tomograph_registry_v108_verify.py`
- `_results/abc_shadow_tomograph_registry_v108_verify_2026-07-16.json`
- `_sources/k2_frey_four_source_rank_squeeze_source_record_2026-07-16.md`
- `_proof-notes/MG_K2_FREY_four_source_rank_squeeze_joint_audit_2026-07-16.md`
- `_scripts/abc_k2_frey_four_source_rank_squeeze_joint_audit.py`
- `_results/abc_k2_frey_four_source_rank_squeeze_joint_audit_2026-07-16.json`
- `_scripts/abc_k2_frey_four_source_rank_squeeze_joint_audit_verify.py`
- `_results/abc_k2_frey_four_source_rank_squeeze_joint_audit_verify_2026-07-16.json`
- `_scripts/abc_shadow_tomograph_registry_v110.py`
- `_results/abc_shadow_tomograph_registry_v110_2026-07-16.json`
- `_scripts/abc_shadow_tomograph_registry_v110_verify.py`
- `_results/abc_shadow_tomograph_registry_v110_verify_2026-07-16.json`
- `_data/abc_k2_frey_n240_pseudodeformation_iwasawa_obstruction_contract_v1_2026-07-16.json`
- `_sources/k2_frey_n240_pseudodeformation_iwasawa_obstruction_source_record_2026-07-16.md`
- `_proof-notes/MG_K2_FREY_n240_pseudodeformation_iwasawa_obstruction_2026-07-16.md`
- `_scripts/abc_k2_frey_n240_pseudodeformation_iwasawa_obstruction.py`
- `_results/abc_k2_frey_n240_pseudodeformation_iwasawa_obstruction_2026-07-16.json`
- `_scripts/abc_k2_frey_n240_pseudodeformation_iwasawa_obstruction_verify.py`
- `_results/abc_k2_frey_n240_pseudodeformation_iwasawa_obstruction_verify_2026-07-16.json`
- `_scripts/abc_shadow_tomograph_registry_v111.py`
- `_results/abc_shadow_tomograph_registry_v111_2026-07-16.json`
- `_scripts/abc_shadow_tomograph_registry_v111_verify.py`
- `_results/abc_shadow_tomograph_registry_v111_verify_2026-07-16.json`

## Claim-Grenze

Bewiesen sind die exakten endlichen Tiefen von acht vorhandenen realen
K2-Spurquellen, abstrakt die Nichtimplikation von Paar-Kongruenztiefe,
Zweigbreite oder Quellrang auf wachsendes `D_tr`, die scharfe vollständige
Zweiggradmassenhülle und ihre Nichtumkehrbarkeit sowie die
Spurquotienten-Untergrenze `D_tr≥L` und, durch Registry v108, die exakte
Identifikation `A_D^tr≅F_5[t]/(t³)`, `D_tr=3` samt kubischer minimaler
Relation für den realen Kalibrator `590/5`, sowie der vollständige endliche
Neunerzensus mit acht Tiefen-zwei-Fällen, einem Tiefen-drei-Fall und keinem
Fall oberhalb drei. Durch Registry v110 sind davon acht Quellen exakt:
`590/5` bei Tiefe drei sowie `494/17`, `645/11`, `1056/3`, `590/3`,
`1961/3`, `1961/19` und `1056/5` bei Tiefe zwei. Hinzu kommt die
erschöpfende v102-Matrixkorpusgrenze: Unter zwölf entdoppelten realen Fällen
haben die guten Primoperatorfenster maximal Tiefe drei; die volle Tiefe sechs
von `240b6/2` ist keine gute-Spur-Tiefe sechs. Daraus folgt weder für die drei
zusätzlichen Matrixfälle noch familienweit ein globaler Spurquellensatz. Die
v94-Ausnahme `1056/3` bleibt als A∞-Stabilitätsaussage ausgeschlossen; ihre
Exaktheit folgt unabhängig über `R=T` und die vollständige lokale Ordnung.
Registry v111 präzisiert den neunten Brückengegenstand: Die breite
`240/3`-K1-Quelle besitzt den Quotienten `F_3[[Y]]`, ist nicht artinsch und
hat kein endliches `D_tr`. Dies ist keine neunte endliche Exaktheit. Der
engere ordinary Quotient `R_ps^ord` bleibt ohne quellseitige Selmer-, Rang-
oder `R=T`-Obergrenze offen; die breite Iwasawa-Familie verletzt seine
lokale Bedingung und widerlegt K2 daher nicht. Nicht bewiesen sind
insbesondere eine familienuniforme K1U-/K2- oder Fitting-Schranke, deren
Falschheit in der Frey-Familie, FAQS, AT‑3, AT‑5 oder `abc`.
