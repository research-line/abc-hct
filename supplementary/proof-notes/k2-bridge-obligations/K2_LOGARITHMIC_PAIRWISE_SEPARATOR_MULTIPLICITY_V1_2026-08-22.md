# K2: logarithmisch viele paarweise Hecke-Trenner genügen für zwei disjunkte Träger

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 15:26 CEST
**Status:** LOGARITHMISCHE PAARWEISE MULTIPLIZITÄT BEWIESEN / UNIFORMES WACHSTUM OFFEN
**Claim-Grenze:** Keine uniforme Schranke für die neuen Trenner, kein
`alpha`-, `beta`-, FAQS-, JBOUND-, CR-2b-b-, L3- oder abc-Beweis. Kein
Compute, Registerbooking, Upload oder Release.

## 1. Ausgangspunkt

Fixiere `E in F_tau` und schreibe

```text
d_E=dim_Q K_E,
h_E=binom(d_E,2).
```

Die vorangehende Note

`K2_PAIRWISE_DTH_HECKE_SEPARATOR_RADIUS_V1_2026-08-22.md`

ordnet für jedes Einbettungspaar `{sigma,rho}` die guten,
`Q_tau(E)` vermeidenden Primzahlen mit
`sigma(T_ell)!=rho(T_ell)` aufsteigend. Sie verwendete das jeweils
`d_E`-te Glied, weil ein erster trennender Träger bis zu `d_E-1` Primzahlen
verbrauchen kann. Eine globale Zweifärbung des gesamten Primzahlpools
senkt diese sichere Schwelle logarithmisch.

## 2. Logarithmischer Trennerindex

Für `d_E>=2` setze

```text
k_E=2+floor(log_2 h_E)
```

und definiere

```text
Pi_E^log
 =max_({sigma,rho}) ell_(sigma,rho)^(k_E).          (1)
```

Für `d_E=1` setze `Pi_E^log=Lambda_E=1`. Starkes
Multiplizitätseins macht jede paarweise Trennerfolge unendlich; daher ist
`Pi_E^log` für jedes feste Familienmitglied endlich.

## 3. Proposition: Lambda_E<=Pi_E^log

Für jedes Familienmitglied existieren zwei disjunkte gute Primträger
`S_(E,1),S_(E,2)` außerhalb von `Q_tau(E)` mit

```text
|S_(E,i)|<=d_E-1,
ell<=Pi_E^log für ell in S_(E,i),
```

von denen jeder alle Einbettungen trennt. Insbesondere

```text
Lambda_E<=Pi_E^log.                                (2)
```

### Beweis

Sei `P_E` die endliche Menge aller zulässigen Primzahlen bis
`Pi_E^log`. Jedes der `h_E` Einbettungspaare besitzt in `P_E` mindestens
`k_E` Trenner.

Färbe jede Primzahl aus `P_E` unabhängig rot oder blau, jeweils mit
Wahrscheinlichkeit `1/2`. Für ein festes Einbettungspaar mit `n>=k_E`
Trennern ist das schlechte Ereignis, dass es keinen roten oder keinen
blauen Trenner besitzt, von Wahrscheinlichkeit

```text
2^(1-n)<=2^(1-k_E).
```

Die Vereinigungsabschätzung über alle `h_E` Paare ergibt

```text
P(irgendein Paar ist schlecht)
 <=h_E 2^(1-k_E)
 =h_E/2^(1+floor(log_2 h_E))
 <1.                                                (3)
```

Die letzte Ungleichung folgt aus
`h_E<2^(1+floor(log_2 h_E))`. Also existiert eine Zweifärbung, bei der
jedes Einbettungspaar sowohl einen roten als auch einen blauen Trenner
besitzt. Die rote und die blaue Primzahlmenge sind disjunkt und trennen
jeweils alle Einbettungen.

Wende auf jede Farbe separat die bereits verwendete
Partitionverfeinerung an. Jede strikt verfeinernde Hecke-Koordinate erhöht
die Zahl der Blöcke; daher bleibt nach höchstens `d_E-1` Schritten ein
trennender Teilträger. Die beiden ausgedünnten Träger bleiben disjunkt und
liegen bis `Pi_E^log`. Das beweist (2). □

## 4. Vergleich mit dem bisherigen d_E-ten Radius

Für jedes `d>=2` gilt

```text
binom(d,2)<2^(d-1).
```

