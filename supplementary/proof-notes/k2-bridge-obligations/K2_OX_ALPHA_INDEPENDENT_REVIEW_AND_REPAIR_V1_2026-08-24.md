# K2: Unabhängiges Review und Reparaturprotokoll der ox-alpha/Hermes-Ergebnisse

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-24 (GPT/Codex, <compute-host>)
**Status:** REVIEW UND REPARATUR ABGESCHLOSSEN / STATISCHER READBACK PASS
**Scope:** Die zwölf auf 2026-08-23 datierten ox-alpha/Hermes-Proof-Notes, Proposition 24 in EN/DE-v0.25 (repariert als v0.26) sowie die davon abhängigen Projekt- und Root-Register.
**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3-, abc- oder RH-Beweis. Kein Build, Upload, Release oder Registerbooking als wissenschaftlicher Fortschritt.

## 1. Kurzurteil

Der formal-mengentheoretische Kern von Proposition 24 ist tragfähig:

```text
r_B = sum_(q in B) r_q
      + sum_(k>=2)(-1)^(k+1) sigma_k(B),

sum_(D in C(Gamma_E\S)) r_D
 = r_Q + sum_(k>=2)(-1)^k sigma_k^cut(S).
```

Beide Identitäten folgen orbitweise aus gewichteter Mengen-Inklusion--Exklusion. Mehrere nachgelagerte Deutungen und Folgesätze sind dagegen falsch oder stärker formuliert, als die Beweise tragen. Sie dürfen ohne die Nachträge dieses Reviews nicht weiterverwendet werden.

## 2. Prüfmethode

1. Alle zwölf ox-alpha/Hermes-Proof-Notes vollständig gelesen.
2. Proposition 24 und Beweis in EN/DE-v0.25 strukturell verglichen.
3. Formeln gegen die projektinternen Definitionen von `O_q`, `r_B`, `sigma_k` und `sigma_k^cut` geprüft.
4. Kleine Gegenmodelle für Dreieck, redundanten Kantenschnitt und Vollschnitt einer Clique ausgewertet.
5. Projektweiter und rootweiter Sweep nach wiederholten Formulierungen, Beweisfiguren und gebuchten Hashes.
6. SHA-256 der vier zentralen Artefakte live neu berechnet.

## 3. Befunde und Gegenbelege

### 3.1 Vorzeichen der Schnittbilanz

In der korrekten Formel trägt `k=2` mit Plus, `k=3` mit Minus und `k=4` wieder mit Plus bei. Die Prosa in Proof-Note und EN/DE-v0.25 behauptet das Gegenteil für Dreier- und Viererkerne.

Gegenprobe am Uniform-Dreieck:

```text
r_Q=1, sum_D r_D=3, sigma_2^cut=3, sigma_3^cut=1,
3 = 1 + 3 - 1.
```

Der Dreierkern trägt also `-1`, nicht `+1`.

### 3.2 Cliquenfamilie: Dreierverhältnis versus volle Schnittkorrektur

Für das abstrakte Stützsystem mit einem Orbit auf allen `m` Knoten gilt beim Vollschnitt formal

```text
sigma_3^cut / sum_e a_e = binom(m,3)/binom(m,2) = (m-2)/3.
```

Das zeigt nur die Unbeschränktheit des isolierten Dreierkern-Verhältnisses über diesen abstrakten Modellen. Es zeigt weder die Existenz entsprechender tatsächlicher Frey--HCT-Familienmitglieder noch ein Anwachsen der gesamten Blockrangkorrektur.

Die in der Vorgängernote behauptete Identität

```text
m-1 = binom(m,2)-binom(m,3)
```

ist bereits für `m=4` falsch: links `3`, rechts `2`. Richtig ist

```text
m-1 = sum_(k=2)^m (-1)^k binom(m,k);
```

die höheren Kerne stellen die vollständige alternierende Aufhebung her.

### 3.3 Zerschnittenes Dreieck ist nicht dasselbe wie Dreieck mit entfernter Kante

Sei `Gamma` ein Dreieck und `S` bestehe aus genau einer Kante. Dann bleibt `Gamma\S` zusammenhängend. Der Dreierkern liegt weiterhin in einem Block und ist nicht zerschnitten, obwohl sein Dreieck eine Kante aus `S` enthält.

Daher muss

```text
T_cut(S) := {Dreiecke T : T liegt in keinem Komponentenblock}
```

