#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""
run_bulab.py - the case runner for bulab, the BUCLE grammar lab (CLI/BUCLE-LAB-1).

Each directory under cases/ is one case:

  case.json             {"purpose": ..., "args": [...], "exit": N}
  expected.stdout.txt   what bulab writes to standard output
  expected.stderr.txt   what bulab writes to standard error
  ... the grammars and sources the args name, relative to the case directory

bulab runs with the case directory as its working directory, so every path it
prints is the relative one the case wrote. Both streams and the exit code must
match. Line endings are normalised before comparing, because a Windows console
pipe writes CRLF.

  python tests/bulab/run_bulab.py --build dev
  python tests/bulab/run_bulab.py --build dev --case calc_tree_text
  python tests/bulab/run_bulab.py --build dev --write-missing

--write-missing writes only the expected files a case does not have yet; it
never overwrites one. Exit code: 0 when every case passes, 1 when any fails,
2 when bulab cannot be found.
"""

import argparse
import difflib
import json
import pathlib
import subprocess
import sys


SCRIPT_DIR = pathlib.Path(__file__).parent.resolve()
REPO_ROOT = SCRIPT_DIR.parent.parent
CASES_DIR = SCRIPT_DIR / "cases"

sys.path.insert(0, str(REPO_ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)


def find_bulab(build: str) -> pathlib.Path:
    """bulab from the same tree as the bucle the build names."""
    directory = bucle_locator.resolve_dir(build, REPO_ROOT)
    name = "bulab.exe" if sys.platform.startswith("win") else "bulab"
    return directory / name


def normalise(text: str) -> str:
    return text.replace("\r\n", "\n")


def show_diff(expected: str, actual: str, name: str) -> None:
    diff = difflib.unified_diff(
        expected.splitlines(keepends=True), actual.splitlines(keepends=True),
        fromfile=f"{name} (expected)", tofile=f"{name} (actual)")
    print("".join(list(diff)[:60]), end="")


def run_case(case: pathlib.Path, bulab: pathlib.Path, write_missing: bool) -> bool:
    spec = json.loads((case / "case.json").read_text(encoding="utf-8"))
    result = subprocess.run([str(bulab), *spec["args"]], cwd=case,
                            capture_output=True)
    actual = {
        "stdout": normalise(result.stdout.decode("utf-8", errors="replace")),
        "stderr": normalise(result.stderr.decode("utf-8", errors="replace")),
    }

    ok = True
    if result.returncode != spec["exit"]:
        print(f"[FAIL] {case.name}: exit {result.returncode}, expected {spec['exit']}")
        ok = False

    for stream, text in actual.items():
        golden = case / f"expected.{stream}.txt"
        if not golden.exists():
            if write_missing:
                golden.write_text(text, encoding="utf-8", newline="\n")
                print(f"[NEW]  {case.name}: wrote {golden.name}")
                continue
            print(f"[FAIL] {case.name}: {golden.name} is missing")
            ok = False
            continue
        expected = normalise(golden.read_text(encoding="utf-8"))
        if expected != text:
            print(f"[FAIL] {case.name}: {stream} differs")
            show_diff(expected, text, stream)
            ok = False

    if ok:
        print(f"[OK]   {case.name}")
    return ok


def main() -> int:
    parser = argparse.ArgumentParser(description="Run the bulab cases.")
    parser.add_argument("--build", required=True, choices=bucle_locator.PRESETS,
                        help="the tree whose bulab is tested")
    parser.add_argument("--case", action="append", default=[],
                        help="run only this case (repeatable)")
    parser.add_argument("--write-missing", action="store_true",
                        help="write expected files a case does not have yet")
    args = parser.parse_args()

    bulab = find_bulab(args.build)
    if not bulab.is_file():
        print(f"error: no bulab in the {args.build} tree: {bulab}", file=sys.stderr)
        return 2

    cases = sorted(p for p in CASES_DIR.iterdir() if (p / "case.json").is_file())
    if args.case:
        unknown = set(args.case) - {c.name for c in cases}
        if unknown:
            print(f"error: no such case: {', '.join(sorted(unknown))}", file=sys.stderr)
            return 2
        cases = [c for c in cases if c.name in args.case]

    failed = [c.name for c in cases if not run_case(c, bulab, args.write_missing)]
    if failed:
        print(f"FAIL: {len(failed)} of {len(cases)} bulab cases: {', '.join(failed)}")
        return 1
    print(f"OK: {len(cases)} bulab cases")
    return 0


if __name__ == "__main__":
    sys.exit(main())
