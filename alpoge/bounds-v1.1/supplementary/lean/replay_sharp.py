#!/usr/bin/env python3
"""Replay the closed estimates on the pinned export. Python 3.11+ and Lean 4.36.0.
The two inputs must be in the current directory. Output is a JSON receipt.
No remote access, no private paths, no extra packages. Allow 2.1 GB of scratch space.
"""

import hashlib
import json
import shutil
import subprocess as sp
import sys
import tempfile
from datetime import datetime, timezone
from pathlib import Path

FILES = [
    (
        "AbcInequalityRationalsProved.solution.ndjson",
        "ff171433d3f76546656ddf368168fb4e3dfb924f64850b4b9a9d4ae53bb7b24d",
    ),
    ("ABCSharp.ndjson", "e664e3dbe69ed26bc922f180bb2573f577f4a2de20e09635d65b3c5250c8eaef"),
    ("SharpClosed.ndjson", "05c2c0cdb1079dca08b1b5ed4c79dc6f2c07d87ba841a42460408d300a4d8fda"),
]


def digest(p):
    with open(p, "rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def checked(p, h):
    if digest(p) != h:
        raise ValueError(f"Unexpected SHA-256 for {p.name}")
    return {"name": p.name, "size": p.stat().st_size, "sha256": h}


def now():
    return datetime.now(timezone.utc).isoformat(timespec="seconds")


def main():
    job = {"start": now(), "inputs": [checked(Path(n), h) for n, h in FILES[:2]], "checks": []}
    version = sp.check_output(["lean", "--version"], text=True).strip()
    if "version 4.36.0," not in version:
        raise ValueError(version)
    job["lean"] = version
    with tempfile.TemporaryDirectory(dir=Path.cwd()) as temp:
        combined = Path(temp) / FILES[-1][0]
        with combined.open("xb") as f:
            for n, _ in FILES[:2]:
                with open(n, "rb") as src:
                    shutil.copyfileobj(src, f, 1024 * 1024 * 8)
        job["combined"] = checked(combined, FILES[-1][1])
        for cmd, msg in [
            (["leanchecker", "--from-export", combined.name], "Lean default kernel accepts the solution"),
            (
                ["con-ron", "--verified", "--jobs=2", combined.name],
                "con-ron: accepted 132093 declarations (--verified)",
            ),
        ]:
            start = now()
            binary = shutil.which(cmd[0])
            if not binary:
                raise FileNotFoundError(f"Missing checker: {cmd[0]}")
            exe = Path(binary).resolve()
            print(start, *cmd, file=sys.stderr, flush=True)
            proc = sp.run([str(exe), *cmd[1:]], cwd=temp, stdout=sp.PIPE, stderr=sp.STDOUT, text=True, check=True)
            if msg not in proc.stdout:
                raise ValueError(proc.stdout[:500])
            if checked(combined, FILES[-1][1]) != job["combined"]:
                raise ValueError("Input changed")
            job["checks"].append(
                {
                    "command": cmd,
                    "binary_sha256": digest(exe),
                    "start": start,
                    "finish": now(),
                    "exit": proc.returncode,
                    "output": proc.stdout.strip().splitlines(),
                }
            )
            print(now(), msg, file=sys.stderr, flush=True)
    job["finish"] = now()
    print(json.dumps(job, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
