# K2-B1 — Shimura-seitige Kandidatenklassen-Triage für die K2-Folgebrücke (V1)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-15
**Bearbeiter:** LG (Operator-Session, Fable)
**Auftrag:** TODO_3.md:254–260 („K2-Folgebrücke nur als neuer Satz"). Anschluss an
`_proof-notes/G1_ABC_PASTEN_SHIMURA_JBOUND_FEASIBILITY_V1_OUTCOME_2026-08-13.md`
(fünf Brückenpflichten, §5) und dessen Routenfrage (§7).
**Typ:** Strukturklassifizierende Theorie-Triage auf Literaturebene. Kein
Produktionslauf, kein Queue-Eingriff, keine K2-Reaktivierung, kein
CR-2b-b-/JBOUND-/L3-/abc-Claim. **Literaturstatus:** Die genannten Sätze sind
Standardliteratur nach bestem Kenntnisstand; ihre bytegenaue Quellenbindung ist
ausdrücklich Teil des Folgevertrags (§4), nicht dieser Note. Diese Note bucht
deshalb keinen verifizierten Negativ-PASS, sondern eine begründete Triage.

---

## 1. Gegenstand

Gesucht ist eine typisierte Ungleichung

    L_new^exc(E,q)  bzw.  log|D_ker(E)|   ≤   (integrale Shimura-seitige Norm)

deren rechte Seite **unabhängig** von Modulargrad, Ziel-Kongruenzideal,
`L(Ad E,1)` und dem abc-äquivalenten Periodenziel durch eine
`N^{o(1)}`-Orbitmasse kontrolliert wird (Pflichten 1–5 des K2-Digests, §5).
Die Triage prüft die sechs naheliegenden Shimura-seitigen Kandidatenklassen
gegen die Pflichten — vorrangig gegen Pflicht 4 (Zirkularitätswand) und
Pflicht 3 (Same-Level-Orbit-Repulsion statt globaler Bewertungsmasse).

## 2. Triage der Kandidatenklassen

**S1 — Jacquet–Langlands-transportiertes Kongruenzideal.** Für die
quaternionische Übertragung `f^D` von `f` identifiziert die klassische
Kongruenzideal-Transfertheorie (Ribet-Schule; Helm; Pollack–Weston-Typ)
das quaternionische Kongruenzideal mit dem klassischen bis auf kontrollierte
Euler-Faktoren an den Primstellen der Diskriminante `D`. **Verdikt: verletzt
Pflicht 4 strukturell** — gleicher Support, gleiche Größenordnung; die
„Shimura-Seite" ist hier bloße Relokation des zirkulären Objekts. (Genau die
im Digest §5 benannte Wand: derselbe Kongruenzideal-/Modulargrad-Support.)

**S2 — Quaternionische Petersson-Norm.** Über Formeln vom
Prasanna-/Ichino-Typ ist `⟨f^D, f^D⟩` bis auf Perioden- und lokale Faktoren an
`L(Ad f,1)` gebunden. **Verdikt: verletzt Pflicht 4 wörtlich** — `L(Ad E,1)`
ist im Auftrag ausdrücklich als verbotene rechte Seite gelistet.

**S3 — Shimura-Parametrisierungsgrad `deg(φ_D: X_D → E)`.** Die
Ribet–Takahashi-Klasse von Formeln bindet `deg φ_D / deg φ` an lokale Faktoren
über den `D`-Primstellen. **Verdikt: verletzt Pflicht 4** — ein
Parametrisierungsquotient dieser Klasse ist eine Funktion des Modulargrads
plus kontrollierter lokaler Terme, keine unabhängige Obergrenze.

**S4 — Arakelov-/Petersson-Untergrenzen der Pasten-JNT-Maschine.** Das ist
der im K2-Digest gebundene Mechanismus selbst: Er kontrolliert die **globale**
Produktmasse von Bewertungsexponenten (`∏_{p|N*} v_p(Δ) ≤ κ N^{11/2+ε}` u. ä.).
**Verdikt: verletzt Pflicht 3** (globale statt fester q-adischer
Same-Level-Masse) — bereits terminaler Digest-Befund; hier nur als Klasse
eingeordnet, nicht neu geprüft.

**S5 — Spezialzyklen/Höhenpaarungen (Gross–Zagier-/Yuan–Zhang-Klasse).**
Höhenpaarungen von Spezialpunkten sind über Gross–Zagier-artige Formeln an
L-Werte und Perioden gebunden; die parallele RH-seitige Prüfung
(`G1_RH_ABC_HINFINITY_CANDIDATE_AUDIT_V1`) hat die Yuan–Zhang-Höhenpaarung
bereits als Brückenkandidat verworfen. **Verdikt: verletzt Pflicht 4**
(L-Wert-/Perioden-Support).

**S6 — Residuale Multiplizitäts-/Idealtiefen-Schranken in der q-Torsion.**
Die einzige Klasse ohne sofortige Zirkularität. Beobachtung:
`L_new^exc(E,q)` zählt Newform-Orbits `g` mit `ρ̄_g ≅ ρ̄_E (mod q)` in der
festen Same-Level-Zelle — alle diese Orbits liegen im Support **desselben
maximalen Hecke-Ideals** `m = (q, T_ℓ − a_ℓ(E))`. Die Orbitzahl ist daher
durch algebraische Invarianten von `m` kontrollierbar, z. B.

    L_new^exc(E,q) ≤ (Zahl der minimalen Primideale von (T_new)_m)
                   ≤ dim_{F_q} (T_new/m-Sockel-Daten)  bzw.
    2·L_new^exc(E,q) ≤ dim_{F_q} J_0(N)_new[m]   (unter Semisimplizitäts-/
                                                  Multiplizitätskontrolle).

