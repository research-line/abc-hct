"""Offline integrity and claim-boundary tests for the December 2026 publications."""

import csv
import hashlib
import json
import re
import subprocess
import sys
import zipfile
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
A = ROOT / "alpoge"
C = A / "comparison-v1.0"
NOTE = A / "bounds-v1.0"
SHARP = A / "bounds-v1.1"
L = ROOT / "paper-a" / "v2.2"
F = A / "forensics-v0.3"
AXIOMS = ["Classical.choice", "Quot.sound", "propext"]
SOLUTION = "ff171433d3f76546656ddf368168fb4e3dfb924f64850b4b9a9d4ae53bb7b24d"
PUBLISHED = {
    "10.5281/zenodo.25220963": {
        "abc_landscape_en.pdf": "f453818d797e113529df162dce2366917c5db031db22f59cf7043bd6468d1b11",
        "abc_landscape_de.pdf": "6807cf589171e877b4c004d990272f4a7fba5ded685a9d9727e921356790c5d5",
    },
    "10.5281/zenodo.25219531": {
        "alpoge_what_lean_revealed_de.pdf": "645c3f391cedd52ee403fe5d406f029d73dfe4e47e77d737960821811529645a",
        "alpoge_what_lean_revealed_en.pdf": "004e982c7dd2fda2f79683311ee4ec08020ec9f62aa2d86bc6fbd8a018aa03b6",
    },
    "10.5281/zenodo.25233845": {
        "abc_explicit_bounds_de.pdf": "14695f1ca78be004fd57e57b2ae0c5a7cf4819bf96b680cb630a5015493dac7d",
        "abc_explicit_bounds_en.pdf": "8ab66762f6543454efc14d26d80f8cd820933b782bd74a5b75681736eaf3541f",
    },
    "10.5281/zenodo.25218490": {
        "abc_explicit_bounds_de.pdf": "180d011e99794203ec65f212abcee00a86ae2a37dd1cac2f36e05003e26c386c",
        "abc_explicit_bounds_en.pdf": "70df48ab305c5bbbeb1718c32e933d6c2998cbf9a3e276c83d48009802b71f2c",
    },
    "10.5281/zenodo.25216707": {
        "alpoge_41_lean_forensics_en.pdf": "e8c4b332b7c127d545138bf78028875501878fa082990006108bfa3cd657bc50",
        "alpoge_41_lean_forensics_de.pdf": "874f85d05f0d48027f2aa50ecc2f96ca502791aa4192820fb26e501d58ce70bf",
    },
    "10.5281/zenodo.25215712": {
        "alpoge_abc_reconstruction_en.pdf": "afca50ec5cb9e43f9b5dd74dd408a4fac91847d3b8d864e46444c49f8bc5ad31",
        "alpoge_abc_reconstruction_de.pdf": "dc7f120cf1c3bbc5650356750da20d176c9f7b6485c896b33af1576f98816c0a",
    },
}


def read(path):
    return json.loads(path.read_bytes())


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def test_publications():
    checked = set()
    for folder in (A, L):
        manifest = read(folder / "manifest.json")
        for edition in manifest["publications"]:
            base = ROOT / edition["path"] / "paper"
            assert edition["doi"] not in checked
            checked.add(edition["doi"])
            assert edition["license"] == "CC-BY-4.0"
            pinned = PUBLISHED[edition["doi"]]
            assert set(pinned.keys()) == {p.name for p in base.glob("*.pdf")}
            for name, expected in pinned.items():
                paper = base / name
                assert digest(paper) == expected
                source = paper.with_suffix(".tex").read_text(encoding="utf-8")
                assert "\\begin{document}" in source
                if name.endswith("_de.pdf"):
                    assert "ö" in source
                for file in re.findall(r"\\embedfile(?:\[[^\]]*\])?\{([^}]+)\}", source):
                    assert Path(file).name == file
                    assert (base / file).is_file()
    assert checked == PUBLISHED.keys()


