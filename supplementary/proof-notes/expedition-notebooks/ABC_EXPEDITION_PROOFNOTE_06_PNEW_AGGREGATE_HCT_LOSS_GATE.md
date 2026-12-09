# BEWEISNOTIZ (Teil 6) — PNEW-Aggregat und HCT-Verlustgate

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Companion Atlas Concept DOI: `10.5281/zenodo.21916900` (v2.1 Record `24978074`)
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **Frische aktive Fassung gemäß Cut-and-Clue-Regel.** Direkter Vorläufer:
> `ABC_EXPEDITION_PROOFNOTE_05_UGC_HOLDOUTS_FREY_UNIFORMITY.md`.
> Teil 5 enthält die vollständige Ableitung durch `PNEW‑ALLOC‑D` und
> `PNEW‑AGG‑HCT‑Q0`. Einzelrechnungen bleiben in `_proof-notes/`; diese
> Datei führt ab Tomograph v49 nur Wasserlinie, neue Kernergebnisse und
> nächste Gates.

## Aktuelle Wasserlinie — Tomograph v68

- Kein `abc`-Beweis und kein Upload-Claim.
- DAG v8 bleibt unverändert: 27 Knoten, 73 Kanten, neun Views und 35
  gebundene DAG-Eingaben. Registry v68 ist mit 22 Sachchecks und 29
  adversarialen Mutationen grün. Sie bewahrt v67 vollständig und bindet
  zusätzlich das präregistrierte lokale Typ-C-Zertifikat für `2064/5`.
- Das präregistrierte Multi-Prim-GCD-Lemma ersetzt einen einzelnen
  Separatorwert durch
  `G_i(S,q)=gcd_(ell∈S,ell∤Nq)|Norm(a_ell(g_i)-a_ell(E))|` und gibt
  `L_pair(S,q)≤sum_i v_q(G_i(S,q))`. Der zwingende Selbstprimschutz
  `ell≠q` und die Monotonie unter Panelerweiterung sind theorem-level.
  Alle 41 Zellen wurden exakt in quadratfrei zertifizierte Galoisorbits
  zerlegt; es gibt null voll unteridentifizierte Fälle.
- Vier selbstprimensichere Spektren überleben:
  `231/5`, `645/11`, `494/17`, `2064/5`, jeweils mit
  Längenobergrenze eins. Damit fallen universelles Odd-Unit-Verschwinden
  und der Holdout-Kompressionstest in genau diesen vier Fällen. Die
  präregistrierten casewise und totalen Leiterhüllen bestehen endlich
  `41/41`, sind aber kein uniformer Satz.
- Jedes aktive `q` teilt den Frey-Modulargrad mit derselben Bewertung;
  `40/41` vollständige `q≥5`-Supports stimmen exakt. Der einzige
  Modulargrad-only-Faktor ist `8592/5`. Seine mod-5-Kernel sind
  `full/new/old=2/1/2`; in gemeinsamen Ambientkoordinaten liegen die
  Schnitte bei `1/2/1`. Der Zusatzträger ist daher exakt altlevelgetragen.
  Multi-Prim-DMASS bleibt Supporttomographie, ist als eigenständige
  uniforme Obergrenze jedoch zirkularitätsgesperrt.
- Der präregistrierte `PNEW-ACTIVE-K1U-Q5`-Audit berechnet für `231/5`
  und `2064/5` sämtliche Voll-/Kuspidaloperatoren bis zu den Sturmgrenzen
  64 beziehungsweise 704. Beide kuspidalen Primärräume sind exakt
  zweidimensional mit Algebra `F_5[t]/(t²)`, Maximalideal-dimension eins
  und Quadrat null. Gute Generatoren sind `T_2-a_2` beziehungsweise
  `T_7-a_7`; es gelten `T_5-a_5=4(T_2-a_2)` und
  `T_5-a_5=T_7-a_7`.
- `231a2/5` schließt theorem-level als Wiles-`Se_A`-Quelle: Restbild
  `GL_2(F_5)`, Typ `(A)` bei `3,7,11`, residualer Leiter 231 und
  `R_D≅T_D`. Der präregistrierte `I10STAR-2LOC`-Audit schließt nun auch
  `2064n2/5`: Der `-1`-Twist ist split-multiplikativ `I_6` mit
  Tate-Bewertung 6; skalare Twists ändern `Ad⁰` nicht. Beide Fixräume
  `H⁰(Q_2,Ad⁰)` und `H⁰(Q_2,Ad⁰(1))` sind null, daher folgt aus lokaler
  Dualität und Euler-Charakteristik `H¹(Q_2,Ad⁰)=0`. Somit gilt Typ `(C)`
  bei 2, Typ `(A)` bei 3 und 43, residualer Leiter 2064 und `R_D≅T_D`
  im `Se_CAA`-Stratum. Alle vier Survivor besitzen jetzt Quellen, aber in
  zwei Strata; der Einstratum-Shortcut bleibt getötet.
- Drei getrennt und ergebnisblind eingefrorene Frey-Familien liefern nun
  `37/37` exakte QQ-Cutter sowie `37/37` identische Cutter modulo 5077,
  ohne Guard-Fehler oder Survivor. R3 hebt Leiter und Cuspidaldimension
  strikt über R1/R2; die exakten Vorzeichenzellen bleiben dennoch höchstens
  sechsdimensional. Von 21 nichttrivialen Zellen isoliert in 20 Fällen die
  erste zulässige Listenprimstelle; nur `N=528` benötigt `T_5` gefolgt von
  `T_7`. Die endliche empirische Primobergrenze ist 11.
