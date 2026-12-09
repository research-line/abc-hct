# K2/abc — skalare Kongruenzideallänge zählt Ausnahmezweige nicht V1

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-09-01, 09:43 CEST
**Gate:** `HCT-CONG-IDEAL-LOCAL-DOMINATION-1`
**Ereignis:** `COUNTEREXAMPLE_TARGET`
**Claim-Grenze:** Widerlegt wird nur die universelle Dominanz der Zahl
außergewöhnlicher generischer Zweige durch die Bewertung/Länge des
standardmäßigen einzelnen, auf den Frey-Faktor projizierten
Kongruenzideals. Kein tatsächliches HCT-Hecke-Gegenbeispiel, kein
Gegenbeispiel zu einem multiplikitätssensitiven Normalisierungs-/Fitting-
Invarianten und kein `LSQG`-, `beta`-, `alpha`-, K2- oder abc-Schluss.

## 1. Primärdefinition

Fong arbeitet in Abschnitt 3 mit einer vollständigen DVR `O`, Uniformisator
`pi`, Quotientenkörper `E`, einer reduzierten endlich-flachen lokalen
`O`-Algebra `T` und einer `O`-Algebrenabbildung `lambda:T->O`. Definition 3.1
setzt

```text
eta_lambda = lambda(Ann_T(ker lambda)).
```

Definition 3.2 und Lemma 3.3 identifizieren dies für `M=T` mit dem
Fittingideal des Kongruenzmoduls `eT/(eT intersect T)`. Definition 4.4 nutzt
dieselbe algebraische Definition für das Hecke-Kongruenzideal. Primärquelle:
Ho Leung Fong, *Adjoint L-functions, congruence ideals, and Selmer groups over
GL_n*, arXiv:2409.14933v4, Abschnitte 3 und 4.2,
<https://arxiv.org/html/2409.14933v4>.

Theorem 4.14 identifiziert unter den dortigen Kohomologie- und
Torsionsfreiheitshypothesen das kohomologische Kongruenzideal mit dem
normalisierten adjungierten Spezialwert. Der Satz liefert keine Aussage,
dass die Bewertung eines einzelnen projizierten Ideals die Anzahl aller
kongruenten generischen Zweige zählt.

## 2. Exakte reduzierte lokale Familie

Für jedes `b>=2` setze

```text
T_b = {(x_0,...,x_{b-1}) in O^b : x_i == x_0 mod pi für i>0},
B_b = O^b,
lambda(x)=x_0.
```

Mit

```text
v_0=(1,...,1),  v_i=pi*e_i  (1<=i<b)
```

ist `T_b` frei vom Rang `b` über `O`. Als Unterring von `O^b` ist es
reduziert. Seine Spezialfaser hat Basis `1,epsilon_1,...,epsilon_{b-1}` mit
`epsilon_i*epsilon_j=0` für alle `i,j`; sie ist daher lokal mit
quadratnulligem maximalem Ideal. Der generische Faser ist `E^b`, besitzt also
genau `b` Koordinatenzweige, und alle Koordinatencharaktere reduzieren modulo
`pi` auf denselben Restcharakter.

Für die erste Projektion gilt

```text
ker(lambda) = direct_sum_{i=1}^{b-1} O*pi*e_i.
```

Ein Element annihiliert diesen Kern genau dann, wenn seine Koordinaten
`1,...,b-1` null sind. Die definierende Kongruenz zwingt dann die erste
Koordinate in `pi O`. Somit

```text
Ann_T_b(ker lambda)=O*pi*e_0,
eta_lambda=(pi),
length_O(O/eta_lambda)=1.
```

Gleichzeitig ist

```text
B_b/T_b ~= (O/pi)^(b-1).
```

Die Normalisierungsquotientenlänge und ihr lokaler Kopf haben daher Dimension
`b-1`; das multiplikitätssensitive Fittingideal besitzt Exponent `b-1`.
Gerade diese Größe zählt die Ausnahmezweige, das einzelne skalare
`eta_lambda` dagegen nicht.

Bereits `b=3` widerlegt die Zielungleichung:

```text
exceptional branches = 2  >  1 = length_O(O/eta_lambda).
```

## 3. Hashgebundene exakte Verifikation

Der vor dem Lauf fixierte Vertrag

`_compute-contracts/K2_HCT_CONG_IDEAL_LOCAL_DOMINATION_COUNTERMODEL_CONTRACT_V1_2026-09-01.json`

hat SHA-256
`9dfb6bd3875009067bd1cd1e6c5ef156dfde34730e5a4e6a53bf13746c2b48c3`.
Er bindet Fongs Definitionen, `pi=5`, die Fälle `b=2,...,8`, PASS-/FAIL-/
STOP-Kriterien sowie Producer und Verifier.

