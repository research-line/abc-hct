"""Assemble proof applications on top of a byte-identical public export.
Use the kernel and con-ron separately to validate the result.
Run trace_base.py first. Supply a raw Lean export of the selected lemmas.
Paths are relative to the current working directory.
"""

import argparse
import hashlib
import json
import shutil
from collections import Counter
from pathlib import Path

assert __debug__


def sha(p):
    with open(p, "rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


original = Path("AbcInequalityRationalsProved.solution.ndjson")
expected = "ff171433d3f76546656ddf368168fb4e3dfb924f64850b4b9a9d4ae53bb7b24d"
assert sha(original) == expected
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("work", choices=["note", "atlas", "sharp"])
parser.add_argument("raw", type=Path)
args = parser.parse_args()
addon = args.raw
if args.work == "sharp":
    if sha(addon) != "7f4b7fcdeb729c03bfb315c80e979fab3bd639ddc3bdaccd71fbc06a2a75fd74":
        raise ValueError("Unexpected raw export of ABCSharp")
    target = Path("SharpFull.ndjson")
    pairs = [
        ("ABCSharp.uniform", "ABCProject11Sharp"),
        ("ABCSharp.square", "ABCProject11Square"),
        ("ABCSharp.logarithmic", "ABCProject11Logarithmic"),
        ("ABCSharp.excess", "ABCProject11Excess"),
    ]
elif args.work == "note":
    target = Path("CombinedA.ndjson")
    pairs = [("ABCBounds.reduced", "ABCProject11Reduced"), ("ABCBounds.at_zero", "ABCProject11Zero")]
else:
    target = Path("AtlasFull.ndjson")
    pairs = [("ABCAtlas.strict_max", "AtlasStrictHeight"), ("ABCAtlas.beat", "AtlasSuperiorTriple")]
index = json.loads(Path("verified-p11-base.json").read_text(encoding="utf-8"))
on, ol, oe, decl = index["names"], index["lev"], index["expr"], index["decls"]
ptr = oe + 1
assert (on, ol, oe) == (976177, 4847, 35730399)


def expr(i):
    return i + ptr


def lv(i):
    return ol + i if i else 0


def name(i):
    return on + i if i else 0


ns = [""]
total = Counter()
proofs = {}
bodies = {}


def members(kind, d):
    return (d["types"] + d["ctors"] + d["recs"]) if kind == "inductive" else [d]


def remap_member(v):
    z = dict(v)
    for k in ("name", "induct"):
        if k in z:
            z[k] = name(z[k])
    for k in ("levelParams", "all", "ctors"):
        if k in z:
            z[k] = list(map(name, z[k]))
    for k in ("type", "value"):
        if k in z:
            z[k] = expr(z[k])
    if "rules" in z:
        z["rules"] = [dict(r, ctor=name(r["ctor"]), rhs=expr(r["rhs"])) for r in z["rules"]]
    return z


def process(fin, fo):
    global on, ol, oe
    nex = nl = 0
    for line in fin:
        rec = json.loads(line)
        if "meta" in rec:
            assert rec["meta"]["lean"]["githash"] == "5045d0056413266e57c625dcd7c365b10e377c52"
            assert rec["meta"]["format"]["version"] == "3.1.0"
            continue
        if "in" in rec:
            n = rec["in"]
            assert n == len(ns)
            if "num" in rec:
                z = rec["num"]
                tail = "#" + str(z["i"])
            else:
                z = rec["str"]
                tail = z["str"].replace("\\", "\\\\").replace(".", "\\.").replace("#", "\\#")
            parent = ns[z["pre"]]
            ns.append((parent + "." if parent else "") + tail)
            z["pre"] = name(z["pre"])
            rec["in"] = name(n)
        elif "il" in rec:
            nl += 1
            assert rec["il"] == nl
            rec["il"] = lv(nl)
            if "succ" in rec:
                rec["succ"] = lv(rec["succ"])
            elif "param" in rec:
                rec["param"] = name(rec["param"])
            else:
                k = "max" if "max" in rec else "imax"
                rec[k] = list(map(lv, rec[k]))
        elif "ie" in rec:
            i = rec["ie"]
            assert i == nex
            nex += 1
            rec["ie"] = expr(i)
            if "const" in rec:
                d = rec["const"]
                d["name"] = name(d["name"])
                d["us"] = list(map(lv, d["us"]))
            elif "sort" in rec:
                rec["sort"] = lv(rec["sort"])
            elif "app" in rec:
                d = rec["app"]
                d["fn"] = expr(d["fn"])
                d["arg"] = expr(d["arg"])
            elif "proj" in rec:
                d = rec["proj"]
                d["struct"] = expr(d["struct"])
                d["typeName"] = name(d["typeName"])
            elif set(rec) & {"lam", "forallE", "letE"}:
                (k,) = set(rec) - {"ie"}
                d = rec[k]
                d["name"] = name(d["name"])
                for z in ("type", "body", "value"):
                    if z in d:
                        d[z] = expr(d[z])
                if k == "forallE":
                    bodies[expr(i)] = d["body"]
            else:
                assert set(rec) & {"strVal", "natVal", "bvar"}, rec
        else:
            ((k, d),) = rec.items()
            group = members(k, d)
            exist = [ns[c["name"]] in decl for c in group]
            if any(exist):
                assert all(exist)
                assert all(decl[ns[c["name"]]][0] == k for c in group)
                total["shared"] += len(group)
                continue
            assert k not in ("axiom", "quot"), (k, d)
            assert all(not c.get("isUnsafe") and c.get("safety", "safe") == "safe" for c in group)
            if k == "inductive":
                rec[k] = {t: [remap_member(m) for m in g] for t, g in d.items()}
            else:
                rec[k] = remap_member(d)
            for c in group:
                key = ns[c["name"]]
                assert key not in proofs
                proofs[key] = remap_member(c)
            total[k] += len(group)
        fo.write(json.dumps(rec, ensure_ascii=False, separators=(",", ":")) + "\n")
    oe += nex
    on += len(ns) - 1
    ol += nl


def write(obj):
    fo.write(json.dumps(obj, ensure_ascii=False, separators=(",", ":")) + "\n")


def e(**kw):
    global oe
    oe += 1
    write(dict(kw, ie=oe))
    return oe


def atom(k):
    if k in decl:
        return index["atoms"][str(decl[k][1])]
    return e(const={"name": proofs[k]["name"], "us": []})


def apply(f, *args):
    for a in args:
        f = e(app={"fn": f, "arg": a})
    return f


def newtheorem(key, ty, val):
    global on
    assert key not in decl
    assert key not in proofs
    on += 1
    write({"in": on, "str": {"pre": 0, "str": key}})
    write({"thm": {"all": [on], "levelParams": [], "name": on, "type": ty, "value": val}})
    print(key, "type", ty, "value", val)


with target.open("xb") as f, original.open("rb") as g:
    shutil.copyfileobj(g, f, length=8 * 1024 * 1024)
with addon.open("rt", encoding="utf-8") as fin, target.open("at", encoding="utf-8", newline="\n") as fo:
    process(fin, fo)
    print("extra", total, "original bytes", original.stat().st_size)
    # Retrieve the original argument list of the closed call to w053171.
    call, head, terms = index["spine"]
    A = "w439130.w873140."
    assert head == A + "w053171"
    assert [t[0] for t in terms] == [35730345, 35730347, 35730380, 35730382, 35730384, 35730386]
    lift, loc, transfer, size, _, _ = [z[0] for z in terms]
    L = atom(A + "w257939")
    kernel = apply(atom(A + "w761092"), L)
    if args.work == "sharp":
        # The new bounds use only Tests threshold. The original size estimate
        # and the earlier Height hypothesis are absent from this application.
        cert = apply(atom(A + "w586686"), lift, loc)
        tests = apply(transfer, kernel, cert)
        for k, new in pairs:
            newtheorem(new, bodies[proofs[k]["type"]], apply(atom(k), tests))
        # Eq.{1} and Eq.refl.{1} compare whole functions Nat -> Nat.
        # The standard kernel and con-ron must check this direct equality.
        ol += 1
        write({"il": ol, "succ": 0})

        def eq_const(key):
            return e(const={"name": decl[key][1], "us": [ol]})

        typ = proofs["ABCSharp.threshold"]["type"]
        own = atom("ABCSharp.threshold")
        orig = apply(atom("w439130.w564828.w710886"), kernel)
        equality = apply(eq_const("Eq"), typ, own, orig)
        newtheorem("ABCProject11Threshold", equality, apply(eq_const("Eq.refl"), typ, own))
    else:
        sequence = apply(atom("w439130.w564828.w710886"), kernel)
        cert = apply(atom(A + "w586686"), lift, loc)
        tests = apply(transfer, kernel, cert)
        height = apply(atom(A + "w086910"), size, L)
        for k, new in pairs:
            # The remaining target does not depend on B. A loose variable would be rejected.
            ty = proofs[k]["type"]
            for _ in range(3):
                ty = bodies[ty]
            newtheorem(new, ty, apply(atom(k), sequence, tests, height))
print("merged", target.stat().st_size, sha(target))