- Die mechanismisch ausgewählte CHAR0CUTTER-R4 öffnet nun genau diesen
  Zellwachstumstest. Unter 507 zulässigen primitiven Tripeln auf 354
  Leitern wurden vor jedem Hecke-Ausgang die vier größten rationalen
  Same-Sign-Multiplizitäten eingefroren. Der Atkin–Lehner-Projektor-Lift
  liefert die exakten Zellgrößen `21,6,6,7`; damit ist das R1–R3-Maximum 6
  als strukturelle Schranke widerlegt.
- Trotzdem schneiden die exakten Hecke-Profile
  `21→3→1`, `6→2→1`, `6→1` und `7→2→1` alle vier Frey-Linien spätestens
  bei Primstelle 11 aus. Insgesamt sind damit `41/41` eingefrorene
  Charakteristik‑0-Cutter geschlossen, ohne Survivor. Der Familiengate
  pivotiert von „uniform kleine Zelle“ zu `RAPID-SEPARATION-HEIGHT`:
  kontrollierter Ranggewinn und Koeffizientenhöhe kleiner Hecke-Operatoren.
  Dieser Befund bleibt derselbe Kanal und trägt Evidenzgewicht null.
- Der präregistrierte 41-Fälle-DMASS-Audit falsifiziert zwei rohe
  Mechanismen: `N=528` widerlegt „der erste gute Prime entfernt mindestens
  die halbe Begleitdimension“, und `N=8592` widerlegt die direkte Hülle
  `W≤2log N+log16` mit `W/log N=4,87457`. Die Zweiprim-Tail-Diagnostik
  überlebt retrospektiv, ist aber kein uniformer Satz.
- Theorem-level gilt jetzt das Grad-Screening
  `d_i log(4sqrt(p_i))<log q ⇒ L_i=0` und blockweise
  `sum_(i∈B_p)L_i≤v_q(det((T_p-a_p(f_E))|B_p))`. Für `q=3863` schließen
  Gradgrenzen 35 der 41 Fälle; die sechs exakten Restdeterminanten bei
  `435,494,561,645,1632,8592` sind `3863`-adische Einheiten. Damit ist die
  feste 41-Fälle-Familie für diesen Prime inaktiv. Das ist keine Uniformität
  in `q` oder `N`.
- Der Cremona-Quotient `Q_W` kann nicht zum Vollsupport-Gitter hochgestuft
  werden: Der volle lokale Hecke-Faktor besitzt wegen
  `3863|deg(phi_E)` mindestens zwei Charakteristik‑0-Zweige, während das
  doppelte Gate-2-Zertifikat `Q_W` generisch exakt auf die Frey-Linie
  reduziert. `QW‑FULLSUPPORT‑NOGO` ist damit negativ geschlossen.
- Der direkte Vollgitterweg entscheidet die Einzelinstanz ohne
  Witness-Matrix: Die perfekte Hecke-/q-Entwicklungs-Paarung, ARS
  Theorem 2.2 und `v_3863(deg(phi_E))=1` liefern
  `J_E=(3863)` und `Psi_lambda_E(M_E^+)≅F_3863`.
- Camporino–Pacetti-Level-Raising liefert für jede Tiefe `n` eine
  verschiedene kongruente Neuform mit endlichem neuen Steinberg-Träger.
  Für große `n` ist dieser Träger nicht leer, und jede Hilfsprimstelle zahlt
  nach Level-Raising plus Hasse mindestens `r≥3863^n/4`.
  `JBOUND-AUXPAY` ist geschlossen; eine trägerblinde lokale Wiles-Schranke
  ist negativ geschlossen.
- Sturm-Hecke-Erzeugung, Deligne, endliche Hyperflächenvermeidung und das
  Zweig-Sandwich liefern als sichere Baseline modulargradfrei
  `L_new log q≤D log(4DB²)`. Volle Restleiterhöhe bindet an den drei
  ungeraden schlechten Primstellen die Steinberg-Vorzeichen; bei `2^5`
  erzwingen trivialer Zentralcharakter und ungerader Leiterexponent einen
  superkuspidalen Faktor, dessen Vorzeichen durch Vignéras'
  ε-Faktor-Kongruenz gebunden ist. Alle positiv tiefen Begleitorbits liegen
  daher in einer Atkin–Lehner-Zelle. Der exakte Frey-Signvektor `(+,-,-,+)`
  liegt nach der offiziellen LMFDB-Bitkonvention in Zelle 6 mit Dimension
  288. Damit gelten `D≤287` und `L_new≤1033` statt der sicheren v59-Werte
  306/1104 und zuvor 4751/18718. Nach einem gegebenen exakten Cutter ist
  die Höhenkontrolle jetzt wesentlich schärfer: Wählt man für jeden
  Begleitorbit seinen ersten Separator `p_i`, so gilt theorem-level
  `L_new log q≤sum_i d_i log(4sqrt(p_i))`, also profilfrei
  `L_new log q≤D log(4sqrt(p_max))`. Sturm, Hyperflächenvermeidung und der
  zusätzliche Faktor `log D` entfallen in dieser Stufe vollständig.
