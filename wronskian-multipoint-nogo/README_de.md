# Wronski-Linearprogrammierungs-Barrieren, Belyi–Kummer-Schur-Orthogonalität und Mehrpunkt-Jet-Obstruktionen gegen elementare Höhenbeweise der abc-Vermutung — Begleitarbeit v0.3

[English](README.md)

**Wronski-Linearprogrammierungs-Barrieren, Belyi–Kummer-Schur-Orthogonalität und Mehrpunkt-Jet-Obstruktionen gegen elementare Höhenbeweise der abc-Vermutung**, von Lukas Geiger. Version 0.3, 25. Dezember 2026.

- Zenodo-Eintrag (v0.3, aktuell): [10.5281/zenodo.25618731](https://doi.org/10.5281/zenodo.25618731)
- Frühere Zenodo-Einträge: v0.2 ([10.5281/zenodo.24983258](https://doi.org/10.5281/zenodo.24983258), 8. Dezember 2026) · v0.1 ([10.5281/zenodo.24973379](https://doi.org/10.5281/zenodo.24973379), 8. Dezember 2026)
- Concept-DOI (alle Versionen, zum Zitieren verwenden): [10.5281/zenodo.24973378](https://doi.org/10.5281/zenodo.24973378)
- Lizenz: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

Dies ist eine Begleitarbeit zu Paper A ([10.5281/zenodo.21916900](https://doi.org/10.5281/zenodo.21916900)). Sie beweist fünf unbedingte strukturelle No-Go-Sätze (NG-M07, NG-M08, NG-M13, NG-M17, NG-M20) gegen iterierte S_3^k-Wurzelzug-Türme, Einzeltripel-Wronski-LP- und Kegelschnitt-Schranken, Fermat–Kummer-Rückzüge auf C_n x C_n über Galois–Schur-Orthogonalität, Zylinder-/Multilinear-Hyperebenensysteme sowie S_3-Kreuzdiagonalen und unnormierte Buium-p-Derivationen auf (P^1_Z)^m, gestützt durch sechs kalte 5-Gate-Lean-4-Zertifikate.

Version 0.3 stellt die vollständige Struktur-, Formel-, Lesezeichen- (14 == 14), Link- (96 == 96) und 1:1-Seitenparität (17 == 17 Seiten) zwischen englischer und deutscher Ausgabe her, übernimmt die verifizierten Literatur- und Verifikationsgrenzen aus dem Quellencheck und bereinigt die LaTeX-/TikZ-Typografie ohne Änderung der mathematischen Sätze, Lean-4-Zertifikate oder Korpusrechnungen.

Anspruchsgrenze: Beweist unbedingte Methodenklassen-Obstruktionen (NG-M07, NG-M08, NG-M13, NG-M17, NG-M20); erhebt keinen Anspruch auf einen Beweis oder eine Widerlegung der abc-Vermutung.

## Dateien

- [Englisches PDF (v0.3)](wronskian_multipoint_nogo_v0.3_en.pdf), 17 Seiten, und [Quelle (v0.3)](wronskian_multipoint_nogo_v0.3_en.tex).
- [Deutsches PDF (v0.3)](wronskian_multipoint_nogo_v0.3_de.pdf), 17 Seiten, und [Quelle (v0.3)](wronskian_multipoint_nogo_v0.3_de.tex).
- Archivierte Erstausgabe: [Englisches PDF (v0.1)](wronskian_multipoint_nogo_v0.1_en.pdf) ([Quelle](wronskian_multipoint_nogo_v0.1_en.tex)) und [Deutsches PDF (v0.1)](wronskian_multipoint_nogo_v0.1_de.pdf) ([Quelle](wronskian_multipoint_nogo_v0.1_de.tex)).
- [manifest.json](manifest.json) mit SHA-256-Prüfsummen und Bytegrößen aller Dateien.

## Kompilierung

Aus diesem Verzeichnis dreimal je Sprache mit pdfLaTeX übersetzen:

```sh
pdflatex -interaction=nonstopmode -halt-on-error wronskian_multipoint_nogo_v0.3_en.tex
pdflatex -interaction=nonstopmode -halt-on-error wronskian_multipoint_nogo_v0.3_de.tex
```

## Zitierweise

Bitte über die Concept-DOI [10.5281/zenodo.24973378](https://doi.org/10.5281/zenodo.24973378) zitieren, die stets auf die neueste Version verweist.

Copyright © 2026 Lukas Geiger. Dieses Paper-Paket steht unter CC BY 4.0. Für die Software des Repositorys gilt weiterhin die MIT-Lizenz.
