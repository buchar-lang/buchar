#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""
check_starters.py - the bulab starter grammars and what bulab draws from them
(CLI/BUCLE-LAB-2, DG-BUCLE-LAB-2-B).

Each directory under examples/bulab/ is one starter: one or more grammars
(`<g>.bgsyn`), one source (`input.txt`), and `results/`, which holds what the
current bulab makes of them. For every grammar `<g>`, run in the starter's
directory:

  results/<g>.check.txt   bulab check <g>.bgsyn
  results/<g>.parse.txt   bulab parse <g>.bgsyn input.txt
  results/<g>.flat.txt    the same with --flatten, only where that changes it
  results/<g>.svg         --tree svg --flatten, when the grammar builds a tree
  results/<g>.html        --tree html --flatten, likewise           and the
                                                                    source parses

A `.txt` result is standard output followed by standard error, so a refused
grammar or source shows its diagnostic. The pictures carry the CC-BY-4.0 tags
every file under an example's results/ states (DG-LICENCE-I), through bulab's
own --copyright and --licence.

  python tests/bulab/check_starters.py --build dev            # compare
  python tests/bulab/check_starters.py --build dev --write    # regenerate

Without --write a result that differs, is missing, or is no longer produced
fails the check, so a figure never shows a tree the tool no longer builds.
Exit code: 0 when every starter is current, 1 otherwise, 2 when bulab cannot
be found.
"""

import argparse
import difflib
import pathlib
import subprocess
import sys


SCRIPT_DIR = pathlib.Path(__file__).parent.resolve()
REPO_ROOT = SCRIPT_DIR.parent.parent
STARTERS_DIR = REPO_ROOT / "examples" / "bulab"
SOURCE = "input.txt"

COPYRIGHT = "2025-2026 Pavel Mokry"
LICENCE = "CC-BY-4.0"

sys.path.insert(0, str(SCRIPT_DIR))
from run_bulab import find_bulab, normalise  # noqa: E402  (needs the path above)
import bucle_locator  # noqa: E402  (run_bulab put tests/harness on the path)


def run(bulab: pathlib.Path, cwd: pathlib.Path, *args: str) -> tuple[int, str]:
    result = subprocess.run([str(bulab), *args], cwd=cwd, capture_output=True)
    text = result.stdout.decode("utf-8", errors="replace") + \
        result.stderr.decode("utf-8", errors="replace")
    return result.returncode, normalise(text)


def expected_results(bulab: pathlib.Path, starter: pathlib.Path) -> dict[str, str]:
    """Every result file this starter should hold, by name, with its text."""
    results: dict[str, str] = {}
    for grammar in sorted(starter.glob("*.bgsyn")):
        g = grammar.stem
        _, results[f"{g}.check.txt"] = run(bulab, starter, "check", grammar.name)
        code, parsed = run(bulab, starter, "parse", grammar.name, SOURCE)
        results[f"{g}.parse.txt"] = parsed
        _, flat = run(bulab, starter, "parse", grammar.name, SOURCE, "--flatten")
        if flat != parsed:
            results[f"{g}.flat.txt"] = flat
        if code != 0:
            continue
        for view in ("svg", "html"):
            code, picture = run(bulab, starter, "parse", grammar.name, SOURCE,
                                "--tree", view, "--flatten",
                                "--copyright", COPYRIGHT, "--licence", LICENCE)
            # Exit 2 is a grammar that builds no tree: no picture to keep.
            if code == 0:
                results[f"{g}.{view}"] = picture
    return results


def check_starter(bulab: pathlib.Path, starter: pathlib.Path, write: bool) -> bool:
    results_dir = starter / "results"
    expected = expected_results(bulab, starter)
    present = {p.name for p in results_dir.iterdir()} if results_dir.is_dir() else set()

    if write:
        results_dir.mkdir(exist_ok=True)
        for name in sorted(present - set(expected)):
            (results_dir / name).unlink()
            print(f"[DEL]  {starter.name}/results/{name}")
        for name, text in expected.items():
            path = results_dir / name
            if path.exists() and normalise(path.read_text(encoding="utf-8")) == text:
                continue
            path.write_text(text, encoding="utf-8", newline="\n")
            print(f"[NEW]  {starter.name}/results/{name}")
        return True

    ok = True
    for name in sorted(present - set(expected)):
        print(f"[FAIL] {starter.name}: results/{name} is no longer produced")
        ok = False
    for name, text in expected.items():
        path = results_dir / name
        if not path.exists():
            print(f"[FAIL] {starter.name}: results/{name} is missing")
            ok = False
            continue
        current = normalise(path.read_text(encoding="utf-8"))
        if current != text:
            print(f"[FAIL] {starter.name}: results/{name} differs from what bulab draws now")
            diff = difflib.unified_diff(current.splitlines(keepends=True),
                                        text.splitlines(keepends=True),
                                        fromfile=f"{name} (kept)", tofile=f"{name} (bulab)")
            print("".join(list(diff)[:40]), end="")
            ok = False
    if ok:
        print(f"[OK]   {starter.name}: {len(expected)} results")
    return ok


def main() -> int:
    parser = argparse.ArgumentParser(description="Check the bulab starter grammars' results.")
    parser.add_argument("--build", required=True, choices=bucle_locator.PRESETS,
                        help="the tree whose bulab draws the results")
    parser.add_argument("--write", action="store_true",
                        help="regenerate every starter's results/ instead of comparing")
    args = parser.parse_args()

    bulab = find_bulab(args.build)
    if not bulab.is_file():
        print(f"error: no bulab in the {args.build} tree: {bulab}", file=sys.stderr)
        return 2

    starters = sorted(p for p in STARTERS_DIR.iterdir() if any(p.glob("*.bgsyn")))
    failed = [s.name for s in starters if not check_starter(bulab, s, args.write)]
    if failed:
        print(f"FAIL: {len(failed)} of {len(starters)} bulab starters: {', '.join(failed)}")
        return 1
    print(f"OK: {len(starters)} bulab starters")
    return 0


if __name__ == "__main__":
    sys.exit(main())
