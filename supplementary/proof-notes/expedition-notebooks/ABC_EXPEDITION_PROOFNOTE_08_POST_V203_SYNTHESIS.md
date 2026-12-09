# BEWEISNOTIZ (Teil 8) — Gesamtstand bis zu den Post-V203-Prüfungen

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Companion Atlas Concept DOI: `10.5281/zenodo.21916900` (v2.1 Record `24978074`)
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **Frische Fortsetzung gemäß der Regel für lange Projektdateien.**
> Direkter Vorläufer: `ABC_EXPEDITION_PROOFNOTE_07_FINITE_FITTING_RESIDUAL_CORE.md`.
> Teil 7 bleibt als historische Detailakte erhalten; diese Datei beginnt mit
> der nach seinem letzten Stand erreichten Wasserlinie. Kanonische Steuerdatei:
> [GESAMTPLAN_ABC_BEWEIS.md](GESAMTPLAN_ABC_BEWEIS.md).

**Stand:** 2026-07-22, nach den V167-Martinet-, q-Index-/Fincke-, Spiegelnorm-, Hasse-Sieb-, rationalen Flächen-, integralen Linien-, Ganzzahlenebenen-, Potenzbasis-Normalform-, inhaltssensitiven Kummer-Norm-, Primzahlpotenz-Siebökonomie-, H/D/E-Quadratwurzel-, äußeren H-Gitter-, W-/D₂-Faserkompressions-, N₀-/Ratio-/E_lin-/W-Linienkompressions-, E_lin-Quadratgenerator-, positiven Small-W-q-Projektions-, d₀-Komplettkollaps-, B=0-Normlücken-, Large-W-z-Quotienten-/Hüllkappen-, lokalen CRT-Hüllenverschärfungs-, analytischen Near-cubic-Streifen-, T/J-Streifenfaser-, rekursiven periodischen J-Lokalsieb-, exakten S-Schicht-/gewichteten Integritäts-, zentrierten Charaktersummen-, hybriden Zwei-H-Faser-, boxgegatterten Zwei-H-Charakter-, D-/S₀-Kompressions-No-go-, H-spezifischen Quadrat-CRT-, globalen Vierprim-CountBox-No-go-, kurzen-E-CRT-Wurzelclusterkappen-, inhaltsstratifizierten E-/k-Kappen-, exakten g-stratifizierten Drei-Tail-Census-, vierten Tail-Census-, Paritäts-/Primitive-CountBox-, direkt gepaarten Odd-Hybrid- sowie Fourier-L¹-24- und -22-Preflights; ergänzt am 2026-07-25 um das V204-Familienboden-Gate, am 2026-07-26 um das HC0F-F2-T-OLDNIL-Deflationsgate und am 2026-07-28 um Ketten-Teleskopsatz, flache nichtgespaltene OLDNIL-Gegenfamilie, `240b6/2`-Socle-/Gorenstein-Obstruktion, exakte Gradlex-Polynompräsentation, vollständiges Spezialfaser-Kolonprofil und den exakten Colon-Basiswechselsatz (B9/P5.2, Phase 5, nullgewichtet)
**Beweisstatus:** Kein abc-Beweis.
**Operativer Meilensteinstand:** `15/35 = 42,9 %`; dies ist keine
Beweiswahrscheinlichkeit und keine Zeitprognose.

## HEAD-UPDATE 2026-07-29zzzz — orientierter 12-Zeilen-Matrixjob kontrolliert auf Mac gestartet

Der geschützte P3.2b-Prozess war beim frischen read-only Mac-Readback
natürlich beendet. Die Legacy-Runner-Semantik zählt freie, inaktive,
spekulative und purgeable Seiten; damit waren `16.700927734375 GiB`
gegen das 12-GiB-Gate verfügbar, bei Load `1.42626953125`.

Vor der Live-Aktivierung wurden zwei echte Startfehler im blockierten
Vertrag gefunden: `{bash}` wird nicht ersetzt, und `{sage}` löst auf
diesem Mac bereits zum Python-Interpreter der Sage-Umgebung auf, weshalb
ein zusätzliches `-python` ungültig wäre. Der korrigierte Kandidat
bestand Aktivierungs-Preflight `41/41`, unabhängigen Retest `28/28`,
`20/20` Mutationen, Mac-Fixture `6/6` und isolierten Runner-Dry-run.
Lokaler, gestagter und live installierter SHA-256 sind identisch:

`19eb586353d5f4c1cff9086e68b72b8511c131bd5addda86e0cdf7a539df4d93`.

Der vorhandene Loop-Runner startete den Job mit Shell-PID `68384` und
Sage-PID `68385`. Der erste atomare Checkpoint lautet
`computing_certified_global_class_group`; Sage 10.8 lief beim Readback
mit 100 % CPU. Kein zweiter Runner, kein Fast Track, keine Präemption,
kein Signal. Das ist noch kein Matrixresultat: Parent, `c_2`, reale
`12 x (11+c_2)`-Matrix, Rang, HNF, JBOUND und abc bleiben offen;
`15/35` unverändert. Evidenz:
`_proof-notes/MG_JBOUND_V126_B2_C1_ORIENTED_TANGENT_MAC_ACTIVATION_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29zzz — relatives `O_1`-Nakayama reduziert `R=T` und Faser auf das Matrixzertifikat

Für den endlichen vollständigen lokalen orientierten Festtypring
`R_or` über

`O_1=Z_3[zeta_3]`, `pi=zeta_3-1`

liefert der tatsächliche `c=1`-Punkt eine `O_1`-Retraktion. Ist der
relative Kotangentialraum

`m_Ror/(m_Ror²+pi*R_or)`

null, so gibt zweistufiges Nakayama zuerst
`R_or/pi*R_or=F_3` und danach `R_or/O_1=0`. Also
`R_or=O_1`. Die gebundene typisierte Hecke-Surjektion und der modulare
`O_1`-Punkt erzwingen dann `T_or=O_1`; damit ist die orientierte
lokalisierte `c=1`-Faser automatisch vollständig, reduziert und vom
Grad eins. Der unorientierte gute Spurring bleibt konsistent
`O_1` von `Z_3`-Rang zwei.

Hauptaudit `53/53`, unabhängiger Retest `14/14`, Mutationen
`30/30 + 22/22`. Der reale Nullraum ist nicht behauptet: langer
quartischer Parent, `c_2`, Matrix `12 x (11+c_2)` und Rang fehlen.
Das aktive Gate lautet nun ausschließlich
`JBOUND-FREY-CHAR0-B2-C1-ORIENTED-RELATIVE-TANGENT-CERTIFICATE`.
Danach bleibt der gemeinsame Bildverband/HNF offen; kein JBOUND- oder
abc-Claim, `15/35` unverändert. Evidenz:
`_proof-notes/MG_JBOUND_V126_B2_C1_O1_RELATIVE_RT_FIBRE_BRIDGE_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29zz — gute `c=1`-Spuralgebra ist exakt `O_1`; `Z_3`-Deszendenz unmöglich

Der v126-Restpunkt ist absolut irreduzibel. Deshalb ist der
festdeterminante Deformationsring und sein `c=1`-Festtypquotient
topologisch durch universelle Spuren erzeugt. Die bereits bewiesene
Surjektion

`R_c1→O_1=Z_3[zeta_3]`

erzwingt daher, dass die globalen Spuren des tatsächlichen Punkts
`O_1` erzeugen. Das gute-Frobenius-Dichtelemma ersetzt alle globalen
Spuren durch gute Frobeniusspuren. Somit gilt exakt

`T_good(rho_c1)=O_1`, `rank_Z3=2`.

Für `pi=zeta_3-1` ist `tau(pi)=-3-pi`; daher
`O_1^tau=Z_3`. Die bislang verlangte Deszendenz sämtlicher guter
Spuren nach `Z_3` widerspricht der Spurenerzeugung und ist unmöglich.
Mindestens eine gute Frobeniusspur ist nicht invariant; eine konkrete
trennende Primzahl ist noch nicht bestimmt.

Hauptaudit `37/37`, unabhängiger Retest `13/13`, Mutationen `37/37`.
Das neue Gate lautet
`JBOUND-FREY-CHAR0-B2-C1-ORIENTED-RELATIVE-TANGENT-AND-O1-TRACE-FIBRE-COMPLETENESS`.
Reale 12-Zeilen-Matrix, orientierter relativer Kern, `R=T` über `O_1`,
vollständige lokalisierte Faser, HNF, JBOUND und abc bleiben offen;
`15/35` unverändert. Evidenz:
`_proof-notes/MG_JBOUND_V126_B2_C1_TRACE_GENERATION_DESCENT_OBSTRUCTION_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29z — absoluter `c=1`-Tangent-Null-Pfad falsifiziert; orientierter 12-Zeilen-Gate

Die reale Ordnung-3-Typkomponente besitzt eine unvermeidbare
Koeffizientengitterrichtung. Mit
`O_1=Z_3[zeta_3]`, `pi=zeta_3-1` gilt

`pi²+3pi+3=0`, `v_pi(3)=2` und `det(sigma-I)=3`.

Ein `Z_3`-Gitter mit trivialer Trägheitsreduktion würde dagegen
`9 | det(sigma-I)` erzwingen. Der von Gee gelieferte `c=1`-Punkt
surjiziert daher vom universellen Ring auf `O_1`; folglich hat
`m_R/(m_R²+3R)` Dimension mindestens eins. Der zuvor verlangte
absolute Tangent-Null-/Rang-eins-Pfad ist unmöglich. Der konditionale
Nakayama-Satz bleibt formal korrekt.

Die erzwungene erste Ordnung ist in der quartischen Shapiro-Basis
`(1,2,0,0)→e+f` und unterscheidet sich von der ausgewählten
Steinberggeraden `(0,2,2,0)`. Der korrigierte Pfad orientiert die
Typkomponente über `O_1`. Lokal bei `1061` ist der orientierte
unframed Funktor relativ starr; der globale Quotient verwendet deshalb
alle drei Adjungierten-Zeilen `h,e,f`. Die Produktionsmatrix hat
`12 x (11+c_2)`, und nur voller Spaltenrang darf den orientierten
relativen Tangentialselmerkern null setzen.

Koeffizientenaudit `32/32`, unabhängiger Retest `11/11`,
Mutationen `29/29`; orientierter Preflight `30/30`, unabhängiger
Retest `18/18`, Mutationen `21/21`, Postprozessor-Fixture `6/6`.
Der Mac-Vertrag ist bewusst `blocked`; der lange Klassen-/Kummerlauf
wurde nicht gestartet und der geschützte P3.2b-Zustand nicht abgefragt
oder verändert. Neues Gate:
`JBOUND-FREY-CHAR0-B2-C1-ORIENTED-RELATIVE-TANGENT-AND-TRACE-DESCENT`.
Reale Matrix, relativer Kern, Spurdeszendenz, HNF, JBOUND und abc
bleiben offen; `15/35` unverändert. Evidenz:
`_proof-notes/MG_JBOUND_V126_B2_C1_COEFFICIENT_OBSTRUCTION_AND_ORIENTED_TANGENT_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29y — `c=1`-Festtyp-Tangentialselmer genügt exakt für Rang eins

Für den endlichen lokalen globalen `c=1`-Festtyp-Deformationsring `R`
ist eine positive Rang-eins-Bridge geschlossen. Gilt

`m_R/(m_R²+3R)=0`,

so hat die Spezialfaser keinen maximalen Idealanteil und ist `F_3`.
Nakayama macht `1` zum `Z_3`-Modulerzeuger von `R`. Der von Gee
garantierte Charakteristik-0-Punkt erzwingt die Injektivität der
Strukturabbildung; damit `R≅Z_3`. Nach festtypisierter surjektiver
`R→T`-Urkunde folgt `T≅Z_3`. Rang, generischer Grad und
Eigenpaket-Gradsumme sind dann exakt eins, die generische Faser
reduziert.

Der aktuelle `c=1`-Lift ist nur theorem-garantiert: Es gibt weder
Eigenpaket-Identifier noch globale Eigenwerte oder Koeffizientenordnung.
Der vorhandene b2-IKM-Preflight darf das neue Gate nicht bedienen, weil
er bei `q=1061` modulo einer ausgewählten Steinberggeraden arbeitet,
während der Festtypring den zahmen Typ
`diag(zeta_3,zeta_3^-1)` mit `N=0` verlangt. Auch dessen langer
Klassenrang-/`11×11`-Lauf wurde nicht ausgeführt.

Der fail-closed Intake akzeptiert nur ein hashgebundenes Zertifikat mit
exaktem lokalen Ledger, globaler Cocyclenbasis, vollständiger
Lokalisierungsmatrix, Kerndimension null, Kotangentialidentifikation und
festtypisierter `R→T`-Urkunde. Synthetischer Positivpfad `R=T=Z_3`
und Steinberg-vs.-`N=0`-Negativpfad sind grün.

Hauptaudit `30/30`, unabhängig/CLI `14/14`,
Resultatmutationen `38/38`, Zertifikatsmutationen `33/33`;
Compile/Ruff grün. Neues Gate:
`JBOUND-FREY-CHAR0-B2-C1-FIXED-TYPE-TANGENT-SELMER-INTAKE`.
Noch kein realer Rang-eins-, HNF-, JBOUND- oder abc-Claim; `15/35`
unverändert. Evidenz:
`_proof-notes/MG_JBOUND_V126_B2_C1_NAKAYAMA_RANK_ONE_BRIDGE_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29x — Dimension und Liftexistenz bestimmen den `b=2,c=1`-Faserrang nicht

Die Gee-/Diamond-Quellen wurden gegen das noch offene
Faser-Vollständigkeitsgate typgeprüft. Gee liefert
Äquidimensionalität eins der lokalen Festtyp-Faser, globale Dimension
mindestens eins, endlichen positiven `O`-Rang und die Existenz eines
modularen Lifts. Diamond identifiziert Deformations- und Hecke-Algebra.
Keiner dieser Sätze berechnet den exakten Rang, den reduzierten
generischen Grad oder die Gradsumme aller Eigenpakete.

Die parametrische Familie

`A_n=Z_3[X]/(X^n−3)`, `n≥1`,

ist monisch-Eisenstein, endlich frei vom Rang `n`, lokal,
eindimensional und besitzt genau die residuale Maximalstelle `(3,X)`.
Ihre generische Faser ist reduziert vom Grad `n`. Damit sind Dimension
eins, Lokalität und eine Reststelle mit beliebigem endlichem Rang
vereinbar. `Z_3[X]/((X−1)^2)` zeigt zusätzlich, dass ohne
Reduziertheitsnachweis Stützgrad und Multiplizitätslänge auseinanderfallen.

Hauptaudit `33/33`, unabhängig `10/10`, Mutationen `38/38`;
deterministischer CLI-Replay grün. Die echte Faser kann Rang eins oder
größeren Rang haben; beides ist weiterhin unbewiesen. Neues Gate:
`JBOUND-FREY-CHAR0-B2-C1-GLOBAL-EIGENPACKET-COEFFICIENT-ORDER-AND-EXACT-FINITE-RANK-DEGREE-EXHAUSTION`.
Keine HNF, kein JBOUND-/abc-Claim; `15/35` unverändert. Evidenz:
`_proof-notes/MG_JBOUND_V126_B2_FIBRE_RANK_TYPECHECK_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29w — realer `b=2`-Hecke-Pilot isoliert die Vollständigkeitslücke

Für die konkrete b=2-Frey-Kurve wurden an den zwölf guten Primstellen

`5,7,11,13,17,19,23,29,31,37,43,47`

die Spuren

`-2,-4,4,-6,-2,-4,8,6,0,10,4,8`

exakt bestimmt. Zeichensumme und vollständige direkte Punktzählung auf
der quadratischen `(-1)`-Drehung stimmen in jeder Zeile überein; alle
Hasse-Schranken gelten. Der residuale Fingerprint aus
`(p,a_p mod 3,p mod 3)` ist kanonisch hashgebunden.

Bei `b=2` ist der einzige konstruierte untere Typ `c=1`. Aus
`zeta_3+zeta_3^(-1)=-1` folgt `u_1=-3` und
`f_1(X)=X+3`. Der universelle Spurseparator im tatsächlichen
Frey/`c=1`-Paarbild ist `t=(0,-3)`, also
`f_1(t)=(3,0)`. Zusammen mit der gemeinsamen residualen Reduktion folgt
exakt

`eta_(Frey,c1)=(3)`, `length=1`.

Dies schließt den tatsächlich konstruierten Untertyp-Ast, aber nicht die
gesamte lokalisierte Faser: Ein endlicher Frey-Fingerprint beweist keine
Eindeutigkeit, der lokale Spurkörper `Q_3` bestimmt nicht automatisch die
globale Koeffizientenordnung, und weitere `c=1`-Eigenpakete sind nicht
ausgeschlossen.

Hauptaudit `34/34`, unabhängig `11/11`, CLI `11/11`,
Resultatmutationen `39/39`, Vertragsmutationen `15/15`;
Compile/Ruff grün. Reales `c=1`-Manifest und kanonische HNF fehlen.
Neues Gate:
`JBOUND-FREY-CHAR0-B2-C1-GLOBAL-EIGENPACKET-COEFFICIENT-ORDER-AND-EXACT-FINITE-RANK-DEGREE-EXHAUSTION`.
Kein JBOUND-/abc-Claim; `15/35` unverändert. Evidenz:
`_proof-notes/MG_JBOUND_V126_B2_LOCALIZED_HECKE_PILOT_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29v — lokalisierter Hecke-Producer fail-closed spezifiziert

Der fehlende Producer zwischen dem Vollambient-No-go und dem fertigen
Hecke-Lattice-Readback besitzt nun einen exakten Vertrag. Für jedes
`b>=2` muss er gemeinsam die rationale Frey-Verzweigung und alle unteren
Typen `c=1,...,b−1` über demselben residualen Maximalideal erfassen.
Getrennte Per-Orbit-Dateien genügen nicht; verlangt wird eine bewiesene
vollständige lokalisierte Faser.

Alle Koeffizientenordnungen müssen in eine gemeinsame integrale
Produktnormalisierung eingebettet werden. Aus hashgebundenen guten
Hecke-Eigenwerttupeln sind der koordinatenweise Algebraabschluss und
alle Zweigprojektionen zu zertifizieren. Endliche `3`-adische Präzision
erlaubt eine exakte HNF nur mit bewiesener Index-/Leiterschranke,
Präzision strikt darüber, Stabilisierung bei zwei aufeinanderfolgenden
Präzisionen und Exaktlift.

Eine synthetische spaltenorientierte Rang-4-HNF durchläuft den
vorhandenen Lattice-Readback mit Exitcode null und liefert exakt
`r=1`, Sättigungsgewinn zwei. Eine absichtlich unvollständige
Producer-Fixture sowie fehlende und ungültige CLI-Manifeste werden
fail-closed verworfen; der Vertragsprüfer schreibt selbst niemals die
kanonische HNF.

Hauptaudit `38/38`, unabhängig `10/10`, CLI `9/9`,
Resultatmutationen `31/31`, Vertragsmutationen `17/17`;
Compile/Ruff grün. Reales Producer-Manifest und kanonische v126-HNF
bleiben abwesend. Neues Gate:
`JBOUND-FREY-CHAR0-MAXIMAL-IDEAL-LOCALIZED-HECKE-PRODUCER-B2-PILOT-IMPLEMENTATION`.
Keine realen Eigenpakete, kein JBOUND-/abc-Claim; `15/35` unverändert.
Evidenz:
`_proof-notes/MG_JBOUND_V126_LOCALIZED_HECKE_PRODUCER_CONTRACT_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29u — beweglicher Kubuskern lässt den Vollambientraum entweichen

Die Festträger-Endlichkeit impliziert für jede unendliche Folge
verschiedener positiver ganzzahliger Legendre-Parameter

`p_max(kappa_3(s_n(s_n+1)))→∞`.

An jeder entweichenden ungeraden Kubuskernprimstelle ist die
Tate-Kummer-Klasse bereits wegen der nicht durch drei teilbaren
Bewertung nichttrivial; die Primstelle liegt im residualen Leiter. Für
Primlevel gilt

`g(X_0(p))=(p+1)/12−e_2/4−e_3/3`,

also `12g≥p−13`. Der Level-`p`-Oldspace injiziert in den vollständigen
Zielambientraum. Daher rettet auch eine uniform beschränkte Anzahl
beweglicher Kubuskernprimen keine Vollraum-Modularsymbolproduktion.

Der Scope-Audit zeigt zugleich, dass die vorhandenen v126-b=2-
Lokalisierungsartefakte ausschließlich adjungierte Selmer-/Kummerdaten
adressieren. Klassengruppenrang, globale Kummergeneratoren und
`11×11`-Matrix fehlen; Hecke-Eigenpakete oder eine gemeinsame HNF werden
nicht produziert.

Hauptaudit `29/29`, unabhängig `7/7`, `30/30` Mutationen;
Compile/Ruff grün. Neues Gate:
`JBOUND-FREY-CHAR0-MAXIMAL-IDEAL-LOCALIZED-HECKE-EIGENPACKET-PRODUCER-SPEC`.
Maximalideal-lokalisierte Methoden und andere Frey-Modelle bleiben
offen. Keine HNF-Basis, kein JBOUND-/abc-Claim; `15/35` unverändert.
Evidenz:
`_proof-notes/MG_JBOUND_V126_MOVING_KERNEL_AMBIENT_ESCAPE_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29t — fester Kubuskernträger per Thue-Endlichkeit ausgeschlossen

Für eine feste endliche Primmenge `S` erzwingt
`supp(kappa_3(s(s+1)))⊂S` eindeutige Zerlegungen

`s=A x^3`, `s+1=B y^3`

mit teilerfremden kubusfreien `S`-Einheiten `A,B`. Jede Primstelle hat
genau fünf disjunkte Exponentenzustände, also gibt es höchstens
`5^|S|` Gleichungen

`B y^3−A x^3=1`.

Für `A,B` teilerfremd und kubusfrei ist die binäre kubische Form außer
bei `A=B=1` irreduzibel; der Thue-Endlichkeitssatz liefert pro Form nur
endlich viele ganzzahlige Lösungen. Der reduzible Fall besitzt keine
positive Lösung, weil `y^3−x^3≥3` für `y>x≥1`.

Somit trägt kein fester endlicher Kubuskernträger eine unendliche
positive Legendre-Parameterfamilie. Auch eine uniforme numerische
Schranke für alle Kubuskernprimen ist unmöglich. v126 ist tatsächlich
unendlich: `v_3(q_b+1)=b` macht die `q_b` und `s_b` paarweise
verschieden.

Hauptaudit `32/32`, unabhängig `7/7`, `32/32` Mutationen;
Compile/Ruff grün. Bewegliche Primträger beschränkter Kardinalität,
lokalisierte Hecke-Produktion und andere Frey-Modelle bleiben offen.
Neues Gate:
`JBOUND-FREY-CHAR0-MOVING-CUBE-KERNEL-LOCALIZED-HECKE-OR-ALTERNATE-FREY-MODEL`.
Keine HNF-Basis, kein JBOUND-/abc-Claim; `15/35` unverändert. Evidenz:
`_proof-notes/MG_JBOUND_V126_CUBE_KERNEL_THUE_FINITENESS_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29s — fester-residualer Hilfsprimen-Shortcut geschlossen

Eine feste kleine residuale Frey-Kurve mit bei `q_b` guter Reduktion
hat dort Leiterexponent null. Der vorgeschriebene zahme Typ
`diag(zeta_(3^b),zeta_(3^b)^(-1))` hat Leiterexponent zwei. Eine solche
Primstelle kann im uneingeschränkten `T_Σ` als Hilfs-Level-Raising-
Adresse dienen, ersetzt aber keine primitive Frey-Level-Familie.

Für die bestehende v126-b=2-Kurve gilt demgegenüber an `q=1061`
`v_q(s)=3` und `v_q(Delta_min)=6`; die residuale Tate-Klasse ist dort
wegen `q≡−1 mod 3` und damit bijektiver Kubusabbildung auf den lokalen
Einheiten trivial. Gleichwohl ist der Kubuskern von `s(s+1)`
`{2,41,383,2314485018667986943}` und enthält weiterhin den riesigen
ungeraden Primfaktor. Außerdem bleiben Frey-Leiter eins und Typ-Leiter
zwei in getrennten primitiven Zellen.

Eine computierbare theorem-matched Ersatzfamilie benötigt daher
mindestens echte schlechte `q_b`, durch drei teilbare positive
Parameterbewertung, kontrollierte lokale Einheiten-/Kummerklassen,
`q_b≡−1 mod 3^b`, festen oder effektiv beschränkten Kubuskern und
erneute Gee-/Diamond-, Surjektivitäts- und Neuallokationsnachweise.
Dies ist kein Existenzsatz. Hauptaudit `28/28`, unabhängig `6/6`,
`37/37` Mutationen; Compile/Ruff grün. Neues Gate:
`JBOUND-FREY-CHAR0-COMPUTABLE-FREY-REDESIGN-CUBE-KERNEL`; lokalisierte
Hecke-Produktion bleibt offen. Keine HNF-Basis, kein JBOUND-/abc-Claim;
`15/35` unverändert. Evidenz:
`_proof-notes/MG_JBOUND_V126_AUXILIARY_REDESIGN_TYPECHECK_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29r — b=2-Vollambient-Produktion rigoros ausgeschlossen

Für die kleinste bestehende v126-Kurve gilt

`s=2^7·41·521^3·1061^3`,

`s+1=383·2314485018667986943`,

wobei der Großfaktor prim ist. Die Stellen
`41,383,2314485018667986943` haben multiplikative
Diskriminantenbewertung zwei und bleiben residual modulo drei
ramifiziert. Daher teilt

`N_odd=36344358248143398965929`

jeden Ziel-Level. Für dieses quadratfreie Dreiprimniveau sind
`mu=37328014381077293432832`, `e_2=e_3=0`, acht Spitzen und damit

`g(X_0(N_odd))=3110667865089774452733`.

Schon der alte Raum injiziert in jeden vollständigen Ziel-Ambientraum.
Eine Vollraum-Modularsymbol-/Eigenpaketproduktion ist deshalb keine
reale Strategie. Hauptaudit `24/24`, unabhängig `6/6`, `27/27`
Mutationen; Compile/Ruff grün.

Lokalisierte Hecke-/Deformationsmethoden und eine theorem-matched
Familie mit kontrolliertem Residualleiter bleiben offen. Neues Gate:
`JBOUND-FREY-CHAR0-B2-LOCALIZED-HECKE-OR-COMPUTABLE-FAMILY-REDESIGN`.
Keine HNF-Basis, kein JBOUND-/abc-Claim; `15/35` unverändert. Evidenz:
`_proof-notes/MG_JBOUND_V126_B2_AMBIENT_DIMENSION_NOGO_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29q — globaler Hecke-Leiter-Lattice-Readback produktionsreif

Für eine zertifizierte Vollrangbasis `B` des gemeinsamen Hecke-Bilds in
einer integralen Produktnormalisierungsbasis und den nur auf dem
Frey-Faktor unterstützten Einheitsvektor `e_F` wird exakt

`Bx=e_F`

gelöst. Dann ist

`r=max_i max(0,−v_3(x_i))`

der minimale Leiterexponent. `3^r x` liefert den positiven
Mitgliedschaftszeugen; eine Koordinate mit negativer Bewertung nach
Multiplikation mit `3^(r−1)` beweist Minimalität. Der Sättigungsgewinn
ist `g_b=(b−1)−r`.

Drei Kontrollordnungen liefern exakt `(r,g)=(3,0),(1,2),(2,1)`.
Vertragsaudit `15/15`, unabhängig `6/6`, `18/18` Mutationen;
Missing-input-Gate Exitcode 2 ohne Output, leere Vorlage Exitcode 1
mit acht Fehlern.

Die vorhandene v126-Akte enthält keine gemeinsame Frey-/Alle-Orbits-HNF-
Basis, sondern nur einzelne Dichteaussagen. Daher kein tatsächlicher
Leiterwert. Neues Gate:
`JBOUND-FREY-CHAR0-GLOBAL-HECKE-EIGENPACKET-LATTICE-INPUT`. Kein
JBOUND- oder abc-Claim; `15/35` unverändert. Evidenz:
`_proof-notes/MG_JBOUND_GLOBAL_HECKE_CONDUCTOR_LATTICE_READBACK_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29p — Trägheitspotenzspuren sättigen den Frey-Leiter nicht

Für `s=tr(rho(sigma))` und Determinante eins erfüllt die vollständige
Potenzspurfamilie

`P_0=2`, `P_1=s`, `P_(n+1)=sP_n−P_(n−1)`,

also `tr(rho(sigma^n))=P_n(s)`. Da umgekehrt `s` bereits die
Potenzspur zu `n=1` ist, gilt exakt

`O[tr(rho(sigma^n)):n∈Z]=O[s]=O[s−2]=O[t]`.

Die Hinzunahme beliebig vieler Trägheitspotenzspuren vergrößert die
Spur-Minimalordnung daher nicht. Ihr Frey-Leiterexponent bleibt `b−1`;
der Sättigungsgewinn ist null. Hauptaudit `20/20`, unabhängig `6/6`,
`23/23` Mutationen; die Laurentidentitäten wurden für `n=0,...,64`
exakt geprüft.

Globale gute Hecke-Operatoren oder andere nachweislich im gemeinsamen
`T_Σ` vorhandene Struktur bleiben offen. Neues Gate:
`JBOUND-FREY-CHAR0-GLOBAL-HECKE-CONDUCTOR-SATURATION-GAIN`. Kein
JBOUND- oder abc-Claim; `15/35` unverändert. Evidenz:
`_proof-notes/MG_JBOUND_V126_INERTIA_TRACE_SATURATION_NOGO_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29o — Nested-Type-Frey-Leiterkorridor

Für das reduzierte gemeinsame Hecke-Bild
`A⊂O_Frey×product_c O_c` und `I=ker(lambda_Frey)` erzwingt die
nichtverschwindende Kernelprojektion auf jeden Zweig

`Ann_A(I)=A∩(O_Frey×0×...×0)`.

Damit ist das Frey-Kongruenzideal exakt die Frey-Leiterkoordinate
`{a:(a,0,...,0)∈A}`. Für die Spur-Minimalordnung
`A_tr=O[t]` ist sie wegen der `b−1` Eisenstein-Minimalpolynome
`(product_c f_c(0))=(3^(b−1))`. Im residual gesättigten Faserprodukt
ist sie `(3)`. Aus
`A_tr⊂A⊂A_sat` folgt daher

`1≤L_actual≤b−1`.

Die zuvor exponentielle Koeffizientengradmasse ist auf die lineare
Orbitanzahl komprimiert. Welcher Korridorpunkt das tatsächliche
Hecke-Bild realisiert, bleibt unbekannt. Hauptaudit `20/20`, unabhängig
`6/6`, `21/21` Mutationen; Compile/Ruff grün. Neues Gate:
`JBOUND-FREY-CHAR0-NESTED-CONDUCTOR-SATURATION-DEPTH`. Kein JBOUND-
oder abc-Claim; `15/35` unverändert. Evidenz:
`_proof-notes/MG_JBOUND_V126_NESTED_CONDUCTOR_CORRIDOR_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29n — Nested-Type-Masse schließt uniformen Cutterweg negativ

Aus `q_b≡−1 mod 3^b` folgen für jedes `1≤c<b` untere
vorgeschriebene Typen der Ordnung `3^c`. Ihre verschiedenen reellen
Koeffizientenorbits haben Grade `e_c=3^(c−1)`. Nach Entfernung des
obersten v126-Orbits bleibt daher mindestens

`D_extra≥sum_(c=1)^(b−1)3^(c−1)=(3^(b−1)−1)/2`.

Jeder First-Separator-Cutter bezahlt somit
`H_extra≥D_extra log(4sqrt(2))`; eine uniforme Extra-Grad- oder
Cutter-Mass-Schranke ist auf dieser Leiter ausgeschlossen. Hauptaudit
`17/17`, unabhängig `4/4`, `14/14` Mutationen; Compile/Ruff grün.

Dies ist ausdrücklich keine Untergrenze für die aggregierte
Frey-Kongruenzlänge: Ein unbeschränktes Budget in einer oberen
Normschranke widerlegt JBOUND nicht. Neues Gate:
`JBOUND-FREY-CHAR0-BRANCH-MASS-CANCELLATION-OR-DIRECT-IDEAL`.
Kein JBOUND- oder abc-Claim; `15/35` unverändert. Evidenz:
`_proof-notes/MG_JBOUND_V126_NESTED_TYPE_EXTRA_MASS_NOGO_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29m — positiver Extra-Branch-Cutter-Transfer

Nach Orbit-Exzision und branchweisem Höhenlemma gilt
`L_full≤1+floor(H_extra/log3)` mit
`H_extra=sum_p r_p log(4sqrt(p))`. Der bekannte v126-Orbitgrad wird
nicht mehr bezahlt. Hauptaudit `12/12`, unabhängig `5/5`, `15/15`
Mutationen; Compile/Ruff grün. Offen:
`JBOUND-FREY-CHAR0-UNIFORM-EXTRA-CUTTER-MASS`. Kein JBOUND;
`15/35` unverändert. Evidenz:
`_proof-notes/MG_JBOUND_EXTRA_BRANCH_CUTTER_TRANSFER_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29l — v126-Orbit kostet in voller Frey-Länge höchstens eins

Mit `L_extra` als Leitlänge aller übrigen generischen Zweige liefert das
Zweig-Sandwich
`max(1,L_extra)≤L_full≤1+L_extra`. Damit sind Uniformität und
Unbeschränktheit von Vollring und Extra-Block äquivalent; der
konstruierten v126-Orbit beeinflusst die Länge höchstens additiv um eins.

Hauptaudit `12/12`, unabhängig `5/5`, `17/17` Mutationen; Compile/Ruff
grün. Neues Gate `JBOUND-FREY-CHAR0-EXTRA-BRANCH-CORE`. Kein JBOUND;
`15/35` unverändert. Evidenz:
`_proof-notes/MG_K2_V126_ORBIT_EXCISION_ONE_LOSS_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29k — tatsächliche v126-Frey-/Orbit-Paarlänge eins

Im tatsächlichen Bild `T_(Sigma_b)→O_Frey×O_g` liegt der globale
Trägheitsspurwert `t_b=(0,u_b)`. Für das 3-Eisenstein-Minimalpolynom
`f_b` folgt `f_b(t_b)=(3·Einheit,0)`, also `(3)⊆eta`. Da beide Punkte
dasselbe residuale Eigensystem besitzen, gilt auch `eta⊆(3)`.
Folglich ist `eta=(3)` und die Frey-/Orbit-Paarlänge für alle `b`
exakt eins.

