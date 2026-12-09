# R21 — Astra-Originalprüfung: Domäne, E2-Beträge und Hull

> **Curated Proof-Note Archive (`research-line/abc-hct`, Policy P-007 Release · December 2026)**
> **Author:** LG (Lukas Geiger, ORCID `0009-0005-7296-1534`) · **Publication Binding:** Concept DOI: `10.5281/zenodo.21924253` · Version v1.2 DOI: `10.5281/zenodo.23092166`
> *Path- and host-sanitized archival release of the research proof note accompanying the published corpus. No claim beyond the scope of the corresponding published preprint is asserted.*

**Status [P 2026-09-24]:** Dokumentarische Phase-1-Nacharbeit nach Astra-6/max-`STOP/NACHARBEIT`; keine Änderung an EN/GER-TeX, PDFs, Builds oder Zenodo. Voller [Astra-Befund](../../../../_inventur/global/berichte/R21-ASTRA-ENDBEFUND-1-2026-09-24.md), von Astra angeforderter [Fable-Spezialcheck](../../../../_inventur/global/berichte/R21-FABLE-ASTRA-ZWEITPRUEFUNG-ERGEBNIS-2026-09-24.md). Jeder unten genannte Quellschluss gilt nur im angegebenen Scope.

## R21-E01 — ATS-IV-Domäne (K7)

Visueller Primärcheck der lokalen ATS-IV-v2-PDF, SHA256 `ef8851fe656c705f7e9881778b4dd0c592c9f35a2980be6a335412a15542547a`, S. 13: `x∈\overline L^*` und beide Funktionsdomänen mit `\overline L^*`. EN Z. 393, 1393–1398 und GER Z. 417, 1444–1449 geben `L^*` ohne Überstrich wieder. Die historische Rückkorrektur des Sternchens lässt **diesen** Quellenfehler bestehen. Daraus kann der Ausschluss einer Variation nur auf `\overline L\setminus L` nicht aus IV:545 allein gefolgert werden. Separat nennt ATS II½ S. 54–55, Thm. 8.7.1, wirklich `x∈L^*` und allgemeine Striktheit; EN 1397/GER 1448 lassen dort den Stern aus. Diese zweite Quelle ist ein eigenständiges Textindiz, kein Ersatz für den falschen IV-Anker. F-NEU-1 bleibt eine offene Korrespondenzfrage, nicht pauschal verworfen oder bewiesen.

## R21-E02 — ATS-IV-E2-Beträge (K7)

Dieselbe ATS-IV-v2-PDF S. 66, Thm. 6.10.1, setzt außen um beide `logVol(hull(...))`-Terme Betragsstriche. Aktuelles EN Z. 949–950 / GER Z. 989–990 lässt beide Paare weg. `|a|=|b|` impliziert ohne gemeinsame Vorzeichenbindung nicht `a=b`. Eine solche Bindung für exakt die indizierten Hüllen und Volumenkonventionen ist in R21 nicht nachgewiesen. Der indizierte Transport A10 wäre eine mögliche **hinreichende stärkere** Route, nicht bereits als notwendig oder ausgeführt belegt. E1s frühere Betragskorrektur bleibt separat gültig.

## R21-E03 — pauschale Hull-/Konvexhüllenidentifikation (K4)

ATS III v4 lokale PDF S. 125–127 (§§9.10.7–9.10.8), SHA256 `86a92ca893e774e1ea591ed9825a30627f3f19d8df0b26b7f5855dc0923f0429`: Der holomorphe Hull ist über Ganzheitsringe der Körperkomponenten der Tensoralgebra definiert. Gegenfall im erklärten allgemeinen Scope: `E/Q_p` unverzweigt quadratisch, `E_1=E`, `E_2=Q_p`, `f=id`, `U=Z_p·1`. `U` ist kompakt und bereits `Z_p`-konvex; sein konvexer Abschluss ist `U`. Der kleinste §9.10.7-Hull der Form `λ O_E` mit `U⊂λ O_E` ist `O_E`: `1∈λ O_E` bei `λ∈O_E\setminus{0}` erzwingt eine Einheit. `O_E` hat `Z_p`-Rang 2 und ist echt größer als `Z_p·1`. Daher ist die pauschale Gleichsetzung in der R-E2-Note §1 Nr. 4 und EN/GER-Paper **widerlegt**. Für engere Mochizuki-„tensor product regions“ wurde die Zulässigkeit dieses U nicht belegt; ATS III Prop. 9.10.8.1(3) und Thm. 9.11.1 werden hier nicht insgesamt widerlegt. Nur `conv(U)⊆hull(U)` folgt allgemein aus Konvexität des Hulls und `U⊆hull(U)`.

Die von Fable vorgeschlagene Ersatzbegründung über die kanonische Zerlegung endlicher étaler `Q_p`-Algebren ist **kein bestätigtes positives Maßresultat**. Sie braucht gebundene Algebra-Isomorphie, Integralstrukturen, konkrete Mengen, Gewichte und für E2 den A10-Pfeil samt Theta-Mengenbild. Bis zu diesem Nachweis: Klasse-T-/Maßpinnungs- und „vollständig aufgelöst“-Folgerung **OFFEN**, nicht als PASS weitergeben.

## R21-E04 — getrennte Prüfpunkte, nicht zur Fehlerzahl addiert

ATS II½ Prop. 8.3.1 behauptet Nichtkonstanz der definierten normierten Höhe auf `P^n(\overline L)`; im Beweis kommt ein unnormierter lokaler Betrag vor. Behauptung, Beweisweg und Definitionsbereich dürfen nicht als bloß zwei verschiedene Objekte „aufgelöst“ werden. A9s Unterscheidung zwischen Normpotenz und normalisiertem additivem Haarmaß muss im EN-Zweig B/§6 konsistent sein: auf `Q_p` bleibt `m(Z_p)=1`, `m(pZ_p)=p^{-1}`, während `|p|_p^c=p^{-c}`. Ein positiver Maßtransfer „bis auf c“ ist vor kompatibler Maß-/Gewichtsbindung nicht bewiesen. Dieser Punkt ist zunächst K3-Prüffrage, nicht vierter bestätigter Fehler.

**Readback-/Publikationsgrenze:** Projekt-Manuskripte, PDFs und veröffentlichte Records unverändert. Nachträge und Register dürfen Fehlerstatus dokumentieren; sie ersetzen keine spätere versionierte Paperkorrektur. Die drei Befunde schließen weder ATS noch abc global und entwerten nicht das eng bewiesene Lemma 1.
