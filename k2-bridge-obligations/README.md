# Typed Bridge Obligations for Same-Level Congruence Mass: A Bounded Candidate-Class Audit on the Shimura Side — companion paper v0.1

[Deutsch](README_de.md)

**Typed Bridge Obligations for Same-Level Congruence Mass: A Bounded Candidate-Class Audit on the Shimura Side**, by Lukas Geiger. Version 0.1, 8 December 2026.

- Zenodo record (v0.1): [10.5281/zenodo.24973343](https://doi.org/10.5281/zenodo.24973343)
- Concept DOI (all versions, use for citation): [10.5281/zenodo.24973342](https://doi.org/10.5281/zenodo.24973342)
- Licence: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

This is a companion paper to Paper A ([10.5281/zenodo.21916900](https://doi.org/10.5281/zenodo.21916900)). It audits six Shimura-side formula classes against five typed obligations O1–O5 for bounding same-level exceptional congruence mass L_new^exc(E,q), proving a flat local countermodel against special-fiber socle-to-branch inequalities and a characteristic-zero minimal-polynomial degree theorem over the away-Hecke image algebra.

Claim boundary: Bounded candidate-class audit on the Shimura side; no proof of the abc conjecture and no impossibility claim for arbitrary Shimura-curve approaches.

## Files

- [English PDF](K2_Bridge_Obligations_v0.1_en.pdf), 51 pages, and [source](K2_Bridge_Obligations_v0.1_en.tex).
- [German PDF](K2_Bridge_Obligations_v0.1_de.pdf), 54 pages, and [source](K2_Bridge_Obligations_v0.1_de.tex).
- AI-disclosure inputs: [EN](ai_disclosure_STANDARD_en.tex), [DE](ai_disclosure_STANDARD_de.tex).
- [manifest.json](manifest.json) with SHA-256 and byte counts of all files.

## Build

Run pdfLaTeX from this directory, three passes per language:

```sh
pdflatex -interaction=nonstopmode -halt-on-error K2_Bridge_Obligations_v0.1_en.tex
pdflatex -interaction=nonstopmode -halt-on-error K2_Bridge_Obligations_v0.1_de.tex
```

PDF metadata may vary on rebuild; the manifest binds the published PDF bytes.

## Citation

Please cite the concept DOI [10.5281/zenodo.24973342](https://doi.org/10.5281/zenodo.24973342), which always resolves to the latest version.

Copyright © 2026 Lukas Geiger. This paper package is licensed under CC BY 4.0. The repository's MIT licence continues to apply to its software; this directory specifies the paper licence. Third-party results remain attributed to their original authors.
