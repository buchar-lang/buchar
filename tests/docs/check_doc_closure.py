# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Link, anchor and asset closure over the shipped documentation set.

BUCLE/HELP-1 H1b, implementing DG-HELP-1-F1: a link that does not resolve fails
before publication, because after DG-INSTALL-1-I's reversal there is no longer
a moment at which a reader's request resolves one. Links are resolved once, at
release, by the renderer; so before publication is not the best place to catch
a dangling link, it is the only place.

BUCHAR/INSTALL-2 S3 owes a documentation link-closure check over the staged
image. This is that check, written once here and run there against the image.

**Four kinds of failure are reported**, and they are different defects:

* `missing`    - the target does not exist in the tree at all.
* `out-of-set` - the target exists but DG-INSTALL-1-H does not ship it, so the
                 link would dangle in the image even though it works in a
                 clone. This is the failure a repository-only check cannot see.
* `anchor`     - the file resolves but no heading in it produces that anchor.
* `asset`      - an image or `<picture>` source that does not exist.

**Code is not prose.** The corpus is code-dense and BUCHAR's call syntax makes
`](` sequences common inside fences - `@series[x = 0., order = 4](sinc)` is not
a link. Fenced blocks, inline code spans and HTML comments are therefore
removed before anything is scanned, with the line numbering preserved so a
report still points at the right line.

Run:

    python tests/docs/check_doc_closure.py            # report and exit 1 on any
    python tests/docs/check_doc_closure.py --summary  # counts per kind
    python tests/docs/check_doc_closure.py --self-test
