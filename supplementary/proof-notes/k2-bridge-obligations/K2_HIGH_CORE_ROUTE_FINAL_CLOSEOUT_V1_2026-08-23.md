# K2: Hochkern-Route — Abschlussbilanz nach zehn Iterationen

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-08-24):** Dieses Dokument enthält 4 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT (Abschnitte 1 und 2).

**Datum:** 2026-08-23 (Session ox-alpha/Hermes, Loop #10)
**Status:** ROUTE ABGESCHLOSSEN / WEITERFÜHRUNG ERFORDERT ENTWEDER
COMPUTE-FREIGABE ODER NEUEN ARITHMETISCHEN SATZ / α, β, abc UNVERÄNDERT
OFFEN
**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 1. Vollständige Kette der gebuchten Ergebnisse

```text
Loop 0  Allgemeines Orbitrang-Gesetz (Lemma 1) + exakte Schnittbilanz
        (Satz 2) mit zergeschnittenen Hochkernen; Waldformeln als
        Spezialfall. [SHA f9cefe11...]
Loop 1  Lemma 3: Dreieckskern-Majorante (n-2)/3-fach kantengebunden,
        scharf am Uniform-Dreieck. [SHA 79a13cbf...]
Loop 1b Verhältnis-Gate NEGATIV: R=(m-2)/3 -> infinity auf der
        Cliquenfamilie; kein Gate ohne Graphbedingung. [SHA eb2e95eb...]
Loop 2  Satz 4: Unter K_4-Freiheit Kerne >=4 exakt null;
        kantengebundene Majorante mit tau(e)<=m-2; Supremum offen,
        falsche Erstform vor Buchung zurückgezogen. [SHA 2caa9837...]
Loop 3  Satz 5: Unter Orbitmultiplizität m_o<=2 alle Hochkerne exakt
        null — Waldformeln ohne Waldhypothese; endliche Abbruchskala
        unter m_o<=k, Stufen scharf. Treibende Größe: Multiplizität.
        [SHA 25acb091...]
Loop 4  Konsolidierung: Dichotomie an M_E=max_o m_o(Q_tau(E));
        Frage (G) formuliert; ROUTENKARTE_2-Nachtrag gebucht.
        [SHA 99796466...]
Loop 5  Alternative (G) contract-first vorregistriert: G-ja vs. G-nein
        mit fixierter Blow-up-Funktion g und Falsifikationskriterien.
        [SHA 0fadcfab...]
Loop 6  Lemma 6 (Nicht-Erzwungenheit von Disjunktion/Sperner) +
        Korollar 7: maximale Kernordnung = max_o|supp(o)|;
        (G) reduziert auf (G'). [SHA f2a3f8e0...]
Loop 7  (G')-Unit-Test am Reyssat-Anker spezifiziert; Trivialitäts-
        befund: Einknoten-Anker kann (G') strukturell nicht entscheiden;
        nicht-triviale Instanziierung = Compute-Posten OHNE Autorisierung.
        [SHA f57ec6c8...]
Loop 8  Satz 8a/8b: Randfälle bewiesen (schwache Dimensionsschranke;
        M_E=1 unter Hypothese (RF)); Restfrage (G'') scharf formuliert
        mit drei RF*-Kandidaten. Erste zu scharfe Form korrigiert.
        [SHA d9eedb5a...]
Loop 9  RF*-Kandidat 1 angegriffen: Satz 9 (Charaktertrennung erzwingt
        Paar-Disjunktion); zwei zu scharfe Schrankenformen im Entwurf
        erkannt und zurückgezogen; Restfrage (G''') verschärft.
        [SHA 650f7495...]
```

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Die Kette ist nicht als geschlossen buchungsfähig: Loop 1b gilt nur
> auf abstrakten Modellen; Loop 3 enthält eine falsche Schnittformel;
> Loop 8 eine unbegründete Dimensionsschranke; Loop 9 nur eine
> tautologische, nicht typisierte Charakterbedingung. Zudem banden die
> SHA-Kürzel von Loop 0/1 nicht mehr die gelesenen Dateien.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §§3.2–3.8

## 2. Endgültige Lage

**Bewiesen und geschlossen:** Die Hochkernstruktur der
Partitionsroute ist vollständig kartiert — exakte Gesetze, scharfe
Majoranten, Negativresultate, bedingte Kontrollen, Vorregistrierungen
(G)->(G')->(G'')->(G''') und ein angegriffener RF*-Kandidat.

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Vollständig kartiert ist nur die formale Inklusions--Exklusionsidentität.
> Die abgeleiteten Kontroll-, Dimensions-, Profil- und
> Realisierbarkeitsaussagen bleiben offen oder sind widerlegt.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §4

**Der verbleibende Kern braucht Ressourcen oder neuen Satz:**
1. Compute-Freigabe: Mehr-Primzahlen-Orbitträger am Reyssat-Anker
   (3863 + Same-Level-Trenner), um `M_(E_R)` real auszulesen.

> **NACHTRAG [P 2026-08-24] — PRÄZISIERT**
> Zusätzliche Trenner müssen zuerst als tatsächliche Ausnahmeprimzahlen
> im Vertrag verifiziert werden; beliebige Same-Level-Trenner dürfen
> `Q_tau(E_R)` nicht definitorisch erweitern.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.6
2. Arithmetischer Satz: Sublogarithmizität der größten
   Charakter-Profilklasse (G'''), oder einer der übrigen
   RF*-Kandidaten.

Beides ist in dieser Session weder beauftragt noch möglich (kein
Laptop-Compute per Uservorgabe; der arithmetische Satz ist offene
Forschung). Weitere Iterationen derselben Loop würden nur Wiederholung
ohne Substanz produzieren — die Route ist an ihrem natürlichen Ende.

## 3. Unverändert offen

Ersttrennradien (`Xi`, `Lambda_E`, `Pi_E^log`), β-Wachstumsgate,
α, FAQS, JBOUND, L3, abc. Meilenstein `23/36`, TOTALSPERRE.
Kein Build, keine PDFs, keine Paper-Nachzüge — gemäß Ablagevorgabe
nur Steuerdateien.

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> EN/DE-v0.25 enthielten Proposition 24 bereits. Ein Build oder eine
> PDF-Änderung fand zwar nicht statt, ein Paper-Quellnachzug aber sehr wohl.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.8
