# K2 — Ergebnis der einmaligen GRH-Orbitgrad-Lockerung und Sprung zu RH

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

MARKER: FORSCHER-ABC-GRH-ORBIT-DEGREE-RELAX-RESULT-20260902T1647CEST
SCOPE: abc / GRH-ORBIT-DEGREE-1; tatsächlicher HCT-Ausnahmeorbitgrad; vollständiges abc/RH-Reranking
GLOBAL_GOAL: active
EVENT: BLOCKED_INPUT
EVIDENCE: Die konditionale Idealnormkette ist korrekt, aber weder der lokale Korpus noch der begrenzte Primärquellensweep bindet eine reale unbeschränkte Frey/HCT-Familie mit r_Q log(3+log N_E)=o(log N_E). Maeda-artige Orbitanzahl-Aussagen kontrollieren nicht die benötigte gewichtete Orbitmasse. Der exakte Großorbit-Fall zeigt die fehlende Quantität.

## 1. Exaktes Objekt und konditionale Kette

Für festes `E` setzt der kanonische HCT-Bestand

\[
 Q=Q_\tau(E),\qquad
 \mathcal O_Q=\bigcup_{q\in Q}\mathcal O_{\mathrm{br}}(E,q),
 \qquad d_o=[K_o:\mathbf Q],\qquad
 r_Q=\sum_{o\in\mathcal O_Q}d_o.
\]

Die Vereinigung dedupliziert einen Orbit über verschiedene `q`; mehrere
Primideale `lambda` über demselben `q` vervielfachen `r_Q` nicht. Im lokalen
Modell gilt `O_br=O_exc`. Insbesondere ist `r_Q` weder Orbitanzahl noch lokaler
Restgrad, Zweiganzahl, Zellendimension, Supportgröße, Differenzidealnorm oder
`Mass_E`.

Die später bewiesene Idealnormverbesserung liefert unter den einschlägigen
Rankin–Selberg-GRHs exakt

\[
 r_Q\log(3+\log N_E)=o(\log N_E)
 \Longrightarrow \operatorname{Mass}_E=o(\log N_E)
 \Longrightarrow \beta.
\]

Die ältere zusätzliche Komponentenrang-Verluststelle wird dabei nicht mehr
benötigt. Der anschließende Übergang `beta => alpha` braucht weiterhin die
separate, im Bestand geführte Zell-/Leiteruniformität. Weder GRH noch das
Orbitgradwachstum werden hier bewiesen.

Definiere

\[
 T(N)=\frac{\log N}{\log(3+\log N)}.
\]

Das offene Gate ist äquivalent zu `r_Q=o(T(N_E))`.

## 2. Korpusbefund und reale Familienlücke

Der Familienvertrag definiert eine Klasse `F_tau`, bindet aber keine konkrete
feste zulässige `tau`, keine Folge `E_n`, keinen Nachweis `N_{E_n}->infinity`,
keine tatsächlichen Ausnahmeorbitdaten und keine Wertefolge `r_Q(E_n)`.
Deshalb ist eine "reale unbeschränkte HCT-Familie" weiterhin ein Zielgate und
kein vorhandener Input.

Das reale Paket `q3863` ist nur ein endlicher Datenanker: `N=240672` und
Zellendimension `288`, aber ohne Orbitzerlegung und ohne tatsächliches `r_Q`.
Hier ist

\[
 T(240672)\approx4.5326,
\]

während die triviale Zellkappe `r_Q<=287` nur das etwa `63.319`-Fache dieser
Schwelle liefert. Ein einzelner Endpunkt kann das asymptotische Gate ohnehin
nicht beweisen.

## 3. Begrenzter Primärquellenabgleich

