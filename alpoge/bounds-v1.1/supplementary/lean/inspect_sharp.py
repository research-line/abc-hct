"""Inspect the closed abc sharpness extension with explicit threshold equality as data. Independent syntactic audit.
Run python3.12 inspect_sharp.py alongside SharpClosed.ndjson. Use a fresh output directory.
This is no type checker. The inductive edges conservatively include the whole block.
All checks below are active with ordinary Python (no -O).
"""

import collections
import hashlib
import json
from array import array
from pathlib import Path

if not __debug__:
    raise RuntimeError("Run without -O so all checks are active.")
path = Path("SharpClosed.ndjson")
with path.open("rb") as f:
    assert (
        hashlib.file_digest(f, "sha256").hexdigest()
        == "05c2c0cdb1079dca08b1b5ed4c79dc6f2c07d87ba841a42460408d300a4d8fda"
    )
names = [""]
roots = {}
saved = {}
# A name may be emitted at a new index when the extension reuses a component
# from the original solution. Resolve the structured name, including the
# component kind, before using that index as a declaration reference.
atoms = {0: 0}
components = {}


def canonical(pre, kind, part):
    key = atoms[pre], kind, part
    return components.setdefault(key, len(components) + 1)


decl = {}
left = array("i", [0])
right = array("i", [0])
more = {}
seen = collections.Counter()
types = {}


def retain(d, k, ds, others=()):
    i = d["name"]
    if i in decl:
        raise ValueError(names[i])
    decl[i] = (k, ds, others)
    types[i] = d["type"] + 1


with path.open(encoding="utf-8") as f:
    for line in f:
        rec = json.loads(line)
        if "ie" in rec:
            idx = rec.pop("ie") + 1
            assert idx == len(left)
            ((key, d),) = rec.items()
            a = b = 0
            if key == "app":
                a, b = d["fn"] + 1, d["arg"] + 1
            elif key == "const":
                a = -d["name"]
            elif key == "lam" or key == "forallE":
                a, b = d["type"] + 1, d["body"] + 1
            elif key == "letE":
                a, b = d["type"] + 1, d["body"] + 1
                more[idx] = d["value"] + 1
            elif key == "proj":
                a, b = d["struct"] + 1, -d["typeName"]
            elif key not in ("bvar", "sort", "natVal", "strVal"):
                raise ValueError(key)
            if idx > 35730400:
                saved[idx] = (key, d)
            left.append(a)
            right.append(b)
        elif "in" in rec:
            assert rec["in"] == len(names)
            if "str" in rec:
                d = rec["str"]
                t = d["str"].replace("\\", "\\\\").replace(".", "\\.")
            else:
                d = rec["num"]
                t = "#" + str(d["i"])
            pre = names[d["pre"]]
            full = pre + "." + t if pre else t
            if full in [
                "ABCProject11Sharp",
                "ABCSharp.uniform",
                "ABCProject11Square",
                "ABCSharp.square",
                "ABCProject11Logarithmic",
                "ABCSharp.logarithmic",
                "ABCProject11Excess",
                "ABCSharp.excess",
                "ABCProject11Threshold",
                "ABCSharp.optimal_uniform",
                "ABCSharp.optimal_square",
                "ABCSharp.window",
                "ABCSharp.sandwich",
                "ABCSharp.early",
                "ABCSharp.frontier_uniform",
                "ABCSharp.frontier_square",
                "ABCSharp.jump",
                "ABCSharp.growth_iff",
                "ABCSharp.best",
                "ABCSharp.envelope_bits",
                "ABCSharp.uniform_bits",
            ]:
                roots[full] = len(names)
            atoms[len(names)] = (
                canonical(d["pre"], "str", d["str"]) if "str" in d else canonical(d["pre"], "num", d["i"])
            )
            names.append(full)
        elif "il" in rec:
            continue
        else:
            ((key, d),) = rec.items()
            seen[key] += 1
            if key == "meta":
                assert d["format"]["version"] == "3.1.0"
            elif key == "inductive":
                members = d["types"] + d["ctors"] + d["recs"]
                ds = [c["type"] + 1 for c in members] + [r["rhs"] + 1 for c in d["recs"] for r in c["rules"]]
                others = tuple(c["name"] for c in members)
                for c in members:
                    retain(c, key, ds, others)
            elif key in ("axiom", "quot", "def", "thm", "opaque"):
                ds = [d["type"] + 1]
                if "value" in d:
                    ds.append(d["value"] + 1)
                retain(d, key, ds)
            else:
                raise ValueError(key)

ids = {atoms[ident]: ident for ident in decl}
assert len(ids) == len(decl)
alias = {i: ids[num] for i, num in atoms.items() if num in ids and ids[num] != i}
decl_records = sum(v for k, v in seen.items() if k != "meta")
total_names = len(decl)
ind_names = sum(1 for c in decl.values() if c[0] == "inductive")
census = {
    "record_counts": dict(seen),
    "declaration_records": decl_records,
    "excluding_quotient_records": decl_records - seen["quot"],
    "inductive_names": ind_names,
    "names": total_names,
}
assert decl_records - seen["quot"] == 132093
assert seen["quot"] == 4
assert decl_records - seen["inductive"] + ind_names == total_names
print("census", json.dumps(census))
results = []


