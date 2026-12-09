# K2: Spur-Diskriminantenreduktion der zweiggewichteten Masse

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 05:35 CEST
**Status:** MEMBERWEISE REDUKTION BEWIESEN / UNIFORMES WACHSTUM OFFEN
**Claim-Grenze:** Kein Beweis von `β`, `α`, FAQS, JBOUND, CR-2b-b oder `abc`; kein Registerbooking, Upload oder Release.

## 1. Primärquellen und Vorarbeiten

- Stacks Project, Tag `0BVH`, Spurpaarung und Diskriminante endlicher lokal
  freier Algebren; Basiswechselverträglichkeit und Nilpotente im Radikal:
  <https://stacks.math.columbia.edu/tag/0BVH>.
- Stacks Project, Tag `04GH`, Zerlegung einer endlichen Algebra über einem
  henselschen lokalen Ring in endliche lokale Faktoren:
  <https://stacks.math.columbia.edu/tag/04GH>.
- Stacks Project, Tag `0AUW`, endliche torsionsfreie Moduln über einem DVR/PID
  sind frei: <https://stacks.math.columbia.edu/tag/0AUW>.
- Vorarbeit:
  `K2_FREY_HCT_FAMILY_CONTRACT_ALPHA0_V1_2026-08-22.md`, SHA-256
  `9cd1150544a16e654a47ab7021c75e767744aa3ab910a7561306619c4a574a2c`.

## 2. Lokales Spur-Diskriminantenlemma

Sei `A` eine endliche torsionsfreie lokale `Z_q`-Algebra. Es gelte

```text
A[1/q] = K_1 × ... × K_b
```

mit endlichen separablen Körpererweiterungen `K_i/Q_q`. Sei
`k=A/m` der Restklassenkörper und `f=[k:F_q]`. Dann ist die Spurdeterminante
ungleich null und

```text
(b-1)f ≤ v_q(disc A).
```

Insbesondere gilt `b-1≤v_q(disc A)`.

### Beweis

Da `A` über dem DVR `Z_q` endlich torsionsfrei ist, ist es frei. Die
Spurmatrix `T=(Tr_{A/Z_q}(e_i e_j))` reduziert nach Basiswechsel zur
Spurpaarung der endlichen lokalen `F_q`-Algebra `A/qA`.

Sei `J` deren Nilradikal. Für `a∈J` und jedes `c` ist `ac` nilpotent; die
Multiplikation mit `ac` ist nilpotent und hat Spur null. Also liegt `J` im
Radikal der Spurpaarung. Weil `(A/qA)/J=k`, hat die reduzierte Spurmatrix
Rang höchstens `f`. Ist `n=rank_{Z_q}A`, so ist ihre Nullität mindestens
`n-f`.

Die Normalisierung jedes generischen Faktors besitzt einen
Restklassenkörper `k_i`, in den `k` injiziert. Daher ist
`[k_i:F_q]≥f` und

```text
n = Σ_i [K_i:Q_q] ≥ Σ_i [k_i:F_q] ≥ bf.
```

In der Smith-Normalform von `T` ist die Zahl der durch `q` teilbaren
Elementarteiler genau die Nullität modulo `q`; jeder trägt mindestens eins
zu `v_q(det T)` bei. Somit

```text
v_q(disc A) ≥ n-f ≥ (b-1)f.
```

## 3. Globale Orderfassung

Sei `R` eine endliche torsionsfreie kommutative `Z`-Algebra mit endlicher
étaler generischer Faser. Über `Z_q` zerfällt sie henselsch als

```text
R⊗Z_q = ∏_{m|q} A_m.
```

Die Spurform ist bezüglich dieser Produktzerlegung blockdiagonal. Bezeichnen
`b_m` die Zahl der generischen lokalen Feldfaktoren und
`f_m=[R/m:F_q]`, folgt daher

```text
Σ_{m|q}(b_m-1)f_m ≤ v_q(disc R).
```

Das Lemma misst genau die Kollision generischer Zweige in der Spezialfaser.
Es benutzt keinen Sockel und widerspricht daher nicht dem früheren
Gegenmodell `A_r`: Dessen viele kollabierende Zweige erzwingen gerade eine
große Diskriminantenbewertung.

## 4. Feste Hecke-Order statt q-abhängiger Algebra

