# K2 α0 — Instanziierung am Reyssat-Anker V1

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22
**Status:** α0 für den einzelnen Reyssat-Anker instanziiert;
theorem-level Familienvertrag sowie α und β offen
**Scope:** standardmäßige Away-Hecke-Algebra der exakt fixierten
Gewicht-2-Neuformzelle bei `N=240672`, `q=3863`
**Claim-Grenze:** keine uniforme Familienkontrolle, kein α-, β-, FAQS-,
JBOUND-, CR-2b-b- oder abc-Claim; `register_booking=false`; kein Compute,
Upload oder Release.

## 1. Algebra mit sauberer Typgrenze

Sei `M_ε` ein volles `Z`-Gitter in der Gewicht-2-Neuzelle mit festem
Atkin--Lehner-Profil `ε`. Für eine endliche Primstellenmenge `S` sei

```text
T^(S) ⊆ End_Z(M_ε)
```

die von `1` und den Hecke-Operatoren `T_l` für Primzahlen `l∉S`
erzeugte Bildalgebra. Für den Reyssat-Anker wird
`S={p:p|Nq}` gewählt. Die lokalen Vorzeichen sind damit **äußere feste
Zelllabels**; sie werden nicht durch weggelassene `U_p`-Operatoren heimlich
in ein maximales Ideal hineingelesen.

Für satztragende Aussagen bedeutet „unterstützt an `m`“ stets Gleichheit
des vollständigen residualen Charakters auf `T^(S)`. Die Isomorphie
semisimplifizierter residualer Galois-Darstellungen allein wird nicht als
Ersatz verwendet, solange kein lokaler Identifikationssatz angegeben ist.

## 2. H1 und H2 für die Standardalgebra

**H1.** `T^(S)` ist endlich und torsionsfrei über `Z`: Sie ist als
additive Untergruppe von `End_Z(M_ε)` ein Untermodul eines endlich erzeugten
freien `Z`-Moduls. Kommutativität folgt aus der Away-Hecke-Wirkung.

**H2.** Auf der rationalen Neuzelle sind die Away-Hecke-Operatoren in der
Basis normalisierter Neuformen simultan diagonal. Starke Multiplizität eins
trennt verschiedene Neuformen bereits außerhalb jeder endlichen
Primstellenmenge. Dasselbe Argument trennt die Galois-Konjugierten eines
Eigenforms; daher erzeugen die Eigenwerte außerhalb `S` sein volles
Koeffizientenfeld. Folglich

```text
T^(S)⊗Q ≅ ∏_[g] K_g
```

über die Galois-Orbits der festgelegten Zelle. Damit gelten H1 und H2 nicht
als zusätzliche numerische Vermutungen, sondern für diese ausdrücklich
definierte Standardalgebra.

## 3. H3 und H4 am Reyssat-Anker

Der eingefrorene Anker ist

```text
E_R : y² = x(x-2)(x+3^10·109),
N = 240672,
q = 3863,
ε_[2,3,23,109] = (+,-,-,+).
```

Die reproduzierbaren Projektartefakte belegen:

- exakte Zelle: Index 6, Dimension 288;
- Frey-Faktor: Dimension 1; Begleitdimension höchstens 287;
- voller residualer Leiter `N`, surjektive und damit absolut irreduzible
  Restdarstellung;
- jeder Same-Level-Begleitorbit positiver Paartiefe liegt in genau dieser
  Zelle und besitzt eine Primstelle `λ|3863`, an der seine Away-Hecke-
  Eigenwerte mit denen von `E_R` kongruent sind.

Definiere daher

```text
m_R = (3863, T_l-a_l(E_R) für l∤N·3863)
```

in `T^(S)` und die außergewöhnliche Ankermenge über **positive Paartiefe,
also Unterstützung an `m_R`**. Dann sind H3 und H4 definitions- und
artefaktgebunden erfüllt. Das ist enger als eine Behauptung für jedes
residual-galoistheoretisch formulierte Familienprädikat.

## 4. α0 am Anker

Das abstrakte Zweigzerlegungslemma liefert

```text
A_mR[1/3863]
  ≅ ∏_{([g],λ): m_(g,λ)=m_R} K_(g,λ).
```

Jeder außergewöhnliche Orbit besitzt mindestens ein solches `λ`. Die Wahl
eines `λ` pro Orbit gibt eine im Allgemeinen nichtkanonische Injektion in
die Zweigmenge. Somit

```text
L_new^exc(E_R,3863) ≤ b(E_R,3863).
```

Das schließt `α0` **nur für diesen Anker und diese Definition der
Away-Hecke-Algebra**. Die bekannte Zellendimension ist eine grobe endliche
Schranke, aber keine subpolynomielle Familienabschätzung.

## 5. Verbleibende Gates

Offen bleiben:

1. eine theorem-level Definition von `F_τ`, `Q_τ(E)`, Quantoren und
   außergewöhnlichem Familienprädikat;
2. der Beweis, dass das jeweilige Familienprädikat Unterstützung am vollen
   residualen Charakter der gewählten Algebra bedeutet;
3. die per-prime Zweigabstoßung α;
4. die zweiggewichtete Aggregation β;
5. jeder Transfer zu FAQS, JBOUND, CR-2b-b oder abc.

## 6. Belegkette

- Standard-Newformzerlegung und Away-Hecke-Diagonalisierung:
  W. Stein, *Modular Forms: A Computational Approach*, Kapitel
  „Computing with Newforms“.
  <https://wstein.org/books/modform/modform/newforms.html>
- Lokale Projektbelege:
  `MG_PNEW_AGG_HCT_JBOUND_samelevel_atkin_lehner_cell_2026-07-13.md`,
  `MG_PNEW_AGG_HCT_JBOUND_samelevel_exact_cell_residual_cutter_nogo_2026-07-13.md`,
  `abc_reyssat_frey_exact_alcell_sage_2026-07-13.json` und
  `abc_cr2bb_pnew_2loc_audit_2026-07-13.json`.
- Abstrakte lokale Produktzerlegung:
  `K2_ALPHA0_GENERIC_BRANCH_DECOMPOSITION_V1_2026-08-22.md`.

## 7. Verdikt

`ALPHA0_REYSSAT_ANCHOR_INSTANTIATED_FAMILY_CONTRACT_ALPHA_BETA_OPEN`
