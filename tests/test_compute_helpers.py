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


def _find_bash() -> str:
    """Prefer Git Bash over WSL bash.exe on Windows so native paths work reliably."""
    if os.name == "nt":
        for candidate in (
            r"C:\Program Files\Git\bin\bash.exe",
            r"C:\Program Files\Git\usr\bin\bash.exe",
        ):
            if Path(candidate).exists():
                return candidate
        git_exe = shutil.which("git")
        if git_exe:
            git_bash = Path(git_exe).resolve().parent.parent / "bin" / "bash.exe"
            if git_bash.exists():
                return str(git_bash)
    return shutil.which("bash") or "bash"


BASH = _find_bash()


@pytest.fixture
def compute_env(tmp_path):
    env = os.environ.copy()
    env.update(COMPUTE_HOST="example.invalid", COMPUTE_USER="researcher", COMPUTE_SSH_KEY="/tmp/test key")
    env.pop("RUN_NOW", None)
    ssh_args_file = tmp_path / "ssh-args"
    ssh = tmp_path / "ssh"
    ssh.write_text('#!/bin/sh\nprintf "%s\\n" "$@" >> "$SSH_ARGS"\nprintf "%s\\n" EXISTS\n', encoding="utf-8", newline="\n")
    ssh.chmod(0o755)
    if os.name == "nt":
        ssh_helper = tmp_path / "ssh_stub.py"
        ssh_helper.write_text(
            "import os, pathlib, sys\n"
            "with pathlib.Path(os.environ['SSH_ARGS']).open('a', encoding='utf-8') as f:\n"
            "    for arg in sys.argv[1:]:\n"
            "        f.write(arg + '\\n')\n"
            "print('EXISTS')\n",
            encoding="utf-8",
            newline="\n",
        )
        ssh_cmd = tmp_path / "ssh.cmd"
        ssh_cmd.write_text(f'@echo off\r\npython "{ssh_helper}" %*\r\n', encoding="utf-8", newline="\r\n")
    env["SSH_ARGS"] = str(ssh_args_file)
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
        [BASH, str(SCRIPTS / "mstar_h3a_2primary_cusp_fan_launcher.sh")],
        [BASH, "-c", remote_example()],
    ]
    for command in commands:
        result = subprocess.run(command, env=compute_env, capture_output=True, text=True, check=False)
        assert result.returncode != 0
        assert missing in result.stderr
        assert "EXISTS" not in result.stdout


def test_shell_remote_instructions_with_configuration(compute_env):
    result = subprocess.run(
        [BASH, str(SCRIPTS / "mstar_h3a_2primary_cusp_fan_launcher.sh")],
        env=compute_env,
        capture_output=True,
        text=True,
        check=False,
    )
    assert result.returncode == 0
    assert '"$COMPUTE_SSH_KEY" "$COMPUTE_USER@$COMPUTE_HOST"' in result.stdout
    cmd = remote_example()
    if os.name == "nt":
        ssh_stub_path = Path(compute_env["SSH_ARGS"]).parent / "ssh"
        drive = ssh_stub_path.drive[0].lower()
        ssh_stub_posix = f"/{drive}{ssh_stub_path.as_posix()[2:]}"
        cmd = f'ssh() {{ "{ssh_stub_posix}" "$@"; }}\n{cmd}'
    result = subprocess.run([BASH, "-c", cmd], env=compute_env, capture_output=True, text=True)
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
