# K2: Partitionsoptimierte Majorante auf Ausnahmezweigträgern

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 21:03 CEST
**Status:** MITGLIEDSWEISE PARTITIONSMAJORANTE BEWIESEN / UNIFORMES
PARTITIONSWACHSTUM OFFEN
**Claim-Grenze:** Kein α-, β-, FAQS-, JBOUND-, CR-2b-b-, L3- oder
abc-Beweis. Kein Build, Upload, Release oder Registerbooking.

## 0. Quellbindung und unabhängiger Audit

Kanonischer Ausgangspunkt ist die lokale Vorgängernotiz

```text
K2_Q_LOCAL_EXCEPTIONAL_SLICE_CHARACTERISTIC_DERIVATIVE_GATE_V1_2026-08-22.md
SHA-256 ab704f4fd4bcceae34d6eeca2cab25fb957393d516e4f7554e3551b1544a3138
```

sowie das zweisprachige Quellenpaar v0.20:

```text
K2_Bridge_Obligations_v0_en.tex
SHA-256 f7e5dc84df4c5a87060c979bc922796ca8369dcb1079db50903f24b8097519ff

K2_Bridge_Obligations_v0_ger.tex
SHA-256 1f93961fa101c98e0a1385db802c640247f4e7ba73bc408c344eba476ec59c2e
```

independent-review-pass prüfte das Argument auf Nutzerwunsch direkt als
`independent-review-pass`, strikt lesend und ohne Tools, Websuche, Subagenten, Writes,
Builds oder numerische Läufe. Sitzung:
`609f1d06-31e7-474f-9146-9223a1af7e10`. Das Rohverdikt lautete
`PASS_WITH_REPAIR`. Eingearbeitet sind der Absolutbetrag der
Charakteristikableitung, die gemeinsame gute Primzahlmenge aller
Same-Level-Faktoren, die Ganzheit der Hecke-Eigenwerte, der
Nichtleerheitsrand und der Abgleich mit beiden Vorgängermajoranten.

## 1. Blöcke und ihre tatsächlichen Zweigträger

Fixiere `tau` und `E in F_tau`. Die Menge `Q=Q_tau(E)` ist endlich. Für
`Q` nichtleer sei `P` eine Partition in nichtleere Blöcke `B`. Definiere

```text
O_B := union_(q in B) O_br(E,q),
r_B := sum_([g] in O_B)[K_g:Q] >= 1.                (1)
```

Ein Orbit, der Zweige über mehreren Primzahlen desselben Blocks trägt, wird
in `r_B` genau einmal gezählt. Die verschiedenen Primstellen `lambda|q`
desselben Koeffizientenkörpers werden dagegen später vollständig in der
Normbewertung gezählt.

Alle Formen der ausgewählten Standard-Frey--HCT-Zelle liegen im selben
Gewicht-2-Same-Level-Block. Daher bedeutet

```text
ell does not divide N_E * product_(q in B) q          (2)
```

gleichzeitig: `ell` ist für den Frey-Faktor und jeden Zweigformfaktor gut,
und `ell` vermeidet jede Restcharakteristik des Blocks. Dies ist genau die
Trägermenge, auf der alle im Block benötigten Away-Hecke-Kongruenzen gelten.
Primzahlen aus `Q\B` müssen für die Blockteilbarkeit nicht entfernt werden.

Für jede nicht-freysche Einbettung `sigma` der Faktoren aus `O_B` sei
`ell_(sigma,B)^(1)` der erste Trenner in der Menge (2), und

```text
Xi_B := max_(sigma != theta_0) ell_(sigma,B)^(1).     (3)
```

Starke Multiplizität eins macht jeden dieser Ersttrenner endlich.

## 2. Bildorder und blockweiser Trenner

Projiziere die feste integrale Away-Hecke-Order auf den rationalen
Frey-Faktor und genau die Koeffizientenkörper aus `O_B`:

```text
T_B := image(T_E -> Q x product_([g] in O_B) K_g).  (4)
```

Das Bild ist ein endlicher torsionsfreier und damit freier `Z`-Modul.
Tensorieren mit `Q` gibt die volle projizierte generische Faser, also

```text
T_B tensor Q = Q x product_([g] in O_B) K_g,
rank_Z T_B = 1+r_B.                                 (5)
```

Die Vereinigung der in (3) gewählten Primzahlen hat höchstens `r_B`
Elemente. Jede Kollision mit der Frey-Einbettung schneidet im
Koeffizientengitter `{0,...,r_B}^|S_B|` eine echte Hyperebene aus. Höchstens
`r_B` solche Hyperebenen enthalten zusammen strikt weniger als
`(r_B+1)^|S_B|` Punkte. Es gibt daher ganzzahlige Koeffizienten
`0<=c_ell<=r_B`, so dass

```text
Theta_B := sum_(ell in S_B)c_ell T_ell             (6)
```

die Frey-Einbettung von jeder anderen Einbettung der Bildorder trennt.

## 3. Eine Charakteristikableitung für den ganzen Block

Sei `P_B(X)` das charakteristische Polynom der Multiplikation mit
`Theta_B` auf `T_B` und `t_B=theta_0(Theta_B) in Z`. Setze ausdrücklich

```text
D_B := |P_B'(t_B)|
     = product_(sigma != theta_0)
       |t_B-sigma(Theta_B)| in Z_(>0).              (7)
```

Die Ganzheit folgt daraus, dass `Theta_B` in der integralen Hecke-Order liegt
und alle Hecke-Eigenwerte ganz-algebraisch sind. Der Absolutbetrag ist nötig;
das vorzeichenbehaftete Produkt muss nicht positiv sein.