| Primärquelle | Passender Teil | Warum kein Ziel-PASS |
|---|---|---|
| Martin, *An on-average Maeda-type conjecture in the level aspect*, https://arxiv.org/abs/1912.06911 | festes Gewicht, wachsende quadratfreie Stufe; Orbitanzahl nach Atkin–Lehner-Zellen | zählt Orbits, nicht die Summe ihrer Grade in der ausgewählten Residualfaser; wenige Orbits können sehr groß sein |
| Dieulefait–Pacetti–Tsaknias, https://arxiv.org/abs/1805.10361 | Maeda-artige Orbitfragen | festes Level und wachsendes Gewicht; außerdem Unterrichtung/Orbitanzahl statt Zielobergrenze |
| Dieulefait–Jiménez Urroz–Ribet, https://arxiv.org/abs/1111.5592 | Gewicht 2, große Koeffizientenkörper über Kongruenzen | liefert große Grade in veränderten bzw. level-gelowerten Konstruktionen, aber keine gleiche HCT-Stufe, keine Zielresidualfaser und keine Rate; eher Warnsignal |
| Binder, https://arxiv.org/abs/1502.00976 | wachsendes Level bei festem Gewicht/Charakter | Formen beschränkten Grades haben Dichte null; falsche Richtung und keine ausgewählte Residualfaser |
| Lipnowski–Schaeffer, https://arxiv.org/abs/1610.09690 | große einfache rationale Hecke-Module | untere Schranken für große Komponenten, nicht zielselektierte Obergradenmasse |
| Cowan–Martin, https://arxiv.org/abs/2301.10357 | Heuristik fester Grade in Gewicht 2 | keine uniforme Obergrenze der auftretenden Gradsumme und keine HCT-Faserbindung |
| Camporino–Pacetti, https://arxiv.org/abs/1312.4925 | modulare Formen mit tiefen Kongruenzen | typischerweise geändertes Level/lokaler Typ; keine Same-Level-`r_Q`-Schranke |
| Hsu, https://arxiv.org/abs/1706.05589 | Eisenstein-Kongruenztiefen | Unterrichtung und andere Residualfaser |
| Freitas–Gawron, https://arxiv.org/abs/2603.29468 | aktueller Kongruenz-/Koeffizientenkörperbefund | Vergleich mit Niveau, das `N/p^2` teilt, und untere Gradrichtung; nicht das Zielgate |
| aktueller Maeda-Typ mit quadratischem Nebentypus, https://arxiv.org/abs/2605.26771 | Galoisorbitstruktur | festes Level/wachsendes Gewicht und untere Orbitanzahl; falsches Regime und Objekt |

Der No-Hit ist begrenzt und kein Nichtexistenzbeweis. Er erlaubt nur nicht,
einen Satz über Orbitanzahlen oder lokale Restgrade als Satz über `r_Q`
umzudeuten.

## 4. Acht Techniken aus idea-mining

1. **Wiedererkennung.** Das Problem ist "wenige Gruppen gegen Gesamtmasse":
   Ein kleiner Faser-Orbitcount kontrolliert die gewichtete Listengröße nicht.
2. **Fern-Disziplin.** In der Listendekodierung ist der residuale Spurvektor
   nur ein Tag. Benötigt wird eine gewichtete Listenmassenschranke; eine
   dyadische Gradzerlegung hilft erst mit einem echten Tail-Satz.
3. **Allegorie.** Ein Ringtyp markiert qualifizierte Vogelschwärme. Die Zahl
   der Schwärme sagt nichts über die Gesamtzahl der Vögel; ein einziger großer
   Schwarm kann die Schranke sprengen. Das ist Heuristik, kein Beweis.
4. **Störgefühl / Frosch→Prinz.** `r_Q` klingt wie eine Orbitanzahl, ist aber
   Gradmasse. Generalisierte Maeda-Heuristik "wenige, große Orbits" wirkt für
   das Ziel nicht automatisch günstig, sondern kann genau entgegengesetzt
   wirken.
5. **Märchen-Reframing.** Neben dem rationalen Frey-Prinzen steht ein einziges
   riesiges Königreich. "Nur ein fremdes Königreich" ist wertlos, sobald es
   dasselbe `q`-Siegel trägt. Die fehlende Magie wäre ein
   Kongruenzvermeidungs- oder Vollfasergradsatz.
6. **Recherche.** Die obige Quellenmatrix liefert Orbitcounts, untere
   Gradschranken, Dichte- oder Levelwechselresultate, aber keine passende
   gewichtete Same-Level-Faserobergrenze.
7. **Geschwisterprojekte.** Der Fitting-/Normalisierungsast verwendet bereits
   den korrekten gewichteten Massenträger. Versucht man jedem Orbit einen
   Kongruenzzeugen zuzuweisen und Kapazität pro `q` zu beschränken, kehrt man
   zum dort fehlenden Kongruenzideal-/Fittinginput zurück.
8. **Bestandsquerlauf.** Exakte Definition, Idealnorm-GRH-Kette, q3863-Anker,
   Gradstress und lokales Restgrad-Gegenmodell sind vorhanden. Es fehlt
   weiterhin genau eine reale unbeschränkte Familie mit tatsächlicher
   Orbitzerlegung oder ein Hecke-spezifischer gewichteter Fasersatz.

## 5. think / structured-thinking — Kandidatenfilter

Seien für nichtleeres `O_Q`

