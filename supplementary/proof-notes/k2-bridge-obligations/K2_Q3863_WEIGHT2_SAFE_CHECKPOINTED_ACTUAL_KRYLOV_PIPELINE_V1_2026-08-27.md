# K2 — Gewicht-2-sichere, checkpointbare tatsächliche q=3863-Krylov-Pipeline

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Inventurhinweis P13 (2026-09-06): Ein neuer kommentierter Nachtrag K-530; ursprüngliche Aussagen nur mit dessen Präzisierung lesen.**

**Datum:** 2026-08-27 01:15 CEST
**Status:** Ursache des alten Vollzellenfehlers exakt isoliert, eng typisierter Gewicht-2-Bypass und zweistufige Cache-Wiederaufnahme an Kontrolllevel `N=109` verifiziert, tatsächlicher Krylov-Träger samt unabhängiger Versiegelung und unveränderter V1-Akzeptanz als vierstufige Mac-Pipeline frisch autorisiert und in der Queue; tatsächlicher `N=240672,q=3863`-Lauf wegen belegter Fremdlast noch nicht gestartet.
**Claim-Grenze:** Die Kontrollläufe beweisen die ausführbare Pipeline, nicht das tatsächliche Reyssat-Residualbild. Solange die vier Produktionsstufen nicht erfolgreich abgeschlossen und unabhängig akzeptiert sind, wird kein Rang, keine Korankhülle, kein lokaler Nakayama-Kopf und kein SQG-Beitrag gebucht. Kein β-, α- oder abc-Beweis; kein Paper-Build, Upload, Release oder Registerbooking.

## 1. Bewahrter Altfehler und genaue Ursache

Der alte Produktionslauf für `N=240672,q=3863` erreichte nach
`182345.7815` Sekunden und maximal `23414.625 MiB` residentem Speicher den
korrekten `4752`-dimensionalen Neuanteil. Er scheiterte danach bereits beim
ersten Atkin--Lehner-Operator `W_32`, noch vor einem abgeschlossenen
Vorzeichenschnitt. Der Status bleibt unverändert bewahrt:

`_results/abc_char0cutter_fullcell_n240672_q3863_cell_2026-07-13.status.json`
SHA-256:
`d3502af4424799a4d20afbdf159ed0473c0e3e42d436e57d49c8e98a0c41177b`.

Die Reproduktion isoliert keinen mathematischen Größenüberlauf, sondern
eine zu enge Cython-Signatur im Sage-Gewichtspolynompfad. Die
Atkin--Lehner-Matrix erzeugt in einer Kettenbruchzerlegung ganzzahlige
Zwischenwerte außerhalb des 32-Bit-Bereichs; die Methode
`apply_to_monomial` nimmt diese Werte als C-`int` entgegen, bevor Sage sie
als beliebig große Ganzzahlen behandeln kann.

Im Gewicht zwei besitzt das Koeffizientenmodul nur das Monom mit
`i=j=0`. Seine Koeffizientenwirkung ist exakt die eindimensionale
Identität `[1]`, unabhängig von den Matrixeinträgen. Der neue Worker
umgeht deshalb ausschließlich in diesem einen typisierten Fall die zu enge
Signatur und gibt `[1]` zurück. Jeder höhere Gewichtszweig und jeder andere
Monomindex wird unverändert an Sage delegiert; die Wirkung auf den
Modularsymbol-/Coset-Träger selbst bleibt unberührt.

Ein kleiner Mac-Smoke-Test belegt alle drei relevanten Grenzen:

- der originale Pfad reproduziert den 32-Bit-Überlauf;
- künstliche 80-Bit-Zwischenwerte passieren den Gewicht-2-Bypass;
- sechs kleine exakte Atkin--Lehner-Matrizen stimmen vor und nach dem Patch
  vollständig überein.

Der erste Smoke-Aufruf scheiterte sichtbar an einem fehlenden Singular-Pfad,
der zweite an der Stellung eines `__future__`-Imports nach Sage-Preparse.
Beides waren Ausführungsumgebungsfehler vor der wissenschaftlichen Prüfung.
Der dritte Aufruf im Sage-Umgebungs-Python bestand; die Fehlversuche wurden
nicht als mathematische Evidenz umgedeutet.

