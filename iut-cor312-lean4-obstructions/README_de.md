# Maschinengeprüfte Obstruktionen an der numerischen Brücke von Korollar 3.12 in Lean 4 — Gap-Serie-Supplement v0.1

[English](README.md)

**Maschinengeprüfte Obstruktionen an der numerischen Brücke von Korollar 3.12 in Lean 4: Ungekoppelte multiradiale Unbestimmtheit, Produktformel-Gewichtsstarrheit und klassische Theta-Residuen-Gegenbeispiele**, von Lukas Geiger. Version 0.1, 8. Dezember 2026.

- Zenodo-Record (v0.1): [10.5281/zenodo.24985036](https://doi.org/10.5281/zenodo.24985036)
- Concept-DOI (alle Versionen, bitte für Zitate verwenden): [10.5281/zenodo.24985035](https://doi.org/10.5281/zenodo.24985035)
- Lizenz: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

Dies ist das maschinengeprüfte Lean-4-Obstruktions-Supplement zur *abc Gap Series* (Teil 1 Concept-DOI: [10.5281/zenodo.19960781](https://doi.org/10.5281/zenodo.19960781); Begleit-Atlas Paper A Concept-DOI: [10.5281/zenodo.21916900](https://doi.org/10.5281/zenodo.21916900)). Es zertifiziert vier abgeschlossene Satzpakete (`IUT-G1` bis `IUT-G4`) in `leanprover/lean4:v4.36.0` (Mathlib `fc4f59e5`) mit null `sorry`-Token, null eigenen Axiomen, anbieterübergreifender Spezifikationsprüfung und `leanchecker`-C++-Kernel-Replay (archiviert unter [`../supplementary/lean-certificates/iut_gap_series_20261208/`](../supplementary/lean-certificates/iut_gap_series_20261208/)).

Geltungsgrenze: Formale Verifikation präziser mathematischer Obstruktionen und modelltheoretischer Nichtableitbarkeit innerhalb der angegebenen Lean-4-Spezifikationen; ein Beweis oder eine Widerlegung der abc-Vermutung wird nicht beansprucht.

## Dateien

- [Deutsches PDF](IUT_Cor312_Lean4_Obstructions_v0.1_de.pdf), 12 Seiten, und [Quelltext](IUT_Cor312_Lean4_Obstructions_v0.1_de.tex).
- [Englisches PDF](IUT_Cor312_Lean4_Obstructions_v0.1_en.pdf), 12 Seiten, und [Quelltext](IUT_Cor312_Lean4_Obstructions_v0.1_en.tex).
- [manifest.json](manifest.json) mit SHA-256-Prüfsummen und Bytegrößen aller Dateien.

## Übersetzung (Build)

Dreimaliger pdfLaTeX-Lauf je Sprache in diesem Verzeichnis:

```sh
pdflatex -interaction=nonstopmode -halt-on-error IUT_Cor312_Lean4_Obstructions_v0.1_en.tex
pdflatex -interaction=nonstopmode -halt-on-error IUT_Cor312_Lean4_Obstructions_v0.1_de.tex
```

PDF-Metadaten können beim Neubau variieren; das Manifest bindet die veröffentlichten PDF-Bytes.

## Zitierhinweis

Bitte die Concept-DOI [10.5281/zenodo.24985035](https://doi.org/10.5281/zenodo.24985035) zitieren, die stets auf die neueste Version auflöst.

Copyright © 2026 Lukas Geiger. Dieses Paper-Paket steht unter der Lizenz CC BY 4.0. Die MIT-Lizenz des Repositories gilt weiterhin für die Software; dieses Verzeichnis legt die Lizenz der Publikationsdateien fest. Ergebnisse Dritter bleiben ihren jeweiligen Urhebern zugeschrieben.
