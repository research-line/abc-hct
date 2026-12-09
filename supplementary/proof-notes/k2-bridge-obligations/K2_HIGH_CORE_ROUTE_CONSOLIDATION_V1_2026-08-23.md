# K2: Hochkern-Route — Gesamtbilanz der vier Schritte und offene Gesamtlage

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-08-24):** Dieses Dokument enthält 4 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT (Abschnitte 1 und 2).

**Datum:** 2026-08-23 (Session ox-alpha/Hermes, Loop #4)
**Status:** KONSOLIDIERUNG / KEIN NEUER SATZ / ROUTENLAGE EXAKT
ZUSAMMENGEFASST
**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 1. Die vier gebuchten Schritte (Kette in Beweisreihenfolge)

```text
S1  GENERAL_ORBIT_RANK_INCLUSION_EXCLUSION_TRIANGLE_CORRECTION
    Lemma 1 (allgemeines Ranggesetz) + Satz 2 (exakte Schnittbilanz
    mit zergeschnittenen Hochkernen). Waldformeln als Spezialfall.

S2  TRIANGLE_CORE_PAIR_MAJORIZATION_SHARPNESS
    Lemma 3: sigma_3(B) <= (1/3) sum_e a_e*(|B|-2), scharf am
    Uniform-Dreieck; keine Verbesserung unter reinen Kantendaten.

S3  RATIO_GATE_UNBOUNDED_FAMILY
    Negativresultat: R=(m-2)/3 -> infinity auf der Cliquenfamilie;
    kein familienuniformes Verhältnis-Gate ohne Graphbedingung.
```

> **NACHTRAG [P 2026-08-24] — PRÄZISIERT**
> Die Cliquenfamilie ist nur eine abstrakte Stützmodellfamilie. Für
> tatsächliche Vertragsmitglieder ist weder Realisierbarkeit noch
> Unbeschränktheit des Supremums bewiesen.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §§3.2 und 3.7

```text
S4a K4_FREE_RATIO_BOUND
    Satz 4: Unter K_4-Freiheit verschwinden Kerne der Ordnung >=4;
    sigma_3^cut <= sum_(e in S)a_e*tau(e), tau(e)<=m-2. Supremum
    unter der Bedingung offen; Realisierbarkeit offen.

S4b BOUNDED_ORBIT_MULTIPLICITY_EXACT_ELIMINATION
    Satz 5: Unter m_o<=2 alle Hochkerne exakt null; Waldformeln auf
    beliebigen Graphen; Gate identisch null. Endliche Abbruchskala
    unter m_o<=k, Stufen scharf. Treibende Größe: Multiplizität,
    nicht Dreiecksfreiheit.
```

> **NACHTRAG [P 2026-08-24] — PRÄZISIERT**
> Gültig ist die Rangformel. Die Schnittbilanz verwendet auf allgemeinen
> Graphen `sigma_2^cut(S)` beziehungsweise nur komponententrennende
> Kanten, nicht die Summe aller entfernten Kanten.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.4

## 2. Exakte Logische Lage nach S1–S4b

Für die Partitionsroute `U_E^part` gilt nun eine vollständige
Dichotomie an der einzigen neu identifizierten Strukturgröße:

```text
m_o<=2  :  Waldformeln exakt, Gate=0, Route kantendatengestützt.
m_o>=3  :  Hochkernterme vorhanden; Kontrolle nur über
           (n-2)/3-Majorante (S2) bzw. tau(e)-Majorante (S4a),
           beide an Graphgröße bzw. lokaler Dreieckszahl hängend.
```

Beide Zweige sind mit exakten Beispielen belegt; es gibt keinen
unbestimmten Zwischenbereich. Die offene Frage ist damit **nicht mehr
kombinatorisch**, sondern rein arithmetisch:

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Die behauptete Dichotomie ist nicht geschlossen: Die Beispiele
> realisieren nur abstrakte Stützsysteme, die K4- und Schnittschritte
> benötigen Korrekturen, und alle Kernordnungen `k>=4` bleiben relevant.
> Kombinatorische und arithmetische Restfragen bestehen parallel.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §§3.2–3.7

```text
(G) Gibt es ein familienuniformes Wachstumsrecht für die maximale
    Orbitmultiplizität M_E:=max_o m_o(Q_tau(E)) im
    Standard-Frey--HCT-Familienvertrag — insbesondere M_E<=2,
    oder M_E=o(log N_E/log log N_E)?
```

Jede Antwort auf (G) schließt sofort an die bestehende Kette an:
`M_E<=2` gibt die Waldroute ohne Graphhypothese; polylogarithmisches
`M_E` kombiniert mit S2/S4a zu einer kontrollierten, wenn auch nicht
verschwindenden Hochkernkorrektur; unbeschränktes `M_E` macht die
Partitionsroute unkontrollierbar (S3).

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Aus einer Schranke für `M_E` allein folgt keine Kontrolle der
> vollständigen alternierenden Hochkernsummen; zusätzlich fehlen
> Graphgrößen-, Gewichts- und Realisierbarkeitsschranken. S3 kontrolliert
> nur den isolierten Dreierkern auf abstrakten Modellen.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §§3.2 und 3.7

## 3. Was diese Kette NICHT leistet

Unverändert offen und von S1–S4b unberührt:
- familienuniforme Ersttrennradien (`Xi`, `Lambda_E`, `Pi_E^log`);
- das eigentliche β-Wachstumsgate `(d_E-1)log X_E=o(log N_E)`;
- α (uniforme Zweigabstoßung) und die Zellskalenbrücke;
- FAQS, JBOUND, L3, abc.

Die Hochkern-Route ist ein Strukturbeitrag zur Schnittbilanz der
Partitionsoptimierung; sie beweist kein einziges der genannten Gates.

## 4. Nächster Angriffspunkt

Die Frage (G) ist arithmetisch. Ein erster beweisbarer Zwischenschritt
wäre die Formulierung von (G) als vorregistrierte Alternative im
Familienvertrag (Zweig G-ja / G-nein mit je vorhergesagter Konsequenz)
nach dem contract-first-Muster — dies erfordert einen Vertragseintrag
und ist bewusst NICHT in dieser Note geleistet.