\[
 m_E=|\mathcal O_Q|,\qquad h_E=\max_{o\in\mathcal O_Q}d_o.
\]

Dann gilt exakt

\[
 h_E\le r_Q\le m_Eh_E.
\]

Folglich ist `h_E=o(T(N_E))` notwendig; `m_Eh_E=o(T(N_E))` ist eine
hinreichende Hülle. Die letztere Bedingung ist nicht notwendig und wird hier
nicht fälschlich als Äquivalenz ausgegeben. Ein beschränktes `m_E` allein ist
ohne Gradsatz nutzlos.

| Kandidat | Kleinster Test | Urteil |
|---|---|---|
| `HCT-RESIDUAL-LIST-MASS` | direkt `sum d_o` in der Same-Level-Faser beschränken | exaktes Zielobjekt, aber derzeit nur Umbenennung des fehlenden Satzes |
| verallgemeinerte Frey–Mazur-Eindeutigkeit | rationale elliptische Partner ausschließen | kontrolliert keinen höhergradigen GL2-Typ-Orbit; unvollständig |
| Maeda-Komplement plus Kongruenzvermeidung | großen Komplementorbit vom residualen Frey-Siegel trennen | zielgenau und stark, aber kein anwendbarer Satz gefunden |
| dyadischer Gradtail | `A_E(T)` für qualifizierte Orbits gewichten | gute Schnittstelle, jedoch ohne Tailinput keine Schranke |
| Multi-`q`-Zeugen-Kapazität | jedem Orbit einen kleinsten Zeugen zuordnen | kollabiert auf den bereits blockierten Fitting-/Kongruenzidealträger |
| globale durch lokale Restgrade ersetzen | Grad-1-Primstelle als Proxy | durch das exakte Modell `X^d+2X+10` mit Grad-1-Primstelle über 5 bei beliebigem globalem Grad `d` als formaler Transfer widerlegt; kein HCT-Gegenbeispiel |
| Dichte-/Durchschnitts-Maeda | statistische Orbitanzahl verwenden | falscher Quantor und keine ausgewählte Gradsumme |
| q3863 weiter ausrechnen | festen Anker zerlegen | diagnostisch; keine Familie und kein asymptotischer Träger |

## 6. Ausgewählter Kleinsttest: Großorbit-Dichotomie

Nehme als exakt diskriminierendes Modell an, die relevante Zelle bestehe aus
dem rationalen Frey-Orbit vom Grad `1` und genau einem nicht-rationalen Orbit
`o_E` vom Grad `d_E-1`.

- Trägt `o_E` keines der zulässigen Residualsiegele, so ist `O_Q` leer und
  `r_Q=0`.
- Trägt `o_E` auch nur für ein zulässiges `q` das Siegel, so ist
  `r_Q=d_E-1`.

Unter der im lokalen Brumer-Ast gebundenen Zelluntergrenze

\[
 d_E>\frac14N_E^{1-\varepsilon}
\]

für festes `0<epsilon<1` folgt im zweiten Fall

\[
 \frac{r_Q\log(3+\log N_E)}{\log N_E}\longrightarrow\infty.
\]

Damit widerlegt der Test nicht den tatsächlichen HCT-Orbitgradinput: Es wurde
nicht gezeigt, dass solche großen qualifizierten Orbits in einer realen
unbeschränkten HCT-Familie vorkommen. Er widerlegt aber exakt die Methode,
aus "wenigen Orbits" ohne Kongruenzvermeidung oder Gradkontrolle die benötigte
Obergrenze abzuleiten.

Der unveränderte read-only-Stresstest
`_scripts/verify_k2_grh_orbit_degree_stress_v1.py` meldete
`PASS_ALGEBRAIC_STRESS_TEST_ONLY`; sein SHA-256 blieb
`23e911a06ae818fc5818669001ae958969f77f5461ece72cce63dc250a8643d5`.
Er bestätigt die Schwellenäquivalenz, die q3863-Lücke, die
`(log N)^alpha`-Trennung und die formale lokale/global-Gradbarriere. Das ist
Algebra-/Methodenevidenz, kein modularer Familienbeweis.

## 7. Routenverdikt und vollständiges Reranking

`GRH-ORBIT-DEGREE-1` bleibt als konditionale Implikation mathematisch intakt,
aber sein tatsächlicher HCT-Orbitgradinput ist `BLOCKED_INPUT`. Die genau eine
vorgebuchte Lockerung ist ohne PASS abgeschlossen und wird nicht wiederholt.
Der Maeda-/Orbitcount-Kurzschluss ist als Beweismethode `TERMINAL_METHOD`.

