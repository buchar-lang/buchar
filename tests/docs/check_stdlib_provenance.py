#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit the derivation record every BUCHAR standard-library module carries.

OTHER/LICENCE-3 added this. It exists because the campaign's provenance audit
found the opposite case in the compiler's own tree: a runtime fragment whose
header named two LGPL-2.1+ source packages, written years before anyone asked
where its code had come from, and by then nobody could say. Closing that cost a
rewrite of two routines and a full revalidation of the direct-solver stack. A
sentence written while the file is being written costs nothing and is the only
artefact that ages well, because it is contemporaneous rather than reconstructed.

The standard library is where the question will be asked next. Its modules are
the part of this repository most likely to restate work that exists elsewhere -
a unit system, a Krylov method, a discretization - and the part whose inputs are
private to the author and therefore unavailable to a reader who wants to check.

WHAT IS CHECKED, AND WHAT IS NOT

This is a presence-and-shape check. It cannot know whether a statement is true;
it can only refuse to let a module ship without one, which is the whole of what
a gate does. Three rules, and an allowlist rather than a heuristic, so a module
that says something the vocabulary has no word for FAILS and gets the word added
by someone who had to think about it:

1. Every `.bu` file under `languages/buchar/stdlib/` carries a `# Derivation:`
   line, and it sits in the leading comment block, before the `module`
   declaration. Before, because the lexer discards comments and this is not
   metadata the compiler reads - it is the first thing a person opening the file
   sees, and a record buried beside the function it describes is one a reader
   auditing the tree will miss.

2. The text after the colon opens with one of three relations:

   - `original.`          nothing else was a source;
   - `derived from ...`   this module is a derivative work, and the source and
                          its licence terms are named on the spot;
   - `independent of ...` a prior work states the goal and contributed no code,
                          and that prior work is named.

3. The two relations that name a source actually say something after the
   keyword - at least a few words, on the same line - so that `derived from` on
   its own is not a way to satisfy rule 2 and answer nothing.

THE RUNTIME FRAGMENTS (DG-IP-L)

The same three rules, with the same allowlist, bind every runtime fragment -
the code every compiled program embeds - since OTHER/IP-1. A fragment is every
SOURCE a `bucle_add_runtime_fragment(...)` call in CMakeLists.txt names, read
from that file so a new fragment cannot escape the check. The shared fragment
headers are covered too: every `.h` in src/compiler/backend/runtime/fragments/
and in a language's runtime/ directory. The record is a `Derivation:` line in
the file's leading comment block, after the `*` or `//` of a C or C++ comment.

Run it directly, or with --list to print what every module currently claims:

    python tests/docs/check_stdlib_provenance.py
    python tests/docs/check_stdlib_provenance.py --list

Exit status is 0 when every module passes and 1 otherwise. The Python standard
library is the only dependency, as everywhere else in tests/.
"""

import argparse
import glob
import io
import os
import re
import sys

STDLIB = os.path.join("languages", "buchar", "stdlib")
MARKER = "# Derivation:"
FRAGMENT_MARKER = "Derivation:"
FRAGMENT_HEADER_GLOBS = (
    "src/compiler/backend/runtime/fragments/*.h",
    "languages/*/runtime/*.h",
)

# The allowlist. A relation is (keyword, needs_a_named_source).
RELATIONS = (
    ("original.", False),
    ("derived from ", True),
    ("independent of ", True),
)

MIN_SOURCE_WORDS = 3


def repository_root():
    """The tree this file belongs to, found from this file rather than from cwd."""
    return os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def stdlib_modules(root):
    found = []
    base = os.path.join(root, STDLIB)
    for directory, _subdirs, names in os.walk(base):
        for name in sorted(names):
            if name.endswith(".bu"):
                found.append(os.path.join(directory, name))
    return sorted(found)


def leading_comment_block(path):
    """The comment lines before the first line that is neither a comment nor blank.

    Returns (lines, saw_declaration). A file that never declares a module is
    still readable here; rule 1 only needs to know where the block ended.
    """
    lines = []
    with io.open(path, encoding="utf-8", newline="") as handle:
        for raw in handle:
            line = raw.rstrip("\r\n")
            stripped = line.strip()
            if stripped.startswith("#"):
                lines.append(stripped)
                continue
            if not stripped:
                continue
            return lines, True
    return lines, False


def claim_of(path):
    """The text after `# Derivation:` in the leading block, or None."""
    block, _declared = leading_comment_block(path)
    for index, line in enumerate(block):
        if not line.startswith(MARKER):
            continue
        text = line[len(MARKER):].strip()
        # A record may wrap; the continuation is the following comment lines up
        # to the next blank comment, and only the first line carries the keyword.
        for follow in block[index + 1:]:
            if follow.strip() == "#":
                break
            text += " " + follow.lstrip("#").strip()
        return text
    return None


def runtime_fragments(root):
    """Every fragment SOURCE CMakeLists.txt declares, and the shared headers."""
    with io.open(os.path.join(root, "CMakeLists.txt"), encoding="utf-8") as handle:
        text = handle.read()
    sources = re.findall(
        r'^bucle_add_runtime_fragment\(\w+\s+SOURCE\s+"\$\{CMAKE_SOURCE_DIR\}/([^"]+)"',
        text, re.M)
    found = [os.path.join(root, *s.split("/")) for s in sources]
    for pattern in FRAGMENT_HEADER_GLOBS:
        found.extend(glob.glob(os.path.join(root, *pattern.split("/"))))
    return sorted(set(os.path.normpath(p) for p in found))


def fragment_claim_of(path):
    """The text after `Derivation:` in a C or C++ file's leading comment."""
    block = []
    with io.open(path, encoding="utf-8", newline="") as handle:
        for raw in handle:
            stripped = raw.rstrip("\r\n").strip()
            if not stripped:
                continue
            if stripped.startswith(("/*", "*", "//")):
                block.append(stripped.lstrip("/*").strip())
                if stripped.endswith("*/"):
                    break
                continue
            break
    for index, line in enumerate(block):
        if not line.startswith(FRAGMENT_MARKER):
            continue
        text = line[len(FRAGMENT_MARKER):].strip()
        for follow in block[index + 1:]:
            if not follow:
                break
            text += " " + follow
        return text
    return None


