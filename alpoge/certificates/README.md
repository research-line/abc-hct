# Rebuilding the Project 11 certificates

[Overview](../README.md) · [Deutsch](../README_de.md)

Use this directory to reproduce the **bytes** of the two published extensions. To check the theorems directly, use the [replay instructions](../README.md#replay) instead. Both workflows start with the same original proof. Each extension is complete relative to that proof.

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
  for m in LeanExport/Basic Statements/AbcInequalityRationals Note3 ABCBounds ABCAtlas; do
    lean -j2 -o "$m.olean" "$m.lean"
  done
  lean -j2 --run LeanExportI.lean ABCBounds.reduced ABCBounds.at_zero ABCBounds.alternate ABCBounds.rounding_limit > Note3.ndjson
  lean -j2 --run LeanExportAtlas.lean ABCAtlas.strict_max ABCAtlas.beat > AtlasRaw.ndjson
)
```

The following SHA-256 values were obtained on arm64 macOS. Kernel acceptance is separate from byte comparison.

| Raw export | SHA-256 |
|---|---|
| `Note3.ndjson` | `84d121ab2caa3ccf622b81361e78bb44afc8fbe1ffbdcc2d3a2e340373e5d611` |
| `AtlasRaw.ndjson` | `89d9fb84e41f38c90bd1c908ff54d6b2abbfbe2a1e49361b1ba76ab5b4c39840` |

## Apply the lemmas and check the result

Continue in `WORK`. The first pass indexes the original export. The next passes identify the six arguments of the final proof call by their expression indices and construct the sequence and the two proofs required by the lemmas. They reuse declarations shared with the original solution. The compacting pass preserves all new declarations and renumbers only the additional nodes they need. The scripts reject unexpected digests. Both certificate files must agree with the corresponding PDF attachments.

```bash
python3.12 "$S/trace_base.py"
python3.12 "$S/assemble.py" note clean/Note3.ndjson
python3.12 "$S/compact.py" note
cmp ABCBounds.ndjson "$REPO/alpoge/bounds-v1.0/paper/ABCBounds.ndjson"
python3.12 "$S/assemble.py" atlas clean/AtlasRaw.ndjson
python3.12 "$S/compact.py" atlas
cmp ABCAtlas.ndjson "$REPO/paper-a/v2.2/paper/ABCAtlas.ndjson"

export PATH="$LEAN436/bin:$PATH"
for f in ABCNote.ndjson AtlasClosed.ndjson; do
  leanchecker --from-export "$f"
  con-ron --verified --jobs=2 "$f"
done
python3.12 "$REPO/alpoge/bounds-v1.0/supplementary/lean/inspect_note.py"
python3.12 "$REPO/paper-a/v2.2/supplementary/lean/inspect_atlas.py"
```

The last two scripts extract the statement trees and trace the conservatively reachable declarations, including full inductive blocks. Inspect [the note targets](../bounds-v1.0/supplementary/lean/note_targets.json) and [the atlas targets](../../paper-a/v2.2/supplementary/lean/atlas_proof_targets.json) to see the quantified statements accepted in the replays. The only reachable axioms are `propext`, `Classical.choice`, and `Quot.sound`. The evidence for a theorem consists of the target identification **and** the independent proof checks. A file digest alone only identifies bytes.
