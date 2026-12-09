# K2 — bestehende q3863-Krylov-Pipeline, Zielbindungslücke und strenger T5-Canary

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Inventurhinweis P13 (2026-09-06): Ein neuer kommentierter Nachtrag K-528; ursprüngliche Aussagen nur mit dessen Präzisierung lesen.**

**Datum:** 2026-09-01 03:48 CEST
**Status:** Bestehende Vierstufen-Pipeline bestätigt; reale Zielartefakte fehlen; lokaler strenger Zielbindungsprüfer PASS.
**Marker:** FORSCHER-RH-PATCH-ABC-TARGETBIND-20260901T0348CEST

## Korrektur der Route

Die am 03:21 CEST vorgeschlagene Full-Fiber-`T5`-Canary darf nicht als neue Pipeline implementiert werden. Eine hashgebundene Vierstufen-Pipeline existiert bereits:

1. q=3863-Zielzelle mit Gewicht-2-Bypass und Checkpoints;
2. echte eingeschränkte `T5`-Aktion und Krylov-Transcript;
3. unabhängige zeilenweise Sage-Rekonstruktion;
4. fail-closed Transcript-Akzeptanz.

Der Scope `K2_Q3863_ACTUAL_KRYLOV_PIPELINE_V1_SCOPE_2026-08-27.json` besitzt SHA-256 `32c441fbc2a4858f4ac40d8a4a678708d48ad5a8b25bf0b639f04db54e3d698e`. Seine gebundenen Quellen stimmen aktuell exakt:

- Zielzellenjob: `1c58a22f6b9b441003adc3f0d917fcf700e90311c8f77c7801f60ec9035e2fdf`;
- Carrierbuilder: `38dc5e9cdce0544d76c389c068df987f17c4891d10c793eabe96ca89a2865138`;
- unabhängiger Versiegler: `ad0dd066782300ccd185b6e8bee5d1842fca27bfc534a35f77b37f1b17ffdbdd`;
- Endakzeptanzjob: `298d419e1ca4edbbf45f5ecd464a445953f009d59a7a409f27572e76eaa9d71b`.

Die Sage-Referenz dokumentiert `hecke_operator` beziehungsweise Hecke-Matrizen auf Modularsymbolräumen, lineare Kombinationen von Basiselementen und die Atkin–Lehner-Involution in Gewicht 2. Der vorhandene Builder benutzt tatsächlich `newspace.hecke_operator(5)`; der unabhängige Versiegler rekonstruiert jede Zeile erneut.

## Exaktes Ziel und projizierter Bestand

Das kanonische Reyssat-Ziel ist:

- Kurve `[0,6436339,0,-12872682,0]`;
- Level `240672`;
- q = `3863`;
- Modularsymbolraum `sign=+1`;
- Atkin–Lehner-Primreihenfolge `[2,3,23,109]`;
- Wort `+--+`, Bits `[0,1,1,0]`;
- nullbasierter Zellindex `6`;
- Zielzellrang `288`.

Das exakte Charakteristik-0-Zellartefakt `abc_reyssat_frey_exact_alcell_sage_2026-07-13.json` besitzt SHA-256 `a39bbb5da800436950164b74ebfe88c74ad3f8161f238e39aac9dd08bed33293`, enthält aber keine F_3863-Basis und keine Hecke-Matrix.

Im projizierten Ergebniskorpus fehlt weiterhin:

- das vollständige Zielzellenresultat;
- der reale Carrierroot;
- `basis.json`;
- `oracle.json`;
- der unabhängige Operatorproof;
- die Endakzeptanz.

Vorhanden ist nur ein Statusfragment in Phase `building_plus_newspace`, SHA-256 `efcbd385d4dd15f719fac54dc3c229641b5be6143f804e4193b60ba8735c8231`, sowie die erfolgreiche N=109-Kontrollfixture. Das ist kein bestätigter Live-Prozess und kein Zielresultat.

## Zielbindungslücke

Der Zelljob bindet `sign=+1` und `+--+`. Der V1-Carrierbuilder übernimmt danach jedoch nur Name, Level, q, Umgebungsrang und Zelldimension in das Paket-Target. Seine unmittelbare Ergebnisprüfung kontrolliert nicht explizit Modularsymbolzeichen, Primreihenfolge, Atkin–Lehner-Wort, Bits oder Zellindex. Hashbindung an Quellartefakte ist vorhanden, aber die exakte Zellidentität ist im downstream Target nicht selbstbeschreibend und nicht vollständig fail-closed.

Das fünfstellige Wort `+--+-` ist kein Alias: Im sicheren Bestand gab es dafür keinen Treffer. Maßgeblich bleibt ausschließlich `+--+`.

## Lokaler strenger Canary

