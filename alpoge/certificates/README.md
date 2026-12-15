# Rebuilding the Project 11 certificates

[Overview](../README.md) · [Deutsch](../README_de.md)

Use this directory to reproduce the **bytes** of the three published extensions. To check the theorems directly, use the [replay instructions](../README.md#replay) instead. Both workflows start with the same original proof. Each extension is complete relative to that proof.

## Inputs

Use a fresh scratch directory on a machine with ample memory and at least 15 GB free for the exported proofs and intermediate files. The commands below use Bash, Python 3.12 with assertions enabled, and the original Lean binaries. Run these steps from the repository root with absolute paths for `WORK`, `ML`, `LEAN434` and `LEAN436`.

| Variable | Contents |
|---|---|
| `WORK` | Fresh directory containing the public [statement archive](https://alpo.ge/statements_only.tar.gz) named `statements_only.tar.gz` and the decompressed [Project 11 solution](https://math.mit.edu/~drew/alpoge-anon-claude/project-11/index.html) named `AbcInequalityRationalsProved.solution.ndjson` |
| `LEAN434` | Lean 4.34.1 installation, commit `5045d0056413266e57c625dcd7c365b10e377c52` |
| `ML` | Mathlib checkout at `d13f23b723b8a846827a245b89c10fc7d3f11612`, with the Lean 4.34.1 build and all dependencies already available |
| `LEAN436` | Lean 4.36.0 installation with source, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9` |

The exporter is the Apache-2.0 `LeanExport/Basic.lean` supplied with Lean 4.36.0, **compiled from source with 4.34.1** for this step. The two compiler environments remain separate. The table in [prepare.py](prepare.py) pins each source. It reads a single regular archive member into memory, removes exactly the placeholder theorem of F02, and checks the resulting definitions. The historical module name `Note3` matters for the raw export. Its source is byte-identical to `ABCBounds.lean`.

## Compile and export

```bash
set -euo pipefail
REPO="$PWD"
S="$REPO/alpoge/certificates"
: "${WORK:?}" "${ML:?}" "${LEAN434:?}" "${LEAN436:?}"
test "$(git -C "$ML" rev-parse HEAD)" = d13f23b723b8a846827a245b89c10fc7d3f11612
cd "$WORK"
python3.12 "$S/prepare.py" statements_only.tar.gz "$LEAN436/src/lean/LeanExport/Basic.lean" clean
(
  cd clean
  export PATH="$LEAN434/bin:$PATH" LEAN_NUM_THREADS=2
  export LEAN_PATH="$PWD:$ML/.lake/build/lib/lean"
  for dir in "$ML"/.lake/packages/*/.lake/build/lib/lean; do
    export LEAN_PATH="$LEAN_PATH:$dir"
  done
  lean --version
  for m in LeanExport/Basic Statements/AbcInequalityRationals Note3 ABCBounds ABCAtlas ABCSharp; do
    lean -j2 -o "$m.olean" "$m.lean"
  done
  lean -j2 --run LeanExportI.lean ABCBounds.reduced ABCBounds.at_zero ABCBounds.alternate ABCBounds.rounding_limit > Note3.ndjson
  lean -j2 --run LeanExportAtlas.lean ABCAtlas.strict_max ABCAtlas.beat > AtlasRaw.ndjson
  lean -j2 --run LeanExportSharp.lean ABCSharp.uniform ABCSharp.square ABCSharp.logarithmic ABCSharp.excess ABCSharp.optimal_uniform ABCSharp.optimal_square ABCSharp.window ABCSharp.sandwich ABCSharp.early ABCSharp.frontier_uniform ABCSharp.frontier_square ABCSharp.jump ABCSharp.growth_iff ABCSharp.best ABCSharp.envelope_bits ABCSharp.uniform_bits > SharpRaw.ndjson
)
```

The following SHA-256 values were obtained on arm64 macOS. Kernel acceptance is separate from byte comparison.

| Raw export | SHA-256 |
|---|---|
| `Note3.ndjson` | `84d121ab2caa3ccf622b81361e78bb44afc8fbe1ffbdcc2d3a2e340373e5d611` |
| `AtlasRaw.ndjson` | `89d9fb84e41f38c90bd1c908ff54d6b2abbfbe2a1e49361b1ba76ab5b4c39840` |
| `SharpRaw.ndjson` | `7f4b7fcdeb729c03bfb315c80e979fab3bd639ddc3bdaccd71fbc06a2a75fd74` |

## Apply the lemmas and check the result

Continue in `WORK`. The first pass indexes the original export. The next passes identify the six arguments of the final proof call by their expression indices and construct the arguments needed by the selected lemmas. They reuse declarations shared with the original solution. The compacting pass preserves all new declarations and renumbers only the additional nodes they need. The scripts reject unexpected digests. All three extension files must agree with the corresponding PDF attachments.

```bash
python3.12 "$S/trace_base.py"
python3.12 "$S/assemble.py" note clean/Note3.ndjson
python3.12 "$S/compact.py" note
cmp ABCBounds.ndjson "$REPO/alpoge/bounds-v1.0/paper/ABCBounds.ndjson"
python3.12 "$S/assemble.py" atlas clean/AtlasRaw.ndjson
python3.12 "$S/compact.py" atlas
cmp ABCAtlas.ndjson "$REPO/paper-a/v2.2/paper/ABCAtlas.ndjson"

python3.12 "$S/assemble.py" sharp clean/SharpRaw.ndjson
python3.12 "$S/compact.py" sharp
cmp ABCSharp.ndjson "$REPO/alpoge/bounds-v1.1/paper/ABCSharp.ndjson"

export PATH="$LEAN436/bin:$PATH"
for f in ABCNote.ndjson AtlasClosed.ndjson SharpClosed.ndjson; do
  leanchecker --from-export "$f"
  con-ron --verified --jobs=2 "$f"
done
python3.12 "$REPO/alpoge/bounds-v1.0/supplementary/lean/inspect_note.py"
python3.12 "$REPO/paper-a/v2.2/supplementary/lean/inspect_atlas.py"
P="$REPO/alpoge/bounds-v1.1/supplementary/lean"
python3.12 "$P/inspect_sharp.py"
cmp sharp_proof_targets.json "$P/sharp_proof_targets.json"
python3.12 "$P/threshold_offsets.py" > threshold_offsets.csv
cmp threshold_offsets.csv "$P/threshold_offsets.csv"
```

The three inspection scripts extract the statement trees and trace the conservatively reachable declarations, including full inductive blocks. Inspect [the note targets](../bounds-v1.0/supplementary/lean/note_targets.json) and [the atlas targets](../../paper-a/v2.2/supplementary/lean/atlas_proof_targets.json) to see the quantified statements accepted in the replays. Across the certificates the only reachable axioms are `propext`, `Classical.choice`, and `Quot.sound`. The evidence for a theorem consists of the target identification **and** the independent proof checks. A file digest alone only identifies bytes.

## Which step changed in version 1.1?

In the final application of `w053171`, call the first three arguments `u`, `v` and `transfer`. Applying `transfer` to `w761092 w257939` and `w586686 u v` gives the entire test family. The older estimate on the size of its threshold is unnecessary. The new proof retains the original factorial in the threshold.

The export command selects sixteen source lemmas in a fixed order. The first four receive the original proof of the tests. The other twelve are retained to make auxiliary statements inspectable. The assembler also writes a fifth closed theorem, `ABCProject11Threshold`, with proof `Eq.refl`. The two sides are the new threshold and the original function
`w439130.w564828.w710886 (w439130.w873140.w761092 w439130.w873140.w257939)`.
The function equality uses only `propext`.

[The 17 target trees](../bounds-v1.1/supplementary/lean/sharp_proof_targets.json) list the five closed theorems first. The stream contains 132,097 declaration records including four quotient records. The verified checker reports 132,093. Its 30 internally generated records for Lean.Syntax lie outside that count. For a replay without rebuilding the exporter use the [short guide](../bounds-v1.1/).
