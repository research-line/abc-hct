# K2 Same-Level-Rigidity: CI-Kongruenzgegenmodelle und globaler Routensprung

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS [P11, 2026-09-06]:** 1 neuer Nachtrag (K-507), Stufe PRÄZISIERT; frühere Hinweise bleiben historisch erhalten.

Datum: 2026-09-01
Status: `COUNTEREXAMPLE_TARGET` für die abstrakte CI-/Gorenstein-Rettung; `BLOCKED_INPUT` für das echte Same-Level-Primärgate
Marker: `FORSCHER-ABC-SAMELEVEL-CI-NOGO-RH-JUMP-20260901T1052CEST`

## 1. Entscheidung

Die einmalige, vor ihrem ersten Schritt als begonnen und verbraucht gebuchte Lockerungsrunde ist abgeschlossen. Sie liefert zwei getrennte Aussagen:

1. Für die tatsächliche modulare Route wurde kein target-kompatibler Primärsatz gefunden. Das bleibt `BLOCKED_INPUT`, nicht Widerlegung und nicht Nicht-Existenzbeweis.
2. Die neu getestete abstrakte Rettung „endlich-flach + lokal + CI/Gorenstein + glatte rationale Augmentation erzwingt Zweigzahlkontrolle durch die skalare Kongruenzlänge“ ist exakt falsch. Das Ereignis ist `COUNTEREXAMPLE_TARGET`.

Damit wechselt der globale Rang 1 zur bereits evidenzproduzierenden RH-Route `H-MG-R-BAND`; ihr nächstes zulässiges Gate ist der Quellen-/Tail-Domain-Readback für ADJ-4.

## 2. Enger Primärquellen-Gate

Gesucht wurde ein Satz, der im tatsächlichen Gewicht-2-Same-Level-/New-/Atkin–Lehner-/Frey-Resttyp die Anzahl oder die Summe der Koeffizientenkörpergrade aller charakteristisch-nulligen Ausnahmezweige q-uniform durch `d_cell^{o(1)}` nach oben beschränkt.

Der begrenzte Sweep prüfte insbesondere:

- Level-Raising über wechselnde Levels: Ray, arXiv:2505.03070.
- Kongruenzen in Richtung niedrigerer Levels: Freitas–Gawron, arXiv:2603.29468.
- Wiles-Defekte, Patching und lokale Deformationskomponenten: Böckle–Khare–Manning, arXiv:1910.08507v3; Iyengar–Khare–Manning, arXiv:2206.08212 und 2208.13097; Manning, arXiv:1902.06878; Moakher, arXiv:2408.15410.
- Reduzible Residualfälle und Kongruenzideal-/Adjoint-L-Schnittstellen: Nikoloski, arXiv:2506.12644; Fong, arXiv:2409.14933v4.
- Iyengar–Khare–Manning, arXiv:2510.05418v2: In Kodimension null ist das Kongruenzideal die Augmentationsabbildung des Annihilators. Theorem 3.5 und Corollary 3.6 faktorisieren Kongruenzideale über Komponentenvereinigungen, liefern aber keine strikt positive Längeneinheit je generischer Komponente und keine Zweigzahlobergrenze.

Ergebnis: begrenzter No-Hit. Die Literaturziele sind Levelwechsel, Defekt-/Fittingidentitäten oder lokale Komponentenstruktur; keiner der geprüften Sätze schließt die benötigte Same-Level-Familienobergrenze.

## 3. Drei exakte Modellfamilien

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-507**
> „Glatte rationale Augmentation“ meint hier die generische
> Lokalisierung am Augmentationsprimideal: A_(ker λ)=K.
> Die geschlossene integrale Spezialfaser der Modelle ist nicht glatt.
> H_n widerlegt die skalare Zweigzahldominanz unter CI/Gorenstein
> und dieser generischen Regularität, nicht unter beliebigen stärkeren
> integralen Glattheitshypothesen. G_d bleibt ein abstraktes Gradmodell,
> kein tatsächliches Frey/HCT-Gegenbeispiel; die Rohvertiefung P11-I1
> zur Ramifikationssichtbarkeit wird getrennt im Ideenspeicher gehalten.
> **Beleg:** [P11-Detailreview](../../../../.RH/ROUTENINVENTUR_P11_DETAILREVIEW_2026-09-06.md).

