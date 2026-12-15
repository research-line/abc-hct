# Alpöge, Anonymous and Claude · What the code shows

[Deutsch](README_de.md) · [Atlas](../paper-a/) · [Checksums](manifest.json)

**How many of the 41 statements does rational abc use?** The published proof term for F02 reaches none of the other 40 public target statements. The five targets of Project 11 do share substantial internal work. The comparison explains what can be learned separately from source imports, definitions and proof terms.

| Papers and sources | PDF | Zenodo |
|---|---|---|
| [The comparison](comparison-v1.0/paper/) | [EN](comparison-v1.0/paper/alpoge_what_lean_revealed_en.pdf) · [DE](comparison-v1.0/paper/alpoge_what_lean_revealed_de.pdf) | [25219531](https://zenodo.org/records/25219531) |
| [Quantitative notes v1.1](bounds-v1.1/paper/) | [EN](bounds-v1.1/paper/abc_explicit_bounds_en.pdf) · [DE](bounds-v1.1/paper/abc_explicit_bounds_de.pdf) | [25233845](https://zenodo.org/records/25233845) |
| [Quantitative notes v1.0](bounds-v1.0/paper/) | [EN](bounds-v1.0/paper/abc_explicit_bounds_en.pdf) · [DE](bounds-v1.0/paper/abc_explicit_bounds_de.pdf) | [25218490](https://zenodo.org/records/25218490) |
| [Forensics](forensics-v0.3/paper/) | [EN](forensics-v0.3/paper/alpoge_41_lean_forensics_en.pdf) · [DE](forensics-v0.3/paper/alpoge_41_lean_forensics_de.pdf) | [25216707](https://zenodo.org/records/25216707) |
| [Reconstruction](reconstruction-v0.1/paper/) | [EN](reconstruction-v0.1/paper/alpoge_abc_reconstruction_en.pdf) · [DE](reconstruction-v0.1/paper/alpoge_abc_reconstruction_de.pdf) | [25215712](https://zenodo.org/records/25215712) |
| [The atlas](../paper-a/v2.2/paper/) | [EN](../paper-a/v2.2/paper/abc_landscape_en.pdf) · [DE](../paper-a/v2.2/paper/abc_landscape_de.pdf) | [25220963](https://zenodo.org/records/25220963) |

The reconstruction records a hypothesis. Start with the comparison for the actual proof path. The forensic paper examines the 41 original files and corrects an earlier general rule about the Ackermann index. For the expression under study with its second argument fixed, `ABC39Index.sharp` identifies **11 + j** as the smallest possible index. Our reconstruction still has an unresolved global hypothesis.

## Inputs and quick checks

The following commands use Python 3.12 and start at the repository root. Set `WORK` to an absolute, fresh scratch directory with the [original statement archive](https://alpo.ge/statements_only.tar.gz). The scripts run offline.

```bash
set -euo pipefail
: "${WORK:?}"
REPO="$PWD"
A="$REPO/alpoge"
C="$A/comparison-v1.0"
I="$A/bounds-v1.0"
K="$A/bounds-v1.1"
L="$REPO/paper-a/v2.2"
T="$WORK/statements_only.tar.gz"
python3.12 "$A/forensics-v0.3/supplementary/scripts/audit_alpoge_41.py" --archive "$T" --out "$WORK/audit.json"
python3.12 "$C/supplementary/scripts/check_stems.py" "$T" "$C/paper/inspect_project11.py"
python3.12 "$A/lean/materialize.py" "$T" "$WORK/reconstruction" --check-only
python3.12 "$I/supplementary/lean/verify_integer_table.py"
python3.12 "$K/supplementary/lean/threshold_offsets.py" > "$WORK/threshold_offsets.csv"
cmp "$WORK/threshold_offsets.csv" "$K/supplementary/lean/threshold_offsets.csv"
python3.12 "$C/tests/test_results.py"
```

The archive is 69,913 bytes with SHA-256 `8320c39d8c43ba74d4ba5d3b2e3bb87a6340764d1c2e5d923d3f99f848636796`. The lexical audit counts 314,896 bytes across 7,424 lines. The [historical Lean probes](forensics-v0.3/supplementary/audit/audit_results_v4_36_0.json) report `sorryAx` for all 41 original placeholders. For new probes add `--workspace` pointing to an appropriate Lean project and use a fresh output path. Use isolation when executing untrusted sources.

Without `--check-only`, `materialize.py` creates 18 files under `ResearchProofs/Projects` and verifies all their hashes. The six historical modules use Lean 4.36.0 and Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. In a Mathlib project configured with `lean_lib ResearchProofs`, compile the modules as follows. See [verification.json](lean/verification.json) for the scope of the historical checks.

```bash
python3.12 "$A/lean/materialize.py" "$T" "$WORK/reconstruction"
(
  cd "$WORK/reconstruction"
  for m in ABC38Bridge ABC38Checks ABC38Iterate ABC38Price ABC38Slope ABC39Index; do
    lake build "ResearchProofs.Projects.$m.Proof"
  done
  lake env lean ResearchProofs/Projects/ABC39Index/Query.lean
)
```

<a id="replay"></a>

## Replay the closed extensions

[Version 1.1](bounds-v1.1/) lowers the top argument of the triple tower from `12n + 90` through `12n + 86` to `12n + 83`. For `n = 0` it improves `82` to `79`. The lower bounds apply to the real inequalities used in Project 11. Arithmetic information about the triples could allow further improvements. The atlas uses version 1.0 for a strict bound and a comparison with `1 + 4374 = 4375`. The paper deduces a finite search.

Place the decompressed [F02 solution from Project 11](https://math.mit.edu/~drew/alpoge-anon-claude/project-11/index.html) in `WORK`. Its size is 2,007,093,454 bytes. Put the Lean 4.36.0 binaries on the search path. All three scripts verify the inputs, append one extension to the unchanged original and run the default kernel and `con-ron --verified`. Allow approximately 2.1 GB of temporary space for each run.

```bash
(
  cd "$WORK"
  cp "$I/paper/ABCBounds.ndjson" "$K/paper/ABCSharp.ndjson" "$L/paper/ABCAtlas.ndjson" .
  python3.12 "$I/supplementary/lean/replay_note.py" > note-replay.json
  python3.12 "$K/supplementary/lean/replay_sharp.py" > sharp-replay.json
  python3.12 "$L/supplementary/lean/replay_atlas.py" > atlas-replay.json
)
```

| Input | Expected declarations | Result |
|---|---:|---|
| `AbcInequalityRationalsProved.solution.ndjson` | 131888 | [F02](comparison-v1.0/supplementary/scripts/check_f02.py) |
| F02 + `ABCBounds.ndjson` | 131943 | [ABCProject11Reduced · ABCProject11Zero](bounds-v1.0/supplementary/lean/replay-note.json) |
| F02 + `ABCSharp.ndjson` | 132093 | [Four inequalities and one function equality](bounds-v1.1/supplementary/lean/replay-sharp.json) |
| F02 + `ABCAtlas.ndjson` | 131947 | [AtlasStrictHeight · AtlasSuperiorTriple](../paper-a/v2.2/supplementary/lean/replay-atlas.json) |

**Start from the original in each case.** Append a single extension per run. The [rebuild guide](certificates/) explains how original proof terms supply the hypotheses in the source lemmas. Check the quantifiers for [note 1.0](bounds-v1.0/supplementary/lean/note_targets.json), [note 1.1](bounds-v1.1/supplementary/lean/sharp_proof_targets.json) and [the atlas](../paper-a/v2.2/supplementary/lean/atlas_proof_targets.json).

## Comparing the sources

The two scripts in the [comparison paper](comparison-v1.0/paper/) match the PDF attachments. They read data only. For the census place the 14 [source archives](https://math.mit.edu/~drew/alpoge-anon-claude/source/index.html), `tarballs.sha256` and `statements_only.tar.gz` in the working directory. For the proof traces add the five decompressed solutions for F02, F09, F16, F18 and F26 and the F02 challenge. Use ordinary Python with assertions enabled.

```bash
(
  cd "$WORK"
  python3.12 "$C/paper/census.py"
  python3.12 "$C/paper/inspect_project11.py"
)
```

The [audit tables](comparison-v1.0/supplementary/audit/) document shared imports, the first difference and dependencies. `ABCComparison.lean` uses the statement definitions. `ABCBinary.lean` also imports `P.M42316` from the original project. Both use the Lean 4.34.1 environment of the original project.

The bilingual papers by Lukas Geiger are available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). To build them, run pdfLaTeX three times on each source from its own directory, keeping the attachments alongside it. See [source acknowledgments](comparison-v1.0/NOTICE.md) and the bundled licenses for third-party inputs and software.
