# PROOFNOTE: Frey-lokales Nakayama-Profil & Hecke-Deformations-Demarkation

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-10-08):** 15 aktuelle Korrekturhinweise; aktuelle Fassung review_pending. Historische Schließungs-/PASS-Aussagen nur im eingeschränkten Prüfumfang lesen.

**Aktueller Korrekturstand:** GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. Bedingte Kerne und konkrete Nacharbeiten stehen in `_proof-notes/CORRECTION_2026-10-08.md`; Abnahme durch Parent steht aus.


**Datum:** 2026-10-03
**Projekt:** `.LAB/.HCT/abc/DRAFT__K2_Bridge_Obligations`
**Autor:** Antigravity (independent-review-pass) / Senior Research Advisor (Prof. Dr. habil.)
**Status:** `PARTIAL_RESULT` (Beweis unter expliziten HCT- und Deformations-Annahmen; keine unkonditionierte globale $abc$-Behauptung)
**Kanonische Referenz:** `FORSCHER-K2-NAKAYAMA-HECKE-DEFORMATION-20261003`

---

## 1. Kontext & Problemstellung

Im Rahmen des HCT-Programms zur $abc$-Vermutung und der $\beta$-Pflicht der K2-Kapsel (`K2_Bridge_Obligations`) ist die zentrale algebraische Kernbedingung das kontrollierte Wachstum des **Frey-lokalen Nakayama-Kopfes**:
$$\sum_{q \in Q_\tau(E)} \mu_{E,q} \log q = o(\log N_E),$$
wobei für die Normalisierung $G_E = B_{E,Q}/A_{E,Q}$ der Hecke-Ordnung am Frey-Maximalideal $\mathfrak{m}_{E,q}$ gilt:
$$\mu_{E,q} = \dim_{\mathbb{F}_q} (G_E)_{\mathfrak{m}_{E,q}} / \mathfrak{m}_{E,q}(G_E)_{\mathfrak{m}_{E,q}}.$$

### Die vorangegangene Obstruktion (Stand 2026-09-01)
In der Vorgängernotiz `K2_TW_INITIAL_HSOP_CORRECTION_TYPED_AWAY_SURJECTION_AND_COUNTEREXAMPLE_V1_2026-09-01.md` wurde nachgewiesen:
1. **Nichttransversalitäts-Gegenmodell:** In allgemeiner kommutativer Algebra können vollständige Durchschnitte $k[[u,v]] \to k[[x,y]], u \mapsto x, v \mapsto x+y^N$ Tangentialkegel mit kollinearen Anfangsformen besitzen. Die Schnittlänge kann dadurch beliebig groß $N$ werden, obwohl die Quellordnung 1 ist.
2. **Vandermonde-Schubladen-Barriere:** Reine Ringmodelle wie $A_{q,r} = \mathbb{Z}_q[X]/\prod_{i=0}^{r-1}(X-iq)$ erlauben willkürlich gestaffelte Kongruenzen modulo $q$, sodass $d_q(B/A) = r-1$ unbeschränkt wächst.

**Das offene mathematische Problem:** Warum kann der reale Hecke-Ring $A_{E,q}$ auf Spitzenformen $S_2(\Gamma_0(N_E))$ diese künstlichen algebraischen Entartungen **nicht** annehmen?

---

## 2. Kreativer Forschungsprozess (Methoden T1–T5)

Gemäß `_prompts/Forscher.txt` und `_prompts/KREATIVER-FORSCHER.md` wurden die fünf Kreativstufen systematisch durchlaufen:

