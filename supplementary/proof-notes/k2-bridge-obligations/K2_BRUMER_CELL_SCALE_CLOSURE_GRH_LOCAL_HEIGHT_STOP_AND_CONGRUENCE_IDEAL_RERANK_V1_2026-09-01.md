# K2 — Brumer-Zellenskala, GRH-Höhenstopp und Kongruenzideal-Reranking V1

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-09-01, 08:25 CEST
**Status:** Brumer-Skalenhülle `PROVED_CONDITIONAL_TRANSFER`;
`GRH-ORBIT-DEGREE-1` = `BLOCKED_THEOREM_INPUT`;
`GRH-LOCALIZED-DIFFERENCE-HEIGHT-1` = `TERMINAL_METHOD`
**Claim-Grenze:** Weder `LSQG`, `beta`, `alpha`, K2 noch abc ist bewiesen.
Geschlossen wird nur die Zusatzhülle für den bereits bedingten Transfer
`beta => alpha`; die lokale Höhenmethode wird als Methode beendet, nicht die
abc-Mathematik.

## 1. Brumer schließt die Zell-/Leiterskalenhülle

Für den Atkin–Lehner-Neuteil `A_chi(N)=e_chi J_0^new(N)` beweist Brumer,
*The rank of J_0(N)*, Astérisque 228 (1995), Lemma 3.9,

```text
|dim A_chi(N) - phi_chi(N)/(12 |W(N)|)|
  <= c_2 sigma_0(N)^3 N^(1/2) log^2(4N),

c_4 phi(N) <= phi_chi(N) <= c_5 phi(N).
```

Auf Druckseite 52 folgt uniform in jedem Charakter `chi`: Für jedes
`epsilon>0` und alle hinreichend großen `N` gilt

```text
dim A_chi(N) > N^(1-epsilon)/4.                       (B)
```

Primärquelle:
<https://www.numdam.org/item/AST_1995__228__41_0/>, Druckseiten 50 und 52.

Der Standard-Frey-HCT-Vertrag wählt im Gewicht-2-Neuraum des tatsächlichen
Levels `N_E` das Neu-/Same-Level-Label, alle `U_p`-Werte an `p|N_E` und die
verwendeten Atkin–Lehner-Zeichen. Für trivialen Nebentypus gilt nach der
Atkin–Lehner-Neuformtheorie:

- bei `p||N`, `a_p=-w_p` in Gewicht 2;
- bei `p^2|N`, `a_p=0`.

Die `U_p`-Daten verfeinern daher keine vollständige
Atkin–Lehner-Charakterzelle. Werden nur einige Atkin–Lehner-Zeichen
festgelegt, ist die gewählte nichtleere Vertragszelle eine direkte Summe der
kompatiblen vollständigen Charakterräume. Somit gilt für
`d_E=d_cell(E,tau)` ebenfalls (B), uniform in `E` und der festen zulässigen
Typregel `tau`. Primärquelle für die ramifizierten Neuformkoeffizienten:
A. O. L. Atkin und J. Lehner, *Hecke operators on Gamma_0(m)*,
Theorem 3, <https://doi.org/10.1007/BF01359701>.

Mit `epsilon=1/2` folgt

```text
log d_E >= (1/2) log N_E - log 4,
log(2+log N_E)/log d_E -> 0.                         (S)
```

Für festes `Y` ist

```text
D_tau(Y)=sup{d_E : N_E<=Y}<infinity,
```

weil nur endlich viele ganzzahlige Level auftreten und jeder Neuraum
endlichdimensional ist. Die in
`K2_UNIFORM_CONDUCTOR_CELL_ENVELOPE_AND_EXCESS_GATE_V1_2026-08-22.md`
definierte Hülle

```text
r_tau(X)=sup_{d_E>=X} log(2+log N_E)/log d_E
```

erfüllt daher `r_tau(X)->0`: Wähle zuerst `Y` uniform nach (S), dann
`X>D_tau(Y)`. Die bereits bewiesene Transferproposition liefert für jede
feste zulässige Standard-Frey-HCT-Typregel exakt