## 2. Checkpoints vor dem speicherintensiven Zellenschnitt

Der alte Lauf verlor nach mehr als zwei Tagen den vollständig konstruierten
Neuanteil, weil der erste persistente Zustand erst nach allen
Atkin--Lehner-Schnitten vorgesehen war. Die V2-Pipeline trennt daher zwei
hashgebundene Wiederaufnahmestufen:

1. den vollständigen Plus-Neuanteil mit Metadaten und gestreamtem SHA-256;
2. den jeweils erreichten Zellenschnitt mit Teilcheckpoint und exakt
   gebundener Signatur aus Level, Hilfsprimzahl, Vorzeichenwort,
   Quellenhashes und Dimensionen.

Beim Kontrolllevel `N=109,q=3863` schrieb der erste Lauf beide Caches und
beendete alle Prüfungen grün. Der unmittelbare zweite Lauf lud beide Caches
und endete ebenfalls grün. Die wiederverwendeten Objekte sind:

- `plus_newspace.sobj`, SHA-256
  `3fd73baf0812dfddc79149e9c5c5815c0a6cba50255da773de24bb3d0f87f90e`;
- `cell.sobj`, SHA-256
  `6087ba625d8c09b2fcc2453f9daaf4a99ab77b2279d1848a1a7ab9e8e8684832`.

Der Smoke-Korpus liegt unter
`_results/k2_q3863_actual_pipeline_smoke_2026-08-27/` und enthält beide
Statusläufe, Cache-Metadaten sowie die Teilcheckpoint-Sichten. Diese
Kontrolle zeigt Wiederaufnahme und Hashbindung an einer kleinen echten
Modularsymbolinstanz; sie ersetzt nicht die Zielzelle.

## 3. Tatsächlicher Hecke-Träger und unabhängige Versiegelung

Nach erfolgreichem Zielzellencache baut die zweite Produktionsstufe einen
tatsächlichen Träger aus einem guten eingeschränkten Hecke-Operator. Für
jede Zeile wird geprüft, dass der Operator die Zielzelle erhält und dass die
aus Zellkoordinaten rekonstruierte Zeile exakt mit dem Operatorbild
übereinstimmt. Die Aktionszeilen werden alle acht Zeilen mit Ziel- und
Quellenhash checkpointiert.

Aus vier deterministischen Seeds entsteht ein synchronisiertes
24-Wort-Präfix. Der Builder speichert Operator, geordnete Basis,
Bildprovenienz, Oracle und Transcript getrennt. Die dritte Stufe vertraut
diesen Dateien nicht: Sie lädt den tatsächlichen Neuanteil erneut,
rekonstruiert jede Aktionszeile unabhängig, prüft alle Wortübergänge und
Ränge und schreibt Zertifikat sowie Paket erst nach vollständigem PASS.
Die vierte Stufe ruft anschließend den bereits bestehenden, unveränderten
V1-Akzeptanzprüfer auf.

Am Kontrolllevel `N=109` erzeugte `T_2` die Präfixränge `1,2,3,4,5`, also
Rang `5` bei gerichteter Resthülle `0`. Der unabhängige Replay war grün;
das Paket besitzt SHA-256
`03d1aee761f116521b165939d75da360bcb4c7ebb9ec64eda44b93c47a0036d6`,
das unabhängige Ergebnis SHA-256
`0a9603840d20e24c830084281628164c0b6dd45db5ec39eb48d032b4293077c7`.
Der unveränderte Produktions-V1-Prüfer akzeptierte dieses Kontrollpaket.
Ein erster Akzeptanzaufruf mit dem alten macOS-System-Python scheiterte nur
an dessen fehlender Unterstützung für `zip(strict=True)`; der gebundene
Sage-Python-3.14-Aufruf bestand.

## 4. Frisch autorisierte vierstufige Zielpipeline