- Die wachsende Hypersurface-Familie
  `A_(m,n)=O[x]/∏_(j=0)^(m−1)(x−jπ^n)` ist endlich frei, generisch reduziert,
  CI und Gorenstein, hat feste Atkin–Lehner-Skalare und residual genau eine
  Eigenlinie, aber `m` Charakteristik‑0-Zweige sowie Kongruenzlänge
  `n(m−1)+v_π((m−1)!)`. Residuales `qdim=1`, Socle-Dimension eins und der
  Witness-Quotient `Q_W` liefern daher keine Orbit- oder Tiefenschranke.
  `ORBITREPEL‑RESIDUALCUTTER‑NOGO` ist negativ geschlossen. Für
  `ORBITREPEL‑CHAR0CUTTER / CR‑2b‑b‑PNEW‑SAMELOCAL‑CHAR0CUTTER` ist jetzt
  auch der Vollzellen-Backend-/Base-Change-Preflight geschlossen: Am
  Kontrolllevel `109` reproduzieren `r=1009,1013,5077` exakt das Profil
  `8→5→1`; Matrix- und Elementbackend, Cache, Hash-Checkpoint, Resume und
  nativer Sage-Wrapper sind grün. Zusätzlich ist derselbe Matrix-/Elementweg
  direkt über `F_3863` mit `8→5→1` kalibriert. Auf dem Mac sind nun zuerst
  die Zielzelle und der direkte `F_3863`-Kernel eingereiht (Prioritäten
  42/43), danach die bisherigen `r=5077`-Rangliftstufen (44/45). Ein
  `r=5077`-Rang‑287-Zertifikat würde konditional `L_new≤107` liefern; beide
  Produktionsresultate sind weiterhin unberechnet. Die uniforme Lücke ist
  jetzt präziser die `q`-aktive Separator-Determinantenmasse, nicht die rohe
  Zellgröße allein.
- `UGC‑MD1‑A/O/NR/LΣ/LB0`, `PNEW‑2LOC`, `PNEW‑DEPTH-v2`,
  `PNEW‑ALLOC‑D` und `PNEW‑AGG‑HCT‑Q0` sind geschlossen. Zusätzlich ist
  `PNEW‑AGG‑HCT‑LOSS‑J/NF` konditional unter den exakten Hypothesen von
  IKM Satz 3.5 geschlossen.
- Zwei outcome-blind eingefrorene, carrier-freie `q=5`-Zeugen besitzen
  aggregiert `L_old=0,L_new=L_total=2`. Sie liegen auf verschiedenen
  Stützen und tragen kein Replikations-, Häufigkeits- oder
  Uniformitätsgewicht.
- Ihre zwölf eingefrorenen mod‑5-Hecke-Fingerprints unterscheiden sich an
  zehn guten Primzahlen. Damit ist ein gemeinsames residuales
  Hecke-Eigensystem ausgeschlossen; ein gemeinsamer lokaler
  `q=5`-/Typ‑`III`-Mechanismus bleibt möglich.
- Die Zweigdichotomie ist scharf:

  ```text
  max_i L_i <= L_new <= sum_i L_i.
  ```

  Bei `L_new=2` trägt entweder ein Zweig Tiefe zwei oder mindestens zwei
  Zweige tragen positive Tiefe. Beide Fälle treten in reduzierten
  Ordnungen auf; individuelle Charakteristik‑0-Allokation bleibt offen.
- Für jeden augmentationskompatiblen Aggregate-HCT-Quotienten gilt exakt

  ```text
  eta_A subset eta_B,
  L_new = L_HCT + delta_loss,
  delta_loss=length_O(eta_B/eta_A).
  ```

  Eine Gorenstein-/CI-Hypersurface-Familie mit festem regulärem CM-Ziel hat
  `L_HCT=0`, aber Verlust `n`. TR1/TR3, Gorenstein/CM und formale
  IKM-Faktorisierung reichen daher ohne unabhängige Verlustschranke nicht.
- Unter den Hypothesen von IKM Satz 3.5 gilt mit
  `I=ker(alpha)`, `A[I]=(0:_A I)` und `J=lambda_A(A[I])` exakt

  ```text
  K_alpha=eta_B/eta_A=eta_B tensor_O O/J,
  Fitt_0(K_alpha)=J,
  delta_loss=length_O(O/J).
  ```

  `J` ist ein Ideal; der korrekt typisierte endliche Modul ist `O/J`.
  Für jeden endlichen `O`-Modul `Q` ist
  `Fitt_0(Q)=J` äquivalent zur Längengleichheit. Eine Isomorphie
  `Q≅O/J` erfordert zusätzlich Zyklizität. Der IKM-Beweis bietet als
  alternative endliche Zieladresse
  `Ext_A^(c+1)(O,I)^vee≅O/J`.
- Dieselbe Familie `A_n=O[t]/(t(t-pi^n))->O` erfüllt die
  IKM-Ringhypothesen und hat exakt
  `A_n[(t)]=(t-pi^n)`, also `J_n=(pi^n)`. Die Normalform identifiziert
  den Verlust, beschränkt ihn aber nicht.
- Der natürliche Coinvarianten-Shortcut ist nun negativ entschieden. Für
  den regulären Modul `M_n=A_n` ist
  `Q_n=M_n/(t)M_n≅O`: Der rohe Quotient hat freie Rangzahl eins,
  `Fitt_0(Q_n)=0` und `tors(Q_n)=0`, während der IKM-Verlust
  `O/(pi^n)` Länge `n` besitzt. Sogar der residuale nichtgespaltene
  Jordan-Schatten bleibt konstant. Die konkreten Frey-Anker `494/17` und
  `645/11` zeigen ebenfalls positive Idealtiefe bei Coinvariantentorsion
  null. Daher ist `PNEW‑AGG‑HCT‑QTRACE‑KI` als universelle Gleichheits-
  oder Dominanzroute geschlossen; die Anker werden nicht erneut gezählt.
