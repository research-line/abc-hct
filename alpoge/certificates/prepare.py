"""Stage the pinned sources for the Project 11 certificates in a fresh directory."""

import argparse
import hashlib
import io
import tarfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
ATLAS = HERE.parents[1] / "paper-a" / "v2.2" / "paper"
SHARP = HERE.parent / "bounds-v1.1" / "paper"
ARCHIVE = "8320c39d8c43ba74d4ba5d3b2e3bb87a6340764d1c2e5d923d3f99f848636796"
MARKER = b"theorem statement : Statement := sorry\n\n"
PINNED = {
    "ABCSharp.lean": "4a467d845a2a936bb075465adad169992783b421af1085c96cc6256715b98f9a",
    "LeanExport/Basic.lean": "2e839d4ac1ef1992cfe09c489a97928ad8f8eaea3925bc76b511c6bf85e1b8aa",
    "Statements/AbcInequalityRationals.lean": "5a7bfe3c05b84cc88862e290ec0b5e37f2a80a7a48672875781e612ee5025af1",
    "ABCBounds.lean": "164418c4f30aa40689c05eb95dc84c5a3c14daaa8ed9a0d82f1a8a7b7f6be692",
    "ABCAtlas.lean": "9fb37d29b83d1f3ddecf65bea58f58ef2e0d6d1f480f11159d7c39c711f74058",
}


def statement(path):
    if path.stat().st_size != 69913:
        raise ValueError("Unexpected archive size")
    raw = path.read_bytes()
    if hashlib.sha256(raw).hexdigest() != ARCHIVE:
        raise ValueError("Unexpected statement archive")
    with tarfile.open(fileobj=io.BytesIO(raw), mode="r:gz") as f:
        (member,) = [x for x in f if x.isfile() and Path(x.name).name == "AbcInequalityRationals.lean"]
        src = f.extractfile(member).read()
    if src.count(MARKER) != 1:
        raise ValueError("Unexpected statement body")
    return src.replace(MARKER, b"")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    parser.add_argument("exporter", type=Path, help="Lean 4.36.0 src/lean/LeanExport/Basic.lean")
    parser.add_argument("dest", type=Path, help="New directory for compilation")
    args = parser.parse_args()
    files = {
        "ABCSharp.lean": (SHARP / "ABCSharp.lean").read_bytes(),
        "LeanExport/Basic.lean": args.exporter.read_bytes(),
        "Statements/AbcInequalityRationals.lean": statement(args.archive),
        "ABCBounds.lean": (ATLAS / "ABCBounds.lean").read_bytes(),
        "ABCAtlas.lean": (ATLAS / "ABCAtlas.lean").read_bytes(),
    }
    for name, pin in PINNED.items():
        if hashlib.sha256(files[name]).hexdigest() != pin:
            raise ValueError(f"Digest mismatch for {name}")
    files["Note3.lean"] = files["ABCBounds.lean"]
    if files["ABCBounds.lean"] != (SHARP / "ABCBounds.lean").read_bytes():
        raise ValueError("Both builds must use the same ABCBounds.lean")
    for name in ("LeanExportI.lean", "LeanExportAtlas.lean", "LeanExportSharp.lean"):
        files[name] = (HERE / name).read_bytes()
    args.dest.mkdir()
    for name, b in files.items():
        target = args.dest / name
        target.parent.mkdir(exist_ok=True)
        with target.open("xb") as f:
            f.write(b)
    print(f"Staged {len(files)} source files in {args.dest}")


if __name__ == "__main__":
    main()
