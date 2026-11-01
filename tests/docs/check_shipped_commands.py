# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""No shipped page tells a reader to run a binary the image does not carry.

BUCLE/HELP-1 H6. DG-INSTALL-1-A ships `buchar.exe` alone: `bucle`, `pascalli`
and `bubas` are in this repository and in no installation. A shipped page whose
examples read `bucle compile ...` is telling a physicist to run something they
do not have, and every other check in this directory passes it.

**This is the gap the other checks leave, and it is structural rather than an
oversight.** `check_doc_closure.py` resolves links and says nothing about
prose. `check_rendered_image.py` resolves references in the rendered tree and
says nothing about their content. Both deliberately strip fenced blocks,
because BUCHAR's call syntax makes `](` common inside them - so the one place a
runnable command can appear is the one place nothing was looking. It cost four
pages joining the shipped set carrying 29 unrunnable examples between them
before anyone noticed.

**A command is a fenced line; a mention is prose.** The distinction is the
whole design. `docs/cli/buchar.md` says, correctly, that "the shared
`bucle compile --language buchar` command exposes the corresponding `-I` and
`--cpu` controls" - that is the shipped CLI's own page stating a limitation
honestly, and it must stay. What must not appear is a fenced line a reader
would copy. So only fenced blocks are scanned, and only at the start of a line
within them.

Run:

    python tests/docs/check_shipped_commands.py
    python tests/docs/check_shipped_commands.py --self-test