- Auch ein bloß `O`-linearer Derived-Umweg ist negativ entschieden. In
  derselben Familie hat der Zwei-Term-Komplex
  `[I_n→A_n]` für jedes `n` die identische Matrixspalte `(0,1)^T`, also
  dieselbe `O`-lineare Quasiisomorphieklasse mit Homologie `O`. Nur die
  vergessene `A_n`-Wirkung `t|I_n=pi^n` trägt die Tiefe des nativen
  IKM-Defekts `Ext_A_n^1(O,I_n)^vee≅O/(pi^n)`. Daher muss vor jedem
  Derived-Vergleich der echte `A_E`-lineare HCT-Ring-/Komplextyp
  realisiert werden.
- Diese REAL‑A-Realisierung ist nun am korrekten Reyssat-Konduktor
  präzisiert. Die importierten Frey-Spuren `(2,0,0,-6)` definieren am
  Testlevel `109` keine `Z_3863`-Augmentation: Bereits
  `det(T_5-2)=116` ist eine `3863`-adische Einheit. Das frühere Level
  `60168` liegt ebenfalls unter dem echten Konduktor
  `240672=2^5·3·23·109`. Die alten Rechnungen bleiben
  Zertifikatsdaten, sind aber kein Frey-Eigenquotient.
- Am Konduktor existiert die Frey-Augmentation durch Modularität. Für die
  vollständige lokale Gewicht‑2-Hecke-Algebra gilt das elementare
  Kernel-Lemma

  ```text
  I_full=(h-lambda_E(h): h Standard-Heckegenerator)
        =ker(lambda_E)=p_E,
  B_full=A_E/p_E=O.
  ```

  Daher sind `CO(0)`, CM der Quelle und des Ziels sowie die
  `pi`-Sättigung des vollständigen Trace-Kerns geschlossen. Für ein
  abgeschnittenes Trace-Ideal gilt die Sättigung nicht automatisch.
- Bei `q=3863` gilt `q∤240672`. Mazurs Isogeniesatz schließt eine
  rationale `3863`-Isogenie aus, also ist die Restdarstellung
  irreduzibel. Agashes Multiplicity-One-Kriterium und das Gewicht‑2-
  Gorenstein-Kriterium schließen damit Gorensteinheit von `A_E` und die
  freie kohomologische Rang‑zwei-Struktur; die Plus-Komponente hat Rang
  eins.
- IKM Satz 3.5 ist deshalb für `lambda_E:A_E→O` tatsächlich anwendbar:

  ```text
  J_E=lambda_E(A_E[p_E]),
  eta_lambda_E(A_E)=J_E,
  length Psi_lambda_E(A_E)=length(O/J_E).
  ```

  Zugleich ist der vollständige rohe Trace-Kokern
  `M_E^+/p_E M_E^+≅O` torsionsfrei. `QTRACE‑RAW` ist damit als
  Verlustobservable negativ geschlossen. Die gesuchte Information liegt
  in der integralen Lage der Eigenlinie zu ihrem Komplement, also im
  Kongruenzpairing und nicht im rohen Quotienten.
- Diese abstrakte Modulbrücke ist nun geschlossen. Weil `M_E^+` frei vom
  Rang eins über `A_E` ist, folgt funktoriell und mit IKM Lemma 2.19

  ```text
  Psi_lambda_E(M_E^+) ≅ Psi_lambda_E(A_E) ≅ O/J_E,
  Fitt_0(Psi_lambda_E(M_E^+))=J_E.
  ```

  Die korrekte Gittermatrix paart
  `L_1=M_E^+[p_E]` mit `Hom_O(M_E^+/L_2,O)`, wobei
  `L_2=M_E^+[A_E[p_E]]`; ihr Kokern ist exakt der Kongruenzmodul.
- Ein universeller Source-Minor-Shortcut ist zugleich negativ geschlossen.
  Für `A_n=O[t]/(t(t-pi^n))` und `M_n=A_n^d` hat die korrekte
  Auswertungsmatrix Determinantentiefe `n·d` und Kongruenzmodul
  `(O/pi^n)^d`, während die rohe Relationsinklusion stets einen maximalen
  Einheitsminor und freien Kokern `O^d` besitzt. 128 Modelle für
  `1≤n≤32`, `1≤d≤4` sind vollständig grün. Bestehende Source-Minoren
  bleiben daher certificate-only, bis eine echte Dualgitterbindung vorliegt.
- Die exakte residuale Socle-Rechnung ist vollständig eingefroren und mit
  sieben hashgeprüften Abhängigkeiten auf die Mac-Queue übertragen. Der
  Runner hat den Job erkannt, aber beim letzten Dry-run wegen Last
  `8,90>8,0` regelkonform zurückgestellt. Kein Socle-Ergebnis ist
  integriert.

## Geschlossene aktuelle Glieder

### PNEW‑ALLOC‑D

Für die paarweisen Frey-/Neuast-Leitideale gilt

```text
product_i eta_i subset eta_new subset intersection_i eta_i.
```

Die Tiefe-zwei-Dichotomie und ihre beiden scharfen Modelle sind in
`_proof-notes/MG_CR2bb_PNEW_ALLOC_branch_sandwich_2026-07-13.md`
bewiesen. Verifier: 18/18 Checks plus 14/14 Mutationen.

### PNEW‑AGG‑HCT‑Q0