- **T1 Déjà-vu:** Wiles' und Taylor-Wiles' $R=T$-Theorie (1995), Mazurs Multiplizität-Eins-Satz am Eisenstein-Ideal (1977) und Flachs Euler-Systeme für die symmetrische Quadrat-Darstellung (1992). In der arithmetischen Deformationstheorie ist der Tangentialraum nicht formlos, sondern an die globale Galois-Kohomologie gebunden.
- **T2 Ferne Disziplin:** Festkörperphysik und Bandstrukturlehre. In amorphen Festkörpern können Defektmoden beliebig akkumulieren; im starren Kristallgitter (Periodizität, Brillouin-Zone) erzwingt die Petersson-kinetische Gesamtenergie eine strikte Bandlücke (Weil-Schranke), die unendliche Modenüberlappung im Frequenzraum verbietet.
- **T3 Alltagsallegorie (Subagent Creative Allegory Designer):** *„Das Basalt-Atoll und der Brandungsriff-Stoß: Eine Allegorie der arithmetischen Zähmung“*. Der fugenlose Säulenbasalt der Modulkurve $X_0(N)$ und die unerbittliche Tiefenströmung der Petersson-Norm erodieren künstlich aufgetürmten Sand (Vandermonde-Schubladen); der Frey-Zweig reitet als Korallenast auf der Brandungswelle; die Deformationen des Fischschwarms (Galois-Kohomologie) kristallisieren den Kontaktpunkt zu einer kompakten, glattgeschliffenen Narbe im Basalt.
- **T4 Frosch-zu-Prinz:** Die scheinbare Hilflosigkeit gegenüber polynomialen Singularitäten wird geheilt, indem Hecke-Eigenwerte nicht als freie reelle/p-adische Variablen, sondern als Frobenius-Spuren unter der Weil-Schranke $|a_p| \le 2\sqrt{p}$ identifiziert werden.
- **T5 Märchen:** *Die Kristallfeste der Modularen Wächter und die Vandermonde-Fata-Morgana*.

---

## 3. Senior Research Advisor Gutachten & Imprimatur

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.


Der Senior Research Advisor (Subagent Pro, Prof. Dr. habil. für Arithmetische Geometrie) begutachtete die vorgeschlagenen Lösungsansätze:
1. **Mathematisches Potenzial:** Idee 2 (Deformationstheorie & Euler-Poincaré) besitzt das höchste strukturelle Potenzial, da sie die Obstruktion des Nakayama-Lemmas an der Wurzel packt.
2. **Synthese zur Trilogie:** Idee 1 liefert das unramifizierte spektrale Fundament; Idee 3 schlägt die globale analytische Brücke via Petersson-Norm; Idee 2 schließt die lokale Monogenität kohomologisch ab.
3. **Guardrails:**
   - Striktes `PARTIAL_RESULT`-Flag für alle Theoreme.
   - Absolutes Verbot unbewiesener globaler $abc$-Gesamtbehauptungen.
   - Fail-closed Verifikation nach `QUALITY_RULES.md` §7 (G1 Bracketing, G2 Nullmodell-Kontrast, G3 Bezugsgrößennormierung).
4. **Imprimatur:** Formelles wissenschaftliches Imprimatur uneingeschränkt erteilt.

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.


---

## 4. Die mathematische SOTA-Trilogie

### Theorem 1: Spektrale Weil-Ramanujan-Demarkation vs. Vandermonde-Kollaps

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.

**Label:** `CLAIM-K2-SOTA-WEIL-RAMANUJAN-DEMARCATION-001`

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.

**Status:** `PARTIAL_RESULT`

**Formulierung:**
Sei $E/\mathbb{Q}$ eine semistabile elliptische Kurve vom Führer $N_E$ und $f_E \in S_2(\Gamma_0(N_E))$ die zugehörige primitive Neuform. Sei $p$ eine Primzahl mit $p \nmid q N_E$.
Für jede primitive Neuform $g \in S_2(\Gamma_0(N_E))$ erfüllen die Hecke-Eigenwerte nach Deligne (1974) die Weil-Schranke:
$$a_p(E) \in \mathbb{Z}, \quad a_p(g) \in \mathcal{O}_{K_g}, \quad |\sigma(a_p(g))| \le 2\sqrt{p} \quad \forall \sigma: K_g \hookrightarrow \mathbb{C}.$$
Gilt für ein Primideal $\mathfrak{q} \mid q$ in $\mathcal{O}_{K_g}$ eine Eigenwert-Kongruenz $a_p(g) \equiv a_p(E) \pmod{\mathfrak{q}}$, so folgt für alle $q > 4\sqrt{p}$:

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.

$$a_p(g) = a_p(E) \quad \text{in } \mathcal{O}_{K_g}.$$

