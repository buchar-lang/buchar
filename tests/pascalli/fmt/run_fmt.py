#!/usr/bin/env python3
"""
run_fmt.py — FMT-2 test harness for the Pascalli formatter.

For each *.pas file in the same directory that has a corresponding *.pas.fmt.golden
file, runs:
  bucle fmt --language pascalli <file>
and compares stdout (excluding the 2-line CLI banner) against the golden.

Exit code: 0 if all pass, 1 if any fail.
"""

import pathlib
import subprocess
import sys
import os
import difflib


SCRIPT_DIR = pathlib.Path(__file__).parent.resolve()
REPO_ROOT   = SCRIPT_DIR.parent.parent.parent

def find_bucle() -> pathlib.Path:
    candidates = [
        REPO_ROOT / "out" / "build" / "llvm-mingw-release-dev-win"    / "bin" / "Release" / "bucle.exe",
        REPO_ROOT / "out" / "build" / "llvm-mingw-release-stable-win" / "bin" / "Release" / "bucle.exe",
    ]
    for c in candidates:
        if c.exists():
            return c
    raise FileNotFoundError(
        "bucle.exe not found — build with 'cmake --build --preset build-llvm-mingw-release-dev' first."
    )


def strip_banner(text: str) -> str:
    """Remove the 2-line CLI banner that bucle.exe prints to stdout."""
    lines = text.splitlines(keepends=True)
    if len(lines) >= 2 and lines[0].startswith("Bucle -") and lines[1].startswith("Created as part"):
        return "".join(lines[2:])
    return text


def run_case(pas_file: pathlib.Path, bucle: pathlib.Path) -> bool:
    golden_file = pas_file.with_suffix(pas_file.suffix + ".fmt.golden")
    if not golden_file.exists():
        print(f"[SKIP] {pas_file.name}: no golden file")
        return True

    result = subprocess.run(
        [str(bucle), "fmt", "--language", "pascalli", str(pas_file)],
        capture_output=True, text=True
    )

    if result.returncode not in (0, 1):
        print(f"[FAIL] {pas_file.name}: formatter exited {result.returncode}")
        if result.stderr:
            print("  stderr:", result.stderr.strip())
        return False

    actual   = strip_banner(result.stdout)
    expected = golden_file.read_text(encoding="utf-8")

    if actual == expected:
        print(f"[OK]   {pas_file.name}")
        return True

    diff = list(difflib.unified_diff(
        expected.splitlines(keepends=True),
        actual.splitlines(keepends=True),
        fromfile=f"{pas_file.name}.fmt.golden",
        tofile=f"{pas_file.name}.fmt.actual",
    ))
    print(f"[FAIL] {pas_file.name}")
    print("".join(diff[:40]))
    return False


def main() -> int:
    try:
        bucle = find_bucle()
    except FileNotFoundError as e:
        print(f"ERROR: {e}")
        return 2

    cases = sorted(SCRIPT_DIR.glob("*.pas"))
    if not cases:
        print("No *.pas test files found.")
        return 0

    passed = failed = skipped = 0
    for pas in cases:
        if not pas.with_suffix(pas.suffix + ".fmt.golden").exists():
            skipped += 1
            print(f"[SKIP] {pas.name}: no golden")
            continue
        if run_case(pas, bucle):
            passed += 1
        else:
            failed += 1

    print(f"\n{passed} passed, {failed} failed, {skipped} skipped.")
    return 0 if failed == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
