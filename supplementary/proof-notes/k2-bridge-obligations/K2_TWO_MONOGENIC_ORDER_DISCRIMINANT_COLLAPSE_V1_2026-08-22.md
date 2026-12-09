# K2: Zwei monogene Hecke-Ordern kollabieren die Zweigmasse

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 06:35 CEST
**Status:** VERSTÄRKTE MEMBERWEISE REDUKTION BEWIESEN / UNIFORMES DISKRIMINANTENWACHSTUM OFFEN
**Claim-Grenze:** Kein Beweis von `β`, `α`, FAQS, JBOUND, CR-2b-b oder `abc`; kein Registerbooking, Upload oder Release.

## 1. Quellen und Vorarbeit

- P.-J. Wong, *Refinements of strong multiplicity one for GL(2)*,
  arXiv:2203.10436. Insbesondere ist die Menge der Primstellen, an denen zwei
  verschiedene kuspidale `GL(2)`-Darstellungen verschiedene Hecke-Eigenwerte
  besitzen, nicht nur unendlich, sondern von positiver unterer
  Dirichlet-Dichte: <https://arxiv.org/abs/2203.10436>.
- Stacks Project, Tag `09HZ`, Primitivelementargument durch Vermeidung endlich
  vieler echter linearer Unterräume:
  <https://stacks.math.columbia.edu/tag/09HZ>.
- Stacks Project, Tag `0BVH`, Spurpaarung und Diskriminante:
  <https://stacks.math.columbia.edu/tag/0BVH>.
- Direkte Vorarbeit:
  `_proof-notes/K2_TRACE_DISCRIMINANT_BRANCH_MASS_REDUCTION_V1_2026-08-22.md`,
  SHA-256 `80075448af4fa43d42d7d00bdb92b0c59e82a8280a3da645f6ec9b3b797e94fb`.

## 2. Zwei disjunkte trennende Primträger

Fixiere `E∈F_τ`, die ausgewählte Neuzelle, ein gemeinsames volles
Hecke-Gitter und die volle generische Hecke-Algebra

```text
K_E = T_{E,Q} ≅ Q × ∏_[g] K_g.
```

Der ausgezeichnete rationale Faktor gehört zur Frey-Neuform `f_E`. Die
`Qbar`-Einbettungen von `K_E` entsprechen den normierten Eigenformen samt
ihren Galois-Konjugierten.

Für je zwei verschiedene Einbettungen `σ≠τ` gibt es unendlich viele gute
Primzahlen `ℓ∤N_E` mit

```text
σ(T_ℓ) ≠ τ(T_ℓ).
```

Andernfalls stimmten die zugehörigen normierten Eigenformen an fast allen
Primzahlen überein und wären nach starker Multiplizität eins gleich. Da es
nur endlich viele Einbettungspaare gibt, kann man nacheinander zwei
endliche, disjunkte Mengen guter Primzahlen `S_{E,1}` und `S_{E,2}` wählen,
von denen jede sämtliche Einbettungspaare trennt.

Für festes `i∈{1,2}` vermeidet ein ganzzahliger Koeffizientenvektor
`(c_{i,ℓ})_{ℓ∈S_{E,i}}` die endlich vielen echten Trennungshyperebenen. Daher
trennt

```text
Θ_{E,i} = Σ_{ℓ∈S_{E,i}} c_{i,ℓ} T_ℓ
```

alle Einbettungen. Folglich ist `Θ_{E,i}` ein Primitivelement der endlichen
étalen Algebra und

```text
R_{E,i}=Z[Θ_{E,i}],
R_{E,i}⊗Q=K_E.
```

Die Order ist torsionsfrei vom vollen Rang. Bezeichne ihre von null
verschiedene Diskriminante mit `Δ_{E,i}`.

## 3. Der Supportinteger steckt in der monogenen Diskriminante

Sei `θ_0` die Frey-Einbettung und

```text
t_{E,i}=θ_0(Θ_{E,i})∈Z.
```

Das charakteristische, zugleich minimale Polynom von `Θ_{E,i}` ist ein
monisches separables Polynom vom Grad `rank_Z R_{E,i}`:

```text
P_{E,i}(X)=∏_σ (X-σ(Θ_{E,i}))
          =(X-t_{E,i})H_{E,i}(X),       H_{E,i}∈Z[X].
```

Setze

```text
D_{E,i}=|H_{E,i}(t_{E,i})|
       = ∏_{σ≠θ_0}|t_{E,i}-σ(Θ_{E,i})| ∈ Z_{>0}.
```

Aus der Diskriminanten-/Resultantenidentität folgt

```text
|Δ_{E,i}| = |disc H_{E,i}| D_{E,i}²,
```

also insbesondere

```text
D_{E,i}² | |Δ_{E,i}|,
log D_{E,i} ≤ (1/2)log|Δ_{E,i}|.
```

Sei nun `q∈Q_τ(E)` und `q∉S_{E,i}`. Für einen außergewöhnlichen Orbit
`[g]` und eine Primstelle `λ|q` gelten die residualen Spurkongruenzen an
allen `ℓ∈S_{E,i}`. Daher ist

```text
Θ_{E,i}(g)-t_{E,i} ∈ λ.
```

Der Körpernormfaktor dieses Elements teilt `D_{E,i}`; folglich gilt
`q|D_{E,i}`.

## 4. Zweigmasse ohne separate Support- und Erzeugerkosten

Partitioniere

```text
Q_1 = {q∈Q_τ(E): q∉S_{E,1}},
Q_2 = Q_τ(E)∩S_{E,1}.
```

Wegen `S_{E,1}∩S_{E,2}=∅` gilt `q∉S_{E,i}` für jedes `q∈Q_i`. Daher liegt
`R_{E,i}` für diese Primzahl in der Away-von-`N_Eq`-Hecke-Order und besitzt
dieselbe volle generische Algebra. Die Zweiginjektion und das lokale
Spur-Diskriminantenlemma der Vorarbeit liefern

```text
b(E,q)-1 ≤ v_q(Δ_{E,i}),               q∈Q_i.
```

Zugleich teilt jede Primzahl aus `Q_i` den Integer `D_{E,i}`. Damit

```text
Σ_{q∈Q_i} b(E,q)log q
 = Σ_{q∈Q_i} log q + Σ_{q∈Q_i}(b(E,q)-1)log q
 ≤ log D_{E,i} + log|Δ_{E,i}|
 ≤ (3/2)log|Δ_{E,i}|.
```

Summation über `i=1,2` beweist den verstärkten memberweisen Satz

```text
Σ_{q∈Q_τ(E)} b(E,q)log q
 ≤ (3/2)(log|Δ_{E,1}|+log|Δ_{E,2}|).
```

Gegenüber der ersten Reduktion sind der gesonderte
Frobeniusdifferenz-Supportinteger und die Rangkosten der Erzeugerprimzahlen
vollständig in zwei Diskriminanten aufgegangen. Der Trick besteht darin,
eine Ausnahmeprimzahl nie mit einer Order zu behandeln, in deren
Operatorträger sie liegt.

## 5. Exakte verbleibende Pflichten

Die Vermutung `β` folgt erst aus einer familienuniformen Abschätzung

```text
log|Δ_{E,1}|+log|Δ_{E,2}|
  ≤ ε log N_E + C_{τ,ε}
```

für eine nach der obigen Konstruktion gewählte Zwei-Order-Familie. Die
bloße Existenz memberweiser Primitivelemente kontrolliert weder die Größen
der Trägerprimzahlen noch die Koeffizienten `c_{i,ℓ}` oder die
Orderindizes. Deshalb wird diese Wachstumsschranke nicht behauptet.

Auch `α` bleibt offen. Memberweise gilt auf der zugewiesenen Order nur

```text
b(E,q) ≤ 1+v_q(Δ_{E,i});
```

eine uniforme subpolynomielle Kontrolle der lokalen Bewertungen folgt
daraus nicht.

## 6. Verdikt

```text
TWO_MONOGENIC_ORDERS_ABSORB_SUPPORT_AND_GENERATOR_COSTS;
MEMBERWISE_BRANCH_MASS_DISCRIMINANT_BOUND_PROVED;
UNIFORM_TWO_ORDER_DISCRIMINANT_GROWTH_OPEN
```
