# K2: universelle Trennerdichte, exakter Onset-Modul und bedingt effektives β-Gate

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Datum:** 2026-08-22 16:21 CEST
**Status:** UNIVERSELLE UNTERE DIRICHLET-DICHTE UND EXAKTER ONSET-TRANSFER BEWIESEN / FAMILIENUNIFORME EFFEKTIVITÄT OFFEN
**Claim-Grenze:** Keine natürliche Dichte aus einer Dirichlet-Dichte
abgeleitet, kein effektiver Onset aus Wong gewonnen, keine uniforme
Schranke für den Trenner-Radius und kein alpha-, beta-, FAQS-, JBOUND-,
CR-2b-b-, L3- oder abc-Beweis. Kein Compute, Upload, Release oder
Registerbooking.

## 1. Ausgangspunkt

Fixiere E in F_tau. Für zwei verschiedene Einbettungen
sigma,rho:K_E->C sei

~~~text
S_(sigma,rho;E)
 ={ell:
   ell ist gut und ell notin Q_tau(E),
   sigma(a_ell(E))!=rho(a_ell(E))},

N_(sigma,rho;E)(X)
 =#{ell in S_(sigma,rho;E): ell<=X}.               (1)
~~~

Die Standard-Away-vom-Level-Hecke-Algebra erzeugt K_E. Daher liefern
verschiedene Einbettungen verschiedene, unitär normalisierte
GL(2)-Darstellungen. Die Normalisierung multipliziert beide Spuren an
einer festen Primzahl mit demselben positiven Faktor und verändert die
Ungleichheit nicht.

## 2. Universelle qualitative Dichteschranke

Wong, Theorem 1.1, betrachtet für zwei verschiedene unitäre kuspidale
GL(2)-Darstellungen die Primstellen, an denen

~~~text
lambda_(pi_1)(v)!=exp(i alpha)lambda_(pi_2)(v).
~~~

Für alpha=0 ergibt die dortige explizite Fallformel

~~~text
lower Dirichlet density >=1/(6+2)=1/8.             (2)
~~~

Das Entfernen der endlich vielen schlechten Primzahlen und der bereits
mitgliedsweise endlichen Menge Q_tau(E) verändert die untere
Dirichlet-Dichte nicht. Somit gilt für jedes verschiedene
Einbettungspaar im Standard-Frey--HCT-Vertrag

~~~text
lower Dirichlet density(S_(sigma,rho;E))>=1/8.     (3)
~~~

Dies schärft die bisher verwendete bloße Unendlichkeit der
Trennerfolgen. Die Konstante 1/8 ist paar- und mitgliedsunabhängig.

## 3. Exakter Trenner-Onset

Für d_E>=2 setze wie zuvor

~~~text
h_E=binom(d_E,2),
k_E=2+floor(log_2 h_E).
~~~

Definiere nun den simultanen Zähl-Onset

~~~text
Omega_E
 =min{X:
      min_(sigma!=rho)N_(sigma,rho;E)(X)>=k_E}.    (4)
~~~

Für d_E=1 setze Omega_E=1. Ordnet man für jedes Paar die Trenner
aufsteigend als ell_(sigma,rho)^(j), dann gilt definitionsgemäß exakt

~~~text
Omega_E
 =max_(sigma!=rho)ell_(sigma,rho)^(k_E)
 =Pi_E^log.                                        (5)
~~~

Die vorangehende Rot-Blau-Proposition liefert deshalb

~~~text
Lambda_E<=Omega_E=Pi_E^log.                        (6)
~~~

Wong liefert über (3) die Endlichkeit von (4), aber keinen effektiven oder
familienuniformen oberen Wert für (4).

## 4. Effektiver Dichtedefekt als präzises Zusatzgate

Um den fehlenden quantitativen Input exakt zu benennen, fixiere
0<delta<1/8 und setze

~~~text
A_E(delta)
 =sup_(sigma!=rho, X>=2)
   (delta*pi(X)-N_(sigma,rho;E)(X))_+
 in [0,infinity].                                  (7)
~~~

Hier ist pi(X) die Anzahl rationaler Primzahlen bis X. Die Aussage
A_E(delta)<infinity ist eine zusätzliche effektive **natürliche**
Zählhypothese; sie folgt nicht aus der unteren Dirichlet-Dichte (3).

