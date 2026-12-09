# K2/abc: Reales LSQG-Paket-Audit und Sprung zur GRH-/Orbitgradroute

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

Datum: 2026-09-01
Ereignisklasse: BLOCKED_INPUT
Gate: LSQG-LOCAL-MULT-1A

MARKER: FORSCHER-RH-HMG-ADJ-ABC-LSQG-JUMP-20260901T0748CEST
SCOPE: abc/K2, stärkstes reales Reyssat-q3863-Paket gegen das Siebenfeld-LSQG-Gate
GLOBAL_GOAL: active
EVENT: BLOCKED_INPUT
EVIDENCE: PASS_BLOCKED_INPUT_GATE mit 14 hashgebundenen Referenzen auf sieben Dateien, Ergebnis b5beaf26..., sechs MISSING und ein MISMATCH
RANK_1: GRH plus Hecke-Differenzidealnorm und gesamter Ausnahmeorbitgrad
NEXT_GATE: GRH-ORBIT-DEGREE-1 prüft r_Q log(3+log N_E)=o(log N_E) ohne zirkuläre Norm- oder Dimensionsbuchung
JUMP_IF: zielkompatibles Gegenmodell widerlegt die Orbitgradpflicht oder unabhängige neue Evidenz macht eine wiedergeöffnete Realpaketroute aussichtsreicher
CLAIM_BOUNDARY: kein realer Längenwert, kein μ_E,q, keine Surjektion, kein Orbitgradwachstum und kein LSQG-, β-, α-, K2- oder abc-Schluss
GUARD_READBACK: keine fremden Zielprojektlocks; eigener enger abc-Lock bis zum finalen Readback gehalten und danach zu entfernen
DOCUMENTATION: diese Proof-Note, BEWEISNOTIZ.md, TODO.md, beide Ideenspeicher und abc/ROUTENKARTE_2.md

## Stärkster realer Kandidat

Der Bestand enthält genau einen stärksten realen, ausreichend genau
adressierbaren Kandidaten:

- Reyssat-Kurve y²=x(x-2)(x+3^10*109);
- Leiter 240672;
- q = 3863;
- Newspace 240672.2.a;
- Atkin-Lehner-Wort +--+;
- nullbasierter Zellindex 6;
- charakteristisch-nullige Zelldimension 288;
- markierter Frey-Faktor der Dimension 1.

Synthetische V2-/Carrier-Fixtures wurden ausdrücklich ausgeschlossen.

## Siebenfeld-Audit

Das hashgebundene Audit ergibt:

| Pflichtfeld | Status |
|---|---|
| Basis der exakten lokalen Away-/New-Order A | MISSING |
| Strukturkonstanten bzw. Multiplikationstabelle von A | MISSING |
| Frey-Augmentation, maximales Ideal, rationaler Faktor, Normalisierung | MISSING |
| vollständig typisiertes Deformationsproblem | MISSING |
| generatorweise Surjektion S/(f) → A/qA | MISSING |
| gemeinsamer Restkörper samt Einbettungen | MISSING |
| intrinsische Ring-/Modullängen | MISMATCH |

Die Werte 288, 1 und 1033 sind Zell-/Faktordimensionen beziehungsweise ein
aggregierter Sturm-Bound. Sie sind keine Werte von ℓ_A(A/qA), ℓ_S(S/(f))
oder dim_k(B_m/mB_m).

## Verifikation und Statussemantik

Der kanonische Verifier prüft 14 hashgebundene Evidenzreferenzen auf sieben
verschiedene Dateien und besteht mit PASS_BLOCKED_INPUT_GATE.

- Auditvertrag SHA-256:
  74178aabb9e7bd50637618c6f626f9ae0b17176f2abf888a9fa6a5748fcb05df;
- Verifier SHA-256:
  eaea59776d5d96cbc655360b3fbb2c6317fbad1cac6f8094db556c9cb8e2915d;
- Ergebnis SHA-256:
  b5beaf2674d61ee1d373e4483d380b52ca99a41e245c7097e165adedd4f74928.

Der historische Zielzellenjob scheiterte vor der Zielbasis. Das ist weder
ein mathematisches Gegenbeispiel noch ein aktuell getesteter BACKEND_STOP.
Die HSM-/Away-Route ist nur durch fehlenden Vertragsinput blockiert.

## Sprungentscheidung

Die vollständige Lockerungsrunde für HSM-TYPED-AWAY-RAW-LENGTH ist bereits
verbraucht. Eine zweite unveränderte Literatur-, Datenbank- oder
Backendschleife findet nicht statt.

Der bisherige Rang-2-Vollfaserweg benötigt ebenfalls zuerst die fehlende
reale Basis, Strukturkonstanten und Frey-Augmentation. Seine dokumentierte
Lockerungsrunde ist ebenfalls verbraucht. Er ist nicht widerlegt, aber als
unmittelbares Arbeitsziel genauso BLOCKED_INPUT.

Damit wechselt die aussichtsreichste aktuell bearbeitbare Route:

1. GRH + Hecke-Differenzidealnorm/gesamter Ausnahmeorbitgrad;
2. HSM-TYPED-AWAY-RAW-LENGTH, BLOCKED_INPUT, Wiederöffnung nur durch ein
   vollständiges reales Paket;
3. Vollfaser-Differenzmodul/Schichtenradikal, BLOCKED_INPUT, Wiederöffnung
   mindestens durch Basis plus echte Hecke-Aktionen;
4. α-Skalenbrücke, getrennt.

Rang 1 ist ausdrücklich bedingt. Die bestehende Route liefert unter der
relevanten Rankin-Selberg-GRH und

r_Q log(3 + log N_E) = o(log N_E)

einen β-Schluss entlang der betreffenden Familie. Keine dieser beiden
Familienpflichten wird hier als bewiesen gebucht.

Nächstes Gate: GRH-ORBIT-DEGREE-1. Zu prüfen ist, ob der gesamte
tatsächliche Ausnahmeorbitgrad r_Q in der HCT-Familie die genannte
sublogarithmische Wachstumsbedingung erfüllt oder ob ein zielkompatibles
Gegenmodell diesen Unterweg beendet. Zellendimensionen und
Differenzidealnormen dürfen dabei nicht zirkulär als Orbitgradbeweis
eingesetzt werden.

## Claim-Grenze

Kein realer intrinsischer Längenwert, kein μ_E,q, keine instanziierte
Surjektion, kein Orbitgradwachstum und kein LSQG-, β-, α-, K2- oder
abc-Schluss. Keine Queue-, State-, Cache-, Prozess- oder Backendaktion.
