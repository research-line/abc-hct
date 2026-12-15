# The abc Landscape · Paper A v2.2

[Deutsch](README_de.md) · [Zenodo v2.2](https://zenodo.org/records/25220963) · [All versions](https://doi.org/10.5281/zenodo.21916900)

**An Atlas of Proofs, Open Routes and Obstructions** by Lukas Geiger. The new edition follows **1 + 8 = 9** through three questions. How many exceptional sums can fit into an interval? Which prime would have to satisfy an impossible divisibility condition? What property of a Frey curve would have to hold for every sum?

- [English, 54 pages](v2.2/paper/abc_landscape_en.pdf) · [LaTeX](v2.2/paper/abc_landscape_en.tex)
- [German, 58 pages](v2.2/paper/abc_landscape_de.pdf) · [LaTeX](v2.2/paper/abc_landscape_de.tex)
- [Checksums](v2.2/manifest.json) · [Two checker runs](v2.2/supplementary/lean/replay-atlas.json) · [Statement types and dependencies](v2.2/supplementary/lean/atlas_proof_targets.json)

The atlas covers the proofs by OpenAI and by Alpöge, Anonymous and Claude. It records progress on our own approaches, including selected routes from Paper B. The passage from individual Frey curves to a uniform estimate remains open.

The Project 11 extension proves a strict height bound and a comparison with a particular triple. The paper uses these results to obtain a finite search. The [instructions and inputs](../alpoge/) distinguish the two checked theorems from the subsequent written argument. For the atlas, append only `ABCAtlas.ndjson` to the original F02 solution.

To typeset either edition, run `pdflatex -interaction=nonstopmode -halt-on-error abc_landscape_en.tex` or its German counterpart three times from `v2.2/paper`. Keep the four attachments alongside the source. The papers are available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). See the notice supplied with the paper for Mathlib.

## Archived edition v2.1

**From Landscape to Atlas: Multi-Route Cartography of an Ongoing Expedition Toward the *abc* Conjecture** (Zenodo series title: *The abc Landscape: Multi-Route Cartography of an Ongoing Expedition*), by Lukas Geiger. Version 2.1, 8 December 2026.

- Zenodo record (v2.1): [10.5281/zenodo.24978074](https://doi.org/10.5281/zenodo.24978074)
- Concept DOI (all versions, use for citation): [10.5281/zenodo.21916900](https://doi.org/10.5281/zenodo.21916900)
- Licence: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

Version 2.1 consolidates the Parshin–Moret-Bailly pencil/nef obstruction (Class VI, companion [10.5281/zenodo.24046159](https://doi.org/10.5281/zenodo.24046159)), the 2-adic modular-degree measurement across 10,619 semistable isogeny classes (`N <= 499,290`), the December 2026 closure wave `NG-M07`–`NG-M20` and positive Frey-sector bounds (companions [10.5281/zenodo.24973342](https://doi.org/10.5281/zenodo.24973342), [10.5281/zenodo.24973378](https://doi.org/10.5281/zenodo.24973378), [10.5281/zenodo.24973399](https://doi.org/10.5281/zenodo.24973399)), eighteen cold 5-gate `0 sorry` Lean 4 certificates (`leanprover/lean4:v4.36.0`), and a factual state-of-the-art demarcation relative to L. Alpöge's December 7, 2026 Lean 4 specification archive (companion forensic audit [10.5281/zenodo.24977938](https://doi.org/10.5281/zenodo.24977938)). No proof of the *abc* conjecture is claimed within this programme.

### Files

- [English PDF](abc_landscape_v2.1_en.pdf), 46 pages, and [source](abc_landscape_v2.1_en.tex).
- [German PDF](abc_landscape_v2.1_de.pdf), 49 pages, and [source](abc_landscape_v2.1_de.tex).
- AI-disclosure inputs: [EN](ai_disclosure_STANDARD_en.tex), [DE](ai_disclosure_STANDARD_de.tex).
- [manifest.json](manifest.json) with the file hashes of the archived package.

### Build

Run pdfLaTeX from this directory, three passes per language:

```sh
pdflatex -interaction=nonstopmode -halt-on-error abc_landscape_v2.1_en.tex
pdflatex -interaction=nonstopmode -halt-on-error abc_landscape_v2.1_de.tex
```

Copyright © 2026 Lukas Geiger. This paper package is licensed under CC BY 4.0.
