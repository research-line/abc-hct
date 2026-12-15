"""Verify the frozen outputs and cross-check all counts in Section 3 (Python 3.10+)."""

import csv
import hashlib
import json
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "supplementary" / "audit"
DIGESTS = {
    "mit-census.json": "267f6836eeb52556a6083788143fe7105b4683e4beb7d2b5b59ab0d1406b6904",
    "project-11-traces.json": "6537b7cac79afffd71a016ecdabee5c8a7665c769235b7ab8444eae8f0f49cd4",
    "F02-imports.tsv": "380b0eb4ccde3e722c419c8c6960e4e98e918036a2e339b238685d6d485e9c12",
}
SOURCES = {
    "census.py": "903388084a4edada1af6bd277bc005a1224c8730d6f841696b51258e1e0666d7",
    "inspect_project11.py": "30acc0c96b486e7650c029ad1dbc9398439554c7585628a2fd4ad160e7018f75",
    "ABCComparison.lean": "893ef72e0795afaf247529df6afadaea6e126f0e0913d6db756adf5649a9458a",
    "ABCBinary.lean": "14f6fa9f4f8221bb2d2a6b5cf10128521a48f7d15b409c09602c9130e604f2e7",
}
ORDER = ("F02", "F09", "F16", "F18", "F26")


def load(name):
    return json.loads((AUDIT / name).read_text(encoding="utf-8"))


class Comparison(unittest.TestCase):
    def test_artifacts(self):
        for base, manifest in ((AUDIT, DIGESTS), (ROOT / "paper", SOURCES)):
            for name, expected in manifest.items():
                with self.subTest(name=name):
                    data = (base / name).read_bytes()
                    assert hashlib.sha256(data).hexdigest() == expected

    def test_imports(self):
        data = load("mit-census.json")
        assert [len(data[k]) for k in ("archives", "projects", "targets", "codes")] == [14, 15, 56, 41]
        assert list(map(sum, zip(*data["projects"].values(), strict=True))) == [100327, 14577554, 56]
        rows = [r for r in data["targets"] if r["project"] == "project-11"]
        assert [r["original_codes"] for r in rows] == [[x] for x in ORDER]
        assert sorted(rows[0]["overlap"].values()) == [2509] * 4
        with (AUDIT / "F02-imports.tsv").open(encoding="utf-8", newline="") as stream:
            imports = list(csv.DictReader(stream, delimiter="\t"))
        assert len(imports) == 2511
        assert sum(int(row["lines"]) for row in imports) == 324565

    def test_boundary(self):
        data = load("project-11-traces.json")
        joint = data["common_prefix"]
        assert (joint["bytes"], joint["records"]) == (70417026, 1323307)
        assert joint["sha256"] == "b79e59fb8ff7fe19351d37c9d12588fb69eb8124c25d6f8257067f82c0f1c243"
        for key, name in (("challenge", "sorryAx"), ("solution", "w351061")):
            item = joint["next_" + key]
            assert (item["in"], item["str"]["str"]) == (94036, name)
        challenge, solution = data["traces"][:2]
        assert challenge["root_type_constant_id"] == 94035
        assert solution["root_type_constant_id"] == 94035
        assert challenge["target"] == solution["target"]
        assert solution["sha256"] == "ff171433d3f76546656ddf368168fb4e3dfb924f64850b4b9a9d4ae53bb7b24d"

    def test_references(self):
        traces = load("project-11-traces.json")["traces"][1:]
        markers = ("w439130.v285448", "w439130.w873140.w586686", "w439130.w873140.w794403", "w439130.w398142")
        assert len(traces) == 5
        for t, code, signs in zip(traces, ORDER, ("++-+", "+++-", "+++-", "+++-", "+---"), strict=True):
            assert t["original_prefixes_in_export"] == [code]
            assert t["reachable_axioms"] == ["Classical.choice", "Quot.sound", "propext"]
            assert "".join("+" if t["markers"][m] else "-" for m in markers) == signs


if __name__ == "__main__":
    unittest.main(verbosity=2)
