# K2: Gee–Kisin-Away-Surjektion, Typreinheit und Reyssat-Datenlücke

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Inventurhinweis P13 (2026-09-06): Ein neuer kommentierter Nachtrag K-527; ursprüngliche Aussagen nur mit dessen Präzisierung lesen.**

**Version:** V1
**Datum:** 2026-09-01 03:21 CEST
**Status:** generische Away-Surjektionsschablone in Primärquelle gefunden;
Reyssat/q3863-Instanz blockiert; operativer Wechsel zum Vollfaserweg
**Claim-Grenze:** kein \(R=T\), kein branchweiser Quotientenbeleg, kein
h.s.o.p.-Nachweis, kein LSQG-, \(\beta\)-, \(\alpha\)- oder abc-Beweis; kein
Queue-, Cache-, State-, Prozess- oder Compute-Zugriff

## 1. Literaturbedingte Präzisierung

Die Vorgängernotiz verlangte für

\[
R_{\mathscr D(E,q)}\twoheadrightarrow A_{E,q}
\]

eine typisierte lokale Deformationsbedingung, eine Frey-Restcharakterbindung
und ein initiales homogenes Parametersystem. Die abstrakte
Surjektionsrichtung ist nicht mehr vollständig literaturoffen.

Gee–Kisin, Version 5 vom 12. Juni 2026, konstruiert für festgelegte
Hodge-/Inertialtypen lokale torsionsfreie Deformationsquotienten
(Proposition 2.1.1), definiert die außerhalb einer endlichen Stellenmenge
erzeugte Hecke-Algebra, bindet daran eine typisierte Galoisdarstellung
(Theorem 3.2.4) und erhält eine Surjektion vom universellen
Deformationsring auf die lokalisierte Away-Hecke-Algebra:
https://arxiv.org/html/1208.3179v5.

Das liefert die generische Schablone

\[
R^{\mathrm{univ}}\twoheadrightarrow
\mathbb T_{\lambda,\tau}^{T}(U,\mathcal O)_{\mathfrak m}.
\]

Es liefert nicht automatisch die projektspezifische Identifikation dieses
Zielrings mit der im HCT-Vertrag gezählten Ordnung \(A_{E,q}\).

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-527**
> Der Primärreadback bestätigt v5 vom 12.06.2026, Prop. 2.1.1,
> Thm. 3.2.4 und den expliziten Surjektionspfeil in §4.2.2;
> B.5 Fußnote 4 bestätigt den Away-Rangfaktor im dortigen Vertrag.
> Die Schablone ist an den vollständigen CM-/unitären Globalvertrag,
> automorphe Lokalisierung, Restdarstellung, Determinanten- und lokale
> Typdaten gebunden. Sie identifiziert kein beliebiges A_(E,q).
> Die nachfolgende operative Rangfolge bleibt der historische Stand
> vom 01.09.; aktuelle Neubewertungen stehen in der Routenkarte.
> **Beleg:** [P13-Detailreview](../../../../.RH/ROUTENINVENTUR_P13_DETAILREVIEW_2026-09-06.md).


Wichtig ist auch die Errata-Passage B.5 derselben Version: Werden
\(U\)-Operatoren an schlechten Stellen ausgelassen, kann das generische
Modul über der Away-Algebra zusätzliche Rangfaktoren \(2^{|R|}\) tragen.
Eine stille Gleichsetzung von Away-Lokalisierung, vollem Hecke-Zweig und
Multiplizität eins ist deshalb unzulässig. Die im Projekt fixierten
Atkin–Lehner-/New-Labels helfen nur, wenn ihre Kompatibilität mit dem
konkreten Zielring bewiesen wird.

Die geometrische Breuil–Mézard-Arbeit von Caraiani–Emerton–Gee–Savitt
beschreibt lokale potentiell Barsotti–Tate-Zyklen, ersetzt aber ebenfalls
nicht die globale HCT-Zielringidentifikation:
https://arxiv.org/abs/2207.05235.

## 2. Fünf Pflichtfelder für Reyssat/q3863

Das belegte Vorfeld bleibt:

- \(q=3863\ge5\) und \(q\nmid240672\);
- volle Restleiter-/Surjektivitätsvoraussetzungen im fixierten Vertrag;
- exakte Atkin–Lehner-Zelle \(+--+\), Nullindex 6, Dimension 288;
- Frey-Faktor Dimension 1.

Für den HSM–BM/Away-Anschluss ergibt sich folgende engste Matrix:

| Pflichtfeld | Projektstand | Kleinster fehlender Beleg |
|---|---|---|
| (a) branchweise Charakteristik-0-Lifts | FEHLT | Manifest aller \((g,\lambda)\) mit Orbit-ID, Koeffizientenkörper, \(\lambda\mid3863\), Restkörpereinbettung, Deduplikation und Away-Eigencharakter |
| (b) Frey-/Away-Restcharakterbindung | TEILBELEGT | Gleichheit der Away-Charaktere auf einem ausgewiesenen Erzeugersystem für jeden tatsächlich gezählten Branch |
| (c) lokale Typdaten | TEILBELEGT | je Branch Typ bei \(q\), Hodge–Tate-Gewichte, Determinante und exakter lokaler Deformationszweig an \(2,3,23,109\) |
| (d) Surjektion/Quotient | GENERISCH VORHANDEN, INSTANZ OFFEN | Identifikation des gemeinsamen \(R_{\mathscr D(E,q)}\) und des Gee–Kisin-Zielrings mit \(A_{E,q}\), einschließlich Erzeugerkompatibilität |
| (e) initiales h.s.o.p. | FEHLT | konkrete \(f_i\), Ordnungen \(\delta_i\), \(\operatorname{gr}_{\mathfrak n}S\) und \(\sqrt{(f_1^*,\ldots,f_d^*)}=\operatorname{gr}_{\mathfrak n}(S)_+\) |

