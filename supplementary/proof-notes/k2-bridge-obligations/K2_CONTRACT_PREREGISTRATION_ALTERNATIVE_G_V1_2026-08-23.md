# K2: Vorregistrierte Vertragssalternative (G) — Orbitmultiplizitätsrecht

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-08-24):** Dieses Dokument enthält 2 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT (Abschnitt 2).

**Datum:** 2026-08-23 (Session ox-alpha/Hermes, Loop #5)
**Status:** CONTRACT-FIRST VORREGISTRIERUNG / ZWEI AUSGANGSZWEIGE MIT
VORHERGESAGTEN KONSEQUENZEN / KEINE MESSUNG, KEIN BEWEIS DER ZWEIFRAGE /
α, β, abc UNVERÄNDERT OFFEN
**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 0. Importierter Ausgangspunkt

```text
K2_HIGH_CORE_ROUTE_CONSOLIDATION_V1_2026-08-23.md
```

dort Frage (G): Gibt es ein familienuniformes Wachstumsrecht für

```text
M_E := max_(o) m_o(Q_tau(E)),   m_o(Q)=#{q in Q: o in O_q}?    (0)
```

Diese Note registriert (G) als vorregistrierte Alternative im
Standard-Frey--HCT-Familienvertrag — nach dem contract-first-Muster:
Zwei Zweige mit vorhergesagten Konsequenzen werden JETZT fixiert,
bevor irgendeine Prüfung, Berechnung oder Konstruktion läuft. Eine
Falsifikation eines Zweiges ist dann ein bewertbares Ergebnis.

## 1. Die Alternative

**Zweig G-ja (Multiplizitätsrecht):** Es gibt eine Funktion
`f: N -> R_(>0)` mit `f(X)->0` für `X->infinity`, so dass für jede
Zelle `X -> infinity` und alle `E` der Zelle

```text
M_E <= log(N_E)^{f(log N_E)}     (polylogarithmisch).          (1)
```

Der Spezialfall `M_E<=2` (Satz-5-Bedingung) ist die stärkste Form.

**Zweig G-nein (Multiplizitätsblow-up):** Es gibt eine Familie von
Vertragsmitgliedern `E_j` mit

```text
M_(E_j) >= g(log N_(E_j))    für eine fest vorgeschriebene,
                             wachsende Funktion g.             (2)
```

Als Vorschlag für `g`: `g(X)=c*log X/log log X` (die kleinste Stufe,
die in der Schnittbilanz noch sichtbar wird), als Gegenkandidat auch
`g(X)=log X^delta`. Die konkrete Wahl von `g` ist Teil der
Vorregistrierung und wird nachträglich nicht geglättet.

## 2. Vorhergesagte Konsequenzen (jetzt fixiert)

| Ausgang | Sofortige Konsequenz | Betroffene Gates |
|---|---|---|
| **G-ja mit `M_E<=2`** | Waldformeln auf beliebigen Graphen; Verhältnis-Gate=0; Partitionsroute kantendatengestützt exakt | Hochkernkorrektur stirbt komplett (Satz 5); β-Gate reduziert auf reine Ersttrenner-/Dimensionsfrage |
| **G-ja polylogarithmisch** | `(n-2)/3`-Majorante kontrollierbar, wenn `n=log^{O(1)}N_E`; Gesamtkorrektur `sigma_3^cut = log^{O(1)}(N_E)*o(...)` — Kontrolle nur kombiniert mit einer Graphgrößenschranke | Hochkernkorrektur substanziell, aber handhabbar; β bleibt offen |
| **G-nein (`g` wie oben)** | Blockrangsummen durch Dreieckskerne beliebig dominant; Partitionsroute unkontrollierbar ohne neue Struktur | Route S1–S4b endet negativ; Hochkernkorrektur ist echtes Hindernis, nicht Artefakt |

> **NACHTRAG [P 2026-08-24] — PRÄZISIERT**
> Die erste Tabellenzeile ist nur mit `sigma_2^cut(S)` statt der Summe
> aller entfernten Kanten gültig. Eine Reduktion des β-Gates auf eine
> „Dimensionsfrage“ ist wegen der widerlegten Zellendimensionsschranke nicht belegt.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §§3.4 und 3.5

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Die G-nein-Zeile folgt nicht: Große isolierte Dreierkerne dominieren
> die Blockrangsumme nicht notwendig; in der Cliquenmodellfamilie heben
> höhere Kerne den kubischen Term alternierend auf. Zudem fehlt die
> Realisierbarkeit in der tatsächlichen arithmetischen Familie.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §§3.2 und 3.7

Vorhergesagte Falsifikationskosten: G-ja fällt durch EINE explizite
Vertragsfamilie mit `m_o>=3` auf wachsenden Trägern; G-nein fällt
durch EINEN uniformen Multiplizitätssatz. Beide Fälschungen sind
endlich überprüfbar konstruierbar bzw. beweisbar — das Kriterium der
Pipeline an eine echte Alternative.

## 3. Was zur Entscheidung von (G) gehört — und was nicht

Entscheidende Objekte sind tatsächliche Hecke-Orbitträger über den
Ausnahmeprimzahlen `Q_tau(E)` im Vertragssinn (Orbits `[g]≠[f_E]`
auf denselben Leitern). NICHT entscheidungsrelevant und ausdrücklich
ausgeschlossen: Heuristiken über "zufällige" Orbitverteilungen ohne
Vertragsbindung, Cliquen-Muster außerhalb des Vertrags, numerisches
Sampling ohne Beweisstatus.

## 4. Fortschritt und Restpflicht

Neu gebucht:
- Vorregistrierung (G) mit zwei Zweigen, fixierter Blow-up-Funktion
  `g` und vorhergesagten Konsequenzen je Zweig.
- Explizite Falsifikationskriterien beider Zweige.
- Abgrenzung: was bei der Entscheidung zählt (vertragliche Orbitdaten)
  und was nicht (ungebundene Heuristiken/Sampling).

Offen: die Entscheidung selbst; sämtliche bisherigen Restpflichten
(Ersttrennradien, β-Wachstumsgate, α, FAQS, JBOUND, abc). Keine
Messung oder Prüfung wurde durchgeführt; diese Registrierung ist rein
contract-first.
