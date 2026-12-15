"""Keep only records referenced by the proof extension. Recheck the result separately."""

import argparse
import hashlib
import json
import shutil
from array import array
from pathlib import Path

assert __debug__
source = Path("AbcInequalityRationalsProved.solution.ndjson")


def sha(p):
    with open(p, "rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("work", choices=["note", "atlas", "sharp"])
args = parser.parse_args()
assert sha(source) == "ff171433d3f76546656ddf368168fb4e3dfb924f64850b4b9a9d4ae53bb7b24d"
if args.work == "sharp":
    core = Path("SharpFull.ndjson")
    thin = Path("ABCSharp.ndjson")
    whole = Path("SharpClosed.ndjson")
    endnames = [
        "ABCProject11Sharp",
        "ABCProject11Square",
        "ABCProject11Logarithmic",
        "ABCProject11Excess",
        "ABCProject11Threshold",
    ]
    expected = "e664e3dbe69ed26bc922f180bb2573f577f4a2de20e09635d65b3c5250c8eaef"
elif args.work == "note":
    core = Path("CombinedA.ndjson")
    thin = Path("ABCBounds.ndjson")
    whole = Path("ABCNote.ndjson")
    endnames = ["ABCProject11Reduced", "ABCProject11Zero"]
    expected = "f5aa21c46287d66b20867cddf3f736013d318b3108a6dafd5fa0a28b3fc5b3c0"
else:
    core = Path("AtlasFull.ndjson")
    thin = Path("ABCAtlas.ndjson")
    whole = Path("AtlasClosed.ndjson")
    endnames = ["AtlasStrictHeight", "AtlasSuperiorTriple"]
    expected = "974fd70b01ebc47e8a4f3fc9cd4d774e539b6aebfd6ad3958b55f8b55cd0c7f3"
base = {"in": 976177, "il": 4847, "ie": 35730399}
todo = {k: set() for k in base}
assigned = {k: {} for k in base}


def visit(r, f):
    def n(i):
        return f("in", i)

    def level(i):
        return f("il", i)

    def e(i):
        return f("ie", i)

    if "in" in r:
        d = r.get("str") or r.get("num")
        d["pre"] = n(d["pre"])
        return
    if "il" in r:
        for k in ("param", "succ", "max", "imax"):
            if k in r:
                r[k] = n(r[k]) if k == "param" else level(r[k]) if k == "succ" else list(map(level, r[k]))
                return
        raise ValueError(r)
    if "ie" in r:
        (k,) = set(r) - {"ie"}
        d = r[k]
        if k == "const":
            d["name"] = n(d["name"])
            d["us"] = list(map(level, d["us"]))
        elif k == "sort":
            r[k] = level(d)
        elif k == "app":
            d["fn"] = e(d["fn"])
            d["arg"] = e(d["arg"])
        elif k == "proj":
            d["typeName"] = n(d["typeName"])
            d["struct"] = e(d["struct"])
        elif k in ("lam", "letE", "forallE"):
            d["name"] = n(d["name"])
            for a in ("type", "value", "body"):
                if a in d:
                    d[a] = e(d[a])
        else:
            assert k in ("bvar", "strVal", "natVal")
        return
    ((k, d),) = r.items()
    assert k in ("def", "thm")
    d["name"] = n(d["name"])
    d["all"] = list(map(n, d["all"]))
    d["levelParams"] = list(map(n, d["levelParams"]))
    d["type"] = e(d["type"])
    d["value"] = e(d["value"])


def mark(k, i):
    if i > base[k]:
        todo[k].add(i)
    return i


def remap(k, i):
    return i if i <= base[k] else assigned[k][i]


with core.open("rb") as f:
    f.seek(source.stat().st_size)
    lines = f.readlines()
chosen = array("I")
for i in range(len(lines) - 1, -1, -1):
    r = json.loads(lines[i])
    k = next((k for k in base if k in r), None)
    if k and r[k] not in todo[k]:
        continue
    visit(r, mark)
    chosen.append(i)
print("nodes", len(chosen), {k: len(todo[k]) for k in todo})
names = {0: ""}
decl = []
with thin.open("x", encoding="utf-8", newline="\n") as f:
    for i in reversed(chosen):
        r = json.loads(lines[i])
        visit(r, remap)
        k = next((k for k in base if k in r), None)
        if k:
            assert r[k] not in assigned[k]
            assigned[k][r[k]] = base[k] + len(assigned[k]) + 1
            r[k] = assigned[k][r[k]]
            if k == "in":
                d = r.get("str") or r.get("num")
                names[r[k]] = (names[d["pre"]] + "." if d["pre"] else "") + str(d.get("str", d.get("i")))
        else:
            d = next(iter(r.values()))
            decl.append(names[d["name"]])
        f.write(json.dumps(r, ensure_ascii=False, separators=(",", ":")) + "\n")
assert not set(decl) & {"sorryAx", "False"}
assert decl[-len(endnames) :] == endnames
if sha(thin) != expected:
    raise ValueError(f"Certificate does not match the published bytes: {sha(thin)}")
print("decls", len(decl), [k for k in decl if not k.startswith(("ABCBounds.", "ABCAtlas.", "ABCSharp."))])
with whole.open("xb") as f:
    for p in (source, thin):
        with p.open("rb") as g:
            shutil.copyfileobj(g, f, length=8 * 1024 * 1024)
for p in (thin, whole):
    print(p, p.stat().st_size, sha(p))