Falls A_E(delta)<infinity, setze

~~~text
n_E(delta)
 =ceil((A_E(delta)+k_E)/delta)
~~~

und bezeichne mit p_n die n-te rationale Primzahl. Bei
X=p_(n_E(delta)) gilt für jedes Paar

~~~text
N_(sigma,rho;E)(X)
 >=delta*pi(X)-A_E(delta)
 >=k_E.
~~~

Damit folgt der explizite Onset-Transfer

~~~text
Omega_E=Pi_E^log
 <=p_(n_E(delta)).                                 (8)
~~~

## 5. Transfer zum offenen β-Gate

Die bereits bewiesene Resultantenmajorante gibt

~~~text
M_E
 =sum_(q in Q_tau(E))b(E,q)log q
 <=2(d_E-1)
   log(4 h_E(d_E-1)sqrt(Omega_E)).                 (9)
~~~

Unter A_E(delta)<infinity folgt aus (8)

~~~text
M_E
 <=2(d_E-1)
   log(4 h_E(d_E-1)sqrt(p_(n_E(delta)))).          (10)
~~~

Für einen festen lokalen Typ tau ist daher

~~~text
(d_E-1)
 log(4 binom(d_E,2)(d_E-1)
     sqrt(p_(ceil((A_E(delta)+k_E)/delta))))
 =o(log N_E)                                       (EDG)
~~~

ein explizites hinreichendes Gate für beta.

## 6. Adversariale Grenzprüfung

- (3) ist eine untere **Dirichlet**-Dichte. Ohne Zusatzsatz darf sie nicht
  als eventuale Ungleichung N(X)>=delta*pi(X) gelesen werden.
- Die universelle Konstante 1/8 kontrolliert die asymptotische
  Dirichlet-Häufigkeit jedes festen Paars, aber nicht, wie spät diese
  Häufigkeit für wechselnde Familienmitglieder sichtbar wird.
- A_E(delta) kann trotz (3) unendlich sein. Seine Endlichkeit oder direkt
  eine obere Schranke für Omega_E ist neuer HCT-spezifischer Input.
- Selbst eine mitgliedsweise endliche Schranke schließt beta erst, wenn
  ihr Wachstum die Sublogarithmizität (EDG) erfüllt.
- Innere Twists erfordern für (3) keinen Ausschluss: Wong Theorem 1.1
  setzt hier nur Verschiedenheit der zwei kuspidalen Darstellungen voraus.
- Die endliche Ausnahmeprimmenge wird erst nach ihrer Festlegung entfernt;
  dies ändert weder die Dirichlet-Dichte noch die Logik des Onsets.

## 7. Quellenbindung

- P.-J. Wong, *Refinements of strong multiplicity one for GL(2)*,
  arXiv:2203.10436v1, Theorem 1.1. Verwendet wird bei alpha=0 die
  explizite untere Dirichlet-Dichteschranke 1/8.
- Die Rot-Blau-Reduktion und die Resultantenmajorante werden ausschließlich
  aus den bereits gebundenen Propositionen 14 und 16 der Kapsel importiert.

## 8. Fortschritt und Restgate

Die Kette ist jetzt

~~~text
universelle paarweise Dirichlet-Dichte >=1/8
 -> mitgliedsweise endlicher exakter Onset Omega_E
 -> Omega_E=Pi_E^log
 -> Lambda_E<=Omega_E
 -> effektiver Defizittransfer (8)
 -> bedingtes Beta-Gate (EDG).
~~~

Der qualitative Trennernachweis ist damit nicht mehr nur „unendlich oft“,
sondern besitzt eine universelle Dichteschranke. Offen bleibt genau die
familienuniforme Effektivität beziehungsweise das Wachstum des Onsets.
Ohne sie folgen weder beta, alpha noch abc.

## 9. Verdikt

~~~text
UNIVERSAL_PAIRWISE_LOWER_DIRICHLET_DENSITY_ONE_EIGHT_PROVED;
EXACT_SEPARATOR_ONSET_AND_EFFECTIVE_DEFICIT_TRANSFER_PROVED;
UNIFORM_ONSET_GROWTH_BETA_ALPHA_AND_ABC_OPEN
~~~