Für jedes `q in B` und jedes passende Zweigpaar `([g],lambda|q)` liegt
`Theta_B(g)-t_B` wegen (2) in `lambda`. Sämtliche übrigen
`lambda'`-Bewertungen eines ganz-algebraischen Hecke-Werts sind
nichtnegativ. Die Normformel ergibt daher ohne Doppelzählung

```text
v_q(D_B)
 >= sum_(([g],lambda|q) branch) f_lambda
 = w_E(q) >= b(E,q)-1.                              (8)
```

Da `q in Q` genau einen nichtleeren Ausnahmezweigträger bedeutet, gilt
`b(E,q)>=2`, also `w_E(q)>=1` und `O_br(E,q)` ist nichtleer. Weil die
Primzahlen eines Blocks verschieden sind, folgt gleichzeitig

```text
product_(q in B) q^w_E(q) divides D_B.              (9)
```

## 4. Höhe und Blockmassenabschätzung

Delignes Schranke gilt für jede archimedische Einbettung der
Gewicht-2-Neuformfaktoren. Mit `|S_B|<=r_B`, `c_ell<=r_B` und
`ell<=Xi_B` folgt

```text
|t_B-sigma(Theta_B)| <= 4 r_B^2 sqrt(Xi_B),
D_B <= [4 r_B^2 sqrt(Xi_B)]^r_B.                   (10)
```

Aus `b(E,q)<=2w_E(q)` und (8) folgt

```text
sum_(q in B)b(E,q)log q
 <= 2sum_(q in B)v_q(D_B)log q
 <= 2log D_B
 <= 2r_B log(4r_B^2 sqrt(Xi_B)).                   (11)
```

## 5. Minimum über alle Partitionen

Für jede Partition `P` setze

```text
U_E(P)
 := 2 sum_(B in P) r_B log(4r_B^2 sqrt(Xi_B)).     (12)
```

Dann gilt für jede Partition und damit auch für ihr endliches Minimum

```text
Mass_E := sum_(q in Q)b(E,q)log q
 <= U_E(P),

Mass_E <= U_E^part := min_P U_E(P).                (13)
```

Für `Q=emptyset` wird die leere Partition zugelassen und
`U_E^part=0` gesetzt.

Die Extrempartitionen binden (13) direkt an die Vorgänger:

1. Die Singletonpartition verwendet exakt `O_br(E,q)`, den Träger
   `ell not dividing N_Eq` und dieselbe Kostenfunktion wie die primlokale
   Vorgängernotiz. Ihr Wert ist genau `U_E^loc`.
2. Die Einblockpartition entfernt exakt die ganze Menge `Q`, wie die
   Vollzellenroute mit Radius `Xi_E`. Ihr Orbitträger ist eine Teilmenge
   aller Nicht-Frey-Faktoren; somit `r_B<=d_E-1` und `Xi_B<=Xi_E`.
   Da `2r log(4r^2 sqrt(Xi))` für `r>=1`, `Xi>=2` in beiden Variablen
   wächst, ist ihr Wert höchstens die frühere Vollzellenmajorante.

Damit ist `U_E^part` nie schlechter als eine der beiden expliziten
Vorgängermajoranten. Dies ist eine Aussage über Obergrenzen, nicht über die
tatsächliche Größe von `Mass_E`.

## 6. Exaktes partitionsabhängiges Wachstumsgate

Entlang einer Familie mit `N_E->infinity` gilt

```text
U_E^part=o(log N_E)                                (14)
```

genau dann, wenn es eine Folge von Partitionen `P_E` gibt, für die

```text
(PDIM) sum_(B in P_E) r_B log(2+r_B)=o(log N_E),
(PRAD) sum_(B in P_E) r_B log Xi_B=o(log N_E).    (15)
```

Für die Hinrichtung wähle eine minimierende Partition. Die
Nichtnegativität der Summanden und
`log(2+r)<=log(4r^2)` sowie
`r log Xi<=2r log(4r^2 sqrt(Xi))` zeigen (15). Für die Rückrichtung
zerfällt (12) in einen konstanten, einen `r_B log r_B`- und einen
`r_B log Xi_B`-Term; `log(2+r_B)` kontrolliert die ersten beiden mit
absoluten Konstanten.

Wegen (13) sind (15) hinreichend für `beta`. Sie sind weder als notwendig
für `beta` bewiesen noch für die konkrete HCT-Familie verifiziert.

## 7. Fortschritt und Restpflicht

```text
Partition der Ausnahmeprimzahlen
 -> Vereinigung der tatsächlich zweigtragenden Felder pro Block
 -> eine Bildorder und Charakteristikableitung pro Block
 -> gleichzeitige Blockteilbarkeit
 -> Minimum der Grad-/Radiuskosten.
```

Offen bleibt eine familienuniforme Wahl von Partitionen mit (PDIM) und
(PRAD). Insbesondere liefert die mitgliedsweise Existenz der Ersttrenner
keine uniforme Schranke für ihre Lage.

## 8. Verdikt

```text
BLOCK_IMAGE_ORDERS_AND_SIMULTANEOUS_DIVISIBILITY_PROVED;
PARTITION_MAJORANT_PROVED_MEMBERWISE;
PARTITION_MINIMUM_NO_WORSE_THAN_SINGLETON_AND_FULL_CELL_ROUTES;
PDIM_PLUS_PRAD_EXACT_FOR_EXPLICIT_PARTITION_MAJORANT;
UNIFORM_PARTITION_DEGREE_AND_SEPARATOR_GROWTH_OPEN;
ALPHA_BETA_AND_ABC_OPEN
```