verwendet werden. Nur die Richtung „zerschnittenes Dreieck enthält mindestens eine entfernte, komponententrennende Kante“ ist gültig.

### 3.4 Multiplizität höchstens zwei: falsche Wald-Schnittformel

Nimm ein Dreieck, dessen drei Kanten von drei verschiedenen Orbits mit Gewicht eins getragen werden. Dann hat jeder Orbit Multiplizität zwei. Entferne nur eine Kante. Der Restgraph bleibt zusammenhängend:

```text
sum_D r_D = r_Q = 3,
r_Q + sum_(e in S)a_e = 4.
```

Damit ist die behauptete Formel `sum_D r_D=r_Q+sum_(e in S)a_e` auf beliebigen Graphen falsch. Richtig ist

```text
sum_D r_D = r_Q + sigma_2^cut(S)
          = r_Q + sum_(e in S_sep)a_e,
```

wobei `S_sep` nur entfernte Kanten mit Endpunkten in verschiedenen Komponenten enthält. Im Wald gilt `S_sep=S`.

### 3.5 Unbegründete Dimensionsschranke

Aus `supp(o) subset Q_tau(E)` folgt `M_E<=#Q_tau(E)`, aber nicht
`#Q_tau(E)<=#{Orbits in der Zelle}`. Ein und derselbe Orbit darf in den verwendeten Stützdefinitionen mehrere Primzahlen tragen; genau diese Mehrfachträgerschaft ist die offene Größe `M_E`.

Das abstrakte Ein-Orbit-Modell aus §3.2 hat `M_E=m` bei nur einem Orbit. Es beweist keine arithmetische Realisierbarkeit, widerlegt aber die Behauptung, die Dimensionsschranke folge formal aus den bisher notierten Stützaxiomen.

### 3.6 Charakterprofil-Schritt ist tautologisch und nicht typisiert

Die Definition `chi_p:=psi_o|_{G_Q,p}` hängt weiterhin von `o` ab und definiert daher kein orbitunabhängiges Profil der Primzahl `p`. Bedingung (CH) lautet inhaltlich bereits, dass kein Orbit beide Primzahlen trägt; die anschließende Disjunktion ist deshalb eine Umformulierung der Annahme, kein neuer arithmetischer Satz.

Für einen nichttrivialen Schritt fehlen:

1. ein von `o` unabhängiges Primzahlprofil,
2. ein beweisbares Inkompatibilitätskriterium,
3. der Beweis, dass ein gemeinsamer Orbit dieses Kriterium verletzt.

Die als Korollar 10 formulierte min-Schranke wird im selben Dokument selbst zurückgezogen und ist nicht buchungsfähig.

### 3.6a Reyssat-Anker trägt keine Singleton-Separatoraussage

Aus dem einzelnen Reyssat-Anker folgt nicht `Q_tau(E)={3863}`. Diese
Gleichheit gilt nur, wenn zusätzlich vorausgesetzt wird, dass keine weitere
Ausnahmeprimzahl trennt. Ebenso dürfen weitere Separatorprimzahlen nicht ohne
arithmetische Daten frei ergänzt werden. Der Unit-Test bleibt eine konditionale
Spezifikation, kein Beweis der Singleton-Situation.

### 3.7 Modellfreiheit ist keine Existenz in der arithmetischen Familie

Abstrakte Stützsysteme zeigen höchstens, dass Disjunktheit oder Sperner-Struktur aus den isoliert notierten Mengenaxiomen nicht folgt. Ohne tatsächliche Neuformen, residuale Darstellungen und lokale Verträglichkeitsdaten zeigen sie nicht, dass ein vollständiges Vertragsmitglied beziehungsweise eine echte elliptische Kurve existiert.

Daher sind Aussagen über `sup_(E,S)` auf der tatsächlichen Familie offen; zulässig ist nur ein Modell-Supremum oder die Aussage „aus den derzeit notierten Stützaxiomen nicht ableitbar“.

### 3.8 Provenienz- und Scope-Bruch

Vor der Reparatur wurden live berechnet:

```text
GENERAL_ORBIT...md
  gebucht: f9cefe11186f858f41ff1fbd699f482c7336505c16e33c8e9f402a4965ee5e6d
  tatsächlich: 736a7925860d434933d30ae1eac121511c19650fc94c34bb6ee4020cd0a8b90a

TRIANGLE_CORE...md
  gebucht: 79a13cbf0091269435bd8538e2286663df34764156ac6d74c48a7f7cc4792145
  tatsächlich: 8b12b93d8d5bbae853448531f4c047e688f3633d8af4e6da6f9dd235334db5d7
```

