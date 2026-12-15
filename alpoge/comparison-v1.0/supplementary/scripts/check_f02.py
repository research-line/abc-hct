"""Replay the supplementary con-ron check with the pinned F02 input."""

import hashlib
import shutil
import subprocess
import sys
from argparse import ArgumentParser
from pathlib import Path

INPUT = "ff171433d3f76546656ddf368168fb4e3dfb924f64850b4b9a9d4ae53bb7b24d"
ARM64 = "7465bff67f9fdb1313bae4ad3cd32a876b8271bd09143e28c78ed452649fa6b3"


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("export", type=Path, help="Decompressed Project 11 abc solution")
    parser.add_argument("--checker", default="con-ron", help="Lean 4.36.0 bin/con-ron")
    args = parser.parse_args()
    tool = shutil.which(args.checker)
    if tool is None:
        parser.error("Provide the checker from your Lean 4.36.0 toolchain.")
    binary = Path(tool).resolve()
    tool_digest = digest(binary)
    print("Checker SHA-256", tool_digest)
    if tool_digest != ARM64:
        print("Different binary from the macOS ARM64 reference run.", file=sys.stderr)
    path = args.export.resolve(strict=True)
    if path.stat().st_size != 2007093454 or digest(path) != INPUT:
        parser.error("Unexpected input. Check decompression and the SHA-256 list.")
    print("Input SHA-256", INPUT)
    print("con-ron --verified --jobs=2", path.name, flush=True)
    run = subprocess.run(
        [str(binary), "--verified", "--jobs=2", str(path)], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True
    )
    print(run.stdout, end="")
    run.check_returncode()
    if "accepted 131888 declarations (--verified)" not in run.stdout or digest(path) != INPUT:
        raise SystemExit("Unexpected result. Inspect the checker's output and input file.")
    print("Input after replay", INPUT)


if __name__ == "__main__":
    main()
