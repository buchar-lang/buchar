# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""What Markdown the shipped documentation actually uses (BUCLE/HELP-1 H1c).

The renderer has to handle the corpus, and nobody can say what the corpus
contains by reading it. This scanner counts every construct in the shipped set
against an explicit allowlist and **fails on one nobody has classified** - the
same discipline `tests/runtime/check_runtime_fragments.py` applies to fragment
includes, for the same reason: an allowlist states what was considered, so
something new arrives as a failure rather than as silence.

Two kinds of entry appear below. An `ALLOWED` construct is one the renderer is
expected to handle and a fixture must cover. A `REFUSED` construct is one the
corpus is not supposed to contain - not because it is bad Markdown, but because
nothing in the shipped set uses it today, so the renderer is not configured for
it and a page that started using it would render wrongly rather than loudly.
Adding one means deciding to support it: move the entry, configure the
renderer, and write the fixture.

The report this writes is the evidence DG-HELP-1-A and DG-HELP-1-I were
resolved against, and the checklist H2's fixtures are measured by.

Run:

    python tests/docs/scan_doc_constructs.py              # report to stdout
    python tests/docs/scan_doc_constructs.py --write      # also to out/docs/
    python tests/docs/scan_doc_constructs.py --self-test
"""

from pathlib import Path
import argparse
import re
import sys

import shipped_docs
from check_doc_closure import (strip_code, indented_code,
                               without_code_blocks, FENCE)


ROOT = shipped_docs.repo_root()
REPORT = ROOT / "out" / "docs" / "markdown_constructs.md"

# Raw HTML the corpus is allowed to carry. `<picture>`/`<source>`/`<img>` are
# the dark-mode mark contract graphics/logos/buchar/readme.md requires and
# OTHER/LICENCE-6 wrote deliberately; a renderer that drops raw HTML breaks it.
ALLOWED_HTML_TAGS = {"picture", "source", "img", "br"}

# Block-level constructs, matched against a line with code already removed.
BLOCK_PATTERNS = (
    ("atx heading", True, re.compile(r"^#{1,6}\s+\S")),
    ("fenced code", True, None),                  # counted by the fence walker
    ("pipe table row", True, re.compile(r"^\s*\|.*\|\s*$")),
    ("table delimiter", True, re.compile(r"^\s*\|[\s:|-]+\|\s*$")),
    ("unordered list", True, re.compile(r"^\s*[-*+]\s+\S")),
    ("ordered list", True, re.compile(r"^\s*\d+[.)]\s+\S")),
    ("block quote", True, re.compile(r"^\s*>\s?")),
    ("html comment", True, re.compile(r"<!--")),

    # Counted by walkers, not by line patterns, because each needs the line
    # before it: telling a displayed formula from list continuation, and a
    # thematic break from a setext heading, are both context questions.
    ("indented code block", True, None),
    ("thematic break", True, None),
    ("setext heading", False, None),

    # Refused: nothing in the shipped set uses these today.
    ("malformed table row", False, None),
    ("reference definition", False, re.compile(r"^\s*\[[^\]]+\]:\s+\S")),
    ("footnote definition", False, re.compile(r"^\s*\[\^[^\]]+\]:\s+\S")),
)

INLINE_PATTERNS = (
    ("inline code", True, re.compile(r"`[^`]+`")),
    ("strong emphasis", True, re.compile(r"\*\*[^*]+\*\*")),
    ("emphasis", True, re.compile(r"(?<![*\w])\*[^*\s][^*]*\*(?![*\w])")),
    ("inline link", True, re.compile(r"(?<!!)\[[^\]\[]*\]\([^)\s]+\)")),
    ("inline image", True, re.compile(r"!\[[^\]\[]*\]\([^)\s]+\)")),

    ("reference link", False, re.compile(r"(?<!!)\[[^\]\[]*\]\[[^\]]*\]")),
    ("footnote reference", False, re.compile(r"\[\^[^\]]+\]")),
    ("strikethrough", False, re.compile(r"~~[^~]+~~")),
    ("task list item", False, re.compile(r"^\s*[-*+]\s+\[[ xX]\]\s")),
    ("autolink", False, re.compile(r"<(?:https?://|mailto:)[^>]+>")),
    ("html entity", False, re.compile(r"&(?:#\d+|#x[0-9a-fA-F]+|[a-zA-Z]+);")),
    ("hard line break", False, re.compile(r"\S {2,}$")),
)

HTML_TAG = re.compile(r"</?([a-zA-Z][a-zA-Z0-9]*)\b[^>]*>")
UNDERLINE = re.compile(r"^\s*(?:={2,}|-{3,}|\*{3,}|_{3,})\s*$")

CELL_SPLIT = re.compile(r"(?<!\\)\|")
TABLE_DELIM = re.compile(r"^\|[\s:|-]+\|$")


def malformed_tables(lines: list[str]) -> list[tuple[int, int, int]]:
    """(line, cells, expected) for each row whose width differs from its header.

    A `|` inside a code span still splits a table cell - backticks do not
    protect it, and CommonMark requires `\\|`. The corpus got this wrong four
    times in one table, and the failure is silent in every other check: the
    Markdown is valid, every link resolves, and the page renders. It just
    renders a two-column table as five ragged columns, which a reader sees and
    a checker does not.

    Fenced blocks are excluded by the caller, because a `|` in BUCHAR source is
    an operator rather than a cell boundary.
    """
    found: list[tuple[int, int, int]] = []
    expected: int | None = None
    for number, line in enumerate(lines, start=1):
        text = line.strip()
        if not (text.startswith("|") and text.endswith("|")):
            expected = None
            continue
        cells = len(CELL_SPLIT.split(text)) - 2
        if TABLE_DELIM.match(text):
            expected = cells
            continue
        if expected is not None and cells != expected:
            found.append((number, cells, expected))
    return found



class Tally:
    """Counts per construct, with one example location each."""

    def __init__(self) -> None:
        self.counts: dict[str, int] = {}
        self.allowed: dict[str, bool] = {}
        self.first: dict[str, str] = {}

    def add(self, name: str, allowed: bool, where: str, times: int = 1) -> None:
        self.counts[name] = self.counts.get(name, 0) + times
        self.allowed[name] = allowed
        self.first.setdefault(name, where)

    def refused(self) -> list[str]:
        return sorted(n for n, c in self.counts.items()
                      if c and not self.allowed[n])


def scan(pages: list[str] | None = None) -> Tally:
    keys = pages if pages is not None else shipped_docs.rendered_page_keys()
    tally = Tally()

    for key in keys:
        raw = (ROOT / key).read_text(encoding="utf-8").splitlines()

        # Fenced blocks are counted, then excluded from every other pattern:
        # BUCHAR source contains `**`, `|`, `#` and `[x](y)` constantly.
        fence_mark = None
        for number, line in enumerate(raw, start=1):
            match = FENCE.match(line)
            if fence_mark is None and match:
                fence_mark = match.group("mark")[0] * 3
                info = line.strip().lstrip("`~").strip()
                name = f"fenced code ({info or 'no language'})"
                tally.add(name, True, f"{key}:{number}")
            elif fence_mark is not None and match \
                    and match.group("mark").startswith(fence_mark):
                fence_mark = None

        # Indented blocks are counted as blocks, not as lines: a run of
        # consecutive indented lines is one displayed formula.
        indented = indented_code(raw)
        for index in sorted(indented):
            if index - 1 not in indented:
                tally.add("indented code block", True, f"{key}:{index + 1}")

        clean = strip_code(raw)

        # `---` alone on a line is a thematic break after a blank line and a
        # setext H2 directly under paragraph text. The corpus uses it as a
        # separator nine times and as a heading never, and only the line above
        # tells the two apart.
        for index, line in enumerate(clean):
            if not UNDERLINE.match(line):
                continue
            previous = clean[index - 1].strip() if index else ""
            name = "setext heading" if previous else "thematic break"
            tally.add(name, name == "thematic break", f"{key}:{index + 1}")

        # A table row whose width does not match its header is a rendering
        # defect the other checks cannot see: valid Markdown, working links,
        # and a ragged table on the page.
        for number, cells, expected in \
                malformed_tables(without_code_blocks(raw)):
            tally.add("malformed table row", False, f"{key}:{number}")

        for number, line in enumerate(clean, start=1):
            where = f"{key}:{number}"
            for name, allowed, pattern in BLOCK_PATTERNS:
                if pattern is not None and pattern.search(line):
                    tally.add(name, allowed, where)
            for name, allowed, pattern in INLINE_PATTERNS:
                hits = len(pattern.findall(line))
                if hits:
                    tally.add(name, allowed, where, hits)
            for tag in HTML_TAG.findall(line):
                lowered = tag.lower()
                ok = lowered in ALLOWED_HTML_TAGS
                tally.add(f"raw html <{lowered}>", ok, where)

    return tally


def render_report(tally: Tally) -> str:
    lines = [
        "<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->",
        "<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->",
        "",
        "# Markdown constructs in the shipped documentation set",
        "",
        "Generated by `tests/docs/scan_doc_constructs.py`. Do not edit.",
        "",
        "Every construct the renderer must handle, and one place each is used.",
        "A refused construct is one the shipped set is not supposed to contain;",
        "supporting it means moving its entry, configuring the renderer, and",
        "writing its fixture.",
        "",
        "| Construct | Uses | Status | First seen |",
        "| --- | --- | --- | --- |",
    ]
    for name in sorted(tally.counts):
        status = "allowed" if tally.allowed[name] else "**REFUSED**"
        lines.append(f"| {name} | {tally.counts[name]} | {status} "
                     f"| `{tally.first[name]}` |")
    lines.append("")
    return "\n".join(lines) + "\n"


def self_test() -> int:
    """Negative controls: the scanner must report a refused construct."""
    import tempfile

    cases = [
        ("setext heading", "Title\n=====\n"),
        ("reference link", "see [the guide][g]\n"),
        ("strikethrough", "this is ~~wrong~~\n"),
        ("raw html <div>", "<div>hello</div>\n"),
        ("footnote reference", "a claim[^1]\n"),
        # The pipes are inside a code span, which does not protect them.
        ("malformed table row",
         "| A | B |\n| --- | --- |\n| `x|y` | two |\n"),
    ]
    failures = 0
    scratch = ROOT / "local" / "tmp"
    scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=scratch) as tmp:
        probe = Path(tmp) / "probe.md"
        key = probe.relative_to(ROOT).as_posix()
        for expected, body in cases:
            probe.write_text(body, encoding="utf-8")
            refused = scan([key]).refused()
            if expected not in refused:
                print(f"SELF-TEST FAIL: expected {expected!r} refused, "
                      f"got {refused!r} for {body!r}")
                failures += 1

        # Positive control: an allowed corpus must refuse nothing.
        probe.write_text("# Title\n\nSome `code` and **bold**.\n\n"
                         "```buchar\nlet x := ~~1~~;\n```\n\n"
                         "| a | b |\n| --- | --- |\n| `x\\|y` | 2 |\n",
                         encoding="utf-8")
        refused = scan([key]).refused()
        if refused:
            print(f"SELF-TEST FAIL: allowed corpus refused {refused!r}")
            failures += 1

    print(f"self-test: {len(cases) + 1} controls, "
          f"{'all pass' if failures == 0 else f'{failures} FAILED'}")
    return 1 if failures else 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--write", action="store_true",
                        help=f"also write {REPORT.relative_to(ROOT).as_posix()}")
    parser.add_argument("--self-test", action="store_true",
                        help="run the negative controls and exit")
    args = parser.parse_args()

    if args.self_test:
        return self_test()

    absent = shipped_docs.missing()
    if absent:
        for path in absent:
            print(f"ERROR: shipped set names '{path}', not in the tree")
        return 1

    tally = scan()
    report = render_report(tally)
    print(report, end="")

    if args.write:
        REPORT.parent.mkdir(parents=True, exist_ok=True)
        REPORT.write_text(report, encoding="utf-8")
        print(f"wrote {REPORT.relative_to(ROOT).as_posix()}")

    refused = tally.refused()
    if refused:
        print("\nFAIL: the shipped set uses constructs the renderer is not "
              "configured for:")
        for name in refused:
            print(f"  {name}: {tally.counts[name]} use(s), "
                  f"first at {tally.first[name]}")
        return 1
    print(f"\nOK: {len(tally.counts)} construct kinds, all classified")
    return 0


if __name__ == "__main__":
    sys.exit(main())