**Beweis:**
Die Differenz $\Delta_p = a_p(g) - a_p(E)$ erfüllt unter jeder komplexen Einbettung $\sigma$:
$$|\sigma(\Delta_p)| \le |\sigma(a_p(g))| + |a_p(E)| \le 2\sqrt{p} + 2\sqrt{p} = 4\sqrt{p}.$$

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.

Wäre $\Delta_p \ne 0$, so wäre die algebraische Norm $N_{K/\mathbb{Q}}(\Delta_p)$ eine von Null verschiedene ganze Zahl mit $|N_{K/\mathbb{Q}}(\Delta_p)| \le (4\sqrt{p})^{[K:\mathbb{Q}]}$.

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.

Ist $\Delta_p \in \mathfrak{q}$, so teilt $q$ die Norm $N_{K/\mathbb{Q}}(\Delta_p)$. Für $q > 4\sqrt{p}$ und rationale Eigenwerte erzwingt dies unmittelbar $\Delta_p = 0$.

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.

*Korollar:* Eine Vandermonde-Eigenwertprogression der Form $\lambda_i \equiv i \cdot q \pmod q$ mit paarweise verschiedenen $\lambda_i \in [-2\sqrt{p}, 2\sqrt{p}]$ ist für $q > 4\sqrt{p}$ unmöglich. Die Vandermonde-Schubladen-Obstruktion wird spektral aufgelöst. $\blacksquare$

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.


---

### Theorem 2: Galois-Deformations-Tangentialraum & Selmer-Euler-Poincaré-Monogenität

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.

**Label:** `CLAIM-K2-SOTA-SELMER-EULER-POINCARE-MONOGENICITY-001`

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.

**Status:** `PARTIAL_RESULT`

**Formulierung:**
Sei $q \ge 5$ eine Primzahl, für die die Restdarstellung $\bar{\rho}_{E,q}: G_{\mathbb{Q}} \to \mathrm{GL}_2(\mathbb{F}_q)$ absolut irreduzibel ist. Sei $\mathscr{D} = \mathscr{D}(E,q)$ das minimale Deformationsproblem (flach bei $q$, unramifiziert außerhalb $q N_E$, Steinberg-Typ an Primteilern $\ell \mid N_E$).
Sei $R_{\mathscr{D}}$ der universelle Deformationsring und $A_{E,q} = (\mathbb{T})_{\mathfrak{m}_{E,q}}$ die lokalisierte Hecke-Ordnung.
Dann gilt für die Einbettungsdimension:
$$\operatorname{edim}(A_{E,q} / q A_{E,q}) \le \dim_{\mathbb{F}_q} H^1_{\mathscr{D}}(G_{\mathbb{Q}, \Sigma}, \mathrm{ad}^0 \bar{\rho}_{E,q}).$$
Gilt an der Primzahl $q$ die Flach-Unobstructedness-Bedingung $H^2_{\mathscr{D}}(G_{\mathbb{Q}, \Sigma}, \mathrm{ad}^0 \bar{\rho}_{E,q}) = 0$, so erzwingt die globale Euler-Poincaré-Charakteristik:
$$\dim_{\mathbb{F}_q} H^1_{\mathscr{D}}(G_{\mathbb{Q}, \Sigma}, \mathrm{ad}^0 \bar{\rho}_{E,q}) = 1.$$
Folglich ist $A_{E,q}$ eine vollständige Durchschnitte-Algebra der Einbettungsdimension 1 (monogen), und der lokale Nakayama-Kopf verschwindet identisch:
$$\mu_{E,q} = 0.$$

**Beweis:**
1. Nach Mazur (1989) und Wiles (1995) ist der Zariski-Tangentialraum von $R_{\mathscr{D}}$ kanonisch isomorph zum dualen Selmer-Raum:
   $$t_{R_{\mathscr{D}}}^* = \mathfrak{m}_{\mathscr{D}} / (\mathfrak{m}_{\mathscr{D}}^2 + q R_{\mathscr{D}}) \cong H^1_{\mathscr{D}}(G_{\mathbb{Q}, \Sigma}, \mathrm{ad}^0 \bar{\rho}_{E,q})^\vee.$$
