"""Tests for private compute connection configuration."""

import ast
import os
import shutil
import subprocess
import sys
import textwrap
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
SCRIPTS = ROOT / "_scripts"
VARIABLES = ("COMPUTE_HOST", "COMPUTE_USER", "COMPUTE_SSH_KEY")
SUBPROCESS_TIMEOUT = 30
# The dry-run fetch test invokes the ssh stub once per item (26 items), so allow extra time on slow CI.
FETCH_TIMEOUT = 120


def _bash_executable():
    """Git Bash on Windows: a plain "bash" can be the WSL launcher in System32."""
    git = shutil.which("git") if os.name == "nt" else None
    for root in Path(git).resolve().parents if git else ():
        bash = root / "usr" / "bin" / "bash.exe"
        if bash.is_file():
            return str(bash)
    return "bash"


def _base_compute_env(tmp_path):
    env = os.environ.copy()
    env.update(COMPUTE_HOST="example.invalid", COMPUTE_USER="researcher", COMPUTE_SSH_KEY="/tmp/test key")
    env.pop("RUN_NOW", None)
    env["SSH_ARGS"] = str(tmp_path / "ssh-args")
    return env


@pytest.fixture
def compute_env(tmp_path):
    env = _base_compute_env(tmp_path)
    bin_dir = tmp_path / "sh_bin"
    bin_dir.mkdir()
    ssh = bin_dir / "ssh"
    ssh.write_text('#!/bin/sh\nprintf "%s\\n" "$@" >> "$SSH_ARGS"\nprintf "%s\\n" EXISTS\n', encoding="utf-8")
    ssh.chmod(0o755)
    path = [str(bin_dir), env["PATH"]]
    if os.name == "nt":
        # Git Bash finds cat and the like only through PATH. The stub stays first.
        path.insert(1, str(Path(_bash_executable()).parent))
    env["PATH"] = os.pathsep.join(path)
    return env


@pytest.fixture
def pwsh_compute_env(tmp_path):
    env = _base_compute_env(tmp_path)
    bin_dir = tmp_path / "pwsh_bin"
    bin_dir.mkdir()
    if os.name == "nt":
        # PowerShell on Windows cannot run extensionless shell scripts; use .cmd wrappers
        # and keep this PATH directory free of any extensionless ssh/scp files.
        ssh_stub = tmp_path / "ssh_stub.py"
        ssh_stub.write_text(
            "import os, sys\n"
            'with open(os.environ["SSH_ARGS"], "a", encoding="utf-8") as handle:\n'
            "    for arg in sys.argv[1:]:\n"
            '        handle.write(f"{arg}\\n")\n'
            'print("EXISTS")\n',
            encoding="utf-8",
        )
        # Forward %* unchanged so cmd.exe does not parse arguments containing && or [ ].
        (bin_dir / "ssh.cmd").write_text(
            f'@echo off\n"{sys.executable}" "{ssh_stub}" %*\n',
            encoding="utf-8",
        )
        (bin_dir / "scp.cmd").write_text(
            "@echo off\necho unexpected scp invocation 1>&2\nexit /b 99\n",
            encoding="utf-8",
        )
    else:
        ssh = bin_dir / "ssh"
        ssh.write_text('#!/bin/sh\nprintf "%s\\n" "$@" >> "$SSH_ARGS"\nprintf "%s\\n" EXISTS\n', encoding="utf-8")
        ssh.chmod(0o755)
        scp = bin_dir / "scp"
        scp.write_text('#!/bin/sh\necho "unexpected scp invocation" >&2\nexit 99\n', encoding="utf-8")
        scp.chmod(0o755)
    env["PATH"] = f"{bin_dir}{os.pathsep}{env['PATH']}"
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

    bash = _bash_executable()
    commands = [
        [bash, str(SCRIPTS / "mstar_h3a_2primary_cusp_fan_launcher.sh")],
        [bash, "-c", remote_example()],
    ]
    for command in commands:
        result = subprocess.run(
            command,
            env=compute_env,
            capture_output=True,
            text=True,
            check=False,
            timeout=SUBPROCESS_TIMEOUT,
        )
        assert result.returncode != 0
        assert missing in result.stderr
        assert "EXISTS" not in result.stdout


def test_shell_remote_instructions_with_configuration(compute_env):
    bash = _bash_executable()
    result = subprocess.run(
        [bash, str(SCRIPTS / "mstar_h3a_2primary_cusp_fan_launcher.sh")],
        env=compute_env,
        capture_output=True,
        text=True,
        check=False,
        timeout=SUBPROCESS_TIMEOUT,
    )
    assert result.returncode == 0
    assert '"$COMPUTE_SSH_KEY" "$COMPUTE_USER@$COMPUTE_HOST"' in result.stdout
    result = subprocess.run(
        [bash, "-c", remote_example()],
        env=compute_env,
        capture_output=True,
        text=True,
        timeout=SUBPROCESS_TIMEOUT,
    )
    assert result.returncode == 0
    assert "EXISTS" in result.stdout
    assert Path(compute_env["SSH_ARGS"]).read_text(encoding="utf-8").splitlines()[:3] == [
        "-i",
        "/tmp/test key",
        "researcher@example.invalid",
    ]


@pytest.mark.skipif(shutil.which("pwsh") is None, reason="PowerShell is not installed")
@pytest.mark.parametrize("missing", [*VARIABLES, "RemoteRoot"])
def test_fetch_requires_configuration(pwsh_compute_env, missing):
    command = ["pwsh", "-NoProfile", "-File", str(SCRIPTS / "mstar_h3a_fetch_mac_results.ps1")]
    if missing != "RemoteRoot":
        del pwsh_compute_env[missing]
        command.extend(["-RemoteRoot", "/remote/root"])
    result = subprocess.run(
        command,
        env=pwsh_compute_env,
        capture_output=True,
        text=True,
        check=False,
        timeout=SUBPROCESS_TIMEOUT,
    )
    assert result.returncode != 0
    assert missing in result.stderr


@pytest.mark.skipif(shutil.which("pwsh") is None, reason="PowerShell is not installed")
def test_fetch_uses_configured_connection(pwsh_compute_env, tmp_path):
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
        env=pwsh_compute_env,
        capture_output=True,
        text=True,
        check=False,
        timeout=FETCH_TIMEOUT,
    )
    assert result.returncode == 0, result.stderr
    assert "researcher@example.invalid:/remote/root/_results/" in result.stdout
    assert "/tmp/test key" in result.stdout
    ssh_args = Path(pwsh_compute_env["SSH_ARGS"]).read_text(encoding="utf-8").splitlines()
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