Dies folgt für `d=2,3` direkt und danach induktiv, weil der Quotient der
linken Seiten beim Schritt `d -> d+1` gleich `(d+1)/(d-1)<=2` ist,
während die rechte Seite sich verdoppelt. Somit

```text
k_E<=d_E
```

und daher, für den bisherigen Radius `Pi_E`,

```text
Pi_E^log<=Pi_E.                                    (4)
```

Ab `d_E=6` ist der verwendete Ordnungsindex bereits strikt kleiner als
`d_E`; asymptotisch ist er `O(log d_E)` statt linear.

## 5. Resultanten- und Beta-Transfer

Proposition 14 der Kapsel und (2) liefern unmittelbar

```text
D_(E,i)
 <=[4 h_E(d_E-1)sqrt(Pi_E^log)]^(d_E-1),

G_E^opt
 <=[4 h_E(d_E-1)sqrt(Pi_E^log)]^(d_E-1),

M_E=sum_(q in Q_tau(E)) b(E,q)log q
 <=2(d_E-1)
   log(4 h_E(d_E-1)sqrt(Pi_E^log)).                (5)
```

Für einen festen lokalen Typ `tau` genügt daher

```text
(d_E-1)
 log(4 binom(d_E,2)(d_E-1)sqrt(Pi_E^log))
 =o(log N_E)                                       (P_log)
```

für `beta`. Die Proposition beweist `(P_log)` nicht. Sie ersetzt aber den
paarweisen `d_E`-ten Trenner durch den paarweisen
`2+floor(log_2 binom(d_E,2))`-ten Trenner.

## 6. Adversariale Grenzprüfung

- Die Zweifärbung ist ein Existenzbeweis. Sie benötigt keine Unabhängigkeit
  der schlechten Paarereignisse; die Vereinigungsabschätzung genügt.
- Abhängigkeiten zwischen den Trennerlisten verschiedener Paare sind
  unschädlich, weil unabhängig die Primzahlen und nicht die Paare gefärbt
  werden.
- Jede Farbe muss jedes Paar trennen. Genau dies garantiert das Komplement
  der in (3) vereinigten schlechten Ereignisse.
- Das Ausdünnen auf höchstens `d_E-1` Primzahlen geschieht erst nach der
  Färbung und innerhalb jeder Farbe; die Disjunktheit bleibt daher erhalten.
- Ausnahmevermeidung ist bereits in den Trennerfolgen eingebaut.
- Mitgliedsweise Endlichkeit ist weiterhin keine familienuniforme
  Effektivität. Ein logarithmischer Ordnungsindex allein kontrolliert nicht
  die Größe der betreffenden Primzahlen.
- Es wird keine Optimalität von `k_E` behauptet. Zusätzliche Struktur der
  Überlappungen zwischen den paarweisen Trennerlisten könnte den Index weiter
  senken.

## 7. Quellenbindung

- P.-J. Wong, *Refinements of strong multiplicity one for GL(2)*,
  arXiv:2203.10436. Verwendet wird wie zuvor nur die qualitative Existenz
  unendlich vieler guter Trenner für jedes verschiedene Einbettungspaar.
- Die Resultanten- und Deligne-Schranken werden ausschließlich über die
  bereits bewiesene Proposition 14 der Kapsel importiert.
- Das Zweifärbungsargument in §3 ist vollständig in dieser Notiz bewiesen
  und benötigt keine zusätzliche externe Hypothese.

## 8. Fortschritt und Restgate

Die Komplexitätskette ist jetzt

```text
paarweiser logarithmischer Trenner Pi_E^log
 -> Zweifärbung in zwei disjunkte globale Träger
 -> Lambda_E<=Pi_E^log
 -> expliziter Resultantenmajorant
 -> bedingtes Beta-Gate.
```

Offen bleibt eine HCT-spezifische uniforme Wachstumskontrolle von
`Pi_E^log` oder eine schwächere direkte Kontrolle von
`B_E^br=N_E^{o(1)}`. Ohne sie folgen weder `beta`, `alpha` noch abc.

## 9. Verdikt

```text
LOGARITHMIC_PAIRWISE_SEPARATOR_MULTIPLICITY_SUFFICES_FOR_TWO_DISJOINT_SUPPORTS;
LAMBDA_E_AT_MOST_PI_E_LOG_AND_EXPLICIT_BETA_TRANSFER_PROVED;
UNIFORM_SEPARATOR_GROWTH_BETA_ALPHA_AND_ABC_OPEN
```