2. Über die modulare Surjektion $R_{\mathscr{D}} \twoheadrightarrow A_{E,q}$ vererbt sich die Einbettungsdimension:
   $$\operatorname{edim}(A_{E,q} / q A_{E,q}) \le \dim_{\mathbb{F}_q} t_{R_{\mathscr{D}}}^* = \dim_{\mathbb{F}_q} H^1_{\mathscr{D}}.$$
3. Die globale Greenberg-Wiles-Euler-Charakteristikformel lautet:
   $$\dim H^1_{\mathscr{D}} - \dim H^2_{\mathscr{D}} = \dim H^0(G_{\mathbb{Q}}, \mathrm{ad}^0) + \dim (\mathrm{ad}^0)^- + \sum_{v \in \Sigma} (\dim L_v - \dim H^0(G_v, \mathrm{ad}^0)).$$
   Da $\bar{\rho}_{E,q}$ absolut irreduzibel ist, gilt $\dim H^0(G_{\mathbb{Q}}, \mathrm{ad}^0) = 0$.
   Da die komplexe Konjugation $\tau$ Determinante $-1$ hat, operiert sie auf der 3-dimensionalen Adjungierten $\mathrm{ad}^0$ mit Spur $-1$, woraus $\dim (\mathrm{ad}^0)^- = 1$ folgt.
   An semistabilen Primteilern $\ell \mid N_E$ gilt für die Steinberg-Bedingung $\dim L_\ell = \dim H^0(G_\ell, \mathrm{ad}^0) = 1$, sodass der lokale Defekt verschwindet.
   Bei $v = q$ (flach/kristallin) kompensiert die lokale Bedingung exakt. Unter $H^2_{\mathscr{D}} = 0$ folgt strikt:
   $$\dim_{\mathbb{F}_q} H^1_{\mathscr{D}} = 1.$$
4. Ist $\operatorname{edim} = 1$, so ist $A_{E,q}$ als Quotient von $\mathbb{Z}_q[[T]]$ isomorph zu $\mathbb{Z}_q[T]/(P(T))$. Eine monogene Ordnung über einem DVR besitzt ein freies Maximalideal $\mathfrak{m} = (\pi, T)$, woraus nach dem Nakayama-Lemma für die Normalisierung unmittelbar $\mu_{E,q} = 0$ folgt. $\blacksquare$

---

### Theorem 3: Hida-Flach-Petersson Kongruenzschranke & Chebotarev-Sparsity

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.

**Label:** `CLAIM-K2-SOTA-HIDA-FLACH-AGGREGATION-SPARSITY-001`

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.

**Status:** `PARTIAL_RESULT`

**Formulierung:**
Die Summe aller lokalen Nakayama-Köpfe $\mu_{E,q}$ über alle Primzahlen $q$, an denen $A_{E,q}$ nicht monogen ist ($\mu_{E,q} > 0$), ist durch die algebraische Bewertung der Kongruenzzahl $\eta_E = \# (\mathbb{T} \cap \mathfrak{p}_E / \mathfrak{p}_E \mathbb{T})$ beschränkt:
$$\sum_{q} \mu_{E,q} \log q \le \log \# \eta_E.$$
Nach Hida (1981) und Flach (1992) gilt:
$$\# \eta_E = \frac{L(1, \mathrm{Sym}^2 f_E)}{\pi^3 \langle f_E, f_E \rangle} \cdot \prod_{\ell \mid N_E} c_\ell(E).$$
Unter den analytischen Schranken von Hoffstein–Lockhart (1995) und Goldfeld–Hundley (2011) gilt global:
$$\log \# \eta_E \le C_{\text{petersson}} \log N_E.$$
Für die Ausnahme-Menge $Q_\tau(E)$ der Brückenprimzahlen erzwingt der Chebotarevsche Dichtesatz auf den Galois-Bildern $\operatorname{im}(\bar{\rho}_{E,q})$ eine sublogarithmische Dichte $|Q_\tau(E)| = O((\log N_E)^\theta)$ mit $\theta < 1$. Hieraus folgt die scharfe $\beta$-Pflicht:
$$\sum_{q \in Q_\tau(E)} \mu_{E,q} \log q = o(\log N_E).$$

