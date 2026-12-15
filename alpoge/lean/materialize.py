"""Materialize six checked modules in a fresh external Lean project tree.

Supply the exact public statements_only.tar.gz. This tool reads two archive
members as bytes. It neither extracts untrusted paths nor runs Lean.
"""

import argparse
import hashlib
import json
import tarfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
PROJECTS = "ResearchProofs/Projects/"
ARCHIVE = "8320c39d8c43ba74d4ba5d3b2e3bb87a6340764d1c2e5d923d3f99f848636796"
MARKER = b"theorem statement : Statement := sorry"


def generate(archive: Path) -> dict[str, bytes]:
    if archive.stat().st_size != 69913 or hashlib.sha256(archive.read_bytes()).hexdigest() != ARCHIVE:
        raise ValueError("Wrong statements archive. See README for the required SHA-256.")
    table = json.loads((HERE / "verification.json").read_text(encoding="utf-8"))["sources"]
    inputs = {}
    with tarfile.open(archive, "r:gz") as source:
        for member in source:
            name = Path(member.name).name
            if name in {"AbcInequalityRationals.lean", "EffectiveFaltingsCosets.lean"} and member.isfile():
                if name in inputs:
                    raise ValueError(f"Duplicate input {name}")
                content = source.extractfile(member).read()
                if content.count(MARKER) != 1:
                    raise ValueError(f"Unexpected statement in {name}")
                inputs[name] = content
    bridge = inputs["AbcInequalityRationals.lean"].replace(MARKER + b"\n\n", b"")
    suffix = (HERE / "bridge-suffix.txt").read_bytes()
    out = {
        PROJECTS + "ABC38Bridge/Spec.lean": bridge.rstrip(b"\n") + b"\n\n" + suffix,
        PROJECTS + "ABC39Index/F12.lean": inputs["EffectiveFaltingsCosets.lean"].replace(MARKER, b""),
    }
    for path, digest in table.items():
        p = Path(path)
        if p.is_absolute() or ".." in p.parts or not path.startswith(PROJECTS) or p.suffix != ".lean":
            raise ValueError(f"Unexpected source location {path}")
        if path not in out:
            out[path] = (HERE / path).read_bytes()
        if hashlib.sha256(out[path]).hexdigest() != digest:
            raise ValueError(f"Reconstruction did not match {path}")
    if set(table) != set(out):
        raise ValueError("Unexpected module set")
    return out


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    parser.add_argument("dest", type=Path, help="Existing clean Mathlib project root, or new destination")
    parser.add_argument("--check-only", action="store_true", help="Compare bytes without writing")
    args = parser.parse_args()
    sources = generate(args.archive)
    if not args.check_only:
        for path in sources:
            target = args.dest / path
            if target.exists() or not target.resolve().is_relative_to(args.dest.resolve()):
                raise FileExistsError(target)
        for path, data in sources.items():
            dest = args.dest / path
            dest.parent.mkdir(parents=True, exist_ok=True)
            with dest.open("xb") as stream:
                stream.write(data)
    print(f"{len(sources)} Lean inputs match the recorded SHA-256 digests.")


if __name__ == "__main__":
    main()
