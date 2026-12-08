# Atkin–Lehner Sector Bounds, Universal l-Power Saturation, and Explicit Prime-Power Elimination via Frey Curves — companion paper v0.1

[Deutsch](README_de.md)

**Atkin–Lehner Sector Bounds, Universal l-Power Saturation, and Explicit Prime-Power Elimination via Frey Curves**, by Lukas Geiger. Version 0.1, 8 December 2026.

- Zenodo record (v0.1): [10.5281/zenodo.24973400](https://doi.org/10.5281/zenodo.24973400)
- Concept DOI (all versions, use for citation): [10.5281/zenodo.24973399](https://doi.org/10.5281/zenodo.24973399)
- Licence: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

This is a companion paper to Paper A ([10.5281/zenodo.21916900](https://doi.org/10.5281/zenodo.21916900)). It proves unconditional universal l-power oldform saturation 0 <= v_l(deg phi_E) - v_l(r_E^{new,eps}) <= v_l(c_old(E)) <= v_l(Phi(E)) for all primes l >= 5 on minimal squarefree Frey curves with full rational 2-torsion, a Petersson-free Atkin–Lehner sector bound log r_E^{new,eps} << N_E / 2^{omega(N_E)} + N_E^{1/2+o(1)}, the exact Euclidean covolume projection identity and split-prime resultant demarcation (NG-M19a/b), and unconditional elimination of p = 3 and all 300/301 odd prime bases 5 <= p <= 2000 (p != 17) on |p^r - q^s| = 16 for r, s >= 5, gcd(rs,6)=1 alongside the Neumann–Setzer escape theorem (NG-M14), backed by nine cold 5-gate Lean 4 certificates.

Claim boundary: Standalone unconditional modular and Diophantine theorems; polynomial sector congruence bounds for bounded omega(N_E) and primes p, q > 2000 on |p^r - q^s| = 16 remain open within this Frey-curve framework.

## Files

- [English PDF](frey_sector_saturation_router_v0.1_en.pdf), 18 pages, and [source](frey_sector_saturation_router_v0.1_en.tex).
- [German PDF](frey_sector_saturation_router_v0.1_de.pdf), 17 pages, and [source](frey_sector_saturation_router_v0.1_de.tex).
- [manifest.json](manifest.json) with SHA-256 and byte counts of all files.

## Build

Run pdfLaTeX from this directory, three passes per language:

```sh
pdflatex -interaction=nonstopmode -halt-on-error frey_sector_saturation_router_v0.1_en.tex
pdflatex -interaction=nonstopmode -halt-on-error frey_sector_saturation_router_v0.1_de.tex
```

PDF metadata may vary on rebuild; the manifest binds the published PDF bytes.

## Citation

Please cite the concept DOI [10.5281/zenodo.24973399](https://doi.org/10.5281/zenodo.24973399), which always resolves to the latest version.

Copyright © 2026 Lukas Geiger. This paper package is licensed under CC BY 4.0. The repository's MIT licence continues to apply to its software; this directory specifies the paper licence. Third-party results remain attributed to their original authors.
