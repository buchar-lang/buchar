#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit the SPDX licence header every publishable file carries.

OTHER/LICENCE-7 added this. `OTHER/LICENCE-4` stamped roughly 1,500 files in one
mechanical pass and `DG-LICENCE-D` fixed which licence governs which directory.
Neither leaves anything behind that notices the next file. A licence map is only
true on the day it is written: a new source file, a new editor integration, a new
graphics artefact, or a generator that learns to emit a new kind of product all
drift away from it silently, and the drift is invisible until somebody outside
the project reads the tree and finds a file that states no terms at all.

This is the L7 half of that problem. `tests/runtime/check_license_notices.py`
verifies what a *built* tree ships; this verifies what the *source* tree says.

WHAT IS CHECKED

Three rules over every file Git tracks:

1. A file that must carry a header carries both tags, in the comment syntax of
   its own format, within the first HEAD_LINES lines:

       SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
       SPDX-License-Identifier: <the identifier its directory takes>

   The copyright text takes one of two forms. `COPYRIGHT` explains both
   halves of why: the holder is spelled without diacritics inside a file
   because a non-ASCII byte in a source tree has repeatedly broken tooling that
   opens a file in the platform's default encoding, and the year is never
   bumped (DG-IP-K). A file of the first two years says `2025-2026`; a file
   created from 2027 on says the single year it was created in, such as
   `2027 Pavel Mokry`. A year after the current one, a range other than
   `2025-2026`, or a single year before 2027 fails, because each is a header
   nobody wrote by this rule.

2. The identifier is the one its directory takes, from LICENCE_MAP:
   `editors/` is MIT, `graphics/` is LicenseRef-BUCHAR-marks, what an example
   writes under its `results/` is CC-BY-4.0, and everything else is
   Apache-2.0 WITH LLVM-exception. A correct tag in the wrong directory is the
   failure this rule exists for, and it is the one a human eye slides over.

3. Everything not named by EXEMPTIONS must carry a header. That is the direction
   that matters, and it is why this file holds an allowlist rather than a
   heuristic: a file kind nobody has thought about FAILS, and is then classified
   by someone who had to decide what it is, rather than passing because a rule
   written for something else happened to cover it. A new binary format, a new
   golden extension, a new generated product - each one stops this check until
   it is named here with a reason.

WHAT IS NOT CHECKED

Whether the statement is true. A tag is an assertion about authorship and
licence; no script can confirm one. This refuses to let a file ship without
making the assertion, which is the whole of what a gate does.

Run it directly, or with --list to see how every tracked file was classified:

    python tests/docs/check_license_headers.py
    python tests/docs/check_license_headers.py --list
    python tests/docs/check_license_headers.py --list --category golden