Für `alpha:(A,lambda_A)->>(B,lambda_B)` folgt aus
`alpha(Ann_A I_A) subset Ann_B I_B` die exakte Folge

```text
0 -> eta_B/eta_A -> O/eta_A -> O/eta_B -> 0.
```

Die wachsende Familie `A_n=O[t]/(t(t-pi^n))->O` zeigt
`delta_loss=n` bei Ziellänge null. Details stehen in
`_proof-notes/MG_PNEW_AGG_HCT_quotient_loss_2026-07-13.md`.
Verifier: 18/18 Checks plus 16/16 Mutationen.

### PNEW‑AGG‑HCT‑LOSS‑J/NF — abstrakt geschlossen, am Reyssat-Faktor anwendbar

IKM Satz 3.5 identifiziert unter `CO(c)`, Gorenstein/CM und echter
augmentationskompatibler Ringsurjektion das Verlustideal typgenau:

```text
Fitt_0(eta_B/eta_A)=J,
length_O(eta_B/eta_A)=length_O(O/J).
```

Der portable Audit prüft 1.088 Invariantfaktormodelle, 676
Idealrichtungsfälle und 128 Zeilen der wachsenden IKM-Gegenfamilie.
Audit: 15/15 Checks. Verifier: 25/25 Checks plus 18/18 Mutationen. Details:
`_proof-notes/MG_PNEW_AGG_HCT_IKM_loss_normalform_2026-07-13.md`.

### PNEW‑AGG‑HCT‑REAL‑A‑RING — geschlossen bei `q=3863`

Die Source-Level-Prüfung trennt die fremden Unterlevel-Zertifikate von der
echten Konduktor-Augmentation. Die `CO(0)`-/CM-Reduktion ist mit 14/14
Auditschritten sowie 19/19 Checks und 18/18 Mutationen verifiziert. Der
stärkere Kernel-/Gorenstein-Pivot ist mit 20/20 Auditschritten sowie 27/27
Checks und 28/28 Mutationen grün. Geschlossen sind `SAT-FULL`, `GOR` und
`M1-COH`; nicht geschlossen ist die konkrete HCT-Pairingidentifikation.

## Aktive Beweiskette

1. `MD1‑LΣ/LB0` definiert und misst die aggregierte primitive Neulänge.
2. `PNEW‑DEPTH-v2` liefert zwei endliche saubere Tiefe-zwei-Zeugen.
3. `PNEW‑ALLOC‑D` klassifiziert alle möglichen Tiefenverteilungen, ohne
   einen Charakteristik‑0-Zweig auszuwählen.
4. `PNEW‑AGG‑HCT‑Q0` zerlegt jeden zulässigen HCT-Quotiententransport exakt
   in Ziellänge und Ringverlust.
5. `PNEW‑AGG‑HCT‑REAL‑A‑RING` ist am Konduktor geschlossen: volle lokale
   Hecke-Algebra, Augmentation, vollständiger Trace-Kern, Ziel `O`,
   `CO(0)`, CM, Sättigung, Gorensteinheit und kohomologisches M1.
6. `PNEW‑AGG‑HCT‑LOSS‑J/NF` identifiziert den echten lokalen
   Kongruenzverlust jetzt mit `O/J_E`.
7. `PNEW‑AGG‑HCT‑QTRACE‑KI` ist negativ geschlossen: Weder der rohe
   Coinvariantenquotient noch sein Torsionsteil kontrolliert universell
   `O/J_E`; residuale Socle-Dimension erkennt die integrale Tiefe nicht.
8. `PNEW‑AGG‑HCT‑QTRACE‑DER‑O` ist negativ geschlossen: Die
   `O`-lineare Quasiisomorphieklasse des Relationskomplexes vergisst die
   Verlusttiefe.
9. `PNEW‑AGG‑HCT‑QTRACE‑RAW` ist am vollständigen Trace-Kern negativ
   geschlossen: Der Kokern ist `O`, der Kongruenzverlust kann `O/J_E`
   sein.
10. `PNEW‑AGG‑HCT‑CONGPAIR‑MOD` ist geschlossen:
    `Psi_lambda_E(M_E^+)≅O/J_E`, mit kanonischer Dualgittermatrix.
11. `PNEW‑AGG‑HCT‑CONGPAIR‑SMIN‑RAW‑NOGO` ist negativ geschlossen: Ein
    roher Source-/Relationsminor kontrolliert ohne Bindungslemma nicht
    `J_E`.
12. `PNEW‑AGG‑HCT‑CONGPAIR‑QW‑FULLSUPPORT‑NOGO` ist negativ geschlossen:
    Der volle lokale Hecke-Faktor hat mindestens zwei generische Zweige,
    `Q_W` nach Gate 2 nur die Frey-Linie. Eine 64-zeilige `A_n`-Familie
    zeigt zusätzlich eindimensionale Selektionsquotienten bei beliebig
    wachsender verborgener Kongruenztiefe.
13. `PNEW‑AGG‑HCT‑CONGPAIR‑DIRECT` schließt die feste Reyssat-Instanz:
    `J_E=(3863)`, `Psi(M_E^+)≅F_3863`; der Rang-eins-Auswertungseintrag
    ist bis auf Einheit `3863`. Keine Source-Matrix wird damit promoviert.
14. `CONGPAIR‑DUAL‑BIND` ist durch den Direktweg entschieden; die
    koordinatenabhängige Witness-Matrix bleibt `certificate-only` und ist
    nicht mehr routekritisch.