"""

from collections import Counter
from pathlib import Path
import argparse
import re
import sys

import shipped_docs


ROOT = shipped_docs.repo_root()

# Schemes that leave the corpus and are nobody's closure problem here.
EXTERNAL = re.compile(r"^(?:https?:|mailto:|ftp:|//)", re.IGNORECASE)

# Inline constructs, applied to text that has already had code removed.
MD_LINK = re.compile(r"!?\[(?P<text>[^\]\[]*)\]\((?P<target>[^)\s]+)(?:\s+\"[^\"]*\")?\)")
HTML_SRC = re.compile(r"""<(?:img|source)\b[^>]*?\b(?:src|srcset)\s*=\s*["']([^"']+)["']""",
                      re.IGNORECASE)
ATX_HEADING = re.compile(r"^(#{1,6})\s+(?P<text>.+?)\s*#*\s*$")

FENCE = re.compile(r"^\s*(?P<mark>```+|~~~+)")
LIST_MARKER = re.compile(r"^(?P<indent>\s*)(?:[-*+]|\d+[.)])\s+\S")


def indented_code(lines: list[str]) -> set[int]:
    """Indices of lines inside a four-space indented code block.

    The shipped set uses these for displayed formulae - 45 of them, which the
    phase specification's own construct list did not anticipate; H1c found
    them. They matter to every consumer here because their content is not
    prose: a fraction bar drawn with hyphens reads as a setext heading, and a
    `[x](y)` inside one is not a link.

    List continuation is the case that makes this more than an indent test. A
    paragraph indented under a list item is continuation, not code, so an
    indented run only counts as code when no list is open at a shallower
    indent. That is CommonMark's rule stated for a checker rather than a
    parser, and it is exact for a corpus whose lists never nest code.
    """
    inside: set[int] = set()
    fence_mark: str | None = None
    list_indent: int | None = None
    blank_before = True

    for index, line in enumerate(lines):
        match = FENCE.match(line)
        if fence_mark is None and match:
            fence_mark = match.group("mark")[0] * 3
            blank_before = False
            continue
        if fence_mark is not None:
            if match and match.group("mark").startswith(fence_mark):
                fence_mark = None
            continue

        if not line.strip():
            blank_before = True
            continue

        indent = len(line) - len(line.lstrip(" "))
        marker = LIST_MARKER.match(line)
        if marker:
            list_indent = len(marker.group("indent"))
            blank_before = False
            continue
        if indent == 0:
            list_indent = None

        threshold = 4 if list_indent is None else list_indent + 8
        if indent >= threshold and (blank_before or index - 1 in inside):
            inside.add(index)
        blank_before = False

    return inside


def heading_slug(text: str) -> str:
    """The anchor a heading produces, GitHub-style.

    This is the single definition of the rule. The renderer configures its
    anchor plugin to match it rather than defining a second one, because an
    anchor this check accepts and the renderer emits differently is a link that
    passes here and dangles in the image - the exact failure the check exists
    to prevent.

    Inline markup is removed first: `` `len` `` , `**bold**` and `[t](u)` all
    contribute their text and none of their punctuation.
    """
    text = re.sub(r"`([^`]*)`", r"\1", text)
    text = re.sub(r"!?\[([^\]]*)\]\([^)]*\)", r"\1", text)
    text = re.sub(r"[*_]{1,3}([^*_]+)[*_]{1,3}", r"\1", text)
    text = text.strip().lower()
    # Drop everything that is not a word character, a space or a hyphen; then
    # spaces become hyphens. "Part 1 - the target machine" keeps the double
    # hyphen the corpus already links to, because the dash is dropped before
    # the spaces around it are converted.
    text = re.sub(r"[^\w\s-]", "", text, flags=re.UNICODE)
    return text.replace(" ", "-")


def strip_code(lines: list[str]) -> list[str]:
    """Blank out code, inline code spans and HTML comments.

    Fenced blocks, indented blocks, inline spans and comments all go. Lines are
    replaced, never removed, so every index still matches the source line
    number and a finding still points at the right place.
    """
    out: list[str] = []
    fence_mark: str | None = None
    in_comment = False
    indented = indented_code(lines)
    for index, line in enumerate(lines):
        if index in indented:
            out.append("")
            continue
        match = FENCE.match(line)
        if fence_mark is None and match:
            fence_mark = match.group("mark")[0] * 3
            out.append("")
            continue
        if fence_mark is not None:
            if match and match.group("mark").startswith(fence_mark):
                fence_mark = None
            out.append("")
            continue

        text = line
        if in_comment:
            if "-->" in text:
                text = text.split("-->", 1)[1]
                in_comment = False
            else:
                out.append("")
                continue
        while "<!--" in text:
            before, rest = text.split("<!--", 1)
            if "-->" in rest:
                text = before + rest.split("-->", 1)[1]
            else:
                text = before
                in_comment = True
                break
        # Inline code spans last: a span cannot cross a fence or a comment.
        text = re.sub(r"`[^`]*`", "", text)
        out.append(text)
    return out


def without_code_blocks(lines: list[str]) -> list[str]:
    r"""Blank fenced and indented blocks, keeping inline code spans intact.

    `strip_code` also removes inline spans, which is right when scanning for
    links and wrong when slugging a heading. A heading whose text is
    ``### `@d` - differentiation`` slugs to `d--differentiation`; stripping the
    span first leaves `-differentiation`, which nothing emits.
    """
    inside = indented_code(lines)
    out: list[str] = []
    mark = None
    for index, line in enumerate(lines):
        match = FENCE.match(line)
        if mark is None and match:
            mark = match.group("mark")[0] * 3
            out.append("")
            continue
        if mark is not None:
            if match and match.group("mark").startswith(mark):
                mark = None
            out.append("")
            continue
        out.append("" if index in inside else line)
    return out


def heading_ranges(text: str) -> list[tuple[int, list[str], int, int]]:
    """Each heading outside code: its level, its path, its 1-based lines.

    DOCS/AIEVAL-1B. The path is the titles of the headings around it, its own
    last. A section runs from its heading to the line before the next heading
    at its own level or shallower, less the blank lines and the `---` that
    separate it from that heading, so a `Read` of the range holds the section
    and nothing after it. The agent index states these ranges and
    `check_rendered_image.py` recomputes them from the file it ships, so both
    ask this one function.
    """
    lines = without_code_blocks(text.split("\n"))
    found: list[tuple[int, list[str], int]] = []
    path: list[tuple[int, str]] = []
    for index, line in enumerate(lines):
        match = ATX_HEADING.match(line)
        if not match:
            continue
        level = len(match.group(1))
        while path and path[-1][0] >= level:
            path.pop()
        path.append((level, match.group("text")))
        found.append((level, [title for _, title in path], index))
    raw = text.split("\n")
    ranges = []
    for position, (level, titles, start) in enumerate(found):
        end = next((later for deeper, _, later in found[position + 1:]
                    if deeper <= level), len(raw))
        while end > start + 1 and raw[end - 1].strip() in ("", "---"):
            end -= 1
        ranges.append((level, titles, start + 1, end))
    return ranges


# The agent index lists every section, and a section's subsections only when
# the section is longer than this: a shorter one costs less to read whole than
# a second search does.
INDEX_WHOLE_LINES = 120


def index_entries(ranges: list[tuple[int, list[str], int, int]],
                  deep: bool) -> list[tuple[list[str], int, int]]:
    """The sections of `heading_ranges` the agent index lists, in order.

    `deep` is false for the anthology, whose sections are one program each,
    read whole or not at all, so their subsections are never listed.
    """
    extent = {tuple(titles): last - first + 1
              for _level, titles, first, last in ranges}
    return [(titles, first, last)
            for level, titles, first, last in ranges
            if level == 1 or (deep and extent.get(tuple(titles[:-1]), 0)
                              > INDEX_WHOLE_LINES)]


def code_runs(text: str) -> list[tuple[bool, str]]:
    """The text as consecutive (is_code, run) pairs, losslessly.

    `"\\n".join` of the runs gives `text` back byte for byte. A run is code when
    its lines are a fenced block, fence lines included, or an indented block,
    by the same rules as `strip_code`. DOCS/WEB-8: a transform that rewrites
    Markdown must rewrite only the prose runs; applied to the whole text, the
    bundle's link stripping deleted the operands of every `@d[x](f)`.
    """
    lines = text.split("\n")
    indented = indented_code(lines)
    runs: list[tuple[bool, list[str]]] = []
    mark: str | None = None
    for index, line in enumerate(lines):
        match = FENCE.match(line)
        if mark is None and match:
            mark = match.group("mark")[0] * 3
            code = True
        elif mark is not None:
            if match and match.group("mark").startswith(mark):
                mark = None
            code = True
        else:
            code = index in indented
        if runs and runs[-1][0] == code:
            runs[-1][1].append(line)
        else:
            runs.append((code, [line]))
    return [(code, "\n".join(run)) for code, run in runs]


def code_blocks(text: str) -> list[str]:
    """Every code run of `text`, in order."""
    return [run for code, run in code_runs(text) if code]


def fenced_blocks(text: str) -> list[str]:
    """Every fenced block of `text` on its own, and each indented run whole.

    A code run joins fences that touch, so a page that places a snippet beside
    a different neighbour holds a different run of the same blocks. The
    essentials does exactly that with the guide's snippets and the book's
    programs (DOCS/AIEVAL-1B).
    """
    blocks: list[str] = []
    for run in code_blocks(text):
        lines = run.split("\n")
        if not FENCE.match(lines[0]):
            blocks.append(run)
            continue
        current: list[str] = []
        mark = None
        for line in lines:
            match = FENCE.match(line)
            current.append(line)
            if mark is None and match:
                mark = match.group("mark")[0] * 3
            elif (mark is not None and match
                  and match.group("mark").startswith(mark)):
                blocks.append("\n".join(current))
                current, mark = [], None
        if current:
            blocks.append("\n".join(current))
    return blocks


def altered_code(derived: str, sources: list[str],
                 blocks=code_blocks) -> list[str]:
    """The code blocks of `derived` that no text of `sources` holds verbatim.

    Counted with multiplicity: a block carried twice must be in the sources
    twice. The bundle builder refuses to write a for-ai bundle while this is
    not empty, and `check_rendered_image.py` asks it again of an image.
    `blocks` is `fenced_blocks` for a file whose pages are not all shipped.
    """
    available = Counter(block for text in sources
                        for block in blocks(text))
    altered = []
    for block in blocks(derived):
        if available[block]:
            available[block] -= 1
        else:
            altered.append(block)
    return altered


def headings(path: Path) -> set[str]:
    """Every anchor the headings of `path` produce, duplicates numbered.

    Slugged from the raw heading text, code spans included, because that is
    what the renderer slugs. Using `strip_code` here instead made the two
    disagree about every heading containing backticks - 31 anchors the
    renderer emits were denied and 22 it never emits were believed in. It
    stayed latent only because no page linked to such a heading; the first
    index entry pointing at one would have been rejected, or written the
    wrong anchor into the image.
    """
    lines = without_code_blocks(path.read_text(encoding="utf-8").splitlines())
    seen: dict[str, int] = {}
    anchors: set[str] = set()
    for line in lines:
        match = ATX_HEADING.match(line)
        if not match:
            continue
        slug = heading_slug(match.group("text"))
        if not slug:
            continue
        count = seen.get(slug, 0)
        anchors.add(slug if count == 0 else f"{slug}-{count}")
        seen[slug] = count + 1
    return anchors


def references(path: Path) -> list[tuple[int, str, bool]]:
    """(line number, target, is_asset) for every reference on a page."""
    lines = strip_code(path.read_text(encoding="utf-8").splitlines())
    found: list[tuple[int, str, bool]] = []
    for number, line in enumerate(lines, start=1):
        for match in MD_LINK.finditer(line):
            found.append((number, match.group("target"),
                          match.group(0).startswith("!")))
        for target in HTML_SRC.findall(line):
            found.append((number, target, True))
    return found


class Finding:
    def __init__(self, page: str, line: int, target: str, kind: str, note: str):
        self.page, self.line, self.target = page, line, target
        self.kind, self.note = kind, note

    def __str__(self) -> str:
        return (f"{self.page}:{self.line}: {self.kind}: "
                f"'{self.target}' - {self.note}")


def check(pages: list[str] | None = None,
          product: str = "buchar") -> list[Finding]:
    """Every closure failure in one product's set, in page then line order.

    Each product's pages must close over that product's set and examples
    (DG-BUCLE-LAB-5-A): a bulab page linking a BUCHAR page links a file the
    bulab image does not carry, and the reverse.
    """
    keys = (pages if pages is not None
            else shipped_docs.rendered_page_keys(product))
    in_set = set(shipped_docs.rendered_page_keys(product))
    anchors = {key: headings(ROOT / key) for key in keys}
    shipped_examples = {p.relative_to(ROOT).as_posix()
                        for p in shipped_docs.example_files(product)}
    findings: list[Finding] = []

    for key in keys:
        page = ROOT / key
        for line, raw, is_asset in references(page):
            target = raw.strip()
            if not target or EXTERNAL.match(target):
                continue

            path_part, _, anchor = target.partition("#")

            if not path_part:                       # same-page anchor
                if anchor and anchor not in anchors[key]:
                    findings.append(Finding(
                        key, line, target, "anchor",
                        "no heading on this page produces it"))
                continue

            resolved = (page.parent / path_part).resolve()
            try:
                rel = resolved.relative_to(ROOT).as_posix()
            except ValueError:
                findings.append(Finding(
                    key, line, target, "missing",
                    "resolves outside the repository"))
                continue

            if not resolved.exists():
                findings.append(Finding(
                    key, line, target, "missing",
                    "no such file in the tree"))
                continue

            if is_asset:
                continue                            # exists; staging is H5's

            if rel in in_set:
                if anchor and anchor not in anchors.get(rel, headings(resolved)):
                    findings.append(Finding(
                        key, line, target, "anchor",
                        f"no heading in {rel} produces it"))
                continue

            if rel in shipped_examples:
                continue

            findings.append(Finding(
                key, line, target, "out-of-set",
                "exists in the tree, but DG-INSTALL-1-H does not ship it"))

    return findings


def self_test() -> int:
    """Negative controls, run rather than assumed.

    Each asserts that the check *reports* a defect, because a closure check
    that silently passes everything is indistinguishable from a clean corpus.
    """
    import tempfile

    cases = [
        ("missing", "[x](./nope.md)\n"),
        ("anchor", "# Real\n\n[x](#not-a-heading)\n"),
        # The probe sits at <root>/local/tmp/<tmp>/probe.md, so three levels
        # reach README.md, which exists in the tree and is not in the shipped
        # set.
        ("out-of-set", "[x](../../../README.md)\n"),
        ("missing", "![x](./no-such.png)\n"),
    ]
    failures = 0
    scratch = ROOT / "local" / "tmp"
    scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=scratch) as tmp:
        probe_dir = Path(tmp)
        for expected, body in cases:
            probe = probe_dir / "probe.md"
            probe.write_text(body, encoding="utf-8")
            key = probe.relative_to(ROOT).as_posix()
            got = [f.kind for f in check([key])]
            if expected not in got:
                print(f"SELF-TEST FAIL: expected {expected!r}, got {got!r} "
                      f"for {body!r}")
                failures += 1

        # A heading with a code span must slug as the renderer slugs it.
        probe = probe_dir / "probe.md"
        probe.write_text("### `@d` - differentiation\n\n[x](#d---differentiation)\n",
                         encoding="utf-8")
        got = check([probe.relative_to(ROOT).as_posix()])
        if got:
            print(f"SELF-TEST FAIL: code-span heading anchor denied: "
                  f"{[str(f) for f in got]}")
            failures += 1

        # A positive control: code is not prose.
        probe = probe_dir / "probe.md"
        probe.write_text("```buchar\n@series[x = 0.](sinc)\n```\n\n"
                         "`[a](b.md)` stays code too.\n", encoding="utf-8")
        got = check([probe.relative_to(ROOT).as_posix()])
        if got:
            print(f"SELF-TEST FAIL: code was scanned as prose: "
                  f"{[str(f) for f in got]}")
            failures += 1

    # code_runs is lossless and finds fenced and indented code alike.
    sample = ("# T\n\n```buchar\n# c\n@d[x](f)\n```\n\nprose [a](b.md)\n\n"
              "    indented\n\nend")
    runs = code_runs(sample)
    if "\n".join(run for _, run in runs) != sample or code_blocks(sample) != [
            "```buchar\n# c\n@d[x](f)\n```", "    indented"]:
        print(f"SELF-TEST FAIL: code_runs partitioned wrongly: {runs!r}")
        failures += 1

    # A range stops before the next heading of its level and the `---` and
    # blank lines before it, and a `#` comment in code is no heading; a short
    # section is listed without its subsections, a long one with them.
    sample = ("# T\n\n---\n\n# A\n\ntext\n\n### A1\n\n```buchar\n# c\n```\n\n"
              "---\n\n# B\n\n" + "line\n" * INDEX_WHOLE_LINES
              + "### B1\n\nend\n")
    ranges = heading_ranges(sample)
    if [(level, titles, first, last) for level, titles, first, last
            in ranges[:3]] != [(1, ["T"], 1, 1), (1, ["A"], 5, 13),
                               (3, ["A", "A1"], 9, 13)]:
        print(f"SELF-TEST FAIL: heading_ranges measured wrongly: {ranges!r}")
        failures += 1
    listed = [titles for titles, _, _ in index_entries(ranges[1:], True)]
    if listed != [["A"], ["B"], ["B", "B1"]] or [
            titles for titles, _, _ in index_entries(ranges[1:], False)] \
            != [["A"], ["B"]]:
        print(f"SELF-TEST FAIL: index_entries chose wrongly: {listed!r}")
        failures += 1

    # Touching fences are one code run and two fenced blocks.
    touching = "```buchar\nprint(1);\n```\n```text\n1\n```\n"
    if (fenced_blocks(touching) != ["```buchar\nprint(1);\n```",
                                    "```text\n1\n```"]
            or len(code_blocks(touching)) != 1):
        print(f"SELF-TEST FAIL: fenced_blocks split wrongly: "
              f"{fenced_blocks(touching)!r}")
        failures += 1

    print("self-test: 10 controls, "
          f"{'all pass' if failures == 0 else f'{failures} FAILED'}")
    return 1 if failures else 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--summary", action="store_true",
                        help="print counts per kind instead of every finding")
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

    findings = [finding for product in shipped_docs.PRODUCTS
                for finding in check(product=product)]
    if args.summary:
        kinds: dict[str, int] = {}
        for finding in findings:
            kinds[finding.kind] = kinds.get(finding.kind, 0) + 1
        for kind in sorted(kinds):
            print(f"{kind}: {kinds[kind]}")
        print(f"total: {len(findings)}")
    else:
        for finding in findings:
            print(finding)

    if findings:
        print(f"\nFAIL: {len(findings)} reference(s) do not resolve "
              f"inside the shipped set")
        return 1
    print(f"OK: every reference in {len(shipped_docs.all_page_keys())} "
          f"shipped pages resolves inside its product's set")
    return 0


if __name__ == "__main__":
    sys.exit(main())
