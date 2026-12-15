#!/usr/bin/env python3
"""Replay the closed numerical estimates on the pinned export. Python 3.11+ and Lean 4.36.0.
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
    ("ABCBounds.ndjson", "f5aa21c46287d66b20867cddf3f736013d318b3108a6dafd5fa0a28b3fc5b3c0"),
    ("ABCNote.ndjson", "564576edfd881d13bb4033e471a8cc53218558fe5e8df52f5e18eee2398e309f"),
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
                "con-ron: accepted 131943 declarations (--verified)",
            ),
        ]:
            start = now()
            exe = Path(shutil.which(cmd[0])).resolve()
            print(start, *cmd, file=sys.stderr, flush=True)
            proc = sp.run(cmd, cwd=temp, stdout=sp.PIPE, stderr=sp.STDOUT, text=True, check=True)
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