Fixiere `E∈F_τ`, seine von `q` unabhängige ausgewählte Neuzelle und ein
gemeinsames volles Hecke-Gitter dieser Zelle. Ihre rationale Hecke-Algebra ist
endlichdimensional und nach der Vorarbeit

```text
T_E,Q ≅ ∏_[g] K_g.
```

Da sie von den guten Hecke-Operatoren erzeugt wird, existiert eine endliche
Menge guter Primzahlen `S_E`, so dass

```text
R_E := Z[T_ℓ : ℓ∈S_E]
```

dieselbe **volle** generische Algebra besitzt, also
`R_E⊗Q=T_E,Q`. Setze `r_E=rank_Z R_E` und
`Δ_E=disc(R_E)≠0`.

Für `q∉S_E` gilt auf dem gemeinsamen Gitter
`R_E⊆T_E^(N_Eq)`, und beide Algebren haben dieselbe volle generische Faser.
Jeder Zweig der lokalisierten Away-Algebra über
`m(E,q)` ist daher ein Feldfaktor des lokalen Faktors von `R_E` über dem
kontrahierten maximalen Ideal `n(E,q)`. Somit

```text
b(E,q)-1 ≤ v_q(Δ_E),    q∉S_E.
```

Wichtig ist die Richtung: Eine größere Order kann eine durch die kleinere
Order zusammengefasste lokale Faser aufspalten, aber kein neuer generischer
Feldfaktor entsteht. Der Branchsatz der Away-Algebra injiziert daher in den
Branchsatz des kontrahierten festen lokalen Faktors.

## 5. Resultantenartiger Supportinteger

Für jeden Orbit `[g]≠[f_E]` wähle zwei verschiedene gute Primzahlen
`ℓ_{g,1},ℓ_{g,2}∤N_E` mit

```text
δ_{g,j}=a_{ℓ_{g,j}}(g)-a_{ℓ_{g,j}}(E) ≠ 0.
```

Definiere den positiven Integer

```text
M_E = ∏_[g] ∏_{j=1}^2 |Norm_{K_g/Q}(δ_{g,j})|.
```

Für `q∈Q_τ(E)` existiert ein außergewöhnlicher Orbit `[g]` und eine
Primstelle `λ|q`. Mindestens eine der beiden gewählten Primzahlen ist nicht
`q`. Die residuale Frobeniusspurkongruenz zeigt dann
`δ_{g,j}∈λ`, also `q|M_E`. Folglich

```text
Σ_{q∈Q_τ(E)} log q ≤ log M_E.
```

Dies ist die quantitative Fassung des bereits bewiesenen
Endlichkeitsarguments; zwei Unterscheidungsprimzahlen verhindern, dass der
einzige Zeuge zufällig mit der ausgeschlossenen Primzahl `q` zusammenfällt.

## 6. Memberweise Massenschranke

Für `q∈S_E` gilt trivial `b(E,q)≤r_E`. Die Zerlegung

```text
b(E,q) = 1 + (b(E,q)-1)
```

liefert zusammen mit den Abschnitten 4--5 den Satz

```text
Σ_{q∈Q_τ(E)} b(E,q) log q
  ≤ log|Δ_E| + log M_E
    + (r_E-1) Σ_{q∈S_E} log q.
```

Die rechte Seite ist endlich und vollständig `q`-frei, hängt aber weiterhin
von `E` ab. Damit ist die zweiggewichtete Masse für jedes einzelne Mitglied
auf drei explizite Komplexitäten reduziert:

1. Diskriminante der festen trennenden Hecke-Order;
2. Normprodukt der Orbit-Unterscheidungskoeffizienten;
3. Größe und Rangkosten eines endlichen Erzeugersets.

## 7. Exakte verbleibende Pflicht

Die Vermutung `β` folgt erst aus einer familienuniformen Abschätzung der Form

```text
log|Δ_E| + log M_E + (r_E-1)log(∏_{q∈S_E}q)
  ≤ ε log N_E + C_{τ,ε}.
```

Keine solche Wachstumsschranke wird hier behauptet. Ebenso liefert

```text
b(E,q) ≤ 1+v_q(Δ_E)
```

noch keine uniforme subpolynomielle Schranke `α`, solange die lokalen
Diskriminantenbewertungen nicht kontrolliert sind.

## 8. Verdikt

```text
TRACE_DISCRIMINANT_MEMBERWISE_BRANCH_MASS_BOUND_PROVED_BETA_GROWTH_OPEN
```