Die Zieljobs verwenden ausdrücklich die neue User-Autorisierung vom
2026-08-27; sie leiten keine Erlaubnis aus dem früher verbrauchten
V4-Canary ab. Die Stufen sind streng abhängig:

1. `k2_q3863_actual_cell_weight2_safe_v2_2026-08-27`, Priorität `40`,
   Plus-Neuanteil und Zielzelle mit Checkpoints;
2. `k2_q3863_actual_krylov_carrier_build_v1_2026-08-27`, Priorität `41`,
   tatsächliche eingeschränkte Aktion und Transcript;
3. `k2_q3863_actual_krylov_carrier_independent_verify_v1_2026-08-27`,
   Priorität `42`, unabhängiger vollständiger Replay und Versiegelung;
4. `k2_q3863_actual_packet_acceptance_v1_2026-08-27`, Priorität `43`,
   unveränderte fail-closed V1-Endakzeptanz.

Alle vier Jobdateien sind gültiges UTF-8-JSON ohne BOM, wurden atomar in
den lokalen Mac-Master gespiegelt und dort hashgleich gelesen:

- Stufe 1:
  `839ae757e01bfe86de9cd39fcdaf628e2d964afd9deaa8fb205551cd6a535ec0`;
- Stufe 2:
  `2dcc236678fe5de3af572fcd6dc6ae6cf7dfe4060cf5a8ed9f5a9c02ab4691c1`;
- Stufe 3:
  `dc177ab9ab16f3e98c01bd015dc8f3e055eb7435c0a17b4e23a8a1e2f61f3a55`;
- Stufe 4:
  `ec55fe14ddcbc81cdd78d541988e83a810e6b3177d6f2f6884a567a14d5ce60f`.

Der Pipeline-Scope ist
`_compute-contracts/K2_Q3863_ACTUAL_KRYLOV_PIPELINE_V1_SCOPE_2026-08-27.json`,
SHA-256
`32c441fbc2a4858f4ac40d8a4a678708d48ad5a8b25bf0b639f04db54e3d698e`.

## 5. Ressourcen- und Queue-Readback

Die <compute-host> besitzt derzeit nur rund `155 MiB` freien physischen
Speicher und ist für den Zielzellenschritt nicht zulässig. Auf dem Mac
läuft unverändert PID `16370`, der bereits autorisierte
`q=5077`-Vollzellenjob, mit rund `14.4 GiB` RSS und einem ausgelasteten Kern.
Er wurde nicht unterbrochen.

Der Runner-Readback nennt für die neue Stufe 1 ausdrücklich

```text
eligible=false;
reason=deferred by blocker process: 16370 ...
```

und für die Stufen 2 bis 4 ausschließlich die noch nicht erfolgreichen
Abhängigkeiten. Damit sieht der Runner die neue Pipeline korrekt, startet
aber keine konkurrierende speicherintensive Arbeit. Alle vier Jobs bleiben
`queued`. Erst nach Ende des laufenden Jobs und erneuter Ressourcenfreigabe
darf Stufe 1 automatisch anlaufen.

## 6. Buchungsgrenze

Die reparierte und checkpointbare Pipeline beseitigt zwei operative
Verlustursachen des alten Versuchs: die falsche 32-Bit-Verengung im
konstanten Gewicht-2-Modul und das Fehlen eines persistenten Neuanteils vor
dem Zellenschnitt. Sie materialisiert zum jetzigen Zeitpunkt noch keine
tatsächliche `288`-Zellbasis und keine tatsächliche eingeschränkte
`q=3863`-Heckeaktion.

Erst wenn alle vier Zielstufen erfolgreich sind, darf aus dem akzeptierten
synchronisierten Rang `r_tr` die bereits bewiesene gerichtete Hülle

\[
 d_{3863}(G_E)\leq288-r_{\mathrm{tr}}
\]

und damit auch

\[
 \mu_{E,3863}\leq288-r_{\mathrm{tr}}
\]