- Producer SHA-256:
  `be9ce3d3ee309fe0b2e9dc3092a265b3dc7e04b2ada0ef79e89513b2736be982`;
- Verifier SHA-256:
  `7a03c38709d3833e50cd9d0c291878f7b50d0844f4e8a4bf10ab5e4759d89b0a`;
- Ergebnis:
  `_results/k2_hct_congruence_ideal_branch_count_countermodel_v1_2026-09-01.json`;
- Ergebnis SHA-256:
  `c5ac10f3d6d3131d0e20c1cf485ae728483adc595eab1d1ef7aeb9ef5fcb6bf6`.

Der Producer meldet `PASS_EXACT_COUNTERMODEL_SUITE` für sieben Fälle; der
erste Gegenfall ist `b=3`. Der getrennte Verifier meldet keine Strukturfehler
und verwirft 7/7 feste Negativmutationen.

## 4. Exakter Widerlegungsumfang

`COUNTEREXAMPLE_TARGET` gilt für die Aussage

```text
b(E,q)-1 <= v_q(eta_Frey,q)
```

allein aus der standardmäßigen skalaren Fong/Hida-Kongruenzidealstruktur.
Nicht widerlegt sind:

- ein produkt- oder determinantenartiges Ideal über alle Ausnahmezweige;
- `Fitt_0(B/T)` oder die lokale Kopfgröße des Normalisierungsquotienten;
- ein zusätzlicher HCT-spezifischer Starrheitssatz, der solche abstrakten
  Mehrzweigordnungen ausschließt;
- Fongs Identifikation des kohomologischen Ideals mit einem adjungierten
  Spezialwert unter seinen Hypothesen.

Der multiplikitätssensitive Reparaturweg fällt lokal mit der bereits bekannten
Normalisierungs-/HSM-Route zusammen. Diese ist mangels realem Away-/New-
Algebrenpaket `BLOCKED_INPUT`; ihre Lockerungsrunde ist verbraucht und wird
nicht wiederholt.

## 5. Vollständiges Reranking und Sprung

1. **`HCT-SAME-LEVEL-RIGIDITY-1` — neuer Rang 1:** direkt prüfen, ob die
   tatsächliche Frey-lokalisierte Same-Level-/New-/Lokaltyp-Hecke-Algebra die
   abstrakte Mehrzweigfamilie durch HCT-spezifische Arithmetik ausschließt
   oder ihren gesamten Ausnahmeorbitgrad sublogarithmisch begrenzt.
2. **`HCT-MULTI-CONGRUENCE-FITTING-1` — Rang 2:**
   `Fitt_0(B/T)` zählt lokal richtig, benötigt aber gerade die blockierte
   Normalisierung/HSM-Datenkette und einen neuen familienuniformen Normsatz.
3. **`GRH-ORBIT-DEGREE-1` — Rang 3, konditional:** der bekannte bedingte
   Beta-Weg bleibt korrekt, sein HCT-spezifischer Orbitgradinput ist offen.
4. **Skalares `HCT-CONG-IDEAL-LOCAL-DOMINATION-1` — widerlegt:** nur mit
   einer nachgewiesenen zusätzlichen HCT-Starrheitshypothese neu formulierbar.
5. **`GRH-LOCALIZED-DIFFERENCE-HEIGHT-1` — `TERMINAL_METHOD`.**
6. **LSQG/HSM/Vollfaser — `BLOCKED_INPUT`:** keine zweite unveränderte
   Lockerungsrunde.

**NEXT_GATE:** `HCT-SAME-LEVEL-RIGIDITY-PRIMARY-1`: In Primärquellen nur einen
Satz akzeptieren, der unter dem tatsächlichen Gewicht-2-Same-Level-/New-/
Atkin–Lehner-/Frey-Resttyp die Anzahl oder Gesamtheit der Grade aller
charakteristisch-nulligen Ausnahmezweige nach oben beschränkt; bloße
Existenz-, Multiplicity-One- oder Kongruenzidealaussagen reichen nicht.
**JUMP_IF:** ein zielkompatibles modulares Gegenbeispiel widerlegt diese
Starrheit, die einmalige Quellen-/Ideenlockerung liefert keinen prüfbaren
Satz, oder neue Evidenz macht den multiplikitätssensitiven Fittingweg
aussichtsreicher.
**GLOBAL_GOAL:** aktiv.

Marker: `FORSCHER-RH-HMG-ADJ3-ABC-CONGIDEAL-COUNTERMODEL-20260901T0943CEST`
