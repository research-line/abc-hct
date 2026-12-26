# Wronskian Linear-Programming Barriers, Belyi–Kummer Schur Orthogonality, and Multipoint Jet Obstructions to Elementary Height Proofs of the abc Conjecture — companion paper v0.3

[Deutsch](README_de.md)

**Wronskian Linear-Programming Barriers, Belyi–Kummer Schur Orthogonality, and Multipoint Jet Obstructions to Elementary Height Proofs of the abc Conjecture**, by Lukas Geiger. Version 0.3, 25 December 2026.

- Zenodo record (v0.3, latest): [10.5281/zenodo.25618731](https://doi.org/10.5281/zenodo.25618731)
- Previous Zenodo records: v0.2 ([10.5281/zenodo.24983258](https://doi.org/10.5281/zenodo.24983258), 8 December 2026) · v0.1 ([10.5281/zenodo.24973379](https://doi.org/10.5281/zenodo.24973379), 8 December 2026)
- Concept DOI (all versions, use for citation): [10.5281/zenodo.24973378](https://doi.org/10.5281/zenodo.24973378)
- Licence: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

This is a companion paper to Paper A ([10.5281/zenodo.21916900](https://doi.org/10.5281/zenodo.21916900)). It proves five unconditional structural no-go theorems (NG-M07, NG-M08, NG-M13, NG-M17, NG-M20) blocking iterated S_3^k root-extraction towers, single-triple Wronskian linear-programming and conic-remainder bounds, Fermat–Kummer pullbacks on C_n x C_n via Galois–Schur orthogonality, cylindrical / multilinear hyperplane systems, and S_3 cross-diagonals and unnormalized Buium p-derivations on (P^1_Z)^m, backed by six cold 5-gate Lean 4 certificates.

Version 0.3 synchronizes full structural, formula, bookmark (14 == 14), hyperlink (96 == 96), and 1:1 page parity (17 == 17 pages) between the English and German editions, incorporates verified bibliography metadata and primary-source scope boundaries, and refines TikZ/LaTeX typography without changing any mathematical theorem, Lean 4 certificate, or computational result.

Claim boundary: Proves unconditional method-class obstructions (NG-M07, NG-M08, NG-M13, NG-M17, NG-M20); makes no claim to prove or refute the abc conjecture.

## Files

- [English PDF (v0.3)](wronskian_multipoint_nogo_v0.3_en.pdf), 17 pages, and [source (v0.3)](wronskian_multipoint_nogo_v0.3_en.tex).
- [German PDF (v0.3)](wronskian_multipoint_nogo_v0.3_de.pdf), 17 pages, and [source (v0.3)](wronskian_multipoint_nogo_v0.3_de.tex).
- Archived initial release: [English PDF (v0.1)](wronskian_multipoint_nogo_v0.1_en.pdf) ([source](wronskian_multipoint_nogo_v0.1_en.tex)) and [German PDF (v0.1)](wronskian_multipoint_nogo_v0.1_de.pdf) ([source](wronskian_multipoint_nogo_v0.1_de.tex)).
- [manifest.json](manifest.json) with SHA-256 and byte counts of all files.

## Build

Run pdfLaTeX from this directory, three passes per language:

```sh
pdflatex -interaction=nonstopmode -halt-on-error wronskian_multipoint_nogo_v0.3_en.tex
pdflatex -interaction=nonstopmode -halt-on-error wronskian_multipoint_nogo_v0.3_de.tex
```

PDF metadata may vary on rebuild; the manifest binds the published PDF bytes.

## Citation

Please cite the concept DOI [10.5281/zenodo.24973378](https://doi.org/10.5281/zenodo.24973378), which always resolves to the latest version.

Copyright © 2026 Lukas Geiger. This paper package is licensed under CC BY 4.0. The repository's MIT licence continues to apply to its software; this directory specifies the paper licence. Third-party results remain attributed to their original authors.