Sei `O` ein DVR mit Uniformisierer `pi`, Quotientenkörper `K` und Restklassenkörper `k`.

### 3.1 Split-monogene Hypersurfaces

Für `p>r` sei

`F_r(x)=x prod_{i=1}^r (x-i*pi)` und `A_r=O[x]/(F_r)`.

Dann ist `A_r` endlich frei vom Rang `r+1`, die Spezialfaser ist `k[x]/(x^(r+1))` und somit lokal, und `A_r` ist eine Hypersurface, also CI und Gorenstein. Die generische Faser ist `K^(r+1)`. Für die Augmentation `x->0` gilt

`eta=(F_r'(0))=((−1)^r r! pi^r)` und daher `length(O/eta)=r`.

Diese Familie zeigt: CI/Gorenstein und lokale Spezialfaser beschränken die generische Faktorzahl nicht uniform. Sie widerlegt aber nicht die spezielle lineare Ungleichung „Ausnahmezweige <= eta-Länge“, denn hier gilt Gleichheit.

### 3.2 Ein Ausnahmefaktor beliebigen Grades

Für

`G_d(x)=x(x^d-pi)` und `B_d=O[x]/(G_d)`

ist die Spezialfaser `k[x]/(x^(d+1))`, und `B_d` ist wieder lokal, endlich frei, CI und Gorenstein. Da `x^d-pi` Eisenstein ist,

`B_d tensor K = K × K(pi^(1/d))`.

Dagegen ist `G_d'(0)=-pi`, also `length(O/eta)=1` für alle `d`. Damit kann die skalare Kongruenzlänge den gesamten Ausnahmeorbit- oder Koeffizientenkörpergrad nicht kontrollieren.

### 3.3 Entscheidender boolescher vollständiger Durchschnitt

Setze für `n>=2`

`H_n=O[x_1,...,x_n]/(x_i(x_i-pi) : 1<=i<=n)`

mit Augmentation `lambda(x_i)=0`.

- Die quadratfreien Monome bilden eine `O`-Basis; daher ist `H_n` endlich frei vom Rang `2^n`.
- Die Spezialfaser ist `k[x_1,...,x_n]/(x_1^2,...,x_n^2)` und besitzt genau ein maximales Ideal.
- Die `n` Gleichungen bilden einen relativen vollständigen Durchschnitt; `H_n` ist Gorenstein.
- Nach Invertieren von `pi` zerfällt jeder Faktor in die Punkte `0` und `pi`, somit `H_n tensor K = K^(2^n)`.
- Für `I=ker(lambda)=(x_1,...,x_n)` gilt

  `Ann_H_n(I)=O · prod_i(x_i-pi)`.

  Folglich ist `eta_lambda=(pi^n)` und `length_O(O/eta_lambda)=n`.

Es gibt aber `2^n-1` Ausnahmezweige. Schon `n=2` ergibt `3>2`; asymptotisch wächst die Zweigzahl exponentiell bei nur additiver Kongruenzlänge. Damit scheitert insbesondere das Kandidatenlemma

`length_O(O/eta_lambda) >= (# generische Komponenten - 1)`.

Mehr noch: Keine feste polynomialartige Obergrenze der Zweigzahl allein in dieser skalaren Länge kann unter den abstrakten CI-/Gorenstein-Hypothesen gelten.

## 4. Maschinenprüfbares Paket

Kanonische Artefakte:

