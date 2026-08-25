"""Repository paths and subprocess helpers for the shared harness."""

import os
import pathlib
import re
import subprocess
import sys


ROOT = pathlib.Path(__file__).resolve().parents[3]
LANGUAGES_DIR = (ROOT / "languages").resolve()
ANSI_RE = re.compile(r"\x1b\[[0-9;]*m")

# A golden must not name the directory it was recorded in. Two absolute paths
# reach captured output, and both are recording-machine state rather than
# compiler behaviour:
#
#   The worktree root, through a compiler diagnostic. A PASCALLI expect_error
#   golden carried the recording worktree's full path and therefore passed in
#   exactly that one directory and failed in every other checkout.
#
#   The CMake build directory, through the !DIFile(directory:) debug metadata
#   that embedded runtime-fragment bitcode carries into every module it is
#   linked into. That one also differs between the Dev and Stable presets, so a
#   deep expected.ll recorded under one preset could not be reproduced by the
#   other even in the same worktree.
#
# Both are replaced with stable tokens on BOTH sides of every comparison,
# because norm_text is what produces captured output and what reads goldens.
# `<repo>` is the token buchar.py already used for its compile logs.
#
# This normalizes the OBSERVATION, not the emission: generated IR still names
# the build machine, which the deployment concept forbids in a shipped package.
# That belongs to whoever owns fragment debug info, not to the harness.
_ROOT_FORMS = (
    # LLVM IR escapes backslashes, so the doubled form is a distinct string.
    # Replaced first; it does not contain the single-backslash form.
    str(ROOT).replace("\\", "\\\\"),
    str(ROOT),
    ROOT.as_posix(),
)
# Applied after the root, so the text already reads "<repo>" here. One or more
# separators, because the doubled-backslash form survives as two characters.
_BUILD_DIR_RE = re.compile(r"<repo>[\\/]+out[\\/]+build[\\/]+[A-Za-z0-9._()-]+")


def normalize_roots(text: str) -> str:
    """Replace recording-machine paths with stable tokens."""
    for form in _ROOT_FORMS:
        text = text.replace(form, "<repo>")
    return _BUILD_DIR_RE.sub("<build>", text)


def norm_text(text: str | None) -> str:
    if not text:
        return ""
    cleaned = ANSI_RE.sub("", text).replace("\r\n", "\n")
    return normalize_roots(cleaned).rstrip() + "\n"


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
        ROOT / "out" / "build" / "llvm-mingw-release-dev-win" / "bin" / "Release",
        ROOT / "out" / "build" / "llvm-mingw-release-stable-win" / "bin" / "Release",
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
