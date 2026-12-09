# K2 α0 — generische Hecke-Zweigzerlegung V1

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22
**Status:** abstrakter algebraischer Kern bewiesen; HCT-Instanziierung offen
**Scope:** Orbit-/Primstellenpaare und minimale Primideale der generischen
lokalen Hecke-Algebra
**Claim-Grenze:** kein Beweis von α, β, FAQS, JBOUND, CR-2b-b oder abc;
`register_booking=false`; kein Compute und kein Upload.

## 1. Präzise Hypothesen

Sei `T` die integrale Hecke-Algebra der bereits festgelegten neuen
Atkin--Lehner-Zelle. Für das folgende Lemma werden ausdrücklich benötigt:

- **H1:** `T` ist eine endliche torsionsfreie kommutative `Z`-Algebra;
- **H2:** die generische Faser ist Hecke-semisimpel und durch die Galois-Orbits
  normalisierter neuer Eigenformen der Zelle getrennt:
  `T_Q := T⊗Q ≅ ∏_[g] K_g`;
- **H3:** das maximale Ideal `m` liegt über `q` und enthält alle Operatoren,
  insbesondere die für die Zelle verlangten lokalen `U_p`-Daten;
- **H4:** „residual gleich“ bedeutet Gleichheit des vollständigen residualen
  Hecke-Charakters. Die bloße Isomorphie semisimplifizierter
  Galois-Darstellungen genügt nur dann, wenn sie über die im Vertrag enthaltenen
  Hecke- und lokalen Operatoren genau diese Charaktergleichheit erzwingt.

Für einen Orbit `[g]` sei `θ_g:T→O_{K_g}` der Eigenwertcharakter. Für eine
Primstelle `λ|q` setze `m_{g,λ}:=θ_g^{-1}(λ)` und

```text
P_m := {([g],λ) : λ|q und m_{g,λ}=m}.
```

## 2. Zweigzerlegungslemma

Für `A_m := completion(T_m)` gilt unter H1--H4

```text
A_m[1/q] ≅ ∏_{([g],λ)∈P_m} K_{g,λ}.
```

Insbesondere ist die rechte Seite reduziert und es gibt eine kanonische
Bijektion

```text
Min(A_m[1/q]_red)  ↔  P_m.
```

### Beweis

Nach H2 ist `T_Q` das Produkt der Koeffizientenfelder der voneinander durch
Hecke-Eigenwerte getrennten Galois-Orbits. Basiswechsel nach `Q_q` liefert

```text
T_Q⊗Q_q ≅ ∏_[g](K_g⊗Q_q)
         ≅ ∏_[g] ∏_{λ|q} K_{g,λ}.
```

Da `T` endlich über `Z` ist, zerfällt die q-adische Vervollständigung in das
Produkt ihrer vollständigen lokalen Faktoren an den maximalen Idealen über
`q`; am endlichen lokalen `Z_(q)`-Modul `T_m` sind m-adische und q-adische
Topologie äquivalent. Der Faktor zu `m` behält nach Invertieren von `q` genau diejenigen
p-adischen Feldfaktoren, deren Primstelle auf `m` kontrahiert. Das sind genau
die Paare in `P_m`. Ein endliches Produkt von Feldern hat je Faktor genau ein
minimales Primideal. □

## 3. Exakte Fasermultiplizität und α0

Die kanonische Abbildung läuft von Zweigen zu Orbits:

```text
π_m : P_m → {Galois-Orbits},   ([g],λ) ↦ [g].
```

Ihre Faser über `[g]` hat die exakt definierte Größe

```text
r_m([g]) := #{λ|q : m_{g,λ}=m}.
```

Für jeden außergewöhnlichen Orbit der reparierten Menge
`O_exc(E,q)` verlangt die Definition mindestens eine solche Primstelle;
also `r_m([g])≥1`. Folglich

```text
L_new^exc(E,q)
  = #O_exc(E,q)
  ≤ Σ_[g]∈O_exc r_m([g])
  ≤ #P_m
  = b(E,q).
```

