"""Cross-check the namespace labels with the frozen Lean statement archive."""

import ast
import hashlib
import re
import sys
import tarfile
from pathlib import Path

archive, program = map(Path, sys.argv[1:])
assert __debug__
assert (
    hashlib.sha256(archive.read_bytes()).hexdigest()
    == "8320c39d8c43ba74d4ba5d3b2e3bb87a6340764d1c2e5d923d3f99f848636796"
)
rows = {}
with tarfile.open(archive, "r:gz") as tar:
    for m in tar:
        filename = Path(m.name)
        if not m.isfile() or filename.suffix != ".lean" or filename.name.startswith("."):
            continue
        assert m.size < 2000000
        src = tar.extractfile(m).read().decode("utf-8")
        names = re.findall(r"(?m)^[ \t]*namespace\s+([^\s\-]+)", src)
        rows[filename.stem] = names
assert len(rows) == 41
line = next(s for s in program.read_text(encoding="utf-8").splitlines() if s.startswith("stems = dict("))
stems = dict(ast.literal_eval(line[len("stems = dict(") : -1]))
assert stems == {f"F{i + 1:02d}": k for i, k in enumerate(sorted(rows))}
print("Matching stems:", len(rows))
for index, name in stems.items():
    print(index, name, rows[name][:3])
assert all(names and names[0] == k for k, names in rows.items())
