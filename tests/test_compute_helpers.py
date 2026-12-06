"""Tests for private compute connection configuration."""

import ast
import os
import shutil
import subprocess
import textwrap
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
SCRIPTS = ROOT / "_scripts"
VARIABLES = ("COMPUTE_HOST", "COMPUTE_USER", "COMPUTE_SSH_KEY")


@pytest.fixture
def compute_env(tmp_path):
    env = os.environ.copy()
    env.update(COMPUTE_HOST="example.invalid", COMPUTE_USER="researcher", COMPUTE_SSH_KEY="/tmp/test key")
    env.pop("RUN_NOW", None)
    ssh = tmp_path / "ssh"
    ssh.write_text('#!/bin/sh\nprintf "%s\\n" "$@" >> "$SSH_ARGS"\nprintf "%s\\n" EXISTS\n', encoding="utf-8")
    ssh.chmod(0o755)
    env["SSH_ARGS"] = str(tmp_path / "ssh-args")
    env["PATH"] = f"{tmp_path}{os.pathsep}{env['PATH']}"
    return env


def remote_example():
    source = (SCRIPTS / "mstar_ord_calculation_n109.py").read_text(encoding="utf-8")
    doc = ast.get_docstring(ast.parse(source))
    return textwrap.dedent(doc.split("Remote Sage:\n", 1)[1].split("\n\nLocal Sage", 1)[0])


@pytest.mark.parametrize("missing", VARIABLES)
@pytest.mark.parametrize("empty", [False, True])
def test_shell_remote_instructions_require_configuration(compute_env, missing, empty):
    if empty:
        compute_env[missing] = ""
    else:
        del compute_env[missing]

    commands = [
        ["bash", str(SCRIPTS / "mstar_h3a_2primary_cusp_fan_launcher.sh")],
        ["bash", "-c", remote_example()],
    ]
    for command in commands:
        result = subprocess.run(command, env=compute_env, capture_output=True, text=True, check=False)
        assert result.returncode != 0
        assert missing in result.stderr
        assert "EXISTS" not in result.stdout


def test_shell_remote_instructions_with_configuration(compute_env):
    result = subprocess.run(
        ["bash", str(SCRIPTS / "mstar_h3a_2primary_cusp_fan_launcher.sh")],
        env=compute_env,
        capture_output=True,
        text=True,
        check=False,
    )
    assert result.returncode == 0
    assert '"$COMPUTE_SSH_KEY" "$COMPUTE_USER@$COMPUTE_HOST"' in result.stdout
    result = subprocess.run(["bash", "-c", remote_example()], env=compute_env, capture_output=True, text=True)
    assert result.returncode == 0
    assert "EXISTS" in result.stdout
    assert Path(compute_env["SSH_ARGS"]).read_text(encoding="utf-8").splitlines()[:3] == [
        "-i",
        "/tmp/test key",
        "researcher@example.invalid",
    ]


@pytest.mark.skipif(shutil.which("pwsh") is None, reason="PowerShell is not installed")
@pytest.mark.parametrize("missing", [*VARIABLES, "RemoteRoot"])
def test_fetch_requires_configuration(compute_env, missing):
    command = ["pwsh", "-NoProfile", "-File", str(SCRIPTS / "mstar_h3a_fetch_mac_results.ps1")]
    if missing != "RemoteRoot":
        del compute_env[missing]
        command.extend(["-RemoteRoot", "/remote/root"])
    result = subprocess.run(command, env=compute_env, capture_output=True, text=True, check=False)
    assert result.returncode != 0
    assert missing in result.stderr


@pytest.mark.skipif(shutil.which("pwsh") is None, reason="PowerShell is not installed")
def test_fetch_uses_configured_connection(compute_env, tmp_path):
    result = subprocess.run(
        [
            "pwsh",
            "-NoProfile",
            "-File",
            str(SCRIPTS / "mstar_h3a_fetch_mac_results.ps1"),
            "-RemoteRoot",
            "/remote/root",
            "-LocalRoot",
            str(tmp_path),
            "-DryRun",
        ],
        env=compute_env,
        capture_output=True,
        text=True,
        check=False,
    )
    assert result.returncode == 0, result.stderr
    assert "researcher@example.invalid:/remote/root/_results/" in result.stdout
    assert "/tmp/test key" in result.stdout
    ssh_args = Path(compute_env["SSH_ARGS"]).read_text(encoding="utf-8").splitlines()
    assert ssh_args[:8] == [
        "-n",
        "-T",
        "-i",
        "/tmp/test key",
        "-o",
        "BatchMode=yes",
        "-o",
        "ConnectTimeout=8",
    ]
    assert ssh_args[8] == "researcher@example.invalid"
