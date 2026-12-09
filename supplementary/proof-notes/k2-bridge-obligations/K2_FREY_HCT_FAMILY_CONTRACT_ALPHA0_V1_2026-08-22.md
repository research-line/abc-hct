# K2 — Frey-HCT-Familienvertrag und α₀ V1

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS [P11, 2026-09-06]:** 1 neuer Nachtrag (K-508), Stufe PRÄZISIERT; frühere Hinweise bleiben historisch erhalten.

**Datum:** 2026-08-22
**Status:** theorem-level Familienvertrag definiert; Endlichkeit des
Primträgers und α₀ mitgliedsweise bewiesen
**Claim-Grenze:** α und β bleiben offen; kein FAQS-, JBOUND-, CR-2b-b-, L3-
oder abc-Claim; kein Compute, Retry, Queueeingriff, Registerbooking, Upload
oder Release.

## 1. Vertrag

Fixiere eine lokale Typregel `τ`. Sie ist eine vorab festgelegte Regel aus

1. endlich vielen Kongruenz-/Bewertungsbedingungen an primitive positive
   Tripel `(a,b,c)` mit `a+b=c`;
2. dem Mitgliedslabel `κ_τ(E)`, das auf dem Gewicht-2-Neuraum des tatsächlichen
   Leiters `N_E` genau die `U_p`-Eigenwerte für alle `p|N_E`, die verwendeten
   Atkin--Lehner-Eigenwerte und das Neu-/Same-Level-Label der zu `E`
   gehörenden Neuform festhält.

Die Labelvektoren dürfen mit `E` und seinen schlechten Primstellen variieren;
fixiert ist die Regel, die sie bildet. Damit ist `τ` kein stillschweigend über
wechselnde Primstellen konstant gehaltener Vorzeichenvektor.

Definiere

```text
F_τ = { E_{a,b,c}: y²=x(x-a)(x+b) :
        a,b,c>0, a+b=c, gcd(a,b,c)=1 und τ(a,b,c) gilt }.
```

Für `E∈F_τ` sei `N_E` der tatsächliche Leiter und `f_E` die durch Modularität
bestimmte rationale Gewicht-2-Neuform des Levels `N_E`. Sei
`S_2^{new}(N_E,κ_τ(E))` die durch das vollständige Mitgliedslabel ausgewählte
Neuzelle.

Für eine rationale Primzahl `q` setze `O_exc(E,q)` als die endliche Menge der
Galois-Orbits `[g]≠[f_E]` normierter Neuformen in dieser Zelle, für die eine
Primstelle `λ|q` des Koeffizientenkörpers von `g` existiert mit

```text
barρ_{g,λ}^{ss} ≅ barρ_{E,q}^{ss}.
```

Der admissible Primträger ist

```text
Q_τ(E) = { q prim : q≥5, q∤N_E,
           barρ_{E,q} absolut irreduzibel,
           ihr Artin-Leiter bleibt N_E,
           O_exc(E,q)≠∅ }.
```

Alle Quantoren sind damit explizit: Die folgenden Aussagen gelten für jede
fixierte Regel `τ`, jedes `E∈F_τ` und jedes `q∈Q_τ(E)`.

## 2. Endlichkeit von `Q_τ(E)`

Der Neuraum eines festen Levels ist endlichdimensional und enthält nur
endlich viele Neuformorbits. Fixiere `[g]≠[f_E]` in der ausgewählten Zelle.
Starke Multiplizität eins liefert unendlich viele gute Primzahlen `ℓ` mit
`a_ℓ(g)≠a_ℓ(E)`; wähle zwei verschiedene davon, `ℓ_1,ℓ_2`, und setze

```text
δ_i=a_{ℓ_i}(g)-a_{ℓ_i}(E) ≠ 0.
```

Besteht für `λ|q` eine residuale Galois-Isomorphie, so liegt für jedes
`ℓ∤N_Eq` die Differenz `a_ℓ(g)-a_ℓ(E)` in `λ`. Mindestens eines von
`ℓ_1,ℓ_2` ist von `q` verschieden. Also teilt `q` die rationale Norm von
`δ_1` oder `δ_2`. Für den festen Orbit sind daher nur endlich viele `q`
möglich; die endliche Vereinigung über alle Orbits beweist die Endlichkeit
von `Q_τ(E)`.

Dieser Schluss definiert nur den Kongruenzsupport. Er setzt weder eine
Zweigzahl noch eine Schranke für sie voraus.

## 3. Mitgliedsweise H3--H4

