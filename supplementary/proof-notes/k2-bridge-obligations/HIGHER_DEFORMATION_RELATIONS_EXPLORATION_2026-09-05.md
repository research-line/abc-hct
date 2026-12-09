# Höhere Deformationsrelationen: Tiefe, Breite und arithmetischer Transfer

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.24973342` · Version v0.2 DOI: `10.5281/zenodo.24983228`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS [P12, 2026-09-06]:** 1 neue kommentierte Nachträge (K-522), Stufe PRÄZISIERT; frühere Hinweise bleiben historisch erhalten.

> **Review-Hinweis [P 2026-09-05]:** 2 neue kommentierte Nachträge; schwerwiegendste Einstufung **PRÄZISIERT**. Originaltext bleibt als Historie erhalten.

Datum: 2026-09-05. Status: explorative Forschungsnotiz, kein abc-Beweis.
Marker: CODEX-ABC-ROUTE-TRIAXIS-DEFORMATION-20260905.
Vorvertrag: abc/ROUTENKARTE_2.md, CODEX-ABC-DEFORMATION-PRECONTRACT-20260905.
Kennungen: ABC-DEFORMATION-RELATION-DEPTH-1; ABC-RELATION-FITTING-BRIDGE-1;
präzisierter Breitenzweig ABC-MASSEY-WIDTH-1.

## 1. Quellenabgleich: der grundlegende Zusammenhang ist bekannt

[Wang-Erickson, arXiv:1809.02484v2](https://arxiv.org/html/1809.02484v2),
§§1.4, 3.4, 4.2, 4.6 und Proposition 13.1.1: unter den dortigen lokalen
Bedingungen und R=T-Voraussetzungen beschreiben höhere A∞-Produkte
Deformationsringe modulo p; endliche Freiheiten erlauben den Rückschluss auf
bestimmte Hecke-Ränge. Die Verbindung Massey-Produkte/Kuranishi/Hecke-Rang
ist deshalb nicht neu. Die Quelle liefert an dieser Stelle keine uniforme
Leiterschranke für unsere Frey/HCT-Zielmenge.

[Galatius–Venkatesh, arXiv:1608.07236v3](https://arxiv.org/html/1608.07236v3)
liefert die abgeleitete Deformationstheorie mit eigenständigen Voraussetzungen.
Ihre bloße Existenz beweist weder erforderliche Ganzzahligkeit noch die Größe
eines für HCT geeigneten Kongruenzträgers. Die frühere Neuheitseinschätzung wird
auf einen möglichen spezifischen Anwendungstransfer zurückgenommen.

Die für einen Transfer benötigte reale Eingabe wäre:
(E, N_E, Restcharakteristik q, residuale Darstellung, Determinante,
lokale Deformationsbedingungen an JEDEM relevanten Ort, tatsächliche
Hecke-Lokalisierung und Abbildung auf die HCT-Ausnahmefaser).
Dieses Paket ist hier noch nicht gebunden. Keine universelle Berufung auf R=T.

> **NACHTRAG [P 2026-09-06] — PRÄZISIERT; K-522**
> P12 konkretisiert das folgende Gate, löst es aber nicht ein:
> Prop.13.1.1 von Wang-Erickson behandelt den nicht-Eisensteinschen,
> endlich-flachen Fall. Der Frey/HCT-Vertrag liefert q≥5, q∤N_E,
> absolute Irreduzibilität und erhaltenen Artin-Leiter als Auswahlbedingungen.
> Zusätzlich abzugleichen sind insbesondere Wiles-Fälle B/C an allen
> schlechten Orten, der tatsächlich eingeschränkte Hochschild-Komplex,
> passendes R_D=T mit endlicher W(F)-Freiheit und der gerichtete Anschluss
> an die vollständige HCT-Ausnahmefaser. Keine dieser Objektidentitäten
> folgt allein aus dem Wort „Massey“. Die Hypothesenmatrix im Detailreview
> ist eine Checkliste, keine verifizierte konkrete Frey-Instanz.
> Im eindimensionalen Tangentenfall bleibt ord_x(F), also der erste
> nichtverschwindende Relationsgrad, maßgeblich; nicht ein späterer isoliert
> verschwindender höherer Koeffizient. Keine integrale Tiefenschranke.
> **Beleg:** [P12-Detailreview](../../../../.RH/ROUTENINVENTUR_P12_DETAILREVIEW_2026-09-06.md).


## 2. Exakter Tiefen-Stresstest

Sei O ein vollständiger DVR der Charakteristik null, Uniformisierer π,
Restkörper k und Fraktionskörper K. Für n≥1 setze

A_n=O[x]/(x(x-π^n)),  ε(x)=0,  I=ker ε.

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> Dieses Gegenmodell und seine Kongruenztiefe n standen bereits im eigenen Bestand. Meine heutige Verwendung ist Wiedererkennung und Nachprüfung, kein neuer Gegenbeweis.
> Beleg: [vorhandener PD2-08-Beleg vom 29.07.](../../_proof-notes/MG_PHASE4_PD208_VERTICAL_LOCAL_ONLY_CONGRUENCE_DEPTH_NOGO_2026-07-29.md).

A_n ist frei vom Rang 2 mit Basis (1,x) und ein vollständiger Durchschnitt.
Sein generischer Ring ist K×K. Die Auswertungsabbildung ist

a+bx ↦ (a, a+bπ^n),

also ist A_n die Unterordnung {(u,v)∈O² : v-u∈π^n O}. Ihre Normalisierung
ist O² und length_O(O²/A_n)=n. Das lässt sich direkt aus der Differenzabbildung
O²→O/(π^n), (u,v)↦v-u, ablesen.

Wegen x²=π^n x gilt I/I²≅O/(π^n).
Außerdem ist Ann_A(I)=(x-π^n) und ε(Ann_A(I))=(π^n):
Schreibt man z=a+bx, so ist zx=(a+bπ^n)x; wegen O-Freiheit genau dann null,
wenn a=-bπ^n. Damit sind Augmentations-Kongruenztiefe und Normalisierungsindex
exakt n.

Dagegen ist A_n/π A_n=k[x]/x² für ALLE n. Sogar modulo π^k sind sämtliche
Modelle mit n≥k identisch. Folglich begrenzen die residuale Algebra,
Tangentialdimension, Zahl der Gleichungen, CI/Gorensteinheit und jede feste
endliche π-adische Beobachtungstiefe die Kongruenztiefe nicht.
Dies widerlegt nicht die Möglichkeit, dass die VOLLSTÄNDIGE integrale
arithmetische Deformation zusätzliche Informationen trägt.

Der Jacobian f'(0)=-π^n zeigt exakt, welche Information fehlt: die integrale
Bewertung eines Relationskoeffizienten, nicht nur das Auftreten einer Relation.

## 3. Breite getrennt betrachten

Für O=Z_q, r≥2, n≥1 betrachte
A_(r,n)=O[x]/∏_(i=0)^(r-1)(x-iq^n).
Ein Erzeuger und eine Relation genügen für r generische Zweige; die relative
residuale Tangentialdimension bleibt 1. Die Tiefe am Zweig x=0 beträgt exakt

v_q(f'(0))=(r-1)n+v_q((r-1)!).

WICHTIG: Die volle Residualalgebra ist jetzt k[x]/x^r und ändert sich mit r.
Es wäre falsch, aus diesem Beispiel unbeschränkte Zweigzahl bei FIXIERTER
voller Residualalgebra abzuleiten. Bei einem endlichen freien O-Ring
kontrolliert dim_k(A/π A)=rank_O A selbstverständlich die gesamte generische
Dimension. Genau deshalb können vollständige residuale höhere Relationen
für die BREITE relevant sein, obwohl sie die TIEFE aus §2 nicht sehen.

Die volle Algebra A/πA ist nicht die Normalisierungsfaser B/mB und auch nicht
ein residualer Spurvektor. Die im alten Filter ausgeschlossenen Schlüsse aus
solchen kleineren Daten werden dadurch nicht wieder zugelassen.

ABC-MASSEY-WIDTH-1: Im eindimensionalen residualen Tangentenfall entspricht
k[[x]]/(F) mit F≠0 und ord_x F=m einer Länge m; ein belegter arithmetischer
Relationseintritt könnte also eine Breitenobergrenze liefern.
Für mehrere Tangentenrichtungen genügt dagegen eine einzige nichtverschwindende
Relation NICHT; man benötigt Kontrolle des ganzen Relationsideals/der Länge.
Das ist kein neuer allgemeiner Satz, sondern die jetzt zielgenauere Schnittstelle.

## 4. Exakte algebraische Brücke – noch kein arithmetischer Input

Für einen endlichen freien vollständigen Durchschnitt
R=O[[X_1,...,X_d]]/(f_1,...,f_d) mit Augmentation ε sei
J=(∂f_i/∂X_j)(ε) und det J≠0. Die Differentialsequenz liefert

Ω_(R/O)⊗_ε O ≅ coker Jᵗ (Spaltenkonvention),
length_O(Ω_(R/O)⊗_ε O)=v_π(det J).

Der zweite Schluss ist Smith-Normalform über dem DVR.
Die Bewertung des Determinanten ist bei invertiblen integralen Wechseln von
Koordinaten und Relationsgeneratoren unverändert. Dies kontrolliert zunächst
nur den gewählten Augmentations-Kotangentenraum; die Identifikation mit dem
benötigten VOLLEN HCT-Kongruenzmodul ist zusätzlich zu beweisen.

Im gespaltenen monogenen Modell mit verschiedenen a_i∈O gilt darüber hinaus

D:=Σ_i v_π(f'(a_i))
  =2 Σ_(i<j) v_π(a_i-a_j)
  =2 length_O(O^r/A).

Beweis: f'(a_i)=∏_(j≠i)(a_i-a_j); die Auswertungsmatrix der Potenzbasis ist
Vandermonde, ihr Determinant ∏_(i<j)(a_j-a_i). Indexlänge ist dessen Bewertung.
Liegen alle a_i in derselben residualen Klasse, folgen
r(r-1)≤D und 2v_π(a_i-a_j)≤D für jedes Paar.

Das ist ein exakter Gesamtbudget-Transfer in dieser Modellklasse.
Er ist NICHT neu als Fitting-/Different-/Normalisierungsmechanismus:
der vorhandene Filter erklärt solche Invarianten ohne Familienobergrenze
bereits als absorbiert. Er hilft nur, den fehlenden Input sauber zu benennen.
Ein einzelner kleiner Jacobian an einer Augmentation kontrolliert nicht
automatisch alle Zweige eines beliebigen höherdimensionalen Ringes.

Für ABC-RELATION-FITTING-BRIDGE-1 bleibt erforderlich: eine tatsächlich
arithmetische, familienuniforme Obergrenze der relevanten integralen
Relationsbewertungen UND eine zielrichtige Abbildung auf den vollen
HCT-Träger, mit der für LSQG/beta erforderlichen Stärke. Ein beliebiges
polynomielles B(N) darf nicht als ausreichend gebucht werden.

## 5. Reproduzierbarer lokaler Test und Claim-Grenze

Vor Ausführung gebunden:
_scripts/check_deformation_relation_models_v1.py,
SHA256 d3c586ebd31202e54eef56a22a1546ea07fb1b27aa4bd966390407c90c6a14ce.
Nur Standardbibliothek; exakte ganze Zahlen/Fraction; q∈{2,3,5},
n∈{1,2,6}, r∈{2,3,5}; Laufzeitlimit 10 Sekunden; keine Dateien als Output,
keine Zufallsdaten, keine Queue, kein Remote. PASS verlangt getrennte
Determinantenelimination vs. Vandermondeprodukt und Polynomableitung vs.
Wurzelprodukt. FAIL bei Identitätsfehler; STOP bei Tool-/Runtimefehler.

Ergebnis: PASS_EXACT_MODELS, 27 Fälle. Fehlender Faktor 2 und fehlender
Fakultätsbeitrag werden als falsche Formeln erkannt; sechs endliche
Präzisionsvergleiche bestätigen deren Blindheit. Das ist ein zusätzlicher
Test der allgemeinen Handherleitung, nicht deren Ersatz.

| q | n | Zweige | Tiefe bei 0 | Normalisierungslänge | D |
|---:|---:|---:|---:|---:|---:|
| 2 | 1 | 2 | 1 | 1 | 2 |
| 2 | 1 | 3 | 3 | 4 | 8 |
| 2 | 1 | 5 | 7 | 15 | 30 |
| 2 | 6 | 2 | 6 | 6 | 12 |
| 2 | 6 | 3 | 13 | 19 | 38 |
| 2 | 6 | 5 | 27 | 65 | 130 |

Kein A_n wurde als echter Frey-/Hecke-Ring mit kontrolliertem Leiter realisiert.
Die Gegenmodelle widerlegen generische algebraische Abkürzungen, nicht abc.

## 6. Idea-mining und Filter

Suchdatum/-scope: 2026-09-05; dieselben 12 Ideenspeicher/Filter und 9 zentralen
Dokumente wie im RH-Vergleich, aktuelle abc-ROUTENKARTE_2.md, historische
ROUTENKARTE.md nur als Vorgeschichte, ARV-Karte nur zur Hold-Abgrenzung.
Zusätzlich heutige Primärquellen §§1/3/4/13 von Wang-Erickson und das
Galatius–Venkatesh-Rahmenwerk. Massey/Kuranishi-No-Hit im kuratierten lokalen
Bestand war KEIN Literatur-No-Hit. Der neue Primärtreffer korrigiert die Neuheit.

| Technik | Fundstück vor Bewertung |
|---|---|
| Wiedererkennung | Tiefe als Schnittmultiplizität zweier arithmetischer Zweige. |
| Fern-Disziplin | Fehlerkorrigierende Codes: Zahl ähnlicher Wörter und Ähnlichkeitstiefe getrennt messen. |
| Alltags-Allegorie | Viele nahe Flussarme und zwei sehr lange gemeinsame Flussarme sind verschiedene Probleme. |
| Ästhetik/Störgefühl | CI und wenige Gleichungen sind zu grob; integrale Koeffizienten fehlen. |
| Märchen-Reframing | Wächter zählen Tore, übersehen aber endlos tiefe Gänge: zwei getrennte Schranken. |
| Recherche | Höhere Relationen beschreiben bekannte Hecke-Ränge; uniforme Leiterbewertung bleibt Zusatzinput. |
| Geschwistertransfer | Bestehende Fitting-/Kopfbreitengegenmodelle erzwingen vollständigen Familienträger. |
| Bestandsquerlauf | ARV ist geparkt; Same-Level/CI/skalare Augmentation sind keine erlaubten Ersatzbrücken. |

Filter: Höhere Relationen→Hecke-Rang bekannt; Norm-/Different-Umbenennung
bereits absorbiert; nur Residualdaten→Tiefe durch §2 ausgeschlossen.
Überleben als gezielte Forschungsfragen: Breite via vollständigem residualen
Relationsideal und Tiefe via integraler arithmetischer Bewertung.
Keine verbrauchten Fitting-/GRH-Lockerungen zurückgesetzt.

## 7. Bewertung und nächstes Gate

Primärereignis: COUNTEREXAMPLE_TARGET, ausschließlich
„residuale/endlich präzise Relationen begrenzen integrale Kongruenztiefe“.
Lokale Formeln in §§2–4 bewiesen; arithmetischer Input weiterhin offen.

> **NACHTRAG [P 2026-09-05] — PRÄZISIERT**
> COUNTEREXAMPLE_TARGET bezeichnet hier nur den Inhalt des alten Gegenmodells, keinen neuen Routenabschluss. Neuheit dieses Tiefenmodells: bereits bekannt im Projekt; neue Rechnung ist Reproduktion.
> Beleg: [vorhandener PD2-08-Beleg vom 29.07.](../../_proof-notes/MG_PHASE4_PD208_VERTICAL_LOCAL_ONLY_CONGRUENCE_DEPTH_NOGO_2026-07-29.md).

- Beweisnähe: niedrig; echte Objektbindung, uniforme arithmetische Schranke
  und globale HCT-Transferstärke fehlen.
- Erfolgsaussicht: solide für lokale Struktur-/Kompatibilitätslemmas;
  globale Chance unbekannt. Der Breitenzweig hat jetzt einen präziseren
  Literaturanschluss als der noch mechanismuslose integrale Tiefenzweig.
- Innovation: bekannte Theorie, möglicher neuer Frey/HCT-Anwendungstransfer;
  kein neues allgemeines Prinzip und keine weltweite Originalitätsbehauptung.

Genau ein nächstes Gate: Hypothesenmatrix für Proposition 13.1.1 gegen eine
konkret benannte Frey/HCT-Lokalisierung erstellen, insbesondere Restdarstellung,
lokale Bedingungen, R=T/Freiheit und Abbildung auf die volle Ausnahmefaser.
PASS nur, wenn die Zielobjekte tatsächlich passen; sonst nicht übertragen.
Eine reine Symbolidentifikation oder das Wiederholen von §4 zählt nicht.
Hier noch nicht ausgeführt; keine neue unbeschränkte Familienrechnung gestartet.

CLAIM_BOUNDARY: Exakte abstrakte Modelle, Trennung von Tiefe/Breite und
bekannte Literaturbrücken; kein neues reales Familiennorm-/Orbitgradlemma,
kein LSQG, beta, alpha, K2 oder abc.