def expr(i):
    if i not in saved:
        assert left[i] < 0, i
        assert not right[i], i
        return names[-left[i]]
    key, v = saved[i]
    if key == "const":
        return names[v["name"]]
    if key == "app":
        return [expr(v["fn"] + 1), expr(v["arg"] + 1)]
    if key == "bvar":
        return "#" + str(v)
    if key == "forallE":
        return ["forall", names[v["name"]], expr(v["type"] + 1), expr(v["body"] + 1)]
    if key == "natVal":
        return int(v)
    if key == "sort":
        return ["sort", v]
    if key == "lam":
        return ["lam", names[v["name"]], expr(v["type"] + 1), expr(v["body"] + 1)]
    raise ValueError((key, v))


for dest, src in [
    ["ABCProject11Sharp", "ABCSharp.uniform"],
    ["ABCProject11Square", "ABCSharp.square"],
    ["ABCProject11Logarithmic", "ABCSharp.logarithmic"],
    ["ABCProject11Excess", "ABCSharp.excess"],
    ["ABCProject11Threshold", "ABCProject11Threshold"],
    ["ABCSharp.optimal_uniform", "ABCSharp.optimal_uniform"],
    ["ABCSharp.optimal_square", "ABCSharp.optimal_square"],
    ["ABCSharp.window", "ABCSharp.window"],
    ["ABCSharp.sandwich", "ABCSharp.sandwich"],
    ["ABCSharp.early", "ABCSharp.early"],
    ["ABCSharp.frontier_uniform", "ABCSharp.frontier_uniform"],
    ["ABCSharp.frontier_square", "ABCSharp.frontier_square"],
    ["ABCSharp.jump", "ABCSharp.jump"],
    ["ABCSharp.growth_iff", "ABCSharp.growth_iff"],
    ["ABCSharp.best", "ABCSharp.best"],
    ["ABCSharp.envelope_bits", "ABCSharp.envelope_bits"],
    ["ABCSharp.uniform_bits", "ABCSharp.uniform_bits"],
]:
    root = roots[dest]
    source = roots[src]
    ty = types[source]
    for _ in range(int(src != dest)):
        assert saved[ty][0] == "forallE"
        ty = right[ty]
    assert ty == types[root]
    assert decl[root][0] == "thm"
    readback = expr(ty)
    if dest == "ABCProject11Threshold":
        assert readback[0][0][0] == "Eq"
        assert readback[0][1] == "ABCSharp.threshold"
        assert readback[1] == ["w439130.w564828.w710886", ["w439130.w873140.w761092", "w439130.w873140.w257939"]]
        print("threshold equality", readback, flush=True)
    visited = bytearray(len(left))
    used = set()
    todo = [-root]
    while todo:
        i = todo.pop()
        if i < 0:
            n = alias.get(-i, -i)
            if n not in decl:
                raise ValueError((n, names[n]))
            if n in used:
                continue
            used.add(n)
            k, ds, extras = decl[n]
            todo.extend(ds)
            if extras:
                todo.extend(-j for j in extras if j not in used)
        elif i > 0 and not visited[i]:
            visited[i] = 1
            if left[i]:
                todo.append(left[i])
            if right[i]:
                todo.append(right[i])
            if i in more:
                todo.append(more[i])
    usednames = {names[i] for i in used}
    axioms = sorted(names[i] for i in used if decl[i][0] == "axiom")
    std = sorted(names[i] for i in used if decl[i][0] == "quot")
    assert set(axioms) <= {"propext", "Classical.choice", "Quot.sound"}
    assert not {"sorryAx", "Lean.ofReduceBool", "Lean.trustCompiler"} & usednames
    assert len(usednames) == len(used)
    refs = [src]
    report = {}
    if src != dest:
        refs += [
            "w439130.w873140.w586686",
            "w439130.w873140.w761092",
            "w439130.w873140.w257939",
            "w403962.w233010.w854193.w014220",
            "ABCSharp.threshold",
            "AbcInequalityRationals.AbcStatement.naturalRadical",
        ]
        if dest != "ABCProject11Excess":
            refs += [
                "AbcInequalityRationals.AbcStatement.tower",
                "AbcInequalityRationals.AbcStatement.NaturalInequalityAt",
            ]
        report = {
            r: (r in usednames)
            for r in [
                "w439130.w873140.w086910",
                "w403962.w233010.w854193.w336478",
                "w439130.w873140.v942309",
                "ABCBounds.reduced",
                "ABCBounds.Height",
            ]
        }
    assert not any(report.values()), report
    assert all(r in usednames for r in refs), [r for r in refs if r not in usednames]
    print(dest, len(used), axioms, std, flush=True)
    results.append(
        {
            "theorem": dest,
            "lemma": src,
            "census": census,
            "target": readback,
            "quoted_type": ty - 1,
            "axioms": axioms,
            "quot": std,
            "reachable": len(used),
            "expr": visited.count(1),
            "checked_names": refs,
            "also_reached": report,
        }
    )
with open("sharp_proof_targets.json", "x", encoding="utf-8") as f:
    json.dump(results, f, ensure_ascii=False, indent=2)