Der vorhandene Charakteristik-0-Cutter ist nicht berechnet. Die acht Treffer
des mstar-Reyssat-Probes repräsentieren dieselbe Isogenie-/L-Reihe und kein
vollständiges Branchmanifest.

## 3. Fail-closed Artefaktprobe

Eine read-only Markertriage wurde gegen genau 16 explizite Artefakte
wiederholt. Der autoritative Gegencheck erfolgte mit FileCommander; es gab
keine Rekursion und keinen Zugriff auf Queue, Cache, State oder Prozesse.

Lokaler Hilfsscanner:

<local-env>/.codex/.tmp/abc_reyssat_q3863_field_scan_20260901.py

SHA-256:
fe557d4ca00ae533b2adcccab9c3142d2e729eea1c249e07c018dd6b0a69f13a.

Ergebnis der lexikalischen Pflichtgruppen \((a),(b),(c),(d),(e)\):

\[
0,\ 1,\ 0,\ 0,\ 0
\]

vollständige Artefakte. Der einzelne lexikalische Volltreffer für (b) ist die
Reyssat-Ankernotiz; semantisch bleibt (b) ohne Branchmanifest nur
teilbelegt. Markerabdeckung ist ausschließlich Triage und kein
Beweiszertifikat.

Das exakte Zellartefakt
abc_reyssat_frey_exact_alcell_sage_2026-07-13.json mit SHA-256
a39bbb5da800436950164b74ebfe88c74ad3f8161f238e39aac9dd08bed33293
enthält Kurve, Leiter, lokale Kodaira-/Wurzelzeichen, Zellindex und
Dimensionen, aber weder Branches noch Away-Charaktere, lokale Typen,
Quotientenbeleg oder initiale h.s.o.p.-Daten.

Damit ist die HSM–BM/Away-Route **blockiert, nicht widerlegt**.

## 4. Neubewertung der Aussichtsreichheit

Die generische Gee–Kisin-Surjektion verbessert die mathematische
Anschlussfähigkeit von (d), beseitigt aber nicht die vier
projektspezifischen Datenpakete (a), (b), (c) und (e). Operativ benötigt
diese Route deshalb mehrere voneinander abhängige Konstruktionen, bevor ein
erster Reyssat-spezifischer Längenwert getestet werden kann.

Der Vollfaserweg kann dagegen mit einem kleineren, monoton prüfbaren
Carriercanary beginnen: ein konkreter \(q\)-stabiler Träger und genau eine
wahre eingeschränkte Hecke-Aktion. Er vermeidet in diesem ersten Gate
Charakteristik-0-Branchauflistung, Primstellenwahl \(\lambda\), gemeinsame
lokale Typisierung und initiale h.s.o.p.-Daten. Derselbe Träger kann später
die Zielordnung materialisieren und dadurch die Away-Route erneut aufwerten.

Neue operative Rangfolge:

1. **Vollfaserweg:** Carriercanary auf der exakten Reyssat-Zelle.
2. **HSM–BM/Away:** theoretisch intakt, bis zur Typreinheit oder endlichen
   Typpartition und Zielringidentifikation geparkt.
3. **GRH-/Separatorroute:** bedingt und weiterhin mit eigenem Orbitgrad-Gate.

Dies ist der vom Routingverfahren verlangte Sprung zur nun
aussichtsreichsten Route.

## 5. Nächstes enges Gate

Der nächste Test ist ein Vollfaser-Carriercanary, noch keine
Algebra-Abschließung und keine Branchenumeration:

1. gehashte Basis der exakten \(+--+\)-Zelle über \(\mathbf F_{3863}\);
2. unabhängig gelesene Rang- und Invarianzprüfung;
3. genau eine echte eingeschränkte Hecke-Aktion \(T_\ell\), vorzugsweise
   \(T_5\), sofern der Backend-Vertrag sie unterstützt;
4. Bindung von Matrixdimension, Basis-Hash und Operator-Hash;
5. Nachweis, dass \(T_5\) den Träger erhält.

Stop-/Sprungregel:

- Existiert der behauptete Träger nicht oder erhält der wahre Operator ihn
  nicht, ist dieses Carriermodell widerlegt; dann wird die Away-Route mit
  ihrem Typreinheitsgate neu bewertet.
- Fehlt nur ein materialisierter Träger oder ein erlaubter Backendzugang,
  bleibt der Vollfaserweg blockiert; kein q3863-Rerun und keine
  Queue-/State-Änderung ohne eigenen Compute-Vertrag.

In dieser Runde wurden weder q3863-Daten noch Queue, Cache, State, Prozesse,
Paper, TeX, PDF oder Git verändert.