def check_claim(relative, claim, marker):
    """The allowlist rules over one claim, as a list of failure sentences."""
    if claim is None:
        return [
            "%s: no `%s` line in the leading comment block. Add one naming the "
            "relation this file bears to any prior work: `original.`, "
            "`derived from <source and its licence>`, or "
            "`independent of <prior work>`." % (relative, marker)
        ]
    return check_relation(relative, claim, marker)


def check_module(root, path):
    """Every failure this module has, as a list of sentences."""
    relative = os.path.relpath(path, root).replace(os.sep, "/")
    return check_claim(relative, claim_of(path), MARKER)


def check_fragment(root, path):
    relative = os.path.relpath(path, root).replace(os.sep, "/")
    if not os.path.isfile(path):
        return ["%s: declared as a runtime fragment but not found" % relative]
    return check_claim(relative, fragment_claim_of(path), FRAGMENT_MARKER)


def check_relation(relative, claim, marker):
    """The relation rules (2 and 3) over a claim that exists."""
    for keyword, needs_source in RELATIONS:
        if not claim.startswith(keyword):
            continue
        if not needs_source:
            return []
        source = claim[len(keyword):].strip()
        if len(source.split()) < MIN_SOURCE_WORDS:
            return [
                "%s: `%s%s` names no source. The relation that points outward "
                "has to say what it points at, in the record itself."
                % (relative, marker + " ", keyword.strip())
            ]
        return []

    opening = claim.split(".")[0][:60]
    return [
        "%s: derivation relation `%s` is not in the allowlist. Use `original.`, "
        "`derived from ...`, or `independent of ...` - or add a relation to "
        "RELATIONS in this file, deliberately, with the reasoning recorded."
        % (relative, opening)
    ]


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--list", action="store_true",
                        help="print each file's derivation record and exit 0")
    args = parser.parse_args()

    root = repository_root()
    modules = stdlib_modules(root)
    if not modules:
        print("check_stdlib_provenance: no modules found under %s" % STDLIB)
        return 1
    fragments = runtime_fragments(root)
    if not fragments:
        print("check_stdlib_provenance: CMakeLists.txt declares no runtime fragment")
        return 1

    if args.list:
        for path in modules:
            relative = os.path.relpath(path, root).replace(os.sep, "/")
            print("%s\n    %s\n" % (relative, claim_of(path) or "(none)"))
        for path in fragments:
            relative = os.path.relpath(path, root).replace(os.sep, "/")
            claim = fragment_claim_of(path) if os.path.isfile(path) else None
            print("%s\n    %s\n" % (relative, claim or "(none)"))
        return 0

    failures = []
    for path in modules:
        failures.extend(check_module(root, path))
    for path in fragments:
        failures.extend(check_fragment(root, path))

    if failures:
        print("check_stdlib_provenance: %d failures over %d modules and %d runtime "
              "fragments\n" % (len(failures), len(modules), len(fragments)))
        for failure in failures:
            print("  " + failure)
        return 1

    print("check_stdlib_provenance: %d modules and %d runtime fragments carry a "
          "derivation record" % (len(modules), len(fragments)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
