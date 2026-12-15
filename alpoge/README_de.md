# Alpöge, Anonymous und Claude · Was der Code zeigt

[English](README.md) · [Atlas](../paper-a/README_de.md) · [Prüfsummen](manifest.json)

**Welche der 41 Aussagen braucht der Beweis der rationalen abc-Ungleichung?** Der veröffentlichte Beweisterm von F02 greift auf keine der 40 anderen öffentlichen Schlussaussagen zurück. Die fünf Ziele in Projekt 11 teilen sich umfangreiche Hilfsargumente. Der Vergleich erklärt, wie sich das an Importen, Definitionen und Beweistermen unterscheiden lässt.

| Text und Quellen | PDF | Zenodo |
|---|---|---|
| [Vergleich](comparison-v1.0/paper/) | [EN](comparison-v1.0/paper/alpoge_what_lean_revealed_en.pdf) · [DE](comparison-v1.0/paper/alpoge_what_lean_revealed_de.pdf) | [25219531](https://zenodo.org/records/25219531) |
| [Schrankennote v1.1](bounds-v1.1/paper/) | [EN](bounds-v1.1/paper/abc_explicit_bounds_en.pdf) · [DE](bounds-v1.1/paper/abc_explicit_bounds_de.pdf) | [25233845](https://zenodo.org/records/25233845) |
| [Schrankennote v1.0](bounds-v1.0/paper/) | [EN](bounds-v1.0/paper/abc_explicit_bounds_en.pdf) · [DE](bounds-v1.0/paper/abc_explicit_bounds_de.pdf) | [25218490](https://zenodo.org/records/25218490) |
| [Forensik](forensics-v0.3/paper/) | [EN](forensics-v0.3/paper/alpoge_41_lean_forensics_en.pdf) · [DE](forensics-v0.3/paper/alpoge_41_lean_forensics_de.pdf) | [25216707](https://zenodo.org/records/25216707) |
| [Rekonstruktion](reconstruction-v0.1/paper/) | [EN](reconstruction-v0.1/paper/alpoge_abc_reconstruction_en.pdf) · [DE](reconstruction-v0.1/paper/alpoge_abc_reconstruction_de.pdf) | [25215712](https://zenodo.org/records/25215712) |
| [Atlas](../paper-a/v2.2/paper/) | [EN](../paper-a/v2.2/paper/abc_landscape_en.pdf) · [DE](../paper-a/v2.2/paper/abc_landscape_de.pdf) | [25220963](https://zenodo.org/records/25220963) |

Die Rekonstruktion dokumentiert eine Hypothese. Wer den tatsächlichen Beweisweg verstehen möchte, beginnt beim Vergleich. Die Forensik untersucht die ursprünglichen 41 Dateien. Sie korrigiert die frühere pauschale Regel zum Ackermann-Index. Die Aussage `ABC39Index.sharp` zeigt, dass für den untersuchten Ausdruck mit festem zweiten Argument genau **11 + j** der kleinste zulässige Index ist. Die globale Voraussetzung der eigenen Rekonstruktion bleibt offen.

## Eingaben und schnelle Tests

Python 3.12 genügt für die folgenden Prüfungen. Die Befehle beginnen im Stamm des Repositorys. Setze `WORK` auf den absoluten Pfad eines frischen Arbeitsverzeichnisses mit dem [ursprünglichen Archiv](https://alpo.ge/statements_only.tar.gz). Die Skripte laden keine Daten herunter.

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

Das Archiv hat 69.913 Bytes und den SHA-256-Wert `8320c39d8c43ba74d4ba5d3b2e3bb87a6340764d1c2e5d923d3f99f848636796`. Die Textzählung umfasst 314.896 Bytes in 7.424 Zeilen. Die [damaligen Lean-Ausgaben](forensics-v0.3/supplementary/audit/audit_results_v4_36_0.json) weisen bei allen 41 ursprünglichen Platzhaltern `sorryAx` aus. Für neue Abfragen zusätzlich `--workspace` mit einem passenden Lean-Projekt und einem neuen Ausgabepfad angeben. Ungeprüfte Quellen nur in einer isolierten Umgebung ausführen.

Ohne `--check-only` erzeugt `materialize.py` 18 Dateien unter `ResearchProofs/Projects` und vergleicht alle Prüfsummen. Für die sechs historischen Module gilt Lean 4.36.0 mit Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Im eingerichteten Mathlib-Projekt mit `lean_lib ResearchProofs` lassen sich die Module wie folgt kompilieren. [verification.json](lean/verification.json) dokumentiert den damaligen Prüfumfang.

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

## Die drei Erweiterungen nachprüfen

[Version 1.1](bounds-v1.1/README_de.md) senkt das oberste Argument des Dreifachturms von `12n + 90` über `12n + 86` auf `12n + 83`. Für `n = 0` verbessert sie `82` auf `79`. Die Untergrenzen gelten für die reellen Ungleichungen aus Projekt 11. Zusätzliche arithmetische Informationen über ganze Tripel können eine weitere Verbesserung erlauben. Der Atlas verwendet Version 1.0 für eine strenge Schranke und einen Vergleich mit `1 + 4374 = 4375`. Der Text leitet daraus die endliche Suche ab.

Nimm die entpackte Lösung [F02 aus Projekt 11](https://math.mit.edu/~drew/alpoge-anon-claude/project-11/index.html) in `WORK` auf. Sie hat 2.007.093.454 Bytes. Verwende die Binärdateien aus Lean 4.36.0 im Suchpfad. Alle drei Skripte kontrollieren die Eingaben, fügen jeweils eine Erweiterung an das unveränderte Original an und rufen den Standardkernel sowie `con-ron --verified` auf. Die temporären Dateien belegen jeweils rund 2,1 GB.

```bash
(
  cd "$WORK"
  cp "$I/paper/ABCBounds.ndjson" "$K/paper/ABCSharp.ndjson" "$L/paper/ABCAtlas.ndjson" .
  python3.12 "$I/supplementary/lean/replay_note.py" > note-replay.json
  python3.12 "$K/supplementary/lean/replay_sharp.py" > sharp-replay.json
  python3.12 "$L/supplementary/lean/replay_atlas.py" > atlas-replay.json
)
```

| Eingabe | Erwartete Deklarationen | Ergebnis |
|---|---:|---|
| `AbcInequalityRationalsProved.solution.ndjson` | 131888 | [F02](comparison-v1.0/supplementary/scripts/check_f02.py) |
| F02 + `ABCBounds.ndjson` | 131943 | [ABCProject11Reduced · ABCProject11Zero](bounds-v1.0/supplementary/lean/replay-note.json) |
| F02 + `ABCSharp.ndjson` | 132093 | [Vier Ungleichungen und eine Funktionsgleichheit](bounds-v1.1/supplementary/lean/replay-sharp.json) |
| F02 + `ABCAtlas.ndjson` | 131947 | [AtlasStrictHeight · AtlasSuperiorTriple](../paper-a/v2.2/supplementary/lean/replay-atlas.json) |

**Jede Erweiterung beginnt beim Original.** Verwende jeweils eine einzige Erweiterung. Die [Anleitung für den Neuaufbau](certificates/) erklärt, wie der ursprüngliche Beweis die Voraussetzungen der neuen Lemmas liefert. Die genauen Quantoren stehen in den Satztypen für [Note 1.0](bounds-v1.0/supplementary/lean/note_targets.json), [Note 1.1](bounds-v1.1/supplementary/lean/sharp_proof_targets.json) und [Atlas](../paper-a/v2.2/supplementary/lean/atlas_proof_targets.json).

## Quellenvergleich

Die zwei Skripte im [Vergleichspaper](comparison-v1.0/paper/) entsprechen den PDF-Anhängen. Sie lesen nur Daten. Lege für die Bestandsaufnahme alle 14 [Quellarchive](https://math.mit.edu/~drew/alpoge-anon-claude/source/index.html), `tarballs.sha256` und `statements_only.tar.gz` im Arbeitsverzeichnis ab. Für die Termverfolgung gehören die fünf entpackten Lösungen F02, F09, F16, F18 und F26 sowie die Aufgabenstellung von F02 in dasselbe Verzeichnis. Python ohne `-O` verwenden.

```bash
(
  cd "$WORK"
  python3.12 "$C/paper/census.py"
  python3.12 "$C/paper/inspect_project11.py"
)
```

Die [Vergleichsdaten](comparison-v1.0/supplementary/audit/) halten die gemeinsame Importmenge, die erste Abweichung und die Abhängigkeiten fest. `ABCComparison.lean` verwendet die Definitionen der Aufgabe. `ABCBinary.lean` importiert außerdem `P.M42316` aus dem Originalprojekt. Beide verwenden den Lean-4.34.1-Stand des Ausgangsprojekts.

Die zweisprachigen Arbeiten von Lukas Geiger stehen unter [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Zum Setzen die jeweilige TeX-Datei aus ihrem Verzeichnis mit pdfLaTeX dreimal verarbeiten. Alle Beigaben müssen daneben liegen. Für Drittdaten und Software gelten die [Quellenhinweise](comparison-v1.0/NOTICE.md) und die beigefügten Lizenzen.
