# K2-B2 — Sockel-Schranken-Audit V1 (Folgevertrag der Triage K2-B1)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-15
**Bearbeiter:** LG (Operator-Session, independent-review-pass)
**Auftrag:** Folgevertrag aus `_proof-notes/K2_SHIMURA_BRIDGE_CANDIDATE_TRIAGE_V1_2026-08-15.md` §4:
(i) Quellenbindung der S6-Werkzeugliteratur, (ii) Prüfung, ob eine kongruenzideal-freie
`D^{o(1)}`-Sockelschranke aus bekannten Sätzen folgt, (iii) Gegenmodell-Design für die
Aggregationspflicht 5. **Typ:** Literatur-/Strukturaudit; kein Rechenlauf, keine
K2-Reaktivierung, kein CR-2b-b-/JBOUND-/abc-Claim.

---

## 1. Quellenbindung (Teil i — erledigt)

Vier Werkzeugquellen lokal unter `_sources/K2_B2_2026-08-15/` abgelegt; alle mit
`%PDF-`-Magic validiert; Autoren von Titelseiten bzw. Landing-Pages verifiziert:

| Datei | SHA-256 |
|---|---|
| `Mazur_1977_Modular_Curves_Eisenstein_Ideal_PMIHES47.pdf` (Publ. IHÉS 47, 33–186) | `c20c7e73be20d6cc961127504b6be019f7707e0ee6154ba1fac0bbfd5973be8a` |
| `Hu_Wang_2017_Multiplicity_One_mod_p_Shimura_Curves_Tame_arxiv1608.07992.pdf` (Y. Hu, H. Wang) | `c57ebfb3329acc829fc1442aaf733e2df9631bad1429a150b295ae7dbfd4481c` |
| `Wiles_Defect_Hecke_Algebras_Not_Complete_Intersections_arxiv1910.08507.pdf` | `0ef4068e7778f58a9114dd6b1ed32d6b9d6602310a775d6f46f61fae88227b8a` |
| `Hamidi_2026_Dnew_Modular_Degree_vs_Shimura_Degree_arxiv2607.23244.pdf` (M. M. Hamidi, 25.07.2026) | `960fc0429bcba4b0c91126b1d560b2f6c1951f32f919fe862421f0555c9f201b` |

## 2. Neuer Literaturbefund (Hamidi 2026) — die Zirkularitätswand ist jetzt aktuell belegt

Der Juli-2026-Preprint arXiv:2607.23244 beweist (unter Annahmen an die lokalen
Galois-Darstellungen) die Gleichheit von **vier** Größen: D-new-Modulargrad,
D-new-Kongruenzzahl, Shimura-Grad und Shimura-Kongruenzzahl; die beiden
Kongruenzzahlen sind stets gleich. Konsequenzen für die Brückensuche:

1. **S1/S3 der Triage sind damit nicht mehr nur strukturell, sondern aktuell
   literaturbelegt zirkulär:** Shimura-Parametrisierungsgrad und -Kongruenzzahl
   SIND (in den bewiesenen Fällen) das klassische Objekt — eine „Shimura-seitige
   Norm" dieser Klassen kann per Satz keine unabhängige rechte Seite sein.
2. **Orbitzahlen werden nicht kontrolliert:** Die Arbeit etabliert neue
   Multiplizität-eins-Fälle für Shimura-Jacobians (und neue Gegenbeispiele!),
   macht aber keine Aussage über die Zahl der Newform-Orbits im Support eines
   maximalen Ideals — die S6-Lücke bleibt real.

## 3. Verdikt Teil (ii): Die `D^{o(1)}`-Sockelschranke folgt NICHT aus bekannten Sätzen

**Begründung entlang der gebundenen Werkzeuge:**

- **Multiplizität-eins-Sätze (Mazur 1977; Hu–Wang 2017 und die dort
  aufgearbeitete Buzzard–Diamond–Jarvis-Linie)** kontrollieren die
  **Modul-Multiplizität eines festen ρ̄** in der (Kohomologie der) Jacobian —
  d. h. die Faserdimension pro Orbit, typischerweise = 1 unter
  Generizitäts-/Tame-Bedingungen. Sie sagen nichts über die **Zweigzahl** des
  lokalisierten Hecke-Rings `(T_new)_m` — genau die Größe, die
  `L_new^exc(E,q)` zählt. Schlimmer: Hamidi 2026 liefert **neue Gegenbeispiele**
  zu Multiplizität eins — selbst die Faserkontrolle ist nicht kostenlos uniform.
