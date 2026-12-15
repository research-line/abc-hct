#!/usr/bin/env python3
"""Reproduce the lexical counts for the pinned 41 statements.

Use --workspace for optional elaboration and axiom probes with Lean 4.36.0.
The counters use regular expressions. The archive contains proof placeholders.

Usage:
    python3 audit_alpoge_41.py --archive statements_only.tar.gz --workspace ./mathlib4_workspace
"""

from __future__ import annotations

import argparse
import hashlib
import io
import json
import re
import subprocess
import tarfile
import tempfile
import time
from pathlib import Path

EXPECTED_TAR_SHA256 = "8320c39d8c43ba74d4ba5d3b2e3bb87a6340764d1c2e5d923d3f99f848636796"
EXPECTED_TAR_BYTES = 69913


def count_markers(text: str) -> dict[str, int]:
    return {
        "lines": len(text.splitlines()),
        "def": len(re.findall(r"(?m)^\s*(?:noncomputable\s+|private\s+|protected\s+)*def\b", text)),
        "abbrev": len(re.findall(r"(?m)^\s*(?:noncomputable\s+|private\s+|protected\s+)*abbrev\b", text)),
        "structure": len(re.findall(r"(?m)^\s*structure\b", text)),
        "instance": len(re.findall(r"(?m)^\s*(?:noncomputable\s+)*instance\b", text)),
        "attr_instance": len(re.findall(r"(?m)^\s*attribute\s+\[(?:local\s+)?instance\]", text)),
        "theorem": len(re.findall(r"(?m)^\s*theorem\b", text)),
        "lemma": len(re.findall(r"(?m)^\s*lemma\b", text)),
        "class": len(re.findall(r"(?m)^\s*class\b", text)),
        "sorry": len(re.findall(r"\bsorry\b", text)),
        "line_comments": len(re.findall(r"--", text)),
        "block_comments": len(re.findall(r"/-", text)),
    }


def run_audit(archive_path: Path, workspace: Path | None) -> dict:
    raw = archive_path.read_bytes()
    sha = hashlib.sha256(raw).hexdigest()
    if len(raw) != EXPECTED_TAR_BYTES or sha != EXPECTED_TAR_SHA256:
        raise ValueError(
            f"Archive mismatch: got {len(raw)} B / {sha}, expected {EXPECTED_TAR_BYTES} B / {EXPECTED_TAR_SHA256}"
        )

    records = []
    t_start = time.perf_counter()
    with tempfile.TemporaryDirectory() as tmp:
        tmp_dir = Path(tmp)
        with tarfile.open(fileobj=io.BytesIO(raw), mode="r:gz") as tf:
            tf.extractall(tmp_dir, filter="data")
        lean_files = sorted(tmp_dir.rglob("*.lean"), key=lambda p: p.name)
        if len(lean_files) != 41 or len({p.stem for p in lean_files}) != 41:
            raise ValueError("Expected 41 different Lean files")
        for lf in lean_files:
            fbytes = lf.read_bytes()
            ftext = fbytes.decode("utf-8")
            fsha = hashlib.sha256(fbytes).hexdigest()
            stem = lf.stem
            stats = count_markers(ftext)
            rec = {
                "file": lf.name,
                "stem": stem,
                "bytes": len(fbytes),
                **stats,
                "sha256": fsha,
                "sha256_12": fsha[:12],
            }
            if workspace is not None:
                with tempfile.TemporaryDirectory(prefix="Probe", dir=workspace.resolve()) as td:
                    probe = Path(td) / lf.name
                    probe_src = ftext.rstrip() + f"\n\n#check {stem}.statement\n#print axioms {stem}.statement\n"
                    probe.write_text(probe_src, encoding="utf-8")
                    t0 = time.perf_counter()
                    proc = subprocess.run(
                        ["lake", "env", "lean", str(probe.relative_to(workspace.resolve()))],
                        cwd=workspace,
                        capture_output=True,
                        text=True,
                        encoding="utf-8",
                    )
                    rec["returncode"] = proc.returncode
                    rec["elapsed_sec"] = round(time.perf_counter() - t0, 3)
                    rec["stdout"] = proc.stdout
                    rec["stderr"] = proc.stderr
            records.append(rec)

    return {
        "archive_bytes": len(raw),
        "archive_sha256": sha,
        "total_files": len(records),
        "total_wall_sec": round(time.perf_counter() - t_start, 3),
        "records": records,
    }


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--archive", type=Path, required=True)
    ap.add_argument("--workspace", type=Path, default=None)
    ap.add_argument("--out", type=Path, default=Path("forensic_audit_out.json"))
    args = ap.parse_args()
    res = run_audit(args.archive, args.workspace)
    with args.out.open("x", encoding="utf-8") as f:
        f.write(json.dumps(res, indent=2, ensure_ascii=False) + "\n")
    print(f"Audited {res['total_files']} files -> {args.out}")
    if args.workspace and any(r["returncode"] or "sorryAx" not in r["stdout"] for r in res["records"]):
        raise SystemExit("Elaboration failed or axiom output differed. Inspect the JSON.")


if __name__ == "__main__":
    main()