- `_compute-contracts/K2_HCT_CI_CONGRUENCE_COUNTERMODELS_CONTRACT_V1_2026-09-01.json`
  SHA-256 `de045e4adaea906862534f1335583ee3e8fcf03c62a4627c1f52223a00905036`
- `_scripts/certify_k2_hct_ci_congruence_countermodels_v1.py`
  SHA-256 `3f0334e081f639bad3b2fefa9d9bd5673eb50ab02f6e2626fcb9df760dc4156e`
- `_scripts/verify_k2_hct_ci_congruence_countermodels_v1.py`
  SHA-256 `28cb5cac2fc9142a17d3d666873b4cfbf7c422751fd8b3d83c2f750038eaa3f7`
- `_results/k2_hct_ci_congruence_countermodels_v1_2026-09-01.json`
  SHA-256 `dbed51ddcdba27cb147c3578ae3edcd89c984a2e2e74cb1e5c4afef48fe6956d`

Der kanonische Producer meldete `PASS`. Der getrennte Strukturverifier meldete `PASS`, keine Strukturfehler und verwarf 10/10 Negativmutationen: Split-Zweigzahl, Split-eta, Split-Lokalität, Eisensteinstatus, Grad, Grad-eta, boolesche Zweigzahl, CI-Status, boolesches eta und Scope-Grenze.

Das Paket testet abstrakte endlich-flache lokale DVR-Ordnungen. Es realisiert keine Hecke-Algebra und belegt keine Aussage über tatsächliche Frey-Zweige.

## 5. Ereignis, Reranking und Sprung

Das Primärgate und die CI-Rettung werden getrennt klassifiziert:

- `HCT-SAME-LEVEL-RIGIDITY-PRIMARY-1`: `BLOCKED_INPUT`; einmalige Lockerung verbraucht. Wiederöffnung nur bei genuinely neuer, zielkompatibler Primärevidenz.
- `HCT-MINIMAL-CI-BRANCH-INTERSECTION-1`: `COUNTEREXAMPLE_TARGET`; universelle Aussage beendet.
- Skalare eta-Kontrolle des gesamten Ausnahmegrades: `COUNTEREXAMPLE_TARGET` durch `G_d`.

Vollständige neue Rangfolge:

1. **Globaler Rang 1 — RH / H-MG-R-BAND.** ADJ-3 ist nur lokal bis `h=275/128` geschlossen. Nächstes Gate: zuerst beweisen, dass die analytische Tail-Domäne exakt `[1/8,17/128] × [275/128,276/128] × [0,1/64]` trägt; erst danach ADJ-4 rechnen.
2. **abc lokaler Rang 1 — HCT-MULTI-CONGRUENCE-FITTING-1.** Logisch nicht widerlegt, aber ohne typisierte Hecke-Realisierung und ohne familienuniforme Normschranke.
3. **abc — GRH-ORBIT-DEGREE-1.** Konditional und weiterhin vom offenen HCT-Orbitgradinput abhängig.
4. **abc — tatsächliche Same-Level-Rigidity.** Blockiert; keine zweite unveränderte Lockerung.
5. **Abstrakte skalare/CI-Abkürzungen.** Terminal oder exakt widerlegt.

Der vorgeschriebene Sprung wird daher vollzogen: Die nächste Forschungsaktion gehört RH ADJ-4 und beginnt ausschließlich mit dem Domain-Readback.

## 6. Aussagegrenzen

Nicht bewiesen oder beansprucht sind:

- ein tatsächliches modulares Same-Level-Gegenbeispiel;
- eine Hecke-spezifische Zweig- oder Orbitgradobergrenze;
- RH, V11, ein größeres Cover, LSQG, `beta`, `alpha`, K2 oder abc;
- Paper-, TeX-, PDF-, Queue-, State-, Cache-, Prozess-, Git-, Push-, Upload-, Publikations- oder Releaseerfolg.

`GLOBAL_GOAL` bleibt aktiv.