@pytest.mark.parametrize("folder", [A, L], ids=["alpoge", "atlas"])
def test_manifest(folder):
    files = read(folder / "manifest.json")["files"]
    for name, pin in files.items():
        path = folder / name
        assert path.resolve().is_relative_to(folder.resolve())
        assert not path.is_symlink()
        assert path.stat().st_size == pin["bytes"]
        assert digest(path) == pin["sha256"]
    assert {p.relative_to(folder).as_posix() for p in folder.rglob("*.lean")} <= files.keys()
    assert {p.relative_to(folder).as_posix() for p in folder.rglob("*.ndjson")} <= files.keys()


def test_original_probes():
    folder = F / "supplementary" / "audit"
    old = read(folder / "audit_results_v4_36_0.json")
    table = read(folder / "forensic_table_41.json")
    records = {r["file"]: r for r in old["results"]}
    assert len(records) == 41
    assert len(table) == 41
    assert set(records) == {r["file"] for r in table}
    for r in table:
        prev = records[r["file"]]
        assert prev["sha256"][:12] == r["sha256_12"]
        assert prev["returncode"] == 0
        assert "sorryAx" in prev["stdout"]
        assert r["theorem"] == 1
        assert r["sorry"] == 1
    assert [
        sum(r[k] for r in table) for k in ("bytes", "lines", "def", "abbrev", "structure", "instance", "attr_instance")
    ] == [314896, 7424, 1016, 53, 49, 29, 18]


def test_source_and_proof_census():
    result = subprocess.run(
        [sys.executable, "-B", str(C / "tests" / "test_results.py")], capture_output=True, check=True
    )
    assert b"Ran 4 tests" in result.stderr
    assert b"OK" in result.stderr


def test_reconstruction_sources():
    report = read(A / "lean" / "verification.json")
    assert len(report["modules"]) == 6
    assert len(report["sources"]) == 18
    supplied = {path.relative_to(A / "lean").as_posix(): digest(path) for path in (A / "lean").rglob("*.lean")}
    prefix = "ResearchProofs/Projects/"
    assert report["sources"].keys() - supplied.keys() == {
        prefix + "ABC38Bridge/Spec.lean",
        prefix + "ABC39Index/F12.lean",
    }
    assert supplied.items() <= report["sources"].items()
    for item in report["modules"].values():
        assert len(item["gates"]) == 5
        assert all(value is True for value in item["gates"].values())
        assert item["verdict"] == "PASS"
        assert item["toolchain"] == "leanprover/lean4:v4.36.0"


