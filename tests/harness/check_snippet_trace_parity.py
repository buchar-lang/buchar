#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""
check_snippet_trace_parity.py - both parsers run the same grammar snippets, in
the same order, over every source of every compile and frontend case
(CLI/BUCLE-LAB-4, DG-BUCLE-LAB-4-D).

`bucle parse --trace-snippets <file>` writes one `<rule> <file>:<line>:<col>`
line per snippet, before it runs: the dynamic CodeParser names the site from
the grammar it read, a generated parser from the constants the generator wrote.
The frontend harness compares the two traces for its own cases on every parity
run; this checker sweeps the far larger compile corpus as well, which is where
a generated parser that skipped, repeated or misnamed a snippet would show.

  python tests/harness/check_snippet_trace_parity.py --build dev
  python tests/harness/check_snippet_trace_parity.py --build dev --language bubas

Exit code: 0 when every trace matches, 1 when any differs, 2 when bucle
cannot be found.
"""

import argparse
import concurrent.futures
import os
import pathlib
import subprocess
import sys


SCRIPT_DIR = pathlib.Path(__file__).parent.resolve()
REPO_ROOT = SCRIPT_DIR.parent.parent
SCRATCH = REPO_ROOT / "local" / "tmp" / "snippet_trace_parity"

sys.path.insert(0, str(SCRIPT_DIR))
import bucle_locator  # noqa: E402  (needs the path above)


LANGUAGES = {"buchar": ".bu", "pascalli": ".pas", "bubas": ".bas"}
MODES = ("hardcoded", "dynamic")


def trace_of(bucle: str, language: str, mode: str, source: pathlib.Path,
             trace: pathlib.Path) -> tuple[int, str]:
    command = [bucle, "parse", "--mode", mode, "--language", language,
               "--print-ast", "false", "--trace-snippets", str(trace)]
    if mode == "dynamic":
        command += ["--syntax",
                    str(REPO_ROOT / "languages" / language / "grammar" / f"{language}.bgsyn")]
    result = subprocess.run([*command, str(source)], capture_output=True)
    text = trace.read_text(encoding="utf-8") if trace.exists() else "<no trace>"
    trace.unlink(missing_ok=True)
    return result.returncode, text


def compare(bucle: str, language: str, index: int,
            source: pathlib.Path) -> tuple[pathlib.Path, bool, int]:
    runs = {mode: trace_of(bucle, language, mode, source,
                           SCRATCH / f"{language}_{index}_{mode}.txt")
            for mode in MODES}
    same = runs["hardcoded"] == runs["dynamic"]
    snippets = runs["hardcoded"][1].count("\n") - 1
    return source, same, snippets


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("--build", required=True, choices=["dev", "stable"])
    parser.add_argument("--language", choices=sorted(LANGUAGES), action="append",
                        help="limit the sweep to these languages (default: all)")
    parser.add_argument("--jobs", type=int, default=os.cpu_count() or 1)
    args = parser.parse_args()

    bucle = bucle_locator.resolve_or_exit(args.build, REPO_ROOT)
    SCRATCH.mkdir(parents=True, exist_ok=True)
    failed = False
    for language in args.language or sorted(LANGUAGES):
        cases = REPO_ROOT / "tests" / language / "cases"
        sources = sorted(p for p in cases.rglob("main.*")
                         if p.suffix == LANGUAGES[language])
        differing: list[pathlib.Path] = []
        snippets = 0
        with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
            work = [pool.submit(compare, bucle, language, i, s)
                    for i, s in enumerate(sources)]
            for future in work:
                source, same, count = future.result()
                if same:
                    snippets += count
                else:
                    differing.append(source)
        if differing:
            failed = True
            print(f"[FAIL] {language}: {len(differing)} of {len(sources)} sources "
                  f"run different snippets in the two modes")
            for source in differing[:20]:
                print(f"         {source.relative_to(REPO_ROOT).as_posix()}")
        else:
            print(f"[OK]   {language}: {len(sources)} sources, {snippets} snippet "
                  f"runs, the same in both modes")
    print("FAIL: snippet traces differ" if failed else "OK: snippet traces match")
    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main())