15. `PNEW‑AGG‑HCT‑JBOUND‑AUXPAY` ist theorem-level geschlossen: Für jede
    neue Steinberg-Hilfsprimstelle einer Tiefe-`n`-Level-Raising-Kongruenz
    gilt `r≥q^n/4`; für große `n` ist der Hilfsträger notwendig nicht leer.
16. `PNEW‑AGG‑HCT‑JBOUND‑WILES‑LOCAL‑NOGO` ist negativ geschlossen:
    Feste lokale Ausgangsdaten ohne Trägerterm kontrollieren diese
    raised-level Tiefen nicht.
17. `PNEW‑AGG‑HCT‑JBOUND‑SAMELEVEL‑STURM` ist geschlossen: Für
    Begleitorbitdimension `D` und Sturm-Schranke `B` gilt
    `L_new log q≤D log(4DB²)` ohne Modulargrad- oder Periodenformel.
18. `PNEW‑AGG‑HCT‑JBOUND‑SAMELEVEL‑ALCELL‑EXACT` ist geschlossen: positive
    Zweigtiefe bindet alle vier Atkin–Lehner-Vorzeichen; der exakte
    Signvektor `(+,-,-,+)` wählt Zelle 6 der Dimension 288. Damit sinkt am
    Reyssat-Anker `D≤4751` über 306 auf `D≤287` und `L_new≤18718` über 1104
    auf `L_new≤1033`.
19. `PNEW‑AGG‑HCT‑JBOUND‑SAMELEVEL‑ORBITREPEL‑RESIDUALCUTTER‑NOGO` ist
    negativ geschlossen: Residual eindeutige Linie, Socle-Dimension eins,
    CI/Gorenstein und gleiche Vorzeichenzelle beschränken weder Zweigzahl
    noch Tiefe.
20. `PNEW‑AGG‑HCT‑JBOUND‑CHAR0CUTTER‑BRANCHWISE‑HEIGHT` ist theorem-level
    geschlossen: Für die First-Separator-Grade `r_p` gilt
    `L_new log q≤sum_p r_p log(4sqrt(p))`. Am Reyssat-Anker verbessert dies
    die noch konditionale Hülle von 369 auf 107.
21. `CHAR0CUTTER‑DMASS‑DEGREE/DETSCREEN` ist theorem-level geschlossen:
    Zu kleine Orbitgrade tragen keine `q`-Länge; auf jedem Erstseparatorblock
    beschränkt die `q`-Bewertung der Hecke-Determinante die gesamte
    paarweise Länge. Für `q=3863` sind damit alle 41 R1–R4-Fälle inaktiv.
22. `CHAR0CUTTER‑DMASS‑MULTIPRIME‑SUPPORT` ist als endlicher Router
    geschlossen: vier aktive Paare überleben, alle von Tiefe höchstens eins;
    `8592/5` ist altlevelgetragen, die vier übrigen liegen im primitiven
    Neuast.
23. `CHAR0CUTTER‑DMASS‑UNIFORM‑QN` wird nicht mehr als eigenständige
    Beweisroute promoviert: Auf einem Hecke-erzeugenden Panel misst der
    GCD-Inhalt den adressierten Kongruenzideal-Support selbst. Ohne
    zusätzliche Frey-/HCT-Arithmetik wäre seine obere Schranke zirkulär.
24. `PNEW‑ACTIVE‑K1U‑Q5‑231` ist theorem-level geschlossen: Die
    Sturm-vollständige dualzahlige Spezialfaser ist durch eine
    Wiles-`Se_A`-Quelle getroffen; `tr_D(Frob_2)-a_2` erzeugt den
    Quellquotienten.
25. `I10STAR‑2LOC/PNEW‑ACTIVE‑K1U‑Q5‑2064` ist theorem-level geschlossen:
    `H¹(Q_2,Ad⁰(E[5]))=0`, Wiles-Typ `(C)` bei 2, `R_D≅T_D` und
    `tr_D(Frob_7)-a_7 ↦ T_7-a_7` auf der dualzahligen Spezialfaser.
26. **Aktiv und hart offen:** Auf den vier theorem-matched Survivorn
    `231/5`, `494/17`, `645/11`, `2064/5` `QTRACE‑DER` oder einen
    integralen Fitting-/IKM-Transport gewinnen. Die drei `Se_A`-Quellen
    und die einzelne `Se_CAA`-Quelle müssen stratifiziert bleiben.
27. **Parallel:** `PNEW‑ALLOC‑CHAR0` wertet den residualen Socle aus, ohne
    Socle-Multiplizität mit Charakteristik‑0-Zweigzahl gleichzusetzen.
28. Danach bleiben `MD1‑LU/CR‑2b‑b`, HC0F-F2‑R/F3/F4, AT‑3, Starrheit und
    der leere-Schnitt-Schluss offen.

## Nächste Gates

1. **Abgeleiteter Quelltransport:** Für die theorem-matched Quellen
   `231/5`, `494/17`, `645/11`, `2064/5` `QTRACE‑DER` beziehungsweise die
   integrale Fitting-/IKM-Abbildung konstruieren. Der gemeinsame
   dualzahlige Einjet darf wegen der `A_n`-Gegenfamilie nicht als
   Längenschranke gelten; `Se_A` und `Se_CAA` werden getrennt transportiert.