@pytest.mark.parametrize(
    ("folder", "run", "report", "names", "count", "combined"),
    [
        (
            NOTE,
            "note",
            "note_targets",
            ["ABCProject11Reduced", "ABCProject11Zero"],
            131943,
            "564576edfd881d13bb4033e471a8cc53218558fe5e8df52f5e18eee2398e309f",
        ),
        (
            SHARP,
            "sharp",
            "sharp_proof_targets",
            [
                "ABCProject11Sharp",
                "ABCProject11Square",
                "ABCProject11Logarithmic",
                "ABCProject11Excess",
                "ABCProject11Threshold",
            ],
            132093,
            "05c2c0cdb1079dca08b1b5ed4c79dc6f2c07d87ba841a42460408d300a4d8fda",
        ),
        (
            L,
            "atlas",
            "atlas_proof_targets",
            ["AtlasStrictHeight", "AtlasSuperiorTriple"],
            131947,
            "962afe15981c41673e146a09a1953797bc13ce24a83d65af5001869a9ba2c93c",
        ),
    ],
    ids=["bounds", "sharp", "atlas"],
)
def test_closed_certificates(folder, run, report, names, count, combined):
    audit = folder / "supplementary" / "lean"
    receipt = read(audit / f"replay-{run}.json")
    solution, extra = receipt["inputs"]
    assert solution["sha256"] == SOLUTION
    assert solution["size"] == 2007093454
    path = folder / "paper" / extra["name"]
    assert digest(path) == extra["sha256"]
    assert receipt["combined"]["sha256"] == combined
    assert receipt["combined"]["size"] == solution["size"] + extra["size"]
    kernel, verified = receipt["checks"]
    assert kernel["exit"] == 0
    assert verified["exit"] == 0
    assert kernel["command"][:2] == ["leanchecker", "--from-export"]
    assert verified["command"][:2] == ["con-ron", "--verified"]
    assert "Lean default kernel accepts the solution" in kernel["output"]
    assert f"con-ron: accepted {count} declarations (--verified)" in verified["output"]
    targets = read(audit / (report + ".json"))
    closed = targets[: len(names)]
    assert [t["theorem"] for t in closed] == names
    if folder == SHARP:
        assert len(targets) == 17
        assert [t["theorem"] for t in targets[len(names) :]] == [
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
        ]
        assert closed[4]["target"] == [
            [["Eq", ["forall", "n", "Nat", "Nat"]], "ABCSharp.threshold"],
            ["w439130.w564828.w710886", ["w439130.w873140.w761092", "w439130.w873140.w257939"]],
        ]
        assert closed[4]["reachable"] == 532
        assert closed[0]["census"] == {
            "record_counts": {
                "meta": 1,
                "inductive": 1757,
                "quot": 4,
                "def": 22483,
                "thm": 107785,
                "axiom": 3,
                "opaque": 65,
            },
            "declaration_records": 132097,
            "excluding_quotient_records": 132093,
            "inductive_names": 5435,
            "names": 135775,
        }
        assert all(t["census"] == closed[0]["census"] for t in targets)
        assert [t["lemma"] for t in closed[:4]] == [
            "ABCSharp.uniform",
            "ABCSharp.square",
            "ABCSharp.logarithmic",
            "ABCSharp.excess",
        ]
        for t in closed[:4]:
            assert t["also_reached"] == dict.fromkeys(
                [
                    "w439130.w873140.w086910",
                    "w403962.w233010.w854193.w336478",
                    "w439130.w873140.v942309",
                    "ABCBounds.reduced",
                    "ABCBounds.Height",
                ],
                False,
            )
    else:
        assert len(closed) == len(targets)
    for t in targets:
        assert t["axioms"] == (["propext"] if t["theorem"] == "ABCProject11Threshold" else AXIOMS)
    assert all(t["lemma"] in t["checked_names"] for t in targets)
    records = [json.loads(line) for line in path.read_bytes().splitlines()]
    assert all({"axiom", "quot", "meta"}.isdisjoint(r) for r in records)
    decl = [r for r in records if "thm" in r or "def" in r]
    assert len(decl) == count - 131888
    strings = {r["in"]: r["str"]["str"] for r in records if "in" in r and "str" in r and r["str"]["pre"] == 0}
    assert [strings[r["thm"]["name"]] for r in decl[-len(names) :]] == names
    assert [r["thm"]["type"] for r in decl[-len(names) :]] == [t["quoted_type"] for t in closed]


def test_integer_table():
    script = NOTE / "supplementary" / "lean" / "verify_integer_table.py"
    lines = subprocess.check_output([sys.executable, "-B", str(script)], text=True).splitlines()
    assert lines[0].startswith("n table 82 95 108 ")
    assert lines[1:] == ["uniform tight 6 7 8 19", "maxdiff (86, 19)", "aggregate 1517197"]
    assert (L / "paper" / "ABCBounds.lean").read_bytes() == (NOTE / "paper" / "ABCBounds.lean").read_bytes()


