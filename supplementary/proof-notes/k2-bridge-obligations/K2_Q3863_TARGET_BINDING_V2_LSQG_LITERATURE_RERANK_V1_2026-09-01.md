# K2/abc: q3863-Target-Binding V2, LSQG-Literatur und Reranking V1

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Inventurhinweis P13 (2026-09-06): Ein neuer kommentierter Nachtrag K-529; ursprüngliche Aussagen nur mit dessen Präzisierung lesen.**

Datum: 2026-09-01
Status: Forschungsdokumentation; synthetischer Prototyp, kein q3863-Lauf und kein β-/abc-Beweis
Marker: FORSCHER-SKILLSIM-RH-MG-ABC-LSQG-20260901T0448CEST

## 1. Claim-Grenze

Diese Arbeitseinheit verändert weder kanonischen Code noch Queue, State, Cache,
Prozesse, Paper, TeX/PDF oder Git. Der q3863-Lauf wurde nicht gestartet oder
wiederholt. Ein Target-Binding-PASS betrifft nur einen synthetischen
Einzelanker und impliziert weder LSQG noch β oder abc.

## 2. Exakte mathematische Wasserlinie

Für die Frey-lokalisierte Hecke-Order gilt bereits

`μ_{E,q}=dim_Fq(B_m/mB_m)-1`

und

`b(E,q)-1 ≤ w_E(q) ≤ μ_{E,q} ≤ d_q(G_E)`.

Damit impliziert

`Σ_q μ_{E,q} log q = o(log N_E)`

(LSQG) die β-Aussage. Der kleinste primäre mathematische Engpass ist folglich
eine familienuniforme obere Schranke für den Frey-lokalen Normalisierungsfaser-
Kopf μ, nicht der Einzelanker q=3863.

## 3. q3863-Target-Binding V2

Der lokale synthetische V2-Prototyp bindet vor Akzeptanz exakt:

- Kurve `[0,6436339,0,-12872682,0]`;
- Level `240672`, Prim `q=3863`, Dimension/Rang `288`;
- Gewicht-2-`Γ0(N)`-cuspidale N-neue Modulsymbole, Vorzeichen `+1`;
- Atkin–Lehner-Primreihenfolge `[2,3,23,109]`;
- exakte Divisoren `[32,3,23,109]`;
- Wort `+--+`, Bits `[0,1,1,0]`, Index `6`.

Unabhängiger Readback:

- positiver V2-Fixture: Exit 0 / PASS;
- persistenter V1-Fixture: Exit 1, `basis: V2 format required`;
- Vollsuite: 1/1 akzeptiert, 81/81 verworfen;
- acht Quellkopien stimmen per FileCommander-SHA-256 mit den kanonischen
  workspace-Quellen überein;
- Manifest-SHA-256:
  `aaae013d48fc28570887ca88ede1b060625845e908bd71e29f54de57966dafde`;
- Target-Binding-SHA-256:
  `69249d11fd406c7c21e77c7acb7fe3b23674dab3ea72f77808d22d0c5e1b6548`;
- Hashmanifest-SHA-256:
  `207e5ecdfd8358225b838c87011a30f6d9a2755eddace55e0a84e22bb2483ef3`.

Bundle:
`<local-env>/.codex/.tmp/abc_targetbind_v2_20260901_040058`.
Der enthaltene Diff ist nur ein konzeptioneller Patch-Blueprint mit
Platzhaltern, nicht apply-ready und nicht angewendet.

## 4. Primärquellen-Check

- Hu–Wang beweisen unter speziellen lokalen/globalen Voraussetzungen eine
  Multiplicity-One-Aussage für bestimmte K1-Invarianten, aber keine direkte
  obere Schranke für den hier benötigten Normalisierungsfaser-Kopf μ:
  https://arxiv.org/abs/1608.07992
- Böckle–Khare–Manning berechnen Wiles-Defekte in augmentierten
  Deformations-/Hecke-Situationen; weder die lokale noch die Local-global-Arbeit
  liefert auf ihrer Oberfläche die benötigte familienuniforme obere
  Normalisierungsfaser-Schranke:
  https://arxiv.org/abs/1910.08507 und https://arxiv.org/abs/2108.09729
- Agashe verbindet Primteiler des Normalisierungsindex mit Kongruenzen zu
  Galois-Konjugierten, gibt aber keine familienuniforme Schranke für die gesamte
  Frey-lokale Fasermultiplizität:
  https://arxiv.org/html/2602.02954

Der lokale WISSEN-Korpus hatte für Hecke/Wiles/Atkin keine relevante
mathematische Fundstelle; dies ist nur ein begrenzter Korpus-No-Hit.

## 5. Reranking

1. **LSQG-μ:** Frey-lokaler Multiplizitätssatz bzw. gewichtete μ-Schranke.
   Bleibt mathematisch Rang 1; die Literaturrecherche hat ihn weder gelöst noch
   widerlegt.
2. **q3863-BIND:** kanonische Integration des bereits getesteten V2-Vertrags,
   ausschließlich nach eigener Freigabe und vollständiger Provenienzbindung.
   Operativ aussichtsreichster Einzelanker, aber derzeit blockiert.
3. **GRH/Idealnorm + Orbitgrad:** bedingte β-Route mit unabhängigen offenen
   GRH- und r_Q-Gates.
4. **α-Skalenbrücke:** getrennt und nachrangig; β ist nicht α.

Die ältere Separator-/Forbidden-Budget-Route springt nicht auf Rang 1 zurück:
Ein kleiner Trenner kontrolliert nach den vorhandenen Gegenmodellen μ nicht.
HSM–BM/Away wird erst neu bewertet, wenn der Carrierast fachlich widerlegt ist;
eine fehlende Laufberechtigung ist keine solche Widerlegung.

## 6. Nächstes Gate und Stopregeln

Kleinstes mathematisches Gate LSQG-μ-1: einen exakt typisierten Vergleich
zwischen `dim_Fq(B_m/mB_m)-1` und einer lokalisierten kohomologischen oder
Deformations-/Kongruenzmultiplizität formulieren und an den bekannten
Faserprodukt-Gegenmodellen falsifizieren. Akzeptiert wird nur eine numerische
obere Schranke für μ oder die gewichtete Summe; Tangentialdimension,
CI/Gorensteinheit, Wiles-Defekt oder ein kleiner Trenner allein genügen nicht.

Für q3863 gilt: Zielmismatch, falsche Basis oder echtes T5-Invarianz-FAIL
widerlegt nur den Carrier-Unterast. Fehlende Ergebnisse, Berechtigung oder
Live-Akzeptanz sind `BLOCKED_INPUT/BACKEND_STOP`; kein Auto-Retry, keine
Queue-/State-/Cache-/Prozessaktion und kein globaler Claim.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-529**
> Das typisierte LSQG-Gate bleibt offen. Für den q3863-Unterast
> ergänzt P13 das getrennte Annihilations-/Normalisierungsrang-Gate
> aus K-528/K-532: Metadatenbindung und wahrer Operatorreplay allein
> liefern noch keinen Unterrang von C_q. Kein tatsächliches
> Reyssat-Gegenbeispiel und keine automatische Produktionsfreigabe.
> **Beleg:** [P13-Detailreview](../../../../.RH/ROUTENINVENTUR_P13_DETAILREVIEW_2026-09-06.md).
