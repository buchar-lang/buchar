#!/usr/bin/env python3
"""BUBAS parse harness — compares AST output against golden files.

Usage:
  python run_parse.py           # run all tests
  python run_parse.py t01 t09   # run only tests whose name contains the fragment

Exit code: 0 = all pass, 1 = failures, 2 = setup error.
"""

import difflib
import pathlib
import re
import subprocess
import sys

HEADER_RE = re.compile(r"^--\s+(parsing.*|Full AST|Flattened AST)\s*--\s*$")

HERE   = pathlib.Path(__file__).resolve().parent
ROOT   = next(p for p in [HERE] + list(HERE.parents) if (p / "CMakeLists.txt").exists())
PROGS  = HERE.parent / "programs"
GOLDEN = HERE.parent / "golden"
IS_WIN = sys.platform.startswith("win")


def find_bubas() -> str:
    import os
    env = os.environ.get("BUBAS") or os.environ.get("BUBAS_EXE")
    if env:
        return env
    exe = "bubas.exe" if IS_WIN else "bubas"
    for cand in [
        ROOT / "out" / "build" / "clang-release-win" / "bin" / "Release" / exe,
        ROOT / "out" / "build" / "clang-debug-win"   / "bin" / "Debug"   / exe,
        ROOT / "build" / "Release" / exe,
        ROOT / "build" / exe,
    ]:
        if cand.exists():
            return str(cand)
    print("Error: bubas executable not found. Build first or set BUBAS env var.",
          file=sys.stderr)
    sys.exit(2)


def run_parse(bubas: str, bas_file: pathlib.Path) -> tuple[bool, str]:
    result = subprocess.run(
        [bubas, "parse", "--print-ast", str(bas_file)],
        capture_output=True, text=True
    )
    ok = result.returncode == 0
    raw = (result.stdout or "") + (result.stderr or "")
    lines = [l for l in raw.splitlines() if not HEADER_RE.match(l.rstrip())]
    return ok, "\n".join(lines).strip() + "\n"


def unified_diff(name: str, expected: str, actual: str) -> str:
    if expected == actual:
        return ""
    diff = difflib.unified_diff(
        expected.splitlines(keepends=True),
        actual.splitlines(keepends=True),
        fromfile=f"{name}/expected",
        tofile=f"{name}/actual",
    )
    return "".join(diff)


def main():
    args = sys.argv[1:]
    fragments = [a for a in args if not a.startswith("--")]

    bubas = find_bubas()

    if not PROGS.exists():
        print(f"No programs found at {PROGS}", file=sys.stderr)
        sys.exit(2)

    bas_files = sorted(PROGS.glob("*.bas"))
    if fragments:
        bas_files = [f for f in bas_files if any(frag in f.name for frag in fragments)]

    ok_all = True
    for bas in bas_files:
        golden_path = GOLDEN / (bas.stem + ".txt")

        if not golden_path.exists():
            print(f"[SKIP] {bas.name} — no golden; run update_golden.py --write-missing")
            continue

        parse_ok, actual = run_parse(bubas, bas)
        if not parse_ok:
            print(f"[FAIL] {bas.name} — parse command failed")
            # Print the error output so the developer sees it
            lines = [l for l in actual.splitlines() if l.strip()]
            for l in lines[:10]:
                print(f"       {l}")
            ok_all = False
            continue

        expected = golden_path.read_text(encoding="utf-8")
        diff = unified_diff(bas.stem, expected, actual)
        if diff:
            print(f"[FAIL] {bas.name}")
            print(diff[:2000])
            ok_all = False
        else:
            print(f"[OK]   {bas.name}")

    print("OK" if ok_all else "FAIL")
    sys.exit(0 if ok_all else 1)


if __name__ == "__main__":
    main()