2. **Direkter `q=3863`-Produktionsgate:** Den vollen Kernel auf der
   288-dimensionalen Reyssat-Zelle einlesen. Endkern eins lokalisiert den
   Faktor außerhalb dieses getesteten PNEW-Blocks; Endkern größer eins
   öffnet die `q`-adische Tiefen-/Orbitforensik.
3. **Altlevel-Router:** `8592/5` ist endlich als altlevelgetragen
   klassifiziert. Die für eine Familie nötige Bezahlung bleibt in
   `MD1‑NR→V‑ODD/MC‑5/CR‑2b`; dieser Fall zählt nicht nochmals als PNEW.
4. **Charakteristik-null-Ranglift:** Danach das `r=5077`-Resultat einlesen.
   Rang 287 aktiviert nur die konditionale Instanz `L_new≤107`; ein kleinerer
   Rang liefert den expliziten Survivorraum.
5. **Nichtzirkularitäts-Kill-Test:** Keine ARS-/Modulargradidentität und
   keinen vollständigen Multi-Prim-GCD als
   unabhängige obere Schranke wiederverwenden. Jede neue Abschätzung muss
   zusätzliche Frey-Struktur tragen und sowohl die `A_n`-Gegenfamilien als
   auch raised-level Auxiliary-Support-Familien sauber vom Same-Level-Kern
   trennen.
6. **Mac-Socle:** Ergebnis nur nach dem eingefrorenen Entscheidbaum
   einlesen. Dimension eins öffnet erst einen neuen integralen Freeze;
   Dimension größer eins priorisiert direkt das Aggregat.
7. **Mechanismusregel:** Keine neue PNEW-Familie auf Basis eines gemeinsamen
   residualen Eigensystems. Eine neue Vorhersage muss aus noch lebenden
   lokalen oder HCT-seitigen Merkmalen folgen.

## Aktuelle Artefakte

- `_proof-notes/MG_CR2bb_PNEW_ALLOC_branch_sandwich_2026-07-13.md`
- `_results/abc_cr2bb_pnew_alloc_branch_sandwich_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_quotient_loss_2026-07-13.md`
- `_results/abc_pnew_agg_hct_quotient_loss_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_IKM_loss_normalform_2026-07-13.md`
- `_results/abc_pnew_agg_hct_ikm_loss_normalform_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_QTRACE_coinvariant_nogo_2026-07-13.md`
- `_results/abc_pnew_agg_hct_qtrace_coinvariant_nogo_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_QTRACE_derived_typegate_2026-07-13.md`
- `_results/abc_pnew_agg_hct_qtrace_derived_typegate_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_REAL_A_source_level_obstruction_2026-07-13.md`
- `_proof-notes/MG_PNEW_AGG_HCT_REAL_A_trace_ideal_realization_2026-07-13.md`
- `_proof-notes/MG_PNEW_AGG_HCT_REAL_A_CO0_CM_reduction_2026-07-13.md`
- `_results/abc_pnew_agg_hct_real_a_co0_cm_reduction_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_REAL_A_kernel_gorenstein_pivot_2026-07-13.md`
- `_results/abc_pnew_agg_hct_real_a_kernel_gorenstein_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_CONGPAIR_module_bridge_2026-07-13.md`
- `_results/abc_pnew_agg_hct_congpair_module_audit_2026-07-13.json`
- `_results/abc_pnew_agg_hct_congpair_module_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_CONGPAIR_fullsupport_redirect_2026-07-13.md`
- `_results/abc_pnew_agg_hct_congpair_fullsupport_redirect_audit_2026-07-13.json`
- `_results/abc_pnew_agg_hct_congpair_fullsupport_redirect_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_JBOUND_auxiliary_support_payment_2026-07-13.md`
- `_results/abc_pnew_agg_hct_jbound_auxiliary_support_audit_2026-07-13.json`
- `_results/abc_pnew_agg_hct_jbound_auxiliary_support_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v57_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v57_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_JBOUND_samelevel_sturm_envelope_2026-07-13.md`
- `_results/abc_pnew_agg_hct_jbound_samelevel_sturm_audit_2026-07-13.json`
- `_results/abc_pnew_agg_hct_jbound_samelevel_sturm_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v58_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v58_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_JBOUND_samelevel_atkin_lehner_cell_2026-07-13.md`
- `_results/abc_pnew_agg_hct_jbound_samelevel_alcell_audit_2026-07-13.json`
- `_results/abc_pnew_agg_hct_jbound_samelevel_alcell_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v59_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v59_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_JBOUND_samelevel_exact_cell_residual_cutter_nogo_2026-07-13.md`
- `_results/abc_reyssat_frey_exact_alcell_sage_2026-07-13.json`
- `_results/abc_pnew_agg_hct_jbound_samelevel_char0cutter_audit_2026-07-13.json`
- `_results/abc_pnew_agg_hct_jbound_samelevel_char0cutter_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v60_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v60_verify_2026-07-13.json`
- `compute_queue/jobs/pnew_alloc_residual_socle_2026-07-13.json`