- **Wiles-Defekt (arXiv:1910.08507):** Für Hecke-Algebren, die keine vollständigen
  Durchschnitte sind, weicht der Kongruenzmodul vom Kotangentenraum ab; der
  Defekt ist eine echte, wachsende Größe. Das ist ein **Gegenindiz** gegen jede
  Hoffnung, Kongruenzmodul-Größen „im Allgemeinen klein" zu bekommen, und
  bestätigt zugleich, dass kongruenzmodulbasierte Argumente die
  Zirkularitätswand nicht umgehen (sie messen denselben Support).
- **Triviale Schranke bleibt Stand der Technik:** Zweigzahl ≤ dim der
  Atkin–Lehner-Zelle = `D` (am Reyssat-Anker: `L_new ≤ 1104` generische Hülle,
  `D ≤ 306` Zelle, beobachtete Ankerlänge 1). Zwischen `D` und `D^{o(1)}` liegt
  der gesamte Abstand; kein gebundener Satz schließt ihn.

**Verdikt:** `K2_B2_SOCKEL_BOUND_NOT_IMPLIED_BY_KNOWN_THEOREMS_NEW_THEOREM_REQUIRED`.
Der K2-Zielsatz (Triage §2/S6) ist ein **echtes neues Theorem**, kein
Literaturtransfer. Die Anforderungen bleiben wie typisiert: level-genaue,
kongruenzideal-/modulargrad-/L(Ad)-/periodenfreie Schranke der Zweigzahl von
`(T_new)_m`, q-uniform, aggregierbar.

## 4. Gegenmodell-Design für Pflicht 5 (Teil iii — Design, nicht ausgeführt)

Selbst eine bewiesene Einzel-q-Schranke `L_new^exc(E,q) ≤ C·D^δ` schließt die
FAQS-Aggregation `Σ_q L_new^exc(E,q)·log q ≤ ε·log N + C_ε` nicht: Die Menge
der beitragenden q ist durch Level-Raising-artige Kongruenzkriterien
charakterisiert, und ihre Anzahl bzw. log-Masse muss separat kontrolliert
werden. **Gegenmodell-Skizze (für einen späteren finiten Vertrag):** Suche in
einer Frey-Leiter-Familie nach Kurven, deren Fourier-Daten viele kleine
Level-Raising-Primstellen gleichzeitig zulassen (viele q mit
`L_new^exc(E,q) ≥ 1`); ein solches Beispiel würde belegen, dass Pflicht 5
eine eigene analytische Eingabe braucht (Dichtesatz über Level-Raising-Primes)
und nicht aus der Einzel-q-Schranke folgt. Umgekehrt wäre ein Dichtesatz
(„die log-Masse der Level-Raising-q ist `o(log N)`") ein eigenständiger,
präregistrierbarer Satzkandidat — er hätte die Form eines
Chebotarev-/Sieb-Arguments und wäre unabhängig von Kongruenzidealen.

## 5. Routenlage nach diesem Audit

K2 bleibt geschlossen (`PASTEN_MECHANISM_RELEVANT_NO_DIRECT_CR2BB_JBOUND_TRANSFER`).
Die Brückensuche hat jetzt: (a) fünf tote Kandidatenklassen (Triage V1, S1–S5,
S1/S3 seit Hamidi 2026 literaturbelegt), (b) einen präzise typisierten, als NEU
erkannten Zielsatz (S6-Sockelschranke), (c) zwei präregistrierbare
Folge-Satzkandidaten: den Sockelsatz selbst und den Level-Raising-Dichtesatz
(§4). Weitere autonome Literaturtransfers sind nicht erkennbar; der nächste
Fortschritt erfordert echte Beweisarbeit an (b)/(c) oder neuen externen Input.

## 6. Claim-Grenzen

Kein CR-2b-b-, JBOUND-, L3-, RELATION_OK- oder abc-Fortschritt;
`register_booking=false` unberührt. Kein Realaufruf, kein Queue-Eingriff.
Die Hamidi-2026-Aussagen sind einem Preprint entnommen (Landing-Page-Abstract
+ lokal gebundenes PDF); ihre Beweise wurden hier nicht nachgeprüft — für die
Zirkularitäts-Triage genügt die Aussagenrichtung, ein späterer Beweisimport
bräuchte eigene Prüfung.