"""

from pathlib import Path
import argparse
import re
import sys

import shipped_docs
from check_doc_closure import FENCE


# DG-INSTALL-1-A: the BUCHAR image carries `buchar.exe`. DG-BUCLE-LAB-2-A as
# amended 2026-11-01 gives `bulab.exe`, the grammar lab, an image of its own,
# so each product's pages may run only that product's binary.
SHIPPED_BINARIES = {"buchar": frozenset({"buchar"}),
                    "bulab": frozenset({"bulab"})}

# Binaries this repository builds that no installation receives. Naming them
# explicitly rather than flagging every unknown word keeps the check quiet
# about `python`, `cmake`, `git` and the rest, which a page may legitimately
# tell a reader to run.
UNSHIPPED_BINARIES = frozenset({"bucle", "pascalli", "bubas"})

# A command at the start of a line inside a fenced block, after an optional
# shell prompt. `$env:...` assignments and comments are not invocations.
INVOCATION = re.compile(
    r"^\s*(?:[$>]\s*|PS[^>]*>\s*)?(?P<binary>[A-Za-z_][\w-]*)(?=\s|$)")

# Repository directories no installation receives. DG-INSTALL-1-B's flat layout
# gives the image `buchar.exe`, `lib/targets/`, `languages/buchar/stdlib/`,
# `docs/`, `examples/`, `editors/` and `licenses/` - and nothing else. A shipped
# page whose example reads `python benchmarks/.../run.py --build dev` is telling
# a physicist to run a harness out of a source tree they never downloaded.
#
# `providers/` is deliberately absent from this list: the image does not carry
# one, but a reader *creates* one beside their own program, so a page naming it
# is correct. `languages/` is absent too, because its `stdlib` subtree ships.
REPO_ONLY_PREFIXES = (
    "tests/", "benchmarks/", "src/", "out/", "third_party/", "local/",
    "graphics/",
)

REPO_ONLY_PATH = re.compile(
    r"(?<![\w./-])(" + "|".join(p.replace("/", "/") for p in REPO_ONLY_PREFIXES)
    + r")[\w./-]+")


def fenced_lines(text: str):
    """(line number, line) for every line inside a fenced block."""
    mark = None
    for number, line in enumerate(text.splitlines(), start=1):
        match = FENCE.match(line)
        if mark is None:
            if match:
                mark = match.group("mark")[0] * 3
            continue
        if match and match.group("mark").startswith(mark):
            mark = None
            continue
        yield number, line


def check(pages: list[str] | None = None,
          product: str | None = None) -> list[str]:
    """Problems in one product's pages, or in every product's.

    `pages` without `product` is read as BUCHAR's, which is what the
    self-test's probes are written against.
    """
    if pages is None and product is None:
        return [problem for name in shipped_docs.PRODUCTS
                for problem in check(product=name)]
    product = product or "buchar"
    keys = (pages if pages is not None
            else shipped_docs.rendered_page_keys(product))
    shipped = SHIPPED_BINARIES[product]
    # Another product's binary is as absent from this image as `bucle` is.
    unshipped = UNSHIPPED_BINARIES | frozenset(
        binary for name, binaries in SHIPPED_BINARIES.items()
        if name != product for binary in binaries)
    problems: list[str] = []
    for key in keys:
        text = (shipped_docs.repo_root() / key).read_text(encoding="utf-8")
        for number, line in fenced_lines(text):
            match = INVOCATION.match(line)
            if not match:
                continue
            binary = match.group("binary")
            if binary in unshipped:
                problems.append(
                    f"{key}:{number}: '{line.strip()}' runs `{binary}`, which "
                    f"the {product} image does not carry. The shipped binary "
                    f"is {', '.join(sorted(shipped))}.")
            found = REPO_ONLY_PATH.search(line)
            if found:
                problems.append(
                    f"{key}:{number}: '{line.strip()}' uses "
                    f"`{found.group(0)}`, which exists only in the source "
                    f"repository. An installation carries no such directory.")
    return problems


def self_test() -> int:
    """Negative and positive controls, run rather than assumed."""
    import tempfile

    root = shipped_docs.repo_root()
    scratch = root / "local" / "tmp"
    scratch.mkdir(parents=True, exist_ok=True)
    cases = [
        (True, "```powershell\nbucle compile main.bu\n```\n"),
        (True, "```\n$ bucle licence\n```\n"),
        (True, "```bash\npascalli run x.pas\n```\n"),
        # Prose naming another CLI is legitimate and must not be flagged.
        (False, "The shared `bucle compile` command exposes `-I`.\n"),
        (False, "```powershell\nbuchar compile main.bu\n```\n"),
        # The grammar lab is a product of its own (DG-BUCLE-LAB-5-A), so a
        # BUCHAR page may no longer tell a reader to run it.
        (True, "```powershell\nbulab parse calc.bgsyn input.txt\n```\n"),
        # Written when this rule only checked binary names, and `python` is
        # allowed. Under the path rule it is a defect, correctly: a shipped
        # page pointing a reader at `tests/` is the whole bug.
        (True, "```powershell\npython tests/docs/render_html_docs.py\n```\n"),
        (False, "```powershell\n$env:BUCLE_MODULE_PATH = \"C:\\lib\"\n```\n"),
        (False, "```buchar\nlet bucle := 1;\n```\n"),
        # A repository path in a runnable example is the same defect wearing
        # different clothes: the reader has no such directory.
        (True, "```powershell\npython benchmarks/buchar/x/run.py --build dev\n```\n"),
        (True, "```powershell\npython tests/examples/check_examples.py\n```\n"),
        # A reader creates providers/ beside their own program, and
        # languages/buchar/stdlib/ ships; neither is repository-only.
        (False, "```powershell\n.\\sim.exe providers/superlu/x.dll\n```\n"),
        (False, "```powershell\nbuchar compile -o build languages/buchar/stdlib/x.bu\n```\n"),
    ]
    failures = 0
    with tempfile.TemporaryDirectory(dir=scratch) as tmp:
        probe = Path(tmp) / "probe.md"
        key = probe.relative_to(root).as_posix()
        for should_flag, body in cases:
            probe.write_text(body, encoding="utf-8")
            flagged = bool(check([key]))
            if flagged != should_flag:
                verb = "missed" if should_flag else "wrongly flagged"
                print(f"SELF-TEST FAIL: {verb} {body!r}")
                failures += 1
    print(f"self-test: {len(cases)} controls, "
          f"{'all pass' if not failures else f'{failures} FAILED'}")
    return 1 if failures else 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--self-test", action="store_true",
                        help="run the controls and exit")
    args = parser.parse_args()
    if args.self_test:
        return self_test()

    problems = check()
    for problem in problems:
        print(f"  {problem}")
    if problems:
        print(f"\nFAIL: {len(problems)} shipped example(s) name something an "
              f"installation does not have")
        return 1
    print(f"OK: every command in {len(shipped_docs.all_page_keys())} shipped "
          f"pages names only what its product's installation carries")
    return 0


if __name__ == "__main__":
    sys.exit(main())