Eine Abbildung von Orbits zu Zweigen ist im Allgemeinen **nicht kanonisch**:
Sie erfordert für jeden Orbit die Wahl einer Primstelle `λ|q`. Jede solche
endliche Wahl ist jedoch eine injektive Sektion der obigen Projektion, weil
verschiedene Galois-Orbits in verschiedenen `K_g`-Faktoren liegen. Der zuvor
unklare Multiplikitätsfaktor ist damit nicht eine Fehlerkonstante in der
Ungleichung, sondern die explizite Faserzahl `r_m([g])` auf der Paarseite.

## 4. Was für die konkrete HCT-Route noch fehlt

Das Lemma schließt den **abstrakten algebraischen Kern** von α0, aber noch
nicht seine konkrete HCT-Instanziierung. Vor einer Buchung sind insbesondere
zu verifizieren:

1. theorem-level Definition der Frey-Familie `F_τ` und der endlichen Menge
   `Q_τ(E)`;
2. genaue neue Zelle und vollständige lokale `U_p`-Operatorliste;
3. Gleichheit des vollständigen residualen Hecke-Charakters aus dem im
   Manuskript verwendeten Galois-Darstellungsprädikat;
4. H1 und H2 für genau diese Hecke-Algebra; insbesondere darf
   Semisimplizität an bad-level-Operatoren nicht still vorausgesetzt werden;
5. Nachweis, dass `O_exc(E,q)` tatsächlich nur Orbits mit mindestens einer
   Primstelle über dem fixierten `m` enthält und dass der Frey-Orbit sowie
   nicht außergewöhnliche Orbits korrekt ausgeschlossen beziehungsweise
   mitgezählt werden.

Scheitert H2, ist die Produktzerlegung kein Satz. Fehlen in `m` lokale
Operatoren, können falsche Zellen im selben residualen Faktor landen. Wird nur
die semisimplifizierte Galois-Darstellung statt des vollständigen
Hecke-Charakters fixiert, bleibt eine echte Identifikationslücke. Diese Punkte
sind Kill-Gates, keine kosmetischen Details.

## 5. Primärquellenbindung

- K. Ribet, *Toward Ogg's Conjecture for J0(N)*, Vortragsfolien, PDF S. 21:
  Die rationale Hecke-Algebra wird als Produkt von Zahlkörpern und ihr
  lokaler p-adischer Faktor als Ordnung in einem Produkt p-adischer
  Ganzheitsringe beschrieben.
  <https://math.mit.edu/~drew/vantage/RibetSlides.pdf>
- Stacks Project, Lemma 10.97.8 (Tag `0BNH`): Für eine endliche Ringabbildung
  zerfällt die Vervollständigung als Produkt der Vervollständigungen an den
  darüberliegenden Primidealen.
  <https://stacks.math.columbia.edu/tag/0BNH>
- R. Coleman, B. Edixhoven, *On the semi-simplicity of the U_p-operator on
  modular forms*, Corollar 4.3, PDF S. 6: Im dortigen Gewichts-2-/cube-free-
  Bereich ist die Hecke-Algebra reduziert. Diese Quelle belegt **nicht** H2
  für die noch unvollständig spezifizierte HCT-Zelle; sie zeigt vielmehr,
  warum H2 level- und operatorabhängig verifiziert werden muss.
  <https://arxiv.org/pdf/alg-geom/9611013>

## 6. Verdikt

`ALPHA0_ABSTRACT_BRANCH_PAIR_DECOMPOSITION_PROVED_HCT_INSTANTIATION_OPEN`

- **bewiesen:** Paar-zu-Zweig-Bijektion und exakte Primstellenfaser unter
  H1--H4; daraus die gewünschte Orbitanzahl-Ungleichung;
- **offen:** theorem-level HCT-Vertrag und Verifikation von H1--H4 am
  konkreten Zellobjekt;
- **nicht berührt:** α, β, A3-Compute, FAQS, JBOUND, CR-2b-b und abc.
