#!/usr/bin/env python3

import difflib
import os
import pathlib
import re
import subprocess
import sys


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
    env = (
        os.environ.get("BUCLE")
        or os.environ.get("BUCLE_EXE")
        or os.environ.get("BUCHARDK")
        or os.environ.get("BUCHARDK_EXE")
    )
    if env:
        return env

    exe_names = ["bucle.exe", "buchle.exe"] if IS_WIN else ["bucle", "buchle"]
    candidates = []
    for exe in exe_names:
        candidates += [
            ROOT / "out" / "build" / "clang-release-dev-win" / "bin" / "Release" / exe,
            ROOT / "out" / "build" / "clang-release-win" / "bin" / "Release" / exe,
            ROOT / "out" / "build" / "clang-debug-win" / "bin" / "Debug" / exe,
            ROOT / "build" / "Release" / exe,
            ROOT / "build" / "Debug" / exe,
            ROOT / "build" / exe,
        ]
    for cand in candidates:
        if cand.exists():
            if print_found:
                print(f"Found bucle executable: {cand}")
            return str(cand)

    print(
        "Error: bucle executable not found. Build to out/build/... or set BUCLE env var.",
        file=sys.stderr,
    )
    sys.exit(2)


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