Damit banden BEWEISNOTIZ und STATUS_UEBERSICHT_7 nicht mehr die gelesenen Dateien. Die EN-/DE-Quellhashes waren dagegen bytegenau korrekt:

```text
EN 827413f21737417e6fb7bab0cfaa46971f897bd72dece48a11ae9d0a9f73e983
DE f1ac29980846691f473635a49d60e5dbbbea5b12fccb363470661aa1734b4821
```

Zusätzlich behauptet BEWEISNOTIZ, ein Paper-.tex-Nachzug sei nicht beauftragt gewesen, während beide Quellen bereits v0.25 mit Proposition 24 enthalten. Der User autorisierte am 2026-08-24 ausdrücklich Reparaturmaßnahmen; dies autorisiert die Korrektur, heilt aber nicht rückwirkend die widersprüchliche Provenienz.

## 4. Tragfähiger Rest

Weiterverwendbar sind nach Korrektur der Deutung:

- gewichtete Inklusion--Exklusion für `r_B`,
- die allgemeine Schnittbilanz mit `sigma_k^cut`,
- die Dreierkern-Majorante durch alle relevanten Paargewichte und Knotenzahl,
- das formale Cliquen-Gegenmodell für das isolierte Dreierverhältnis, ausdrücklich nur auf abstrakter Modellebene,
- das Verschwinden aller `sigma_k` für `k>=3` unter `m_o<=2`,
- die Identität „maximale nichtleere Kernordnung = maximale Orbitträgergröße“ als reine Mengenumsortierung,
- die unveränderte Claim-Grenze: α, β und abc bleiben offen.

## 5. Ausgeführter Reparaturumfang

- WIDERLEGT-/PRÄZISIERT-Nachträge stehen unmittelbar an allen betroffenen
  Proof-Note-Stellen und in den wiederholenden Projektregistern.
- Die Vorzeichenprosa ist in EN/DE-v0.26 synchron berichtigt; die Formeln
  (33)/(34) blieben unverändert.
- Falsche Folgesätze wurden nicht gelöscht, sondern sichtbar gesperrt und mit
  korrekten Ersatzformeln versehen.
- BEWEISNOTIZ, KONZEPT, STATUS_UEBERSICHT_7 und die abhängigen
  Routen-/Abschlussnoten wurden nachgezogen.
- Alle zwölf Proof-Notes und beide TeX-Quellen sind nach dem letzten
  Schreibzugriff im Reparaturmanifest neu gehasht.
- Kein PDF-Build wird behauptet; die gebauten PDFs bleiben v0.17.

## 6. RH-Abgrenzung

Im RH-Projekt waren bis zum Ende von ox-alpha am 2026-08-24 11:19 CEST weder eine ox-alpha/Hermes-Kennung noch ein auf 2026-08-24 datiertes Ergebnisartefakt auffindbar. BEWEISNOTIZ.md und TODO.md waren zuletzt am 2026-08-22 geändert. Daher existiert dort kein ox-alpha-Ergebnis, das fachlich repariert werden könnte; RH bleibt unverändert.

## 7. Abschlussreadback

- Zwölf von zwölf Proof-Notes: deklarierte und tatsächliche Nachtragszahl
  identisch, Codeblockgrenzen paarig, Mojibake jeweils null.
- Projekt-BEWEISNOTIZ: 50 deklarierte und 50 tatsächliche Nachtragsblöcke;
  Backtick- und Tilde-Codeblockgrenzen jeweils paarig, Mojibake null.
- EN/DE-v0.26: je 24 Proposition-Anfänge/-Enden und 24
  Beweisanfänge/-enden; Gleichungen (33)/(34) je einmal; alte invertierte
  Vorzeichenformulierung null Treffer.
- Deutsche TeX-Quelle: 984 echte Umlaut-/ß-Zeichen, Mojibake null.
- Prä-Reparatur-Snapshot: 17 Dateien.
- Reparaturmanifest:
  `_results/K2_OX_ALPHA_REPAIR_MANIFEST_2026-08-24.md`,
  SHA-256
  `62ce61d8df45cf41d87eb28fa491e8a887acde01c93aa3ac68e03f6b07bf69f8`.
- Projektregister, `STATUS_UEBERSICHT_7.md` und `ROUTENKARTE_2.md`
  enthalten die Reparaturgrenze. Kein Build, Upload, Release oder
  wissenschaftliches Registerbooking.
