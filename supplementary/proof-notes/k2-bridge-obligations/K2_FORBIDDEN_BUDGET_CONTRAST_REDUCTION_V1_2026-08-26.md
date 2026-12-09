# K2: Forbidden-Budget-Reduktion für blockweise Ersttrenner

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-26 03:43 CEST
**Status:** EXAKTE KONDITIONALE REDUKTION BEWIESEN / ANALYTISCHER GRH-EINGANG OFFEN
**Scope:** Frey-vs.-Vergleichspaare im Gewicht-2-Same-Level-Block.
**Claim-Grenze:** Kein Nachweis der benötigten uniformen Rankin--Selberg-
Abschätzung; kein Alpha-, Beta-, FAQS-, JBOUND-, L3-, abc- oder RH-Beweis.

## 1. Motivation

Die bestehende S-effektive Multiplizität-Eins-Hülle vermeidet
`S_(E,B)`, ist aber polynomial im analytischen Leiter. Die freie
Goldfeld--Hoffstein-Hülle ist unter RH polylogarithmisch, garantiert aber
keine Vermeidung. Die neue Idee behandelt `S` nicht durch einzelne
Avoidance-Bedingungen, sondern durch ein einziges additives Lastbudget.

## 2. Paarweise Kontrastsumme

Seien `f` und `g` zwei verschiedene normalisierte Gewicht-2-Neuformen im
festgelegten Same-Level-/Zentralcharakterblock. An einer gemeinsamen guten
Primzahl schreibe `lambda_f(p),lambda_g(p)` für die unitär normalisierten
Hecke-Spuren und setze

```text
D_p(f,g)=|lambda_f(p)-lambda_g(p)|^2,
C_fg(x)=sum_(p<=x, p gut) D_p(f,g) log p.          (1)
```

Deligne gibt `|lambda_f(p)|,|lambda_g(p)|<=2`, also

```text
0<=D_p(f,g)<=16.                                  (2)
```

Für eine endliche Menge guter oder ausgeschlossener Primzahlen `S` setze

```text
N_S=product_(p in S) p.                           (3)
```

Für `S=emptyset` gilt wie üblich das leere Produkt `N_S=1`.

Der für den analytischen Eingang benutzte Paarleiter ist nicht nur der
Einzelformleiter. Schreibe

```text
mathcal_C_fg
 =max(e^e,
      C(f x fbar), C(g x gbar),
      C(f x gbar), C(g x fbar)),                  (3a)
```

wobei `C(.)` jeweils den erweiterten analytischen Leiter bezeichnet. Die
Regularisierung `mathcal_C_fg>=e^e` macht alle späteren iterierten
Logarithmen nichtnegativ und definiert.

## 3. Forbidden-Budget-Lemma

**Lemma.** Angenommen, für ein `x>=2` gilt eine nach unten gerichtete
Kontrastabschätzung

```text
C_fg(x)>=L_fg(x).                                 (4)
```

Falls

```text
L_fg(x)>16 log N_S,                               (5)
```

dann existiert eine gemeinsame gute Primzahl `p<=x`, `p notin S`, mit
`lambda_f(p)!=lambda_g(p)`.

**Beweis.** Gäbe es keine solche Primzahl, verschwänden alle Summanden aus
(1) außerhalb `S`. Mit (2) wäre dann

```text
C_fg(x)
 <=16 sum_(p in S, p<=x) log p
 <=16 log N_S,
```

im Widerspruch zu (4)--(5). Quadrat.

Der Schritt ist elementar, aber strukturell entscheidend: Die Kosten der
verbotenen Menge sind `log N_S`, nicht `N_S^epsilon`, und es wird keine
Unabhängigkeit einzelner Avoidance-Ereignisse behauptet.

## 4. Konditionaler GRH-Transfer

Der noch zu beweisende analytische Eingang sei folgende familienuniforme
Aussage für jedes relevante verschiedene Paar. Es existieren feste, vom
Familienmitglied, Block und Paar unabhängige Konstanten
`c>0`, `A<infinity`, `m in N_0` und `x_0>=2`, so dass für jedes ganze
`x>=ceil(x_0)` gilt:

```text
C_fg(x)
 >= c*x-A*sqrt(x)*log(mathcal_C_fg*x)^m            (RS-GRH)
```

ab einer uniformen Anfangsschwelle, mit `c>0`, `A<infinity` und festem
`m`. Die erwartete Struktur kommt aus der Linearkombination der
logarithmischen Ableitungen von

```text
L(s,f x fbar), L(s,g x gbar),
L(s,f x gbar), L(s,g x fbar).                     (6)
```

Die beiden diagonalen Faktoren tragen Pole bei `s=1`; die Kreuzfaktoren
dürfen für verschiedene Darstellungen dort keinen Pol tragen. Vor einer
Buchung von `(RS-GRH)` müssen Primzahlpotenzen, ramifizierte Primzahlen,
Paarleiter, nichtreelle Koeffizienten und twist-/CM-bedingte Sonderfälle
explizit kontrolliert werden.

Unter `(RS-GRH)` definiere die exakte **ganzzahlige** Schwelle

```text
X_fg(S)=min{x in Z, x>=ceil(x_0):
 c*x>A*sqrt(x)*log(mathcal_C_fg*x)^m+16 log N_S}.  (7)
```

Das Lemma liefert einen zulässigen Trenner mit

```text
Xi(f,g;S)<=X_fg(S).                                (8)
```