Hauptaudit `14/14`, unabhängig `6/6`, `17/17` Mutationen; Compile/Ruff
grün. Der v126-Koeffizientenorbit ist als JBOUND-Falsifikator negativ
geschlossen. Das volle `T_Σ`-Freyideal, JBOUND und abc bleiben offen;
`15/35` unverändert. Evidenz:
`_proof-notes/MG_K2_V126_ACTUAL_FREY_ORBIT_PAIR_LENGTH_ONE_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29j — universeller Different→Frey-Transport widerlegt

Für `T=O×_k O_L` und die Frey-Projektion gilt
`ker(lambda)=0×m_L`, `Ann(ker lambda)=m_O×0`; somit ist die
Frey-Kongruenzlänge exakt eins. Gleichzeitig darf die Differentlänge
von `O_L/O` unbeschränkt wachsen, insbesondere entlang der
v126-Koeffizientenordnungen. Endliche Flachheit, Reduziertheit,
gemeinsamer Restpunkt und Differentwachstum erzwingen daher keine
wachsende Frey-Untergrenze.

Hauptaudit `16/16`, unabhängig `6/6`, `18/18` Mutationen; Compile/Ruff
grün. Neues Restgate:
`V126-JBOUND-ACTUAL-TSIGMA-COMPONENT-INTERSECTION`. Evidenz:
`_proof-notes/MG_K2_V126_JBOUND_CROSS_COMPONENT_FIBER_PRODUCT_NOGO_2026-07-29.md`.
Kein JBOUND; `15/35` unverändert.

## HEAD-UPDATE 2026-07-29i — gemeinsame ambient Hecke-Adresse, getrennte primitive Zellen

**Status:**
`SAME_UNRESTRICTED_TSIGMA_PROVED_PRIMITIVE_LOCAL_CELL_SEPARATED_CROSS_COMPONENT_FITTING_GATE_OPEN`.

Die v126-Primärevidenz bindet den rationalen Frey-Punkt und den
vorgeschriebenen Lift an dasselbe uneingeschränkte Diamond-`T_Σ`.
Charakteristik‑0-lokal sind sie dennoch verschieden: Frey ist bei `q_b`
split-Steinberg mit `N≠0` und Leiterexponent eins; der vorgeschriebene
Typ `diag(zeta,zeta^(-1))` ist zahm, hat `N=0`, keine
Trägheitsinvarianten und Leiterexponent zwei. Eine gemeinsame primitive
Lokaltyp-/`q_b`-Neuformzelle ist daher ausgeschlossen.

Der direkte v126-JBOUND-Kandidat verengt sich auf
`V126-JBOUND-CROSS-COMPONENT-FITTING-DIRECTION`: Komponentenideale im
ambient `T_Σ`, Schnitt-/Kongruenzmodul, Untergrenzenrichtung und
primitive Neuallokation. Hauptaudit `18/18`, unabhängig `8/8`, `18/18`
Mutationen; Compile/Ruff grün. Evidenz:
`_proof-notes/MG_K2_V126_JBOUND_ADDRESS_CELL_AUDIT_2026-07-29.md`.
Kein JBOUND- oder abc-Claim; `15/35` unverändert.

## HEAD-UPDATE 2026-07-29h — v126-Koeffizientenbahn ist intrinsisch tief, Frey-Paar nur Tiefe eins

**Status:**
`V126_COEFFICIENT_ORBIT_DIFFERENT_UNBOUNDED_FREY_HECKE_ADDRESS_GATE_OPEN`;
kein JBOUND-, HCT- oder abc-Schluss.

Für `u_b=zeta+zeta^(-1)−2`,
`L_b=Q_3(zeta+zeta^(-1))` und `e_b=3^(b−1)` ist
`C_b=Z_3[u_b]=O_(L_b)`. In der basiserweiterten Koeffizientenbahnordnung
`B_b=O_(L_b)[X]/(f_b(X))` mit Augmentation `X↦u_b` ist das
Kongruenzideal `(f_b'(u_b))`. Seine Länge ist der reelle zyklotomische
Differentexponent

`d_b=(3^(b−1)(2b−1)−1)/2`,

also unbeschränkt (`4,22,94,364,1336,4738,16402` für `b=2,...,8`).

Das Wachstum ist jedoch nicht die Tiefe einer einzelnen rationalen
Frey-/Begleiterkongruenz. Die rationale Frey-Kurve hat bei `q_b`
Trägheitsspur `2`, der vorgeschriebene Typ Spur `2+u_b`. Da `u_b` ein
Uniformisierer ist, beträgt diese lokale Paar-Kongruenztiefe exakt eins.
Die Summe über `e_b` Konjugierte ist nur konditional eine wachsende
Vielzweigmasse. Für einen tatsächlichen JBOUND-Falsifikator fehlen die
gemeinsame finite-flat Hecke-Adresse und Level-/Typ-/Atkin–Lehner-Zelle,
primitive Neuallokation und die Kongruenzideal-/Fittingrichtung als
Untergrenze (`V126-JBOUND-COEFFICIENT-ORBIT-BIND`).

Hauptaudit `16/16`, unabhängiger Retest `16/16`, `18/18` Mutationen;
Compile/Ruff grün. Evidenz:
`_proof-notes/MG_K2_V126_JBOUND_COEFFICIENT_ORBIT_TYPECHECK_2026-07-29.md`.
`15/35` bleibt unverändert.

## HEAD-UPDATE 2026-07-29g — v126 erzwingt PAR-2-Supportwachstum

**Status:** `V126_TO_PAR2_SUPPORT_GROWTH_TRANSFER_VERIFIED`; K2 bleibt
`NEGATIV GESCHLOSSEN`, JBOUND und Meilensteinstand bleiben offen.

Die jüngsten Supportbreiten-Audits wurden gegen die bereits vorhandene und
unabhängig bestätigte v126-Gegenfamilie supersessionssicher eingeordnet.
Für deren theorem-matched Frey–Hecke-Quellen gilt

`D_b≥3^(b−1)`.

Der Supportbreitensatz gibt für jedes monomiale Initialideal zugleich

`D_b≤1+sum_top_s(e_i,b−1)`.

Folglich ist notwendig

`sum_top_s(e_i,b−1)≥3^(b−1)−1`.

Bei einer festen Potenzschranke `e_i,b≤E` muss daher die Supportbreite
mindestens `ceil((3^(b−1)−1)/(E−1))` wachsen. Bei fester Supportbreite
`s_b≤S` muss umgekehrt ein reiner Potenzexponent mindestens
`1+ceil((3^(b−1)−1)/S)` erreichen. Kein gemeinsames uniformes Budget
`E,S` existiert auf der v126-Klasse.

Hauptaudit `16/16`, unabhängiger Retest `16/16`, `16/16` Mutationen;
Compile/Ruff grün. Nicht berechnet wurden die konkreten v126-Initialideale,
und es wird nicht entschieden, welcher Supportparameter wächst. Kein
JBOUND-, HCT- oder abc-Claim. Evidenz:
`_proof-notes/MG_K2_PAR2_V126_SUPPORT_GROWTH_TRANSFER_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29f — v120 mehrvariables Ziel und Supportbudget

**Status:** `V120_MULTIVARIABLE_TARGET_PRESENTATION_AND_SMALL_BUDGET_OBSTRUCTION_VERIFIED`;
im gebundenen v120-Einzelfall blieb PAR-2 damals offen; projektweit ist
dies durch HEAD-UPDATE 2026-07-29g supersediert. JBOUND und
Meilensteinstand bleiben offen.

Das theorem-matched v120-Paket für `2064/3` wurde mit dem neuen
Supportbreitensatz verbunden. Die 24 gebundenen guten Spurmatrizen liefern
für

`x=T_5-a_5`, `y=T_7-a_7`

die exakte Zielpräsentation

`B_2064,3 ~= F_3[x,y]/J`.

Wegen inhomogener Relationen muss zuerst assoziiert graduiert werden. Der
direkte Filtrationsquotientenabgleich ergibt

`G=gr_m(J)=(x*y+y², x²+2y², y⁴)`

und unter Gradlex mit `x>y`

`in(G)=(x*y,x²,y⁴)`.

Die Standardmonome `1,y,x,y²,y³` geben Hilbert-Schichten `1,2,1,1` und
Tiefe vier. Das Ziel besitzt damit ein echtes nichtvakuoses
zweivariables Supportbreitenzertifikat: `s=1`, reine Potenzen `(2,4)`,
scharfe Schranke vier.

Die Scope-Grenze ist strikt: Dies ist der exakte Zielquotient, nicht die
universelle Quelle. Aus der zertifizierten Quellsurjektion folgt aber
`D_tr(source)≥4`. Daher muss jedes uniforme Quellbudget
`1+s(e-1)≥4` erfüllen; insbesondere Paarcoverage `e≥4` und bei `e=2`
Supportbreite `s≥3`. Widerlegt sind nur uniforme Obergrenzen bis drei,
nicht innerhalb dieses einzelnen v120-Pakets die Existenz irgendeiner
größeren Schranke. Projektweit widerlegt v126 jede uniforme K2-Schranke.

Hauptaudit `34/34`, unabhängig `25/25`, `19/19` Scope- und
Überclaimmutationen verworfen. Kein Compute-Eingriff. Evidenz:
`_proof-notes/MG_K2_FREY_V120_MULTIVARIABLE_QUOTIENT_SUPPORT_BUDGET_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29e — K2-Quellcoverage-Audit

**Status:** `TEN_EXACT_SOURCEWISE_SUPPORT_WIDTH_CERTIFICATES_UNIFORM_GATE_OPEN`;
im gebundenen Zehnerkorpus blieb das uniforme Gate offen; projektweit ist
PAR-2 durch HEAD-UPDATE 2026-07-29g negativ geschlossen. JBOUND und
Meilensteinstand bleiben offen.

Die aktiven Vierer- und späteren Neun-Brücken-Zertifikate wurden
quellenseitig dedupliziert. Zehn Quellen besitzen exakte Spezialfasern

`A_D^tr ~= F_ell[t]/(t^L)`,

davon neun mit `L=2` und `590/5` mit `L=3`. Neun der zehn liegen in der
positiven stabilen Klasse von v94; `1056/3` ist exakt, bleibt aber wegen
gewöhnlicher Charakterverhältnisordnung zwei aus diesem Satz
ausgeschlossen.

Jede exakte Faser hat Einbettungsdimension eins und damit präzise
`G_D=gr_m(I_D)=(t^L)` sowie `M_D=in_prec(G_D)=(t^L)`. Der
Supportbreitensatz liefert für `s=1` scharf `D_tr=L`. Das ist
quellengebundene reine Potenzcoverage und keine Umkehrung aus einem
kleinen Hecke-Zielquotienten.

Die Grenze ist wesentlich: In allen zehn Fällen ist die gemischte
Supportbedingung vakuos. Kein mehrvariabler `A∞`-Koeffiziententensor und
keine nichtvakuose quadratfreie Coverage wurden berechnet. Bei `240/3`
ist die breite Quelle durch den Quotienten `F_3[[Y]]` nichtartinsch; die
engere gewöhnliche Quelle bleibt präsentations- und tiefenoffen.

Hauptaudit `21/21`, unabhängiger Retest `18/18`, `16/16` gezielte
Überclaim-/Provenienzmutationen verworfen. Kein Compute-Eingriff. Evidenz:
`_proof-notes/MG_K2_FREY_SUPPORT_WIDTH_SOURCE_COVERAGE_AUDIT_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29d — K2-Supportbreiten-Coverage

**Status:** `PASS_SUPPORT_WIDTH_COVERAGE_THEOREM_CONTROL_VERIFIED`;
der damals offene PAR-2-Entscheid ist durch HEAD-UPDATE 2026-07-29g
negativ geschlossen. JBOUND und Meilensteinstand bleiben offen.

Für die gute Frobeniusspuralgebra

`A_D^tr=k[[x_1,...,x_r]]/I_D`

mit `G_D=gr_m(I_D)` und monomialem Initialideal
`M_D=in_prec(G_D)` gilt exakt

`D_tr=1+max{|alpha|:x^alpha notin M_D}`.

Liegen alle reinen Potenzen `x_i^(e_i)` und alle quadratfreien Monome auf
`s+1` verschiedenen Variablen in `M_D`, benutzt jedes Standardmonom
höchstens `s` Variablen. Daher ist

`D_tr≤1+sum` der `s` größten Werte `e_i-1`.

Bei familienuniformem `e_i≤e` und `s` folgt
`D_tr≤1+s(e-1)` unabhängig von der Einbettungsdimension. Im Paarfall
`x_i*x_j∈M_D` ergibt sich sogar `D_tr≤e`. Damit benötigt ein positiver
hinreichender K2-Kanal keine uniforme Zahl von Spurparametern mehr.
HEAD-UPDATE 2026-07-29g zeigt jedoch mit v126, dass die beiden
Supporthypothesen nicht zugleich familienuniform gelten können.

Hauptprüfung `15/15` über 60 Modelle. Der unabhängige, algorithmisch
getrennte Retest besteht `17/17` Checks und `13/13` Mutationen über 84
Fälle und 442.778 vollständig enumerierte Monome. Das scharfe Rang-6-Modell
mit `e=5` fällt durch Paarrelationen von der reinen Potenzschranke 25 auf
5.

Nicht bewiesen sind die reine Potenz- und Supportbreiten-Coverage in den
tatsächlichen theorem-matched Frey-Spurquellen, eine uniforme
Relationsordnung, JBOUND oder `abc`. Evidenz:
`_proof-notes/MG_K2_FREY_GOOD_TRACE_SUPPORT_WIDTH_COVERAGE_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29c — `240b6/2`-Endpoint-only-Readback

**Status:** `PASS_ENDPOINT_ONLY_PRODUCTION_ROUTE_CONTROL_VERIFIED`;
P5.2 bleibt offen und nullgewichtet.

Der Endpunktsatz ist nun als eigener Produktionsmodus operationalisiert.
`--endpoint-only` berechnet aus der exakt gebundenen integralen Quelle nur

`I`, `(N:I)`, `Ann_T(I)`, `a_1` und `d`.

Er bildet weder die Potenzfolge `N^j` noch die Zwischenkolone. Die
Provenienzgrenze bleibt dennoch vollständig erhalten: exakte Stufenquelle,
Support-Readback, Trace-Zertifikat und lokale v2-Ausgabe sind weiterhin
pflichtige, hashgebundene Eingaben. Der Vollprofilpfad berechnet zusätzlich
beide Profile und verlangt ihre exakte Übereinstimmung.

Python-Compile und Ruff `2/2`, Hauptselbsttest `19/19`,
Endpoint-only gegen Vollprofil `20/20` Modelle, unabhängiger
Modulo-8-Retest `22/22` und Vertragsabhängigkeiten `15/15`. Endpoint- und
Vollprofil-Produktion enden derzeit beide mit Exitcode 1 an exakt denselben
vier fehlenden Eingaben; kein Produktions-JSON wurde erzeugt. Der
read-only Mac-Guard um 01:01:54 CEST bestätigte den geschützten PID 66141
lebend (`Rs`, 100,0 % CPU); keine Mutation.

Evidenz:
`_proof-notes/MG_HC0F_F2T_OLDNIL_240B6_AUGMENTATION_ENDPOINT_READBACK_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29b — OLDNIL-Augmentationsbewertungskette

**Status:** `PASS_AUGMENTATION_VALUATION_CHAIN_ENDPOINT_THEOREM_VERIFIED`;
P5.2 bleibt offen und nullgewichtet.

Mit `C_j=(N^j:I)` und
`lambda(C_j)=2^(a_j)Z_2` folgt aus
`C_(j+1)⊆C_j` die monotone Kette

`a_1≤a_2≤...≤a_k=d`.

Da `B_j=C_(j+1)+I`, gilt zugleich `b_j=a_(j+1)`. Das integrale
Stufengate ist daher genau `a_j=a_(j+1)`. Sämtliche Stufengates zusammen
sind äquivalent zur einen Endpunktgleichheit `a_1=d`; auf Niveau `2^n`
lautet die gemeinsame Bedingung `min(a_1,n)=min(d,n)`. Die
Obstruktionslängen teleskopieren zu `d-a_1`, identisch mit dem globalen
`Psi`-Verlust aus dem Ketten-Teleskopsatz.

Hauptselbsttest `18/18`; unabhängiger Retest `22/22` über 20 Modelle,
21 Stufen und 9.792 Ringelemente. Sieben flache nichtgespaltene Modelle
`Z_2[x]/(x(x-w)^2)` realisieren `[v_2(w),2v_2(w)]` und zeigen:
Modulo 256 kann ab `v_2(w)=8` trotz negativem Integralgate positiv sein.
15 Vertragsabhängigkeiten grün. Die produktiven Endpunktwerte fehlen
weiterhin (`NOT_RUN`); kein Compute- oder Claim-Upgrade.

Evidenz:
`_proof-notes/MG_HC0F_F2T_OLDNIL_AUGMENTATION_VALUATION_CHAIN_2026-07-29.md`.

## HEAD-UPDATE 2026-07-29a — OLDNIL-Augmentationsskalare Reduktion

**Status:** `PASS_AUGMENTATION_SCALAR_REDUCTION_THEOREM_CONTROL_VERIFIED`;
P5.2 bleibt offen und nullgewichtet.

Für jede OLDNIL-Stufe enthält
`B_j=(N^(j+1):I)+I` den Kern `I=ker(lambda)`. Daher induziert die
Augmentation exakt

`T/B_j ≅ Z_2/lambda(B_j)`.

Mit `a_j=v_2(lambda(A_j))` und `b_j=v_2(lambda(B_j))` lauten die drei
bislang gitterwertigen Gates nun skalar: generisch
`b_j<∞ oder a_j=∞`, modulo `2^n` `a_j≥min(b_j,n)` und integral
`a_j≥b_j`. Bei endlichem `b_j` ist der rechte Quotient zyklisch,
`h_j=b_j`, und die OLDNIL-Obstruktion besitzt Länge
`max(0,b_j-a_j)`; auf dem negativen Support-Ast erkennt dieselbe Formel
den positiven freien Rang.

Hauptselbsttest `15/15`; unabhängiger Retest `19/19` über 13 Modelle,
14 Stufen und 6.208 Ringelemente; 14 Vertragsabhängigkeiten grün.
Vier `240b6/2`-Runtime-Eingaben und somit die konkreten Werte `a_j,b_j`
fehlen weiterhin (`NOT_RUN`). Kein Compute-Start, kein Claim-Upgrade.

Evidenz:
`_proof-notes/MG_HC0F_F2T_OLDNIL_AUGMENTATION_SCALAR_REDUCTION_2026-07-29.md`.

## Gesamtbild

Die Grundlagen- und Zertifikatsphasen 0 bis 2 sind mit `12/12` Aufgaben
geschlossen. Phase 3 steht bei `3/10`: Der produktionsfähige residuale
PNEW-Weg ist technisch vorbereitet, sein Compact-Hauptlauf hat den ersten Anker
`PD2-08-Q5` samt Randkern und vier Holdouts abgeschlossen und den zweiten Anker
`PD2-39-Q5` ebenfalls durch die volle p-neu-Kette geführt, aber nach wie vor
kein Abschlussartefakt und kein mathematisches Outcome erzeugt (Stand des
jüngsten synchronisierten Checkpoints: 2026-07-23 14:47). Phasen 4 bis 8 bleiben bei `0/13`, weil die
familienuniforme JBOUND-Entscheidung, der HCT-/Hecke-Transport, die globalen
AT-Endgates und der abschließende Satz logisch auf dem Phase-3-Outcome aufbauen.

Der parallel bearbeitete AFB-Frey-L3-Weg hat die globale Restlücke inzwischen
sehr viel präziser lokalisiert. Er hat jedoch keinen weiteren der 35
Meilensteine geschlossen: Seine Ergebnisse sind theorem-level Reduktionen,
explizite Anker und belastbare No-gos innerhalb von Phase 4, noch keine
familienuniforme Schranke.

## HC0F-F2-T / B9 — OLDNIL-Deflation: Monotonie, exaktes Erhaltungskriterium und Konormalterm

**Status:**
`PASS_OLDNIL_DEFLATION_MONOTONE_CRITERION_EXACT_AND_CONORMAL_IDENTIFIED_BUT_FAMILY_UNIFORMITY_STILL_OPEN`
— Teilgate in **Phase 5** (Blocker B9 = Meilenstein P5.2); kein
Meilensteinabschluss, **nullgewichtet**, `15/35` unverändert. Liegt außerhalb
aller drei aktiven GPT-Locks (andere Anker als die v119-Stufen 528/3, 560/3,
8592/3; keine AFB-Frey-L3-/V126-Größen; kein Queue- oder Prozesskontakt).
**Kernergebnis:** Die beiden am 2026-07-13 formulierten OLDNIL-Pflichten sind
so weit abgearbeitet, wie es ohne arithmetische Frey-Eingabe möglich ist.
(1) **Monotonie, hypothesenfrei:** `Ann_{T'}(I')=(N :_T I)/N`, also
`eta(T) ⊆ eta(T')`; Deflation kann `Psi` nur verkleinern, nie vergrößern — die
Erhaltungspflicht ist damit einseitig. (2) **Exaktes Kriterium:** `Psi` ist
genau dann erhalten, wenn `(N :_T I) ⊆ Ann_T(I)+I`; der Summand `I` ist
unverzichtbar (am Anker `48/2` ist `(N:I) ⊆ Ann_T(I)` falsch, die Erhaltung
aber wahr). (3) **Hypothesenfreie Defektformel:**
`delta_ring(T)−delta_ring(T') = length(N/(N ∩ I²)) − length(eta(T')/eta(T))`.
Die bedingte Fassung vom 2026-07-13 ist der Spezialfall gleicher `eta`; die
Erhaltungspflicht ist damit **keine Vorbedingung mehr**, sondern ein zweiter
explizit berechenbarer Term. (4) **Konormalterm identifiziert:** ist `N²=0` und
spaltet `T ≅ T' ⋉ N`, so ist `N ∩ I² = I'N`, also der Konormalterm gleich
`length_O(N ⊗_{T'} O)` — die Faser der Altmultiplizität am Augmentationspunkt.
(5) **Erhaltungssatz für die Ankerklasse:** flach + quadratnull + gespalten +
reduzierter Quotient erzwingt `Psi`-Erhaltung; das **erklärt** die bei `48/2`
bisher nur beobachtete Erhaltung, statt sie zu konstatieren.
**Negativer Teil:** (6) Flachheit ist **notwendig** — die Familie
`T=(O ×_{O/ϖⁿ} O) ⋉ O/ϖˢ` ist quadratnull und gespalten, verliert aber `s−n`
an `Psi`; Quadratnullheit allein trägt die Erhaltung also nicht. (7) Der
Konormalterm ist **nicht absolut beschränkt**: in der rigiden flachen Familie
`T_w=O[A,D]/(A², AD+wA, D²+wD)` mit `N=(A)` — die `48/2` als `w=2, p=2`
enthält — ist er exakt `v(w) = length Psi(T_w)`. Eine uniforme
OLDNIL-Aussage kann daher keine absolute Konstante haben und muss die Faser
arithmetisch an Frey-Daten binden.
**Prüfung:** Hauptengine exakte Ganzzahlgitteralgebra über `Z`, 15
Testalgebren (vier Projektanker, sechs Familienglieder, eine Kontrolldeflation
nach nicht-nilpotentem Ideal, drei Torsionsgegenbeispiele), `302/302`
Sachchecks, `13/13` Fehlmutationen verworfen; Zweitengine mit demselben
eingefrorenen Eingabevertrag, aber Brute-Force-Box statt Kernprojektion und
Gram-Determinanten statt Koordinatendeterminante, `70/70` Vergleichswerte
identisch, `0` Abweichungen. Die Ankerzahlen der Notiz vom 2026-07-13 (`48/2`
roh `Phi=2, Psi=1, delta=1`, nach Deflation `delta=0`; `240/3`, `1056/3`,
`590/5` je `Phi=Psi=1, delta=0`) werden exakt reproduziert. Kein Feldlauf, kein
`bnfinit`, kein Queue-Eingriff, kein Remote-Kontakt, keine Registry-Version.
**Pfad:** `_proof-notes/MG_HC0F_F2T_OLDNIL_DEFLATION_PRESERVATION_CONORMAL_2026-07-26.md`
(Freeze `64a6eba9997e812491e08d81e4b079ffebc4df1fdaae602505495362b893811b`).
**Offen:** B9/P5.2 bleibt familienuniform **offen**. Satz 5 braucht drei für
die allgemeine Frey-Familie unbelegte Hypothesen: `N²=0` (der registrierte
Stresszeuge `240b6/2` hat Loewy-Länge `6`, sein Altteil ist nicht
quadratnull), Spaltung der Erweiterung und Reduziertheit von `T'`. Nächster
compute-freier Schritt am selben Gate: die Kettenversion von Satz 4 für
`N^k=0` über die Filtration, mit `240b6/2` als vorhandenem Testfall.
**Unverändert:** Registry, DAG, Evidenzgewicht, alle Compute-Lanes, alle
AFB-Frey-L3-Kappen, `c_2`, V182/V184, L3, JBOUND, `AT-3/4/5`, abc und der
Publikationsstatus **TOTALSPERRE**.


## HC0F-F2-T / B9 — flache nichtgespaltene OLDNIL-Gegenfamilie

**Status:** `PARTIAL_NEGATIVE_THEOREM_VERIFIED`; Phase 5/P5.2,
nullgewichtet, `15/35` unverändert. Für `0!=w` im maximalen Ideal eines DVR
liefert `T_w=O[x]/(x(x-w)^2)` mit `N=(x(x-w))` eine endliche freie
Rang-3-Algebra, einen freien quadratnullen generischen Nilradikal und den
freien reduzierten Rang-2-Quotienten `T'_w=O[x]/(x(x-w))`. Trotzdem existiert
kein integraler Algebraschnitt: Jeder Lift `y=x+cq` erfüllt
`y(y-w)=(1+cw)q!=0`. Exakt `eta(T_w)=(w^2)`, `eta(T'_w)=(w)`, also verliert
`Psi` die unbeschränkte Länge `v_p(w)`. `Phi` verliert dieselbe Länge; der
Konormalterm und das Eta-Wachstum kompensieren sich, sodass `delta_ring` auf
beiden Seiten null bleibt. Damit ist die Split-Hypothese des positiven flachen
Erhaltungssatzes wesentlich; Flachheit und reduzierter Quotient allein genügen
nicht. Verifikation: zehn eingefrorene Fälle, `220/220` Sachchecks, `10/10`
Mutationen; finaler unabhängiger Read-only-Retest `PASS`. Dies ist eine abstrakte Ringgegenfamilie, keine theorem-matched
Hecke-/Frey-Familie und kein P5.2-/abc-Abschluss. Ausführlich:
`_proof-notes/MG_HC0F_F2T_OLDNIL_FLAT_NONSPLIT_COUNTERFAMILY_2026-07-28.md`.

## HC0F-F2-T / B9 — `240b6/2`-Socle- und Gorenstein-Obstruktion

**Status:** `PARTIAL_NEGATIVE_THEOREM_VERIFIED`; Phase 5/P5.2,
nullgewichtet, `15/35` unverändert. Die von den vier gespeicherten
Differenzoperatoren erzeugte exakte kuspidale mod‑2-Spezialfaser ist eine
22-dimensionale lokale Algebra mit Maximalidealpotenzen
`21,17,11,4,1,0` und Hilbert-Schichten `1,4,6,7,3,1`. Ihr Socle
`Ann_A(m)` hat Dimension sieben; die Algebra ist daher Cohen–Macaulay-Typ 7,
nicht Gorenstein und keine Complete Intersection. Da bei jedem endlichen
flachen lokalen `Z_2`-Lift die 2 ein reguläres Element ist, kann kein
Gorenstein- oder Complete-Intersection-Lift exakt diese Spezialfaser besitzen.
Verifikation: `24/24` Sachchecks, `12/12` Mutationen; unabhängige direkte
Matrixrekonstruktion samt Transpositionskontrolle `PASS`. Damit ist
Gorenstein-/CI-Dualität als positiver OLDNIL-Weg am Stresszeugen
ausgeschlossen, nicht aber die eigentliche integrale Kolonidealfrage. Kein
integraler Hecke-Ring, kein generischer Nilradikal, kein `eta/Psi`, kein
P5.2-/abc-Abschluss. Ausführlich:
`_proof-notes/MG_HC0F_F2T_240B6_MOD2_SOCLE_GORENSTEIN_OBSTRUCTION_2026-07-28.md`.

## HC0F-F2-T / B9 — `240b6/2`: exakte Polynompräsentation

**Status:** `PARTIAL_THEOREM_VERIFIED`; Phase 5/P5.2, nullgewichtet,
`15/35` unverändert. Mit
`a=U_2-a_2`, `b=U_3-a_3`, `c=U_5-a_5`, `d=T_7-a_7` ist die exakt gebundene
kuspidale mod‑2-Matrixalgebra isomorph zu `F_2[a,b,c,d]/J`. Für graded lex
`a>b>c>d` besitzt `J` eine reduzierte Gröbnerbasis aus 17 Relationen und eine
Staircase aus 22 Standardmonomen. Alle `136/136` S-Paare reduzieren auf null;
alle `484/484` Quotientenprodukte stimmen mit den ursprünglichen
`35×35`-Matrixprodukten überein. `m=(a,b,c,d)` wird unabhängig mit
`dim m=21`, `dim m²=17` rekonstruiert; die Nilpotenzexponenten sind
`4,6,4,3`. Verifikation `28/28`, Mutationen `14/14`, unabhängiges
Gröbner-/Isomorphiereview `PASS`. Die 17 Elemente sind eine reduzierte
Gröbnerbasis, kein behaupteter minimaler lokaler Relationensatz. Damit ist
erstmals ein symbolischer Kandidatenideal-/Kolon-Screen möglich; ein
integraler Hecke-Ring, der generische Nilradikal, OLDNIL, `eta/Psi`, P5.2 und
abc bleiben offen. Ausführlich:
`_proof-notes/MG_HC0F_F2T_240B6_MOD2_EXACT_POLYNOMIAL_PRESENTATION_2026-07-28.md`.

## HC0F-F2-T / B9 — `240b6/2`: vollständiges Spezialfaser-Kolonprofil

**Status:** `PARTIAL_THEOREM_VERIFIED`; Phase 5/P5.2, nullgewichtet,
`15/35` unverändert. Im exakt präsentierten Quotienten wurden für
`K_(r,s)=(m^r:m^s)`, `0≤r,s≤6`, alle 49 Kolonräume berechnet. Die
Maximalidealpotenzen haben Dimensionen `22,21,17,11,4,1,0`; für
`C_j=(m^j:m)` gilt `dim C_j=22,21,18,11,8,7`. Das rein formale
`F_2`-Analogon der Stufeninklusionen besitzt Profil
`false,true,true,true,true` und Obstruktionsdimensionen `1,0,0,0,0`: nur
die erste Stufe scheitert, exakt an der Einheitsklasse. Sämtliche
Annihilatordimensionen und Zusatzklassen sind explizit gebunden.
Verifikation `27/27` boolesche Sachchecks, `15/15` Mutationen; unabhängige
Normalform-/Dualraum-Rekonstruktion und mathematisches Claim-Review `PASS`.
Dies ist eine vollständige Baseline der gebundenen Spezialfaser, kein Satz
über Kommutation von Kolonbildung und Reduktion, integralen Nilradikal,
`eta/Psi`, P5.2 oder abc. Ausführlich:
`_proof-notes/MG_HC0F_F2T_240B6_MOD2_COMPLETE_COLON_PROFILE_2026-07-28.md`.

## HC0F-F2-T / B9 — exakte Colon-Basiswechselobstruktion

**Status:** `OLDNIL_COLON_BASECHANGE_OBSTRUCTION_SEQUENCE_VERIFIED`;
Phase 5/P5.2, nullgewichtet, `15/35` unverändert. Sei `O` ein DVR mit
Uniformisierer `pi`, `T` eine endliche `O`-Algebra, `I,J` Ideale,
`C=(J:I)` und `D=(J+pi*T:I)`. Dann ist
`(Jbar:Ibar)=D/pi*T`, und die natürliche Reduktionsabbildung sitzt in der
exakten Folge
`0 -> (C∩pi*T)/pi*C -> C/pi*C -> (Jbar:Ibar)
-> D/(C+pi*T) -> 0`.
Kolonbildung kommutiert daher genau dann mit Reduktion, wenn sowohl der
Sättigungskern `S_pi(C)` als auch das Überschusskolon `E_pi(J,I)`
verschwinden. Bei flachem `T` gilt außerdem
`dim_k(Jbar:Ibar)=rank_O(C)-dim_k S+dim_k E`.

Flachheit allein erzwingt `E=0` nicht: In der freien Rang-3-Familie
`T_w=O[x,y]/(x²-wx,xy-wy,y²)` für `w=2,4,8` ist der integrale Kolon
`O(x-w)`, der Spezialfaserkolon aber `span{x,y}`; die Klasse `y` liftet
nicht, also `S=0,E=1`. Das unabhängige Modell
`O[x]/(x²)`, `I=(x)`, `J=2I` realisiert dagegen `S=1,E=0`.
Zwei stabile Kontrollen vervollständigen die sechs Modelle. Sämtliche
Sachchecks und `13/13` adversarialen Mutationen sind grün; ein unabhängiger
Retest über die ältere Gitterengine und vollständige F₂-Enumeration sowie
ein Determinismuslauf sind `PASS`.

Für `240b6/2` folgen daraus fünf getrennte Integralgates: Reduktion von `I`,
Identifikation jeder Reduktion von `N^j`, Nullheit von `S_2((N^j:I))`,
Nullheit von `E_2(N^j,I)` und die direkte integrale Stufeninklusion. Selbst
die ersten vier beweisen die fünfte ohne einen zusätzlichen
Sättigungs-/Nakayama-Lift nicht. Kein integraler Hecke-Ring, Nilradikal,
`eta/Psi`, P5.2 oder abc folgt. Ausführlich:
`_proof-notes/MG_HC0F_F2T_OLDNIL_COLON_BASECHANGE_OBSTRUCTION_2026-07-28.md`.

## V207 — Transport des Inhaltsfilters auf die Zwei-H-Paarung

**Status:** `PASS_TWO_H_PAIR_CONTENT_TRANSPORT_EXACT_AMBIENT_BUT_LAYERWISE_STILL_LEGENDRE_BLOCKED`
— Teilgate (exakt für den Umgebungsstreifen, schichtweise weiter blockiert);
kein Meilensteinabschluss, keine Schranke für `H_{gcd=1}(S)`.
**Kernergebnis:** Die von V206 benannte Transportfrage ist für den
Umgebungsstreifen exakt beantwortet — und die Arbeitsgrundlage der
V206-Vorarbeit war unvollständig. Ein Zwei-H-Paar besteht aus `H=(A,B)` und
`(A-1,B-c)` mit `T-Delta`. **Unvereinbarkeitslemma:** mit `g_1=gcd(|A|,|B|)`
und `g_2=gcd(|A-1|,|B-c|)` ist `gcd(g_1,g_2)=1`, weil jeder gemeinsame Teiler
`A` und `A-1` teilt; für `k>1` können also **nie beide** Vertreter den
Inhaltsteiler `k` tragen. Die Inhaltsbedingung trifft zwei **verschiedene**
Restklassen: Repräsentant `B=0, T=0 (mod k)`, Partner `B=c, T=Delta (mod k)`.
Das Skalierungslemma der V206-Vorarbeit erfasst nur die erste — die zweite
fehlte und trägt exakt gleich viel. **Involutionssatz:** wegen `Delta=d+R`
bildet die Elterninvolution `(A,B,T,J)->(1-A,c-B,Delta-T,-J)` beide Intervalle
exakt auf sich ab und überführt Repräsentanten- in Partnerinhalt; beide Klassen
sind daher **termweise** gleichmächtig, `s_part=s_repr` ist ein Satz, kein
Zufall. **Exakte Zahlen:** primitive H-Masse des Zwei-H-Streifens
`472164639353758804943 + 472164639353758804943 = 944329278707517609886` von
`1553359443910667009460` H; der erste Summand ist bytegenau der gespeicherte
V205-Wert (Anker), der zweite ist neu. Primitiver Anteil
`8002790497521335677/13164063083988703470`, exakt derselbe Bruch wie in V205 —
die Paarung verschiebt den Anteil nicht, genau die Aussage der Involution.
**Achsenfalle ausdrücklich benannt:** `B=0` bzw. `B=c` tragen keine primitiven
Punkte und müssen abgezogen werden; sonst liefe die Möbiussumme bis
`k ~ R ~ 9,58e13` statt bis `k <= B_max = 10801376`.
**Negativer Teil:** Der Transport in eine lokale Schicht bleibt aus demselben
Grund wie in V205 blockiert — die Legendre-Bedingung zerlegt die Produktform in
`16952647559677001172` Kongruenz-Teilboxen. Die zwei Restklassen ändern daran
nichts, sie verdoppeln nur die Klassenzahl.
**Prüfung:** Builder `28/28`, `10/10` Mutationen verworfen; zweite Engine
Node/V8 BigInt mit Restklassenzähler über „erstes Element >= lo", SPF-Möbiussieb,
vorzeichengetrennter Summation und einem **strukturellen Querweg** (Partnerklasse
ein zweites Mal über die Involution auf den Bildintervallen) `8/8`;
Kreuzvergleich `0` Abweichungen; Brute-Force gegen direkte `gcd`-Aufzählung auf
drei reduzierten Rechtecken in beiden Engines; `3` Schein-Mutanten aus **einem**
bewiesenen Grund (der Involution) ausgewiesen und durch echte Ersatzmutationen
an nicht-symmetrischen Stellen ersetzt. Kein Feldlauf, kein `bnfinit`, kein
Queue-Eingriff, kein Remote-Kontakt.
**Pfad:** `_proof-notes/AFB_FREY_L3_V207_TWO_H_PAIR_CONTENT_TRANSPORT_2026-07-25.md`
(Freeze `2139a50ee945cb11152f37ab0b9d7176c85ce1bf0571b83624e26b4122519510`).
**Offen:** schichtweise Auswertung der beiden Restklassen unter der
Legendre-Bedingung — die V205-Barriere, jetzt mit exakt bekannter Zielgröße und
verdoppelter Klassenzahl. Ob daraus ein Stellensprung wird, ist **nicht**
entschieden; nach V204 lässt selbst ein auf null gedrückter Odd-Zwei-H-Slot die
Kappe bei `1528964821442078254796` und damit 22-stellig.
**Unverändert:** alle Schicht- und Globalkappen (globale D-Kappe weiter
`1758580171460228085508`), `c_2`, V182/V184, L3, JBOUND, abc und
`15/35 = 42,9 %`.

## V206 — Trivialitätsschwellen der Charakterkappe unter k-Skalierung

**Status:** `PASS_SCALED_CHARACTER_CAP_TRIVIALITY_THRESHOLDS_AND_Z_SIDE_MOEBIUS_NOGO`
— Teilgate (positiv für die Skalierungsfrage, negativ für die z-seitige
Möbius-Route); kein Meilensteinabschluss, keine Schranke für `H_{gcd=1}`.
**Kernergebnis (Punkt c der Vorarbeit, entschärft):** Die Kappenformel ist
unter k-Skalierung **unverändert** — für `gcd(k,K)=1` ist `z=k z'`, also
`chi_q(cz)=chi_q(k)chi_q(cz')`, was nur `lambda_q` dreht; `cop_C` und `E_C`
hängen nicht von `lambda` ab, nur `Z` geht exakt in `Z_k=floor(Z/k)` über.
Die erste triviale Skalierung `k*(S)` (kleinstes `k` mit `E_C>=cop_C`) liegt in
den beiden massetragenden Schichten weit jenseits des zulässigen Bereichs
`k<=B_max=10801376`: `k*(leer)=384182756` (Faktor `35,6`),
`k*({3})=3361346142` (Faktor `311`); zusätzlich überleben `{13}`
(`14041163`) und `{3,13}` (`115422657`). **4 von 32 Schichten überleben den
gesamten k-Bereich**, und nach V204 tragen `leer` und `{3}` zusammen über 99 %
der Kappenmasse. Der als wahrscheinlichster Bruchpunkt vermutete Punkt (3) der
Vorarbeit ist damit **widerlegt**, wo er zählen würde; die 28 brechenden
Schichten (`{269}` ab `107087`, `{547}` ab `32652`, alle Schichten mit
`4569259` oder `67613459` schon ab `k=1`) tragen zusammen unter einem Prozent.
**Entscheidung (a) erledigt:** Die Elternentwicklung ist bereits zweiseitig —
`|2^|C| N_S - cop_C(Z)| <= E_C(Z)` — und wurde nur einseitig gelesen. Kein
Bonferroni nötig. **Punkt (b) erledigt sich:** wegen `k|B`, `B!=0` ist
`k<=10801376`, die Summe also exakt endlich ohne Abschneidefehler.
**Negativer Teil (der eigentliche Bruch, neu):** Setzt man die Schicht-z-Zählung
in die Inhalts-Möbiussumme ein, kollabiert der alternierende Hauptterm auf
`O(1)` — exakt per Brute Force über 25 Paare `(C,Z)` in `{0,2}` belegt —,
während die akkumulierte Fehlermasse
`sum_k E_C(Z_k) <= Q*E_C(Z) = 36459854178169934848` beträgt (`Q=6566464`
quadratfreie `k`), also `1,88 %` von `cop_C(Z)` in der Schicht `leer` und
`0,44 %` in `{3}`. Der Fehler übersteigt den Hauptterm um neunzehn
Größenordnungen. Grund: `cop_C` zählt `z` und skaliert wie `1/k`, die primitive
H-Masse ist eine Punktzahl auf dem skalierten Rechteck und skaliert wie `1/k^2`;
die Möbiusgewichtung filtert auf der z-Seite nur `z=±1` heraus. **Der Inhalt der
H-Punkte ist nicht der Inhalt von `z`** — die Möbius-Route muss auf der
Rechteck-/H-Seite laufen.
**Prüfung:** Bytegenaue Reproduktion aller 32 Elternschichten
(`coprime`/`error`/`character`) allein aus `K` und `J_max`; Builder `79/79`;
zweite Engine Node/V8 BigInt mit Bitmasken-Teilmengen, Newton-`ceil_sqrt`,
vorzeichengetrennter `cop`-Akkumulation und SPF-Möbiussieb `109/109`;
Kreuzvergleich beider Engines `0` Abweichungen über 10 Felder × 32 Schichten;
`12/12` Mutationen verworfen; `2` Schein-Mutanten ausgewiesen und durch echte
Ersatzmutationen ersetzt (V195-/V204-Präzedenz). Kein Feldlauf, kein `bnfinit`,
kein Queue-Eingriff, kein Remote-Kontakt.
**Pfad:** `_proof-notes/AFB_FREY_L3_V206_SCALED_CHARACTER_CAP_TRIVIALITY_2026-07-25.md`
(Freeze `826c0a759395bbea46868ffe66db0aa5fd275dcdd8e790a930705496c6dc25d9`).
**Neu freigelegter Engpass (V207):** Transport der Multiplizität `U(S)` auf das
k-skalierte Rechteck — wie viele H-Punkte liegen über einem gegebenen `J'`,
wenn beide Koordinaten durch `k` teilbar sind. `U(S)` ist nicht multiplikativ
in `k`; die Aussage ist nicht bewiesen und war in der Vorarbeit nicht als
eigener Punkt geführt. Enger und konkreter als die drei vorherigen Punkte.
**Unverändert:** alle Schicht- und Globalkappen (globale D-Kappe weiter
`1758580171460228085508`), `c_2`, V182/V184, L3, JBOUND, abc und
`15/35 = 42,9 %`.

## V206 — Vorarbeit (historisch, durch das Gate oben abgelöst)

**Status:** `OFFEN` — kein Gate, keine Schranke behauptet, keine Kappe
geändert. Am 2026-07-25 aus Fristgründen bewusst nicht geschlossen.
**Ziel:** Obere Schranke für die primitive Masse `H_{gcd=1}(S)` innerhalb einer
Schicht aus der zentrierten Legendre-Charakterentwicklung. Wirksam, weil der
geerbte Gewichtsvertrag `U_g<=R_S*(1+[g=1])` auf
`D(S)<=R_S*(H_total+H_{gcd=1})` führt und `H_{gcd=1}` bisher nur durch die
Paritätsschranke `N_J+N_twoH_odd` gekappt ist — jede echte Verkleinerung
schlägt linear auf `D` durch.
**Belegter Baustein:** Skalierungslemma brute-force geprüft (13.722 Punkte,
PASS): Die Teilmenge mit `k|content` ist genau das Bild des skalierten
Rechtecks bei unverändertem `Delta,c,L`, mit `J=k*J'`, `A=k*A'` und
`gcd=k*gcd'`. Damit ist die Möbius-Zerlegung
`H_{gcd=1}=sum_k mu(k) H_{k|content}` strukturell zulässig und jedes Glied
wieder eine Schichtzählung auf einem skalierten Rechteck.
**Offen:** (1) Einseitigkeit — für eine Oberschranke braucht es
Unterschranken auf den `mu=-1`-Gliedern oder eine Bonferroni-Abschneidung
gerader Ordnung; (2) Abschneidepunkt der Summe; (3) ob die vorhandenen
Gauss-/Fourier-Kappen auf den geschrumpften Intervallen noch nichttrivial
sind. Punkt (3) ist der wahrscheinlichste Bruchpunkt.
**Pfad:**
`_proof-notes/AFB_FREY_L3_V206_PRIMITIVE_MASS_CHARACTER_BOUND_VORARBEIT_2026-07-25.md`.

## V205 — Inhalts-Census des rohen Boxstreifens

**Status:** `PASS_BOX_STRIP_CONTENT_CENSUS` — Teilgate (exakt für den
Umgebungsstreifen, negativ für den Transport in die Schichten); kein
Meilensteinabschluss.
**Kernergebnis:** Mit `Delta=cL+1` ist `(B,T) -> (J=Delta B-cT, A=T-LB)` eine
Bijektion des Elternrechtecks `B in [-6379128,10801376]`, `T in [d,R]` auf die
Zwei-H-`J`. Die Zwei-H-Anzahl ist daher das geschlossene Produkt
`17180505*45207036810346 = 776679721955333504730` und trifft den gespeicherten
Anker `full_M1_check`, den `pure_box` der Schicht `empty` sowie beide
`CountA`-Anker exakt. Da `content=gcd(|A|,|B|)=gcd(|T|,|B|)` und `B`, `T`
unabhängig laufen, gilt `g|content <=> g|B und g|T`; Möbius liefert die
Inhaltsverteilung geschlossen: exakt `472164639353758804943` primitive gegen
`304515037394537889441` nicht primitive Punkte, Achsen `45207036810346`
(`B=0`) und `1364773` (`A=0`). Kontrollbeobachtung ohne Dichteclaim:
primitiver Anteil `0,60792708500880981827…` gegen `6/pi^2`.
**Negativer Teil:** Der Transport in eine lokale Schicht scheitert an der
Legendre-Bedingung, die eine Vereinigung von `(p-1)/2` Restklassen ist; die
Produktform müsste auf `16952647559677001172` Teilboxen einzeln ausgewertet
werden. Der exakte aggregierte Inhaltscensus je Schicht ist damit geschlossen;
es bleibt die Charaktersummen-Route mit Schranken statt exakten Zahlen. Das
beziffert erstmals die bislang qualitative Hürde des Vierprim-CountBox-No-go
für den Inhaltscensus.
**Prüfung:** Builder `19/19`, zweite Engine Node/V8 mit anderem Möbius-Sieb und
vorzeichengetrenntem Zusammenbau `23/23`, zweite Herleitung ohne
Floor-Division identisch, `18.496` Brute-Force-Fälle gegen direkte
`gcd`-Aufzählung, Injektivität und Inhaltsidentität, `22/22` Mutationen
verworfen. Kein Feldlauf, kein `bnfinit`, kein Queue-Eingriff.
**Pfad:** `_proof-notes/AFB_FREY_L3_V205_BOX_STRIP_CONTENT_CENSUS_2026-07-25.md`
(Freeze `c14d34faa80c55db6c48d3245ee6f1e8b1d7ff64c6d748abf4f8c37c63cbe329`).
**Unverändert:** alle Schicht- und Globalkappen (globale D-Kappe weiter
`1758580171460228085508`), `c_2`, V182/V184, L3, JBOUND, abc und
`15/35 = 42,9 %`.

## V204 — Familienboden der termweisen Raw-Kappen

**Status:** `PASS_TERMWISE_RAW_BOUND_FAMILY_FLOOR` (No-go-Gate, kein
Meilensteinabschluss).
**Kernergebnis:** Jedes `I_t(K)=min(CB_odd,K*B_hyb_t+CA_odd-CB_odd)` ist
konkav und monoton in `K`, also auch `E`, `chi`, `cap` und `D`. Damit ist
`K=0` das Infimum der gesamten nichtnegativen termweisen Raw-/Fourier-
kappenfamilie: `1758557322018868044276` gegenüber aktuell
`1758580171460228085508`. Das **gesamte** Restpotenzial der Familie beträgt
höchstens `22849441360041232` (`0,001299311895520140 %`) und wird nie
erreicht, weil eine zulässige L¹-Schranke strikt positiv ist; die
Konkavitäts-Sehne gibt bei `K=21` nur noch `1038609811299904`. Fünf
Schichten `empty,{3},{13},{269},{547}` sind für den Charakterweg vollständig
erschöpft, darunter die beiden größten mit über 99 % der Kappe. Selbst ein
durch **irgendein** Verfahren auf null gedrückter Odd-Zwei-H-Slot lässt
route-unabhängig `1528964821442078254796` stehen, also weiterhin 22-stellig.
Der Engpass ist damit belegt die rohe Masse `2N_J+N_twoH`, nicht die
Charakterschätzung.
**Prüfung:** vier unabhängige Ableitungen (CPython `97/97`, zweite Engine
Node/V8-BigInt `104/104`, Vertragsprüfer über Differenzbuchhaltung `100/100`,
agentenunabhängige Nachrechnung nur aus den Elterndateien), `183/183`
adversariale Mutationen verworfen, `17` Schein-Mutanten ausgewiesen und
ersetzt. `P_odd` und `2^|C_S|` charakterfrei über die gespeicherte
Elternschwelle `Emax` gepinnt. Skripte wurden ausgeführt; kein Feldlauf,
kein `bnfinit`, kein Queue-Eingriff, kein Remote-Kontakt.
**Pfad:**
`_proof-notes/AFB_FREY_L3_V204_TERMWISE_RAW_BOUND_FAMILY_FLOOR_2026-07-25.md`
(Freeze `89b5a32e9eab8acdf8ebf959ee5a546c2ece18a263b6ee38ccca7a265f253a75`).
**Unverändert:** `c_2`, V182/V184, Ankerwasserlinie, L3, JBOUND, abc und
`15/35 = 42,9 %`.

## Post-V203 — direkte Odd-Hybrid-Kappe mit Fourier-L¹-Konstante 22

Die absolut konvergente Fourierreihe von `|sin x|` koppelt die
gewichtete Sinussumme an

~~~text
C_h(x)=sum_{a<=h} cos(a*x)/a.
~~~

Ein uniformes Cosinuslemma liefert für das vorliegende große `h`
`C_h(x)>-1` für jedes reelle `x`. Der Beweis trennt einen
Abel-/Dirichlet-Tailfall von einem Kleinwinkelfall und verwendet nur
rationale Kanten für `log 2`, `e` und `pi`. Daraus folgen

~~~text
S < (2/pi)*(H_h+1) < 167740/7750,
||g_hat||_1 < 167740/7750 + 309/1000 < 22.
~~~

Somit gilt sicher `H_pair,22=22*B_hyb`. Sieben Schichten sinken
gegenüber der 24er-Stufe um zusammen `2024824629821016` D. Die 14
analytischen Schichten tragen `1758580171459276533104`; mit den vier
exakten Tails folgt

~~~text
D <= 1758580171460228085508.
~~~

Zwei unabhängige BigInt-Neuaufbauten reproduzierten alle `853`
Innenterme und die 14 Elternwerte exakt; `509/853` Terme sinken strikt.
Das adversariale Theoremreview ist grün. Zugleich beweist die Auswertung
bei der hypothetischen termweisen Raw-Kappe null einen neuen No-go:
Innerhalb der unveränderten `raw − removed`-Dreieckszerlegung und
absoluten IE-Summation kann keine nichtnegative termweise Raw- oder
Fourierkappe die vier Schichten `empty`, `{3}`, `{13}` und
`{269}` verbessern. Offen bleiben phasensensitive IE-Kompensation,
eine gekoppelte Raw/Removed-Abschätzung oder die direkte Boxsumme.
Global weiter 22-stellig/NOGO, kein V204 und keine Änderung von `c_2`
oder `15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_D_S0_DIRECT_PAIRED_ODD_HYBRID_L1_22_CHARACTER_CAP_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_d_s0_direct_paired_odd_hybrid_l1_22_character_cap_preflight_2026-07-22.json`.

## Post-V203 — direkte Odd-Hybrid-Kappe mit Fourier-L¹-Konstante 24

Die direkte Odd-Hybrid-Kappe lässt sich ohne Frequenzvollscan weiter
schärfen. Für `N=Delta`, `r=45207036810346` und `h=(N-1)/2` gilt

~~~text
||g_hat||_1 <= r/N + S,
S^2 <= H_h*(H_h-C_h)/2,
C_h = sum_{a<=h} cos(2*pi*r*a/N)/a.
~~~

Rationale Harmonik-, Logarithmus- und Abel-/Dirichlet-Tailzertifikate
liefern `H_h<32.548`, `C_h>-0.695`, daher `S<23.5` und zusammen mit
`r/N<0.309` strikt `||g_hat||_1<23.809<24`. Somit darf im bestehenden
direkten Vertrag sicher

~~~text
H_pair,24=24*B_hyb(m_T,(2*ceil(Y/2)) mod Q)
~~~

verwendet werden. Sieben Schichten sinken gegenüber der Paritätsstufe;
erstmals darunter eine der fünf dominanten Schichten, `S={3,13}`. Die
14 analytischen Schichten tragen `1758582196283906354120`; mit den vier
exakten Tails folgt

~~~text
D <= 1758582196284857906524.
~~~

Der Gesamtgewinn gegen die ursprüngliche 18-Schichten-Kappe beträgt
`5258951363221860`. Theoremreview und unabhängiger BigInt-Neuaufbau sind
grün. Die vier Schichten `empty`, `{3}`, `{13}` und `{269}` bleiben in den
ersten fünf unverändert; insbesondere die zwei größten dominieren weiter.
Global daher weiterhin 22-stellig/NOGO, kein tatsächlicher D-Census, kein
V204 und keine Änderung von `c_2` oder `15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_D_S0_DIRECT_PAIRED_ODD_HYBRID_L1_24_CHARACTER_CAP_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_d_s0_direct_paired_odd_hybrid_l1_24_character_cap_preflight_2026-07-22.json`.

## Post-V203 — direkt gepaarte Odd-Hybrid-Charakterkappe

Der ungerade Zwei-H-Filter wird nicht mehr als Differenz zweier separat
gekappter All-/Even-Summen behandelt. Mit
`y=2v+1`, `-ceil(Y/2)<=v<=ceil(Y/2)-1` entsteht ein einziges
zusammenhängendes Intervall. Da `Q=m_T*Delta` ungerade ist, permutiert die
affine Abbildung modulo Q die vorhandene dünne Fourierstütze. Daher gilt
termweise die sichere direkte Kappe

~~~text
H_pair=33*B_hyb(m_T,(2*ceil(Y/2)) mod Q).
~~~

Alle `853/853` geraden nichttrivialen Terme erfüllen strikt
`H_pair<H_triangle`. Sechs bereits paritätisch verbesserte Schichten
werden nochmals kleiner; der zusätzliche gewichtete D-Gewinn beträgt
`12869257664576`. Die 14 analytischen Schichten tragen jetzt
`1758586866172243861664`, und mit den vier exakten Tails folgt

~~~text
D <= 1758586866173195414068.
~~~

Zwei unabhängige BigInt-Neuaufbauten und ein adversariales Theoremreview
sind grün. Die ersten fünf dominanten Schichten bleiben unverändert. Eine
Small-Divisor-Primitive-Route mit gemeinsamem Testteiler 5 liefert mit
den vorhandenen zweiseitigen Fehlerkappen noch keine positive Untermasse;
eine Dichtesubtraktion wäre unzulässig. Global bleibt der Befund daher
22-stellig/NOGO. Kein tatsächlicher D-Census, kein V204 und keine
Änderung von `c_2` oder `15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_D_S0_DIRECT_PAIRED_ODD_HYBRID_CHARACTER_CAP_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_d_s0_direct_paired_odd_hybrid_character_cap_preflight_2026-07-22.json`.

## Post-V203 — Paritäts-/Primitive-Kappe mit ungerader Zwei-H-CountBox

Für die nach vier exakten Tail-Censusen verbleibenden 14 analytischen
Schichten lässt sich die primitive Masse g=1 ohne äußere H-Enumeration
abtrennen. Weil c und L gerade sind, gilt `B=J mod 2` und `A=T mod 2`.
Bei zwei H zu demselben J unterscheiden sich die T-Werte um die ungerade
Zahl Delta. Daher

~~~text
H_(g=1) <= N_J + N_(two-H,odd)
~~~

und mit der g>=2-Halbierung des k-Faktors

~~~text
D(S) <= R_S*(2*N_J+N_two-H+N_(two-H,odd)).
~~~

Die ungerade Zwei-H-Masse wird exakt auf Mengenebene durch
`CountBoxOdd(Y,M)=CountBox(Y,M)-CountBox(floor(Y/2),2M)` gekappt. Da
`2M` nicht zu c koprim ist, verwendet die Rechnung ausdrücklich den
allgemeinen A/y-Polygonvertrag ohne modulare Inversion. Der neue
Charaktervertrag erhält das exakte Verschwinden ungerader Charaktere und
kappt die geraden Terme durch die Summe der beiden Restintervallgrenzen.

Alle 14 bisherigen Box-Haupt-, Fehler-, Charakter-, reine-Box- und
Minimumwerte wurden exakt reproduziert. Der allgemeine Polygonzähler
bestand `2400/2400` direkte Kleinstmodelle; 853 alte und 853 ungerade
Innenterme erfüllen jeweils `0<=CB<=CA`. Sieben Schichten verbessern
sich. Die zusätzliche D-Reduktion beträgt `576191638808672`; mit den
vier exakten Tails folgt

~~~text
D <= 1758586879042453078644.
~~~

J `40863769571618079580`, Zwei-H `14480484085999918216` und H
`55344253657617997796` bleiben unverändert. Die ersten fünf dominierenden
Schichten werden durch das neue Minimum noch nicht verbessert; global
weiter 22-stellig/NOGO. Kein tatsächlicher D-Census, kein V204 und keine
Änderung von `c_2` oder `15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_D_S0_PARITY_PRIMITIVE_ODD_TWO_H_COUNTBOX_CHARACTER_CAP_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_d_s0_parity_primitive_odd_two_h_countbox_character_cap_preflight_2026-07-22.json`.

## Post-V203 — exakter g-stratifizierter Census der vierten Tail-Schicht

Auch die nächstgrößere Schicht `S={13,269,547}` mit
`Z=432416184` ist nun vollständig gezählt. Alle drei Komplementprimzahlen
`3,4569259,67613459` sind 3 modulo 4; am Ort 3 erzwingt die
Lokalbedingung `z=2 mod 3`. Zwei unabhängige embedded-V8-Zähler
verwendeten verschiedene Schrittweiten, QR-Konstruktionen und
Vorzeichenführungen und reproduzierten exakt

~~~text
lokale J:         72058495,
zero/one/two-H:   1762198 / 52614717 / 17681580,
J mit H:          70296297,
H:                87977877,
g=1:              55563552,
g>=2:             32414325.
~~~

Die vollständigen Elternkappen sind `U=8` bei g=1 und `U=4` für
`2<=g<=10801376`. Daher beträgt der gewichtete Schichtbeitrag exakt

~~~text
55563552*8+32414325*4=574165716
~~~

statt bisher `1724678720`. Gemeinsam mit den drei zuvor geschlossenen
Tail-Schichten lauten die globalen sicheren Kappen nun

~~~text
J:     40863769571618079580,
two-H: 14480484085999918216,
H:     55344253657617997796,
D:     1758587455234091887316.
~~~

Die übrigen 14 offenen Schichten dominieren weiterhin; die D-Kappe bleibt
22-stellig/NOGO. Als nächster analytischer Anschluss ist die theorem-level
geprüfte Paritäts-/Primitive-Kappe mit einer ungeraden
CountBox-/Charakterzählung fixiert. Kein tatsächlicher D-Census, kein V204
und keine Änderung von `c_2` oder `15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_D_S0_G_STRATIFIED_FOURTH_TAIL_LAYER_EXACT_CENSUS_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_d_s0_g_stratified_fourth_tail_layer_exact_census_preflight_2026-07-22.json`.

## Post-V203 — exakter g-stratifizierter Census dreier Tail-Schichten

Die drei direkt ausführbaren offenen Schichten
`S={3,13,269,547}`, `S={4569259}` und `S={3,4569259}` sind nun nicht
mehr nur durch Charakterkappen beschränkt, sondern vollständig über alle
`0<|z|<=Z`, beide möglichen T-Vertreter, die A-/B-Box und die Achsen
gezählt. Für jedes akzeptierte

~~~text
J=P^2*z,
T=A+33124220B,
g=gcd(|A|,|B|)=gcd(|T|,|B|)
~~~

liegt damit eine tatsächliche disjunkte g-Masse vor. Die punktweisen
Elternkappen `U_g(S)` dürfen erstmals ohne Dichteannahme direkt gewichtet
werden.

Die drei Schichten enthalten exakt `27201220` verschiedene signierte J
mit mindestens einem H, davon `6843293` mit zwei H, insgesamt
`34044513` H. Ihre gewichtete D-Kappe sinkt von `1356114752` auf
`377386688`. Global folgen dadurch die neuen sicheren Kappen

~~~text
J:     40863769571692129050,
two-H: 14480484086053475709,
H:     55344253657745604759,
D:     1758587455235242400320.
~~~

Ein unabhängiger Theorem-Review und ein anders aufgebauter V8-Vollzähler
bestätigen Lokalbedingung, T-Faser, Rekurrenz, Box-/Achsenfilter, sämtliche
g-Buckets und alle Rekombinationen. Der globale Gewinn beträgt wegen der
weiterhin dominierenden 15 nicht exakt enumerierten Schichten nur ungefähr
`0,0000000000556542 %`; die 22-stellige D-Kappe bleibt NOGO. Kein
tatsächlicher D-Census, keine Dichtebehauptung, kein V204 und keine
Änderung von `c_2` oder `15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_D_S0_G_STRATIFIED_THREE_TAIL_LAYER_EXACT_CENSUS_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_d_s0_g_stratified_three_tail_layer_exact_census_preflight_2026-07-22.json`.

## Post-V203 — inhaltsstratifizierte kurze-E- und k-Kappe

Die kurze-E-Kappe lässt sich punktweise für den tatsächlichen Inhalt
`g=gcd(|A|,|B|)` stark verschärfen. Statt der uniformen Höhe E₁ gilt exakt

~~~text
E_g=c^2*floor(C_0/g)+c*floor(C_1/g)+floor(C_2/g).
~~~

Das Wurzelclusterlemma bleibt mit der strengeren Bedingung
`n/(P*q_F)>2E_g` unverändert gültig. Zusätzlich fällt die
k-Multiplikität für jedes `g>=2` von höchstens zwei auf exakt höchstens
eins, weil

~~~text
2*floor(3959554/2)=3959554<4422248=c.
~~~

Im unitären S-Zweig ergibt dies die vollständige Folge

~~~text
g=1:                 U=32,
2<=g<=5:             U=16,
6<=g<=1780311:       U=8,
1780312<=g<=10801376: U=4.
~~~

Auch alle übrigen 17 offenen Schichten sind vollständig nach ihren
minimalen g-Schwellen tabelliert; jede Grenze scheitert bei `g_0-1` und
gilt strikt bei `g_0`. Zwei unabhängige Reviews bestätigen sämtliche
F-Teilmengen, Floors und k-Intervalle.

Dies ist vorerst eine per-H-Kappe. Die vorhandenen `H_final(S)` sind nicht
disjunkt nach g aufgeteilt und dürfen nicht mit einem typischen kleineren
U-Wert multipliziert werden. Deshalb bleibt die globale D-Kappe
`1758587455236221128384` unverändert. Der exakte Anschluss ist jedoch
jetzt klar: Für `T=A+33124220B` gilt
`gcd(A,B)=gcd(T,B)`. Eine neue Möbius-/CountBox-Charakterzählung kann
somit die benötigten disjunkten g-Massen liefern. Kein V204 und keine
Änderung von `c_2` oder `15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_D_S0_G_STRATIFIED_SHORT_E_K_MULTIPLICITY_CAP_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_d_s0_g_stratified_short_e_k_multiplicity_cap_preflight_2026-07-22.json`.

## Post-V203 — kurze-E-CRT-Wurzelclusterkappe

Die im Vierprim-No-go ausdrücklich offen gebliebene Kurzintervallkopplung
liefert einen echten uniformen Gewinn. Für eine exakte Schicht
`S={p:p^2|J}` mit `P=prod(S)` gilt aus dem Elternvertrag
`P*gcd(j_0,P)|E_lin`, also `E_lin=P*e`. Jede vollständige E-Klasse liegt
modulo `M_E=n/P_0`, `P_0<=P`. Da in allen 18 offenen Schichten

~~~text
P<=13707777,
n-2*E_1*13707777
=813883147133882629951274235802514557408557>0,
~~~

besitzt jede Klasse weiterhin höchstens einen kurzen archimedischen Lift.

Sei `F` eine Teilmenge der aktiven Komplementprimstellen und
`q_F=prod_(p in F) p^2`. Gilt

~~~text
n/(P*q_F)>2E_1,
~~~

so können zwei kurze E-Wurzeln mit gleichen Vorzeichen außerhalb F nicht
existieren: Nach Division durch P wäre ihre Differenz durch
`n/(P^2*q_F)` teilbar, zugleich aber strikt kleiner als dieser Teiler.
Damit bleibt pro Außenzeichen höchstens eine Wurzel. Im unitären Zweig
`S=empty` gruppiert `F={3,13}` die 64 Vorzeichenklassen in 16
Vierercluster; folglich höchstens 16 kurze E-Wurzeln und mit dem bereits
bewiesenen höchstens-zwei-k-Faktor Cross-k höchstens 32 statt 128.

Die exakt schichtweise Folge lautet

~~~text
[32,32,16,16,16,16,16,16,16,16,16,16,16,16,8,8,64,32].
~~~

Mit den unveränderten 18 boxgegatterten H-Kappen sinkt die gewichtete
D-Obergrenze exakt von `6181037331912153630288` auf
`1758587455236221128384`, ein Gewinn um Faktor ungefähr
`3,5147739247`. Zwei unabhängige Reviews und die vollständige
BigInt-Neuaddition sind grün. Dies ist keine erreichte Kandidatenzahl;
die 22-stellige Restkappe bleibt global NOGO. Kein V204 und keine
Änderung von `c_2` oder `15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_D_S0_SHORT_E_CRT_ROOT_CLUSTER_CAP_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_d_s0_short_e_crt_root_cluster_cap_preflight_2026-07-22.json`.

## Post-V203 — globaler Vierprim-CountBox-Kopplungs-No-go

Der feste Modul 21505 und die höchstens-zwei-H-Geometrie sind nicht der
globale Blocker. Feste J-/T-Restbedingungen wären per Boxpolygon und
`floor_sum` zählbar; selbst `g=gcd(A,B)` ist formal per
Möbiusstratifizierung endlich. Der tatsächliche e₀-Basispunkt entsteht
jedoch erst aus Teilbarkeiten modulo

~~~text
N_0=A_0^3+mB_0^3,
L_omega=|N_0|/gcd(j_0,P),
~~~

deren Modul mit H kubisch wechselt. `e_* mod 21505` ist deshalb aus dem
vorhandenen Vertrag keine feste periodische Funktion von
`(J,T,k,Lambda_D)`; der Basispunkt muss weiterhin H-spezifisch gelesen
werden.

Ein modularer Sättigungszeuge innerhalb der A-/B-Box und des Streifens
hat `A=-499`, `B=-168`, `S=empty` und 64 abstrakte omega-Klassen. Zwei
k-/Linienzustände bestehen gleichzeitig alle vier Hilfsprimgates, sodass
die rein modulare Struktur `64*2=128` Klassen tragen kann. Dies beweist
nur, dass die vier Tabellen allein keinen uniformen Faktor erzwingen.
Nicht gezeigt sind 128 tatsächliche kurze E-/e₀-Vertreter oder die
Schärfe der realen Kappe.

Damit bleiben Cross-k 128 und die globale D-Kappe
`6181037331912153630288` fail-closed unverändert. Der positive nächste
Weg muss die kanonischen kurzen E- beziehungsweise e₀-Positionen
mitverwenden oder die variable N₀-Teilbarkeit neu parametrisieren. Zwei
unabhängige Reviews einschließlich adversarial korrigierter Claim-Grenze
sind grün. Kein V204 und keine Änderung von `c_2` oder `15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_D_S0_GLOBAL_FOUR_PRIME_COUNTBOX_COUPLING_NOGO_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_d_s0_global_four_prime_countbox_coupling_nogo_preflight_2026-07-22.json`.

## Post-V203 — H-spezifischer lokaler D-/S₀-Quadratgate-CRT-Vertrag

Nach Ergänzung des fehlenden H-/e₀-Readbacks ist das lokale Quadratgate
an den Grad-eins-Stellen `ell=5,11,17,23` explizit. Für
`h=H(r)`, `h_0=H_0(r)` und

~~~text
d_r=a_r*e_0-r*Lambda_D+r^2*k=h_0*R_0(r)
~~~

muss

~~~text
F=d_r^2+g*h_0^3
~~~

null sein oder `chi_ell(F)=chi_ell(a_r)` erfüllen. Die J-/T-Formen
für h sind der Reihe nach `3T+4J`, `10T+7J`, `9T+2J` und
`8T+2J`. Die vollständigen lokalen `(h,R)`-Kerne haben nur
`15,66,153,276`, zusammen 510 Einträge.

Ihr CRT-Modul ist `21505`. Pro festem tatsächlichem
`(H,Lambda_D,k)` bleiben zwischen 1944 und 3640 zulässige e₀-Reste;
jeder wird exakt mit `e_0=e_* mod L_omega` und dem kurzen
e₀-Intervall geschnitten. Die allgemeine Verträglichkeit lautet
`e_*=r_loc mod gcd(L_omega,21505)`, danach entsteht eine einzige
Klasse modulo dem kgV. Degenerierte `h_0=0`-Strata behalten das
separate Sidegate `R_0(P_ell)=0`.

Damit ist der Filter pro tatsächlicher Faser ausführbar, aber die
uniforme Cross-k-Kappe 128 bleibt unverändert: Ohne gemeinsamen
H-abhängigen Zählsatz könnten alle höchstens 128 Einzelpunkte lokal
akzeptiert sein. Zwei symbolische Reviews und vollständige unabhängige
Kerncensusse sind grün. Kein V204 und keine Änderung von `c_2` oder
`15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_D_S0_H_SPECIFIC_LOCAL_SQUARE_CRT_INTERSECTION_CONTRACT_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_d_s0_h_specific_local_square_crt_intersection_contract_preflight_2026-07-22.json`.

## Post-V203 — Informationsverlust des komprimierten D-/S₀-Quadratgates

Der Versuch, das direkte Quadratgate

~~~text
Q_0=(H+R_0^2)/a=S_0^2
~~~

bereits aus `(J,W-Klasse,E_lin,k,S)` mit einem uniformen Faktor zu
ziehen, ist exakt abgegrenzt negativ. Auf einer festen D-Linie gilt bei
`Delta e_0=delta`

~~~text
Delta R_0=delta*a/H_0,
Delta Q_0=2*delta*R_0/H_0+delta^2*a/H_0^2.
~~~

Für `delta=N_0=Norm(H_0)` ist der Lift ganz und ändert das exakte W um
`nB_0^2`, hält aber die komprimierte W-Klasse modulo jedem verwendeten
Teiler von n fest. Zwei lokale Gegenzeugen zeigen tatsächlich einen
Quadratzeichenwechsel bei gleichen Basiskompressionsdaten. Vollständige
Restklassencensusse bei `ell=5,11,17` haben noch
`100,1210,4624` ambige Klassen nach Ergänzung um H, aber jeweils null
nach zusätzlichem `e_0 mod ell`.

Nach diesem Liftreadback verwirft der notwendige lokale Q₀-Quadratfilter
in den geprüften erweiterten Klassen `45,6522 %` bei `ell=23`,
`44,1176 %` bei 17, `40,9091 %` bei 11 und `30 %` bei 5. Diese
Dichten dürfen wegen H-abhängiger Degeneration und fehlender
Unabhängigkeit nicht multipliziert werden. Der sichere operative Ort ist
daher nach dem exakten e₀-/R₀-Linienreadback, in der Reihenfolge
`23 -> 17 -> 11 -> 5`. Die Cross-k-Kappe 128 und die globale
D-Kappe bleiben unverändert. Für eine theorem-level Verschärfung fehlt
ein exaktes gemeinsames H-abhängiges CRT-/Floor-sum-Zähllemma.

Zwei unabhängige Theoremreviews, zwei arithmetische Gegenchecks und die
vollständigen Kleinprimcensusse sind grün. Kein V204 und keine Änderung
von `c_2` oder `15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_D_S0_COMPRESSED_SQUARE_GATE_INFORMATION_LOSS_NOGO_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_d_s0_compressed_square_gate_information_loss_nogo_preflight_2026-07-22.json`.

## Post-V203 — boxgegatterte Zwei-H-Charakterkappe

Jedes tatsächliche Zwei-H-Paar wurde eindeutig durch seinen positiven
Vertreter `T=A+LB in [d,R]` orientiert. Der zweite Vertreter ist
`(A-1,B-c)`; beide liegen genau dann in der Box, wenn

~~~text
B in [-6379128,10801376],
T in [50638239418108,95845276228453],
J=Delta*B-c*T.
~~~

Die A-Box ist danach automatisch mit beidseitiger Marge
`50638255169140` erfüllt. Für `J=M*y` zählt `CountBox(Y,M)`
dieses Gitter exakt mit vier logarithmischen `floor_sum`-Blöcken.
Der globale Anker `CountBox(J_max,1)=776679721955333504730` wird
exakt reproduziert.

In jeder S-Schicht ersetzt der Hauptterm die rohe `CountA`-Zählung
durch `CountBox`. Für nichttriviale Charakterterme wird

~~~text
|S_box|<=min(CB,33*B_hyb+CA-CB)
~~~

verwendet. Drei der 18 offenen Schichtminima verbessern sich. Global
bleiben

~~~text
#J_open_layers<=40863769571720795201,
#J_open_with_two_box_H<=14480484086066245971,
#H_open<=55344253657787041172,
#D_weighted_open<=6181037331912153630288.
~~~

Der zusätzliche D-Gewinn beträgt nur `8231906456` beziehungsweise
`0,000000000133180015 %`; das Box-Subgate ist damit strukturell
geschlossen, aber ressourcenseitig erschöpft. Zwei unabhängige
CountBox-/BigInt-Neuaufbauten und ein adversariales Theoremreview sind
grün. Kein Large-W-Ausschluss, kein V204 und keine Änderung von `c_2`
oder `15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_H_LARGE_W_BOX_GATED_TWO_H_CHARACTER_CAP_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_h_large_w_box_gated_two_h_character_cap_preflight_2026-07-22.json`.

## Post-V203 — hybride Charakterkappe für Zwei-H-Fasern

Die pauschale Verdopplung jeder lokal zulässigen signierten J-Faser
wurde mit dem exakten Restklassengatter für einen zweiten
Rohstreifen-Repräsentanten gekoppelt. Für den zentrierten Rest
`rho(J)` von `LJ modulo Delta` gilt

~~~text
#H(J)<=1+g(LJ),
g=1_[d,Delta-d] modulo Delta.
~~~

Die zunächst zwei geschriebenen Randintervalle sind bei `h,h+1`
benachbart und bilden ein einziges Intervall. Seine normierte
Fourier-L1-Norm ist durch

~~~text
norm_L1(g_hat)<=r/Delta+H_h<33
~~~

gekappt. Die Ganzzahlkappe 33 ist über `3r<Delta`,
`H_n<=ln(n)+2/3` und den exakten Nachweis `ln(h)<32` zertifiziert.
Zusammen mit der quadratischen Charakterentwicklung jeder exakten
S-Schicht, dem startoffset-genauen Koprimhauptterm und der hybriden
Gauss-/Delta-Gitterkappe bleiben nach den 14 vorhandenen
Schichtabschlüssen

~~~text
#J_open_layers<=40863769571720795201,
#J_open_with_two_raw_H<=14480484086582257814,
#H_open<=55344253658303053015,
#D_weighted_open<=6181037331920385536744.
~~~

Zwölf der 18 offenen Schichten verbessern sich. Gegenüber der vorigen
gewichteten D-Kappe ist dies Faktor `1,471499...`, gegenüber dem
ungefilterten Streifen Faktor `80,011717...`. Die 22-stellige
Restkappe bleibt ein globaler Enumerations-NOGO. Ein unabhängiges
Theoremreview und ein vollständig unabhängiger BigInt-Neuaufbau aller
18 Schichtminima und vier Globalsummen sind grün. Kein
Large-W-Ausschluss, kein V204 und keine Änderung von `c_2` oder
`15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_H_LARGE_W_TWO_H_HYBRID_CHARACTER_FIBER_CAP_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_h_large_w_two_h_hybrid_character_fiber_cap_preflight_2026-07-22.json`.

## Post-V203 — zentrierte Charaktersummen-Schichtkappe

In jeder exakten S-Schicht wurde der lokale Nichtnull-Quadratkoset-
indikator als Produkt aus Haupt- und Legendre-Charakter entwickelt.
Der Hauptterm ist die per Inklusion–Exklusion exakte Zahl der zu den
Komplementprimzahlen teilerfremden z im wirklichen Intervall
`[-Z_S,Z_S]`. Jeder nichttriviale imprimitive Term wurde auf
primitive quadratische Charaktere zu quadratfreien Teilprodukten
reduziert.

Eine selbstenthaltene endliche Fourier-/Gauss-Summenabschätzung gibt
rein ganzzahlig

~~~text
|sum_I chi|<=ceil_sqrt(m)*(1+ceil_log2(m)).
~~~

Auf den zentrierten Teilintervallen verschwinden alle ungeraden
Charaktere exakt. Für die geraden Terme wird zusätzlich die triviale
Kappe `2*floor(Z/D)` genommen. Das Minimum mit der vorigen
periodischen Schichtkappe verbessert 14 der 18 offenen Schichten und
liefert

~~~text
#J_local_nonzero<=40863769571720958794,
#J_open_layers<=40863769571720795201,
#H_open<=81727539143441590402,
#D_weighted_open<=9095394317431768347424.
~~~

Die D-Kappe fällt damit erstmals von 23 auf 22 Stellen: Faktor
`1,205650...` gegen die vorige gewichtete Kappe und
`54,374268...` gegen den ungefilterten Streifen. Das bleibt ein
globaler Enumerations-NOGO. Ein adversariales Theoremreview und ein
unabhängiger BigInt-Neuaufbau sind grün; eine zunächst falsch benannte
Bodenwurzel wurde vor dem Einfrieren auf echten sicheren
`ceil_sqrt` korrigiert. Kein Large-W-Ausschluss, kein V204 und keine
Änderung von `c_2` oder `15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_H_LARGE_W_CENTERED_CHARACTER_SUM_LAYER_CAP_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_h_large_w_centered_character_sum_layer_cap_preflight_2026-07-22.json`.

## Post-V203 — exakte lokale S-Schichten und gewichtete Integritätskappe

Für jedes `J!=0` wurde die exakte Bewertungsmenge
`S(J)={p|K:p^2|J}` fixiert und `J=P_S^2z` geschrieben. An den
Primstellen in S ist die W-Quadratkongruenz automatisch null-lösbar;
auf jeder Komplementprimstelle ist sie per Hensel exakt äquivalent zu
einer festen Nichtnull-Quadratkosetbedingung für z. Dadurch zerfällt der
gesamte lokale Scope disjunkt und vollständig in genau 32
größenmögliche Schichten.

Alle geschachtelten Komplementperioden und ihre Tails wurden für den
ganzen signierten Bogen, beide getrennten Vorzeichen und die positive
Magnitudenunion ausgewertet. Jede größenmögliche Schicht lässt
mindestens eine Primstelle `q=3 mod 4` im Komplement; daher kann pro
Magnitude höchstens ein Vorzeichen bestehen. Ohne Gleichverteilung
folgt

~~~text
#J_local_nonzero<=51895247479486069198.
~~~

Zwölf bereits vollständig gezählte Cross-k-Schichten und zwei lokal
leere Schichten tragen null. Für die 18 offenen Schichten bleiben

~~~text
#J_open_layers<=51895247479485905605,
#H_open<=103790494958971811210.
~~~

Die schichtspezifische Cross-k-Kappe U(S) gilt pro festem H gemeinsam
über alle k. Daher liefert die gewichtete Summe

~~~text
#D_weighted_open<=10965870578517452286176.
~~~

Das ist gegenüber der vorigen D-Kappe ein weiterer Faktor
`1,775823...` und gegenüber der ungefilterten Streifenkappe Faktor
`45,0995...`; die 23-stellige Restkappe bleibt NOGO. Zwei unabhängige
Reviews reproduzierten Schichttheorem, Vorzeichenlogik, alle 32
BigInt-Kappen und Summen. Kein Large-W-Ausschluss, kein V204 und keine
Änderung von `c_2` oder `15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_H_LARGE_W_EXACT_S_LAYER_WEIGHTED_INTEGRALITY_CAP_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_h_large_w_exact_s_layer_weighted_integrality_cap_preflight_2026-07-22.json`.

## Post-V203 — rekursive periodische Sechs-Prim-J-Siebkappe

Die notwendigen Quadratrestbedingungen an allen sechs Primteilern von
K wurden ohne Gleichverteilungsannahme periodisch über das vollständige
signierte J-Intervall gekappt. Modulo p² besitzen die vier kleinen
Primstellen gemeinsam

~~~text
M_4=32931265984929,
R_4=1701018710864
~~~

notwendige Klassen. Zusammen mit der abgeschwächten Bedingung modulo
`p_5=4569259` ergibt dies zunächst die unabhängige Basiskappe
`81844986455404269328` signierte J.

Stärker wird die notwendige Mod-p-Bedingung an allen sechs Primstellen
über die volle Periode K verwendet. Der lange Restbogen wird rekursiv
durch drei weitere notwendige Supersiebe mit Perioden

~~~text
275084978945211513,
1022620739573277,
26221044604443
~~~

gekappt. Jede Stufe besteht nur aus vollständigen Perioden plus einem
startoffset-unabhängigen Restbogen. Rückwärtseinsetzen liefert

~~~text
#J_sieve<=76068146318366949120 einschließlich J=0.
~~~

Da J=0 bereits vollständig geschlossen ist, bleiben im offenen Scope

~~~text
#J_nonzero<=76068146318366949119,
#H<=152136292636733898238,
#D_cross-k<=19473445457501938974464.
~~~

Das signierte J-Intervall wird damit um Faktor `41,6001...`, die vorige
ungefilterte D-Streifen-Supersetkappe um Faktor `25,3964...` reduziert.
Die vollständigen p²-Prüfungen an den beiden großen Primstellen und alle
sechs on-the-fly-Lokalgates bleiben verpflichtend; die neue Zahl ist
eine rigorose Oberkappe, kein exakter Lokalcount und keine ausführbare
Enumeration.

Alle Quadratrestzahlen, CRT-Produkte, rekursiven Divisionen und
Scope-Multiplikationen sowie das unabhängige Gegenreview sind grün.
Large-W/Near-cubic, startoffset-spezifische CRT-Schärfung,
D-Ganzheit, Quadratreadback, volle Integralbasis, Nenner und Endgates
bleiben offen; kein V204, `c_2` unbekannt und `15/35 = 42,9 %`
unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_H_LARGE_W_J_PERIODIC_LOCAL_SIEVE_CAP_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_h_large_w_j_periodic_local_sieve_cap_preflight_2026-07-22.json`.

## Post-V203 — T/J-Streifenfaser und Cross-k-Kappe

Mit

~~~text
T=A+33124220B,
J=B-cA,
Delta=1+c*33124220=146483515646561
~~~

gilt die exakte Inversion

~~~text
A=(T-33124220J)/Delta,
B=(cT+J)/Delta.
~~~

Beide Koordinaten sind genau dann ganz, wenn
`T=33124220J mod Delta`. Die A-/B-Box liefert zusätzlich ein explizites
Intervall `[lo_J,hi_J]` für T. Weil

~~~text
2R=191690552456906<2Delta=292967031293122
~~~

bleiben für jedes feste vorzeichenbehaftete J höchstens zwei T und
damit höchstens zwei H. Mit dem zentrierten Rest rho gibt es den zweiten
reinen Streifenvertreter exakt für

~~~text
|rho|>=Delta-R=50638239418108;
~~~

die Boxgates können anschließend nur noch Vertreter entfernen. Zwei H
unterscheiden sich stets um a, also
`(A,B)->(A+1,B+c)`.

Die vollständige rationale Streifenfaser besitzt vor Lokalfilter und
Achsenabzug exakt

~~~text
776679721955333504730 signierte J mit zwei H,
2310354901622355976911 signierte J mit einem H,
3087034623577689481641 verschiedene signierte J mit mindestens einem H.
~~~

Der vorhandene Cross-k-Abschluss gibt höchstens 128 notwendige
D-Kandidaten pro lokal W-akzeptiertem nichtaxialem H mit `J!=0`, bereits
gemeinsam über alle k und W-/CRT-Klassen. Deshalb folgen höchstens 256
pro festem signiertem J beziehungsweise 512, wenn `|J|` beide
Vorzeichen zusammenfasst. Über den gesamten noch ungefilterten
nichtaxialen Streifen gilt die sichere Superset-Kappe

~~~text
494555411691835487032832 notwendige D-Kandidaten.
~~~

Dies ist eine strukturelle Faserkompression, kein ausführbarer
J-Gesamtlauf. Inversions- und Faser-Audits `4096/4096`, geschlossene
Paarzählung und zwei unabhängige Gegenreviews sind grün.
Large-W/Near-cubic, lokaler J-Gesamtfilter, D-Ganzheit,
Quadratreadback, volle Integralbasis, Nenner und Endgates bleiben
offen; kein V204, `c_2` unbekannt und `15/35 = 42,9 %` unverändert.
Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_H_LARGE_W_T_J_STRIP_FIBER_CROSS_K_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_h_large_w_t_j_strip_fiber_cross_k_preflight_2026-07-22.json`.

## Post-V203 — analytischer Large-W-/Near-cubic-Höhenstreifen

Die rohe Identität `Norm(H)W=U_0d_0+U_1d_1+U_2d_2` wurde mit der
gewichteten Martinet-Ungleichung

~~~text
486^2(d_0^2+alpha^2d_1^2+alpha^4d_2^2)<=P_M^3,
alpha=m^(1/3),
~~~

gekoppelt. Gewichtetes Cauchy und eine vollständig rationale
Dualnormabschätzung liefern

~~~text
|Norm(H)W|
<(C_0+1)(c^2+1)(A^2+alpha^2B^2).
~~~

Andererseits gilt

~~~text
|Norm(H)|
>=|A+alpha B|(A^2+alpha^2B^2)/2.
~~~

Nach Ausschluss von `H=0` darf der positive gemeinsame Faktor gekürzt
werden. Für jeden Large-W-Fall `|W|>=K` folgt exakt

~~~text
|A+alpha B|<95845265427078.
~~~

Mit `L=floor(alpha)=33124220` wird dies zum rein ganzzahligen Streifen

~~~text
|A+33124220B|<=95845276228453.
~~~

Bei gleichen Vorzeichen gilt zusätzlich `|B|<=2893510`; bei
verschiedenen Vorzeichen ist dies genau der Near-cubic-Streifen um
`|A|=alpha|B|`. Inhaltsfaktoren gehen nicht verloren, da Norm,
U-Koordinaten und D auf beiden Seiten gemeinsam mit `g^3` skalieren.

Der exakte Schnitt mit den vorhandenen A-/B-Kappen enthält

~~~text
3863714345533022986371 H einschließlich H=0,
3863714345533022986370 nichtnullige H,
3863714153842464742444 nichtaxiale H.
~~~

Eine zunächst mögliche rohe Rechteckzahl wurde im Gegenreview als
nicht exakter Boxschnitt verworfen und durch diese exakte Summe ersetzt.
Gegenüber der ursprünglichen H-Box ist dies eine Reduktion um strikt
mehr als Faktor vier, aber weiterhin ein 22-stelliger NOGO-Raum.

Identitätsaudit `4096/4096`, alle rationalen Ganzzahlkanten, exakte
Streifensumme und unabhängiges adversariales Review sind grün.
Large-W/Near-cubic, D-Ganzheit, Quadratreadback, volle Integralbasis,
Nenner und globale Endgates bleiben offen; kein V204, `c_2` unbekannt
und `15/35 = 42,9 %` unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_H_LARGE_W_NEAR_CUBIC_ANALYTIC_STRIP_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_h_large_w_near_cubic_analytic_strip_preflight_2026-07-22.json`.

## Post-V203 — lokal-CRT-verschärfte globale Large-W-Hülle

Der ohnehin notwendige Sechs-Prim-Lösbarkeitsfilter für
`W^2=c^3J mod n` wurde in die vollständige exakte Rangfolge der
H-only-Hüllen eingebaut. Die Ränge 1 bis 7 sind in beiden
J-Orientierungen lokal unmöglich. Rang 8 ist erstmals in positiver
Orientierung zulässig:

~~~text
(a,b)=(109861048748374,3316638),
g=gcd(a,b)=2,
J_*=485832803105402741390.
~~~

Das Paar ist also korrekt dem primitiven Inhalts-2-Zweig
`(a_0,b_0)=(54930524374187,1658319)` zugeordnet. Die rohe homogene
Hülle dominiert wegen `floor(C_i/g)<=C_i/g` die tatsächliche Hülle;
deren exakter Ganzzahlteil ist

~~~text
214932621271079245631433779177338241785604.
~~~

Die Ränge 9 bis 13 scheitern wieder in beiden Orientierungen; Rang 14
liegt bereits unter der späteren Wurzelkante. Zwei zusätzliche
Vollscans der äußeren Werte `q_b-1` und `q_b+3` schließen zusammen mit
der bewiesenen Monotonie alle nicht in der rootnahen Dreiermenge
liegenden a-Werte ein. Zwei gegenläufige Hauptscans prüften jeweils
`32404128/32404128` Paare.

Für J* wurden alle `2^6=64` Wurzeln modulo n unabhängig zweimal per
Tonelli, Hensel und CRT aufgebaut und rückquadriert. Die beiden
kleinsten verschiedenen zentrierten Beträge sind

~~~text
W_*=130705643429222782775668275819048830335456,
W_next=277104099689185104264498733754157159811204.
~~~

Nur die beiden Vorzeichen von W* liegen unter der tatsächlichen
Inhalts-2-Hülle. Da die Rang-14- sowie sämtliche äußeren,
gleichzeichigen und `U_2<0`-Hüllen kleiner als W* sind, folgt global

~~~text
|W|<=130705643429222782775668275819048830335456,
1<=z<=5435285877689885349048447446698222106624.
~~~

Die z-Oberkante wird durch `(W_*,J_*)` auf reiner
Kongruenz-/Hüllenebene exakt erreicht. Sie behauptet weder D-Ganzheit
noch einen Quadratreadback. Selbst nach `z=W^2 mod c^3` bleibt eine
sichere 39-stellige Restklassenkappe; globale Enumeration bleibt NOGO.

Alle Haupt-, Außen- und CRT-Audits sowie das unabhängige adversariale
Review sind grün. Large-W/Near-cubic, volle Integralbasis, Nenner und
alle globalen Endgates bleiben offen; kein V204, `c_2` unbekannt und
`15/35 = 42,9 %` unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_H_LARGE_W_LOCAL_CRT_SHARPENED_ENVELOPE_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_h_large_w_local_crt_sharpened_envelope_preflight_2026-07-22.json`.

## Post-V203 — Large-W-z-Quotient und globale H-Hüllkappe

Nach dem vollständigen Small-W-Abschluss gilt im verbleibenden
integralen Potenzbasis-Sektor `|W|>=K`. Die a-Teilbarkeit definiert
jetzt den ganzen positiven Quotienten

~~~text
z=(W^2-c^3J)/n,
J>0 => z=floor(W^2/n)>=1,
J<0 => z=ceil(W^2/n)>=2.
~~~

Der direkte Quadratreadback liefert die exakte Koordinatenidentität

~~~text
z=c^2(s_1^2+2s_0s_2)-2cpq+q^2.
~~~

Insbesondere ist z eine Quadratklasse modulo `c^2`. Wegen
`n=1+c^3m` gilt sogar die stärkere notwendige Bedingung
`z=W^2 mod c^3`, wobei

~~~text
c^3=86482708502423316992=2^9*521^3*1061^3.
~~~

Die H-abhängige Identität
`N_0W=U_0e_0+U_1e_1+U_2k` wurde über alle Vorzeichenregionen
maximiert. Monotonie reduziert den gegenzeichigen Near-cubic-Zweig für
jedes `1<=|B_0|<=10801376` auf drei wurzelnahe A-Werte. Zwei
gegenläufige Vollscans prüften jeweils `32404128/32404128` Paare und
fanden denselben eindeutigen sicheren Hüllenmaximierer. Global folgt

~~~text
|W|<=1485196234828839372864460187537678764732596<n/2,
z<=701780654020822690650795619734566685915063.
~~~

Die strikte n/2-Lücke beseitigt volle n-Lifts: Pro Rohwurzelklasse
modulo n gibt es höchstens einen zentrierten Vertreter. Die feinere
`M_J=n/P_S`-Unterstruktur bleibt jedoch erhalten und wird nicht zu
einer falschen 64er-Kappe pro J verkürzt. Modulo `c^3` existieren exakt
`3663335353700245947` Quadratrestklassen; selbst die sichere
Vollblockkappe möglicher z-Werte bleibt mit
`29726842798237787108567385211956771644553` 41-stellig. Das Resultat
ist daher ein exakter endlicher on-the-fly-Vertrag, noch kein
ausführbarer Large-W-Enumerator.

Der Hüllenmaximierer ist primitiv und innerhalb der globalen
Höhenkappen, wird lokal aber bereits durch `v_3(J)=1` verworfen. Die
Hülle ist deshalb kein behauptetes Maximum der lokal akzeptierten
Teilmenge. Identitätsaudit `4096/4096`, zwei vollständige
Gegenrichtungsscans, unabhängiges Gegenreview, JSON- und UTF-8-Prüfung
sind grün. Large-W/Near-cubic, volle Integralbasis, Nenner und alle
globalen Endgates bleiben offen; kein V204, `c_2` unbekannt und
`15/35 = 42,9 %` unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_H_LARGE_W_Z_QUOTIENT_GLOBAL_ENVELOPE_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_h_large_w_z_quotient_global_envelope_preflight_2026-07-22.json`.

## Post-V203 — B=0-Normlücke und vollständiger Small-W-Abschluss

Die letzte positive Achsenfamilie ist `r_H=0`, also mit `y=2T`

~~~text
H=-T^2,
W=epsilon*c^2T.
~~~

Der Twist-/d₂-Kanal erzwingt zunächst `h=0` und damit

~~~text
R_0=epsilon*T+w*a,
d_1=-cT^2w.
~~~

Für `w!=0` folgen exakt `T<=5445` und `|w|<=29658478`. Der direkte
Quadratquotient ist

~~~text
Q_0=w(2epsilon*T+w*a),

Norm(Q_0)
=K^2w^6+w^3((w+2epsilon*T)^3-w^3).
~~~

Die zweite Summandendifferenz hat nach den sicheren Kappen Betrag
kleiner als `2K|w|^3-1`, ist aber ungleich null. Somit liegt die Norm
strikt zwischen benachbarten Quadraten um `(K|w|^3)^2` und kann selbst
kein Quadrat sein. Für `w=0` gilt `Q_0=S_0=0`, also Nichtseparabilität.

Damit besitzt im gesamten integralen Potenzbasis-Scope kein
Zielkandidat `|W|<K`. Der äußere Rest ist nun vollständig auf
`|W|>=K`, den Large-W-/Near-cubic-Sektor, beschränkt. Audit
`4096/4096`, exakte Normlücke und UTF-8-/JSON-Prüfung sind grün. Volle
Integralbasis, Nenner und alle globalen Endgates bleiben offen; kein
V204, `c_2` unbekannt und `15/35 = 42,9 %` unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_H_B0_POSITIVE_SMALL_W_NORM_GAP_COMPLETE_COLLAPSE_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_h_b0_positive_small_w_norm_gap_complete_collapse_preflight_2026-07-22.json`.

## Post-V203 — vollständiger d₀-Kollaps des positiven nichtaxialen Small-W-Zweigs

Für die neun nach `r_H=0` getrennten positiven Small-W-Familien setze
`t=2r_H-y^2`. Aus dem Twist-/d₂-Kanal folgt

~~~text
2sr_Hz+t h=delta,
delta=0 bei geradem y,
|delta|<=3 bei ungeradem y.
~~~

Die neue ganze Identität

~~~text
16sr_Hd_0
=(t-r_H)delta+2epsilon sr_H(t-r_H)y
 +(64ms^3r_H^2-t(t-r_H))h
~~~

erzwingt unterhalb aller neun q-Schwellen ebenfalls `h=0`. Für die
sieben Betragsgruppen `|r_H|=1,3,4,5,7,8,9` ist die kleinste sichere
Untergrenze des h-Koeffizienten jeweils um viele Größenordnungen größer
als die vollständige d₀-/delta-/y-Oberhülle.

Bei ungeradem y folgen danach `z=delta=0`, im Widerspruch zu
`z=y mod 2`. Bei geradem y folgen `z=p=q=0` und

~~~text
Q_0=(H+R_0^2)/a=r_H/4 in {-2,-1,1,2}.
~~~

Negative Werte und zwei sind keine Quadrate im kubischen Feld; eins ist
die bereits vollständig geschlossene rationale Linie. Damit sind alle
neun positiven nichtaxialen Small-W-Familien leer. Zusammen mit dem
negativen Abschluss gilt nun:

~~~text
Kein nichtaxialer Zielkandidat besitzt |W|<K.
~~~

Identitätsaudit `4096/4096`, sieben strikte Größenvergleiche, exakter
Readback von `1979980` orientierten E_lin-Restfasern und unabhängiges
Gegenreview sind grün. Die B=0-Achse und Large-W bleiben offen; kein
V204, `c_2` unbekannt und `15/35 = 42,9 %` unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_H_POSITIVE_NONAXIS_SMALL_W_D0_COMPLETE_COLLAPSE_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_h_positive_nonaxis_small_w_d0_complete_collapse_preflight_2026-07-22.json`.

## Post-V203 — q-Projektions-Tailkollaps im positiven Small-W-Zweig

Der Twistabstieg `2R_0=epsilon*y+aV` hat in Wahrheit keine u²-Freiheit:
Für die W-Linearform gilt ganz

~~~text
W(aV)=n*V_2,
W(2R_0-epsilon*y)=0,
~~~

also exakt `V_2=0`. Mit `z=V_0=2x-epsilon*y` und `V_1=2h` folgen

~~~text
q=ch,
p=2sz+h,
d_2=s*(2srz+(2r_H-y^2)h).
~~~

Damit ist `d_2=s*delta` mit `-3<=delta<=3`; für gerades y gilt sogar
`d_2=0`. Zusätzlich liefert die ganze Projektion

~~~text
(c^2A^2+cAB+B^2)q
=-c^2Bd_1+c(cA+B)d_2+B^2W.
~~~

Ihre strikte Dreiecksabschätzung erzwingt oberhalb neun expliziter
Schwellen zwischen `219539` und `381511` den Wert `q=0`. Dann folgen
`z=p=0`; ungerades y scheitert an `2x=epsilon*y`, gerades y am direkten
Quadratreadback `Q_0=r_H/4 in {-2,-1,1,2}`. Alle neun nichtaxialen
Familientails sind damit leer.

Ohne den E_lin-Paritätsfilter bleiben unter den Schwellen höchstens
`1469479` H. Zusammen mit dessen Ausschluss von `r_H=-7,1,9` sinkt der
positive Small-W-Rest auf höchstens

~~~text
989990 nichtaxiale H,
126718720 notwendige D-Kandidaten nach der Cross-k-128er-Kappe.
~~~

Beide Zahlen sind Oberkappen. Der exakte Restkanal ist
`2sr_Hz+(2r_H-y^2)h=delta` mit einem anschließenden
d₁-/d₀-Intervallschnitt und dreikoeffizientigem Quadratreadback.
Identitätsaudits `4096/4096`, alle neun Schwellennachweise und das
unabhängige Gegenreview sind grün. Der Large-W-Sektor bleibt offen;
kein V204, `c_2` unbekannt und `15/35 = 42,9 %` unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_H_POSITIVE_SMALL_W_Q_PROJECTION_TAIL_COLLAPSE_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_h_positive_small_w_q_projection_tail_collapse_preflight_2026-07-22.json`.

## Post-V203 — E_lin-Quadratgenerator und positiver Small-W-Kollaps

Auf jeder lokal W-akzeptierten nichtaxialen Faser sind die gemeinsame
W-Quadrat- und Linienkongruenz exakt äquivalent zu

~~~text
E_lin^2=c*g*j_0^3 mod n,
P*gcd(j_0,P) teilt E_lin,
P=product(ell|K: ell^2|J).
~~~

Mit `P_0=product(ell in S, ell notdivides j_0) ell` entstehen genau
`2^(6-|S|)` E_lin-Klassen modulo `M_E=n/P_0`. Im positiven Small-W-Zweig
bestimmt das feste Vorzeichen `W=epsilon*8s^2y` sogar eindeutig

~~~text
E_*=-epsilon*2s^2y^3/g.
~~~

Der exakte E_lin-Höhenschnitt liegt bei `y<=32634417`; der nächste Wert
überschreitet die Oberkappe bereits um
`932175690829258172366958038`, während der maximale Floorverlust weit
kleiner als die untere Randlücke ist. Der k-Rest schließt für ungerades y
die ganzen Familien `r_H=-7,1,9` aus. Übrig bleiben

~~~text
y gerade:   r_H in {-8,-4,4,8},
y ungerade: r_H in {-3,5},
k=0.
~~~

Nach Entfernung des einzelnen A-Achsenfalls sind dies exakt `97903249`
nichtaxiale H- beziehungsweise `195806498` orientierte W-Fasern, eine
Reduktion um `72334111`. In allen sechs Familien gilt `P_0=1`, also
`M_E=n`. Lokalaudit `4096/4096`, Familienaudit `4096/4096` und
unabhängiges Gegenreview sind grün. Der Claim gilt nur für das feste
positive Small-W-Vorzeichen; andere E_lin-Wurzeln können zu Large-W
gehören. Kein V204, `c_2` unbekannt und `15/35 = 42,9 %` unverändert.
Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_W_D2_E_SQUARE_POSITIVE_SMALL_W_COLLAPSE_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_w_d2_e_square_positive_small_w_collapse_preflight_2026-07-22.json`.

## Post-V203 — Small-W-Dichotomie und positiver Zehnfamilienabstieg

Für `H=g(A_0+B_0u)` und
`D/g=e_0+e_1u+ku^2=H_0R_0` gilt ganz

~~~text
N_0W=U_0e_0+U_1e_1+U_2k,
~~~

mit drei expliziten, nur von `A_0,B_0` abhängigen Koeffizienten. Daher
zertifiziert

~~~text
sum |U_i|floor(C_i/g)<|N_0|K
~~~

für jedes zu H gehörende D die strikte Schranke `|W|<K`. Dieses
H-only-Kriterium ist hinreichend, aber nicht notwendig.

Im tatsächlichen Small-W-Sektor wird
`W^2=c^3J mod K^2` zur ganzen Gleichung. Für `J<0` bleiben aus 16
CRT-Wurzeln exakt sechs J-Werte, 30 H und 60 W-orientierte Fasern. Die
direkte W-Hülle schließt 50, vier leere ganzzahlige x-Intervalle weitere
acht und der vollständige A=0-Achsenkollaps die letzten zwei Fasern.
Damit ist der gesamte negative Small-W-Zweig leer.

Für `J>0` schreibe `c=4s`, `s=1105562=2*521*1061`. Dann folgt exakt

~~~text
J=s*y^2,
W=±8s^2y,
1<=y<=37830525,
4H=r_H*a-y^2.
~~~

Je nach Parität von y bleiben fünf Werte

~~~text
y gerade:   r_H in {-8,-4,0,4,8},
y ungerade: r_H in {-7,-3,1,5,9}.
~~~

Dies sind `189152625` H-Werte, davon exakt `170237360` nichtaxial. Für
jeden verbleibenden Kandidaten gilt zusätzlich der exakte Abstieg

~~~text
2R_0=epsilon*y+aV,
(2S_0)^2=aV^2+2*epsilon*yV+r_H,
V_0=y mod 2,
V_1=V_2=0 mod 2.
~~~

Ein explizites lokal W-akzeptiertes H besitzt jedoch eine sichere
W-Hülle `5799027138309817068862>K`. Daher ist der Small-W-Weg nicht
uniform; der Large-W-/Near-cubic-Sektor bleibt offen. Identitätsaudit
`4096/4096`, vollständiger CRT-/Fasercensus und unabhängiges
Gegenreview sind grün. Kein V204, `c_2` unbekannt und
`15/35 = 42,9 %` unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_H_SMALL_W_DICHOTOMY_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_h_small_w_dichotomy_preflight_2026-07-22.json`.

## Post-V203 — vollständiger Ausschluss der äußeren Achse A=0

Der ältere H-Gitteraudit ließ nach seinem Schwanzkollaps noch
`0<|B|<=C_2=3959554` auf der Achse `H=Bu` offen. Dort gilt aus
`D=R_0H` sofort

~~~text
q=0,
R_0=x+pu,
|x|<=C_1/|B|,
|p|<=C_2/|B|.
~~~

Mit `t=cx-p` wird die vollständige a-Teilbarkeit zu

~~~text
t^2=cB mod K^2,
|t|<=cC_1+C_2=580009434341299287594<K.
~~~

Der negative B-Zweig liegt strikt zwischen den benachbarten Quadraten
`(K-1)^2` und `K^2` und ist leer. Für `B>0` folgt als ganze Gleichung

~~~text
t^2=cB.
~~~

Dann ist `r=p^2/c` ganz und der direkte Quadratreadback lautet exakt

~~~text
Q_0=(H+R_0^2)/a=x^2+r*u.
~~~

Für `S_0=y+vu+wu^2` geben die drei Quadratkoeffizienten

~~~text
y^2+2mvw=x^2,
2yv+mw^2=r,
v^2+2yw=0.
~~~

Bei `w=0` folgt `B=cx^2`, unvereinbar mit `0<B<=C_2<c`. Bei `w!=0` darf
`w>0` gewählt werden. Aus

~~~text
r=(mw^3-v^3)/w,
r<=3545271,
m-33124220^3=1961121623517929
~~~

folgt strikt `v>33124220w` und damit

~~~text
x^2>2407757036740633077790409400760>C_1^2,
~~~

im Widerspruch zur D-Kappe. Somit sind neu alle `7919108` Restwerte und
zusammen mit dem alten Schwanz sämtliche `21602752` nichtnulligen Werte
der Achse `A=0` ausgeschlossen. Zwei unabhängige Gegenreviews und ein
`4096/4096`-Ringaudit sind grün. Die B=0-Achse und die nichtaxiale
H-Menge bleiben offen; kein V204, `c_2` unbekannt und `15/35 = 42,9 %`
unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_H_A0_FULL_AXIS_COLLAPSE_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_h_a0_full_axis_collapse_preflight_2026-07-22.json`.

## Post-V203 — Cross-k-Integritätskollaps auf höchstens 128 Kandidaten pro H

Für ein festes lokal W-akzeptiertes nichtaxiales
`H=gH_0`, `H_0=A_0+B_0u`, `J!=0`, schreibe

~~~text
D/g=e_0+e_1u+ku^2=H_0R_0,
L=c*e_0-e_1,
E_lin=c^2*e_0-c*e_1+k=k+cL.
~~~

Der zyklische Quotient

~~~text
Z[u]/(A_0+B_0u) -> Z/|N_0|Z,
u |-> -A_0*B_0^(-1),
N_0=A_0^3+mB_0^3,
~~~

reduziert die drei Ganzheitskongruenzen auf genau eine. Mit
`j_0=B_0-cA_0` und `h=gcd(j_0,n)=gcd(j_0,N_0)` gilt exakt

~~~text
H_0 | e_0+e_1u+ku^2
iff h | E_lin.
~~~

Besteht dieser Test, bleibt genau eine Klasse

~~~text
e_0=e_int mod |N_0|/h.
~~~

Die übrigen beiden Adjungiertenkongruenzen folgen algebraisch, werden im
Verifier aber als unabhängige Readback-Assertions beibehalten. `E_lin` ist
eine ganze lineare Koordinate und ausdrücklich nicht das Zertifikatselement
`E_cert=S_0H in Z[u]`.

Für jede komprimierte W-Klasse `omega` modulo `M=n/P` gilt gemeinsam über
alle k

~~~text
E_lin=-c^(-1)j_0*omega mod M.
~~~

Nach dem Test `h|E_lin` trägt jeder E-Lift wegen
`|k|<=floor(C_2/g)<c` höchstens zwei k-Werte. Zwölf größenrelevante
S-Schichten wurden vollständig über

~~~text
66887 J-Werte,
326650 H-Werte,
5749568 omega-Klassen,
19001732 E_lin-Lifts
~~~

ausgezählt; keiner dieser Lifts besteht `h|E_lin`. Zwei weitere große
S-Schichten sind bereits lokal unmöglich. Für alle verbleibenden
S-Schichten liefert der allgemeine Grobterm sein eindeutiges Maximum bei
`S=leer`:

~~~text
# notwendige D-Kandidaten pro festem H, gemeinsam über alle k <= 128.
~~~

Die 128 sind eine uniforme Hüllkappe, keine erreichte oder scharfe
Punktzahl. Der Satz betrifft nur lokal W-akzeptierte nichtaxiale H mit
`J!=0` in der integralen Potenzbasis-Unterfamilie. Achsen, volle
Integralbasis und Nenner bleiben separat. Die äußere H-Menge ist weiterhin
zu groß; kein globaler Lauf, kein V204, `c_2` unbekannt und
`15/35 = 42,9 %` unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_W_D2_CROSS_K_INTEGRALITY_COLLAPSE_PREFLIGHT_2026-07-22.md`;
Datensatz:
`_data/abc_afb_frey_l3_post_v203_v167_w_d2_cross_k_integrality_collapse_preflight_2026-07-22.json`.

## Post-V203 — t-Projektion und E_lin-/W-Linien der W-/D₂-Fasern gekappt

Für `N_0=A_0^3+mB_0^3`, `j_0=B_0-cA_0`,
`lambda=cA_0+B_0` und
`Q=(cA_0)^2+cA_0B_0+B_0^2` gilt ganz

~~~text
c^3*N_0+j_0*Q=n*B_0^3.
~~~

Dies klassifiziert alle lokalen Primzweige von `gcd(N_0,M_J)` und den
Smith-Inhalt der Scherungsmatrix. Vier an allen sechs Primstellen lokal
akzeptierte Gegenbeispiele zeigen jedoch, dass weder dieser ggT noch
`gcd(lambda,M_J)` die t-Faser uniform schließt.

Der archimedische Weg ist stärker. Mit einer exakt geklammerten
64-Bit-Festkommakubikwurzel genügen für jeden der 10801376 möglichen
`b=|B_0|` genau drei benachbarte `a=|A_0|`-Kandidaten. Zwei vollständige
gegenläufige BigInt-Scans über je 32404128 Werte ergeben

~~~text
|N_0|>=1330520327679932.
~~~

Zwei weitere Vollscans maximieren die gekoppelte Ratio exakt:

~~~text
max (b*C_0+a*C_1)/|a^3-m*b^3|
=408380956049671978283927/14894837725874535
~~~

bei `(a,b)=(1556838368,47)`. Für jede feste lokal akzeptierte
nichtaxiale `(H,k)`-Faser folgt damit

~~~text
#t<=floor(2*408380956049671978283927
          /(g*14894837725874535))+1,
#candidates<=2^(6-|S|)*#t<=3509455040.
~~~

Der Ratio-Witness ist bei `g=1` selbst lokal nicht akzeptiert; behauptet
wird deshalb eine exakte uniforme Oberkappe für die akzeptierte Teilmenge,
kein dort scharf erreichtes Maximum.

Die lokale Akzeptanz wurde deshalb vollständig in die Oberhülle
eingebaut. Ein Randscan über 21602752 Werte beweist, dass außerhalb der
vier zentralen Nachbarn je b nicht einmal die reale g=9-Baseline erreicht
wird. Zwei gegenläufige Zentralscans über je 43205504 Werte reduzieren
auf 24 Rohwerte über Baseline, 20 primitive Paare, 294 zulässige
g-/Vorzeichentests und exakt fünf Akzeptanzen. Das eindeutige Maximum der
akzeptierten Oberhülle liegt bei

~~~text
(|A_0|,|B_0|,g)=(54930524374187,1658319,2),
J=485832803105402741390,
S=leer.
~~~

Die echten gefloorten D-Streifenradien liefern dort ebenfalls

~~~text
#t<=8053701,
#candidates<=64*8053701=515436864.
~~~

Dies ist die notwendige reine Ratio-Kappe, keine tatsächlich erreichte
Projektionspunktzahl und noch kein globaler Enumerator.

Zusätzlich gilt für die D-Koordinaten

~~~text
E_lin=c^2*e_0-c*e_1+k,
c*E_lin+j_0*W=n*B_0*q.
~~~

Mit `L=c*e_0-e_1` ist `E_lin=k+cL`. `E_lin` ist eine ganze lineare
Koordinate und nicht das Zertifikatselement `E_cert=S_0H in Z[u]`. Da
`2(cC_0+C_1)<M_J`, enthält jede W-Klasse höchstens eine L-Linie. Auf
dieser Linie entscheiden drei explizite lineare Kongruenzen die
R₀-Ganzheit; innerhalb derselben W-Klasse ist der exakte e₀-Schritt

~~~text
L_omega=|N_0|/gcd(j_0,P).
~~~

Der vollständige Census aller 64 S-Mengen liefert nach Ausschluss der
formal größten, aber modulo 269 unmöglichen Menge die uniforme notwendige
Hüllkappe

~~~text
#candidates per fixed (H,k)<=12976.
~~~

Sie wird nicht als tatsächlich erreichte Punktzahl behauptet. Ein exakter
Enumerator muss die Basispunkt-Existenz und zusätzlich
`W=0 mod gcd(j_0,P)` prüfen, weil das E_lin-Residuum genau dort W-Information
verliert. Die äußere H-/k-Menge bleibt zu groß. Kein globaler Lauf, kein V204;
`c_2` und `15/35 = 42,9 %` bleiben unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_W_D2_N0_RATIO_E_COMPRESSION_PREFLIGHT_2026-07-22.md`.

## Post-V203 — W-Kongruenz in jeder nichtaxialen D₂-Faser komprimiert

Für eine feste nichtaxiale Faser der äußeren H-Gitterreduktion gilt mit

~~~text
lambda=c*A_0+B_0,
mu=q_0-c*p_0
~~~

exakt

~~~text
W=c^2*x-lambda*t+mu,
W^2=c^3*J mod n.
~~~

Die lokale Wurzelzahl ist nicht immer 64. Wenn "v_ell(J)=1", ist die
Faser leer; wenn "ell^2|J", entstehen modulo "ell^2" genau ell
Rohwurzeln. Im gebundenen J-Intervall kann die Rohwurzelzahl deshalb
exakt 291008327536 erreichen. Diese Explosion ist jedoch rein
darstellungsbedingt: Für "ell^2|J" ist die Kongruenz exakt zu
"W=0 mod ell" äquivalent. Setzt man

~~~text
P_S=product(ell|K, ell^2|J),
M_J=n/P_S,
~~~

so bleiben nach CRT nur "2^(6-|S|)<=64" Klassen modulo "M_J". Jede
Klasse liefert die affine Bedingung

~~~text
x=c^(-2)*(lambda*t-mu+omega) mod M_J.
~~~

Die J-Kappe erzwingt

~~~text
M_J>=79019150827380903019237543345242.
~~~

Der zweite D-Streifen enthält bei festem t höchstens
262314295508211 ganzzahlige x-Werte und ist damit strikt kürzer als
jeder mögliche Modul "M_J". Pro komprimierter Klasse bleibt folglich
höchstens ein x-Kandidat, insgesamt höchstens 64 je t.

Mit "x=alpha*t+beta_omega+M_J*z" werden beide D-Streifen zu einem
affinen "(z,t)"-Gitter mit Determinante
"M_J*(A_0^3+m*B_0^3)". Die vollständige floor-/ceil-Zählformel und die
Bezout-Basisinvarianz sind dokumentiert. Drei unabhängige
4096-Fall-BigInt-Audits, der vollständige 64-Teilmengen-Audit und ein
zweistufiges read-only Gegenreview sind grün.

Dies beseitigte die Rohwurzelmaterialisierung und kappte jede einzelne
t-Scheibe exakt. Die damals noch offene Gesamtzahl der t-Werte ist durch
den vorstehenden N₀-/Ratio-Preflight inzwischen uniform begrenzt; die
äußeren H-/k-Fasern bleiben potenziell groß. Kein globaler Lauf, kein
V204; c_2 und "15/35 = 42,9 %" bleiben unverändert. Detail:
"_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_W_D2_AFFINE_FIBER_COMPRESSION_PREFLIGHT_2026-07-22.md".

## Post-V203 — äußere H-Gitterbox erstmals algebraisch reduziert

In der Potenzbasis-Normalform schreibe

```text
H=A+Bu,  R_0=x+pu+qu^2,
J=B-cA,  W=c^2x-cp+q.
```

Die drei bisherigen Adjungiertenteilbarkeiten für
`Q_0=(H+R_0^2)/a` sind exakt zu einer skalaren Kongruenz äquivalent:

```text
a | H+R_0^2  genau dann, wenn
W^2 = c^3J mod n_a,
n_a=K^2.
```

Die beiden Relationen `cq_0+q_1=n_aZ_1` und
`cq_1+q_2=n_aZ_2` sichern dabei, dass die einzelne dritte
Adjungiertenkoordinate tatsächlich alle drei Teilbarkeiten erzwingt.
Aus den Höhenkappen folgt

```text
|J|<=1582223599955362650120<K=1772895524299677998337
```

und für jedes feste J existieren höchstens fünf mögliche A-Werte. In
einem vollständigen Restklassensystem modulo `n_a` bleiben exakt
`40588860455176272450122454154042526588416` Quadratrestklassen,
entsprechend Dichte `0,012913399033991956`. Diese vollständige
Moduldichte wird nicht als Gleichverteilung im kurzen J-Intervall
missverstanden.

Die gesamte Nullfaser `J=0` besitzt wegen der B-Kappe nur
`H in {±a,±2a}`. Hier folgt zunächst `K|W`. Eine exakte Identität für
`T=aR_0=D/h` und die D-Kappen geben aber bereits
`|W|<=580009434341303247148<K`, also `W=0`. Erst danach folgt über
die drei Adjungiertenzähler `a|R_0`. Mit `R_0=aU` wäre für `U!=0`
die Norm von `D=h a^2U` mindestens `n_a^2`, während die vollständige
D-Box sie strikt kleiner als `n_a^2` hält. Daher ist `R_0=D=0` und das
relative Polynom reduzibel. Es wurde weder eine UFD-Annahme noch ein
unzulässiger Schluss aus `a|R_0^2` verwendet.

Für `g=gcd(|A|,|B|)`, `A=gA_0`, `B=gB_0` zerfällt die dritte
D-Koordinate in

```text
d_2=g(B_0p+A_0q),
|k=d_2/g|<=floor(3959554/g).
```

Nach einer Bezout-Lösung sind alle `(p,q)` durch einen Parameter t
gegeben. Die beiden übrigen D-Kappen werden zwei exakte lineare Streifen
in `(x,t)` mit Determinante `A_0^3+mB_0^3!=0`. Für
`g>3959554` bleibt sogar nur `k=0`. Damit ist die R_0-Suche pro H nicht
mehr eine rohe dreidimensionale Box.

Vier Randbereiche sind zusätzlich vollständig geschlossen:

- `H=1` scheitert bereits modulo drei an `W^2=-c^4`;
- für `H=-1` liegen unter der D-bedingten W-Kappe nur die beiden
  CRT-Wurzeln `W=±c^2`; der verbleibende Einparameterfall scheitert an
  einer strikten Quadratlücke der Norm;
- auf `A=0` bleiben nur `0<|B|<=3959554`, womit `13.683.644` äußere
  B-Werte ausgeschlossen sind;
- auf `B=0` bleiben nur `0<|A|<=131157147754105`, womit
  `453.260.045.847.296` äußere A-Werte ausgeschlossen sind.

Die Kongruenz und die ggT-Faserung bestanden je `4096/4096`
BigInt-Fälle; alle 64 CRT-Wurzeln und sämtliche Kappen wurden exakt
gelesen. Ein unabhängiger adversarialer Gegenprüfer bestätigte alle sechs
Ableitungen. Die verbleibende nichtaxiale H-Menge ist weiterhin zu groß;
kein globaler Lauf wurde gestartet. Kein V204; `c_2` und
`15/35 = 42,9 %` bleiben unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_H_OUTER_GRID_REDUCTION_PREFLIGHT_2026-07-22.md`.

## Post-V203 — der H/D/E-Vertrag macht den Quadratreadback exakt

In der endlichen Potenzbasis-Normalform bleibt die bereits verwendete
Notation fest:

```text
H=aS_0^2-R_0^2=A+Bu,
D=R_0H,
E=S_0H.
```

Für `H!=0` ist die multiplizierte Gleichung

```text
D^2+H^3=aE^2
```

zusammen mit den beiden Elementteilbarkeiten `H|D` und `H|E` exakt
äquivalent zum ursprünglichen Readback. Es entsteht keine
Principalitäts- oder UFD-Annahme: Die Aussage betrifft ausschließlich
Elementteilbarkeit im fest gewählten Order `Z[u]`.

Der bisher offene Test, ob
`Q_0=(H+R_0^2)/a` ein Quadrat ist, besitzt nun einen vollständigen
konstant großen Algorithmus. Die multiplizierte H/D/E-Gleichung bleibt
als unabhängiges Zertifikat, ist aber wegen möglicher gemeinsamer Teiler
von `a` und `H` nicht der primäre Teilbarkeitstest. Aus
`T_Q=Tr(Q_0)`, `Sigma_Q=e_2(Q_0)` und `N_Q=Norm(Q_0)` folgt für die
vorzeichenbehaftete Norm `n=Norm(S_0)` und `t=Tr(S_0)` die Quartik

```text
(t^2-T_Q)^2-8nt-4Sigma_Q=0.
```

Beide Vorzeichen von `sqrt(N_Q)` und je höchstens vier ganzzahlige
Nullstellen liefern höchstens acht Kandidaten. Für nicht rationales `Q_0`
ist

```text
S_0=(tQ_0+n)/(Q_0+(t^2-T_Q)/2).
```

Exakte `Z[u]`-Mitgliedschaft, `S_0^2=Q_0` und `S_0!=0` schließen
den Readback fail-closed. Rationale Quadrate und alle Nullfälle sind
separat vollständig behandelt. Zusätzlich akzeptiert ein lokaler
Quadratfilter bei `H!=0 mod P` exakt
`(Q_P+1+chi_P(-H)-chi_P(a))/2` R_0-Restklassen und wirkt damit
asymptotisch wie eine Halbierung. Für `P|H` bleiben bei trägem `a`
nur die Nullrestklasse und bei quadratischem `a` alle Restklassen.

Der algebraische Engpass ist damit geschlossen, der ökonomische nicht:
Die äußere H-Box enthält ungefähr `1,55*10^22` Werte, und das rohe
H/D-Produkt ungefähr `2,79*10^65` Paare. Für festes `H` soll daher
direkt das dreidimensionale `R_0`-Gitter unter den linearen D-Kappen
enumeriert werden; eine globale Ausführung ist ohne stärkere
H-Erzeugung weiterhin nicht gerechtfertigt. BigInt-Audits und ein
unabhängiger adversarialer Gegencheck sind grün. Kein Feldlauf, kein
V204; `c_2` und `15/35 = 42,9 %` bleiben unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_HD_SQUARE_ROOT_CANDIDATE_GENERATOR_PREFLIGHT_2026-07-22.md`.

## Post-V203 — rationale Spiegeloberfläche korrigiert die V167-Barriere

Für die depressiven Koeffizienten

`U=3a_2-a_1^2`, `V=27a_3-9a_1a_2+2a_1^3`

und `W=9y` hatte der Spiegelnormaudit exakt

`V^2-aW^2=-4U^3`

gewonnen. Der dort anschließend betrachtete Ideal-Kubusabstieg benötigt
Klassen- und Einheiteninformationen. Ein unabhängiger adversarialer
Gegencheck falsifiziert nun die zu starke Übertragung dieser Barriere auf
die gesamte rationale Fläche: Auf `U!=0` gilt der exakte Isomorphismus

```text
U=a*s^2-r^2, V=2rU, W=2sU,
r=V/(2U), s=W/(2U).
```

Für ein separables kubisches Polynom ist zusätzlich genau `s!=0`
erforderlich. Bei fester Spur folgen

```text
a_2=(a*s^2-r^2+a_1^2)/3,
a_3=((2r+3a_1)(a*s^2-r^2)+a_1^3)/27.
```

Damit sind die Ganzheitskongruenzen, das kanonische Nennerideal und die
lokalen `p/q`-Indexbedingungen direkt im Parameterraum formulierbar.
Generische träge Nennerstellen sind ausgeschlossen; an zerfallenden
Stellen bleiben zwei Hensel-Zweige. Die Martinet-Grenze liefert bereits
eine explizite endliche Nennernormkappe, diese hat jedoch 113
Dezimalstellen und ist nicht ausführbar.

Der neue positive Befund ist ein echter klassendatenunabhängiger Bypass
auf Flächenebene. Nicht gelöst ist die vollständige ganzzahlige
`(r,s)`-Enumeration mit gekoppelter Höhe, Nennern, elf lokalen Zielen,
Irreduzibilität, Maximalordnung und Entdoppelung. `12.288` exakte
BigInt-Direktchecks bestanden ohne Abweichung. Kein Feld wurde gezählt,
kein V204 geöffnet und `c_2` sowie `15/35 = 42,9 %` bleiben
unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_RATIONAL_MIRROR_SURFACE_PARAMETRIZATION_PREFLIGHT_2026-07-21.md`.

## Post-V203 — endliche Potenzbasis-Normalform für `3Z[u]^2`

Die rationale Ebene lässt sich auf das sechskoordinatige Untergitter

```text
r=3R_0, s=3S_0,
R_0,S_0 in Z[u]
```

erweitern. Für `H=aS_0^2-R_0^2=A+Bu+Cu^2` ist die archimedische Form
diagonal:

```text
h(a_2)=27(A^2+B^2m^(2/3)+C^2m^(4/3)).
```

Die sichere Martinet-Schranke erzwingt wegen
`2187m*33124220>P^2` theorem-level

```text
C=0,
|A|<=357787170677753,
|B|<=10801376.
```

Für `D=R_0H=D_0+D_1u+D_2u^2` liefert die `a_3`-Höhe zusätzlich

```text
|D_0|<=4344478216779495420921,
|D_1|<=131157147754105,
|D_2|<=3959554.
```

Die gekappte Normalform ist wirklich endlich. Für
`N=Norm(A+Bu)=A^3+mB^3` besitzt `R_0=D/H` drei explizite
Potenzbasiszähler; `R_0 in Z[u]` gilt genau dann, wenn `N` alle drei
teilt. Anschließend bleibt der exakte Test, ob
`(H+R_0^2)/a` ein nichtnulliges Quadrat `S_0^2` in `Z[u]` ist.
Die resultierende Box ist noch groß und wurde nicht ausgeführt.

Vier einzeln definierte dreidimensionale Achsen, auf denen nur eine
zusätzliche `u`- oder `u^2`-Koordinate in `R_0` oder `S_0`
auftritt, kollabieren vollständig auf die bereits ausgeschlossene
rationale `Z^2`-Ebene. Simultane Koordinaten können sich dagegen in
der gekoppelten Gleichung `C=0` aufheben und bleiben offen.

Allgemeiner Audit `16.384/16.384`, Achsenaudit
`49.152/49.152`, adversariales Review grün. Die volle Integralbasis
mit `(1+u+u^2)/3`, Nenner und andere Spurklassen sind nicht erfasst.
Kein Lauf, kein V204; `c_2` und `15/35 = 42,9 %` bleiben
unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_POWER_BASIS_COORDINATE_NORMAL_FORM_PREFLIGHT_2026-07-22.md`.

## Post-V203 — Inhalt macht den Potenzbasisfilter idealtheoretisch schärfer

Für `G=(R_0,S_0)` als `O_R`-Ideal gilt ohne
Principalitätsannahme

~~~text
J=(H)*G^(-2) ganz,
v_P(H)=2g_P+3k_P  für P nicht über 2a.
~~~

Der erste Term ist der gemeinsame Inhalt, der zweite kommt aus der
strikten V167-Kummerklasse

~~~text
kappa=(R_0+S_0*sqrt(a))/(R_0-S_0*sqrt(a)).
~~~

Damit ist `J` außerhalb `2a` ein Kubusideal. Für die rationale Norm
`A^3+mB^3` folgt außerhalb
`T={2,3,13,269,547,4569259,67613459}`: Ein Primexponent eins ist
unmöglich. Die `T`-abgestrippte Norm ist also squarefull; ist eine
rationale Primzahl in `R` inert, sind nur null oder durch drei teilbare
Exponenten ab sechs möglich.

Noch stärker kann der Inhalt aus der endlichen `H,D`-Normalform lokal
vor dem Quadrat-Test rekonstruiert werden. Für

~~~text
h=v_P(H), delta=v_P(D), rho=delta-h
~~~

gilt bei jedem gültigen Kandidaten

~~~text
g_P=min(rho,floor(h/2)),
h-2g_P congruent 0 mod 3.
~~~

Im ideal-primitiven Stratum `G=O_R` entstehen exakt `3^7=2187`
notwendige Gleichungen `A^3+mB^3=t z^3`. Sie sind nicht hinreichend,
weil die rationale Norm Primidealzuordnung und lokale
Einheiten-Kubusklassen vergisst. Der Bewertungs-/Mutationsaudit und ein
frisches adversariales Review sind grün. Es wurde keine Kandidatenbox
ausgeführt; kein V204, `c_2` und `15/35 = 42,9 %` bleiben
unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_CONTENT_SENSITIVE_STRICT_KUMMER_NORM_FILTER_PREFLIGHT_2026-07-22.md`.

## Post-V203 — Primzahlpotenzsieb lokal exakt, global wirtschaftlich negativ

Für `F(A,B)=A^3+mB^3` und
`k_ell=#{x mod ell:x^3=-m}` sind die lokalen Vorfilter exakt
zählbar:

~~~text
S_2(ell)=ell^4-k_ell*ell*(ell-1)^2,
S_3(ell)=ell^6-k_ell*ell^2*(ell-1)^2*(ell+1).
~~~

`S_2` zählt den squarefull-Test modulo `ell^2`, `S_3` den sicheren
trunkierten primitiven Test „Normeinheit oder durch `ell^3` teilbar“.
Der Ursprung ist singulär; deshalb entscheidet `S_3` noch nicht die
volle Bewertung modulo drei. Exakt wird dies on-the-fly über

~~~text
F(ell A,ell B)=ell^3F(A,B)
~~~

und danach über die eindeutige Henselwurzel jeder glatten Nullrichtung
aufgelöst.

Die globale Dichtebilanz schließt den reinen CRT-Weg negativ. Die
`A/B`-Box besitzt exakt `15458375749440702910771` Paare. Alle
geeigneten Primzahlen bis eine Million lassen beim squarefull-Filter noch
den Anteil `0,1855971983`, also ungefähr `2,8690*10^21` Paare.
Der zugehörige CRT-Modul hätte rund `867.250` Dezimalstellen. Der
trunkierte primitive Filter ist mit Faktor `5,6710` kaum stärker und
benötigte rund `1.300.875` Modulstellen.

Direkte Kleinstprim-Aufzählungen und ein frisches adversariales Review
bestätigen Formeln, Hensel-Fälle und Claim-Grenze. Die Normfilter bleiben
notwendige on-the-fly-Postchecks. Der nächste Kandidatengenerator muss
`D/H` und den `S_0`-Quadrattest koppeln. Kein Lauf, kein V204;
`c_2` und `15/35 = 42,9 %` bleiben unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_PRIME_POWER_NORM_SIEVE_ECONOMICS_PREFLIGHT_2026-07-22.md`.

## Post-V203 — rationale Ganzzahlenebene kollabiert auf die ausgeschlossenen Linien

Der Linienscheibenabschluss lässt sich ohne neuen Großscan wesentlich
verstärken. Auf der gesamten rationalen Untergitterebene

```text
a_1=0, r=3x, s=3y, x,y in Z
```

gilt mit `H=ay^2-x^2`

```text
h(a_2)=27((y^2-x^2)^2+c^2y^4m^(2/3)).
```

Jeder echte Martinet-Erzeuger erfüllt
`h(a_2)<=C^2<=(P/9)^2`. Schon der positive zweite Summand liefert
notwendig

```text
2187c^2y^4m^(2/3)<=P^2.
```

Aus `33124220^3<m` folgt für `|y|>=2` die strikte Untergrenze

```text
2187*16*c^2*33124220^2
=750838053103310183812715457331200
>P^2
=270872671505368456905586528755600.
```

Also ist `|y|>=2` unmöglich. `y=0` hätte Diskriminante null; für
separable Ziele bleibt exakt `|y|=1`, also `s=±3`.

Beide Vorzeichen liefern dasselbe Koeffizientenpolynom; nur
Diskriminantenwurzel und `W` wechseln das Vorzeichen. Der bereits
doppelt verifizierte Linienscan schließt deshalb die ganze sichere
Martinet-`Z^2`-Superscheibe aus. Sie enthält `61.901.586`
Parameterpaare, davon `20.633.862` q-index-zulässig, aber nur
`30.950.793` beziehungsweise `10.316.931` verschiedene
Koeffizientenpolynome. Der einzige Normtreffer bleibt `x=0` mit dem
reduziblen Polynom `X(X^2+3a)`.

Ein neuer Audit prüfte `16.384/16.384` Ebenenidentitäten. Das frische
adversariale Review bestätigt den Höhenkollaps und begrenzt ihn
ausdrücklich auf `r,s in 3Z`. Ein zusätzlicher endlicher
Restklassencheck an allen `1.122` geeigneten Primzahlen bis `20.000`
verwarf keine der `2.187` kubusfreien Twistklassen; ein größerer
rationaler `Z^2`-Siebscan ist daher nicht der nächste Hebel.

Offen bleiben allgemeine `O_R^2`-Parameter, Nenner und andere
Spurklassen. Kein Projekt-Skript oder Zahlkörperjob lief; PNEW, Queue,
V182 und V184 blieben unangetastet. Kein V204; `c_2` und
`15/35 = 42,9 %` bleiben unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_RATIONAL_INTEGER_PLANE_HEIGHT_COLLAPSE_PREFLIGHT_2026-07-22.md`.

## Post-V203 — erste vollständige integrale Liniensuperscheibe negativ geschlossen

In der Spurklasse `a_1=0` wurde die explizite Linie

```text
r=3n, s=3, H=a-n^2
```

vollständig unter der sicheren Martinet-Koeffizientenschranke geprüft.
Exakt gelten

```text
f_n(X)=X^3+3H*X+2nH,
Disc(f_n)=d(6H)^2.
```

Die kubierten Höhenvergleiche ergeben ohne Fließkommaarithmetik
`|n|<=15.475.396`. Am ausgezeichneten `q|3` ist
`i_q=3` für `3∤n` und `i_q=4` für `3|n`; in der tiefen
Spurklasse bleiben daher exakt `10.316.931` signierte
q-index-zulässige Parameter.

Für die Cardano-Radikande gilt mit
`gamma=3(n+sqrt(a))`

```text
A=(-V+W*sqrt(a))/2=gamma*tau(gamma)^2,
[A]=[(n+sqrt(a))/(n-sqrt(a))].
```

Bei einem irreduziblen strikten Zielfeld repräsentiert diese Klasse bis
auf Inversion die in V167 abgestiegene Spiegel-Kummerklasse. Deren
Striktheit erzwingt, dass das Ideal `(a-n^2)` außerhalb von `2a`
ein Kubusideal ist. Daher muss

```text
Norm(a-n^2)=c^3m-(n^2-1)^3
```

nach Entfernung der Primzahlen
`T={2,3,13,269,547,4569259,67613459}` ein ganzzahliger Kubus sein.
Äquivalent bleiben nur `3^7=2187` kubusfreie diagonale Twists
`X^3+t z^3=c^3m` mit `X=n^2-1`.

Zwei vollständige exakte Scans des nichtnegativen Bereichs nutzten
disjunkte Mengen von je acht sicheren Hilfsprimzahlen. Der Primärweg ließ
`755`, der unabhängige Weg `834` Vorfiltersurvivoren. Nach exaktem
T-Abstrippen und zwei Kubikwurzelwegen blieb jeweils nur `n=0`; dort ist
`f_0=X(X^2+3a)` reduzibel. Der unabhängige Kubikwurzelweg hatte
anfangs einen Randfehler bei `1`; explizite Randtests entdeckten ihn,
und der vollständige zweite Scan wurde nach der Korrektur neu ausgeführt.

Damit ist die **beschränkte q-index-zulässige Liniensuperscheibe** exakt
negativ geschlossen. Nicht geschlossen sind die unbeschränkte Linie, ein
vollständiger q-lokaler Targettest oder der übrige `(r,s)`-Raum.
`12.288/12.288` Algebraidentitäten, je `4096/4096` positive und
negative Mutationsfälle sowie ein frisches adversariales Review sind
grün. Kein Projekt-Skript oder Zahlkörperjob lief; PNEW, Queue, V182 und
V184 blieben unangetastet. Kein V204; `c_2` und
`15/35 = 42,9 %` bleiben unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_INTEGRAL_LINE_SLICE_STRICT_KUMMER_CUBE_SIEVE_PREFLIGHT_2026-07-21.md`.

## Post-V203 — strikter Cohen–Morras-Resolventenweg ist kein BNF-Bypass

Cohen–Morras Fall (5) parametrisiert die strikten kubischen
Resolventenfelder am Anker durch den lokalen Kummer-/Selmerraum modulo
Inversion. Im Leiter-eins-Fall gibt es keine nichttrivialen
Ramifikationsidealparameter; die S‑Zerlegungsbedingungen schneiden genau
den bereits in V139 definierten strikten Raum aus.

V167/V168 identifizieren seine Dimension mit `c_2`. Daher gilt exakt

`N_str=(3^c_2-1)/2`.

Die Parametrisierung liefert ohne neue globale Klasseninformation noch
keinen Wert. Morras vollständiger expliziter Binärkubikformenalgorithmus
setzt einen imaginär-quadratischen Grundkörper der Klassenzahl eins voraus;
der kubische Körper `R` erfüllt dies nicht. Ein PARI-Ray-Class-Weg ist
ebenfalls kein BNF-Bypass, weil `bnr` eine `bnf` samt Klassen- und
Einheitendaten enthält.

Der strikte Cohen–Morras-Enumerationspunkt bleibt deshalb ohne neue
Klasseninformation offen. Dies schließt den oben beschriebenen
klassendatenunabhängigen `(r,s)`-Bypass der rationalen Normfläche nicht
aus; dieser löst seinerseits die ganzzahlige Höhen-/Nennerenumeration noch
nicht. Kein V204; `c_2`, V182/V184 und `15/35 = 42,9 %` bleiben
unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_RELATIVE_CUBIC_ENUMERATION_BYPASS_AUDIT_2026-07-21.md`.

## Post-V203 — Martinet liefert eine endliche relative, noch nicht praktikable Suche

Der naheliegende absolute Hunter-Weg über Grad-9-Polynome ist am Anker
nicht vollständig: Jedes gesuchte `T` enthält den kubischen Unterkörper
`R`, und Hunters garantiertes kurzes Element kann in diesem Unterkörper
liegen. Das zugehörige Minimalpolynom hätte dann nur Grad drei.

Martinets relativer Satz behebt genau diesen Defekt. Für
`[R:Q]=[T:R]=3` existiert ein `alpha in O_T \ O_R`; wegen des primen
Relativgrades erzeugt es `T/R`. Mit der expliziten Integralbasis
`{1,u,(1+u+u^2)/3}` gibt es modulo `3O_R` und Vorzeichen genau 14
Spurklassen. Für das relative Polynom

`X^3+a_1X^2+a_2X+a_3`

folgen endliche Minkowski-Ellipsoide

`h(a_2)<=C^2` und `h(a_3)<=C^3/27`, sicher mit

`C<=1203878598787158179735209385413/9`.

Damit ist die bisher fehlende mathematische Finitäts- und
Vollständigkeitsgrenze vorhanden. Die konservative Rechteckbox umfasst
aber ungefähr `4,52*10^173` Tupel. Die beiden folgenden Preflights liefern
inzwischen die frühen lokalen `q`-/S-Targets, schließen den q-Postcheck und
zeigen, dass Fincke–Pohst auf den ungekoppelten Ellipsoiden nicht genügt.
Der nachfolgende rationale Flächenpreflight schließt die
Diskriminanten-/Resolventenkopplung algebraisch. Ein praktischer
V167-Enumerator benötigt nun ihre gekoppelte `(r,s)`-Höhen- und
Nennerreduktion, übrige lokale Postchecks, Maximalordnungsprüfung und
Isomorphieentdoppelung. Kein Feld wurde gesucht oder gezählt; kein V204
und keine Änderung von `c_2` oder `15/35`. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_HUNTER_MARTINET_FINITE_RELATIVE_BOUND_AUDIT_2026-07-21.md`.

## Post-V203 — alle elf lokalen V167-Ziele exakt, rohe Enumeration weiter zu groß

Der vollständige V168-Support zerfällt über `R` in exakt elf Stellen. Die
strikte lokale V139-Bedingung und die in V165 eingefrorene
Resolventenquadratklasse ergeben vier gespaltene Zielalgebren `R_v^3`,
sechs Ziele `R_v×M_v` mit unverzweigt-quadratischem `M_v/R_v` und am
ausgezeichneten `q|3` ein verzweigt-quadratisches Ziel. Über drei gilt in
der Integralbasis `(1,u,w)` exakt

```text
3O_R=p*q^2,
p=(3,u-1,w-1), HNF=[[3,2,2],[0,1,0],[0,0,1]],
q=(3,u-1,w),   HNF=[[3,2,0],[0,1,0],[0,0,1]].
```

Die erststufigen notwendigen Restklassenfilter sind damit vollständig
bestimmt. Ihr gemeinsamer Reduktionsfaktor beträgt nur ungefähr
`64.421`. Alle 14 normierten Martinet-Spurklassen müssen erhalten bleiben:
Der naheliegende `q`-Filter `x+y≠0 mod 3` wäre nur nach einem zusätzlichen
lokalen Index-null-Nachweis vollständigkeitsneutral, weil ein beliebiger
Martinet-Erzeuger lokal einen nichtmaximalen Potenzorden erzeugen kann.

Die spurklassenspezifischen Schranken trennen fünf kleinere Klassen mit
`z=0` und neun große Klassen mit `z≠0`. Nach allen erststufigen lokalen
Filtern bleiben in den kleineren Klassen rohe Boxen von ungefähr
`10^63,80` bis `10^65,32`, in den großen ungefähr `10^167,70`. Damit ist
der lokale Zielvertrag geschlossen, aber eine rohe Koeffizientenbox als
praktischer V168-Bypass falsifiziert. Der folgende q-Index-/Fincke-Audit
schließt den q-Postcheck und zeigt, dass Fincke–Pohst auf den ungekoppelten
Ellipsoiden nicht genügt. Der spätere rationale Flächenpreflight schließt
die nichtlineare Diskriminanten-/Resolventenkopplung algebraisch; offen
bleiben ihre ausführbare `(r,s)`-Höhen-/Nennerreduktion, übrige lokale
Postchecks, Maximalordnungsprüfung und Isomorphieentdoppelung.

Es wurde kein Feldlauf gestartet. `c_2=delta_(1,1)` bleibt unbekannt; kein
V204 und keine Änderung von V182/V184 oder `15/35 = 42,9 %`. Details:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_MARTINET_11_LOCAL_TARGET_PREFLIGHT_2026-07-21.md`
und
`_data/abc_afb_frey_l3_post_v203_v167_martinet_local_targets_preflight_2026-07-21.json`.

## Post-V203 — q-Index endlich geschlossen, Fincke–Pohst allein unzureichend

Am zahm verzweigten `q|3` besitzt jedes lokale Ziel die Form
`R_q×M_q`. Mit `pi=w`, `epsilon=d/w^3` und
`varpi=sqrt(d)/w` gilt `varpi^2=epsilon*pi`. Für

```text
alpha=(a,s+t*varpi)
```

ist die Determinante der lokalen Potenzbasis exakt

```text
t*((a-s)^2-t^2*epsilon*pi).
```

Damit folgt `v_q(Disc(f))=1+2i_q`. Der Spurrest unterscheidet die
Indexäste: Bei Spurrest ungleich null sind alle `i_q>=0` möglich; bei
Spurrest null fallen null und zwei fort. Die Verfeinerung modulo `q^2`
schließt in den zwei tieferen Spurklassen zusätzlich drei und fünf aus.
Die Martinet-Grenzen setzen klassenweise `i_q<=138`, `140` oder `269`;
insgesamt bleiben `3.117` endliche Spur-/Indexstrata.

Für einen Kandidaten genügt danach ein endlicher exakter lokaler Test:
`N=v_q(Disc(f))+1=2i_q+2<=540`. Eine monische
Grad-`(1,2)`-Faktorisierung modulo `q^N` hebt nach Deißler auch bei
nichtteilerfremden Restfaktoren eindeutig; der quadratische Lift muss
anschließend die Quadratklasse `epsilon*pi` besitzen. Der Satz liefert
keinen Faktorisierungsseed, weshalb die modulare Faktorisierung vollständig
enumeriert oder zertifiziert berechnet werden muss.

Die globale Ressourcenbilanz bleibt negativ. Die Spurform hat exakt
`det(h)=|d_R|`. Das Produkt der zwei Fincke–Pohst-Ellipsoidvolumina liegt
nur `0,56` bis `0,65` Zehnerordnungen unter der bisherigen Rechteckbox.
Rigorose eingeschriebene Gitterboxen enthalten vor nichtlinearer Kopplung
bereits mindestens `10^67,050` beziehungsweise `10^171,077`
`(a_2,a_3)`-Paare. Eine vollständige Vorauflistung der elf lokalen
CRT-Ziele hätte pro Spurklasse ungefähr `10^78,48` Kosets; wirtschaftlich
vorauflösbar sind nur die `270` Kosets an den Orten über zwei und drei.

Der `q`-Postcheck ist damit positiv geschlossen, Fincke–Pohst allein aber
negativ. Die im Folgeaudit exakt parametrisierte Bedingung
`Disc(f)/d` ist ein Quadrat in `R` wird tatsächlich vor dem
kartesischen Koeffizientenprodukt eingesetzt; offen ist nun ihre
ausführbare ganzzahlige `(r,s)`-Enumeration.
Kein Feldlauf, kein V204 und keine Änderung von `c_2`, V182/V184 oder
`15/35 = 42,9 %`. Details:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_TAME_Q_INDEX_FINCKE_POHST_PREFLIGHT_2026-07-21.md`
und
`_data/abc_afb_frey_l3_post_v203_v167_tame_q_index_fincke_preflight_2026-07-21.json`.

## Post-V203 — Diskriminante als exakter Spiegelkörper-Normfilter

Für

```text
U=3*a_2-a_1^2,
V=27*a_3-9*a_1*a_2+2*a_1^3
```

gilt die exakte kubische Diskriminantenidentität

```text
27*Disc(f)=-(4*U^3+V^2).
```

Mit `a=1+4422248u`, `d=-3a` und dem bereits in V167
identifizierten Spiegelkörper `B=R(sqrt(a))` wird die Bedingung
`Disc(f)=d*y^2` zu

```text
Norm_(B/R)(V+9*y*sqrt(a))=-4*U^3.                    (1)
```

Die zu `a_2,a_3 in O_R` äquivalenten Kongruenzen lauten

```text
U ≡ -a_1^2                 mod 3*O_R,
V ≡ -3*a_1*U-a_1^3        mod 27*O_R.
```

Eine wesentliche Integrabilitätsnuance ist jetzt ausdrücklich gebunden.
Aus `(d)=K^2q` und
`(Disc(f))=qJ^2` folgt `(y)=J K^(-1)`. Der Koeffizient
`y` kann daher gebrochen sein. Trotzdem ist
`Xi=V+9y sqrt(a)` ganz, denn
`(9y sqrt(a))^2=-27 Disc(f)` liegt in `O_R`.

Für einen separablen Kandidaten ist `U≠0`. Aus (1) folgt

```text
Norm_(B/R)(Xi/(2U))=-U.
```

Umgekehrt erzeugt jede Normdarstellung `Norm(gamma)=-U` durch
`2gamma^3` eine Lösung der baren Gleichung (1). Da `B/R` zyklisch
quadratisch ist, entscheidet der Hasse-Normsatz die bare Lösbarkeit durch
lokale Normbedingungen. Das ist ein echter BNF-freier `U`-Nur-Filter:
An unramifiziert trägen Stellen muss `v(U)` gerade sein, an den zahm
verzweigten Stellen `p,q` über drei gilt eine Restbedingung für den
Einheitenteil; dyadische Stellen benötigen einen eigenen Test.

Noch ist nicht gemessen, wie stark dieser Filter auf den 14 affinen
`U`-Gittern wirkt. Vor Filtern enthalten die rigoros eingeschriebenen
Einseitengitter bereits mindestens `10^23,129` beziehungsweise
`10^64,767` Kandidaten. Außerdem hat die relative
Norm-eins-Einheitengruppe Rang zwei; selbst für ein lösbares `U` fehlen
eine vollständige Twist-/Einheitenreduktion, die `V`-Kongruenz, Höhe,
Maximalordnung, übrige lokale Postchecks und Entdoppelung.

Der nachfolgende Hasse-Norm-Siebpreflight quantifiziert diese Restdichte
und verwirft die kleine lokale Vorauflistung als Großlaufbasis. Der
anschließende rationale Flächenpreflight ersetzt die
Twist-/Norm-eins-Enumeration auf der gesamten Fläche durch den exakten
`(r,s)`-Isomorphismus. Offen bleibt dessen ganzzahlige
Höhen-/Nennerreduktion; für eine fest vorgegebene `U`-Faser bleiben
Hasse-Test und Norm-eins-Struktur weiterhin korrekt.
Kein Feld wurde gezählt; `c_2=delta_(1,1)` bleibt unbekannt, kein V204
und keine Änderung von V182/V184 oder `15/35 = 42,9 %`. Details:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_DISCRIMINANT_MIRROR_NORM_COUPLING_PREFLIGHT_2026-07-21.md`
und
`_data/abc_afb_frey_l3_post_v203_v167_discriminant_mirror_norm_coupling_preflight_2026-07-21.json`.

## Post-V203 — Hasse-Norm-Sieb exakt, aber als Vorauflistung zu schwach

Der Spiegelkörper `B/R` zerfällt an neun der elf bereits vorhandenen
lokalen Zielstellen. Nur `p,q|3` sind zahm verzweigt. Für eine feste
Spurklasse ist der lokale Hasse-Normfilter dort vollständig explizit:
Ist der jeweilige Spurrest von `a_1` ungleich null, so ist
`-U≡a_1^2` automatisch eine Norm. Bei Spurrest null durchläuft `U`
das gesamte Ideal `pO_p` beziehungsweise `q^2O_q`, von dem genau die
Hälfte lokale Normen sind. Unter den 14 Spurklassen entstehen damit sechs
Faktoren `1`, sechs Faktoren `1/2` und zwei Faktoren `1/4`.

Außerhalb der Stütze wurden die 40 kleinsten unramifiziert trägen
Hilfsprimideale doppelt unabhängig klassifiziert. Ihre Normen reichen von
5 bis 313. Für eine träge Stelle der Norm `Q` muss `v(U)` gerade sein;
der lokale Haaranteil ist `Q/(Q+1)`. Das exakte Produkt der 40
Überlebensanteile beträgt

```text
0,4888775599596464...
```

und reduziert nur um `2,0455019454...`. Zusammen mit `p,q` ergibt
sich je nach Spurklasse lediglich der Faktor `2,0455`, `4,0910` oder
`8,1820`.

Auch eine reine Prime-Quadrat-Erstschicht ist keine praktikable
Vorverzweigung: Der kombinierte Modul besitzt bereits Norm-Logarithmus
`162,6586`, während der Reduktionsfaktor nur `2,0268` beträgt. Der
Hasse-Normfilter gehört daher in einen on-the-fly-Postcheck für anderweitig
erzeugte Kandidaten. Er macht eine rohe `U`-Schleife über mindestens
`10^23` beziehungsweise `10^64` Punkte nicht ausführbar.

Der anschließende rationale Flächenpreflight liefert inzwischen den
klassendatenunabhängigen `(r,s)`-Isomorphismus und baut den Hasse-Test
automatisch in den Parameterraum ein. Ungeklärt bleibt die praktische
ganzzahlige Höhen-/Nennerökonomie dieses Raums; die obige Dichtebilanz
bleibt für feste `U`-Fasern und als Zertifikat gültig. Kein Feld wurde
gezählt; `c_2=delta_(1,1)` bleibt unbekannt, kein V204 und keine Änderung
von V182/V184 oder `15/35 = 42,9 %`. Details:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_V167_HASSE_NORM_SIEVE_ECONOMICS_PREFLIGHT_2026-07-21.md`
und
`_data/abc_afb_frey_l3_post_v203_v167_hasse_norm_sieve_economics_preflight_2026-07-21.json`.

## Post-V203 — begrenzter monischer quadratischer Normscan ohne neuen Relationsrang

Für alle `4.198.401` Paare `|a|,|b|<=1024` wurde die exakte Norm
von `y^2+b*y+a` auf den rationalen Projektsupport getestet. Genau drei
Elemente bestanden: `y^2`, `y(y-1)` und `(y-1)^2`.

Damit sind alle Treffer Produkte beziehungsweise Quadrate der bereits
bekannten linearen Zeugen. Ihre Hauptidealrelationen liegen im vorhandenen
V157-/V202-Raum, und der Relationsrang bleibt neun. Die Resultantennorm
wurde durch einen unabhängigen Multiplikationsdeterminantenweg in zwölf
Rand-, Treffer- und Mischfällen bestätigt.

Der endliche Scan behauptet keine Vollständigkeit für nichtmonische
quadratische, höhere oder außerhalb des Höhenkastens liegende Elemente und
öffnet kein V204. `c_2`, V182/V184 und `15/35 = 42,9 %` bleiben
unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_BOUNDED_MONIC_QUADRATIC_SUNIT_NORM_SCAN_2026-07-21.md`.

## Post-V203 — begrenzter linearer Normscan ohne neuen Relationsrang

Für alle `20.400.079` primitiven Paare `b>0` mit
`max(|a|,b)<=4096` wurde die exakte Norm von `a+b y` in reiner
BigInt-Arithmetik auf den rationalen Projektsupport getestet. Genau fünf
Elemente bestanden: `y-1`, `y`, `2y-1`, `1+2y` und `4y-1`.

Ihre Hauptidealrelationen sind bereits im vorhandenen Rang-neun-Raum
enthalten. Insbesondere liegt `521^3/(y-1)` exakt in der V157-Liste,
`1+2y` liegt dort bis auf die rationale S‑Einheit `-1/3`, und
`4y-1` erzeugt das einzige Primideal über drei, dessen rationale
3-Zeile modulo drei dieselbe Relation liefert. Daher entsteht kein zehnter
Rang.

Ein unabhängiger Theorie-Falsifikationscheck fand ebenfalls keinen neuen
compute-freien Rangweg: Die globale 3‑Sättigung der neun V202-Relationen
wäre bereits eine andere Form der fehlenden Klasseninformation. Der
endliche Scan behauptet keine Vollständigkeit außerhalb des linearen
Höhenkastens und öffnet kein V204. `c_2`, V182/V184 und
`15/35 = 42,9 %` bleiben unverändert. Detail:
`_proof-notes/MG_AFB_FREY_L3_POST_V203_BOUNDED_LINEAR_SUNIT_NORM_SCAN_2026-07-21.md`.

## V203 — vorhandene E₁-Normen erhöhen den Rang nicht

Die in V159 erneut exakt verifizierten 110 S₁-Einheiten zerfallen in 48
V154-, 55 V157- und sieben V158-Quellen. V156 identifiziert die 21
E₁-S‑Primideale als 16 Tau-Orbits über den F₁-Primidealen. Weil
`E_1/F_1` quadratisch und an endlichen Stellen unverzweigt ist, ergibt sich
das Normprofil auf jedem Fixorbit mit Faktor zwei und auf jedem Zweierorbit
als Summe der beiden Bewertungen.

Die 48 V154-Normen besitzen Rang neun, liegen aber vollständig im
V202-Relationsraum. Für die V157-Elemente aus F₁ gilt `N(u)=u^2`, was den
Rang modulo drei nicht ändert. Die sieben antisymmetrischen V158-Elemente
haben exakt Norm eins. Somit bleibt auch der kombinierte 110er-Normspan bei
Rang neun; eine zehnte Hauptidealrelation entsteht nicht.

Die V202-Zange bleibt daher unverändert:

`0<=t_S<=min(7,r_3)` und
`max(0,r_3-7)<=c_2<=r_3`.

Der Direktaudit bestand `214/214` Fälle und verwarf `60/60` Mutationen.
Manifest:
`341730b4704e5ec1138c43ea66cab1382779e75ea2b56978903f11f9a054e82d`.
Der No-go ist auf die 110 eingefrorenen Quellen begrenzt; die volle
S‑Einheitengruppe und der globale Hauptidealrelationsraum bleiben offen.
Keine neue Zahlkörperarithmetik, kein Rangwert und keine Änderung an
V182/V184 oder `15/35 = 42,9 %`.

## V202 — neun explizite Hauptidealrelationen

V202 nutzt die in V157 bereits exakt gespeicherten und unabhängig
rekonstruierten Hauptidealprofile. Zu den sieben rationalen V199-Zeilen
kommen zwei besonders klare S‑Einheiten:

`y=[0,1,0,0]`

und

`beta=1-2y=[1,-2,0,0]` mit
`(beta)=P_(383,0)P_(2314485018667986943,0)`.

Die sukzessiven Ränge der Relationsmatrix über `F3` sind exakt
`7,8,9`. Für den Rang `t_S` des tatsächlichen S-Primklassenspanns folgt
daher aus 16 formalen Erzeugern

`0<=t_S<=min(7,r_3)`

und mit V198

`max(0,r_3-7)<=c_2<=r_3`.

Ein später unabhängig exakt bestimmter wahrer gewöhnlicher Rang `r_3>=8`
erzwingt damit `c_2>=1`; `r_3=0` erzwingt weiterhin `c_2=0`. Die
Quotientenobergrenze `u_3` aus V200 und zwei gleiche positive
V181-Kandidatenränge dürfen den exakten wahren Rang nicht ersetzen. Alle
55 eingefrorenen V157-Profile spannen ebenfalls Rang neun, aber nur
innerhalb dieser endlichen Familie; die globale S‑Einheitengruppe und der
vollständige Hauptidealrelationsraum bleiben offen.

Der V8-Direktaudit bestand `166/166` Fälle und verwarf `48/48`
Mutationen. Manifest:
`3a468ed70b779923479c4193d8fc4663477f93db95c900db59adb85034bd0af6`.
Keine neue Zahlkörperarithmetik, kein Rangwert und keine Änderung an
V182/V184 oder `15/35 = 42,9 %`.

## V201 — zwei unabhängige Obergrenzen sind keine Untergrenze

Primary A und Secondary B verwenden getrennte frische BNF-Checkpoints,
verschiedene Zeugenrepräsentationen und eine operative
Unabhängigkeitsattestation. Beide Readbacks verlangen aber denselben
einseitigen Modus `bnfcertify(bnf,1)=1`. Für ihre berechneten
S-Quotientenränge `u_A,u_B` gilt deshalb lediglich

`0<=c_2<=min(u_A,u_B)`.

Insbesondere beweist `u_A=u_B=r>0` weder `c_2>0` noch `c_2=r`.
Operative Reproduzierbarkeit kehrt keine der beiden Quotientenabbildungen
um. Der Doppelnull-Abnahmevertrag bleibt unangetastet. Zwei gleiche
positive Kandidatenränge dürfen nach V182 weiterhin den V184-Suchast
öffnen, doch erst `r` unabhängig verifizierte V183-Klassencharaktere liefern
die passende Untergrenze und damit Exaktheit.

Der Audit bestand `2.304` Fälle ohne Fehler und verwarf `371/371`
Mutationen. Manifest:
`33e74143e3b272eecf3f3f68cea782953965326b707cef3274fe808f113f3c43`.
Kein Skript und keine Arithmetik wurden gestartet. `c_2`, V182/V184 und
`15/35 = 42,9 %` bleiben unverändert.

## V200 — Flag-1-Präsentationsoberrang als früher Sidecar

V199 macht den tatsächlichen Rang `r_3` in zwei Randbereichen
entscheidungsrelevant. Die erste V200-Fassung interpretierte den
Flag-1-Ausgang zu stark und ist hier supersediert: `bnfcertify(bnf,1)=1`
zertifiziert die tatsächliche Klassengruppe nur als Quotient der
berechneten Präsentation. Der V180-Request-Builder schreibt daher
Präsentationsinvarianten, keine bewiesenen exakten Klasseninvarianten.

Der V200-Producer liest ausschließlich Precommit, Checkpointhash,
Provenienz und Request. Aus den Invarianten `d_i` berechnet er

`u_3=#{i:3|d_i}`

und darf nur die sichere Kette ausgeben

`0<=c_2<=r_3<=u_3`.

Eine Ausführung ist erst nach gültigem Post-PNEW-Precommit und einer
eigenen V182-Autorisierung zulässig. Der Sidecar ist outcome-blind: Er darf
weder Primary A stoppen noch Secondary B überspringen oder V184 öffnen.
`u_3=0` ist ein Nullkandidat; jeder positive Oberrang bleibt inkonklusiv.
Auch zwei gleiche positive Flag-1-Werte liefern keine positive
Untergrenze. Ein finaler Nullclaim braucht den unabhängigen zweiten
proof-mode Readback; ein positiver Claim volle Zertifizierung oder eine
echte unabhängige Untergrenze.

Der korrigierte Audit bestand `1.284` Fälle ohne Fehler und verwarf `60/60`
Mutationen. Manifest:
`cd54b9ad0238e46c35d14b922b023943ebdb086a0f33e661adfff233ed377aa6`.
Alle künftigen Eingänge und Ausgänge fehlen; kein Skript und keine
Arithmetik wurden gestartet. `c_2`, V182/V184 und
`15/35 = 42,9 %` bleiben unverändert.

## V199 — rationale Hauptidealrelationen und Rangdecke

Die sieben rationalen Primzahlen der vollständigen V168-Stütze zerfallen
in insgesamt 16 Primideale. Für jedes rationale `p` liefert das Hauptideal

`(p)=product_(P|p) P^e(P|p)`

eine Relation der Primidealklassen modulo drei. Die sieben
Relationsvektoren liegen in disjunkten Primblöcken und sind sämtlich
ungleich null; sie haben deshalb Rang sieben. Vier Primklassen
verschwinden einzeln: die Klasse über 3 sowie die unverzweigten Klassen in
den Typen `(3,1)` über 41, 383 und 2314485018667986943. Über 2, 521 und
1061 verbleibt jeweils eine Dreiersummenrelation.

Ist `t_S` der Rang des tatsächlichen S-Primklassenspanns und `r_3` der
gewöhnliche Klassenrang modulo drei, gilt daher

`0<=t_S<=min(9,r_3)`

und mit V198

`max(0,r_3-9)<=c_2<=r_3`.

Damit reicht ein späteres gewöhnliches Klassenresultat `r_3=0` für den
Nullast und `r_3>=10` für Positivität. Für `1<=r_3<=9` bleibt der exakte
S-Primklassenspann offen. Abstrakte Rangmodelle realisieren jeden Wert im
Intervall; aus diesen Relationen allein folgt daher keine Parität und kein
exakter Rang.

Der Audit bestand `185` Fälle ohne Fehler; `32/32` Mutationen wurden
verworfen. Manifest:
`d6208641f61d7adf8bd0931c8ce72e4e87eb7dc85250f3fe452e08ce1ba014e3`.
Der Verifier wurde nicht ausgeführt. Keine Zahlkörperarithmetik, kein
PNEW-Eingriff und kein Wert von `c_2`; `15/35 = 42,9 %` bleibt
unverändert.

## V198 — analytischer Paritäts- und S₄-Spiegelungs-No-go

Der direkt geprüfte Reflexionssatz von Klys behandelt den quartischen
S₄-/A₄-Fall ausschließlich bei `l=2`; seine Module und sein Zahlkörperrang
sind modulo zwei. Er kann deshalb den 3-Rang

`c_2=dim_F3 Cl(O_K2,S)[3]`

nicht kontrollieren. Hinzu kommt die exakte Quotientenformel

`c_2=r_3-t_S`,

wobei `t_S` der Rang der 16 S-Primklassen in der gewöhnlichen Klassengruppe
modulo drei ist. Ohne `t_S` steigt nicht einmal eine bekannte Parität des
gewöhnlichen 3-Rangs zum S-Klassenrang ab.

Die perfekte Paarung aus Klassenkörpertheorie beziehungsweise V197 ist
eine Raum-Dualraum-Paarung. Sie existiert in jeder Dimension, auch in
Dimension eins, und ist keine alternierende Selbstpaarung. Ebenso liefern
Brauer–Kuroda-Formeln Klassenordnungen und Einheitenindizes, aber keine
Elementarteiler: `Z/9Z` und `(Z/3Z)^2` haben dieselbe Ordnung und
verschiedene 3-Ränge.

Der Audit bestand `249` Fälle ohne Fehler; `48/48` Mutationen wurden
verworfen. Manifest:
`288d3120ba80f3e88a03223a2363841e3e3f7df46e6caa08939862f86f47c583`.
Der Verifier wurde nicht ausgeführt. Bewiesen ist nur der No-go aus den
verfügbaren Eingaben, kein Rang- oder Paritätswert. V168 bleibt der
kürzeste direkte Entscheidungsweg; `15/35 = 42,9 %` bleibt unverändert.

## V197 — residuale perfekte Paarung und Ranggewinn

Seien U und X die bisher sounden Relations- beziehungsweise
Charakterauswertungsräume im festen Raum `V=F3^P`. V197 zeigt unbedingt,
dass

`P_res=X^perp/U`

und

`D_res=U^perp/X`

über die Standardpaarung perfekt dual sind. Ihre gemeinsame Dimension ist
exakt der V196-Gap

`g=|P|-dim U-dim X`.

Eine neue kompatible Relationszeile a erhöht den Relationsrang genau bei
`[a]!=0` in `P_res`. Dual erhöht eine Charakterauswertung x den Rang genau
bei `[x]!=0` in `D_res`. Werden beide zugleich angeboten, ist
`<[a],[x]>=0` notwendig und hinreichend für die lineare
Kreuzkompatibilität. Ein Wert ungleich null beweist, dass beide Kandidaten
nicht gleichzeitig sound sein können.

Für einen Relationszuwachs `L` und einen Charakterzuwachs `M` mit
`L subseteq M^perp` sind die neuen Restquotienten

`M^perp/L` und `L^perp/M`.

Sie sind erneut perfekt gepaart und besitzen Dimension
`g-dim L-dim M`. Bei `g=1` paart jede nichttriviale primale Linie mit
jeder nichttrivialen dualen Linie ungleich null. Jede einzelne sounde
unabhängige Seite schließt deshalb den Gap; beide können nicht gleichzeitig
den letzten Rangschritt liefern.

Der Audit bestand `71.926` Fälle ohne Fehler. Er klassifizierte
`2.345` kompatible Zustände, je `5.528` Kandidatenlinien,
`29.408` Linienpaare und `28.941` Batchübergänge; `176/176` Mutationen
wurden verworfen. Zwei diagnostische Vorläufe wurden transparent nicht
mitgezählt. Alle sechs V197-Artefakte und sieben V196-Elternbindungen
stimmen; Manifest:
`c781030bedaa2492816a619b32d8d2f19ef86f18de694b663c36f92c6e993cf5`.

Der Verifier wurde nicht ausgeführt. Residualer Ranggewinn ersetzt keinen
semantischen Ideal- oder Charakterzeugen. Keine Primideale, Relationen oder
Charaktere wurden erzeugt; `c_2=delta_(1,1)`, V182/V184 und
`15/35 = 42,9 %` bleiben unverändert.

## V196 — monotones primal-duales Online-Stoppzertifikat

V196 macht die V193-Rangzange und die V195-RREF dynamisch. Nach dem
Online-Schritt `t` seien `U_t` und `X_t` die Räume der bisher semantisch
verifizierten Relationen beziehungsweise tatsächlichen
Charakterauswertungen auf der festen V192-Primidealliste. Mit

`rho_t=dim U_t`, `lambda_t=dim X_t`

und

`g_t=|P|-rho_t-lambda_t`

gilt unter den Soundnessbedingungen

`g_t>=0`,

`g_(t+1)=g_t-Delta rho_t-Delta lambda_t`.

Der Gap ist also monoton fallend. Bei `g_t=0` kollabiert unter V192-GRH
das Intervall

`lambda_t<=c_2<=|P|-rho_t`

zum exakten Wert

`c_2=lambda_t=|P|-rho_t`.

Dieser Zustand ist absorbierend: Jede weitere sounde Relation und jeder
weitere tatsächliche Charakter liegt bereits im erreichten Raum. Bei
`g_t>0` zeigen die abstrakten Vervollständigungen `R=U_t` und
`R=X_t^perp`, dass die vorhandenen linearen Daten beide Intervallendpunkte
zulassen; ein Exaktheitsclaim wäre verfrüht.

Für neue unabhängige Relationen rekonstruiert V196 die vollständige alte
Charakterauswertung aus dem alten V195-Freispaltenblock. Nach exakter
Annullierungsprüfung wird sie auf die neuen Freispalten restringiert und
aus der neuen RREF zurückrekonstruiert. Die vollständige Matrix und ihr Rang
bleiben identisch.

Der Direktaudit bestand `52.818` disjunkte Fälle ohne Fehler:
`2.345` kompatible Zustände, `5.528+5.528` einachsige Rangübergänge,
`7.960` Zwei-Achsen-Quadrate, `26.607` vollständige Interleavings und
`160` verworfene Mutationen. Innerhalb der Interleavings wurden zusätzlich
`158.337` Zustände geprüft. Alle sechs V196-Artefakte und 14
V193-/V195-Elternbindungen stimmen; Manifest:
`547bb2eea349d0932363f2512bdcbc795d81ad3c3fe03ea1e344cadb0fbf3613`.
Der Verifier wurde nicht ausgeführt. Keine Primideale, Relationen oder
Charaktere wurden erzeugt; `c_2=delta_(1,1)`, V182/V184 und
`15/35 = 42,9 %` bleiben unverändert.

## V195 — Streaming-RREF aus beliebigen sounden Relationszeilen

V195 entfernt die letzte künstliche Formanforderung aus V194. Sei `A_0`
ein beliebiger endlicher Strom von Relationszeilen auf der geordneten
V192-Primidealliste, wobei jede ursprüngliche Zeile eine exakte
Hauptideal-mal-S-mal-Kubus-Identität trägt. Der deterministische
Streaming-Algorithmus wählt die zuerst rangsteigernden Originalzeilen
`A_*`. Für `rho=rank(A_0)` liefert die Normalisierung

`R=U*A_*`, `U in GL_rho(F3)`.

Die RREF des vollständigen Stroms muss exakt `R` sein. Nach der kanonischen
Pivot-/Freispaltenzerlegung `P=T disjoint_union Q` gilt

`R=[I_rho|C]`, `|Q|=q=|P|-rho`.

Damit ist V194 automatisch anwendbar. Unter V192-GRH erzeugen die freien
Primideale Q den S-Klassenquotienten und `c_2<=q`. Für tatsächliche
S-Klassencharaktere mit Q-Auswertungsmatrix `B` gilt

`E_T=-C*B`, `E=[-C;I_q]B`, `rank(E)=rank(B)`.

Die Rangzange lautet daher

`rank(B)<=c_2<=q`.

Bei quadratischem `B` und `det(B)!=0` folgt unter GRH exakt `c_2=q`;
für `q=0` bedingt `c_2=0`. Weder Relationenvollständigkeit noch eine
besondere Eingangsdreiecksform wird vorausgesetzt. Unvollständige sounde
Relationsströme liefern lediglich eine möglicherweise schwächere
Obergrenze.

Der finale Audit bestand `582.149` echte Fälle ohne Fehler. Er enthält
`559.388` geordnete Relationsmatrizen, `2.913` kanonische RREF-Unterräume,
`19.768` Dualmatrizen und `80` fail-closed verworfene Mutationen. Ein
identischer n=1-Scheinmutant wurde getrennt als diagnostischer Nicht-Fall
dokumentiert und nicht mitgezählt. Alle sechs V195-Artefakte und sieben
V194-Elternbindungen stimmen; Manifest:
`71a2ae057385910af994909f0c99caa3c4dbd4b09c8d44f5b90bf37920658924`.
Der Verifier wurde nicht ausgeführt; keine Primideale, Relationen oder
Charaktere wurden erzeugt. `c_2=delta_(1,1)`, V182/V184 und
`15/35 = 42,9 %` bleiben unverändert.

## V194 — unitrianguläre Primelimination und kleine Charakterdeterminante

V194 spezialisiert V193 auf ein später praktisch prüfbares dünnes
Zertifikat. Zerlege die V192-Primidealliste geordnet als

`P=T disjoint_union Q`, `|T|=k`, `|Q|=q`.

Eine ursprüngliche `k×(k+q)`-Relationsmatrix `A_0` ist nur zulässig, wenn
jede Zeile durch eine exakte Hauptideal-mal-S-mal-Kubus-Identität bezeugt
ist. Eine invertierbare, unabhängig nachgerechnete Zeilentransformation muss

`U*A_0=[L|C]`

liefern, wobei `L` in den T-Spalten unitriangulär von unten ist. Dann wird
jede T-Primklasse rekursiv durch Q ausgedrückt. Unter der
V192-Klassencharakter-GRH erzeugt Q den vollständigen S-Klassenquotienten,
also

`c_2<=q`.

Für tatsächliche S-Klassencharaktere sei `B` ihre Auswertungsmatrix nur auf
Q. Unbedingt gilt `rank(B)<=c_2`; zusammen entsteht

`rank(B)<=c_2<=q`.

Ist `B` quadratisch und `det(B)!=0`, folgt unter GRH exakt `c_2=q`. Für
`q=0` gilt die übliche leere Determinantenkonvention und damit bedingt
`c_2=0`. Sämtliche ausgelassenen T-Auswertungen sind eindeutig erzwungen:

`E_T=-L^(-1)*C*B`.

Numerische Dreiecksform ersetzt niemals die ursprünglichen Idealzeugen oder
die semantische Charakterprüfung. Der interne Direktaudit bestand
`162.160` disjunkte Profil- und Mutationsfälle ohne Fehler. Alle sechs
V194-Artefakte und sieben V193-Elternbindungen stimmen; Manifest:
`d522f5938b25a50f0b38727519a0a7ee8583edc8dc1d02dcc214f4fb8f70af77`.
Der Verifier wurde nicht ausgeführt; keine Primideale, Relationen oder
Charaktere wurden erzeugt. `c_2=delta_(1,1)`, V182/V184 und
`15/35 = 42,9 %` bleiben unverändert.

## V193 — primal-dualer Rang-Sandwich

V193 kombiniert beliebige exakt bezeugte Teilrelationen auf der
V192-Kleinprimerzeugermenge mit beliebigen tatsächlich bezeugten
S-Klassencharakteren. Ist `A` die Relationsmatrix, `E` ihre
Charakterauswertungsmatrix und `n=|P|`, so gilt

`rank(E)<=c_2<=n-rank(A)`.

Die Untergrenze benötigt keine GRH. Die Obergrenze benutzt die
V192-Klassencharakter-GRH, weil erst sie die Erzeugung des gesamten
S-Klassenquotienten durch `P` garantiert.

Bei

`rank(A)+rank(E)=n`

folgt exakt

`c_2=rank(E)=n-rank(A)`.

Zugleich sind die vorgelegten Relationen der vollständige Relationsraum und
die Charaktere der vollständige Dualraum. Es genügt also, dass beide Seiten
einander im Rang treffen; ihre Vollständigkeit muss nicht getrennt bewiesen
werden. Die formale Orthogonalität `A*E=0` bleibt ohne semantische
Ideal- und Charakterzeugen unzureichend.

Der erschöpfende prozessfreie Direktaudit bestand `677.292` Fälle ohne
Fehler; alle sechs Artefakt- und sieben V192-Elternhashes stimmen. Manifest:
`0a9b1dea2676e22f53789f14ce7179a6aa5045dd8f2cee5e8f82a2eb4f429a79`.
Der Verifier wurde nicht ausgeführt; keine Primideale, Relationen oder
Charaktere wurden erzeugt. `c_2=delta_(1,1)`, V182/V184 und
`15/35 = 42,9 %` bleiben unverändert.

## V192 — GRH-bedingte Kleinprimerzeugung und endliche Relationsform

V192 verwendet Grenié–Moltenis Erzeugersatz für die gewöhnliche
Idealklassengruppe unter RH für alle Hecke-L-Funktionen ihrer nichttrivialen
Charaktere. Für `K_2` wird dessen scharfe
`4*(log Delta_K2)^2`-Variante ohne transzendente Gleitkommarechnung
aktiviert. Der exakte Vergleich

`1957^536>Delta_K2^5*720^536`

ergibt `log Delta_K2<536/5` und den sicheren ganzzahligen Cutoff
`45.968`.

Nach Quotientieren der 16 S-Primklassen erzeugen die Bilder aller
Nicht-S-Primideale bis zu dieser Norm
`G_S=Cl(O_K2,S)/3Cl(O_K2,S)`. Deshalb hat die vollständige
Auswertungsmatrix jeder gelieferten `F3`-Charakterfamilie exakt deren
Spanrang. Vollrang auf einem Präfix ist unbedingt; ein abschließender
niedriger Rang bleibt an vollständige Enumeration und die genannte GRH
gebunden.

Für `P={p notin S:Np<=45.968}` und den vollständigen Kern `R` von
`F3^P->G_S` gilt
`c_2=|P|-dim_F3 R`. Die Elemente von `R` sind genau die
Hauptideal-mal-S-mal-Kubus-Relationen. Damit ist die offene Arithmetik
präzise benannt, aber nicht ausgeführt.

Der prozessfreie Direktaudit bestand `77.878` Fälle ohne Fehler; alle
sechs Artefakt- und sieben V191-Elternhashes stimmen. Manifest:
`8d5a5e6333c06f50e61ff3315beea0b298d4539f5c3f9c0683717bbd3f9a62a5`.
Der Verifier wurde nicht ausgeführt; kein Primideal, keine Klasse und keine
Relation wurden berechnet. `c_2=delta_(1,1)`, V182/V184 und
`15/35 = 42,9 %` bleiben unverändert.

## V191 — GRH-bedingter exakt ganzzahliger Rangentscheid

V191 setzt die Unabhängigkeit einer gelieferten Familie zyklischer
Kubikerweiterungen nicht mehr voraus. Ist `W` ihr gemeinsames
Frobeniusbild und `d=dim_F3 W<=r`, dann gilt
`Gal(L/K)=W` und `Delta_L=Delta_K^(3^d)`.

Mit `m=bit_length(Delta_K)` ist

`C_GRH(K,r)=ceil((((43*m+80)*3^r+600)^2)/1600)`

eine sichere, ausschließlich durch Ganzzahlarithmetik berechenbare
Worst-Case-Grenze für die V190-Singletonschranken aller `d<=r`. Unter GRH
enthält die vollständige Menge der Frobeniuszeilen außerhalb `S` bis zu
dieser Grenze eine Basis von `W`; alle Zeilen liegen zugleich in `W`.
Ihr Rang ist daher exakt `d`.

Vollrang darf früh akzeptiert werden. Ein niedriger Rang ist nur nach
lückenloser Enumeration durch den Cutoff und nur unter GRH final. Für K₂
gilt exakt `bit_length(Delta_K2)=155`; beispielsweise ist
`C_GRH(K2,4)=186.968.021`.

Der prozessfreie Direktaudit bestand `94.814` Fälle ohne Fehler; alle sechs
Artefakt- und sieben V190-Elternhashes stimmen. Manifest:
`bde9769e31d45c835ee4cecb0d0f4089beee6f9991e0f74ab5361e803db6943b`.
Der Verifier wurde nicht ausgeführt; keine Arithmetik oder Kandidatensuche.
Abhängigkeit der gelieferten Kandidaten begrenzt nicht alle noch unbekannten
S-Klassencharaktere. `c_2=delta_(1,1)` bleibt unbekannt, V182/V184 bleiben
gesperrt, und `15/35 = 42,9 %` bleibt unverändert.

## V190 — GRH-bedingte effektive Normschranke für diagonale Zeugen

V190 schließt die von V185–V189 ausdrücklich offen gelassene
Effektivitätsfrage unter GRH. Für `r` unabhängige zyklische
Kubikerweiterungen `H_i/K`, die an allen endlichen Stellen unverzweigt und
über `S` vollständig gesplittet sind, gilt für das Kompositum

`Gal(L/K)=F3^r` und `Delta_L=Delta_K^(3^r)`.

Der explizite Satz von Grenié und Molteni liefert für eine zusätzliche
endliche Ausschlussmenge der Größe `f`

`B_GRH(K,r,f)=(1.075*3^r*log Delta_K+
  sqrt(2*3^r*f*log(3^r*f))+2*3^r+15)^2`.

Für den V183-Vertrag ist `f=0`: Jede Standardbasis-Singletonklasse besitzt
einen Zeugen unter dieser Grenze. Weil S-Primideale Frobenius null haben,
liegen diese Zeugen automatisch außerhalb `S`; verschiedene
Standardbasiswerte machen sie paarweise verschieden. Ihre Einschränkungen
geben exakt das eigene Inertheits- und fremde Splitmuster von V183.

Der prozessfreie Direktaudit bestand `435` Fälle ohne Fehler; alle sechs
Artefakt- und sieben V189-Elternhashes stimmen. Manifest:
`dc63f095d4e6d5d26110e2d6ed4d4e662ae0a5f6a9e5a58d653bc37eec2c49a9`.
Der Verifier wurde nicht ausgeführt; keine Arithmetik oder Kandidatensuche.
Die explizite Schranke ist strikt GRH-bedingt und gilt erst nach separater
Zertifizierung der Körper- und Unabhängigkeitshypothesen. Ohne GRH wurde
kein konkreter numerischer Cutoff bewiesen. `c_2=delta_(1,1)` bleibt
unbekannt, V182/V184 bleiben gesperrt, und `15/35 = 42,9 %` bleibt
unverändert.

## V189 — exakte Vereinigungsdichte und optimale feste Maske

V189 zählt die durch V188 vollständig bestimmte support-only Klasse exakt.
Nach Normierung des eindeutigen Matchings auf die Diagonale sind die
off-diagonalen Stützeinträge ein gelabelter DAG; umgekehrt erzeugt jedes
Matching zusammen mit jedem gelabelten DAG genau eine zulässige Maske.

Für

`A_r(w)=sum_D w^|E(D)|`

gilt die Quellenmengenrekurrenz

`A_r(w)=sum_(k=1)^r (-1)^(k+1) binom(r,k)
          (1+w)^(k(r-k)) A_(r-k)(w)`.

Daher gibt es `r!*A_r(1)` zulässige Masken und
`r!*2^r*A_r(2)` orientierungsfrei zertifizierte Matrizen. Die Ereignisse
sind als verschiedene Stützmuster disjunkt; die exakte Vereinigungsdichte ist
somit `r!*2^r*A_r(2)/3^(r^2)`. Für Rang vier beträgt sie
`3.628.416/43.046.721 ≈ 0,0842901832`, entsprechend ungefähr
`14,9557 %` der invertierbaren Matrizen.

Ein gelabelter DAG hat höchstens `binom(r,2)` Kanten, mit Gleichheit genau
für transitive Turniere. Deshalb sind die optimalen festen Masken genau die
nach Zeilen- und Spaltenpermutation voll dreieckigen Masken. Ihre Dichte ist
`2^(r(r+1)/2)/3^(r^2)`.

Der prozessfreie Direktaudit bestand `66.114` Fälle ohne Fehler; alle sechs
Artefakt- und sieben V188-Elternhashes stimmen. Manifest:
`f48a891731e024f3d7a019b8b7cfd2a2f8ffd775064ff45403e700dc447d7c2a`.
Der Verifier wurde nicht ausgeführt; keine Arithmetik oder Kandidatensuche.
Die Dichte ist keine Laufzeit- oder effektive Normschranke.
`c_2=delta_(1,1)` bleibt unbekannt, V182/V184 bleiben gesperrt, und
`15/35 = 42,9 %` bleibt unverändert.

## V188 — V187 ist die vollständige orientierungsfreie Maskenklasse

V188 beweist für jede quadratische `0/1`-Stützmaske über `F3` eine exakte
Trichotomie. Ohne perfektes Matching ist jede Nichtnullbelegung singulär.
Bei eindeutigem perfektem Matching ist nach V187 jede Belegung vollrangig.
Bei mehreren perfekten Matchings existieren beide Rangverhalten.

Der singuläre Mehrfach-Matching-Lift ist konstruktiv. Nach dem Peeling aller
durch eine Spalte eindeutig erzwungenen Zeilen bleibt ein nichtleerer Kern,
in dem jede Spalte null oder mindestens zwei Nachbarn hat. Deren Werte lassen
sich in `{1,2}` mit Summe null wählen. Der Indikatorvektor der Restzeilen ist
dann ein linker Nullvektor.

Der vollrangige Lift folgt unabhängig aus dem Determinantenpolynom. Ein
vorhandenes perfektes Matching macht dieses multiaffine Polynom nichttrivial.
Ein Polynom von Grad höchstens eins je Variable kann auf dem gesamten
Zweipunktgitter `{1,2}^e` nur als Nullpolynom verschwinden. Also besitzt es
mindestens einen Nichtnullwert.

Damit ist die V187-Unique-Matching-Klasse maximal. Bei mehreren Matchings
kann keine weitere support-only Regel die exakten orientierten V186-Werte
ersetzen. Der prozessfreie Direktaudit bestand `125.846` Fälle ohne Fehler;
alle sechs Artefakt- und sieben V187-Elternhashes stimmen. Manifest:
`42b946ef58435b9150a4f3eeb5470c0ae95bc6581124299fb4fd7b6a158e4044`.
Der Verifier wurde nicht ausgeführt; keine Arithmetik oder Kandidatensuche.
`c_2=delta_(1,1)` bleibt unbekannt, V182/V184 bleiben gesperrt, und
`15/35 = 42,9 %` bleibt unverändert.

## V187 — eindeutiges perfektes Matching macht die Maske orientierungsfrei

V187 präzisiert die in V186 gesetzte Grenze. Der bipartite Stützgraph einer
Split-/Inert-Maske verbindet Primzeilen mit Kubikerweiterungsspalten an genau
den Inert-Einträgen. Besitzt dieser Graph ein eindeutiges perfektes Matching
`pi`, bleibt in der Leibniz-Entwicklung nur

`sgn(pi)*product_j m_(j,pi(j))`.

Dieser Ausdruck ist für jede Belegung der Stützeinträge mit `1` oder `2` in
`F3` von null verschieden. Für diese Klasse werden daher weder konkrete
Artinwerte noch Generatororientierungen benötigt. Ohne perfektes Matching
ist jede Belegung singulär. Bei mehreren Matchings liefert die Maske allein
keinen V187-Nachweis und exakte V186-Werte bleiben erforderlich.

Die Eindeutigkeit lässt sich deterministisch prüfen, indem jede Kante eines
angegebenen perfekten Matchings einzeln entfernt und danach das Fehlen eines
perfekten Matchings bestätigt wird. Nach Diagonalnormierung ist dies
äquivalent zu einem azyklischen gerichteten Nebenkantengraphen. Damit ist die
V183-Diagonalmatrix nur der dünnste Spezialfall; dreieckige und weitere
azyklische Stützmuster sind ebenfalls zulässig.

Der prozessfreie V8-Direktaudit klassifizierte alle `66.066` Masken bis Rang
vier und umfasste insgesamt `3.938.670` Masken-, Belegungs- und Probenfälle
ohne Fehler. Insbesondere waren alle `3.628.416` Belegungen der `13.032`
eindeutigen Rang-4-Masken vollrangig. Das beobachtete Verhalten mehrfacher
Matchingmuster bis Rang vier wird nicht zu einem allgemeinen Satz erhoben.
Alle sechs Artefakt- und sieben V186-Elternhashes stimmen. Manifest:
`be029c5b8f9188a78f6dcee69074bf9dcb6197fa25d62495dfd1d88c9c72c7d0`.
Der Verifier wurde nicht ausgeführt; keine Arithmetik oder Kandidatensuche.
`c_2=delta_(1,1)` bleibt unbekannt, V182/V184 bleiben gesperrt, und
`15/35 = 42,9 %` bleibt unverändert.

## V186 — Vollrang-Frobeniusmatrix als dichter positiver Zeuge

V186 ersetzt die seltene Diagonalform nicht, zeigt aber, dass jede
invertierbare Matrix exakter Artinwerte genügt. Nach Wahl eines
Galoisgenerators jeder zyklischen Kubikerweiterung ordnet ein Primideal
außerhalb `S` einen Vektor in `F3^r` zu. `r` Primideale beweisen genau dann
die Unabhängigkeit der `r` Charaktere, wenn ihre Zeilenmatrix Vollrang hat.
Im abhängigen Fall liegen sämtliche Zeilen im echten gemeinsamen Bildraum,
sodass ein falscher Vollrang unmöglich ist.

Chebotarev quantifiziert die schrittweise Suche: Nach `k<r` unabhängigen
Zeilen ist die Dichte eines rangsteigernden nächsten Primideals
`1-3^(k-r)`, in jeder Stufe mindestens `2/3`. Die Produktdichte eines
geordneten Vollrangtupels ist
`product_(k=0)^(r-1)(1-3^(k-r))` und konvergiert gegen ungefähr
`0,5601260779`.

Für allgemeine Stützmuster sind die exakten Orientierungen unverzichtbar.
Die überall nichtnull markierte `2×2`-Maske kann als `[[1,1],[1,1]]` singulär oder als
`[[1,1],[1,2]]` invertierbar sein. Ein Split-/Inert-Muster allein darf
deshalb nicht als allgemeine Matrix gelesen werden. Ein Wechsel des
Galoisgenerators skaliert dagegen nur eine Spalte mit zwei und erhält den
Rang. Die V183-Diagonalmatrix bleibt orientierungsfrei.

Der interne V8-Direktaudit bestand `177720/177720` Fälle. Alle sechs
Artefakthashes und sieben V185-Elternbindungen stimmen; der künftige
Verifierausgang fehlt. Manifest-SHA-256:
`a8e2867be1d0faaad20e90210b421512972dacccad64e975dc2a2bc050c493a4`.
Der vorbereitete Python-Verifier wurde nicht ausgeführt; kein Artinwert,
Körper, Primideal oder Klassenrang wurde berechnet. `c_2=delta_(1,1)`
bleibt unbekannt. V182 und die outcome-gebundene V184-Sperre bleiben
bestehen. Familienuniformität, L3, JBOUND und abc bleiben offen;
`15/35 = 42,9 %` unverändert.

## V185 — Vollständigkeit des diagonalen Isolationszeugentyps

V185 schließt die nach V183 verbleibende Frage, ob diagonale
Isolationsprimideale unabhängige Charakterfamilien übersehen könnten. Für
zyklische Kubikerweiterungen `H_i/K`, die überall endlich unverzweigt und an
`S` vollständig gesplittet sind, sind vier Aussagen äquivalent:

1. Die Charaktere `chi_i:Cl(O_K,S)->C3` sind linear unabhängig.
2. Die gemeinsame Abbildung nach `C3^r` ist surjektiv.
3. Das Kompositum `H_1...H_r` hat Grad `3^r` über `K`.
4. Zu jedem `i` existiert außerhalb `S` ein Primideal, das in `H_i` inert
   und in allen anderen `H_j` vollständig gesplittet ist.

Die ersten drei Äquivalenzen folgen aus endlicher linearer Algebra und
Klassenkörpertheorie. Chebotarev liefert bei vollem Kompositumgrad jeden
orientierten Standardbasisvektor mit Dichte `1/3^r`, also das unorientierte
Isolationsmuster mit Dichte `2/3^r`, auch nach Ausschluss jeder endlichen
Primidealmenge. Umgekehrt erzwingt die diagonale Auswertung die
Unabhängigkeit. Für `r=2` genügen verschiedene Kubikteilkörper; ab `r=3`
nicht: Drei verschiedene Charaktere `x`, `y`, `x+y` auf `F3^2` sind
abhängig.

Der interne V8-Direktaudit bestand `825063/825063` Fälle. Alle sechs
Artefakthashes und fünf V183-Elternbindungen stimmen; der künftige
Verifierausgang fehlt. Manifest-SHA-256:
`ec0e24256e405651506dc21c0ff19944d73481fa7e515404948231dd00f86825`.
Der vorbereitete Python-Verifier wurde nicht ausgeführt; kein Körper,
Primideal oder Klassenrang wurde berechnet. Damit ist die V183-Zeugenform
logisch verlustfrei, aber `c_2=delta_(1,1)` weiterhin unbekannt. V182 und
die outcome-gebundene V184-Sperre bleiben bestehen. Familienuniformität,
L3, JBOUND und abc bleiben offen; `15/35 = 42,9 %` unverändert.

## V183 — positiver Ast über S-gesplittete Kubikcharaktere

V183 schließt eine echte Beweisvertragslücke, ohne den offenen Rang zu
berechnen. Ein späterer positiver V180-Kandidatenrang `r` ist wegen der
einseitigen Flag-1-Quotientengarantie nur eine Obergrenze
`c_2<=r`. Für die Gegenrichtung werden `r` explizite zyklische
Kubikerweiterungen `H_i/K_2` verlangt. Ihr relatives
Felddiskriminantenideal muss eins sein, und alle 16 festgelegten S-Primideale
müssen vollständig zerfallen. Die globale Artinabbildung faktorisiert dann
durch `Cl(O_K2,S)` und liefert für jedes `H_i` einen nichttrivialen
Charakter nach `C3`.

Paarweise verschiedene Polynome oder Körper beweisen noch keine lineare
Unabhängigkeit. V183 verlangt deshalb zu jedem `H_i` ein Primideal
`a_i` außerhalb `S`, das in `H_i` inert und in jedem anderen
`H_j` vollständig gesplittet ist. Auswertung einer linearen
Charakterrelation an den `a_i` ergibt eine Diagonalmatrix mit von null
verschiedenen Diagonaleinträgen; alle Koeffizienten verschwinden. Somit
`c_2>=r`, und zusammen mit der V180-Obergrenze folgt exakt
`c_2=delta_(1,1)=r`.

Der künftige Readback rekonstruiert monische relative Kubikpolynome aus
exakten Potenzbasiskoordinaten und prüft Integrität, Irreduzibilität,
`rnfisabelian`, das relative **Felddiskriminantenideal** über
`rnfdisc` sowie jedes S- und Isolationsmuster über
`rnfidealprimedec` neu. Gespeicherte Booleans werden nicht vertraut.
Anfrage-Builder, Readback, positiver Aggregator und statischer
Vertragsprüfer sind nur vorbereitet.

Der direkte V8-Isolate-Audit bestand `178226/178226` Prüfprofile. Alle 13
Elternhashes stimmen bytegenau; alle fünf künftigen Resultatpfade fehlen.
Manifest-SHA-256:
`1aaaaff0ed9ba33975c9b34ac98361cc52543bea3433bf1d1b098f9330a63008`.
Kein Skript wurde ausgeführt, kein Kubikkörper erzeugt und kein Rangwert
bestimmt. V182 bleibt zwingend; eine V184-Kandidatensuche ist nur nach zwei
gleichen positiven V181-Kandidatenrängen zulässig. Familienuniformität, L3,
JBOUND und abc bleiben offen; `15/35 = 42,9 %` bleibt unverändert.

## V181 — outcome-blindes Runbook und Precommit-Gate

V181 schließt die operative Spezifikationslücke vor einer späteren
Zwei-Lane-Ausführung, ohne eine Rechnung anzustoßen. Das Runbook bindet 14
streng sequentielle Schritte, elf Skripthashes und 17 feste Ausgabepfade.
Primärspur A verwendet die kompakte V179-Zeugenform mit einem frischen
`bnfinit(...,1)`-Checkpoint. Sekundärspur B verwendet die ausgeschriebene
V177-Zeugenform mit frischem `bnfinit(...,0)` und bleibt nach jedem
strukturell vollständigen Primärergebnis verpflichtend. Das numerische
Ergebnis der Primärspur darf weder Modus noch Reihenfolge verändern.

Vor dem Precommit müssen PNEW-State und Checkpoint terminal sein; zusätzlich
muss eine ausdrückliche Operatorfreigabe das natürliche Ende, den Verzicht
auf Signal/Kill/Pause und die Abwesenheit eines geschützten Prozesses
attestieren. Synchronisierte Dateien allein sind kein Live-Prozessbeweis.
Retry, Resume, Fallback, Ressourcenerhöhung und Ergebnisanpassung sind
ausgeschlossen. Ein technischer Fehler bleibt inkonklusiv und verlangt für
einen neuen Versuch einen neuen versionierten Precommit.

Der direkte V8-Isolate-Audit bestand `305216/305216` Prüfungen. Alle elf
Runbook-Skriptbindungen und zehn Elternbindungen stimmen bytegenau; alle 17
künftigen Ausgänge fehlen. Vier Skripte sind vorbereitet, aber nicht
ausgeführt. Manifest-SHA-256:
`e3f4fb907e9bc5fe28c805416afcfba59166071f9d8a71ce1e502539bf8d6773`.
Keine Freigabe, kein Precommit, kein BNF-Lauf und kein Rangwert existieren.
Damit bleiben `c_2=delta_(1,1)`, Familienuniformität, L3, JBOUND und abc
offen; `15/35 = 42,9 %` bleibt unverändert.

## V180 — gemeinsames Vollpaket und Zwei-Lane-Abnahme

V180 schließt die in V179 bewusst offen gelassene Integrationslücke. Jede
Generatorordnungs- und S-Primidealrelation enthält nun genau einen
diskriminierten Zeugen: entweder das V177-Element in exakten
Integralbasiskoordinaten oder die kompakte V179-Faktormatrix. Unbekannte
Tags, fehlende Payloads und doppelte Payloads werden fail-closed verworfen.

Beide Formen werden im gemeinsamen Readback auf dieselbe endliche
Primidealbewertungskarte abgebildet. Danach werden die sieben
Primzerlegungen, die 16 S-Logs, `R_S`, `A_S=R_S^T`, die
Smith-Identität `D=U A_S V`, Quotientenordnung, Kandidaten-3-Rang und
Status unabhängig rekonstruiert. Der kompakte Zeuge wird dabei nie mit
`nffactorback` expandiert.

Der Zwei-Lane-Aggregator erlaubt ausgeschrieben/ausgeschrieben,
ausgeschrieben/kompakt, kompakt/ausgeschrieben und kompakt/kompakt. Ein
Unterschied der Zeugenform oder des Paketadapters ist kein
Unabhängigkeitsbeleg. Entscheidend bleiben getrennte Herkunftsläufe,
verschiedene Pakethashes, zuvor abwesende Sekundärpfade, kein Resume und
mindestens eine Trennung in Herkunftshost, Engine oder arithmetischem
Producer.

Zusätzlich liegt nun der zuvor fehlende Builder für eine kanonische,
hashgebundene V179-Anfrage aus einem vorhandenen `bnfinit(P,1)`-Checkpoint
vor. Anfrage-Builder, Vollpaket-Builder, gemeinsamer Readback, Aggregator und
Vertragsprüfer sind vorbereitet, aber nicht ausgeführt. Der direkte
prozessfreie Audit bestand `321576/321576` Prüfungen; Manifest-SHA-256:
`f4c7fcea984662efe21531f4027c0ecf881908f270ce2ca67de03089d255f5bb`.
Es existiert kein V180-Lane-Paket und kein Rangwert. Damit bleiben
`c_2=delta_(1,1)`, Familienuniformität, L3, JBOUND und abc offen;
`15/35 = 42,9 %` bleibt unverändert.

## V179 — kompakter Hauptidealzeugenast ohne Expansion

V179 schließt die Repräsentationslücke, die bei sehr großen
Hauptidealerzeugern zwischen `bnfisprincipal` und dem beweistragenden
V177-Export entstehen kann. Statt eines ausgeschriebenen Elements wird

\[
t=\prod_j a_j^{n_j}
\]

als kanonische Faktormatrix gespeichert. Jedes `a_j` steht in exakten
Koordinaten der zertifizierten Integralbasis; gleiche Faktoren werden
zusammengefasst, Nullsummen entfernt und die verbleibenden Faktoren nach
ihrem Paket-Hash sortiert. Eine leere Faktormatrix ist der gültige
Einheitszeuge. Die leere Spaltenausgabe bleibt ein fehlender Zeuge.

Die Relation `I=(t)∏_i(g_i^{e_i})` wird durch Gleichheit aller
endlichen Primidealbewertungen verifiziert. Große Exponenten skalieren nur
ganzzahlige Bewertungsvektoren; weder `nffactorback` noch eine große
Idealpotenz ist nötig. Producer und Readback binden außerdem die
Generatorordnungsziele und die vollständigen 16 S-Primidealziele gegen
Substitution.

Schema, Freeze, Quellenakte, Proofnote, Producer, unabhängiger Readback,
Vertragsprüfer und Hashmanifest liegen vor. Der direkte prozessfreie Audit
bestand `131360/131360` Prüfungen; Manifest-SHA-256:
`af871486d71a9829bc34479e49646300521fa0122e6f4bb1bb47bdfa82197596`.
Keines der drei vorbereiteten Skripte wurde ausgeführt. Daher ist der
konkrete V166-Overflow nicht als gelöst nachgewiesen und
`c_2=delta_(1,1)` bleibt unbekannt. V180 hat die kompakte und die
ausgeschriebene Zeugenform inzwischen additiv in das vollständige
Zwei-Lane-Paket integriert. Der Meilensteinstand bleibt
`15/35 = 42,9 %`.

## V178 — unabhängiger Neuaufbau, Lane-Readback und Nullaggregator

V178 schließt die in V177 bewusst offen gelassene Abnahmeebene. Die
mathematische Aussage und die operative Sicherung werden ausdrücklich
getrennt. Schon ein vollständig verifiziertes V177-Nullpaket genügt für

\[
\operatorname{Cl}(\mathcal O_{K_2,S})[3]=0,
\]

weil die tatsächliche S-Klassengruppe Quotient des expliziten berechneten
S-Quotienten ist und dessen Ordnung im Nullast prim zu drei ist. Eine zweite
Lane verstärkt diesen Gruppensatz nicht; sie kontrolliert projektintern
gemeinsame Implementierungs-, Serialisierungs- und Übertragungsfehler.

Lane B muss ohne Resume aus dem eingefrorenen Polynom und der S-Stütze neu
aufgebaut werden. Ihre Ausgabe- und Checkpointpfade waren vorher abwesend,
Run-ID und Pakethash sind verschieden, und mindestens Host, Engine oder
Producerhash unterscheidet sich. Ein gleicher deterministischer
Checkpointhash widerlegt Unabhängigkeit nicht; ein verschiedener Hash
beweist sie allein ebenfalls nicht. Die Attestation bleibt daher operativ
und ist kein kryptographischer Nichtkopierbeweis.

Der vorbereitete Readback rekonstruiert später Polynom, Integralbasis,
`nfcertify`, `bnfcertify(bnf,1)`, Generatorordnungsrelationen, sieben
Primzerlegungen, genau 16 S-Primideallogs und
`D=U R_S^{\mathsf T} V`. Der Aggregator vergleicht keine
präsentationsabhängigen Generator-HNF oder Smith-Koordinaten. Nur zwei
vollständige Nullreadbacks plus Unabhängigkeitsattestation dürfen
`PASS_CERTIFIED_DELTA_1_1_ZERO_ONE_SIDED` ausgeben.

Der direkte prozessfreie Audit bestand `112733/112733` Prüfungen. Readback,
Aggregator, Vertragsprüfer und BNF-Rechnung wurden nicht ausgeführt.
`c_2=delta_(1,1)` bleibt unbekannt; der Meilensteinstand bleibt
`15/35 = 42,9 %`. V179 hat den kompakten, faktorisierten
Hauptidealzeugenast inzwischen als getrennten Vertrag geschlossen.

## V177 — konkreter einseitiger Nullast-Sidecar

V177 setzt die branchengerechte V176-Logik in einen hashgebundenen,
später ausführbaren Sidecar um. Seine 14 Pflichtblöcke umfassen
Maximalordnung, gewöhnliche Klassengruppenpräsentation,
Generatorordnungsrelationen, die vollständige Zerlegung der sieben
rationalen Supportprimzahlen in 16 Primideale, deren explizite Klassenlogs
mit Hauptidealzeugen und die transponierte Smith-Matrix
`A_S=R_S^{\mathsf T}` mit `D=U A_S V`.

Der Statusautomat ist streng asymmetrisch. Ein berechneter 3-Rang null wird
nur zu
`PRIMARY_ZERO_CERTIFICATE_READY_AWAITING_INDEPENDENT_READBACK`. Ein
positiver flag‑1-Kandidat bleibt
`INCONCLUSIVE_POSITIVE_CANDIDATE_ONE_SIDED_ONLY`. Einen finalen
`PASS_CERTIFIED_DELTA_1_1_ZERO_ONE_SIDED` darf erst ein Aggregator nach
einem zweiten, unabhängig aus dem Polynom aufgebauten BNF-Paket ausgeben.

Der prozessfreie Direktaudit bestand `211519/211519` Prüfungen. Producer,
Vertragsprüfer und `bnfinit` wurden nicht ausgeführt; die zugehörigen
Ergebnis- und Checkpointdateien sind abwesend. V177 beseitigt damit die
Ausgabe- und Beweislogikblockade, nicht die historische Laufzeitbarriere der
quartischen BNF-Initialisierung. `c_2=delta_(1,1)` bleibt unbekannt, und
der operative Meilensteinstand ändert sich nicht. V178 hat den unabhängigen
Readback- und Aggregatorvertrag inzwischen geschlossen, ohne ihn
auszuführen.

## V176 — branchengerechter Beweisträger für den offenen Quartikrang

Der vorhandene V168-Minimalrunner gibt abstrakte gewöhnliche und
S-Klassengruppeninvarianten aus. Sein Verifikator rekonstruiert daraus den
3-Rang und prüft Metadaten, kann aber die Vollständigkeit der
Klassengruppenrechnung nicht selbst tragen. `proof_mode=True` ist nur ein
Softwaremodus, kein exportierter Beweis.

V176 fordert deshalb zwölf gebundene Blöcke: Körper und Maximalordnung, alle
16 S-Primideale, explizite gewöhnliche Klassengeneratorideale und
Hauptidealrelationen, Klassenlogs der S-Primideale, vollständige
Relationsmatrix, Smith-Diagonale samt unimodularen Transformationen,
Vollständigkeitskapsel, unabhängigen Zweitreadback und enge Claim-Grenze.

Mathematisch ist die Branchentrennung exakt. Zertifiziert
`bnfcertify(bnf,1)=1` die tatsächliche gewöhnliche Klassengruppe als
Quotient der berechneten Präsentation, dann ist die tatsächliche
S-Klassengruppe Quotient des explizit berechneten S-Quotienten. Ist dessen
Ordnung prim zu drei, folgt `c_2=delta_(1,1)=0`. Ist sein 3-Rang positiv,
folgt daraus noch kein positiver tatsächlicher Rang; zusätzliche Relationen
können ihn töten. Dafür werden voller `bnfcertify` oder passende unabhängige
Untergrenzen verlangt. Direktaudit `33824/33824`. Der konkrete Rang bleibt
offen.

## Jüngster Hauptfortschritt am AFB-Anker

### v148: vierte unabhängige S-Einheitenrichtung

Für

```text
eta = -1632642743 - 254767034*zeta_3
```

wurde ein expliziter Eisenstein-Primzeugen konstruiert. Seine Symbolspalte ist
von den drei vorher bekannten Spalten unabhängig. Damit gilt erstmals exakt

```text
4 <= q_1 <= 13,
v3(h_(E_1,S_1)) <= alpha_1 <= v3(h_(E_1,S_1)) + 9.
```

Der Rang stieg von drei auf vier. Dies ist ein positiver mathematischer
Fortschritt, aber noch keine Bestimmung von `q_1`.

### v149 bis v151: drei natürliche Quotientenwege sauber abgegrenzt

- v149 prüfte 704.646 Auswertungen und 704.583 verschiedene algebraische
  Kandidaten in den zertifizierten Suchboxen. Es gab keinen neuen relativen
  S-Einheitenfaktor.
- v150 schloss den konjugierten Norm-eins-Quotientenweg global durch ein
  Koprimheitsargument außerhalb der Stellen über drei.
- v151 fand unter allen 704.583 Kandidaten keine Außen-S-Kofaktorkollision;
  damit existiert innerhalb dieser vollständigen Boxen kein nichtkonjugiertes
  Quotientenpaar.

Diese drei Negativresultate schließen jeweils genau den deklarierten Weg, nicht
die vollständige S-Einheitengruppe.

### v152: technische Idealreduktionsblockade beseitigt

Die PARI-Semantik

```text
idealred(nf,[I,1]) = [J,t]  mit  I = (t)J
```

wurde für 674 deduplizierte strukturierte S-Ideale exakt nachverfolgt. Dabei
wurde eine frühere Schemaannahme korrigiert: `zeta`, `y` und `alpha` sind
S-Einheiten, aber nur `zeta` erzeugt das Einheitsideal; `y` und `alpha`
besitzen nichttriviale S-Hauptidealprofile. Der Lauf lieferte 224
nichttriviale Hauptfaktoren, darunter 174 Fälle mit Außen-S-Kompensation, und
23 verschiedene zulässige S-Einheiten. Die v148-Relation wurde wiedergefunden,
aber der Symbolrang blieb vier. Alle 674 Zertifikate wurden unabhängig
rekonstruiert; Verifikator `17/17`, Audit `18/18`, Mutationen `6/6` verworfen.

### v153: exakte Restidealkollisionen vollständig ausgewertet

Aus

```text
I_i=(t_i)J_i,  I_j=(t_j)J_j
```

und der exakten Gleichheit der von S-Anteilen befreiten Restideale folgt, dass
`t_i/t_j` eine S-Einheit ist. Ein Referenzelement pro Restidealklasse spannt
alle paarweisen Quotientensymbole dieser Klasse.

Die 174 Außen-S-Fälle zerfallen in 104 Restnormen, aber in 166 exakte
Restidealklassen. Nur acht Zweierklassen sind echte Außenrestkollisionen.
Zusammen mit der Restklasse `(1)` wurden 507 Referenzquotienten zu 26
verschiedenen nichttrivialen S-Einheiten dedupliziert: 23 stammen aus der
Einheitsrestklasse, drei sind neue algebraische Außenkollisionsquotienten. Alle
liegen im bekannten Rang-4-Raum. Ergebnis: neue explizite Elemente, aber keine
fünfte Symbolrichtung. Unabhängiger Verifikator `17/17`, Audit `19/19`,
Mutationen `7/7` verworfen.

Die v152-/v153-Aussagen sind vollständig für die 674 getesteten Ideale. Sie
sind ausdrücklich kein globaler Vollständigkeitssatz über den gesamten
Relationenverband.

### v154: positive kreuzprimäre Zweierfamilie vollständig geschlossen

V154 ergänzt die v152-Familie um alle Produkte `P^e Q^f`, bei denen `P` und
`Q` über verschiedenen rationalen Supportprimzahlen liegen und
`1 <= e,f <= 4` gilt. Aus 184 Primidealpaaren und 16 Exponentenpaaren
entstehen exakt 2.944 neue Ideale. Sämtliche Identitäten `I=(t)J` bestanden.

Der Lauf lieferte 930 nichttriviale Hauptfaktoren, 655 Fälle mit
Außen-S-Kompensation und 16 direkte S-Einheiten, davon zwölf neu gegenüber
den direkten v152-Elementen. Die gemeinsame v152+v154-Familie umfasst 3.618
Ideale in 783 exakten Restidealklassen. 23 Außenrestklassen sind echte
Kollisionsgruppen. Aus 2.835 Referenzquotienten bleiben nach algebraischer
Deduplikation 48 verschiedene S-Einheiten: alle 26 v153-Elemente und 22 neue.

Keine der 48 Symbolspalten verlässt den bekannten Rang-4-Raum. Unabhängiger
Neuaufbau `21/21` mit `2.944/2.944` Zertifikaten und `48/48` echten
`idealred`-Wiederholungen; Audit `22/22`, Mutationen `10/10` verworfen. Damit
ist diese vollständige positive kreuzprimäre Zweierschicht negativ
geschlossen, nicht jedoch der gesamte Relationenverband.

### v155: vollständiger exakter Relationenverband der vorhandenen Restideale geschlossen

Die 782 verschiedenen nichttrivialen Außenrestidealrepräsentanten der
vereinigten v152+v154-Familie wurden vollständig in 2.259 Außenprimideale
faktorisiert. Ihre ganzzahlige Exponentenmatrix hat 3.031 Nichtnulleinträge und
Rang 782 modulo jeder der drei präregistrierten Primzahlen `1000003`,
`1000033` und `1000037`. Damit ist ihr rationaler Zeilenrang exakt 782 und der
ganzzahlige Linkskern null.

Folglich zerfällt jede exakte multiplikative Außenideal-Cancellation innerhalb
der gesamten endlichen Familie in Relationen derselben
Restideal-Gleichheitsklasse. Diese wurden bereits in v154 vollständig durch
die 48 deduplizierten Referenzquotienten erfasst. Der Symbolrang bleibt
`4 → 4`; es gibt innerhalb der v152+v154-Familie keine fünfte Richtung, auch
nicht durch beliebige ganzzahlige Produkte oder Quotienten ihrer vorhandenen
Restideale.

Der unabhängige Sage-Neuaufbau bestand `19/19` Checks und erhielt mit der neuen
Primzahl `1000039` erneut Rang 782. Der reine Python-Audit rekonstruierte die
Matrix modulo `1000081`, bestand `26/26` und verwarf `14/14` Mutationen.
Ausführlich:
`_proof-notes/MG_AFB_FREY_L3_V155_B2_RESIDUAL_IDEAL_RELATION_LATTICE_FULL_RANK_NOGO_2026-07-19.md`.
Dies ist keine S-Klassengruppenrechnung, weil Gleichheit modulo beliebigen
Außenhauptidealen nicht erfasst wird.

### v156: Tau-äquivariante Obergrenze `q_1<=11`

Die technische Klassengruppenblockade wurde für eine echte Verbesserung
umgangen. Die quadratische Involution von `E_1/F_1` zerlegt die 21 endlichen
S-Primideale exakt in elf Fixorbits und fünf Zweierorbits, entsprechend den 16
endlichen S-Primidealen von `F_1`. Unter den 14 in `E_2/E_1` verzweigten
Stellen liegen sechs Fixorbits und vier Zweierorbits.

Dirichlets S-Einheitensatz gibt Dimension 18 für die `F_1`-S-Einheiten
modulo Kuben und Dimension 25 für die `E_1`-S-Einheiten modulo Kuben. Der
erste Raum injiziert über den Normtrick in den Tau-Plusraum des zweiten;
folglich hat dessen Minusraum Dimension höchstens sieben. Auf der durch
globale Reziprozität bestimmten 13-dimensionalen lokalen Zielhyperebene wirkt
Tau verdreht als negative Stellenpermutation. Ihre Plus-/Minusdimensionen
sind exakt `4+9`. Äquivariante Rangabschätzung liefert daher

```text
q_1 <= 4 + min(7,9) = 11.
```

Zusammen mit dem v148-Zeugenrang vier gilt nun `4<=q_1<=11`. Hauptlauf
`21/21`, unabhängiger Sage-Homomorphismus- und Matrixaufbau `27/27`, reiner
Python-Audit mit erneuter Gauß-Elimination und `20/20` verworfenen Mutationen.
Ausführlich:
`_proof-notes/MG_AFB_FREY_L3_V156_B2_TAU_EQUIVARIANT_SUNIT_RANK_CEILING_2026-07-19.md`.
Der exakte Wert von `q_1`, der Klassenzahlterm und die Familienuniformität
bleiben offen.

### v157: vollständige positive `F_1`-Zweiprimfamilie ohne neue Plusrichtung

Die v156-Zerlegung wurde auf die 48 bekannten v154-Symbolspalten angewandt.
Ihr signierter Rang ist exakt

```text
Gesamtrang 4 = Tau-Plusrang 2 + Tau-Minusrang 2.
```

Da `F_1` der Tau-Fixkörper ist, können `F_1`-S-Einheiten ausschließlich den
höchstens vierdimensionalen Plusraum erweitern. Deshalb wurde vor dem ersten
`idealred`-Aufruf eine vollständige Familie aus allen 16 Einprimidealen bis
Exponent zwölf und sämtlichen 120 Zweiprimidealpaaren mit Exponenten
`1..4`, ergänzt um rationale Hauptideale sowie `(y)` und `(alpha)`,
eingefroren. Nach Deduplikation umfasst sie 2.117 Ideale.

Alle 2.117 Identitäten `I=(t)J` bestanden. Die reduzierten Ideale zerfallen
in 421 exakte S-abgestrippte Restidealklassen, darunter 34
Kollisionsklassen mit 1.696 Referenzquotienten. Nach exakter
Hauptidealfaktorisierung und algebraischer Deduplikation bleiben 55
verschiedene `F_1`-S-Einheiten. Sämtliche Symbolspalten sind verdreht
Tau-plus, ihre gemeinsame Spanne hat aber weiterhin nur Rang zwei.

Der unabhängige Verifikator wiederholte 2.117/2.117 `idealred`-Rundläufe und
bestand `26/26`; der Python-Audit verwarf `22/22` Mutationen. Damit ist die
gesamte eingefrorene positive Ein- und Zweiprimfamilie einschließlich aller
exakten Restidealkollisionen als Quelle einer dritten Plusrichtung negativ
geschlossen. Die Wasserlinie bleibt unverändert. Volltext:
`_proof-notes/MG_AFB_FREY_L3_V157_B2_F1_TRACKED_IDEALRED_PLUS_RANK_NOGO_2026-07-19.md`.

### v158: relativer Fünfrichtungswürfel ohne neue Minusrichtung

Die fünf v156-Zweierorbits liefern die exakten gebrochenen Verhältnisideale
`R_i=P_i/tau(P_i)`. Vor dem ersten neuen `idealred`-Aufruf wurden
sämtliche 3.125 Exponentenvektoren in `{0,1,2,3,4}^5` eingefroren. Ihre
Quotienten decken alle Koeffizientenvektoren in `[-4,4]^5` ab.

Alle 3.125 Identitäten `I=(t)J` bestanden. Die Rechnung ergab 1.921 exakte
S-abgestrippte Restidealklassen, 927 Kollisionsklassen, 1.204 rohe
Referenzquotienten, 1.162 nichttriviale Quotienten und 29 direkte Treffer.
Insgesamt entstanden 1.191 rohe exakte S-Einheitenquellen. Nach
Antisymmetrisierung `u/tau(u)` werden 70 trivial; die verbleibenden 1.121
Quellenidentitäten kollabieren auf sieben verschiedene norm-eins-S-Einheiten.

Alle sieben Symbolspalten sind verdreht Tau-minus. Ihre Spanne hat Rang zwei
und liegt vollständig im bekannten Minusrang-zwei-Raum. Der unabhängige
Vollneuaufbau bestätigte `3.125/3.125` Rundläufe und Zertifikate mit
`24/24` Checks; der Python-Audit verwarf `30/30` Mutationen. Damit ist der
vollständige nachverfolgte Fünfrichtungswürfel einschließlich aller exakten
Restidealkollisionen als Quelle einer dritten Minusrichtung negativ
geschlossen. Nicht geschlossen ist der vollständige Hauptidealrelationenverband.
Volltext:
`_proof-notes/MG_AFB_FREY_L3_V158_B2_RELATIVE_TAU_MINUS_RATIO_IDEALRED_NOGO_2026-07-19.md`.

### v159: duale Kummer-Linien-Reziprozität im bekannten Quellenraum exakt negativ

Der nach v158 naheliegende duale Weg wurde vor der ersten
Kandidatenauswertung eingefroren. Der Quellenraum besteht exakt aus den 48
v154-Quotienteneinheiten, den 55 nach `E_1` eingebetteten v157-`F_1`-Einheiten
und den sieben v158-Tau-minus-Einheiten, insgesamt 110 Spalten über `F_3`.
Gesucht wurden globale Kummerklassen, die an den 13 zahm verzweigten Stellen
auf der jeweiligen Radikandenlinie liegen und an den sieben übrigen zahmen
Stellen sowie an der eindeutigen Stelle über drei lokal kubisch sind. Eine
solche Klasse hätte über die globale Hilbert-Produktformel eine universelle
Relation zwischen den 13 lokalen Normcharakteren geliefert.

Die exakte Bedingungsmatrix hat Format `37×110`, Rang zwölf und damit
Kerndimension 98. Die zugehörige Koeffizientenmatrix hat Format `13×110`, aber
das Bild des gesamten Bedingungskerns unter dieser Matrix besitzt Rang null.
Es gibt daher im eingefrorenen Quellenraum keinen nichttrivialen dualen
Reziprozitätszeugen. Der Primärlauf prüfte alle 110 S-Einheiten und alle 110
gespeicherten Symbolspalten erneut und bestand `24/24` Checks.

Ein unabhängiger Rückwärtsneuaufbau verwendete an der wilden Stelle absichtlich
`P^8` statt `P^7` und die Rangformel
`rang([D;C])-rang(D)`. Beide Ränge sind zwölf; `25/25` Checks bestanden. Ein
reiner Python-Audit rekonstruierte die Matrizen aus den gespeicherten
Lokalklassen, bestand `34/34` Strukturprüfungen und verwarf `30/30` gezielte
Mutationen. Weder BNF noch eine neue `idealred`-Familie oder ein nachträglicher
Koeffizientenkasten wurden verwendet.

Dies ist ein exakter No-Go für den Span der 110 bekannten expliziten
S-Einheiten, aber kein Vollständigkeitssatz für den dualen Selmerraum oder die
3-primäre S-Klassengruppe. Die Wasserlinie bleibt unverändert. Volltext:
`_proof-notes/MG_AFB_FREY_L3_V159_DUAL_KUMMER_LINE_RECIPROCITY_NOGO_2026-07-19.md`.

### v160: Außenrestideale liefern auch modulo drei keine neue Kummerquelle

V155 hatte exakte Außenidealcancellation in der vollständigen v152+v154-Familie
geschlossen. V160 prüft die echt schwächere und für Kummertheorie relevante
Bedingung: Außenbewertungen müssen nicht verschwinden, sondern nur durch drei
teilbar sein. Dafür wurde vor der ersten Rangmessung die gespeicherte
Exponentenmatrix der 782 Außenrestidealrepräsentanten in 2.259
Außenprimidealspalten eingefroren.

Die 782×2.259-Matrix mit 3.031 ganzzahligen Nichtnulleinträgen hat auch über
`F_3` vollen Zeilenrang 782. Ihr Linkskern modulo drei ist daher null. Somit
erzeugt keine nichttriviale Kombination der 782 expliziten Hauptfaktoren eine
neue Kummerklasse mit überall durch drei teilbaren Außenbewertungen.

Die 782 Repräsentanten zusammen mit den 48 in v154 enthaltenen innerklassigen
S-Einheitenquotienten spannen alle 829 Außenrestidealdatensätze auf. Diese 48
Quotienten liegen im bereits durch v159 vollständig geprüften 110-Einheitenraum.
Damit ist der kombinierte endliche Quellenraum aus allen 829 Datensätzen und
den v159-Einheiten negativ geschlossen.

Primärrechnung `18/18`, unabhängiger spaltenorientierter Rückwärtsneuaufbau
`21/21`, Struktur- und Mutationsaudit `10/10` mit `30/30` verworfenen
Mutationen. Weder BNF noch neue `idealred`-Aufrufe wurden verwendet. Dies ist
kein Vollständigkeitssatz für den gesamten Hauptidealrelationenverband, die
S-Klassengruppe oder den dualen Selmerraum. Die Wasserlinie bleibt
unverändert. Volltext:
`_proof-notes/MG_AFB_FREY_L3_V160_RESIDUAL_IDEAL_MOD3_KUMMER_KERNEL_NOGO_2026-07-19.md`.

### v161: vollständige quadratfreie Dreiprimschicht ohne neue Hauptfaktorquelle

V161 erweitert die bisherige endliche Idealfamilie strukturell um exakt alle
quadratfreien Produkte aus je einem der 21 endlichen `E_1`-Primideale über drei
paarweise verschiedenen rationalen Supportprimzahlen. Aus den sieben
Fasergrößen `4,1,2,2,4,4,4` entstehen vorab exakt 868 Kandidaten.

Alle 868 nachverfolgten Identitäten `I=(t)J` bestanden. In jedem einzelnen Fall
war der Hauptfaktor jedoch trivial, also `t=1`. Deshalb entstehen weder neue
Kummerquellenzeilen noch neue Außenprimidealspalten. Die augmentierte Matrix ist
identisch mit dem alten v160-Block: 782 Zeilen, 2.259 Spalten, Rang 782 über
`F_3` und Linkskerndimension null. Primärrechnung `16/16`; unabhängige
Rückrekonstruktion aller 868 Datensätze `18/18`.

Der eingefrorene Originalaudit hatte für zehn seiner Mutationen neue
Außenfaktoren vorausgesetzt. Wegen des tatsächlich eingetretenen
Null-Außenfaktor-Falls brach er geschlossen bei nur 15 erzeugbaren Mutationen ab.
Die Abweichung wurde vor dem Ergänzungslauf transparent festgehalten; der
resultatspezifische Audit verwendete dieselbe eingefrorene Baseline und verwarf
`30/30` Kandidaten-, Identitäts-, Parent-, Status- und Hashmutationen bei
`11/11` grünen Strukturprüfungen. Primärdaten, Verifikation, Freeze und
Originalaudit blieben unverändert.

Damit ist die vollständige quadratfreie kreuzrationale Dreiprimschicht als
Quelle einer neuen Modulo-drei-Kummerklasse negativ geschlossen. Nicht erfasst
sind höhere oder negative Exponenten, mehrfach verwendete rationale Fasern, der
vollständige Hauptidealrelationenverband, die S-Klassengruppe oder der duale
Selmerraum. Die Wasserlinie bleibt unverändert. Volltext:
`_proof-notes/MG_AFB_FREY_L3_V161_CROSS_RATIONAL_SQUAREFREE_TRIPLE_MOD3_KUMMER_NOGO_2026-07-19.md`.

## Exakte aktuelle Wasserlinie

Bewiesen und belastbar ist:

```text
4 <= q_1 <= 11,
alpha_1 = v3(h_(E_1,S_1)) + 13 - q_1,
v3(h_(E_1,S_1)) + 2 <= alpha_1 <= v3(h_(E_1,S_1)) + 9.
```

Weiterhin unbekannt sind insbesondere:

- der exakte Wert von `q_1` und die vollständige S-Einheitengruppe;
- die S-Klassengruppe beziehungsweise ihr relevanter Minus-3-Rang;
- die Hebungsobstruktion `kappa_1`;
- die globale Kummerbasis und der Rang der vorbereiteten Lokalisierungsmatrix;
- eine familienuniforme Defekt-, L3- oder JBOUND-Schranke;
- die HCT-Transportgates `AT-3`, `AT-4`, `AT-5` und damit abc.

### v162: globale S4-/Resolventenroute als explorativer Befund

Der Wechsel von weiteren kleinen `idealred`-Boxen zu einer globalen
Zwischenkörperanalyse hat eine strukturell neue Spur ergeben. Das quartische
Feld `F_1` besitzt S4-Galoisabschluss; `E_1=F_1(zeta_3)` ist über `F_1` an
allen endlichen Stellen unverzweigt. Seine kubische Resolvente ist nach einer
expliziten Skalierung das reine kubische Feld

```text
R = Q(cuberoot(m)),
m = 41*383*2314485018667986943
  = 36344358248143398965929.
```

Ein explorativer PARI-Lauf ohne Beweismodus zeigt für `R` eine Klassengruppe
mit Invarianten `[3]`, erzeugt durch eine Primidealklasse über `2`. Wäre dies
unbedingt zertifiziert, würde die zum Projekt-S-Support gehörende Stelle über
`2` diese 3-Klasse in der S-Klassengruppe töten. Die nötige
`bnfcertify()`-Zertifizierung wurde innerhalb des lokalen Drei-Minuten-Limits
nicht abgeschlossen. Der Befund ist daher ausdrücklich kein unbedingter
Klassenzahlclaim.

Eine gefundene S4-Brauer-Relation koppelt `E_1` und `F_1` an die kubische
Resolvente `R`, den quadratischen Körper `Q(sqrt(-3))` und einen noch
aufzubauenden sextischen Fixkörper. Regulator-, Einheitenindex- und
3-Klassenbeiträge dieses Sextikkörpers sind noch offen. Deshalb folgt aus dem
explorativen Resolventenbefund derzeit weder der gesuchte Minus-3-Rang noch
ein neuer Wert von `q_1`. Volltext:
`_proof-notes/MG_AFB_FREY_L3_V162_S4_CUBIC_RESOLVENT_EXPLORATORY_ROUTE_2026-07-19.md`.

### v163: exakte 3‑lokale S4-Permutationsisogenie und sextische Defektreduktion

Die in v162 ausdrücklich offen gelassene Entscheidungsbrücke ist nun
geschlossen. Für den S4-Galoisabschluss (L) des quartischen AFB-Feldes
werden die Fixkörper

\[
 E=L^{C_3},\quad M=L^{C_4},\quad F=L^{S_3},\quad
 R=L^{D_4},\quad K=L^{A_4}=\mathbf Q(\sqrt{-3})
\]

verwendet. Die exakte Permutationsrelation

\[
 [S_4/C_3]-[S_4/C_4]-[S_4/S_3]+[S_4/D_4]
 -[S_4/A_4]+[S_4/S_4]=0
\]

wird durch eine ganzzahlige äquivariante `12×12`-Matrix mit
`det=90112=2^13*11` realisiert. Sie ist modulo drei invertierbar. Daher ist
die induzierte Norm-/Erweiterungskorrespondenz auf den 3‑Primärteilen der
S‑Klassengruppen ein Isomorphismus. Die quadratischen Zerlegungen für
`E/F`, `M/R` und `K/Q`, die Trivialität der Klassengruppen von `Q` und
`Q(sqrt(-3))` sowie die Kürzung endlicher abelscher 3‑Gruppen ergeben

\[
 \operatorname{Cl}_{S_E}(E)\{3\}^{-}
 \cong
 \operatorname{Cl}_{S_M}(M)\{3\}^{-}.
\]

Zusammen mit v138 folgt für den strikten Kummerdefekt exakt

\[
 \boxed{
 \delta_{1,1}=
 \dim_{\mathbf F_3}
 (\operatorname{Cl}(\mathcal O_{M,S_M})/3)^-.}
\]

Der sextische Fixkörper besitzt das explizite Modell

```text
u^3 = 36344358248143398965929,
R = Q(u),
M = R(sqrt(-3*(1+4422248*u))).
```

Das Sage-Hauptzertifikat besteht `18/18` exakte Prüfungen einschließlich
aller 24 Äquivarianztests und beider Adjunktenidentitäten. Ein unabhängiger
reiner Python-Neuaufbau ohne Sage oder Import des Hauptergebnisses besteht
`11/11` Prüfungen und findet eine zweite modulo drei invertierbare Matrix
mit `det=-2^13*7`. Der Freeze ist transparent als nachträglicher
Entdeckungsfreeze, nicht als Präregistrierung, gekennzeichnet.

Damit ist die zuvor befürchtete 3‑adische Regulator-/Einheitenindexblockade
aufgelöst und der Einzelanker von Grad acht auf Grad sechs reduziert. Offen
bleiben der konkrete relative Minus‑3‑Rang von `M/R`, sein möglicher
familienuniformer Ersatz und dadurch weiterhin L3, JBOUND und abc. Der
Meilensteinstand bleibt `15/35 = 42,9 %`. Volltext:
`_proof-notes/MG_AFB_FREY_L3_V163_S4_3LOCAL_PERMUTATION_ISOGENY_MINUS_SCLASS_REDUCTION_2026-07-19.md`.

## Aktiver Compute-Hauptpfad

Der ursprüngliche Streaming-P3.2b-Lauf ist mit Exitcode 1 fehlgeschlagen; sein
einzig sicherer Ankerbefund bleibt `[2]`. Die technische Speicherblockade wurde
durch den Compact-Pfad beseitigt. Laut synchronisiertem Checkpoint vom
2026-07-19, 00:18 Uhr ist der Compact-Job weiterhin `RUNNING` am ersten Anker
`PD2-08-Q5`, Phase `primary_reverse`, mit `forward_dimension=2` und noch ohne
abgeschlossene Zeile. Der am 19.07.2026 um 07:17 Uhr synchronisierte
Queue-Runnerstatus meldet auf dem local compute server denselben Job mit PID 66141 als
laufend. Ein mathematisches Outcome liegt daher noch nicht
vor; Router, Adresstrennung und Folgelanes warten korrekt.

## Unabhängige Reviews

Die beiden tragenden K2-Reviewausgänge vom 2026-07-17 wurden vollständig
gelesen:

- `REVIEW_CLAUDE_K2_V126_2026-07-17.md`: Verdikt **BESTÄTIGT**;
  `K2: NEGATIV GESCHLOSSEN` wird getragen. Das entscheidet den K2-Kanal,
  nicht JBOUND.
- `REVIEW_K2_V92_V102_INDEPENDENT_2026-07-17.md`: Verdikt
  **PHASE4_K2_CHAIN_ACCEPTED**, kein kritischer oder hoher Befund. Der niedrige
  systemische Befund M1 verlangt bei künftigen hypothesentragenden Schritten
  gezielte Hypothesenmutationen; v152 und v153 erfüllen diese Härtungsrichtung
  bereits mit sechs beziehungsweise sieben verworfenen Mutationen.

Zusätzlich wurden der ausdrückliche Fable-5-Re-Review
`_results/AUDIT_REVIEW_FABLE5_2026-07-02.md` und seine spätere
Härtungsnotiz
`_proof-notes/MG_FABLE5_A1_B1_C1_review_hardening_2026-07-14.md`
vollständig erneut gelesen. Fable 5 bestätigte alle Hauptergebnisse des
Opus-4.8-Audits, schärfte aber fünf Punkte: Der frühere β-Befund war durch
eine nicht abgezogene freie Eigenlinie überzeichnet und wurde per exakter
SNF-Prüfung korrigiert; das flüchtige β-Skript wurde gesichert; der
`N=109`-Test belegt nur die Dual-Nullvektor-Form, nicht die volle
`B_N`-Identität; ein Atkin-Lehner-getwisteter Fallback bleibt sinnvoll; und
mehrere aktive Routen blieben außerhalb des damaligen Audits.

Die Härtung vom 14.07. besitzt bewusst null Evidenzgewicht: A1 ist auf realen
Kontrollmatrizen zertifiziert, aber für die Produktion offen; B1 schließt den
Altteil statisch, während die konkrete lokalisierte Reduktionsbindung offen
bleibt; C1 ist definitorisch geschlossen. Der maschinelle Status lautet
`FABLE5_STATIC_AND_CONTROL_HARDENING_COMPLETE_PRODUCTION_PENDING`. Daraus
folgt kein Produktions-, JBOUND- oder abc-Claim.

## V164 — lokaler proof-mode-Pilot für den sextischen Anker

Der nach v163 jetzt zielgenaue Einzelpilot wurde vor dem ersten `bnfinit`
präregistriert. Für das kubische Kontrollfeld `R` endete `bnfinit` nach
120,389 Sekunden mit dem nur bedingten Kandidaten `[3]`; die leichtere
Quotientenzertifizierung `bnfcertify(bnf,1)` überschritt anschließend das
600-Sekunden-Limit. Beim eigentlichen Grad‑6‑Feld `M` bestand `nfdisc`, aber
`bnfinit` lieferte innerhalb von 600,124 Sekunden und 702,215 MiB
Spitzenverbrauch noch kein Ergebnis. Folglich gibt es weder eine zertifizierte
S‑Klassengruppe noch einen Wert für den relativen Minus‑3‑Rang.

Der prozessinterne Sage-Alarm löste beim Aufräumen des abgebrochenen
PARI-Aufrufs einen Heap-Fehler aus. Die Diagnose reproduzierte als zusätzliche
Ursache die nachträgliche Mutation von `parisizemax` am globalen
Sage-PARI-Objekt. Das Ersatzbackend ist inzwischen implementiert und `8/8`
verifiziert: private CyPari-Worker, äußerer Prozessgruppen-Watchdog,
atomare Stufenfragmente und hashgeprüftes BNF-Resume. Ein realer
fünfsekündiger Timeout am sextischen `bnfinit` ließ den Elternprozess gesund
und keinen Teilcheckpoint zurück. Der Mac-Vertrag verwendet dieses Backend,
bleibt aber solange Compact-P3.2b läuft gesperrt. Volltexte:
`_proof-notes/MG_AFB_FREY_L3_V164_SEXTIC_SCLASS_3PRIMARY_LOCAL_PILOT_OUTCOME_2026-07-19.md`.
`_proof-notes/MG_AFB_FREY_L3_V164_PROCESS_ISOLATED_CYPARI_WATCHDOG_BACKEND_2026-07-19.md`.
Dies ist ein technischer Ressourcenbefund mit null Evidenzgewicht; v163 bleibt
der letzte Abschluss der eigentlichen Defektbrücke.

## V165 — exakte Radikandenidealfaktorisierung im sextischen Anker

Für `R=Q(u)`, `u^3=36344358248143398965929`, und
`d=-3*(1+4422248*u)` wurde die vollständige Idealfaktorisierung exakt
bestimmt. Es gilt

```text
Norm(1+4422248*u)
 = 3143158540081830139875700389863270974765569
 = 1772895524299677998337^2
```

und

```text
(d)=K^2*q,
Norm(K)=5318686572899033995011,
Norm(q)=3,
q_HNF=[3,2,0;0,1,0;0,0,1].
```

`q|3` ist der einzige Primidealfaktor von `(d)` mit ungeradem Exponenten.
Ein unabhängiger Neuaufbau ohne `bnfinit` bestätigt Norm, vollständiges
Faktorprofil, `K`, `q` und die exakte Idealrückmultiplikation mit `11/11`.

Die stärkere Elementreduktion blieb streng inkonklusiv. Der
Einzelthread-Flag‑0-BNF endete nach 101,068 Sekunden mit dem nur bedingten
Kandidaten `C3` und der bedingten `K`-Koordinate `[0]`, gab aber keinen
expliziten Generator aus. Der getrennte Flag‑1-Einheiten-BNF benötigte nach
transparent vorregistrierten Ressourcenreparaturen 3,2 GB Stack, endete nach
383,539 Sekunden und schrieb einen 283.606.537-Byte-Checkpoint; der
Generatorabruf überschritt anschließend sein 300‑Sekunden-Limit. Daher wird
weder `K` als prinzipal behauptet noch ein `gamma` mit `(gamma)=q` oder
`M=R(sqrt(gamma))` angegeben. Der Hauptstatus ist
`INCONCLUSIVE_RESOURCE_TIMEOUT`; theorem level gilt nur die oben genannte
Idealidentität. Volltext:
`_proof-notes/MG_AFB_FREY_L3_V165_RELATIVE_RADICAND_IDEAL_REDUCTION_2026-07-19.md`.
Der relative Minus‑3‑Rang, L3, JBOUND, abc und `15/35 = 42,9 %` bleiben
unverändert.

## V166 — kompakte Quadratklasse und generatorfreier Resolventen-Bypass

Die offizielle PARI-Faktorform wurde vor dem ersten Aufruf als eigener,
einmaliger 60‑Sekunden-Pilot präregistriert. Der Worker verwendete
`bnfisprincipal(bnf,K,5)` und endete nach 6,505 Sekunden mit
`PariError: overflow in lg()`, ohne eine Faktormatrix auszugeben. Daher lautet
der Rechenausgang streng `INCONCLUSIVE_COMPACT_OUTPUT`; es gibt keinen Retry,
keine Prinzipalitätsaussage und kein kompaktes `gamma`. Der unabhängige
Fail-closed-Audit bestätigt Präregistrierung, Ressourcenvertrag, fehlenden
Generatorclaim und Hashbindungen mit `10/10`.

Mathematisch ist zugleich geklärt, dass der Erzeuger kein kritisches Gate ist.
Das Feld `M=R(sqrt(d))` und die Quadratklasse `[d]` sind bereits explizit. Ein
`beta` mit `(beta)=K` würde nur den alternativen Vertreter
`gamma=d/beta^2` derselben Quadratklasse liefern, aber weder `M` noch
`Cl_S(M){3}^-` ändern. Der relative Minus‑3‑Rang kann daher direkt aus dem
vorhandenen relativen Polynom oder über die v139-Resolventenkorrespondenz
bestimmt werden.

Für den konkreten v163-Anker gilt jetzt als generatorfreie Ersatzfrage exakt

```text
N_str(R,M,S_R)=(3^delta_1,1-1)/2,
D(T/R)=D(M/R)=q,
Norm(q)=3.
```

Insbesondere ist `delta_1,1=0` genau dann, wenn kein striktes
nicht-galoissches kubisches Feld `T/R` mit quadratischer Resolvente `M`,
relativem Diskriminantenideal `q` und den festgelegten S-Bedingungen existiert.
Damit ist die v165-Prinzipalisierung nur noch eine optionale
Darstellungsverbesserung. Volltext:
`_proof-notes/MG_AFB_FREY_L3_V166_COMPACT_SQUARECLASS_AND_RESOLVENT_BYPASS_2026-07-19.md`.
Der Wert von `delta_1,1`, jede Uniformität, L3, JBOUND, abc und
`15/35 = 42,9 %` bleiben offen.

## V167 — Spiegelkörper und quartischer 3-Primär-Pivot

Im biquadratischen Kompositum `M(zeta_3)/R` ist der dritte quadratische
Zwischenkörper

```text
B=R(sqrt(1+4422248u)).
```

Cohen–Morras Fall (5) lässt die beiden Minusbedingungen des strikten
Kummerraums zu diesem Spiegelkörper absteigen. Im selben S4-Abschluss gilt
die kurze Permutationsrelation

```text
Ind_V4_nn - Ind_D4 - Ind_S3 + Ind_S4 = 0.
```

Das Hauptzertifikat realisiert sie durch eine ganzzahlige 7×7-Matrix mit
Determinante `-64=-2^6`; der unabhängige Neuaufbau findet eine andere Matrix
mit Determinante `-320=-2^6*5`. Beide sind modulo drei invertierbar. Nach der
quadratischen Plus-/Minuszerlegung und Kürzung des `R`-Anteils folgt exakt

```text
Cl_S(B){3}^- ≅ Cl_S(F_1){3},
delta_1,1 = dim_F3(Cl_S(F_1)/3).
```

Hauptlauf `23/23`, unabhängiger Verifikator `13/13`, Fail-closed-Audit
`9/9` und `25/25` verworfene Mutationen sind grün. Der erste unabhängige
Lauf stoppte wegen einer zum gewählten `D_4` unpassenden konkreten
Untergruppendarstellung; die transparente Korrektur änderte die primäre
Matrix und Aussage nicht. Volltext:
`_proof-notes/MG_AFB_FREY_L3_V167_MIRROR_STRICT_SELMER_S4_SHORT_ISOGENY_2026-07-19.md`.

V167 bestimmt den Rang noch nicht. Es verlegt den kürzesten bekannten
Einzelankerweg aber von einer schweren Grad-6-BNF beziehungsweise einer
allgemeinen Kubikfeldenumeration auf eine quartische 3-primäre
S-Klassengruppenfrage. L3, JBOUND, abc und `15/35 = 42,9 %` bleiben offen.

## V168 — V126/V167-Routenvereinigung und quartischer Minimalrunner

Der in V126 mit `K_2` und in V167 mit `F_1` bezeichnete quartische Körper
ist exakt dasselbe Feldmodell. Polynom, Signatur `(2,1)`,
Felddiskriminante und die 16 Stellen über dem siebenprimigen rationalen
Support stimmen überein. Deshalb ist die alte V126-Restzahl

```text
c_2 = dim_F3 Cl(O_(K_2,S))[3]
```

exakt der V167-Defekt:

```text
delta_1,1 = c_2.
```

Der vorhandene V126-Langlauf berechnet diesen Rang bereits vor seiner
nachgelagerten Kummerbasis und 11×11-Lokalisierung. V168 trennt die ersten
beiden proof-mode Stufen als Minimalrunner ab und schreibt den Rang sofort
als eigenen Ausgang. Freeze, Quellenakte, Runner, Strukturverifikator und
Hashmanifest sind vorbereitet. Wegen der gemeldeten störenden
Konsolenfenster wurde weder ein Syntaxcheck noch irgendein lokaler oder
externer Prozess gestartet. Die technische Ausführung bleibt bis zum
natürlichen Ende von Compact-P3.2b und einem frischen Mac-Ressourcengate
gesperrt. Der konkrete Rang, L3, JBOUND, abc und `15/35 = 42,9 %` bleiben
offen.

Der dokumentierte V147-Versuch bestätigt diese Sperre zusätzlich:
`pari_bnf(proof=False, units=False)` lieferte nach fünf Minuten keine
Invarianten. V168 sichert ein späteres Ergebnis früher, macht die
Klassengruppenberechnung selbst aber nicht leichter.

## V169 — All-Tiefen-Fehler des festen Quartikgitters

Der in V126 nur modulo neun sichtbare integrale Shapiro-Fehler ist jetzt
in jeder Tiefe exakt. Für `P` als Rang-drei-Augmentationsgitter der vier
Restpunkte gilt am Hilfsprimort `q_b`

```text
length H1(Q_qb,P(1)/3^n) = 2n + min(n,b),
length H1(Q_qb,Ad0/3^n)  = 2  + min(n,b).
```

Der Unterschied ist `2n-2`. Bei der Familientiefe `n=b` ergibt die
bereits bewiesene Kongruenz `q_b>=3^b-1` zusammen mit der Leiterformel

```text
(2b-2) log 3 < (1/2) log N_(0,b).
```

Damit ist der lokale Fehler genau mit der halben Logarithmuseinheit
verträglich, die nach dem quartischen `3/2`-Klassengruppenbudget bis zur
Zielkonstante zwei verbleibt. Der direkte prozessfreie Audit bestand
`7/7` Elternhashes, `551/551` Formelzeilen und `7/7` Familienzeilen.

Dies ist noch kein integraler Selmerabschluss. V170 schließt nachfolgend
einen Koeffizienten-Quasiisogeniekegel aus und zeigt, dass die vollen
Endgrade den `H1`-Unterschied exakt ausgleichen. Offen bleibt deshalb ein
Vergleich mit den tatsächlichen lokalen Selmerbedingungen.

## V170 — kein Koeffizienten-Shapiro-Kegel; Euler-Typecheck

Die in V169 offen gelassene einfachste Kegelkonstruktion ist nun negativ
geschlossen. Am Ort `q_b` wirkt die Trägheit auf dem festen Quartikgitter
trivial, während

```text
Ad(U(6))-1 = [[0,-12,-36],[0,0,6],[0,0,0]]
```

über `Q_3` Rang zwei besitzt. Die Trägheitsinvariantendimensionen sind
daher drei gegen eins. Es existiert keine Koeffizienten-Quasiisogenie und
kein von ihr induzierter torsionärer Shapiro-Kegel. Ebenso kann die
residuale Isomorphie ab Tiefe zwei nicht Galois-äquivariant angehoben
werden.

Für `m=min(n,b)` lautet die vollständige lokale Längendifferenz

```text
(Delta_H0,Delta_H1,Delta_H2)=(m-1,2n-2,2n-m-1).
```

Ihr Eulerdefekt ist exakt null. Bei `n=b` ist die Bilanz
`(b-1,2b-2,b-1)`: Der gesamte V169-`H1`-Überschuss wird durch die beiden
Endgrade ausgeglichen. Er darf deshalb nicht als bereits identifizierter
Fittingterm behandelt werden. Direkter prozessfreier Audit: `8/8`
Elternhashes und `3306/3306` Identitäten auf 551 Schichten. Volltext:
`_proof-notes/MG_AFB_FREY_L3_V170_COEFFICIENT_DERIVED_SHAPIRO_TORSION_CONE_NOGO_2026-07-19.md`.

An dieser Stufe blieb der Vergleich der tatsächlich **lokal bedingten**
Selmerkomplexe offen. V171 schließt im folgenden Abschnitt dessen lokalen
Determinanten-Typecheck; die globale Brücke sowie L3, JBOUND und abc
bleiben offen. `15/35 = 42,9 %` bleibt unverändert.

## V171 — natürliche Lokalquotienten haben Determinantenwert null

Für `A_n=Ad0/3^n` und `m=min(n,b)` liefert die kompatible
Invariantenklasse

```text
H0(Q_qb,A)=Z/3.
```

Da die lokale teilbare Bloch–Kato-Bedingung am generischen schlechten Ort
null ist, ist ihr endliches Urbild exakt der Kern von
`H1(A_n)->H1(A)` und besitzt in jeder Schicht Länge eins. Aus den
V170-Graden folgt für den lokalen Quotienten

```text
(length H1, length H2) = (m+1, m+1),
Euler-/Determinantenbewertung = 0.
```

Auf der quartischen `S`-Kummerseite liegt `q_b` in `S`; die lokale
Bedingung ist daher voll und der Quotient null. Der getrennte lokale
IKM-Kongruenz-/Tamagawafaktor von Länge eins bleibt bestehen und darf
nicht mit diesem kohomologischen Null-Defekt identifiziert werden.

Direkter prozessfreier Audit: `3335/3335` Prüfungen auf 551 Schichten.
Damit sind V169s `2b-2` und auch die Quotientenlänge `b+1` keine
wachsenden lokalen Determinantenlasten. Offen bleibt die globale
`S`-Einheiten-/Lokalisierungsdeterminante samt integralem
Shapiro-/Fittingvergleich. Volltext:
`_proof-notes/MG_AFB_FREY_L3_V171_IKM_QUARTIC_LOCAL_CONDITION_DETERMINANT_TYPECHECK_2026-07-19.md`.

## V172 — Regulator-Bypass im Nullast, Längen-No-go im Nichtnullast

Der globale V126-Nakayama-Vertrag wird nun mit der quartischen
`b=2`-Lokalisierung zusammengeführt. Für
`X_b=H_f^1(Q,A_b)` gilt

```text
Sel_IKM,res = X_b[3],
Sel_IKM,res = 0  <=>  X_b = 0  <=>  Fitt_O(X_b) = O.
```

Damit ist im gewünschten Einheits-Fittingast kein `3`-adischer
Regulator nötig. Für `b=2` lautet die exakte Formel

```text
dim Sel_IKM,res = 11 + c_2 - rank(lambda_2).
```

Der Kern verschwindet genau dann, wenn `c_2=0` und die vorbereitete
`11×11`-Lokalisierung modulo drei invertibel ist. V168 bestimmt später
`c_2`; nur im Nullast wird anschließend die V126-Matrix benötigt.

Im Nichtnullast gibt es keine residuale Längenobergrenze:
`O/(3^t) direct-sum (O/3)^(d-1)` besitzt feste Restdimension `d`,
aber Länge `t+d-1`; analog hat
`diag(3^t,1,...,1)` stets denselben Modulo-drei-Rang zehn, aber
Determinantenbewertung `t`. Dann ist ein nativer integraler Satz über
das adjungierte Selmer-/Kongruenzobjekt nötig. Direkter prozessfreier
Audit: `4356/4356`. Volltext:
`_proof-notes/MG_AFB_FREY_L3_V172_RESIDUAL_NAKAYAMA_REGULATOR_BYPASS_DICHOTOMY_2026-07-19.md`.

## V173 — Quelle gleich Ziel plus quartischer S-Klassenrang

Für jedes zulässige v126-Familienglied setze

```text
d_loc(b) = 2 + sum_(ell|N(E_0,b)) (g_ell,b - 1),
g_ell,b  = Zahl der Stellen von K_b über ell.
```

Die quartische Shapiro-/Kummerzerlegung, die familienweite Signatur
`(2,1)` und die S-Einheitenfolge liefern

```text
dim H1(Q,S,Ad0(E_b[3])) = d_loc(b) + c_b.
```

An jeder Niveauprimstelle ist die Dimension des tatsächlichen residualen
IKM-Quotienten

```text
dim(H1/Lres) = dim H0(Ad0(E_b[3])^*(1)) = g_ell,b - 1.
```

Am Dreierort beträgt der Quotient zwei. Daher gilt insgesamt

```text
dim Q_b = d_loc(b),
dim Sel_IKM,res(b) = d_loc(b) + c_b - rank(lambda_b) >= c_b.
```

Die Lokalisierung ist genau dann quadratisch, wenn `c_b=0`. In diesem
Nullrangast ist das Verschwinden genau die Nichtnullheit der
Lokalisierungsdeterminante modulo drei. Bei `c_b>0` ist Route A bereits
dimensionsbedingt ausgeschlossen.

Die Orbitformel erfasst auch residual skalare variable Orte: Vollständig
triviale projektive Restwirkung gibt vier lokale Stellen und einen
dreidimensionalen Quotienten. Quelle und Ziel wachsen also um denselben
Betrag; die noch offenen expliziten Koordinaten sind keine
Dimensionsblockade. Direkter prozessfreier Audit:
`196666/196666`. Volltext:
`_proof-notes/MG_AFB_FREY_L3_V173_FAMILY_RESIDUAL_DIMENSION_LOCALIZATION_SQUARENESS_2026-07-19.md`.

## V174 — kein struktureller Zwang zu positivem S-Klassenrang

V174 prüft die in V173 offengebliebene Alternative. Familienweit gilt

```text
D_(K_b) = -3 in Q*/Q*2,
alle möglichen ramifizierten Primzahlen von K_b/Q liegen in S_b.
```

Für die sieben gespeicherten Zeilen ist sogar exakt

```text
D_(K_b) = -3^3*41^2*product_(ell|s_b+1) ell^2.
```

Der Rang `c_b` parametrisiert daher nicht bloß Klassen ramifizierter
Primideale, sondern S-gesplittete, überall unverzweigte zyklische
Kubikerweiterungen von `K_b`. In der V167-Spiegelkörpererweiterung sind
alle Korrekturfaktoren der quadratischen ambigen S-Klassenformel
2-primär; die Formel kontrolliert den Plusanteil, während `c_b` im
Minusanteil liegt. Auch die modulo drei invertierbare S4-Korrespondenz
ist mit beiderseits trivialen Gruppen kompatibel.

Ein externer S4-Strukturzeuge der Signatur `(2,1)` mit Diskriminante
`-3888=-3*36^2`, Diskriminantenwurzelkörper `Q(sqrt(-3))`,
Einheitenrang zwei und trivialer Klassengruppe widerlegt zusätzlich
einen qualitativen Positivitätszwang. Er ist kein Familienmitglied und
kein Ersatz für die konkrete Rangrechnung.

Ergebnis:

```text
Kein vorhandenes Strukturdatum erzwingt c_b>0.
c_b=0 bleibt strukturell möglich, ist aber für kein ungerechnetes
Familienglied bewiesen.
```

Direkter prozessfreier Audit: `5473/5473`. Der vorbereitete
Python-Verifikator wurde nicht gestartet. Kein Klassenrang, keine
Lokalisierungsdeterminante und kein L3; `15/35` bleibt unverändert.

Volltext:
`_proof-notes/MG_AFB_FREY_L3_V174_QUARTIC_SCLASS_RANK_ZERO_OBSTRUCTION_AUDIT_2026-07-19.md`.

## V175 — formal endliche Zertifikate, aber kein operativer Alternativweg

Die äquivalente Nichtexistenz S-gesplitteter, überall endlich
unverzweigter zyklischer Kubikerweiterungen von `K_2` wurde in vier
vollständige Routen zerlegt. Ein hypothetisches `H` hätte Grad zwölf,
Signatur `(6,3)` und die exakte 140-stellige Diskriminante `D_H=D_K^3`.

Zwei BNF-bibliotheksfreie Vollständigkeitswege existieren formal:

- S-Klassenrelationen bis zur unbedingten Minkowski-Grenze
  `B_K≈2,25424067487·10^22`;
- absolute Grad-12-Hermite-/Hunter-Enumeration.

Beide sind nicht operativ. Kummer über `K_2(zeta_3)` benötigt wiederum
Einheiten und den 3-Klassenanteil des Grad-8-Körpers; relative
Binärkubikformen benötigen vollständige Steinitzklassen und eine bewiesene
Reduktionsdomäne. Eine beschränkte Polynomsuche ist daher kein
Ausschlussbeweis. V175 endet
`PASS_FORMAL_FINITE_CERTIFICATES_EXIST_NO_OPERATIONAL_BNF_INDEPENDENT_ROUTE`.
Direkter prozessfreier Audit: `132456/132456`. `c_2` bleibt offen; V168
bleibt der kürzeste direkte Rangweg.

## P5.2 — quantitatives adisches Sättigungs-Liftgate

Für Untermoduln \(A,B\) eines endlichen freien Moduls \(T\) über einem DVR
\(\mathcal O\), mit

\[
B^{\mathrm{sat}}=(B\otimes_{\mathcal O}K)\cap T
\]

und dem kleinsten Exponenten \(h_B\) mit
\(\pi^{h_B}B^{\mathrm{sat}}\subseteq B\), gilt bei
\(A_K\subseteq B_K\) für jedes \(n\geq h_B\) exakt

\[
A\subseteq B
\quad\Longleftrightarrow\quad
A\subseteq B+\pi^nT.
\]

Der Beweis benutzt
\(B^{\mathrm{sat}}\cap\pi^nT=\pi^nB^{\mathrm{sat}}\). Ohne generische
Span-Inklusion genügt keine einzelne feste Stufe: Die primitiven Linien
\(B=\mathcal Oe_1\) und
\(A_n=\mathcal O(e_1+\pi^ne_2)\) haben modulo \(\pi^n\) dasselbe Bild,
aber verschiedene generische Spannen. Das Rang-eins-Modell
\(B=\pi^h\mathcal Oe\), \(A=\pi^{h-1}\mathcal Oe\) zeigt zudem die
Optimalität der Schwelle \(n\geq h_B\).

Für die OLDNIL-Stufen
\(A_j=(N^j:I)\), \(B_j=(N^{j+1}:I)+I\) kann das vorbereitete
Modulo-\(2^8\)-Gate daher nur zusammen mit exakten integralen Stufenbasen,
\((A_j)_K\subseteq(B_j)_K\) und \(h_j\leq8\) zur integralen Inklusion
hochgestuft werden. Diese Produktionsbelege fehlen; P5.2 bleibt offen.

Hauptverifier `11/11` mit 2.803 Assertions und positivem/negativem
Zertifikatsreadback, unabhängige direkte
Quotienten-Enumeration `8/8` mit 1.095 Fällen. Ausführlich:
`_proof-notes/MG_HC0F_F2T_OLDNIL_ADIC_SATURATION_LIFT_2026-07-28.md`.

## P5.2 — generisches Augmentationskomponenten-Profil

Sei \(T\) eine endlichdimensionale kommutative augmentierte \(K\)-Algebra,
\(\lambda:T\to K\), \(I=\ker(\lambda)\) und \(N=\sqrt{0}\) das tatsächliche
Nilradikal. In der Artin-Zerlegung
\[
T=T_\lambda\times T_{\mathrm{away}},\qquad
I=\mathfrak m\times T_{\mathrm{away}},\qquad
N=\mathfrak m\times N_{\mathrm{away}}
\]
ist \(\mathfrak m\) das maximale Ideal des Augmentationsfaktors. Für
\(C_j=(N^j:I)\) gilt deshalb exakt
\[
C_j=(\mathfrak m^j:\mathfrak m)\times N_{\mathrm{away}}^j,\qquad
C_{j+1}+I=((\mathfrak m^{j+1}:\mathfrak m)+\mathfrak m)
          \times T_{\mathrm{away}}.
\]

Damit sind alle generischen Inklusionen
\[
(N^j:I)\subseteq (N^{j+1}:I)+I
\]
für \(j\ge2\) automatisch. Die erste Stufe gilt genau dann, wenn
\(\mathfrak m=0\), äquivalent zu
\[
\operatorname{Ann}_T(N)+I=T.
\]
Scheitert dieser Support-Test, ist die Obstruktion genau eindimensional und
wird von der Einheitsklasse erzeugt; dann kann auch keine integrale
Inklusion vorliegen.

Beim positiven `48/2`-Kontrollring liegt der Nilpotent auf dem entfernten
Faktor: aus \(D^2=-2D\), \(DA=-2A\), \(A^2=0\) und
\(\lambda(D)=\lambda(A)=0\) folgen der Away-Idempotent \(e=-D/2\) und
\(s=1+D/2\in\operatorname{Ann}(N)\) mit \(\lambda(s)=1\).

Für `240b6/2` ist der exakte Produktionsausgang weiterhin `NOT_RUN`. Ist
der Support-Test negativ, ist Gate 1 bereits generisch und damit integral
unmöglich. Ist er positiv, bleiben die exakten integralen Stufenbasen und
die Schranken \(h_j\le8\) zu zertifizieren. Hauptverifier `11/11` mit 139
Assertions; unabhängige direkte `F_3`-Enumeration `9/9` über sieben Modelle
und 423 Elemente. Ausführlich:
`_proof-notes/MG_HC0F_F2T_OLDNIL_GENERIC_AUGMENTATION_PROFILE_2026-07-28.md`.

## P5.2 — portabler `240b6/2`-Support-Readback

Der konkrete outcome-offene Test ist jetzt vollständig vorbereitet. Ein
neuer portabler Verifier akzeptiert ausschließlich das künftige exakte
Spur-Nilradikal-Zertifikat. Aus dessen Rang-22-Tabelle und Basisindizes
rekonstruiert er die `240b6`-Augmentation unabhängig aus
\[
[a_1,a_2,a_3,a_4,a_6]=[0,-1,0,-5336,151536].
\]
Direkte Punktzählung reproduziert alle 24 gebundenen Primkoeffizienten bis
zum Sturm-Bound einschließlich \(a_2=0,a_3=a_5=-1\). Anschließend werden
\(\lambda(1)=1\), sämtliche \(22^2\) Multiplikativitätsgleichungen,
\(I=\ker\lambda\), das Spur-Nilradikal \(N\),
\(\operatorname{Ann}_T(N)\), gegebenenfalls ein normierter Zeuge
\(sN=0,\lambda(s)=1\), sowie alle generischen Kolonprofile exakt geprüft.

Selbsttest `12/12`; unabhängiger Retest ohne Hauptverifier oder rationale
Spurengine `11/11` mit direkter Punktzählung und vollständiger Enumeration
von 425 Elementen in fünf `F_5`-Kontrollalgebren. Zehn
Vertragsabhängigkeiten sind hashgenau grün. Fehlt das Produktionszertifikat,
endet der Verifier fail-closed mit `NOT_RUN`; Spezialfaser und maximale
Ideale werden nicht substituiert.

Der konkrete `240b6/2`-Support-Ausgang bleibt daher noch offen. Ausführlich:
`_proof-notes/MG_HC0F_F2T_OLDNIL_240B6_GENERIC_AUGMENTATION_SUPPORT_READBACK_2026-07-28.md`.

## P5.2 — exaktes `240b6/2`-Integralsättigungsprofil

Für den positiven Support-Ast ist nun auch der zuvor fehlende konkrete
Produzenten-/Readbackweg vorbereitet. Aus einer exakten integralen
Multiplikationstafel, der exakten Augmentation und dem generischen
Nilradikal werden für jede nichtverschwindende Stufe
\[
A_j=(N^j:I),\qquad B_j=(N^{j+1}:I)+I
\]
recomputiert. Danach bestimmt die Pipeline
\[
B_j^{\mathrm{sat}}=(B_j\otimes\mathbb Q_2)\cap T
\]
und den kleinsten Exponenten \(h_j\) mit
\(2^{h_j}B_j^{\mathrm{sat}}\subseteq B_j\). Generische,
Modulo-\(2^8\)- und direkte integrale Inklusion sowie Minimalität von \(h_j\)
werden an dieselbe exakte Quelle gebunden und durch den bereits getesteten
adischen Lift-Readback geführt.

Der portable Selbsttest besteht mit `10/10`. Ein unabhängiger Prüfer
enumeriert modulo 8 direkt 1.600 Ringelemente in vier Modellen und besteht
mit `13/13`. Neben negativen und positiven \(h=0\)-Fällen enthält er die
gewählte integrale Ordnung des `48/2`-Kontrollrings, in der \(h=1\) minimal
ist; ein mutierter Exponent und eine mutierte linke Kolonbasis werden
verworfen.

Produktiv fehlen noch die exakte integrale Stufenquelle, der erfolgreiche
Support-Readback, das Spurzertifikat und die lokale v2-Ausgabe. Der
Produktionsaufruf endet daher belegt mit Exitcode 1 und `NOT_RUN`. Es liegt
noch kein konkretes \(h_j\), keine integrale `240b6/2`-Stufeninklusion und
kein P5.2-Abschluss vor. Ausführlich:
`_proof-notes/MG_HC0F_F2T_OLDNIL_240B6_INTEGRAL_SATURATION_PROFILE_2026-07-28.md`.

## P5.2 — gemeinsames Augmentationskongruenz-Sättigungsgatter

Der positive generische Support-Ast erlaubt eine stärkere, stufenübergreifende
Auswertung. Mit
\[
J=\operatorname{Ann}_T(I),\qquad
\lambda(J)=2^d\mathbb Z_2
\]
gilt für jedes \(B_j=(N^{j+1}:I)+I\):
\[
J+I\subseteq B_j,\qquad 2^dT\subseteq J+I.
\]
Folglich ist \(B_j^{\mathrm{sat}}=T\) und \(h_j\le d\). An der terminalen
nichtnullten Nilradikalstufe ist \(N^{j+1}=0\), also
\(B_j=J+I\) und \(h_j=d\). Damit
\[
\max_jh_j=d,
\]
und die fünf bisher getrennten Bedingungen \(h_j\le8\) kollabieren exakt
zum einen produktiven Gatter \(d\le8\).

Der Hauptprüfer recomputiert \(J\), \(d\), die terminale Gleichheit und alle
Sättigungen aus der exakten Multiplikationstafel und besteht `14/14`. Der
unabhängige Prüfer verwendet einen separaten rationalen Nullraum und direkte
Modulo-8-Kolonenumeration: `18/18`, 13 Modelle, 14 Stufen und 6.208
Ringelemente. Die Denominatorfamilie realisiert \(d=0,2,\ldots,9\) und
trennt die Levelgrenze \(8/9\); vier Fehlmutationsklassen werden verworfen.

Der konkrete Wert \(d\) für `240b6/2` bleibt mangels der vier produktiven
Eingaben `NOT_RUN`. Bei negativem Support existiert kein endliches \(d\) und
Gate 1 ist bereits generisch negativ. Kein P5.2-Abschluss, Meilenstein oder
abc-Beweis. Ausführlich:
`_proof-notes/MG_HC0F_F2T_OLDNIL_240B6_AUGMENTATION_CONGRUENCE_SATURATION_2026-07-28.md`.

## Nächste sinnvolle Schritte

1. Den fremden Compact-P3.2b-Lauf vollständig unangetastet lassen und nur
   später synchronisierte terminale Dateien auswerten. Keine Live-Prüfung,
   kein Signal und keine Folgeausführung ohne ausdrückliche Freigabe.
2. Den bereits präregistrierten V168-Vertrag bis zum sicheren Compute-Slot
   unverändert bereithalten: den kompatiblen
   S-Klassengruppenanteil von `F_1` nach Ende von Compact-P3.2b mit dem
   vorbereiteten Minimalrunner und anschließendem unabhängigen proof-mode
   Klassenkörper-Readback bestimmen. Erst dieser konkrete Rangwert
   entscheidet `delta_1,1`.
3. V182 erst nach natürlichem PNEW-Ende bearbeiten: terminale
   Synchronisationsdateien und ausdrückliche Operatorfreigabe prüfen, den
   hashgebundenen Precommit erzeugen und readback-verifizieren. Auch V182
   startet noch keine Klassenrechnung. Liefert die spätere doppelte
   V181-Ausführung Rang null, trägt der V180-Nullast den Schluss. Liefert
   sie zweimal denselben positiven Rang, ist der V183-Positivast jetzt
   beweistragend vorbereitet und sein diagonaler Zeugentyp durch V185 als
   vollständig bewiesen. V186 erlaubt zusätzlich jede exakt orientierte
   Vollrang-Frobeniusmatrix; V187 entfernt die Orientierungsanforderung für
   Stützgraphen mit eindeutigem perfektem Matching. V188 beweist, dass dies
   die vollständige orientierungsfreie Stützmaskenklasse über `F3` ist. Erst
   danach darf V184 die konkrete
   Kubikkörpersuche outcome-gebunden präregistrieren.
4. Die durch v163 bewiesene Brücke nun zielgenau ausnutzen. V165 reduziert
   die ungeraden Idealbewertungen des Radikanden exakt auf die eine Stelle
   `q|3`; v166 entfernt die Elementprinzipalisierung von `K` als kritisches
   Zwischengate. Offen bleibt der relative Minus‑3‑Rang. Der lokale
   proof-mode-Pilot ist inkonklusiv abgeschlossen und das sichere
   Worker-/Watchdog-Backend `8/8` verifiziert. Der checkpointbare
   Zertifizierungsauftrag darf erst nach Ende von Compact-P3.2b und frischem
   Queue-Dry-Run auf dem Mac freigegeben werden.
   Compute-unabhängig ist nun die strikte kubische Resolventenfrage über `R`
   mit exakt `D(T/R)=q` zu entscheiden. Eine isolierte Klassenzahlrechnung
   nur für `R` ist dagegen nicht das Ziel. Allgemeiner bleibt eine
   Hauptideal-/S-Klassengruppenmethode
   nötig, die nicht von Gleichheit der durch `idealred` gewählten
   Restidealrepräsentanten
   abhängt. V155 schloss den exakten Relationenverband der vorhandenen
   `E_1`-Restideale, v157 die positive `F_1`-Ein-/Zweiprimfamilie und
   v158 den relativen Fünfrichtungswürfel. V159 zeigt zusätzlich, dass auch
   die duale Hilbert-Reziprozitätsroute im gemeinsamen Span der 110 bekannten
   expliziten S-Einheiten keine neue Relation erzeugt. V160 schließt darüber
   hinaus alle Modulo-drei-Außenbewertungsrelationen der vollständigen
   v152+v154-Restidealfamilie. Benötigt wird nun eine vollständige 3-primäre
   Hauptideal-/S-Klassengruppenmethode, eine duale Kummerklasse außerhalb
   dieses gesamten endlichen Quellenraums oder eine nachweislich neue
   Restidealfamilie; weitere lineare Verarbeitung derselben 829 Datensätze
   besitzt keinen Entscheidungswert.
5. Den vorbereiteten v136-Kummerlauf nach Freigabe des Compute-Slots als
   direkten Anker verwenden, falls die analytische Klassenrelationsroute nicht
   vorher eine scharfe Entscheidung liefert.

Ein späterer analytischer Beweis bleibt grundsätzlich möglich: Die
computerbasierten Zertifikate isolieren exakte Lemmata, Gleichungen und
Endlichkeitsreduktionen, die in einen analytischen Beweis überführt werden
können. Der derzeit fehlende familienuniforme Schritt wird dadurch jedoch noch
nicht ersetzt.

6. **Angurel 2026 Kolyvagin-Systeme (Iteration 7 Transfer):** Die Übertragung der Kolyvagin-Systeme vom Kolyvagin-Rang 0 über abelschen Erweiterungen (Angurel, arXiv 2026) auf das Exzess-Modul $Q_{ad}^{exc}(E)$ liefert eine algebraische Hauptideal-Fitting-Schranke $\text{Fitt}_0(Q_{ad}^{exc}(E)) \supseteq \langle \kappa_1 \rangle \cdot \prod c_q(E)$, die von der perioden-basierten Szpiro-AGM-Tautologie entkoppelt ist (Detail: `_proof-notes/MG_angurel_kolyvagin_fitting_transfer_2026-07-26.md`).

## Claim-Grenze

Kein abc-Beweis, keine Beweiswahrscheinlichkeit, kein L3-, JBOUND- oder
AT-Endgate. Publikationsstatus bleibt **TOTALSPERRE**.

→ Aktuelle Fortsetzung:
`ABC_EXPEDITION_PROOFNOTE_09_TERMINAL_PNEW_SPLIT.md`
