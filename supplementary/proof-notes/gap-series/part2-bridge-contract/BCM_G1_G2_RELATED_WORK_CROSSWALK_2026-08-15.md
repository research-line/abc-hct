# BCM-G1/G2 — Related-Work- und Evidenzebenen-Crosswalk (Worker-Lieferung, abgenommen)

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21960476` · Version v0.3 DOI: `10.5281/zenodo.23095881`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

> **NACHTRAGS-HINWEIS (Stand 2026-09-24):** Ein R22-Nachtrag begrenzt den historischen Literatur-Negativbefund auf den gesichteten Korpus; der Originaltext bleibt erhalten.

**Datum:** 2026-08-15 · **Worker:** t4-bib (independent-review-pass) · **Abnahme:** Operator (independent-review-pass),
Verifikationswege geprueft (Crossref-API, arXiv-API, PDF-Titelseiten).
**Zweck:** P0-Gate BCM-G1/G2 fuer Teil 2 (Related-Work-Sektion 1 + Abgrenzungen).
**Kernbefunde fuer das Manuskript:**
1. Fuenf Hauptabgrenzungen markiert (Andersen 2020; Scholze LTE 2022; McConnell et
   al. Certifying Algorithms 2011 = naechster Verwandter; Rushby 2015; Aberdein 2023).
2. ZIRKEL-WARNUNG: arXiv:2505.10568 (Kontroversen-Report) ist von K. JOSHI selbst —
   Parteistellungnahme der in Teil 4 auditierten Partei, nur als solche zitieren.
3. Zitierfaehiger Negativbefund: Es existiert KEINE begutachtete unabhaengige
   wissenschaftshistorische Detailanalyse der abc/IUT-Kontroverse — nur Partei-
   Primaerliteratur, Journalismus und allgemeine Dissens-Theorie.
   > **NACHTRAG [R 2026-09-24] — IRREFÜHREND:** Die Crossref-/arXiv-/Titelseiten-Prüfung der hier ausgewählten 19 Arbeiten belegt **nicht** die weltweite Nicht-Existenz einer unabhängigen begutachteten Detailanalyse. Belastbar ist nur: Im am 2026-08-15 gesichteten und hier dokumentierten Korpus wurde keine solche Arbeit identifiziert. Vor erneuter globaler Neuheits-/Negativaussage ist eine gezielte aktuelle Literaturrecherche mit Suchscope und Stichtag nötig. **Beleg:** Dieser Crosswalk §e und `../../../_inventur/global/berichte/R22-FINAL-AUDIT-20260924-01.md` (vom Projektroot; hier entsprechend eine Ebene mehr); `TODO.md` R22-Nachtrag. Wer/was: independent-review-pass, Review-s Kontroll-(b)-Transferbefund am Originalort begrenzt.
4. Zitierfallen: mathlib-Titel in Crossref kleingeschrieben; GSN-Standard ohne
   Reportnummer auf offizieller Zitierseite; Mochizuki-Report datiert Feb 2019.

--- WORKER-LIEFERUNG (verbatim) ---

## Feld a) Proof Auditing / Peer-Review-Methodik

- **a1 [HAUPT]** L. E. Andersen, "Acceptable gaps in mathematical proofs", Synthese 197(1) (2020), 233–247. DOI 10.1007/s11229-018-1778-8. — Wann gilt eine Beweisluecke als zulaessig (normative Sachbewertung). Abgrenzung: Wir pruefen nur Vertrags-VOLLSTAENDIGKEIT der Darstellung; formvollstaendig ≠ wahr.
- a2 De Millo/Lipton/Perlis, "Social processes and proofs of theorems and programs", CACM 22(5) (1979), 271–280. DOI 10.1145/359104.359106. — Beweisakzeptanz als sozialer Prozess. Abgrenzung: unser Pruefbogen ist prozessunabhaengig.
- a3 L. E. Andersen, "On the Nature and Role of Peer Review in Mathematics", Accountability in Research 24(3) (2017), 177–192. DOI 10.1080/08989621.2016.1274885. — Was Gutachter real pruefen. Abgrenzung: Instrument vs. Prozessbeschreibung.
- a4 J. Avigad, "Reliability of mathematical inference", Synthese 198(8) (2021), 7377–7399. DOI 10.1007/s11229-019-02524-y. — Zuverlaessigkeit informeller Inferenz. Abgrenzung: wir adressieren den Transport-Sonderfall mit numerischem Membership-Claim.

## Feld b) Formale Verifikation / Lean

- **b1 [HAUPT]** P. Scholze, "Liquid Tensor Experiment", Experimental Mathematics 31(2) (2022), 349–354. DOI 10.1080/10586458.2021.1926016. — Strittiges Eigenresultat bewusst dem maschinellen Vertrag unterworfen. Abgrenzung: LTE loest die Wahrheitsfrage durch teure Vollformalisierung mit Autor-Mitwirkung; wir die Formfrage am Text, in Stunden, auch ohne Autor.
- b2 mathlib Community, "The Lean Mathematical Library", CPP 2020, 367–381. DOI 10.1145/3372885.3373824. (Crossref fuehrt Titel kleingeschrieben — Publikationsschreibung verwenden.) — Infrastruktur formaler Vertraege. Abgrenzung: wir arbeiten auf natuerlichsprachlichen Texten.
- b3 Buzzard/Commelin/Massot, "Formalising perfectoid spaces", CPP 2020, 299–312. DOI 10.1145/3372885.3373830. — Kosten der Formalisierung moderner arith. Geometrie. Abgrenzung: begruendet den Bedarf eines leichtgewichtigen Formkriteriums.
- b4 Hales et al., "A formal proof of the Kepler conjecture", Forum of Math., Pi 5 (2017), e2. DOI 10.1017/fmp.2017.1. — Vollverifikation nach gescheitertem Review. Abgrenzung: wir setzen VOR dem Review an und machen die Pruefstelle benennbar.

## Feld c) Zertifikats-Interfaces (Informatik)

- **c1 [HAUPT]** McConnell/Mehlhorn/Naeher/Schweitzer, "Certifying algorithms", Computer Science Review 5(2) (2011), 119–161. DOI 10.1016/j.cosrev.2010.09.009. — Zeuge + einfacher Pruefer; strukturell naechster Verwandter. Abgrenzung: dort zertifiziert der ERZEUGER Korrektheit einer Ausgabe; bei uns auditiert ein DRITTER nachtraeglich die Vertragsvollstaendigkeit eines fremden Transportarguments — ohne Korrektheitsaussage.
- c2 G. C. Necula, "Proof-carrying code", POPL '97, 106–119. DOI 10.1145/263699.263712. — Produzent liefert maschinenpruefbaren Beweis zur vereinbarten Policy. Abgrenzung: wir rekonstruieren die fehlende Vereinbarung nachtraeglich und zeigen, wo sie nie geschlossen wurde.
- c3 Blum/Kannan, "Designing programs that check their work", J. ACM 42(1) (1995), 269–291. DOI 10.1145/200836.200880. — Laufzeit-Ergebnispruefer. Abgrenzung: wir pruefen eine einmalige Argumentationsstelle im Text.

## Feld d) Assurance/Safety Cases (GSN)

- **d1 [HAUPT]** J. Rushby, "The Interpretation and Evaluation of Assurance Cases", SRI-CSL-15-01, SRI International, Juli 2015. URL csl.sri.com/users/rushby/papers/sri-csl-15-1-assurance-cases.pdf. — Wann traegt ein strukturiertes Argument (Defeater, Bestaetigungsfehler). Abgrenzung: Rushby bewertet Ueberzeugungskraft graduell; unser Ledger vergibt binaere Formurteile je Zeile.
- d2 ACWG, "Goal Structuring Notation Community Standard (Version 3)", SCSC, 2021. URL scsc.uk/r1386.pdf. (Offizielle Zitierseite OHNE Reportnummer; Kuerzel SCSC-141C nicht uebernommen.) — Notation zur Trennung Claim/Argument/Evidenz. Abgrenzung: GSN ist inhaltsleer-generisch; unsere 7 Vertragsbestandteile sind inhaltlich bestimmt.
- d3 Bloomfield/Rushby, "Assurance 2.0: A Manifesto", arXiv:2004.10474v3 (rev. 14.01.2021). — Explizite Defeater-Pflicht. Abgrenzung: Zulassungskontext vs. reines Lese-Instrument.

## Feld e) Fehleranalysen & Kontroversen-Methodik

- **e1 [HAUPT]** A. Aberdein, "Deep Disagreement in Mathematics", Global Philosophy 33(1) (2023), Art. 17. DOI 10.1007/s10516-023-09653-7 (arXiv:2210.16488). — Warum tiefe Dissense persistieren. Abgrenzung: wir lokalisieren die exakte strittige Uebertragungszeile, ohne Parteinahme.
- e2 Scholze/Stix, "Why abc is still a conjecture", unveroeff. Manuskript (version of 16 July 2018). — Referenzfall stellengenauer Fehleranzeige. Abgrenzung: wir liefern das verallgemeinerte, uebertragbare Raster.
- e3 S. Mochizuki, "Report on Discussions ... Concerning IUTch", Februar 2019 (NICHT als 2018 zitieren). URL kurims.kyoto-u.ac.jp/~motizuki/Rpt2018.pdf. — Gegendarstellung; belegt Aneinander-Vorbeireden ohne gemeinsames Formraster.
- e4 D. Castelvecchi, "Mathematical proof that rocked number theory will be published", Nature 580 (2020), 177. DOI 10.1038/d41586-020-00998-2. — institutioneller Bruch dokumentiert.
- e5 K. Joshi, "Final Report on the Mochizuki–Scholze–Stix Controversy", arXiv:2505.10568v1 (29.04.2025, 8 S.). — **ZIRKEL-WARNUNG: Parteistellungnahme des in Teil 4 auditierten Autors — nie als unabhaengige Fallanalyse zitieren.**

## Worker-Abweichungsvermerke (uebernommen)

Feld e) 5 Eintraege (Paar e2/e3 nur gemeinsam aussagekraeftig); Feld d) bewusst 3
(Kelly&Weaver 2004 zugunsten des Community-Standards weggelassen); Verifikation
ausschliesslich Crossref-API/arXiv-API/PDF-Titelseiten.