Exit status is 0 when every file passes and 1 otherwise. The Python standard
library is the only dependency, as everywhere else in tests/.
"""

import argparse
import datetime
import io
import os
import subprocess
import sys

COPYRIGHT_TAG = "SPDX-FileCopyrightText:"
LICENCE_TAG = "SPDX-License-Identifier:"

# The copyright texts the tree uses. COPYRIGHT states the conventions they
# encode; this is the single place a script may assume them. A file of the
# first two years carries COPYRIGHT_TEXT, and a file created from FIRST_SINGLE_YEAR
# on carries the single year it was created in (DG-IP-K: never bumped).
COPYRIGHT_TEXT = "2025-2026 Pavel Mokry"
COPYRIGHT_HOLDER = "Pavel Mokry"
FIRST_SINGLE_YEAR = 2027


def copyright_text_ok(value):
    """True for `2025-2026 Pavel Mokry`, or `<year> Pavel Mokry` with the year
    from FIRST_SINGLE_YEAR up to the current one."""
    if value == COPYRIGHT_TEXT:
        return True
    year, _, holder = value.partition(" ")
    if holder != COPYRIGHT_HOLDER or len(year) != 4 or not year.isdigit():
        return False
    return FIRST_SINGLE_YEAR <= int(year) <= datetime.date.today().year

# How far into a file a header may sit. A shebang, an encoding line, and the
# project banner all come first in at least one file kind, and the generated
# banner is the longest of them.
HEAD_LINES = 40

# DG-LICENCE-D and DG-LICENCE-E, as a prefix map. Longest prefix wins, so a
# directory carved out of a larger one is stated once and reads in order.
LICENCE_MAP = (
    ("editors/", "MIT"),
    ("graphics/", "LicenseRef-BUCHAR-marks"),
    ("", "Apache-2.0 WITH LLVM-exception"),
)

# DG-LICENCE-I. What an example program writes under its own `results/` - the
# figures, films, documents and data the project web presents - is CC-BY-4.0,
# while the program beside it stays under the source licence. That directory
# sits one level below each example rather than at a fixed prefix, so it is a
# path segment, tested before LICENCE_MAP.
RESULTS_PREFIX = "examples/"
RESULTS_SEGMENT = "/results/"
RESULTS_LICENCE = "CC-BY-4.0"

# Results the example writes as data and reads back, or demonstrates as bytes.
# A comment line would change the data the example is about.
RESULTS_DATA_EXTENSIONS = (".csv", ".bud")

# Files under tests/ whose bytes are the contract. A header prepended to one of
# these changes what the harness compares, so the corpus is covered by
# tests/LICENSE instead.
GOLDEN_PREFIX = "expected."
GOLDEN_NAMES = ("stdin.txt",)
GOLDEN_EXTENSIONS = (
    ".bud", ".bir", ".ll", ".error", ".skip", ".golden", ".csv", ".compile_only",
)
# Zero-byte or one-line markers that select a case's expectations. Named one by
# one: a marker nobody has seen before should stop this check, not pass it.
GOLDEN_MARKERS = (
    "expect_error", "expect_heap_balance", "expect_runtime_error",
    "expect_alloc_fault", "compile_only", "exe_only", "compile_cwd",
    "run_serial",
)

# Extensions with no comment syntax at all, or none a reader would ever see.
BINARY_EXTENSIONS = (".png", ".ico", ".svg", ".buex")

# Verbatim licence and notice texts. A tag on one of these would either claim
# this project's copyright over another author's words, or restate in a comment
# what the file says in full below it.
LICENCE_TEXT_NAMES = ("LICENSE", "COPYRIGHT", "NOTICE", "NOTICE-COMPILED-PROGRAM.txt")
LICENCE_TEXT_SUFFIXES = (".mit",)
LICENCE_TEXT_DIRS = ("LICENSES/", "providers/superlu/licenses/")


def repository_root():
    """The tree this file belongs to, found from this file rather than from cwd."""
    return os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def tracked_files(root):
    """Every path Git tracks, plus every new file it would track if staged.

    Read-only, and the reason this walks the index rather than the filesystem:
    out/ and local/ are untracked *and ignored*, and a build leftover is not a
    file anyone licenses. `--others --exclude-standard` adds the files that are
    new but not ignored, so a source file written five minutes ago fails this
    check before it is staged rather than after - which is the only moment the
    author still has the file in mind.
    """
    result = subprocess.run(
        ["git", "-C", root, "ls-files", "-z", "--cached", "--others",
         "--exclude-standard"],
        stdout=subprocess.PIPE, stderr=subprocess.PIPE,
    )
    if result.returncode != 0:
        sys.stderr.write("check_license_headers: git ls-files failed: %s\n"
                         % result.stderr.decode("utf-8", "replace").strip())
        return None
    listing = result.stdout.decode("utf-8", "surrogateescape")
    return sorted(set(path for path in listing.split("\0") if path))


def is_example_result(path):
    """True for a file an example program wrote under its `results/`."""
    return path.startswith(RESULTS_PREFIX) and RESULTS_SEGMENT in path


def expected_identifier(path):
    """The licence this path's directory takes, per DG-LICENCE-D, -E and -I."""
    if is_example_result(path):
        return RESULTS_LICENCE
    for prefix, identifier in LICENCE_MAP:
        if path.startswith(prefix):
            return identifier
    raise AssertionError("LICENCE_MAP has no catch-all entry")


def exemption(path):
    """(category, reason) when this path carries no header by design, else None.

    The allowlist. Every branch states what the file is, not merely that it is
    excused, because the reason is what a later reader has to agree or disagree
    with.
    """
    name = os.path.basename(path)
    _stem, extension = os.path.splitext(name)

    if path.startswith("third_party/"):
        return ("third-party", "vendored verbatim; its own licence sits beside it")

    if path.startswith(".claude/"):
        return ("agent-config",
                "agent safety configuration, which this repository's policy "
                "forbids editing for any reason but an explicit request")

    if (name in LICENCE_TEXT_NAMES
            or name.endswith(LICENCE_TEXT_SUFFIXES)
            or any(path.startswith(d) for d in LICENCE_TEXT_DIRS)):
        return ("licence-text",
                "the file is a licence or notice text; a tag would restate it "
                "or claim this project's copyright over another author's words")

    if extension in (".json", ".in"):
        return ("json", "JSON has no comment syntax; COPYRIGHT covers it")

    if path.startswith("src/gen/templates/") and extension == ".tpl":
        return ("template",
                "literal output text; the tag a template carries belongs to the "
                "file it generates, not to the template")

    if path.startswith("tests/"):
        if (name.startswith(GOLDEN_PREFIX) or name in GOLDEN_NAMES
                or extension in GOLDEN_EXTENSIONS or name in GOLDEN_MARKERS
                or "/golden/" in path or "_golden/" in path):
            return ("golden",
                    "byte-exact expected output; a header would change what the "
                    "harness compares, so tests/LICENSE covers the corpus")
        if "/fixtures/" in path:
            return ("fixture",
                    "byte-exact input a case reads at run time; the case asserts "
                    "how these bytes parse, so a header would change the subject")
        # DG-BGLAB-1-B: a bglab page shows these files whole beside the output
        # their case holds, which counts lines and columns from the first byte.
        if path.startswith("tests/bglab/cases/doc_") and extension in (".bg", ".txt"):
            return ("fixture",
                    "a grammar or program a bglab page shows whole beside its "
                    "output; a header would move every line and column that "
                    "output states, so tests/LICENSE covers it")

    if path.startswith("editors/") and ("/fixtures/" in path or "/examples/" in path):
        return ("fixture",
                "byte-exact input to the editor tokenizer check; a header would "
                "change the token stream it asserts")

    if path.startswith("examples/") and extension == ".txt":
        return ("example-data",
                "read as data by the example that ships with it, or its expected "
                "console output")

    if is_example_result(path) and extension in RESULTS_DATA_EXTENSIONS:
        return ("example-data",
                "data an example writes and reads back; COPYRIGHT states its "
                "licence, because a comment line would change the data")

    # An SVG is XML text, not a binary. One that `io.plot` writes for an
    # example carries its tags, so only a figure drawn by hand stays exempt.
    if extension in BINARY_EXTENSIONS and not (
            extension == ".svg" and is_example_result(path)):
        return ("binary",
                "no comment syntax a reader would see; the statement in its "
                "directory covers it")

    # Matched by basename: a name that is all suffix, like `.vscodeignore`, has
    # no extension as far as os.path.splitext is concerned.
    if name in (".gitignore", ".gitattributes", ".vscodeignore"):
        return ("repo-config",
                "line-oriented tool configuration, consumed by tools that do not "
                "all accept comments")

    return None