Auf einem vollen Gitter der Zelle sei

```text
T_E^(N_Eq) ⊂ End_Z(M_{N_E,κ_τ(E)})
```

die von `1` und `T_ℓ` für `ℓ∤N_Eq` erzeugte Bildalgebra. Der vollständige
residuale Away-Charakter von `f_E` definiert

```text
m(E,q)=ker(T_E^(N_Eq) → F_q).
```

Die Algebra ist endlich und torsionsfrei, weil sie in einem endlichen freien
Endomorphismenmodul liegt. Ihre rationale generische Faser zerfällt nach
Neuformorbits in das Produkt der Koeffizientenkörper; das sind H1--H2.

Für `[g]∈O_exc(E,q)` liefert die residuale Galois-Isomorphie für jede
Primzahl `ℓ∤N_Eq` Gleichheit der Frobeniusspuren modulo `λ`, also

```text
a_ℓ(g) ≡ a_ℓ(E) (mod λ).
```

Da diese `T_ℓ` die Away-Algebra erzeugen, kontrahiert `λ` genau auf
`m(E,q)`. Die vollständigen Daten an schlechten Primstellen sind nicht in
diese Folgerung hineingelesen, sondern bereits durch das äußere
Mitgliedslabel `κ_τ(E)` fixiert. Damit gelten H3--H4 für jedes Vertragsmitglied.

## 4. α₀ für die Familie

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-508**
> Notation der folgenden lokalen Körperzerlegung: Für die q-adischen
> K_{g,λ} ist die abgeschlossene lokale Order Â_m gemeint.
> Bei bloßer gewöhnlicher Lokalisierung A_m gilt diese q-adische
> Körperproduktform nicht ohne anschließende Vervollständigung.
> Der Zweigvertrag und α₀ sind mit dieser Konvention zu lesen;
> mitgliedsweise Endlichkeit liefert noch keine unbeschränkte Familie
> mit uniformer β-Schranke und keinen Schluss auf alle abc-Tripel.
> **Beleg:** [P11-Detailreview](../../../../.RH/ROUTENINVENTUR_P11_DETAILREVIEW_2026-09-06.md).

Die bereits bewiesene generische Zweigzerlegung gibt

```text
A_m[1/q] ≅ ∏_{([g],λ):m_{g,λ}=m} K_{g,λ}.
```

Jeder außergewöhnliche Orbit besitzt vertragsgemäß mindestens eine
Primstelle über `m`; jede solche Orbit-/Primstellenpaarung ist ein generischer
Zweig. Deshalb gilt mit

```text
L_new^exc(E,q)=#O_exc(E,q),
b(E,q)=#Min(A_m[1/q]_red)
```

für alle `E∈F_τ` und `q∈Q_τ(E)`:

```text
L_new^exc(E,q) ≤ b(E,q).
```

Das ist α₀. Es ist nicht α: Keine subpolynomielle Schranke für `b(E,q)` wird
bewiesen. Es ist auch nicht β: Weder die gewichtete Summe der Primzahlen noch
die Zweigmasse wird abgeschätzt.

## 5. Primärquellenbindung

- C. Breuil, B. Conrad, F. Diamond und R. Taylor, *On the modularity of
  elliptic curves over Q: wild 3-adic exercises*, JAMS 14 (2001), 843–939,
  <https://doi.org/10.1090/S0894-0347-01-00370-8>;
- P. Deligne, *Formes modulaires et représentations ℓ-adiques*, Séminaire
  Bourbaki 355, S. 139–172,
  <https://www.numdam.org/item/SB_1968-1969__11__139_0/>;
- H. Pasten, *Shimura curves and the abc conjecture*, Invent. Math. 236
  (2024), 315–385, <https://arxiv.org/abs/1705.09251>;
- Stacks Project, Tag 0BNH, zur Vervollständigung endlicher Ringabbildungen,
  <https://stacks.math.columbia.edu/tag/0BNH>.

## 6. Verbleibende Gates

1. `α`: eine von `E,q` uniforme subpolynomielle Zweigschranke;
2. `β`: die getrennte zweiggewichtete Aggregationsschranke;
3. erst danach jede FAQS-/JBOUND-/CR-2b-b-/L3-/abc-Bewertung.

Der Meilenstein bleibt deshalb `23/36`, und die `TOTALSPERRE` bleibt aktiv.

## 7. Verdikt

`FREY_HCT_FAMILY_CONTRACT_ALPHA0_PROVED_ALPHA_BETA_OPEN`