- `_proof-notes/MG_PNEW_AGG_HCT_JBOUND_char0cutter_families_r1_r3_2026-07-13.md`
- `_results/abc_char0cutter_family_r1_verify_2026-07-13.json`
- `_results/abc_char0cutter_family_r2_verify_2026-07-13.json`
- `_results/abc_char0cutter_family_r3_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v62_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v62_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_JBOUND_char0cutter_signmultiplicity_r4_2026-07-13.md`
- `_results/abc_char0cutter_family_r4_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v63_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v63_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_JBOUND_char0cutter_branchwise_height_2026-07-13.md`
- `_results/abc_char0cutter_branchwise_height_audit_2026-07-13.json`
- `_results/abc_char0cutter_branchwise_height_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v64_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v64_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_JBOUND_dmass_degree_screen_2026-07-13.md`
- `_proof-notes/MG_PNEW_AGG_HCT_JBOUND_dmass_separator_determinant_2026-07-13.md`
- `_results/abc_char0cutter_dmass_profile_verify_2026-07-13.json`
- `_results/abc_char0cutter_dmass_orbit_factor_verify_2026-07-13.json`
- `_results/abc_char0cutter_dmass_qactive_synthesis_verify_2026-07-13.json`
- `_results/abc_char0cutter_q3863_production_preflight_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v65_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v65_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_AGG_HCT_JBOUND_dmass_multiprime_gcd_2026-07-13.md`
- `_proof-notes/MG_PNEW_AGG_HCT_JBOUND_dmass_multiprime_moddegree_wall_2026-07-13.md`
- `_results/abc_char0cutter_dmass_multiprime_sage_2026-07-13.json`
- `_results/abc_char0cutter_dmass_multiprime_verify_2026-07-13.json`
- `_results/abc_char0cutter_dmass_moddegree_crosswalk_sage_2026-07-13.json`
- `_results/abc_char0cutter_8592_q5_provenance_sage_2026-07-13.json`
- `_results/abc_char0cutter_dmass_moddegree_provenance_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v66_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v66_verify_2026-07-13.json`
- `_proof-notes/MG_PNEW_ACTIVE_K1U_q5_preregistered_2026-07-13.md`
- `_proof-notes/MG_PNEW_ACTIVE_K1U_q5_source_split_2026-07-13.md`
- `_results/abc_pnew_active_k1u_q5_sage_2026-07-13.json`
- `_results/abc_pnew_active_k1u_q5_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v67_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v67_verify_2026-07-13.json`
- `_proof-notes/MG_I10STAR_2LOC_preregistered_2026-07-13.md`
- `_proof-notes/MG_I10STAR_2LOC_typeC_source_bridge_2026-07-13.md`
- `_results/abc_i10star_2loc_sage_2026-07-13.json`
- `_results/abc_i10star_2loc_verify_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v68_2026-07-13.json`
- `_results/abc_shadow_tomograph_registry_v68_verify_2026-07-13.json`

## Weiter geltende Claim-Grenzen

- Endliche Tiefe-zwei-Zeugen beweisen keine Familienuniformität.
- Aggregate Tiefe bestimmt keinen einzelnen Charakteristik‑0-Zweig.
- Residuale Socle-Dimension bestimmt weder Zweigzahl noch Kongruenztiefe;
  die konstante Jordan-Gegenfamilie zeigt dies nun bei beliebig wachsendem
  IKM-Verlust explizit.
- Eine kleine HCT-Ziellänge beschränkt ohne `delta_loss` nicht `L_new`.
- IKM-Faktorisierung und kohomologischer Rang eins identifizieren den
  abstrakten HCT-Kongruenzmodul exakt mit `O/J_E`. Ohne die konkrete
  Witness-/Dualgitterbindung und unabhängigen Größeninput folgt daraus
  weiterhin keine Schranke.
- Ohne uniforme UGC-/HC0F-Brücke, AT‑3, Starrheit und AT‑5 folgt kein
  `abc`-Schluss.
- `41/41` exakte endliche Frey-Cutter und die beobachtete Primobergrenze 11
  sind kein uniformer Satz. Die exakte Zelle 21 widerlegt nur die bisherige
  endliche Obergrenze 6, nicht durch einen einzelnen Zeugen jede mögliche
  uniforme Zellschranke. Der Produktionsrang 287 bei `N=240672` bleibt
  unberechnet; die verbesserte konditionale Schranke 107 ist nicht
  aktiviert. Selbst nach ihrer Aktivierung bliebe der lineare Faktor `D`
  als uniforme Lücke bestehen.
- Die feste Aussage „41/41 Fälle sind für `q=3863` inaktiv“ folgt aus Grad-
  und exaktem Determinanten-Screening, ist aber weder eine Häufigkeitsaussage
  noch eine uniforme Schranke in `q,N`. Der direkte Produktionskernel bei
  `N=240672` ist eingereiht, nicht berechnet.
- Der vollständige Multi-Prim-Audit liefert vier echte Tiefe-eins-Spektren
  und widerlegt sowohl universelles Odd-Unit-Verschwinden als auch
  Holdout-Kompression. Dass alle vier im Modulargrad mit gleicher Bewertung
  erscheinen, macht den GCD-Kanal zu einem Supportdetektor, nicht zu einer
  unabhängigen Größenquelle. `8592/5` ist altlevelgetragen; daraus folgt
  weder eine uniforme Altlevelbezahlung noch eine primitive Neuschranke.
- Dass alle vier primitiven Survivor dualzahlige Spezialfasern und nun
  theorem-matched Quellen besitzen, ist ein gemeinsamer residualer
  Mechanismusschatten, aber wegen der `A_n`-Gegenfamilie keine integrale
  Tiefenschranke. Drei Quellen liegen in `Se_A`, `2064/5` in `Se_CAA`;
  diese endliche Stratifizierung ist noch kein uniformer Familiensatz.

---

**Pointer / Nachfolger:** Diese Beweisnotiz wird ab Tomograph v69 in
`ABC_EXPEDITION_PROOFNOTE_07_FINITE_FITTING_RESIDUAL_CORE.md`
fortgesetzt.
