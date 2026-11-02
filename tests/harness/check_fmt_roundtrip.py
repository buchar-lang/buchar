#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""
check_fmt_roundtrip.py - `bucle fmt` preserves every program it formats
(BUCLE/FMT-8, DG-FMT-8-A).

Every source of a language in the repository - tracked, or new and not
ignored - is parsed, formatted, and reparsed, and the two AST dumps must agree;
the formatted output is then formatted again and must come back byte-identical. Everything after the parser reads only the AST, so an
equal AST is the same program, including for the expected-error cases whose
goldens carry source locations that formatting moves.

Two differences are not differences of program and are normalized away:

* the token kind a node is anchored to - `m^2` and `m^(2)` build the same node
  from different tokens, and no pass reads a node's token kind;
* identifier case in PASCALLI and BUBAS, which are case-insensitive and whose
  formatters normalize it.

A source the parser refuses cannot be formatted and is a visible SKIP.

  python tests/harness/check_fmt_roundtrip.py --build dev
  python tests/harness/check_fmt_roundtrip.py --build dev --language pascalli

Formatted files are written only under local/tmp/fmt_roundtrip/, which is
emptied at the start of a run and removed after a run without a FAIL.

Exit code: 0 when every source round-trips, 1 when any fails, 2 when bucle
cannot be found.
"""

import argparse
import concurrent.futures
import difflib
import os
import pathlib
import re
import shutil
import subprocess
import sys


SCRIPT_DIR = pathlib.Path(__file__).parent.resolve()
REPO_ROOT = SCRIPT_DIR.parent.parent
SCRATCH = REPO_ROOT / "local" / "tmp" / "fmt_roundtrip"

sys.path.insert(0, str(SCRIPT_DIR))
import bucle_locator  # noqa: E402  (needs the path above)


LANGUAGES = {"buchar": ".bu", "pascalli": ".pas", "bubas": ".bas"}
CASE_INSENSITIVE = {"pascalli", "bubas"}

TOKEN_KIND = re.compile(r"\((?:TK|TOK)_[A-Za-z0-9_]+(?:, )?")


def run(command: list[str]) -> subprocess.CompletedProcess:
    return subprocess.run(command, capture_output=True)


def text_of(data: bytes) -> str:
    return data.decode("utf-8", errors="replace")


def ast_of(bucle: str, language: str, source: pathlib.Path) -> tuple[list[str] | None, str]:
    result = run([bucle, "parse", "--language", language, str(source)])
    if result.returncode != 0:
        lines = text_of(result.stderr).strip().splitlines() or ["parse failed"]
        return None, lines[0]
    lines = []
    for line in text_of(result.stdout).splitlines():
        if line.startswith("-- parsing"):
            continue
        line = TOKEN_KIND.sub("(", line)
        if language in CASE_INSENSITIVE and "::IdentifierASTNode(" in line:
            line = line.lower()
        lines.append(line)
    return lines, ""


def check(bucle: str, language: str, index: int,
          source: pathlib.Path) -> tuple[str, pathlib.Path, str]:
    before, reason = ast_of(bucle, language, source)
    if before is None:
        return "SKIP", source, f"original does not parse: {reason}"

    first = run([bucle, "fmt", "--language", language, str(source)])
    if first.returncode != 0:
        return "FAIL", source, "fmt failed: " + text_of(first.stderr).strip()[:300]
    formatted = SCRATCH / language / f"{index:05d}_{source.stem}{LANGUAGES[language]}"
    formatted.write_bytes(first.stdout)

    after, reason = ast_of(bucle, language, formatted)
    if after is None:
        return "FAIL", source, f"formatted output does not parse: {reason}  ({formatted})"
    if after != before:
        diff = [line for line in difflib.unified_diff(before, after, lineterm="", n=0)
                if not line.startswith(("---", "+++", "@@"))]
        return "FAIL", source, ("formatted output parses to a different AST  ("
                                + str(formatted) + ")\n      " + "\n      ".join(diff[:8]))

    second = run([bucle, "fmt", "--language", language, str(formatted)])
    if second.returncode != 0:
        return "FAIL", source, "fmt of the formatted output failed: " + text_of(second.stderr).strip()[:300]
    if second.stdout != first.stdout:
        diff = difflib.unified_diff(text_of(first.stdout).splitlines(),
                                    text_of(second.stdout).splitlines(), lineterm="", n=0)
        lines = [line for line in diff if not line.startswith(("---", "+++", "@@"))]
        return "FAIL", source, ("formatting is not idempotent  (" + str(formatted)
                                + ")\n      " + "\n      ".join(lines[:8]))
    return "OK", source, ""


def repository_sources(extension: str) -> list[pathlib.Path]:
    """Tracked sources plus new ones not yet staged; never an ignored path,
    so nothing under local/ or out/."""
    listed = subprocess.run(["git", "ls-files", "--cached", "--others", "--exclude-standard",
                             "--", f"*{extension}"], cwd=REPO_ROOT,
                            capture_output=True, text=True, check=True)
    return [REPO_ROOT / line for line in listed.stdout.splitlines() if line]


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("--build", required=True, choices=["dev", "stable"])
    parser.add_argument("--language", choices=sorted(LANGUAGES), action="append",
                        help="language to check; repeatable (default: all)")
    parser.add_argument("--jobs", type=int, default=os.cpu_count() or 1)
    args = parser.parse_args()

    bucle = bucle_locator.resolve_or_exit(args.build, REPO_ROOT)
    languages = args.language or sorted(LANGUAGES)

    if SCRATCH.exists():
        shutil.rmtree(SCRATCH)
    for language in languages:
        (SCRATCH / language).mkdir(parents=True)

    failed = 0
    for language in languages:
        sources = repository_sources(LANGUAGES[language])
        counts = {"OK": 0, "FAIL": 0, "SKIP": 0}
        with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
            futures = [pool.submit(check, bucle, language, index, source)
                       for index, source in enumerate(sources)]
            for future in futures:
                verdict, source, note = future.result()
                counts[verdict] += 1
                if verdict != "OK":
                    print(f"[{verdict}] {source.relative_to(REPO_ROOT).as_posix()}: {note}")
        failed += counts["FAIL"]
        print(f"{'OK' if counts['FAIL'] == 0 else 'FAIL'}: {language}: "
              f"{counts['OK']} round-trip, {counts['FAIL']} failed, "
              f"{counts['SKIP']} skipped of {len(sources)} sources")

    if failed == 0:
        shutil.rmtree(SCRATCH)
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
