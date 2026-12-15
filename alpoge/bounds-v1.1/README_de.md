# Eine schärfere abc-Schranke in Projekt 11 · v1.1

[Deutsches PDF](paper/abc_explicit_bounds_de.pdf) · [English](README.md) · [Zenodo](https://zenodo.org/records/25233845) · [Version 1.0](../bounds-v1.0/) · [Beweis neu erzeugen](../certificates/)

**Warum entscheidet der Index 8?** Für positive teilerfremde Zahlen mit $a+b=c$ sei $r$ das Produkt aller verschiedenen Primteiler von $abc$. Dann gilt
$$c\le T_3(12n+83)\,r^{1+1/(n+1)},\qquad T_3(t)=2^{2^{2^t}}.$$
Für $n=0$ lässt sich 83 durch 79 ersetzen. Die erste Fassung erreichte 86 und 82. In Projekt 11 stand ursprünglich für beide Fälle 90.

Bei $n=8$ stimmen die obere und die untere Grenze für den Zuschlag im reellen Modell überein. Beide betragen 83. Die Rechnung zeigt genau, was aus allen verwendeten reellen Ungleichungen zusammen folgt. Die Logarithmen der arithmetischen Tripel erfüllen diese Ungleichungen. Ob die reellen Beispiele nahe der Grenze aus ganzen Zahlen stammen können, ist offen. Die besten Konstanten für arithmetische Tripel sind damit weiterhin unbekannt.

## Prüfumfang

Setze $j=n+2$ und $d=4j-\lfloor j/11\rfloor-2$. In den ersten drei Zeilen steht jeweils das oberste Argument des Turms. Die zweite Zeile gilt für $n=0$. Die beiden weiteren Zeilen betreffen den Überschuss und die Funktion, die die Schwellen definiert.

| Geschlossener Satz | Ergebnis |
|---|---|
| `ABCProject11Sharp` | `12n + 83` |
| `ABCProject11Square` | `79` |
| `ABCProject11Logarithmic` | `3d + 3 floor(log₂ j) + 61` |
| `ABCProject11Excess` | `ln c − (1 + 1/(n + 1)) ln r < Bⱼ/(n + 1)²` |
| `ABCProject11Threshold` | `ABCSharp.threshold = w710886 (w761092 w257939)` |

Die [Lean-Quelle](paper/ABCSharp.lean) enthält bedingte Hilfssätze. Die [Erweiterung](paper/ABCSharp.ndjson) setzt den ursprünglichen Beweis der Tests ein und ergänzt eine Gleichheit durch Reflexivität. Sie fügt **205 Deklarationen** hinzu. Der Lean-Kernel und `con-ron --verified` akzeptierten den gesamten Datenstrom im [protokollierten Lauf](supplementary/lean/replay-sharp.json). Die [17 Satztypen](supplementary/lean/sharp_proof_targets.json) umfassen zwölf Hilfssätze. Die allgemeine Formel für positive monoton wachsende reelle Schwellen, die asymptotischen Äquivalenzen und die relative Überschussschranke sind schriftlich bewiesen.

## Die Grafik ohne Lean prüfen

Beginne in Bash im Stammordner des Repositoriums und setze `WORK` auf den absoluten Pfad eines frischen Arbeitsordners. Verwende Python 3.12 ohne Optimierungsoption. Die Spalte `exact` zeigt, ob die beiden ganzzahligen Zuschläge übereinstimmen.

```bash
set -euo pipefail
A="$PWD/alpoge/bounds-v1.1"
P="$A/supplementary/lean"
: "${WORK:?}"
cd "$WORK"
python3.12 "$P/threshold_offsets.py" > threshold_offsets.csv
cmp threshold_offsets.csv "$P/threshold_offsets.csv"
```

## Den Beweis prüfen

Bleibe in derselben Shell. Lege die entpackte [Lösung aus Projekt 11](https://math.mit.edu/~drew/alpoge-anon-claude/project-11/index.html) unter ihrem ursprünglichen Namen in `WORK` ab. Verwende zuerst die Programme aus Lean 4.36.0 im Suchpfad. Das Skript kontrolliert die Prüfsummen und startet beide Prüfer. Verwende pro Lauf genau eine Erweiterung. Die Analyse im Anschluss liest die Ausdrucksbäume und bestimmt die Abhängigkeiten.

```bash
cp "$A/paper/ABCSharp.ndjson" .
python3.12 "$P/replay_sharp.py" > replay-local.json
cat AbcInequalityRationalsProved.solution.ndjson ABCSharp.ndjson > SharpClosed.ndjson
python3.12 "$P/inspect_sharp.py" > scan-local.log
cmp sharp_proof_targets.json "$P/sharp_proof_targets.json"
```

Das [eingebettete Archiv](paper/ABCChecks.zip) enthält dieselben drei Python-Programme und Ergebnisse wie [supplementary/lean](supplementary/lean/), dazu Anleitung und Lizenz. Sein SHA-256 ist `082370862cebacf0e8a12346c2c81c30a47c1fc767b0ae17b45137dda59bc5f2`. Beide PDF-Dateien enthalten außerdem [ABCBounds.lean](paper/ABCBounds.lean), ABCSharp.lean, ABCSharp.ndjson und die [Mathlib-Lizenz](paper/MATHLIB-LICENSE.txt).