def head_of(path):
    """The first HEAD_LINES lines, or None when the file is not UTF-8 text."""
    try:
        with io.open(path, encoding="utf-8", newline="") as handle:
            lines = []
            for index, raw in enumerate(handle):
                if index >= HEAD_LINES:
                    break
                lines.append(raw.rstrip("\r\n"))
            return lines
    except (UnicodeDecodeError, OSError):
        return None


def tag_value(lines, tag):
    """The text after `tag`, with any trailing comment closer removed."""
    for line in lines:
        position = line.find(tag)
        if position < 0:
            continue
        value = line[position + len(tag):].strip()
        for closer in ("-->", "*/", "#}", "--%>"):
            if value.endswith(closer):
                value = value[:-len(closer)].strip()
        return value
    return None


def check_file(root, path):
    """Every failure this file has, as a list of sentences."""
    absolute = os.path.join(root, path)
    lines = head_of(absolute)
    if lines is None:
        return ["%s: not UTF-8 text and not named by EXEMPTIONS. Classify it in "
                "exemption() with a reason, or give it a header." % path]

    failures = []
    wanted = expected_identifier(path)

    copyright_value = tag_value(lines, COPYRIGHT_TAG)
    if copyright_value is None:
        failures.append(
            "%s: no `%s` line in the first %d lines. Add the two tags in this "
            "file's own comment syntax, or classify it in exemption()."
            % (path, COPYRIGHT_TAG, HEAD_LINES))
    elif not copyright_text_ok(copyright_value):
        failures.append(
            "%s: copyright text is `%s`. The tree uses `%s`, or `<year> %s` "
            "for a file created from %d on, with that year never bumped; "
            "COPYRIGHT states why."
            % (path, copyright_value, COPYRIGHT_TEXT, COPYRIGHT_HOLDER,
               FIRST_SINGLE_YEAR))

    licence_value = tag_value(lines, LICENCE_TAG)
    if licence_value is None:
        failures.append(
            "%s: no `%s` line in the first %d lines. This directory takes `%s`."
            % (path, LICENCE_TAG, HEAD_LINES, wanted))
    elif licence_value != wanted:
        failures.append(
            "%s: states `%s` where its directory takes `%s`. LICENCE_MAP carries "
            "DG-LICENCE-D and DG-LICENCE-E; change one or the other deliberately."
            % (path, licence_value, wanted))

    return failures


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--list", action="store_true",
                        help="print how every tracked file was classified and exit 0")
    parser.add_argument("--category", default=None,
                        help="with --list, restrict the listing to one category")
    args = parser.parse_args()

    root = repository_root()
    paths = tracked_files(root)
    if paths is None:
        return 1
    if not paths:
        print("check_license_headers: git tracks no files here")
        return 1

    exempt = {}
    required = []
    for path in paths:
        found = exemption(path)
        if found is None:
            required.append(path)
        else:
            exempt[path] = found

    if args.list:
        for path in paths:
            if path in exempt:
                category, _reason = exempt[path]
            else:
                category = "header"
            if args.category and category != args.category:
                continue
            print("%-14s %s" % (category, path))
        return 0

    failures = []
    for path in required:
        failures.extend(check_file(root, path))

    counts = {}
    for _path, (category, _reason) in exempt.items():
        counts[category] = counts.get(category, 0) + 1

    if failures:
        print("check_license_headers: %d problem(s) over %d files that must "
              "carry a header\n" % (len(failures), len(required)))
        for failure in failures:
            print("  " + failure)
        return 1

    summary = ", ".join("%s %d" % (name, counts[name]) for name in sorted(counts))
    print("check_license_headers: %d files carry the header their directory "
          "takes" % len(required))
    print("check_license_headers: %d exempt by category - %s"
          % (len(exempt), summary))
    return 0


if __name__ == "__main__":
    sys.exit(main())