1. **RH / DIAGONAL-A_s/K3 / THREE-MODE-PLUS-ANALYTIC-REST-1 — neuer
   operativer Rang 1.** Dies ist die unterscheidbare, noch nicht verbrauchte
   proof-capable Route: vorhandene endliche Source plus analytischer Rest,
   zunächst nur auf einem kleinsten positiven-`h`-Sentinel. Sie erfordert neue
   uniforme Source-Jet- und Tail-Lemmata, aber weder einen unveränderten
   Producerretry noch einen bereits widerlegten Orbitcount-Transfer.
2. **RH / direkter K2/V11-Zweitableauweg — theoremennächster Ast, operativ
   `BLOCKED_INPUT`.** Seine einmalige Lockerung ist verbraucht; Wiederöffnung
   nur mit ausdrücklicher enger Einzellauffreigabe, mindestens 4 GiB freiem RAM
   und vollständigen Produktionsprimitiven.
3. **abc / HCT-MULTI-CONGRUENCE-FITTING-1 — korrekter gewichteter Träger,
   `BLOCKED_INPUT`.** Die Familiennorm-Lockerung ist verbraucht; kein Retry
   ohne neue reale Familien-/Normevidenz.
4. **abc / GRH-ORBIT-DEGREE-1 — konditional und jetzt `BLOCKED_INPUT`.** Die
   aktuelle Lockerung ist verbraucht; Maeda-Orbitcount ist kein Ersatz.
5. **RH / H-MG-ADJ18 — `BLOCKED_INPUT`;** eigene Lockerung verbraucht.
6. **RH / L-COVER — abhängig von einer formalen lokalen K2-Brücke; abc /
   Same-Level — `BLOCKED_INPUT`.**
7. **Lokaler Restgrad, skalare Kongruenzzahl, CI/Gorenstein und
   Multi-Basen-Abkürzungen — `COUNTEREXAMPLE_TARGET` oder `TERMINAL_METHOD`.**

RANK_1: RH / DIAGONAL-A_s/K3 / THREE-MODE-PLUS-ANALYTIC-REST-1
NEXT_GATE: genau ein kleinstes geschlossenes positives-h-Sentinel vorregistrieren, die Source als exakt ausgewerteten Drei-Moden-Anteil plus analytischen Rest zerlegen und vor jeder Flächenverfeinerung prüfen, ob gerichtete uniforme Source-Jet- und Tailhüllen eine strikt positive K3-Untergrenze tragen
JUMP_IF: ein signiertes negatives K3-Punktintervall widerlegt nur dieses Sentinel; eine bloß nullschneidende Resthülle erlaubt genau eine vorgebuchte Lockerung und danach Vollrerank; vollständige neue V11-Startgates öffnen den direkten Zweitableauweg wieder; neue reale HCT-Familien-/Faserevidenz kann abc neu öffnen
CLAIM_BOUNDARY: bewiesen ist nur die konditionale Idealnorm-GRH-Implikation bei angenommenem Orbitgradwachstum sowie die abstrakte Großorbit-Methodenbarriere; kein reales HCT-r_Q-Familienlemma, keine GRH, kein LSQG, beta, alpha, V11, K2, L-COVER, abc, globaler RH-Schluss oder RH
GUARD_READBACK: drei eigene enge Locks sind während dieser Dokumentation aktiv und gelesen; fremde Locks bleiben außerhalb des Scopes unangetastet; eigene Locks werden erst nach Ergebnis-, Marker-, Encoding-, Konflikt- und Routenkartenreadback recoverbar entfernt
DOCUMENTATION: diese Proof-Note; BEWEISNOTIZ.md; TODO.md; IDEENSPEICHER.md; IDEENSPEICHER_FILTERED.md; abc/ROUTENKARTE_2.md; RH/ROUTENKARTE.md; Root CHECKS-REG.md und CHECKS-LOG.txt

## 8. Nicht ausgeführt / nicht beansprucht

- Kein V11-, FLINT-, Queue-, State-, Prozess-, Cache-, Git-, Push-, Upload-,
  Paper-, Publikations- oder Release-Lauf.
- Keine zweite Fitting-, Same-Level-, V11-, ADJ18- oder Orbitgrad-Lockerung.
- Kein Schluss von Orbitanzahl auf Orbitgradmasse und kein Schluss aus dem
  begrenzten Quellen-No-Hit auf Nichtexistenz eines passenden Satzes.
- Kein abc- oder RH-Beweis.
