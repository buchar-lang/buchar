#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

import difflib
import os
import pathlib
import re
import subprocess
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import bucle_locator  # noqa: E402  (the path above must be set first)


ANSI_RE = re.compile(r"\x1b\[[0-9;]*m")


def strip_ansi(text: str) -> str:
    return ANSI_RE.sub("", text)


def norm_text(text: str | None) -> str:
    if text is None:
        return ""
    return strip_ansi(text).replace("\r\n", "\n").rstrip() + ("\n" if text else "")


def find_repo_root(start: pathlib.Path) -> pathlib.Path:
    path = start.resolve()
    for cand in [path] + list(path.parents):
        if (cand / "CMakeLists.txt").exists() or (cand / "languages").exists():
            return cand
    return path.parents[3] if len(path.parents) >= 3 else path


HERE = pathlib.Path(__file__).resolve()
ROOT = find_repo_root(HERE)
IS_WIN = sys.platform.startswith("win")
PATH_SEP = ";" if IS_WIN else ":"
LANGUAGES_DIR = (ROOT / "languages").resolve()


def find_bucle(print_found: bool = False) -> str:
    """The executable under test, chosen by bucle_locator.

    Refuses rather than guessing when both release trees are built; see that
    module for the selection order.
    """
    return bucle_locator.resolve_or_exit(root=ROOT, announce=print_found)


def harness_env(languages_dir: pathlib.Path = LANGUAGES_DIR) -> dict[str, str]:
    env = os.environ.copy()
    lang_path = str(languages_dir)
    if "BUCHAR_LANG_PATH" in env:
        if lang_path not in env["BUCHAR_LANG_PATH"]:
            env["BUCHAR_LANG_PATH"] = env["BUCHAR_LANG_PATH"] + PATH_SEP + lang_path
    else:
        env["BUCHAR_LANG_PATH"] = lang_path
    return env


def run_cmd(args: list[str],
            cwd: pathlib.Path,
            stdin_input: str | None = None,
            normalize=norm_text) -> tuple[int, str, str]:
    proc = subprocess.run(
        args,
        cwd=cwd,
        env=harness_env(),
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        input=stdin_input,
        text=True,
    )
    return proc.returncode, normalize(proc.stdout), normalize(proc.stderr)


def read_text_file(path: pathlib.Path) -> str:
    return path.read_text(encoding="utf-8").replace("\r\n", "\n").rstrip() + "\n"


def write_text_file(path: pathlib.Path, content: str):
    path.parent.mkdir(parents=True, exist_ok=True)
    normalized = content.replace("\r\n", "\n").rstrip() + ("\n" if content else "")
    path.write_text(normalized, encoding="utf-8")


def unified_diff(tag: str, expected: str, actual: str):
    if expected == actual:
        return None
    return "\n".join(
        difflib.unified_diff(
            expected.splitlines(),
            actual.splitlines(),
            fromfile=f"{tag} (expected)",
            tofile=f"{tag} (got)",
            lineterm="",
        )
    )
