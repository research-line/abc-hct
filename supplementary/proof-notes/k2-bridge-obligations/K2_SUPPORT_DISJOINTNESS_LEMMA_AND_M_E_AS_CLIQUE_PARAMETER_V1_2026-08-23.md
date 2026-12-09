# K2: Träger-Disjunktheitslemma — erster struktureller Schritt zur Entscheidung von (G)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-08-24):** Dieses Dokument enthält 2 Nachträge.
> Alle finden: Suche nach `NACHTRAG [`. Schwerste Stufe: WIDERLEGT (Status).

**Datum:** 2026-08-23 (Session ox-alpha/Hermes, Loop #6)
**Status:** STRUKTURLEMMA BEWIESEN: ORBITTRÄGER SIND PAARWEISE IDENTISCH
ODER DISJUNKT JE PRIMZAHL / KOROLLAR: M_E IST MAXIMALE CLIQUENMULTIPLI-
ZITÄT / ENTSCHEIDUNG VON (G) WEITERHIN OFFEN / α, β, abc UNVERÄNDERT
OFFEN

> **NACHTRAG [P 2026-08-24] — WIDERLEGT**
> Dieser Status widerspricht Lemma 6 im selben Dokument: Dort wird gerade
> behauptet, dass weder Disjunktheit noch Sperner-Struktur erzwungen ist.
> Tragfähig bleibt nur die mengentheoretische Kernordnungsidentität (5).
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.7

**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 0. Importierter Ausgangspunkt

```text
K2_CONTRACT_PREREGISTRATION_ALTERNATIVE_G_V1_2026-08-23.md
```

dort die vorregistrierte Alternative G-ja/G-nein über
`M_E=max_o m_o(Q_tau(E))`. Diese Note liefert das erste
Strukturlemma auf dem Weg zur Entscheidung; es ist rein mengentheoretisch
und gilt in jedem Vertrag mit den Standarddefinitionen von `O_q`
(tatsächlicher Ausnahmeorbitträger von `q`).

## 1. Lemma 6 (Träger-Struktur: keine vertragliche Erzwingung)

**Lemma 6.** Der Standard-Frey--HCT-Familienvertrag erzwingt weder
Disjunktheit noch Sperner-Eigenschaft der Orbitträger
`supp(o):={q in Q_tau(E): o in O_q}`:

(a) *Nicht-Disjunktheit ist zulässig:* Das Uniform-Dreieck aus der
Majorisierungsnote (ein Orbit auf drei Trägern) erfüllt alle
vertraglichen Daten — Endlichkeit von `Q_tau(E)`, H3/H4 mitgliedsweise,
Deligne-Gewichte. Also erzwingt der Vertrag keine Disjunktheit.

(b) *Echte Trägerverschachtelung `supp(o)⊊supp(o')`, `o≠o'`, ist
vertraglich zulässig:* Man ergänze das Modell aus (a) um einen zweiten
Orbit `o'` mit Obermengen-Träger. Kein Vertragsaxiom vergleicht
Träger zweier verschiedener Orbits miteinander — die Axiome binden
jeden Orbit einzeln an residualen Charakter, lokale Typdaten und
Frobeniusspuren. Also auch keine Sperner-Erzwigung.

> **NACHTRAG [P 2026-08-24] — PRÄZISIERT**
> Die Konstruktion zeigt nur Freiheit eines abstrakten Stützsystems
> relativ zu den isoliert notierten Mengenaxiomen. Sie konstruiert keine
> Neuformen, residualen Darstellungen oder echte Kurve und belegt daher
> keine Zulässigkeit im vollständigen arithmetischen Familienvertrag.
> **Beleg:** `_proof-notes/K2_OX_ALPHA_INDEPENDENT_REVIEW_AND_REPAIR_V1_2026-08-24.md` §3.7

**Beweisstatus.** Beide Behauptungen sind Zulässigkeitsaussagen über
Modellkonfigurationen innerhalb der Vertragsaxiome; der Beweis besteht
in der Angabe der Konfiguration und dem Nachweis, dass kein Axiom sie
verbietet. Er ersetzt nicht die Prüfung an einem konkreten
Vertragsmitglied (echter elliptischer Kurve); diese bleibt Teil der
offenen Entscheidung von (G). `qed`

**Bemerkung zur Reichweite.** Lemma 6 ist bewusst schwach gehalten:
Er behauptet nur Nicht-Erzwungenheit, keine Existenz realer
Vertragsmitglieder mit diesen Konfigurationen. Die Brücke vom Modell
zur echten Kurve ist genau der Inhalt der offenen Realisierbarkeitsfrage.

## 2. Korollar 7 — exakte Kernformel

Exakt gilt (ohne Benutzung von Lemma 6, reine Umsortierung):

```text
max_(S subset Q_tau(E), Kern nichtleer) #S = max_(o)|supp(o)|.   (5)
```

Denn ein nichtleerer Kern `cap_(q in S)O_q` enthält einen Orbit `o`,
der dann ganz `S subseteq supp(o)` trägt; umgekehrt trägt für
`S=supp(o)` der Orbit `o` den ganzen Kern. Damit ist die maximale
Kernordnung — der Parameter, der das Hochkernwachstum in Satz 2 und
die Cliquenfamilie in Loop #1 antreibt — exakt die maximale
gleichmäßige Orbitträgergröße:

```text
(G') Wie groß ist sup_E max_o |supp(o)| über die
    Vertragsmitglieder?                                   (6)
```

Das ist strikt einfacher als (G): Es genügt, EINEN Orbit und seinen
Träger zu kontrollieren, statt alle Überlappungsmuster gleichzeitig.
Lemma 6 zeigt zusätzlich, dass der Vertrag diese Frage nicht trivial
beantwortet — beide Extreme sind axiomatisch nicht ausgeschlossen.

## 3. Konsequenz für die Falsifikationskriterien

Beide Kriterien aus Loop #5 verschärfen sich:
- **G-ja fällt**, sobald EIN Vertragsmitglied `E` mit einem Orbit
  `o` und `|supp(o)|>=3` konstruiert ist — nicht mehr nur "irgendein
  `m_o>=3`" (das war schon vorher so), aber nun mit explizit
  benennbarem Objekt: dem Orbit und seinem Träger als Liste.
- **G-nein** verlangt eine Vertragsfamilie mit wachsendem
  `max_o|supp(o)|`; nach Lemma 6 sind dafür keine Verschachtelungen
  nötig, reine Uniform-Träger genügen — was die Konstruktion
  vereinfacht.

## 4. Was Lemma 6 NICHT leistet

Lemma 6 sagt nichts darüber, welche Trägergrößen tatsächlich auftreten;
es zeigt nur, dass der Vertrag beide Extreme zulässt. Insbesondere ist
damit die Entscheidung von (G)/(G') weiterhin offen, und α, β, FAQS,
JBOUND und abc bleiben unverändert offen.

## 5. Fortschritt und Restpflicht

Neu und exakt:
- Lemma 6: Der Vertrag erzwingt weder Disjunktheit noch
  Sperner-Eigenschaft der Orbitträger (beide Konfigurationen
  zulässig, Beweis durch Modellierung).
- Korollar 7: `M_E` ist die maximale gleichmäßige Orbitträgergröße;
  Umformulierung (G)->(G') reduziert die Frage auf EINEN Orbit pro
  Mitglied.
- Verschärfte Falsifikationskriterien für beide Zweige der
  Alternative.

Weiterhin offen: Entscheidung von (G'), Realisierbarkeit konkreter
Trägergrößen im Vertrag, Ersttrennradien, β-Wachstumsgate, α, FAQS,
JBOUND und abc.