def test_sharp_zip_and_pins():
    paper = SHARP / "paper"
    data = SHARP / "supplementary" / "lean"
    archive = paper / "ABCChecks.zip"
    assert digest(archive) == "082370862cebacf0e8a12346c2c81c30a47c1fc767b0ae17b45137dda59bc5f2"
    assert digest(paper / "ABCSharp.ndjson") == "e664e3dbe69ed26bc922f180bb2573f577f4a2de20e09635d65b3c5250c8eaef"
    assert digest(paper / "ABCBounds.lean") == digest(NOTE / "paper" / "ABCBounds.lean")
    assert digest(paper / "ABCSharp.lean") == "4a467d845a2a936bb075465adad169992783b421af1085c96cc6256715b98f9a"
    files = {
        "replay_sharp.py",
        "inspect_sharp.py",
        "threshold_offsets.py",
        "threshold_offsets.csv",
        "replay-sharp.json",
        "sharp_proof_targets.json",
    }
    with zipfile.ZipFile(archive) as z:
        assert z.testzip() is None
        assert len(z.namelist()) == len(set(z.namelist()))
        assert set(z.namelist()) == files | {"LICENSE", "README.md", "SHA256SUMS"}
        for n in files:
            assert z.read(n) == (data / n).read_bytes()
        assert z.read("LICENSE") == (ROOT / "LICENSE").read_bytes()
        manifest = z.read("SHA256SUMS").decode().splitlines()
        assert manifest == [
            hashlib.sha256(z.read(n)).hexdigest() + "  " + n for n in sorted(files | {"LICENSE", "README.md"})
        ]
    for lang in ("de", "en"):
        source = (paper / f"abc_explicit_bounds_{lang}.tex").read_text(encoding="utf-8")
        assert set(re.findall(r"\\embedfile(?:\[[^\]]*\])?\{([^}]+)\}", source)) == {
            "ABCChecks.zip",
            "ABCSharp.lean",
            "ABCBounds.lean",
            "ABCSharp.ndjson",
            "MATHLIB-LICENSE.txt",
        }
        receipt = read(data / "replay-sharp.json")
        for entry in [*receipt["inputs"], receipt["combined"]]:
            assert source.count(entry["sha256"]) == 1
        for check in receipt["checks"]:
            assert source.count(check["binary_sha256"]) == 1
        assert source.count(digest(archive)) == 1
    assert not re.search(r"\b(?:sorry|admit|sorryAx|axiom)\b", (paper / "ABCSharp.lean").read_text(encoding="utf-8"))


def test_sharp_table_and_figures():
    data = SHARP / "supplementary" / "lean"
    actual = subprocess.check_output([sys.executable, "-B", str(data / "threshold_offsets.py")])
    assert actual.replace(b"\r\n", b"\n") == (data / "threshold_offsets.csv").read_bytes()
    rows = list(csv.DictReader(actual.decode().splitlines()))
    assert [int(r["n"]) for r in rows] == list(range(31))
    assert [int(r["n"]) for r in rows if int(r["offset_lower"]) == 83] == [8]
    assert [int(r["n"]) for r in rows if int(r["offset_v1"]) == 86] == [6, 7, 8, 19]
    assert max(int(r["offset_upper"]) for r in rows) == 83
    assert [int(rows[n]["offset_upper"]) + 12 * n for n in [0, 1, 2, 8, 10]] == [79, 92, 105, 179, 201]
    for n, row in enumerate(rows):
        j = n + 2
        d = 4 * j - j // 11 - 2
        assert (int(row["j"]), int(row["d"])) == (j, d)
        q, u = int(row["Q"]), int(row["U"])
        assert u <= q < 2 ** (12 * j + 59)
        assert (int(row["offset_upper"]), int(row["offset_lower"])) == (
            q.bit_length() - 12 * n,
            u.bit_length() - 12 * n,
        )
        assert (row["exact"] == "True") == (u.bit_length() == q.bit_length())
        # The lower margin survives division of B_j by (n+1)^2.
        assert u - (1 << (u.bit_length() - 1)) >= ((n + 1) ** 2).bit_length()
    for lang in ("de", "en"):
        src = (SHARP / "paper" / f"abc_explicit_bounds_{lang}.tex").read_text(encoding="utf-8")
        for key in ["offset_v1", "offset_upper"]:
            points = " ".join(f"({n},{row[key]})" for n, row in enumerate(rows))
            assert points in src
        for key in ["offset_upper", "offset_lower"]:
            markers = ",".join(f"{n}/{row[key]}" for n, row in enumerate(rows))
            assert "{" + markers + "}" in src