gebucht werden. Vorher bleibt der reale Rang unbekannt. Auch ein späterer
erfolgreicher Einzelwert wäre nur Evidenz für das feste Reyssat-Mitglied,
nicht für das familienuniforme `(LSQG)`-Gate.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-530**
> Die vier Rechenstufen allein tragen diese Schranke nicht.
> Zusätzlich muss die reduzierte Modulaktion durch das tatsächliche
> C_q=im(A/qA→B/qB) faktorisieren: K=(A∩qB)/qA muss V annihilieren.
> Außerdem ist rank(B)=288 für genau diesen Produktquotienten zu belegen;
> dim(V)=288 allein genügt nicht. Bei einer größeren Zellorder braucht es
> rank(B_Zelle)=288, C_Zelle-Faktorisierung des verwendeten Trägers
> und zusätzlich den bewiesenen Transfer G_Zelle↠G_HCT.
> Unter diesen Pflichten bleibt der synchronisierte Unterrangschluss
> korrekt; keine treue Darstellung und kein voller Algebraabschluss
> sind für eine bloße Unterrangschranke nötig. Betriebsdaten bleiben historisch.
> **Beleg:** [P13-Detailreview](../../../../.RH/ROUTENINVENTUR_P13_DETAILREVIEW_2026-09-06.md).


Der deterministische Academic-Writing-Toolkit-Review des siebenabsätzigen
Prosakerns meldete `issue_count=0`; er ist keine mathematische Evidenz.

## 7. Artefaktbindung

**Gewicht-2-sicherer Worker:**
`_scripts/abc_pnew_samelevel_char0cutter_fullcell_weight2_safe_v2_sage.py`
SHA-256:
`91f81774b160d0d34d7098b2acb24da6c97f6a6a590c0ab8db58c4fa5b987c75`

**Zielzellenjob:**
`_scripts/abc_char0cutter_fullcell_240672_q3863_weight2_safe_v2_job.sage`
SHA-256:
`1c58a22f6b9b441003adc3f0d917fcf700e90311c8f77c7801f60ec9035e2fdf`

**Trägerbuilder:**
`_scripts/build_k2_q3863_actual_krylov_carrier_v1.sage`
SHA-256:
`38dc5e9cdce0544d76c389c068df987f17c4891d10c793eabe96ca89a2865138`

**Unabhängiger Versiegler:**
`_scripts/verify_and_seal_k2_q3863_actual_krylov_carrier_v1.sage`
SHA-256:
`ad0dd066782300ccd185b6e8bee5d1842fca27bfc534a35f77b37f1b17ffdbdd`

**V1-Akzeptanzjob:**
`_scripts/run_k2_q3863_actual_packet_acceptance_v1_job.py`
SHA-256:
`298d419e1ca4edbbf45f5ecd464a445953f009d59a7a409f27572e76eaa9d71b`

## 8. Verdikt

```text
OLD_Q3863_RUN_REACHED_THE_CORRECT_4752_NEWSUBSPACE_BEFORE_THE_FIRST_AL_CUT;
FAILURE_WAS_A_32_BIT_CYTHON_NARROWING_IN_THE_CONSTANT_WEIGHT_TWO_COEFFICIENT_ACTION;
THE_WEIGHT_TWO_ONLY_BYPASS_PRESERVES_THE_EXACT_COEFFICIENT_ACTION;
PLUS_NEWSPACE_AND_CELL_CHECKPOINT_RELOADS_PASS_ON_A_REAL_SMALL_CONTROL_LEVEL;
ACTUAL_ACTION_BUILD_INDEPENDENT_REPLAY_AND_UNCHANGED_V1_ACCEPTANCE_PASS_ON_CONTROL_DATA;
FOUR_FRESHLY_AUTHORIZED_PRODUCTION_STAGES_ARE_HASH_BOUND_AND_QUEUED;
THE_RUNNER_CORRECTLY_DEFERS_STAGE_ONE_FOR_ACTIVE_PID_16370;
NO_ACTUAL_REYSSAT_Q3863_RANK_OR_CORANK_BOUND_IS_BOOKED_YET;
FAMILY_UNIFORM_LSQG_BETA_ALPHA_ABC_AND_RH_REMAIN_OPEN
```
