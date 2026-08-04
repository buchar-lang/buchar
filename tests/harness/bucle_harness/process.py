"""Repository paths and subprocess helpers for the shared harness."""

import os
import pathlib
import re
import subprocess
import sys


ROOT = pathlib.Path(__file__).resolve().parents[3]
LANGUAGES_DIR = (ROOT / "languages").resolve()
ANSI_RE = re.compile(r"\x1b\[[0-9;]*m")


def norm_text(text: str | None) -> str:
    if not text:
        return ""
    return ANSI_RE.sub("", text).replace("\r\n", "\n").rstrip() + "\n"


def strip_bucle_banner(text: str) -> str:
    """Remove the fused CLI's two banner lines from captured program output."""
    lines = text.splitlines(keepends=True)
    if (len(lines) >= 2 and lines[0].startswith("Bucle - ")
            and lines[1].startswith("Created as part of the Buchar")):
        return "".join(lines[2:])
    return text


def find_bucle() -> str:
    configured = (os.environ.get("BUCLE") or os.environ.get("BUCLE_EXE")
                  or os.environ.get("BUCHARDK") or os.environ.get("BUCHARDK_EXE"))
    if configured:
        return configured

    names = ("bucle.exe", "buchle.exe") if sys.platform.startswith("win") else ("bucle", "buchle")
    roots = (
        ROOT / "out" / "build" / "clang-release-dev-win" / "bin" / "Release",
        ROOT / "out" / "build" / "clang-release-win" / "bin" / "Release",
        ROOT / "build" / "Release",
        ROOT / "build",
    )
    for directory in roots:
        for name in names:
            candidate = directory / name
            if candidate.exists():
                return str(candidate)
    raise FileNotFoundError("bucle executable not found; build a release preset or set BUCLE")


def harness_env() -> dict[str, str]:
    environment = os.environ.copy()
    separator = ";" if sys.platform.startswith("win") else ":"
    language_path = str(LANGUAGES_DIR)
    current = environment.get("BUCHAR_LANG_PATH")
    if current and language_path not in current:
        environment["BUCHAR_LANG_PATH"] = current + separator + language_path
    elif not current:
        environment["BUCHAR_LANG_PATH"] = language_path
    return environment


def run_process(command: list[str], *, cwd: pathlib.Path = ROOT,
                stdin_text: str | None = None, timeout: int | None = None
                ) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        command,
        cwd=cwd,
        env=harness_env(),
        capture_output=True,
        text=True,
        input=stdin_text,
        timeout=timeout,
    )
