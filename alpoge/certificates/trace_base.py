"""Index the pinned F02 proof export for assemble.py. Run with ordinary Python 3.12."""

import hashlib
import json
from array import array
from pathlib import Path

assert __debug__
src = Path("AbcInequalityRationalsProved.solution.ndjson")
with src.open("rb") as f:
    assert (
        hashlib.file_digest(f, "sha256").hexdigest()
        == "ff171433d3f76546656ddf368168fb4e3dfb924f64850b4b9a9d4ae53bb7b24d"
    )
names = [""]
decls = {}
last_level = 0
last_expr = -1
apps1 = array("i")
apps2 = array("i")
atoms = {}
with src.open("rt", encoding="utf-8") as file:
    for line in file:
        x = json.loads(line)
        if "in" in x:
            assert x["in"] == len(names)
            if "num" in x:
                d = x["num"]
                tail = "#" + str(d["i"])
            else:
                d = x["str"]
                tail = d["str"].replace("\\", "\\\\").replace(".", "\\.").replace("#", "\\#")
            names.append((names[d["pre"]] + "." if d["pre"] else "") + tail)
        elif "il" in x:
            assert x["il"] == last_level + 1
            last_level += 1
        elif "ie" in x:
            last_expr += 1
            assert x["ie"] == last_expr
            if "app" in x:
                d = x["app"]
                apps1.append(d["fn"])
                apps2.append(d["arg"])
            elif "const" in x:
                d = x["const"]
                apps1.append(-d["name"])
                apps2.append(-2)
                if not d["us"] and d["name"] not in atoms:
                    atoms[d["name"]] = last_expr
            else:
                apps1.append(-1)
                apps2.append(-1)
        elif "meta" in x:
            continue
        else:
            ((k, d),) = x.items()
            for v in d["types"] + d["ctors"] + d["recs"] if k == "inductive" else [d]:
                assert names[v["name"]] not in decls
                decls[names[v["name"]]] = (k, v["name"], v.get("type"), v.get("value"))


def spine(x, level=1):
    t = x
    a = []
    while apps2[t] >= 0:
        a.append(apps2[t])
        t = apps1[t]
    a.reverse()
    return [x, names[-apps1[t]] if apps2[t] == -2 else ("other", t), [spine(i, level - 1) for i in a] if level else a]


keep = [
    "w439130.w873140.v942309",
    "w439130.w873140.w053171",
    "w439130.w873140.w586686",
    "w439130.w873140.w086910",
    "w439130.w873140.w257939",
    "w439130.w873140.w761092",
    "w439130.w564828.w710886",
    "AbcInequalityRationals.AbcStatement.NaturalInequalityAt",
    "w403962.w233010.w854193.w336478",
]
print("counts", len(names), len(decls), last_level, last_expr)
for k in keep:
    print(k, decls.get(k), atoms.get(decls.get(k, [None, None])[1]))
root = decls[keep[0]][3]
info = spine(root)
print("target", str(info)[:750])
with open("verified-p11-base.json", "x", encoding="utf-8") as g:
    json.dump(
        {"decls": decls, "names": len(names) - 1, "expr": last_expr, "lev": last_level, "spine": info, "atoms": atoms},
        g,
        separators=(",", ":"),
    )
