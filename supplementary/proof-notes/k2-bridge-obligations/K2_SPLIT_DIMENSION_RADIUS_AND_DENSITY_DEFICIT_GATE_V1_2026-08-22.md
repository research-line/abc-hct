# K2: gesplittetes Dimensions-/Radiusgate und natürlicher Zähldefekt

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 17:31 CEST
**Status:** HINREICHENDES BETA-GATE EXAKT IN DIMENSIONS- UND RADIUSWACHSTUM GESPLITTET / BEIDE FAMILIENGATES OFFEN
**Claim-Grenze:** Kein Nachweis der Dimensions-, Radius- oder
Zähldefizitschranke; kein α-, β-, FAQS-, JBOUND-, L3- oder abc-Beweis. Kein
Compute, Build, Upload, Release oder Registerbooking.

## 1. Advisor-Provenienz und Korrektur

independent-review-pass wurde auf ausdrücklichen Nutzerwunsch über die direkte
independent-review-pass als `independent-review-pass` in der Sitzung
`ee78126e-ec99-45fe-bc3e-b5b2c09a7578` strikt lesend als Advisor und
adversarialer Auditor eingesetzt. Er bestätigte die memberweisen
Resultanten- und Onset-Rechnungen. Seine erste Empfehlung, eine bloß
polynomielle Schranke für `d_E` in `log N_E` zu suchen, war zu schwach; auf
direkte Gegenfrage korrigierte er sie. Die folgende Aussage wird unabhängig
aus der bereits bewiesenen Resultantenmajorante hergeleitet.

## 2. Ausgangsgate

Für `d_E>=2`,

```text
h_E=binom(d_E,2)
```

und einen zulässigen Separationsradius `X_E>=2` liefert die bestehende
Höhen-/Resultantenrechnung

```text
M_E
 <=2(d_E-1)log(4h_E(d_E-1)sqrt(X_E)).             (1)
```

Zulässige Radien sind insbesondere

```text
X_E=Lambda_E,
X_E=Omega_E=Pi_E^log,
X_E=p_(ceil((A_E(delta)+k_E)/delta)),              (2)
```

wobei `Lambda_E<=Omega_E` unbedingt gilt. Nur der letzte Vergleich
`Omega_E<=p_(ceil((A_E(delta)+k_E)/delta))` setzt die Endlichkeit des
natürlichen Zähldefizits voraus.

## 3. Satz: exakte asymptotische Spaltung

Setze

```text
Phi_E(X)
 =(d_E-1)log(4binom(d_E,2)(d_E-1)sqrt(X)).         (3)
```

Entlang `N_E->infinity` ist

```text
Phi_E(X_E)=o(log N_E)                             (4)
```

genau dann erfüllt, wenn gleichzeitig

```text
(DIM)  (d_E-1)log d_E=o(log N_E),
(RAD)  (d_E-1)log X_E=o(log N_E).                 (5)
```

Für `d_E=1` ist die außergewöhnliche Zweigmasse in dieser Route trivial.

### Beweis

Für `d=d_E>=2` gilt exakt

```text
4binom(d,2)(d-1)=2d(d-1)^2,

Phi_E(X)
 =(d-1)[log 2+log d+2log(d-1)+(1/2)log X].        (6)
```

Alle Summanden sind nichtnegativ. Daher impliziert (4) beide Bedingungen
in (5). Umgekehrt folgt aus `(DIM)` wegen `log(d-1)<=log d` auch die
Sublogarithmizität des zweiten Dimensionslogarithmus. Außerdem folgt wegen
`log d>=log 2`, dass `d-1=o(log N_E)`, also verschwindet auch der konstante
Term in (6) auf der geforderten Skala. Zusammen mit `(RAD)` ergibt dies
(4). □

Damit besteht das stärkste direkt verfügbare Gate aus

```text
(d_E-1)log d_E=o(log N_E)
und
(d_E-1)log Lambda_E=o(log N_E).                   (7)
```

Die Onset-Varianten in (2) sind explizitere, aber stärkere hinreichende
Versionen des zweiten Punkts.

## 4. Einfache getrennte hinreichende Bedingungen

Für große `N_E` genügt beispielsweise

```text
d_E=o(log N_E/log log N_E)                        (S1)
```

zusammen mit

```text
Lambda_E<=(log N_E)^C                             (S2)
```

für eine feste Konstante `C`. Dann sind beide Bedingungen in (7) erfüllt.