```text
beta => alpha.                                       (T)
```

Das beweist weder `beta` noch `alpha`. Der am 24.08. widerlegte alte Satz 8a
über eine Obergrenze für Ausnahmeprimträger wird nicht verwendet; (B) ist
eine Untergrenze für die tatsächliche Atkin–Lehner-Zellendimension.

## 2. GRH-Orbitgrad bleibt ein offener Familieninput

Der vorhandene bedingte Satz bleibt korrekt:

```text
relevante Rankin–Selberg-GRHs
+ r_Q log(3+log N_E)=o(log N_E)
=> Mass_E=o(log N_E)
=> beta.
```

`r_Q` ist der gesamte globale Koeffizientenkörpergrad der Vereinigung der
tatsächlich außergewöhnlichen Orbits, ohne Doppelzählung. Weder Orbitanzahl
noch lokaler Restklassengrad darf dafür eingesetzt werden. Aus dem
Zellvertrag folgt nur `r_Q<=d_E-1`; das ist für das sublogarithmische Gate
unbrauchbar. Die geprüften allgemeinen Dimensions-, Plancherel- und
Koeffizientenkörpersätze liefern keine HCT-spezifische obere Schranke.

Große Koeffizientenkörper aus Kongruenzen zeigen vielmehr die Gefahr, sind
aber wegen Level-Lowering oder Leiterverlust keine HCT-Same-Level-
Gegenbeispiele. Beispiele:

- Dieulefait–Jiménez-Urroz–Ribet,
  <https://arxiv.org/abs/1111.5592>;
- Freitas–Gawron, <https://arxiv.org/abs/2603.29468>.

Status: `OPEN_FAMILY_OBLIGATION / BLOCKED_THEOREM_INPUT`, nicht widerlegt.
Der algebraische Stresstest
`_scripts/verify_k2_grh_orbit_degree_stress_v1.py` hat SHA-256
`23e911a06ae818fc5818669001ae958969f77f5461ece72cce63dc250a8643d5`
und meldet nur `PASS_ALGEBRAIC_STRESS_TEST_ONLY`.

## 3. Lokalisierte Differenzhöhe ist als Methode terminal

Für einen tatsächlichen Hecke-Unterschied

```text
alpha=a_p(g)-a_p(f_E) in lambda^n, lambda|q,
```

geben Produktformel und Deligne-Höhe lediglich

```text
q^(f_lambda n) | |N_{K_g/Q}(alpha)|,
|N_{K_g/Q}(alpha)| <= (4 sqrt(p))^[K_g:Q],
```

also

```text
f_lambda n log q <= [K_g:Q] log(4 sqrt(p)).           (H)
```

Der globale Grad ist nicht durch lokalen Grad eins ersetzbar. Ein exaktes
total reelles Gegenmodell ist für ungerades `d`

```text
C_d(X)=2*6^d*T_d(X/12),
F_{d,q,n}(X)=C_d(X)+2q^n,
```

mit ungerader Primzahl `q` und `q` teilt `6d` nicht sowie `q^n<6^d`.
Dann gilt gleichzeitig:

1. `F` ist Eisenstein bei 2 und irreduzibel vom Grad `d`;
2. alle `d` Nullstellen sind reell und liegen in `(-12,12)`;
3. `F(0)=2q^n` und `F'(0)=±d6^(d-1)` ist eine `q`-Einheit;
4. Hensel liefert eine Stelle `lambda|q` mit lokalem Grad eins und für die
   entsprechende Nullstelle `theta` exakt `v_lambda(theta)=n`.

Bei `q=5, n=d` wächst die Kongruenztiefe trotz fester House-Schranke 12
beliebig. Bei `n=1` kann bei derselben House-Schranke die erste
Kongruenzprimzahl beliebig groß werden. Das kleinste Beispiel ist

```text
F_{3,5,3}(X)=X^3-108X+250.
```

