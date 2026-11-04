#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""
run_parser_fixture.py - parity of the generated and the dynamic parser on the
shapes no shipped language may use (BUCLE/PARSER-2).

The build generates a parser from fixture/parserfix with `bucle gen` and links
it, with the dynamic CodeParser, into bucle_parser_fixture. The driver parses a
source with both and fails when they disagree on the verdict, the diagnostics,
the snippet sites in the order they ran, or the tree. Each directory under
cases/ is one case:

  case.json      {"purpose": ...}
  source.txt     the source, after its licence header (comments, which the
                 fixture's lexer skips); its first word names the fixture
                 rule it exercises
  expected.txt   the record both parsers must produce

The driver runs with the case directory as its working directory, so every
path it prints is the relative one. Line endings are normalised.

  python tests/parser/run_parser_fixture.py --build dev
  python tests/parser/run_parser_fixture.py --build dev --case plus1_none
  python tests/parser/run_parser_fixture.py --build dev --write-missing

--write-missing writes only the expected files a case does not have yet, and
never one for a case whose parsers disagree. Exit code: 0 when every case
passes, 1 when any fails, 2 when the driver cannot be found.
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
MANIFEST = SCRIPT_DIR / "fixture" / "parserfix" / "manifest.json"
GRAMMAR = SCRIPT_DIR / "fixture" / "parserfix" / "parserfix.bg"

sys.path.insert(0, str(REPO_ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)


def find_driver(build: str) -> pathlib.Path:
    """The driver from the same tree as the bucle the build names."""
    directory = bucle_locator.resolve_dir(build, REPO_ROOT)
    name = "bucle_parser_fixture.exe" if sys.platform.startswith("win") else "bucle_parser_fixture"
    return directory / name


def normalise(text: str) -> str:
    return text.replace("\r\n", "\n")


def run_case(case: pathlib.Path, driver: pathlib.Path, write_missing: bool) -> bool:
    result = subprocess.run([str(driver), str(MANIFEST), str(GRAMMAR), "source.txt"],
                            cwd=case, capture_output=True)
    actual = normalise(result.stdout.decode("utf-8", errors="replace"))

    if result.returncode != 0:
        detail = normalise(result.stderr.decode("utf-8", errors="replace"))
        print(f"[FAIL] {case.name}: exit {result.returncode}")
        print(actual + detail, end="")
        return False

    golden = case / "expected.txt"
    if not golden.exists():
        if write_missing:
            golden.write_text(actual, encoding="utf-8", newline="\n")
            print(f"[NEW]  {case.name}: wrote {golden.name}")
            return True
        print(f"[FAIL] {case.name}: {golden.name} is missing")
        return False

    expected = normalise(golden.read_text(encoding="utf-8"))
    if expected != actual:
        print(f"[FAIL] {case.name}: the record differs from {golden.name}")
        diff = difflib.unified_diff(expected.splitlines(keepends=True),
                                    actual.splitlines(keepends=True),
                                    fromfile="expected", tofile="actual")
        print("".join(list(diff)[:60]), end="")
        return False

    print(f"[OK]   {case.name}")
    return True


def main() -> int:
    parser = argparse.ArgumentParser(description="Run the parser fixture cases.")
    parser.add_argument("--build", required=True, choices=bucle_locator.PRESETS,
                        help="the tree whose parsers are tested")
    parser.add_argument("--case", action="append", default=[],
                        help="run only this case (repeatable)")
    parser.add_argument("--write-missing", action="store_true",
                        help="write expected files a case does not have yet")
    args = parser.parse_args()

    driver = find_driver(args.build)
    if not driver.is_file():
        print(f"error: no bucle_parser_fixture in the {args.build} tree: {driver}",
              file=sys.stderr)
        return 2

    cases = sorted(p for p in CASES_DIR.iterdir() if (p / "case.json").is_file())
    if args.case:
        unknown = set(args.case) - {c.name for c in cases}
        if unknown:
            print(f"error: no such case: {', '.join(sorted(unknown))}", file=sys.stderr)
            return 2
        cases = [c for c in cases if c.name in args.case]

    failed = [c.name for c in cases if not run_case(c, driver, args.write_missing)]
    if failed:
        print(f"FAIL: {len(failed)} of {len(cases)} parser fixture cases: {', '.join(failed)}")
        return 1
    print(f"OK: {len(cases)} parser fixture cases")
    return 0


if __name__ == "__main__":
    sys.exit(main())