Elementare Dominanz von `x` über `sqrt(x) log(Cx)^m` zeigt für feste
`c,A,m,x_0` die grobe Skalenform

```text
X_fg(S)
 =O(log(N_S)
    +(log mathcal_C_fg+log(2+log N_S))^(2m+2)).    (9)
```

Die Konstante in (9) darf von den vier festen Eingangsdaten abhängen. Wäre
`x_0` nicht familienuniform, müsste rechts zusätzlich `x_0` stehen; dann
folgte die behauptete Polylog-Skala nicht ohne eine eigene Hülle für `x_0`.

Zur Dominanzrechnung setze `F=16 log N_S` und
`U=log mathcal_C_fg+log(2+F)`. Für
`sqrt(x)=K(sqrt(F+1)+U^(m+1))` gilt
`log(mathcal_C_fg*x)=O(U)`; denn `log(F+1)=O(U)` und `log U=O(U)`.
Für hinreichend großes, nur von `c,A,m` abhängiges `K` dominiert daher
`c*x` sowohl `A*sqrt(x)*log(mathcal_C_fg*x)^m` als auch `F`. Nach Aufrunden
auf eine ganze Zahl und dem Maximum mit dem festen `ceil(x_0)` folgt (9).

Damit wäre

```text
log Xi(f,g;S)
 =O(log(2+log mathcal_C_fg)+log(2+log N_S)).       (10)
```

Dies ist genau die zuvor fehlende S-effektive polylogarithmische Form.
(9) wird hier nur als Konsequenz des explizit markierten Eingangssatzes
gebucht, nicht als unbedingter Satz über die K2-Familie.

## 5. Block- und Partitionsübertragung

Für einen Block `B` setze `S=S_(E,B)` und maximiere (8) über die endlich
vielen Frey-vs.-Nicht-Frey-Paare des Blocks. Definiere dabei
`mathcal_C_(E,B)^an=max_(f,g im Block) mathcal_C_fg`. Uniformität von
`c,A,m,x_0` ist Pflicht; bloße Paarendlichkeit reicht für eine
Familienaussage nicht. Erst dann ergibt sich eine blockweise Hülle für
`Xi_B`.

In die bestehende exakte Identität

```text
R_E(P)=r_Q+sum_o d_o(kappa_P(S_o)-1)               (11)
```

eingesetzt, reduziert (10) das Radiusgate auf die weiterhin offenen
gemeinsamen Hüllen

```text
sum_B r_B log(2+log mathcal_C_(E,B)^an)=o(log N_E),
sum_B r_B log(2+log N_(E,B)^S)=o(log N_E).         (12)
```

Die Reduktion entfernt die alte positive `R_E(P) log N_E`-Barriere. Sie
beweist (12), Beta oder Alpha nicht.

## 6. Vergleich mit neuer Literatur

Kumar--Kumari--Mishra (arXiv:2604.17532v2) beweisen effektive gemeinsame
Sato--Tate-Verteilung für twist-inequivalente Nicht-CM-Neuformen. Ihr
Theorem 2.7 gibt unbedingt eine exponentielle Erstvorzeichenwechsel-Skala;
unter GRH nennen sie `p << (log(kk'NN'))^(2+epsilon)`. Das stützt die
Plausibilität eines polylogarithmischen Kontrastradius in diesem Spezialfall,
enthält aber nicht die hier benötigte dynamische `S`-Budgetform und deckt
nicht alle Vertragsfälle ab.

Gillespie--Ji liefern einen Rankin--Selberg-PNT-Baustein, jedoch in der
gelesenen Form keinen direkt einsetzbaren, leiteruniformen GRH-Fehlerterm
für (1). Grenie--Molteni dient nur als explizite-Formel-Schablone.

## 7. Verifier und falsifizierbare Restaufgaben

`_scripts/verify_k2_forbidden_budget_reduction.py` ist ein numerischer
Smoke-Test der endlichen Implikation und sucht für endliche Fixtures einen ganzzahligen
dyadischen Zeugen oberhalb `x_0`. Es behauptet weder Minimalität noch
Monotonie der Schwellenfunktion. Positive-`log N_S`-Fixtures verwerfen die
Mutation mit fehlendem Faktor 16; der Gleichheitsfall verwirft die
nicht-strikte Schwelle. Der PASS-Status wird aus diesen Einzelprüfungen
berechnet und nicht fest eingetragen. Der Verifier prüft ausdrücklich
**nicht** `(RS-GRH)`.

Nächste autonome Beweisaufgaben:

1. Die vier Rankin--Selberg-Logableitungen in (6) mit korrekter Normierung
   zu (1) kombinieren.
2. Einen zitierten expliziten GRH-Fehlerterm mit Paarleiteruniformität
   binden oder `(RS-GRH)` auf die tatsächlich nötige schwächere Form
   präzisieren.
3. CM-, Twist- und Galois-Konjugationsfälle separat klassifizieren.
4. Danach (12) gemeinsam mit dem tatsächlichen Supporthypergraphen testen.

## 8. Verdikt

```text
FORBIDDEN_SET_COMPRESSED_TO_ADDITIVE_LOG_BUDGET;
CONDITIONAL_S_EFFECTIVE_POLYLOG_SEPARATOR_REDUCTION_PROVED;
UNIFORM_RANKIN_SELBURG_GRH_CONTRAST_INPUT_NOT_PROVED;
SUPPORT_RADIUS_GROWTH_ALPHA_BETA_AND_ABC_OPEN
```