Die Werkzeuge dieser Klasse (Mazur-Multiplizität-eins und Nachfolger:
Ribet, Helm; geometrische `[m]`-Torsionsschranken über étale Kohomologie)
sind **level-genau** und referenzieren weder Modulargrad noch `L(Ad E,1)`
noch das Periodenziel. **Verdikt: OFFEN — einzige triagierte Klasse, die
Pflicht 4 nicht per Konstruktion verletzt.** Die bekannten
Multiplizität-eins-Sätze kontrollieren allerdings die Multiplizität EINES
Orbits, nicht die ORBITZAHL im selben `m`; die fehlende Aussage ist präzise:

> **(K2-Zielsatz, Kandidatenform)** Für die feste Atkin–Lehner-Zelle
> (Dimension `D`) und `m = (q, T_ℓ − a_ℓ(E))` gilt eine kongruenzideal- und
> modulargradfreie Schranke
> `dim_{F_q} (J-Torsion bzw. Hecke-Sockel an m, new part) ≤ D^{o(1)}·q^{O(1)}`
> — uniform in `q` und im Frey-Leiter bei festen lokalen Typen (Pflicht 2),
> mit Aggregierbarkeit zu `Σ_q L_new^exc(E,q)·log q ≤ ε·log N + C_ε`
> (Pflicht 5).

Am Reyssat-Anker (N=240672, q=3863, D ≤ 306, beobachtete Ankerlänge 1)
wäre bereits jede Schranke der Form `≤ C·D^δ` mit kleinem δ inhaltlich
scharf genug für die dortige Zelle; die eigentliche Härte liegt in der
`q`-Uniformität (Pflicht 2) und der Aggregation (Pflicht 5), nicht am
Einzelanker.

## 3. Ergebnis der Triage

- **S1, S2, S3, S5:** je an Pflicht 4 (Zirkularitätswand) strukturell
  gescheitert; **S4** an Pflicht 3 (bereits terminaler Digest-Befund).
  Keine dieser Klassen darf in einem Folgevertrag als „unabhängige rechte
  Seite" angesetzt werden — das schließt vier Scheinrouten vorab.
- **S6 (residuale Multiplizitäts-/Idealtiefen-Schranken):** einziger offener
  Kandidat. Der fehlende Satz ist jetzt als Kandidatenform typisiert (§2/S6)
  und in die fünf Pflichten des Digests eingehängt: Pflicht 1 = die
  Sockel-/Torsionsungleichung selbst, Pflicht 2 = q-Uniformität, Pflicht 3 =
  per Konstruktion Same-Level (feste Zelle, festes m), Pflicht 4 = per
  Konstruktion (keine Kongruenzideal-/Modulargrad-/L-Wert-Referenz),
  Pflicht 5 = Aggregationslemma über q.

**Damit ist K2 NICHT reaktiviert.** Die Triage ersetzt keinen der fünf
Pflichtsätze; sie ordnet nur den Suchraum und benennt den einzigen
strukturell zulässigen Angriffspunkt.

## 4. Folgevertrag (präregistrierbar, hier NICHT ausgeführt)

`K2-B2 — Sockel-Schranken-Audit`: (i) bytegenaue Quellenbindung der
S6-Werkzeugliteratur (Mazur Eisenstein-Ideal-Multiplizität; Ribet-/
Helm-Nachfolger; étale q-Torsionsschranken), (ii) Prüfung, ob eine
`D^{o(1)}`- oder wenigstens `D^{1/2+o(1)}`-Sockelschranke für `(T_new)_m` an
der Reyssat-Zelle aus bekannten Sätzen folgt oder ein echtes neues Theorem
braucht, (iii) explizites Gegenmodell-Design für die Aggregationspflicht 5.
Reine Lese-/Beweisarbeit ohne Rechenlauf; eigener Vertrag, eigene Präreg.

## 5. Claim-Grenzen

Kein CR-2b-b-, JBOUND-, L3-, RELATION_OK- oder abc-Fortschritt;
`register_booking=false` bleibt unberührt. Kein Realaufruf, kein
Queue-Eingriff, `bnfisprincipal` nicht berührt. Die Verdikte S1–S5 sind
begründete Struktur-Triagen auf Basis der Standardliteratur und des
gebundenen K2-Digests — sie werden erst mit der Quellenbindung in K2-B2 zu
verifizierten Negativ-PASSes. S6 ist eine Zielsatz-Typisierung, kein
bewiesener Satz.

## 6. Quellen (lokal gebunden)

- `_proof-notes/G1_ABC_PASTEN_SHIMURA_JBOUND_FEASIBILITY_V1_OUTCOME_2026-08-13.md`
  (fünf Pflichten, Reyssat-Anker, Pasten-Mechanismus-Zuordnung).
- `.LAB/.RH/DRAFT__RH_Pick_Herglotz_Diagnostic/_proof-notes/G1_RH_ABC_HINFINITY_CANDIDATE_AUDIT_V1_OUTCOME_2026-08-13.md`
  (Yuan–Zhang-Verdikt der Schwesterprüfung).
- Pasten-Primärquellen (arXiv 2312.03566, 1705.09251) — im K2-Digest
  bytegebunden; hier nicht erneut gebunden.