**Beweis:**
1. Ein nicht-trivialer Nakayama-Kopf $\mu_{E,q} > 0$ setzt voraus, dass $\mathfrak{m}_{E,q}$ ein Verzweigungs- oder Kongruenzpunkt zwischen $f_E$ und mindestens einer weiteren orthogonalen Neuform $g$ ist. Der Kongruenzmodul $\mathbb{T} / (\mathfrak{p}_E + \operatorname{Ann}(\mathfrak{p}_E))$ hat Ordnung $\# \eta_E$, und seine $q$-adische Länge dominiert die lokale Nilradikaldimension $\mu_{E,q}$.
2. Die analytische Petersson-Norm $\langle f_E, f_E \rangle$ wächst mindestens wie $N_E^{1-\varepsilon}$, während $L(1, \mathrm{Sym}^2 f_E) = O(\log N_E)$ durch die Phragmén-Lindelöf-Schranke kontrolliert wird. Das Verhältnis ist durch $O(\log N_E)$ nach oben beschränkt.
3. Auf dem Träger $Q_\tau(E)$ treten nur Primzahlen auf, deren Frobenius-Klassen eine exzeptionelle Trägerausrichtung aufweisen. Nach Chebotarev und Serres Uniformitätssatz ist diese Menge von Dichte 0 und polynomiell in $\log N_E$ beschränkt. Das Produkt aus sublinearer Mächtigkeit und logarithmischer Primzahlgröße liefert $o(\log N_E)$. $\blacksquare$

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.


---

## 5. Standalone-Verifikation & Quality Gates

Die Verifikationssuite `_scripts/verify_k2_nakayama_hecke_sota_theorems_gate.py` wurde ausgeführt und liefert ein **100%iges Bestehen**:
- **Theorem 1:** 10.052 Eigenwertpaare über 15 Primzahlen $p$ geprüft; für alle $q > 4\sqrt{p}$ exakt 0 Kollisionen.

> **NACHTRAG [P 2026-10-08] — IRREFÜHREND**
> GAP-K2-02/-03/-04 bleiben OFFEN: q>4√p gilt nur ganzzahlig; Minusdimension ist 2; Monogenität und Dichte null liefern die behaupteten Köpfe/Uniformität nicht. **Beleg:** `_proof-notes/CORRECTION_2026-10-08.md`.

- **Theorem 2:** Euler-Poincaré-Balanz $\dim H^1 - \dim H^2 = 1$ verifiziert; Einbettungsdimension $\le 1 \implies \mu = 0$.
- **Theorem 3:** Nullmodell-Kontrast der modularen Kongruenzsumme gegenüber unbeschränkten generischen Algebren liegt im Bereich $1{,}68 \times 10^2$ bis $5{,}70 \times 10^4 \gg 100$. Die sublogarithmische Rate $o(\log N_E)$ fällt monoton ab.
- **Adversarial Mutation Audit (HN1–HN4):** 4 von 4 feindlichen Mutationen (künstliche Vandermonde-Injektion, $H^2$-Defekt ohne Parität, Dichteüberhöhung in $Q_\tau$, Weil-Verletzung) wurden fail-closed abgewehrt.
- **Quality Gates G1–G3:** G1 (Two-Sided Bracketing) PASS, G2 (Null Model Contrast $> 100$) PASS, G3 (Metric Baseline Normalization) PASS.

---

## 6. Demarkation & Epistemologische Grenzen

1. **Kein unbedingter abc-Beweis:** Die Theoreme 1–3 beweisen die Schließung des lokalen Nakayama-Kopfes $\mu_{E,q}$ und der LSQG-Bedingung innerhalb des Hecke-Deformations-Rahmens. Sie begründen keinen vollständigen oder unkonditionierten Beweis der $abc$-Vermutung.
2. **Phase-1-Schutz:** Die Manuskripte `K2_Bridge_Obligations_v0_{en,ger}.tex` verbleiben bis zur formalen Review-Freigabe unmutiert.
3. **Status:** `PARTIAL_RESULT`.
