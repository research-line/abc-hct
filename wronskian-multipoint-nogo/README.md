# Wronskian Linear-Programming Barriers, Belyi–Kummer Schur Orthogonality, and Multipoint Jet Obstructions to Elementary Height Proofs of the abc Conjecture — companion paper v0.1

[Deutsch](README_de.md)

**Wronskian Linear-Programming Barriers, Belyi–Kummer Schur Orthogonality, and Multipoint Jet Obstructions to Elementary Height Proofs of the abc Conjecture**, by Lukas Geiger. Version 0.1, 8 December 2026.

- Zenodo record (v0.1): [10.5281/zenodo.24973379](https://doi.org/10.5281/zenodo.24973379)
- Concept DOI (all versions, use for citation): [10.5281/zenodo.24973378](https://doi.org/10.5281/zenodo.24973378)
- Licence: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

This is a companion paper to Paper A ([10.5281/zenodo.21916900](https://doi.org/10.5281/zenodo.21916900)). It proves five unconditional structural no-go theorems (NG-M07, NG-M08, NG-M13, NG-M17, NG-M20) blocking iterated S_3^k root-extraction towers, single-triple Wronskian linear-programming and conic-remainder bounds, Fermat–Kummer pullbacks on C_n x C_n via Galois–Schur orthogonality, cylindrical / multilinear hyperplane systems, and S_3 cross-diagonals and unnormalized Buium p-derivations on (P^1_Z)^m, backed by six cold 5-gate Lean 4 certificates.

Claim boundary: Proves unconditional method-class obstructions (NG-M07, NG-M08, NG-M13, NG-M17, NG-M20); makes no claim to prove or refute the abc conjecture.

## Files

- [English PDF](wronskian_multipoint_nogo_v0.1_en.pdf), 17 pages, and [source](wronskian_multipoint_nogo_v0.1_en.tex).
- [German PDF](wronskian_multipoint_nogo_v0.1_de.pdf), 16 pages, and [source](wronskian_multipoint_nogo_v0.1_de.tex).
- [manifest.json](manifest.json) with SHA-256 and byte counts of all files.

## Build

Run pdfLaTeX from this directory, three passes per language:

```sh
pdflatex -interaction=nonstopmode -halt-on-error wronskian_multipoint_nogo_v0.1_en.tex
pdflatex -interaction=nonstopmode -halt-on-error wronskian_multipoint_nogo_v0.1_de.tex
```

PDF metadata may vary on rebuild; the manifest binds the published PDF bytes.

## Citation

Please cite the concept DOI [10.5281/zenodo.24973378](https://doi.org/10.5281/zenodo.24973378), which always resolves to the latest version.

Copyright © 2026 Lukas Geiger. This paper package is licensed under CC BY 4.0. The repository's MIT licence continues to apply to its software; this directory specifies the paper licence. Third-party results remain attributed to their original authors.