Auch die monogene Hecke-ähnliche Order

```text
T_d=Z[(0,theta)] in Q x Q(theta)
```

hat genau einen rationalen und einen außergewöhnlichen generischen Zweig,
die modulo `(q,(0,theta))` kollidieren. Ihre Diskriminante enthält wegen

```text
disc(XF)=disc(F) Res(X,F)^2=disc(F)F(0)^2
```

bereits mindestens `q^(2n)`. Ein unkontrollierter Differenten-,
Diskriminanten- oder Indexterm bezahlt somit gerade die gesuchte
Kongruenzlänge.

Der kanonische Test
`_scripts/verify_k2_grh_localized_difference_height_no_go_v1.py` hat
SHA-256
`8e4927c5c76357355725abb690dad6f475731c16c83fbfa0dba642b46c16103e`;
`py_compile` und der Modelllauf bestehen. Das Ergebnis liegt unter
`_results/k2_grh_localized_difference_height_no_go_verify_2026-09-01.json`.

Verdikt: `TERMINAL_METHOD`. Der globale GRH-/Idealnormweg ist damit nicht
widerlegt, benötigt aber einen neuen familienabhängigen Kongruenzideal- oder
Adjoint-L-Satz.

## 4. Neue Rang-1-Route: Kongruenzideal und adjungierter L-Wert

Fong identifiziert unter cohomologischen, Dualitäts- und
Torsionsfreiheitshypothesen das Kongruenzideal mit einem normalisierten
adjungierten Spezialwert; ein positiver p-adischer Wert erzeugt unter
weiteren Hypothesen kongruente Hecke-Systeme. Siehe Theorem 4.14 und
Corollary 4.17 in H. L. Fong,
<https://arxiv.org/html/2409.14933v4>.

Diese Sätze liefern keine familienuniforme obere Schranke für die
q-adische Bewertung. Der kleinste hinreichende neue Satz wäre

```text
HCT-CONG-IDEAL-SUBLOG:
sum_{q in Q_tau(E)} b(E,q) log q
 <= C log N_Z(eta_E^exc)
 = o(log N_E),
```

wobei `eta_E^exc` das auf den rationalen Frey-Faktor projizierte
Kongruenzideal ist und nur tatsächliche gleichstufige HCT-
Ausnahmeverzweigungen erfasst. Zu beweisen sind getrennt:

1. seine lokalen Längen dominieren die tatsächliche Zweigzahl ohne
   HSM-/Vollfaserannahme;
2. seine Norm beziehungsweise der normalisierte adjungierte L-Wert ist
   einschließlich Perioden-, Torsions- und Indexfaktoren `N_E^o(1)`.

## 5. Aktualisiertes Ranking

1. **`HCT-CONGRUENCE-IDEAL-ADJOINT-1` — Rang 1:** rationales
   Frey-Kongruenzideal exakt definieren und die lokale
   Zweigzahl-Dominanz vor jeder asymptotischen L-Wert-Frage prüfen.
2. **`HCT-SAME-LEVEL-RIGIDITY-1` — Rang 2:** direkte Kontrolle des
   tatsächlichen gleichstufigen Ausnahmeorbitgrads.
3. **`GRH-ORBIT-DEGREE-1` — Rang 3, konditional:** korrekter Satz, aber
   offener Familieninput.
4. **`GRH-LOCALIZED-DIFFERENCE-HEIGHT-1` — `TERMINAL_METHOD`.**
5. **LSQG/HSM/Vollfaser — `BLOCKED_INPUT`, keine erneute Lockerung:** das
   reale Reyssat/q3863-Paket fehlt weiterhin.

Die Skalenpflicht für `beta=>alpha` ist geschlossen und keine aktive
Beweisroute mehr. `GLOBAL_GOAL` bleibt aktiv.

Marker: `FORSCHER-RH-HMG-ADJ2-ABC-BRUMER-CONGIDEAL-20260901T0825CEST`