Lokaler Prüfer:

`<local-env>/.codex/.tmp/abc_carrier_canary_20260901T033651/verify_carrier_canary.py`

SHA-256:

`e5089ae121d4c79611c6643dbe7c680d28ee6f61370c32e3fc3c091cf9956d27`.

Unabhängig erneut geprüft:

- positive synthetische 288-dimensionale Fixture: PASS;
- zehn Negativfixtures: 10/10 verworfen;
- verworfen wurden unter anderem `+--+-`, falscher Zellindex, `T2`, falsche Basis-/Matrixhashes, kurze Matrix, fehlende Invarianz und Claim-Upgrade;
- bytegleiche lokale Kopien des realen N=109-Kontrollpakets: erwarteter Exit 1 wegen falschem Level, Dimension 5, fehlender Zielbindung und `T2` statt `T5`.

Der kleinste V2-Vertrag verlangt das vollständige Zieltuple, Basisartefakthash, 288 Zeilenhashes, Rang 288, genau eine kanonische 288×288-`T5`-Sparsematrix und einen unabhängigen Sage-Replay aller 288 Zeilen mit Zellinvarianz, Koordinatenrekonstruktion und Matrixgleichheit.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-528**
> Zieltuple, Zellinvarianz und exakter T5-Replay sind notwendige
> Trägerprüfungen, beweisen aber nicht die Wirkung durch
> C_q=im(A/qA→B/qB). Gesondert nachzuweisen ist, dass
> ker(A/qA→B/qB) den reduzierten Modulträger annihiliert.
> Auch der Normalisierungsrang des verwendeten Produktquotienten
> muss gebunden sein; für eine größere Zellorder zusätzlich
> der gerichtete Vollfasertransfer auf die tatsächliche HCT-Order.
> Der historische operative Rang 1 ist daher kein heutiger Schrankenbeleg.
> **Beleg:** [P13-Detailreview](../../../../.RH/ROUTENINVENTUR_P13_DETAILREVIEW_2026-09-06.md).


## Literatur- und Ideenfilter

Die Primärliteratur lockert das Full-Fiber-Gate derzeit nicht:

- Hu–Wang beweist unter tame/generischen Voraussetzungen eine Multiplicity-one-Aussage für Invarianten in mod-p-Kohomologie, nicht eine Obergrenze für den vollen Normalisierungsfaserkopf.
- Böckle–Khare–Manning berechnet Wiles-Defekte an einer Augmentation unter spezifischen lokalen Voraussetzungen, nicht die Zahl oder Gesamtlänge aller charakteristisch-nulligen Zweige.
- Agashe (2026) identifiziert den Index eines einzelnen Eigenformquotienten der Hecke-Algebra in seiner Normalisierung qualitativ über Kongruenzen mit Konjugierten; eine familienuniforme Vollfaser-Obergrenze folgt daraus nicht.

Eine exakte Smithform-Sanityprobe für die Ordnung
`A={(a,b,c): a≡b≡c mod 5}⊂Z³` ergab Diagonale `(1,5,5)`, Rang modulo 5 gleich 1 und Kopfdimension 2. Sie bestätigt nur das notwendige „minus eins“ der lokalen Faserformel, nicht den HCT-Familienübergang.

## Reranking und Sprungregel

1. **Operativer Rang 1:** bestehende Full-Fiber-/T5-Pipeline reparierend wieder anbinden; keine neue Duplikatpipeline. Vor einer T5-Folgestufe muss das vollständige Zieltuple downstream gebunden werden.
2. **Mathematisches Oberziel:** familienuniformes Frey-lokales LSQG-Gate. Der q=3863-Pfad liefert selbst bei PASS nur einen Reyssat-Einzelanker.
3. **Operativer Rang 2:** HSM–BM/Away. Diese Route bleibt blockiert durch Branchmanifest, vollständige Frey-/Away-Bindung, Typdaten, Zielringidentifikation und initiale h.s.o.p.-Daten.

Fehlende Resultate, fehlende Live-Akzeptanz oder fehlende Ausführungsberechtigung sind Blockaden, keine Widerlegung. Ein exakter Zielmismatch, eine falsche Zellbasis oder ein echtes `T5`-Invarianz-FAIL widerlegt den Carrierast und löst die Neubewertung von HSM–BM/Away aus. Kein Retry, Queuezugriff oder Compute wurde in dieser Runde ausgeführt.

## Claim-Grenze

Nicht behauptet werden eine reale q3863-Basis, reale `T5`-Matrix, Carrier-PASS, Krylov-Rang, Korankschranke, LSQG, β, α oder abc. Queue, Cache, State, Prozesse, Paper, TeX/PDF, Git, Push, Upload und Release blieben unberührt.