Für die Defizitroute fixiere `0<delta<1/8`. Falls zusätzlich

```text
A_E(delta)<=(log N_E)^C,                          (S3)
```

so ist wegen `k_E=O(log d_E)` auch
`n_E(delta)=ceil((A_E(delta)+k_E)/delta)`
polylogarithmisch. Die Standardabschätzung `p_n=O(n log n)` gibt dann

```text
log p_(n_E(delta))=O(log log N_E),
```

so dass (S1) das Onset-Gate (EDG) schließt. Keine der Bedingungen
(S1)--(S3) ist für die Standard-Frey--HCT-Familie bewiesen.

Eine alternative Verteilung des Wachstumsspielraums ist für festes
`epsilon>0`

```text
d_E<=(log N_E)^(1-epsilon),
log Lambda_E<=(log N_E)^(epsilon/2).              (8)
```

Auch (8) impliziert (7).

## 5. Präzise Stärke des natürlichen Zähldefizits

Für ein festes `0<delta<1/8` ist

```text
A_E(delta)
 =sup_(pair,X)(delta*pi(X)-N_(pair;E)(X))_+       (9)
```

eine additive Defizitschranke für genau dieses `delta`. Setze über die
endlich vielen Einbettungspaare

```text
underline_delta_nat(E)
 =min_pair liminf_(X->infinity)N_(pair;E)(X)/pi(X).
```

Dann gelten die scharfen logischen Beziehungen:

```text
underline_delta_nat(E)>delta
   -> A_E(delta)<infinity
   -> underline_delta_nat(E)>=delta.              (10)
```

Bei Gleichheit `underline_delta_nat(E)=delta` entscheidet die natürliche
Dichte allein die Endlichkeit von `A_E(delta)` nicht: Ein gegen null
relativer, aber unbeschränkter additiver Fehlbetrag ist mit derselben
unteren Dichte ebenso vereinbar wie ein beschränkter Fehlbetrag.

Die bewiesene untere Dirichlet-Dichte `>=1/8` impliziert weder
`underline_delta_nat(E)>delta` noch (9). Sie erzwingt für jedes feste Paar
unendlich viele Trenner und damit den memberweise endlichen exakten Onset
`Omega_E`, aber keine natürliche Zählschranke und keine familienuniforme
Kontrolle seiner Größe.

## 6. Konsequenz für das offene Beta-Problem

Die bisherige Formulierung „familienuniforme Onset-Kontrolle fehlt“ war
richtig, aber unvollständig. Die Resultantenroute benötigt zwei getrennte
Wachstumssätze:

```text
Zelldimension: (DIM),
Separationsradius: (RAD),                          (11)
```

oder eine gemeinsame Aussage (4). Selbst ein polylogarithmischer
Separationsradius schließt das Gate nicht, wenn `d_E log d_E` auf der
Skala `log N_E` zu groß ist. Umgekehrt genügt eine kleine Dimension nicht
ohne Radiuskontrolle.

Aus (1) und (4) folgt weiterhin nur das bereits bekannte hinreichende
Resultantengate und dadurch β. Es folgt weder ein notwendiger Rückschluss
auf `G_E^opt` noch α ohne die separate Zell-/Leiterskalenhülle.

## 7. Fortschritt und nächste autonome Pflicht

Die nächste interne Trennung ist nun eindeutig:

1. Prüfen, welche obere Schranke für `d_E` allein aus dem festen lokalen
   Typ, dem Standard-Frey-Leiter und der Dimension der Same-Level-Zelle
   tatsächlich folgt. Das notwendige Warnkriterium ist mindestens
   `d_E=o(log N_E)`; für die einfache Radiusroute wird (S1) benötigt.
2. Unabhängig davon den stärksten verfügbaren Satz für `Lambda_E` oder den
   natürlichen Defizit `A_E(delta)` an die Familie binden.

Der qualitative Dichtesatz ersetzt keinen dieser beiden Schritte.

## 8. Verdikt

```text
RESULTANT_BETA_GATE_IFF_DIMENSION_AND_RADIUS_TERMS_ARE_JOINTLY_SUBLOGARITHMIC;
DIRICHLET_DENSITY_GIVES_MEMBERWISE_ONSET_NOT_NATURAL_DEFICIT;
DIMENSION_AND_RADIUS_GROWTH_OPEN;
ALPHA_BETA_AND_ABC_OPEN
```
