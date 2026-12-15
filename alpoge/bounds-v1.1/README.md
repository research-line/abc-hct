# Sharpening the abc Bound in Project 11 · v1.1

[English PDF](paper/abc_explicit_bounds_en.pdf) · [Deutsch](README_de.md) · [Zenodo](https://zenodo.org/records/25233845) · [Version 1.0](../bounds-v1.0/) · [Rebuild the proof](../certificates/)

**Why does the index 8 matter?** For positive coprime integers with $a+b=c$, multiply the distinct primes dividing $abc$ to get $r$. The inequality is
$$c\le T_3(12n+83)\,r^{1+1/(n+1)},\qquad T_3(t)=2^{2^{2^t}}.$$
At zero we can replace 83 by 79. In the first edition the two numbers were 86 and 82. The original Project 11 used 90 for both.

When $n=8$, the upper and lower bounds on the offset in the real model agree at 83. The proof identifies the precise information available from the full family of real inequalities. Those inequalities hold for the logarithms of arithmetic triples. The real examples that force the lower bound may have no arithmetic realization. The question of the best constants for triples remains open.

## What was checked

Write $j=n+2$ and $d=4j-\lfloor j/11\rfloor-2$. In the first three rows the result is the top argument of the tower. The second row is for $n=0$. The final two rows concern the excess and the function defining the thresholds.

| Closed theorem | Result |
|---|---|
| `ABCProject11Sharp` | `12n + 83` |
| `ABCProject11Square` | `79` |
| `ABCProject11Logarithmic` | `3d + 3 floor(log₂ j) + 61` |
| `ABCProject11Excess` | `ln c − (1 + 1/(n + 1)) ln r < Bⱼ/(n + 1)²` |
| `ABCProject11Threshold` | `ABCSharp.threshold = w710886 (w761092 w257939)` |

The [Lean code](paper/ABCSharp.lean) proves conditional lemmas. The [extension](paper/ABCSharp.ndjson) applies the original proof of the tests and supplies an equality by reflexivity. It appends **205 declarations**. Both the Lean kernel and `con-ron --verified` accepted the combined stream in the [recorded run](supplementary/lean/replay-sharp.json). The [17 target trees](supplementary/lean/sharp_proof_targets.json) include twelve auxiliary theorems. The general formula for positive nondecreasing real thresholds, the limiting equivalents and the relative excess inequality are proved in writing.

## Check the figure without Lean

Use Bash and Python 3.12 with assertions enabled. Start at the repository root and set `WORK` to an absolute path to a fresh directory. Column `exact` records agreement of the two integer offsets.

```bash
set -euo pipefail
A="$PWD/alpoge/bounds-v1.1"
P="$A/supplementary/lean"
: "${WORK:?}"
cd "$WORK"
python3.12 "$P/threshold_offsets.py" > threshold_offsets.csv
cmp threshold_offsets.csv "$P/threshold_offsets.csv"
```

## Check the proof

In the same shell put the decompressed [Project 11 solution](https://math.mit.edu/~drew/alpoge-anon-claude/project-11/index.html) in `WORK` under its original name. Put the Lean 4.36.0 binaries first on PATH. The script checks the hashes before running the two checkers. Use only one extension at a time. The scan after the replay reads the expression trees and checks dependencies.

```bash
cp "$A/paper/ABCSharp.ndjson" .
python3.12 "$P/replay_sharp.py" > replay-local.json
cat AbcInequalityRationalsProved.solution.ndjson ABCSharp.ndjson > SharpClosed.ndjson
python3.12 "$P/inspect_sharp.py" > scan-local.log
cmp sharp_proof_targets.json "$P/sharp_proof_targets.json"
```

The [attached archive](paper/ABCChecks.zip) contains the same three Python programs and outputs as [supplementary/lean](supplementary/lean/), with instructions and license. Its SHA-256 is `082370862cebacf0e8a12346c2c81c30a47c1fc767b0ae17b45137dda59bc5f2`. Each PDF also contains [ABCBounds.lean](paper/ABCBounds.lean), ABCSharp.lean, ABCSharp.ndjson and the [Mathlib license](paper/MATHLIB-LICENSE.txt).
