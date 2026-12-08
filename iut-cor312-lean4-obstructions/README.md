# Machine-Checked Obstructions to the Corollary 3.12 Numerical Bridge in Lean 4 — Gap Series supplement v0.1

[Deutsch](README_de.md)

**Machine-Checked Obstructions to the Corollary 3.12 Numerical Bridge in Lean 4: Uncoupled Multiradial Indeterminacy, Product-Formula Weight Rigidity, and Classical Theta-Residual Counterexamples**, by Lukas Geiger. Version 0.1, 8 December 2026.

- Zenodo record (v0.1): [10.5281/zenodo.24985036](https://doi.org/10.5281/zenodo.24985036)
- Concept DOI (all versions, use for citation): [10.5281/zenodo.24985035](https://doi.org/10.5281/zenodo.24985035)
- Licence: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

This is the machine-checked Lean 4 obstruction supplement to the *abc Gap Series* (Part 1 Concept DOI: [10.5281/zenodo.19960781](https://doi.org/10.5281/zenodo.19960781); Companion Atlas Paper A Concept DOI: [10.5281/zenodo.21916900](https://doi.org/10.5281/zenodo.21916900)). It certifies four self-contained theorem packages (`IUT-G1` through `IUT-G4`) in `leanprover/lean4:v4.36.0` (Mathlib `fc4f59e5`) with zero `sorry` tokens, zero custom axioms, cross-provider adversarial specification review, and `leanchecker` C++ kernel replay (archived under [`../supplementary/lean-certificates/iut_gap_series_20261208/`](../supplementary/lean-certificates/iut_gap_series_20261208/)).

Claim boundary: Formal verification of exact mathematical obstructions and model-theoretic non-derivability within the stated Lean 4 specifications; no proof or disproof of the abc conjecture is claimed.

## Files

- [English PDF](IUT_Cor312_Lean4_Obstructions_v0.1_en.pdf), 12 pages, and [source](IUT_Cor312_Lean4_Obstructions_v0.1_en.tex).
- [German PDF](IUT_Cor312_Lean4_Obstructions_v0.1_de.pdf), 12 pages, and [source](IUT_Cor312_Lean4_Obstructions_v0.1_de.tex).
- [manifest.json](manifest.json) with SHA-256 and byte counts of all files.

## Build

Run pdfLaTeX from this directory, three passes per language:

```sh
pdflatex -interaction=nonstopmode -halt-on-error IUT_Cor312_Lean4_Obstructions_v0.1_en.tex
pdflatex -interaction=nonstopmode -halt-on-error IUT_Cor312_Lean4_Obstructions_v0.1_de.tex
```

PDF metadata may vary on rebuild; the manifest binds the published PDF bytes.

## Citation

Please cite the concept DOI [10.5281/zenodo.24985035](https://doi.org/10.5281/zenodo.24985035), which always resolves to the latest version.

Copyright © 2026 Lukas Geiger. This paper package is licensed under CC BY 4.0. The repository's MIT licence continues to apply to its software; this directory specifies the paper licence. Third-party results remain attributed to their original authors.
