#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Render Markdown documents whose code fences are owned by harness cases.

Masters live below ``docs/languages/<language>/authoring`` and use one header
plus any number of JSON snippet directives::

    <!-- snippet-doc {"output":"../overview/buchar_ai_guide.md"} -->
    <!-- snippet {"source":"tests/.../main.pas","outcome":"frontend-pass"} -->

The optional ``region`` field selects text between matching source comments::

    // snippet-doc:begin region-name
    // snippet-doc:end region-name

The optional ``regions`` field names whitespace-separated regions to concatenate
when a displayed fragment spans distinct declaration and statement positions.

The renderer is deliberately independent of a compiler build.  It proves that
the source belongs to an active harness case and that the case markers agree
with the declared outcome; the language harness proves the outcome itself.

EXAMPLE PAGES (DG-WEB-1-K, -L). A master below
``docs/languages/<language>/authoring/examples/<bundle>/`` describes one
example program, which its header names once::

    <!-- snippet-doc {"output":"../../../examples/<bundle>/<name>.md",
                      "example":"examples/<language>/<bundle>/<name>"} -->

(one line in a real master), and draws on that example alone::

    <!-- example-source {} -->
    <!-- example-source {"file":"<module>.bu"} -->
    <!-- example-console {"file":"results/<run>.console.txt"} -->
    <!-- example-figure {"file":"results/<run>.<plot>.svg","caption":"..."} -->

An example is not a harness case and carries a different contract: DG-EX-C
gives it no golden, and ``tests/examples/check_examples.py`` proves only that it
compiles and exits zero. So an example snippet is evidence of nothing about a
compiler outcome, and the two source kinds never mix: ``snippet`` refuses a
source outside ``tests/``, and ``example-*`` refuses a file outside the one
example its header names. An SVG figure is embedded; an HTML film or a PDF is
linked, because neither renders inline. Figures are numbered in page order.
``example-source`` shows the main program unless ``file`` names another source
of the same language inside the example - a module the program imports.

BENCHMARK PAGES (DOCS/WEB-3). A master below
``docs/languages/<language>/authoring/benchmarks/<set>/`` renders below
``docs/languages/<language>/benchmarks/<set>/``. One whose header names a
benchmark folder describes that benchmark::

    <!-- snippet-doc {"output":"../../../benchmarks/<set>/<name>.md",
                      "benchmark":"benchmarks/<set>/<name>"} -->

and draws on its record and on the content
``benchmarks/generate_content.py`` drew from it, alone::

    <!-- benchmark-source {"lane":"BUCHAR"} -->
    <!-- benchmark-table {"file":"content/results.md"} -->
    <!-- benchmark-figure {"file":"content/ratio.svg","caption":"..."} -->
    <!-- benchmark-provenance {} -->

A header without ``benchmark`` - the set's method page - may use none of them.
A benchmark is a third contract beside the other two: its numbers are a timing,
reproducible only as a record, so the renderer refuses a benchmark with no
record, content that is no longer what its record draws, and a lane the record
does not name. ``benchmark-source`` shows the program a recorded lane ran.

BUCHAR BY EXAMPLE (DOCS/WEB-11, DG-WEB-11-A..C). A master below
``docs/languages/<language>/authoring/by_example/<nn>_<chapter>/`` renders one
page of the book below ``docs/languages/<language>/by_example/<nn>_<chapter>/``,
and only a book master renders there. A page is one concept shown as one whole
program::

    <!-- case-source {"source":"tests/<language>/cases/compile/rbe_<...>/main.bu"} -->
    <!-- case-output {"source":"tests/<language>/cases/compile/rbe_<...>/main.bu"} -->

``case-source`` renders the case's program minus its banner, and refuses a
case that is not compile-pass or is not one of the book's own ``rbe_`` cases.
``case-output`` renders the case's ``expected.stdout.txt`` - the output the
harness compared, not one written by hand - and refuses a case with no run
golden, or one the page has not shown with ``case-source`` above it. A book
page may also carry ``snippet`` directives, a compile-error snippet among them.

A program that reads its command line or standard input shows what the
harness gives it, from the case rather than restated by hand (DOCS/WEB-12)::

    <!-- case-args {"source":"tests/<language>/cases/compile/rbe_<...>/main.bu"} -->
    <!-- case-stdin {"source":"tests/<language>/cases/compile/rbe_<...>/main.bu"} -->

A language's essentials, ``authoring/<language>_ai_essentials_master.md``,
may use the four directives above too, on the same book cases and under the
same rules (DOCS/AIEVAL-1B): it is the one file an agent reads whole, and a
whole program with its output teaches more per line than a fragment.

``case-args`` renders the case's ``args.json`` as the ``buchar run`` command
that passes those arguments; ``case-stdin`` renders its ``stdin.txt``. Each
refuses a case without the file, or one the page has not shown.

``case-source`` may name another source of the case, a module the program
imports from beside itself (DOCS/WEB-14)::

    <!-- case-source {"source":"tests/<language>/cases/compile/rbe_<...>/main.bu","file":"geometry.bu"} -->

An Activity is proven and not shown (DG-WEB-14-A). Under a book page's
``## Activity``, each state the Activity asks the reader to reach is bound to
a case named for the page's program, ``<case>_activity`` or
``<case>_activity_<step>``::

    <!-- activity {"source":"tests/<language>/cases/compile/rbe_<...>_activity/main.bu"} -->

The directive renders nothing. It refuses a case named for no program the
page shows, and a compile-pass case with no run golden; a page whose Activity
binds no case is refused, ``case-source`` refuses an activity case, and the
run refuses an activity case no page binds.

THE ERROR INDEX (DOCS/WEB-13). A compile-error ``snippet`` may name the
diagnostic code its case reports::

    <!-- snippet {"source":"tests/.../main.bu","outcome":"compile-error","code":"B0023"} -->

and is refused unless the first source-located diagnostic its golden holds for
the code shown - the whole program, or the one named region - carries that
code. A ``case-diagnostic`` then quotes that diagnostic as the golden records
it: the message, the source line and the caret, so a page cannot quote a
message the compiler no longer prints::

    <!-- case-diagnostic {"source":"tests/.../main.bu"} -->

It refuses a source no coded ``snippet`` above it on the page showed whole.
Only the location changes: the path becomes the file's own name and the line
is counted in the program as shown, without the repository banner, which is
where a reader compiling that program sees it. A line the message itself names
- ``declared at line 10`` - is counted the same way (DOCS/WEB-15), and one in
the banner is refused.

A ``snippet`` may name another source of the same case, a module the program
imports, by its path inside the case (DOCS/WEB-15)::

    <!-- snippet {"source":"tests/.../main.bu","outcome":"compile-error","file":"geometry/shapes.bu"} -->

It shows that file instead of the program, under the case's outcome. With a
``code`` it is held to the same rule against the diagnostics located in that
file, and a ``case-diagnostic`` naming the same ``file`` quotes one of them,
its location the file's path inside the case - for a rule a module breaks
where it is declared rather than where it is imported.

A master ``docs/languages/<language>/authoring/errors/<code>_master.md``
renders the page of one documented code to
``docs/languages/<language>/errors/<code>.md``, and only such a master renders
there. Its first heading starts with the code, and it shows the erroneous
program as a ``snippet`` carrying its own code, the diagnostic, and at least
one compile-pass program, the repair. Which codes have a page is the
language's registry's to say, ``languages/<language>/diagnostics/
<language>_diagnostics.json``, and ``tests/diagnostics/check_diagnostic_codes.py``
holds the two equal. The index is rendered from that registry::

    <!-- error-index {} -->

one row per documented code - the code linked to its page, and the rule's
title as the registry states it - so the index cannot list a page that does
not exist or miss one that does.

BGLAB PAGES (DOCS/BGLAB-1, DG-BGLAB-1-A, -B). bglab is a tool, not a language,
so its masters live in a product folder of their own, ``docs/bglab/authoring/``,
and each renders one page of the bglab set ``shipped_docs.BGLAB_PAGES`` names -
nothing else. A page draws on bglab cases written to be shown, named
``tests/bglab/cases/doc_<name>/``::

    <!-- bglab-file {"case":"doc_<name>","file":"<grammar>.bg"} -->
    <!-- bglab-run {"case":"doc_<name>","outcome":"pass"} -->

``bglab-file`` shows one grammar, program or schema of the case whole, or one
``// snippet-doc:begin`` region of a grammar, after its file name. ``bglab-run`` shows the command
``case.json`` runs, as ``$ bglab ...``, and the output its goldens hold,
standard output then standard error. Its ``outcome`` - ``pass``,
``usage-error``, ``grammar-error`` or ``source-error`` - must be the case's
exit code, and the case may name no file outside itself, so the command runs
on what the page shows. ``from`` starts the output at the first line holding
that text and ``head`` keeps that many lines; each cut is marked ``...``.

A master below ``docs/bglab/authoring/starters/`` renders the page of one
starter, which its header names::

    <!-- snippet-doc {"output":"../../starters/<starter>.md",
                      "starter":"examples/bglab/<starter>"} -->

and uses the example directives on that starter alone: ``example-source``
names a grammar, program or schema and shows it whole, so the line numbers its
results state are the lines the reader sees; ``example-console`` names a
``results/`` text, with ``from`` and ``head`` as above; ``example-figure`` an
SVG it embeds or an HTML page it links. Every other directive is refused on a
bglab page.

THE FOR-AI FILES (DOCS/WEB-9). Any master may show one file of the set
``docs/authoring/for-ai/`` ships to a user's project, byte for byte::

    <!-- for-ai-file {"file":"AGENTS.md"} -->

A page that explains the files shows the one a user copies, not a second copy
of it that drifts: an edit to the file makes the page stale under ``--check``.
The file is fenced with ``~~~`` because it carries backtick fences of its own,
and a file holding a ``~~~`` line is refused rather than allowed to close the
fence early.
"""

from __future__ import annotations

import argparse
import json
import os
import pathlib
import re
import sys
import tempfile


ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "benchmarks"))
import generate_content  # noqa: E402  (needs the path above)

MASTER_GLOB = "*/authoring/*_master.md"
EXAMPLE_MASTER_GLOB = "*/authoring/examples/*/*_master.md"
BENCHMARK_MASTER_GLOB = "*/authoring/benchmarks/*/*_master.md"
BOOK_MASTER_GLOB = "*/authoring/by_example/*/*_master.md"
ERROR_MASTER_GLOB = "*/authoring/errors/*_master.md"
HEADER_RE = re.compile(r"^<!-- snippet-doc (?P<json>\{.*\}) -->$")
DIRECTIVE_RE = re.compile(r"^<!-- snippet (?P<json>\{.*\}) -->$")
EXAMPLE_DIRECTIVE_RE = re.compile(
    r"^<!-- example-(?P<kind>source|console|figure) (?P<json>\{.*\}) -->$"
)
BENCHMARK_DIRECTIVE_RE = re.compile(
    r"^<!-- benchmark-(?P<kind>source|table|figure|provenance) "
    r"(?P<json>\{.*\}) -->$"
)
CASE_DIRECTIVE_RE = re.compile(
    r"^<!-- case-(?P<kind>source|output|args|stdin) (?P<json>\{.*\}) -->$"
)
# The book's cases are named for it (DG-WEB-11-B, B1), so a page can draw
# only on a program written to be one.
BOOK_CASE_PREFIX = "rbe_"
# DOCS/AIEVAL-1B: `<language>_ai_essentials_master.md` shows the book's
# programs too, so the file an agent reads whole holds whole programs.
ESSENTIALS_MASTER_SUFFIX = "_ai_essentials_master.md"
# An Activity's solution (DG-WEB-14-A): a case named for the page's own,
# `<case>_activity` or `<case>_activity_<step>`, bound and never shown.
ACTIVITY_DIRECTIVE_RE = re.compile(r"^<!-- activity (?P<json>\{.*\}) -->$")
ACTIVITY_SUFFIX = "_activity"
ACTIVITY_HEADING = "## Activity"
# Every activity case the current run bound; `run` refuses one left unbound.
_BOUND_ACTIVITIES: set[pathlib.Path] = set()
CASE_DIAGNOSTIC_RE = re.compile(r"^<!-- case-diagnostic (?P<json>\{.*\}) -->$")
ERROR_INDEX_RE = re.compile(r"^<!-- error-index (?P<json>\{.*\}) -->$")
# DG-DIAG-CODE-B: one capital letter per language and four digits.
DIAGNOSTIC_CODE_RE = re.compile(r"[A-Z]\d{4}")
FOR_AI_DIRECTIVE_RE = re.compile(r"^<!-- for-ai-file (?P<json>\{.*\}) -->$")
FOR_AI_ROOT = ROOT / "docs" / "authoring" / "for-ai"
TILDE_FENCE_RE = re.compile(r"^\s*~~~", re.MULTILINE)
# A benchmark lane's fence, by its source's suffix.
BENCHMARK_FENCE = {".bu": ("buchar", "#"), ".cpp": ("cpp", "//"),
                   ".py": ("python", "#")}
FIGURE_LINK_TEXT = {
    ".html": "Open the page",
    ".pdf": "Open the PDF",
}
OUTCOMES = {
    "frontend-pass",
    "compile-pass",
    "compile-error",
    "runtime-error",
}
LANGUAGE_BY_SUFFIX = {
    ".bas": ("bubas", "basic", "REM"),
    ".bu": ("buchar", "buchar", "#"),
    ".pas": ("pascalli", "pascal", "//"),
}
GENERATED_NOTICE = (
    "<!-- Generated file. Do not edit directly. -->\n"
)
# bglab's pages (DOCS/BGLAB-1). A case a page may cite is named for it, as the
# book's are (DG-BGLAB-1-B), and a run states the outcome its case exits with.
BGLAB_DIRECTIVE_RE = re.compile(
    r"^<!-- bglab-(?P<kind>file|run) (?P<json>\{.*\}) -->$"
)
BGLAB_CASE_PREFIX = "doc_"
BGLAB_OUTCOMES = {"pass": 0, "usage-error": 2, "grammar-error": 3,
                  "source-error": 4}
BGLAB_FENCE = {".bg": "bg", ".txt": "text", ".json": "json"}


class RenderError(RuntimeError):
    """A master or referenced harness case violates the rendering contract."""


def _inside(path: pathlib.Path, parent: pathlib.Path) -> bool:
    try:
        path.relative_to(parent)
        return True
    except ValueError:
        return False


def _json(match: re.Match[str], path: pathlib.Path, line: int) -> dict[str, str]:
    try:
        value = json.loads(match.group("json"))
    except json.JSONDecodeError as error:
        raise RenderError(f"{path}:{line}: invalid JSON: {error}") from error
    if not isinstance(value, dict) or not all(
        isinstance(key, str) and isinstance(item, str)
        for key, item in value.items()
    ):
        raise RenderError(f"{path}:{line}: directive must be a string map")
    return value


def _case_outcome(source: pathlib.Path) -> str:
    case = source.parent
    relative = source.relative_to(ROOT).as_posix()
    if "/cases/frontend/" in f"/{relative}":
        if any((case / marker).exists() for marker in (
            "expect.error", "expect_error", "expected.diagnostics.txt"
        )):
            raise RenderError(
                f"{relative}: frontend error cases cannot supply guide snippets"
            )
        return "frontend-pass"
    if "/cases/compile/" not in f"/{relative}":
        raise RenderError(
            f"{relative}: source is not an active frontend or compile case"
        )
    if (case / "expect_runtime_error").exists():
        if not (case / "expected.runtime_error.txt").is_file():
            raise RenderError(
                f"{relative}: runtime-error case has no expected.runtime_error.txt"
            )
        return "runtime-error"
    if ((case / "expect_error").exists()
            or (case / "expected.error.txt").exists()):
        if not (case / "expected.error.txt").is_file():
            raise RenderError(
                f"{relative}: compile-error case has no expected.error.txt"
            )
        return "compile-error"
    return "compile-pass"


def _source_language(source: pathlib.Path) -> tuple[str, str, str]:
    config = LANGUAGE_BY_SUFFIX.get(source.suffix)
    if config is None:
        relative = source.relative_to(ROOT).as_posix()
        raise RenderError(f"{relative}: unsupported snippet source suffix")
    language, fence, comment = config
    expected = ROOT / "tests" / language
    if not _inside(source, expected):
        relative = source.relative_to(ROOT).as_posix()
        raise RenderError(
            f"{relative}: {source.suffix} is not below tests/{language}/"
        )
    return language, fence, comment


def _strip_banner(lines: list[str], comment: str) -> list[str]:
    """Drop the repository file banner from the top of a case source.

    A guide serves a reader with no access to this repository (LA7), and the
    banner is addressed to someone who has one: a path into this tree, a
    copyright line and two SPDX tags. Rendering it would put eight lines of
    repository bookkeeping at the top of every region-less snippet.

    The match is the whole seven-line shape rather than a leading-comment
    heuristic, so a case that opens with a comment of its own - which is
    often the lesson - is left exactly as written.
    """
    if len(lines) < 7:
        return lines
    rule = comment + " " + "=" * 45
    if not (lines[0] == rule
            and lines[1].startswith(comment + " File: ")
            and lines[2] == rule
            and lines[3] == comment + " This file is part of the Buchar and Bucle Project."
            and lines[4].startswith(comment + " SPDX-FileCopyrightText:")
            and lines[5].startswith(comment + " SPDX-License-Identifier:")
            and lines[6].startswith(comment + " ")):
        return lines
    rest = lines[7:]
    while rest and not rest[0].strip():
        rest.pop(0)
    return rest


def _region_text(source: pathlib.Path, lines: list[str], comment: str,
                 region: str) -> str:
    begin = f"{comment} snippet-doc:begin {region}"
    end = f"{comment} snippet-doc:end {region}"
    starts = [index for index, line in enumerate(lines) if line == begin]
    ends = [index for index, line in enumerate(lines) if line == end]
    if len(starts) != 1 or len(ends) != 1 or starts[0] >= ends[0]:
        relative = source.relative_to(ROOT).as_posix()
        raise RenderError(
            f"{relative}: region {region!r} needs one ordered begin/end pair"
        )
    return "\n".join(lines[starts[0] + 1:ends[0]]).rstrip("\n")


def _source_text(source: pathlib.Path, regions: list[str] | None,
                 comment: str | None = None) -> str:
    text = source.read_text(encoding="utf-8")
    if comment is None:
        _, _, comment = _source_language(source)
    lines = text.splitlines()
    if regions is None:
        return "\n".join(_strip_banner(text.splitlines(), comment)).rstrip("\n")
    return "\n".join(
        _region_text(source, lines, comment, region) for region in regions
    )


def _golden_lines(source: pathlib.Path) -> list[str]:
    golden = source.parent / "expected.error.txt"
    return golden.read_text(encoding="utf-8").splitlines()


def _located_diagnostics(source: pathlib.Path,
                         shown: pathlib.Path | None = None
                         ) -> list[tuple[int, int, str, re.Match[str]]]:
    """(golden line index, source line, code or "", match) per located error.

    In `shown`, the program or another source of its case, by default the
    program; the golden is the program's either way.
    """
    parts = (shown or source).relative_to(source.parent).parts
    # Anchored, so that `main.bu` is not found inside `domain.bu`.
    location = r"(?:^|[\\/])" + r"[\\/]".join(re.escape(part) for part in parts)
    pattern = re.compile(
        rf"{location}:(\d+):\d+: error(?:\[([A-Z]\d{{4}})\])?: "
    )
    return [
        (index, int(match.group(1)), match.group(2) or "", match)
        for index, line in enumerate(_golden_lines(source))
        if (match := pattern.search(line))
    ]


def _region_range(source: pathlib.Path, region: str) -> tuple[int, int]:
    """The 1-based source lines between a region's begin and end markers."""
    lines = source.read_text(encoding="utf-8").splitlines()
    _, _, comment = _source_language(source)
    begin = f"{comment} snippet-doc:begin {region}"
    end = f"{comment} snippet-doc:end {region}"
    return lines.index(begin) + 2, lines.index(end)


def _validate_region_diagnostic(source: pathlib.Path, region: str) -> None:
    start, finish = _region_range(source, region)
    if not any(start <= line <= finish
               for _, line, _, _ in _located_diagnostics(source)):
        relative = source.relative_to(ROOT).as_posix()
        raise RenderError(
            f"{relative}: region {region!r} has no source-located diagnostic"
        )


def _validate_diagnostic_code(source: pathlib.Path, region: str | None,
                              code: str, master: pathlib.Path,
                              line: int,
                              module: pathlib.Path | None = None) -> None:
    """The first located diagnostic in the shown code carries `code`."""
    if not DIAGNOSTIC_CODE_RE.fullmatch(code):
        raise RenderError(
            f"{master}:{line}: code {code!r} is not a letter and four digits"
        )
    start, finish = (_region_range(source, region) if region is not None
                     else (1, sys.maxsize))
    shown = [found for _, at, found, _ in _located_diagnostics(source, module)
             if start <= at <= finish]
    if not shown or shown[0] != code:
        relative = (module or source).relative_to(ROOT).as_posix()
        first = (shown[0] or "no code") if shown else "no located diagnostic"
        raise RenderError(
            f"{master}:{line}: {relative} reports {first} first, not {code}"
        )


def _render_snippet(data: dict[str, str], master: pathlib.Path,
                    line: int,
                    coded: dict[pathlib.Path, str] | None = None) -> str:
    """One snippet. `coded` collects each whole program shown with a code."""
    allowed = {"source", "outcome", "region", "regions", "code", "file"}
    unexpected = set(data) - allowed
    if unexpected or "source" not in data or "outcome" not in data:
        raise RenderError(
            f"{master}:{line}: snippet needs source/outcome and only supports "
            f"region/regions/code/file; unexpected={sorted(unexpected)}"
        )
    if "file" in data and ("region" in data or "regions" in data):
        raise RenderError(
            f"{master}:{line}: a snippet showing another file shows it whole"
        )
    if "code" in data and data["outcome"] != "compile-error":
        raise RenderError(
            f"{master}:{line}: only a compile-error snippet names a code"
        )
    if "region" in data and "regions" in data:
        raise RenderError(
            f"{master}:{line}: snippet cannot use both region and regions"
        )
    outcome = data["outcome"]
    if outcome not in OUTCOMES:
        raise RenderError(f"{master}:{line}: unknown outcome {outcome!r}")
    source = (ROOT / data["source"]).resolve()
    cases_root = ROOT / "tests"
    if not _inside(source, cases_root) or not source.is_file():
        raise RenderError(
            f"{master}:{line}: source must be an existing file below tests/"
        )
    language, fence, _ = _source_language(source)
    if source.name != f"main{source.suffix}":
        raise RenderError(
            f"{master}:{line}: source must name tests/{language}/.../"
            f"main{source.suffix}"
        )
    actual = _case_outcome(source)
    if outcome != actual:
        relative = source.relative_to(ROOT).as_posix()
        raise RenderError(
            f"{master}:{line}: {relative} is {actual}, not {outcome}"
        )
    regions = None
    if "region" in data:
        regions = [data["region"]]
    elif "regions" in data:
        regions = data["regions"].split()
        if len(regions) < 2:
            raise RenderError(
                f"{master}:{line}: regions needs at least two names"
            )
    module = (_case_file(source, data["file"], master, line)
              if "file" in data else None)
    code = (_source_text(module, None) if module is not None
            else _source_text(source, regions))
    if outcome == "compile-error" and regions:
        if len(regions) != 1:
            raise RenderError(
                f"{master}:{line}: compile-error supports one named region"
            )
        _validate_region_diagnostic(source, regions[0])
    if "code" in data:
        _validate_diagnostic_code(source, regions[0] if regions else None,
                                  data["code"], master, line, module)
        if regions is None and coded is not None:
            coded[module or source] = data["code"]
    if not code:
        raise RenderError(f"{master}:{line}: snippet is empty")
    return f"```{fence}\n{code}\n```"


def _case_file(source: pathlib.Path, name: str, master: pathlib.Path,
               line: int) -> pathlib.Path:
    """Another source of `source`'s case, named by its path inside the case."""
    module = (source.parent / name).resolve()
    if (not _inside(module, source.parent) or module == source
            or module.suffix != source.suffix or not module.is_file()):
        raise RenderError(
            f"{master}:{line}: {name!r} is not another {source.suffix} file "
            f"of {source.parent.name}/"
        )
    return module


def _render_case_diagnostic(data: dict[str, str],
                            coded: dict[pathlib.Path, str],
                            master: pathlib.Path, line: int) -> str:
    """The coded diagnostic a shown program's golden records, as a reader sees it."""
    if set(data) not in ({"source"}, {"source", "file"}):
        raise RenderError(
            f"{master}:{line}: case-diagnostic needs exactly ['source'], and "
            f"may name a 'file' beside it")
    source = (ROOT / data["source"]).resolve()
    shown_file = (_case_file(source, data["file"], master, line)
                  if "file" in data else source)
    relative = (shown_file.relative_to(ROOT).as_posix()
                if _inside(shown_file, ROOT) else data["source"])
    if shown_file not in coded:
        raise RenderError(
            f"{master}:{line}: case-diagnostic for {relative}, which no "
            f"snippet above it on this page shows whole with a code"
        )
    code = coded[shown_file]
    golden = _golden_lines(source)
    located = _located_diagnostics(source, shown_file)
    index, at, _, match = next(
        entry for entry in located if entry[2] == code)
    _, _, comment = _source_language(source)
    program = shown_file.read_text(encoding="utf-8").splitlines()
    shown = _strip_banner(program, comment)
    offset = len(program) - len(shown)
    if at <= offset:
        raise RenderError(
            f"{master}:{line}: {relative}'s {code} diagnostic is in the banner "
            f"the page does not show"
        )
    starts = {entry[0] for entry in located}
    # A message may name another line of the file - where a name was first
    # declared - and that line is counted in the file as shown too. One in the
    # banner is a line of no file the reader has, so it is refused.
    def shown_line(named: re.Match[str]) -> str:
        if int(named.group(1)) <= offset:
            raise RenderError(
                f"{master}:{line}: {relative}'s {code} diagnostic names "
                f"line {named.group(1)}, which the page does not show")
        return f"line {int(named.group(1)) - offset}"
    message = re.sub(r"\bline (\d+)\b", shown_line,
                     golden[index][match.end(1):])
    quoted = [shown_file.relative_to(source.parent).as_posix() + ":"
              + str(at - offset) + message]
    # The source line and the caret beneath it, when the golden has them.
    for after in range(index + 1, min(index + 3, len(golden))):
        if after in starts or not golden[after].strip():
            break
        quoted.append(golden[after])
    if len(quoted) > 1 and quoted[1] != program[at - 1]:
        raise RenderError(
            f"{master}:{line}: {relative}'s golden quotes line {at} as "
            f"{quoted[1]!r}, which is not the source line"
        )
    text = "\n".join(quoted)
    # A diagnostic is ASCII. A non-ASCII byte in a golden is a message the
    # console mangled on its way there, and a page would quote the mojibake.
    if not text.isascii():
        raise RenderError(
            f"{master}:{line}: {relative}'s diagnostic is not ASCII; the golden "
            f"holds a message the console mangled"
        )
    if "```" in text:
        raise RenderError(
            f"{master}:{line}: {relative}'s diagnostic holds a backtick fence"
        )
    return f"```text\n{text}\n```"


def _render_error_index(data: dict[str, str], master: pathlib.Path,
                        output: pathlib.Path, line: int) -> str:
    """A table of every code the language's registry marks documented."""
    if data:
        raise RenderError(f"{master}:{line}: error-index takes no fields")
    language = _master_language(master)
    registry = ROOT / "languages" / language / "diagnostics" / (
        f"{language}_diagnostics.json")
    if not registry.is_file():
        raise RenderError(
            f"{master}:{line}: {language} has no diagnostic registry")
    try:
        entries = json.loads(registry.read_text(encoding="utf-8"))["codes"]
    except (ValueError, KeyError, TypeError) as error:
        raise RenderError(f"{master}:{line}: unreadable registry: {error}")
    documented = sorted((entry["code"], entry["title"]) for entry in entries
                        if entry.get("documented") is True)
    if not documented:
        raise RenderError(
            f"{master}:{line}: the registry documents no code to index")
    errors_root = _authoring_root() / language / "errors"
    rows = ["| Code | What the compiler refused |", "| --- | --- |"]
    for code, title in documented:
        page_master = (_authoring_root() / language / "authoring" / "errors"
                       / f"{code}_master.md")
        if not page_master.is_file():
            raise RenderError(
                f"{master}:{line}: the registry documents {code}, which has "
                f"no {page_master.relative_to(ROOT).as_posix()}"
            )
        link = os.path.relpath(errors_root / f"{code}.md",
                               output.parent).replace(os.sep, "/")
        rows.append(f"| [{code}]({link}) | {title} |")
    return "\n".join(rows)


def _authoring_root() -> pathlib.Path:
    """`docs/languages/`, derived from `ROOT` when called rather than at import.

    The unit tests move the repository by patching `ROOT` alone, so a path
    fixed at import would still name the real tree and refuse every master
    they write.
    """
    return ROOT / "docs" / "languages"


def _master_language(master: pathlib.Path) -> str:
    """The language whose authoring tree holds `master`."""
    try:
        return master.resolve().relative_to(_authoring_root().resolve()).parts[0]
    except (ValueError, IndexError):
        raise RenderError(f"{master}: master is not below docs/languages/")


def _is_book_master(master: pathlib.Path) -> bool:
    relative = master.resolve().relative_to(_authoring_root().resolve()).parts
    return len(relative) > 2 and relative[1:3] == ("authoring", "by_example")


def _is_essentials_master(master: pathlib.Path) -> bool:
    """A language's essentials master, which may show book programs too."""
    relative = master.resolve().relative_to(_authoring_root().resolve()).parts
    return (len(relative) == 3 and relative[1] == "authoring"
            and relative[2] == f"{relative[0]}{ESSENTIALS_MASTER_SUFFIX}")


def _is_example_master(master: pathlib.Path) -> bool:
    relative = master.resolve().relative_to(_authoring_root().resolve()).parts
    return len(relative) > 2 and relative[1:3] == ("authoring", "examples")


def _is_error_master(master: pathlib.Path) -> bool:
    relative = master.resolve().relative_to(_authoring_root().resolve()).parts
    return len(relative) > 2 and relative[1:3] == ("authoring", "errors")


def _error_master_code(master: pathlib.Path, output: pathlib.Path,
                       errors_root: pathlib.Path, lines: list[str],
                       header_line: int) -> str:
    """The code an error page documents: its file name, its output, its title."""
    code = master.name.removesuffix("_master.md")
    if not DIAGNOSTIC_CODE_RE.fullmatch(code):
        raise RenderError(
            f"{master}: an error master is named <code>_master.md")
    if output != (errors_root / f"{code}.md").resolve():
        raise RenderError(
            f"{master}:{header_line}: an error page for {code} renders to "
            f"{(errors_root / f'{code}.md').relative_to(ROOT).as_posix()}"
        )
    title = next((text for text in lines if text.startswith("# ")), "")
    if not re.match(rf"# {code}\b", title):
        raise RenderError(f"{master}: the page's title must start with {code}")
    return code


def _example_program(value: str, master: pathlib.Path,
                     line: int) -> tuple[pathlib.Path, pathlib.Path]:
    """The example folder a header names, and the program inside it.

    An example lives at `examples/<language>/.../<name>/main.<suffix>`, and the
    language is the master's own: a BUCHAR page cannot describe a PASCALLI
    program, because its fences would be highlighted as the wrong language.
    """
    language = _master_language(master)
    folder = (ROOT / value).resolve()
    if not _inside(folder, ROOT / "examples" / language) or not folder.is_dir():
        raise RenderError(
            f"{master}:{line}: example must be an existing folder below "
            f"examples/{language}/"
        )
    programs = [
        folder / f"main{suffix}"
        for suffix, (owner, _, _) in LANGUAGE_BY_SUFFIX.items()
        if owner == language and (folder / f"main{suffix}").is_file()
    ]
    if len(programs) != 1:
        raise RenderError(
            f"{master}:{line}: {value} holds no main program for {language}"
        )
    return folder, programs[0]


def _example_file(folder: pathlib.Path, data: dict[str, str],
                  suffixes: set[str], master: pathlib.Path, line: int) -> pathlib.Path:
    """A file inside the header's example, of one of the accepted suffixes."""
    if "file" not in data:
        raise RenderError(f"{master}:{line}: directive needs file")
    path = (folder / data["file"]).resolve()
    if not _inside(path, folder):
        raise RenderError(
            f"{master}:{line}: {data['file']} is outside the example the "
            f"header names"
        )
    if path.suffix not in suffixes:
        raise RenderError(
            f"{master}:{line}: {data['file']} is not one of "
            f"{', '.join(sorted(suffixes))}"
        )
    if not path.is_file():
        raise RenderError(f"{master}:{line}: {data['file']} does not exist")
    return path


def _render_example(kind: str, data: dict[str, str], example: tuple[pathlib.Path, pathlib.Path],
                    output: pathlib.Path, figure: int,
                    master: pathlib.Path, line: int) -> str:
    folder, program = example
    allowed = {
        "source": {"file", "region", "regions"},
        "console": {"file"},
        "figure": {"file", "caption"},
    }[kind]
    unexpected = set(data) - allowed
    if unexpected:
        raise RenderError(
            f"{master}:{line}: example-{kind} supports only "
            f"{sorted(allowed)}; unexpected={sorted(unexpected)}"
        )

    if kind == "source":
        if "region" in data and "regions" in data:
            raise RenderError(
                f"{master}:{line}: example-source cannot use both region and regions"
            )
        regions = None
        if "region" in data:
            regions = [data["region"]]
        elif "regions" in data:
            regions = data["regions"].split()
        source = (_example_file(folder, data, {program.suffix}, master, line)
                  if "file" in data else program)
        _, fence, comment = LANGUAGE_BY_SUFFIX[program.suffix]
        code = _source_text(source, regions, comment)
        if not code:
            raise RenderError(f"{master}:{line}: example source is empty")
        return f"```{fence}\n{code}\n```"

    if kind == "console":
        path = _example_file(folder, data, {".txt"}, master, line)
        text = path.read_text(encoding="utf-8").rstrip("\n")
        if not text:
            raise RenderError(f"{master}:{line}: {data['file']} is empty")
        return f"```text\n{text}\n```"

    caption = data.get("caption", "").strip()
    if not caption:
        raise RenderError(f"{master}:{line}: example-figure needs a caption")
    if "[" in caption or "]" in caption:
        raise RenderError(
            f"{master}:{line}: a caption is image alt text and cannot hold brackets"
        )
    path = _example_file(folder, data, {".svg"} | set(FIGURE_LINK_TEXT), master, line)
    target = pathlib.PurePath(os.path.relpath(path, output.parent)).as_posix()
    if path.suffix == ".svg":
        return f"![{caption}]({target})\n\n*Figure {figure}.* {caption}"
    return (f"*Figure {figure}.* {caption} "
            f"[{FIGURE_LINK_TEXT[path.suffix]}]({target}).")


def _is_benchmark_master(master: pathlib.Path) -> bool:
    relative = master.resolve().relative_to(_authoring_root().resolve()).parts
    return len(relative) > 2 and relative[1:3] == ("authoring", "benchmarks")


def _benchmark(value: str, master: pathlib.Path, line: int) -> tuple[pathlib.Path, dict]:
    """The benchmark folder a header names, and its record.

    Refused: a folder that is not a benchmark, one with no record, and one
    whose content is not what its record draws now - a page quoting stale
    content would publish numbers no record holds.
    """
    folder = (ROOT / value).resolve()
    if (not _inside(folder, ROOT / "benchmarks") or not folder.is_dir()
            or not (folder / "run.py").is_file()):
        raise RenderError(
            f"{master}:{line}: benchmark must be an existing folder below "
            f"benchmarks/ holding a run.py"
        )
    try:
        record = generate_content.load_record(folder)
        expected = generate_content.expected(folder)
    except generate_content.ContentError as error:
        raise RenderError(f"{master}:{line}: {error}") from error
    _check_benchmark_content(folder, expected, master, line)
    return folder, record


def _check_benchmark_content(folder: pathlib.Path, expected: dict[str, str],
                             master: pathlib.Path, line: int) -> None:
    stale = generate_content.differences(folder, expected)
    if stale:
        raise RenderError(
            f"{master}:{line}: {stale[0]}; run python "
            f"benchmarks/generate_content.py"
        )


def _strip_python_banner(lines: list[str]) -> list[str]:
    """Drop a Python file's interpreter line and SPDX tags, as `_strip_banner`
    drops the repository banner from a source with block comments."""
    rest = list(lines)
    if rest and rest[0].startswith("#!"):
        rest.pop(0)
    while rest and rest[0].startswith("# SPDX-"):
        rest.pop(0)
    while rest and not rest[0].strip():
        rest.pop(0)
    return rest


def _without_comment_head(text: str) -> str:
    """A content fragment without its SPDX and generated-file comments."""
    lines = text.splitlines()
    while lines and (lines[0].startswith("<!--") or not lines[0].strip()):
        lines.pop(0)
    return "\n".join(lines).rstrip("\n")


def _content_file(folder: pathlib.Path, data: dict[str, str], suffix: str,
                  master: pathlib.Path, line: int) -> pathlib.Path:
    """A file in the benchmark's own `content/`, of the one accepted suffix."""
    if "file" not in data:
        raise RenderError(f"{master}:{line}: directive needs file")
    path = (folder / data["file"]).resolve()
    if not _inside(path, folder / "content"):
        raise RenderError(
            f"{master}:{line}: {data['file']} is outside the content/ of the "
            f"benchmark the header names"
        )
    if path.suffix != suffix:
        raise RenderError(f"{master}:{line}: {data['file']} is not a {suffix}")
    if not path.is_file():
        raise RenderError(f"{master}:{line}: {data['file']} does not exist")
    return path


def _render_benchmark(kind: str, data: dict[str, str],
                      benchmark: tuple[pathlib.Path, dict],
                      output: pathlib.Path, figure: int,
                      master: pathlib.Path, line: int) -> str:
    folder, record = benchmark
    allowed = {
        "source": {"lane"},
        "table": {"file"},
        "figure": {"file", "caption"},
        "provenance": set(),
    }[kind]
    unexpected = set(data) - allowed
    if unexpected:
        raise RenderError(
            f"{master}:{line}: benchmark-{kind} supports only "
            f"{sorted(allowed)}; unexpected={sorted(unexpected)}"
        )

    if kind == "source":
        lanes = {lane["name"]: lane for lane in record["lanes"]}
        if data.get("lane") not in lanes:
            raise RenderError(
                f"{master}:{line}: the record names no lane "
                f"{data.get('lane')!r}; it names {sorted(lanes)}"
            )
        # A solver benchmark's lanes are methods, not programs, and name none.
        named = lanes[data["lane"]].get("source")
        source = (folder / named).resolve() if named else folder
        if not _inside(source, folder) or source.suffix not in BENCHMARK_FENCE:
            raise RenderError(
                f"{master}:{line}: lane {data['lane']!r} has no source to show"
            )
        fence, comment = BENCHMARK_FENCE[source.suffix]
        lines = source.read_text(encoding="utf-8").splitlines()
        lines = (_strip_python_banner(lines) if source.suffix == ".py"
                 else _strip_banner(lines, comment))
        return f"```{fence}\n" + "\n".join(lines).rstrip("\n") + "\n```"

    if kind in ("table", "provenance"):
        path = (_content_file(folder, data, ".md", master, line)
                if kind == "table"
                else _content_file(folder, {"file": "content/provenance.md"},
                                   ".md", master, line))
        return _without_comment_head(path.read_text(encoding="utf-8"))

    caption = data.get("caption", "").strip()
    if not caption:
        raise RenderError(f"{master}:{line}: benchmark-figure needs a caption")
    if "[" in caption or "]" in caption:
        raise RenderError(
            f"{master}:{line}: a caption is image alt text and cannot hold brackets"
        )
    path = _content_file(folder, data, ".svg", master, line)
    target = pathlib.PurePath(os.path.relpath(path, output.parent)).as_posix()
    return f"![{caption}]({target})\n\n*Figure {figure}.* {caption}"


def _render_case(kind: str, data: dict[str, str], shown: set[pathlib.Path],
                 master: pathlib.Path, line: int) -> str:
    """A book page's program, or the output the harness compared it with."""
    allowed = ({"source"}, {"source", "file"}) if kind == "source" else ({"source"},)
    if set(data) not in allowed:
        raise RenderError(
            f"{master}:{line}: case-{kind} needs exactly ['source']"
            + (", and may name a 'file' beside it" if kind == "source" else ""))
    source = (ROOT / data["source"]).resolve()
    if not _inside(source, ROOT / "tests") or not source.is_file():
        raise RenderError(
            f"{master}:{line}: source must be an existing file below tests/"
        )
    language, fence, comment = _source_language(source)
    relative = source.relative_to(ROOT).as_posix()
    if (source.name != f"main{source.suffix}"
            or not source.parent.name.startswith(BOOK_CASE_PREFIX)):
        raise RenderError(
            f"{master}:{line}: {relative} is not a book case: the book draws on "
            f"tests/{language}/cases/compile/{BOOK_CASE_PREFIX}<...>/"
            f"main{source.suffix}"
        )
    if _is_activity_case(source):
        raise RenderError(
            f"{master}:{line}: {relative} solves an Activity; the page binds it "
            f"with an `activity` directive and does not show it"
        )
    outcome = _case_outcome(source)
    if outcome != "compile-pass":
        raise RenderError(
            f"{master}:{line}: {relative} is {outcome}; a book page shows a "
            f"whole compile-pass program"
        )
    if "file" in data:
        # A module the program imports from beside itself (DOCS/WEB-14).
        module = (source.parent / data["file"]).resolve()
        if (module.parent != source.parent or module == source
                or module.suffix != source.suffix or not module.is_file()):
            raise RenderError(
                f"{master}:{line}: {data['file']!r} is not another "
                f"{source.suffix} file of {source.parent.name}/"
            )
        code = "\n".join(_strip_banner(
            module.read_text(encoding="utf-8").splitlines(), comment
        )).rstrip("\n")
        if not code:
            raise RenderError(f"{master}:{line}: {data['file']} is empty")
        return f"```{fence}\n{code}\n```"
    if kind == "source":
        shown.add(source)
        code = "\n".join(_strip_banner(
            source.read_text(encoding="utf-8").splitlines(), comment
        )).rstrip("\n")
        if not code:
            raise RenderError(f"{master}:{line}: {relative} is empty")
        return f"```{fence}\n{code}\n```"
    if source not in shown:
        raise RenderError(
            f"{master}:{line}: case-{kind} for {relative}, which no "
            f"case-source above it on this page shows"
        )
    if kind == "args":
        return _render_case_args(source, relative, master, line)
    if kind == "stdin":
        stdin = source.parent / "stdin.txt"
        if not stdin.is_file():
            raise RenderError(f"{master}:{line}: {relative} has no stdin.txt")
        text = stdin.read_text(encoding="utf-8").replace("\r\n", "\n").rstrip("\n")
        if "```" in text:
            raise RenderError(
                f"{master}:{line}: {relative}'s stdin.txt holds a backtick fence"
            )
        return f"```text\n{text}\n```"
    stdout = source.parent / "expected.stdout.txt"
    if not stdout.is_file():
        raise RenderError(
            f"{master}:{line}: {relative} has no expected.stdout.txt, so the "
            f"harness compares no output a page could show"
        )
    text = stdout.read_text(encoding="utf-8").replace("\r\n", "\n").rstrip("\n")
    if "```" in text:
        raise RenderError(
            f"{master}:{line}: {relative}'s output holds a backtick fence"
        )
    return f"```text\n{text}\n```"


def _is_activity_case(source: pathlib.Path) -> bool:
    name = source.parent.name
    return name.startswith(BOOK_CASE_PREFIX) and (
        name.endswith(ACTIVITY_SUFFIX) or f"{ACTIVITY_SUFFIX}_" in name)


def _activity_cases() -> list[pathlib.Path]:
    """Every activity case in the tree, by its program."""
    return sorted(source for source in (ROOT / "tests").glob(
                      f"*/cases/compile/{BOOK_CASE_PREFIX}*/main.*")
                  if _is_activity_case(source))


def _bind_activity(data: dict[str, str], shown: set[pathlib.Path],
                   master: pathlib.Path, line: int) -> None:
    """Prove an Activity can be done, without showing how (DG-WEB-14-A).

    The case must be named for a program the page showed, and must be an
    outcome the harness checks: a compile error, a runtime error, or a run
    whose output it compares. Nothing is rendered, so the page keeps the
    exercise and the harness keeps the answer.
    """
    if set(data) != {"source"}:
        raise RenderError(f"{master}:{line}: activity needs exactly ['source']")
    source = (ROOT / data["source"]).resolve()
    if not _inside(source, ROOT / "tests") or not source.is_file():
        raise RenderError(
            f"{master}:{line}: source must be an existing file below tests/")
    relative = source.relative_to(ROOT).as_posix()
    owners = {shown_source.parent.name for shown_source in shown}
    name = source.parent.name
    if not any(name == owner + ACTIVITY_SUFFIX
               or name.startswith(owner + ACTIVITY_SUFFIX + "_")
               for owner in owners):
        raise RenderError(
            f"{master}:{line}: {relative} is not named for a program this page "
            f"shows: an Activity's case is <case>{ACTIVITY_SUFFIX} or "
            f"<case>{ACTIVITY_SUFFIX}_<step>"
        )
    if (_case_outcome(source) == "compile-pass"
            and not (source.parent / "expected.stdout.txt").is_file()):
        raise RenderError(
            f"{master}:{line}: {relative} has no expected.stdout.txt, so the "
            f"harness compares nothing the Activity asked for"
        )
    if source in _BOUND_ACTIVITIES:
        raise RenderError(f"{master}:{line}: {relative} is already bound")
    _BOUND_ACTIVITIES.add(source)


def _render_case_args(source: pathlib.Path, relative: str,
                      master: pathlib.Path, line: int) -> str:
    """The `buchar run` command that passes a case's `args.json`."""
    path = source.parent / "args.json"
    if not path.is_file():
        raise RenderError(f"{master}:{line}: {relative} has no args.json")
    try:
        args = json.loads(path.read_text(encoding="utf-8"))
    except json.JSONDecodeError as error:
        raise RenderError(f"{master}:{line}: {relative}'s args.json: {error}")
    if (not isinstance(args, list) or not args
            or not all(isinstance(a, str) for a in args)):
        raise RenderError(
            f"{master}:{line}: {relative}'s args.json is not a non-empty "
            f"list of strings"
        )
    words = []
    for arg in args:
        # Quoting that every shell the reader may use agrees on: an argument
        # with a double quote or a line break has no such spelling.
        if '"' in arg or "\n" in arg:
            raise RenderError(
                f"{master}:{line}: {relative}: argument {arg!r} has no "
                f"portable spelling on a command line"
            )
        words.append(f'"{arg}"' if not arg or any(c.isspace() for c in arg)
                     else arg)
    return ("```powershell\nbuchar run " + source.name + " -- "
            + " ".join(words) + "\n```")


def _render_for_ai_file(data: dict[str, str], master: pathlib.Path,
                        line: int, root: pathlib.Path = FOR_AI_ROOT) -> str:
    """One file of the for-ai set, verbatim, in a fence nothing inside closes."""
    if set(data) != {"file"}:
        raise RenderError(f"{master}:{line}: for-ai-file needs exactly ['file']")
    path = (root / data["file"]).resolve()
    if path.parent != root.resolve() or not path.is_file():
        raise RenderError(
            f"{master}:{line}: {data['file']} is not a file of "
            f"{FOR_AI_ROOT.relative_to(ROOT).as_posix()}/"
        )
    text = path.read_text(encoding="utf-8")
    if TILDE_FENCE_RE.search(text):
        raise RenderError(
            f"{master}:{line}: {data['file']} holds a '~~~' line, which would "
            f"close the fence that shows it"
        )
    return "~~~markdown\n" + text.rstrip("\n") + "\n~~~"


def render_master(master: pathlib.Path) -> tuple[pathlib.Path, str]:
    if _is_bglab_master(master):
        return render_bglab_master(master)
    text = master.read_text(encoding="utf-8")
    lines = text.splitlines()
    headers = [
        (line_number, header)
        for line_number, line in enumerate(lines, 1)
        if (header := HEADER_RE.fullmatch(line))
    ]
    if len(headers) != 1:
        raise RenderError(f"{master}: expected exactly one snippet-doc header")
    header_line, header_match = headers[0]
    header = _json(header_match, master, header_line)
    example_master = _is_example_master(master)
    benchmark_master = _is_benchmark_master(master)
    expected = {"output", "example"} if example_master else {"output"}
    if benchmark_master and "benchmark" in header:
        expected = {"output", "benchmark"}
    if set(header) != expected:
        raise RenderError(
            f"{master}:{header_line}: header needs exactly {sorted(expected)}"
        )
    output = (master.parent / header["output"]).resolve()
    docs_root = _authoring_root()
    if not _inside(output, docs_root) or output == master:
        raise RenderError(f"{master}:{header_line}: output must stay under docs/languages")
    examples_root = docs_root / _master_language(master) / "examples"
    if _inside(output, examples_root) != example_master:
        raise RenderError(
            f"{master}:{header_line}: an example page, and only an example "
            f"page, renders below {examples_root.relative_to(ROOT).as_posix()}/"
        )
    book_master = _is_book_master(master)
    book_root = docs_root / _master_language(master) / "by_example"
    if _inside(output, book_root) != book_master:
        raise RenderError(
            f"{master}:{header_line}: a book page, and only a book page, "
            f"renders below {book_root.relative_to(ROOT).as_posix()}/"
        )
    benchmarks_root = docs_root / _master_language(master) / "benchmarks"
    if _inside(output, benchmarks_root) != benchmark_master:
        raise RenderError(
            f"{master}:{header_line}: a benchmark page, and only a benchmark "
            f"page, renders below {benchmarks_root.relative_to(ROOT).as_posix()}/"
        )
    error_master = _is_error_master(master)
    errors_root = docs_root / _master_language(master) / "errors"
    if _inside(output, errors_root) != error_master:
        raise RenderError(
            f"{master}:{header_line}: an error page, and only an error page, "
            f"renders below {errors_root.relative_to(ROOT).as_posix()}/"
        )
    page_code = (_error_master_code(master, output, errors_root, lines,
                                    header_line)
                 if error_master else None)
    example = (_example_program(header["example"], master, header_line)
               if example_master else None)
    benchmark = (_benchmark(header["benchmark"], master, header_line)
                 if "benchmark" in header else None)

    rendered: list[str] = []
    figures = 0
    shown: set[pathlib.Path] = set()
    coded: dict[pathlib.Path, str] = {}
    quoted = 0
    repairs = 0
    section = ""
    activities = 0
    drop_blank = False
    for line_number, line in enumerate(lines, 1):
        if line_number == header_line:
            continue
        if drop_blank:
            drop_blank = False
            if not line.strip():
                continue
        if line.startswith("## "):
            section = line
        activity = ACTIVITY_DIRECTIVE_RE.fullmatch(line)
        if activity:
            if not book_master or section != ACTIVITY_HEADING:
                raise RenderError(
                    f"{master}:{line_number}: an activity directive belongs "
                    f"under a book page's {ACTIVITY_HEADING!r}"
                )
            _bind_activity(_json(activity, master, line_number), shown,
                           master, line_number)
            activities += 1
            # It renders nothing, so it takes its blank line with it.
            drop_blank = bool(rendered) and not rendered[-1].strip()
            continue
        directive = DIRECTIVE_RE.fullmatch(line)
        if directive:
            data = _json(directive, master, line_number)
            rendered.append(_render_snippet(data, master, line_number, coded))
            if data.get("outcome") == "compile-pass":
                repairs += 1
            continue
        case_diagnostic = CASE_DIAGNOSTIC_RE.fullmatch(line)
        if case_diagnostic:
            rendered.append(_render_case_diagnostic(
                _json(case_diagnostic, master, line_number), coded, master,
                line_number
            ))
            quoted += 1
            continue
        error_index = ERROR_INDEX_RE.fullmatch(line)
        if error_index:
            if error_master or example_master or benchmark_master or book_master:
                raise RenderError(
                    f"{master}:{line_number}: error-index belongs to a page "
                    f"of its own, not to an error, example, benchmark or book "
                    f"page"
                )
            rendered.append(_render_error_index(
                _json(error_index, master, line_number), master, output,
                line_number
            ))
            continue
        case_directive = CASE_DIRECTIVE_RE.fullmatch(line)
        if case_directive:
            if not (book_master or _is_essentials_master(master)):
                raise RenderError(
                    f"{master}:{line_number}: case directives belong to a "
                    f"book page or a language's essentials"
                )
            rendered.append(_render_case(
                case_directive.group("kind"),
                _json(case_directive, master, line_number), shown, master,
                line_number
            ))
            continue
        for_ai_directive = FOR_AI_DIRECTIVE_RE.fullmatch(line)
        if for_ai_directive:
            rendered.append(_render_for_ai_file(
                _json(for_ai_directive, master, line_number), master,
                line_number
            ))
            continue
        benchmark_directive = BENCHMARK_DIRECTIVE_RE.fullmatch(line)
        if benchmark_directive:
            if benchmark is None:
                raise RenderError(
                    f"{master}:{line_number}: benchmark directives need a "
                    f"master whose header names a benchmark"
                )
            kind = benchmark_directive.group("kind")
            if kind == "figure":
                figures += 1
            rendered.append(_render_benchmark(
                kind, _json(benchmark_directive, master, line_number),
                benchmark, output, figures, master, line_number
            ))
            continue
        example_directive = EXAMPLE_DIRECTIVE_RE.fullmatch(line)
        if example_directive:
            if example is None:
                raise RenderError(
                    f"{master}:{line_number}: example directives need an "
                    f"example master"
                )
            kind = example_directive.group("kind")
            if kind == "figure":
                figures += 1
            rendered.append(_render_example(
                kind, _json(example_directive, master, line_number), example,
                output, figures, master, line_number
            ))
            continue
        rendered.append(line)
    if book_master and ACTIVITY_HEADING in lines and not activities:
        raise RenderError(
            f"{master}: its Activity is bound to no case; add "
            f"<!-- activity {{\"source\":...}} --> under {ACTIVITY_HEADING!r}"
        )
    if page_code is not None and (page_code not in coded.values()
                                  or not quoted or not repairs):
        raise RenderError(
            f"{master}: an error page shows a program reporting {page_code} "
            f"(a snippet with \"code\":\"{page_code}\"), its case-diagnostic, "
            f"and a compile-pass repair"
        )
    result = "\n".join(rendered).rstrip("\n") + "\n"
    if result.startswith("# "):
        first_newline = result.index("\n") + 1
        result = result[:first_newline] + "\n" + GENERATED_NOTICE + result[first_newline:]
    else:
        result = GENERATED_NOTICE + result
    return output, result


# --- bglab masters (DOCS/BGLAB-1, DG-BGLAB-1-A, -B) --------------------------


def _bglab_root() -> pathlib.Path:
    """`docs/bglab/authoring/`, derived from `ROOT` when called."""
    return ROOT / "docs" / "bglab" / "authoring"


def _bglab_cases_root() -> pathlib.Path:
    return ROOT / "tests" / "bglab" / "cases"


def _is_bglab_master(master: pathlib.Path) -> bool:
    return _inside(master.resolve(), _bglab_root().resolve())


def _bglab_pages() -> set[pathlib.Path]:
    """The bglab set's pages, which are the only pages a bglab master renders.

    Read from `shipped_docs.py` when called, so the unit tests' moved `ROOT`
    is honoured: the set is a list of repository-relative paths.
    """
    sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
    import shipped_docs  # noqa: E402  (beside this file)
    return {(ROOT / key).resolve() for key in shipped_docs.BGLAB_PAGES}


def _bglab_case(value: str, master: pathlib.Path, line: int) -> pathlib.Path:
    """A `doc_` case directory, written to be shown on a page."""
    if "/" in value or "\\" in value or not value.startswith(BGLAB_CASE_PREFIX):
        raise RenderError(
            f"{master}:{line}: a bglab page cites a case named "
            f"{BGLAB_CASE_PREFIX}<name> under tests/bglab/cases/, not {value!r}"
        )
    case = _bglab_cases_root() / value
    if not (case / "case.json").is_file():
        raise RenderError(f"{master}:{line}: {value} is not a bglab case")
    return case


def _bglab_case_json(case: pathlib.Path, master: pathlib.Path,
                     line: int) -> dict:
    try:
        data = json.loads((case / "case.json").read_text(encoding="utf-8"))
    except json.JSONDecodeError as error:
        raise RenderError(f"{master}:{line}: {case.name}/case.json: {error}") from error
    args = data.get("args")
    if not (isinstance(args, list) and all(isinstance(a, str) for a in args)
            and isinstance(data.get("exit"), int)):
        raise RenderError(
            f"{master}:{line}: {case.name}/case.json needs string args and "
            f"an integer exit")
    return data


def _bglab_shown_file(folder: pathlib.Path, name: str, master: pathlib.Path,
                      line: int, what: str) -> pathlib.Path:
    """A grammar, program or schema inside one case or starter, by name."""
    path = (folder / name).resolve()
    if not _inside(path, folder.resolve()):
        raise RenderError(f"{master}:{line}: {name} is outside the {what}")
    if path.suffix not in BGLAB_FENCE or path.name == "case.json" \
            or path.name.startswith("expected."):
        raise RenderError(
            f"{master}:{line}: {name} is not a grammar, program or schema "
            f"({', '.join(sorted(BGLAB_FENCE))})")
    if not path.is_file():
        raise RenderError(f"{master}:{line}: {name} does not exist")
    return path


def _bglab_file_text(path: pathlib.Path, data: dict[str, str],
                     master: pathlib.Path, line: int) -> str:
    """A file shown whole, or one region of a grammar."""
    text = path.read_text(encoding="utf-8")
    if "region" in data:
        if path.suffix != ".bg":
            raise RenderError(f"{master}:{line}: only a grammar has regions")
        code = _region_text(path, text.splitlines(), "//", data["region"])
    else:
        code = text.rstrip("\n")
    if not code.strip():
        raise RenderError(f"{master}:{line}: {path.name} is empty")
    # The name first: the command beside the file names it, and a reader
    # saves the file under it.
    return f"`{path.name}`:\n\n```{BGLAB_FENCE[path.suffix]}\n{code}\n```"


def _bglab_excerpt(text: str, data: dict[str, str], master: pathlib.Path,
                   line: int) -> str:
    """The output, from the first line holding `from`, at most `head` lines.

    Each cut is marked `...`, so a page never presents part of an output as
    the whole of it.
    """
    lines = text.rstrip("\n").split("\n")
    cut_before = cut_after = False
    if "from" in data:
        hits = [index for index, text_line in enumerate(lines)
                if data["from"] in text_line]
        if not hits:
            raise RenderError(
                f"{master}:{line}: the output has no line holding "
                f"{data['from']!r}")
        cut_before = hits[0] > 0
        lines = lines[hits[0]:]
    if "head" in data:
        if not data["head"].isdigit() or int(data["head"]) < 1:
            raise RenderError(f"{master}:{line}: head is a positive count")
        count = int(data["head"])
        cut_after = len(lines) > count
        lines = lines[:count]
    return "\n".join((["..."] if cut_before else []) + lines
                     + (["..."] if cut_after else []))


def _bglab_command(args: list[str]) -> str:
    shown = [arg if arg and not any(c in arg for c in " \"'") else
             '"' + arg.replace('"', '\\"') + '"' for arg in args]
    return "$ bglab " + " ".join(shown)


def _render_bglab(kind: str, data: dict[str, str], master: pathlib.Path,
                  line: int) -> str:
    allowed = {
        "file": {"case", "file", "region"},
        "run": {"case", "outcome", "from", "head"},
    }[kind]
    unexpected = set(data) - allowed
    if unexpected or "case" not in data:
        raise RenderError(
            f"{master}:{line}: bglab-{kind} needs case and supports only "
            f"{sorted(allowed)}; unexpected={sorted(unexpected)}")
    case = _bglab_case(data["case"], master, line)
    if kind == "file":
        if "file" not in data:
            raise RenderError(f"{master}:{line}: bglab-file needs file")
        return _bglab_file_text(
            _bglab_shown_file(case, data["file"], master, line, "case"),
            data, master, line)

    outcome = data.get("outcome")
    if outcome not in BGLAB_OUTCOMES:
        raise RenderError(
            f"{master}:{line}: bglab-run needs an outcome, one of "
            f"{', '.join(BGLAB_OUTCOMES)}")
    spec = _bglab_case_json(case, master, line)
    if spec["exit"] != BGLAB_OUTCOMES[outcome]:
        raise RenderError(
            f"{master}:{line}: {case.name} exits {spec['exit']}, which is not "
            f"the {outcome} the page declares")
    # The command must run on what the reader has: every argument that names
    # a file names one inside the case, never another case's.
    for arg in spec["args"]:
        if ".." in pathlib.PurePath(arg).parts or arg.startswith(("/", "\\")):
            raise RenderError(
                f"{master}:{line}: {case.name} runs on {arg}, outside itself")
    streams = []
    for name in ("expected.stdout.txt", "expected.stderr.txt"):
        golden = case / name
        if not golden.is_file():
            raise RenderError(f"{master}:{line}: {case.name} has no {name}")
        streams.append(golden.read_text(encoding="utf-8").replace("\r\n", "\n"))
    output = "".join(streams)
    body = _bglab_excerpt(output, data, master, line) if output.strip() else ""
    command = _bglab_command(spec["args"])
    return f"```text\n{command}\n{body}\n```" if body else f"```text\n{command}\n```"


def _bglab_starter(value: str, master: pathlib.Path,
                   line: int) -> pathlib.Path:
    folder = (ROOT / value).resolve()
    starters = (ROOT / "examples" / "bglab").resolve()
    if not _inside(folder, starters) or folder.parent != starters \
            or not any(folder.glob("*.bg")):
        raise RenderError(
            f"{master}:{line}: starter must be a folder of examples/bglab/ "
            f"holding a grammar")
    return folder


def _render_bglab_starter(kind: str, data: dict[str, str],
                          starter: pathlib.Path, output: pathlib.Path,
                          figure: int, master: pathlib.Path, line: int) -> str:
    allowed = {
        "source": {"file", "region"},
        "console": {"file", "from", "head"},
        "figure": {"file", "caption"},
    }[kind]
    unexpected = set(data) - allowed
    if unexpected or "file" not in data:
        raise RenderError(
            f"{master}:{line}: example-{kind} on a starter needs file and "
            f"supports only {sorted(allowed)}; unexpected={sorted(unexpected)}")
    if kind == "source":
        return _bglab_file_text(
            _bglab_shown_file(starter, data["file"], master, line, "starter"),
            data, master, line)
    results = starter / "results"
    if kind == "console":
        path = _example_file(results, {"file": data["file"].removeprefix("results/")},
                             {".txt"}, master, line) \
            if data["file"].startswith("results/") else None
        if path is None:
            raise RenderError(
                f"{master}:{line}: a starter's console is one of its results/")
        text = path.read_text(encoding="utf-8").replace("\r\n", "\n")
        if not text.strip():
            raise RenderError(f"{master}:{line}: {data['file']} is empty")
        return f"```text\n{_bglab_excerpt(text, data, master, line)}\n```"
    return _render_example("figure", data, (starter, starter / "input.txt"),
                           output, figure, master, line)


def render_bglab_master(master: pathlib.Path) -> tuple[pathlib.Path, str]:
    """One page of the bglab set (DG-BGLAB-1-A, -B)."""
    lines = master.read_text(encoding="utf-8").splitlines()
    headers = [(number, header) for number, text in enumerate(lines, 1)
               if (header := HEADER_RE.fullmatch(text))]
    if len(headers) != 1:
        raise RenderError(f"{master}: expected exactly one snippet-doc header")
    header_line, header_match = headers[0]
    header = _json(header_match, master, header_line)
    relative = master.resolve().relative_to(_bglab_root().resolve()).parts
    starter_master = len(relative) == 2 and relative[0] == "starters"
    if len(relative) != 1 and not starter_master:
        raise RenderError(
            f"{master}: a bglab master is authoring/<page>_master.md or "
            f"authoring/starters/<starter>_master.md")
    expected = {"output", "starter"} if starter_master else {"output"}
    if set(header) != expected:
        raise RenderError(
            f"{master}:{header_line}: header needs exactly {sorted(expected)}")
    output = (master.parent / header["output"]).resolve()
    if output not in _bglab_pages():
        raise RenderError(
            f"{master}:{header_line}: {header['output']} is not a page of the "
            f"bglab set in tests/docs/shipped_docs.py")
    starters_root = (ROOT / "docs" / "bglab" / "starters").resolve()
    if _inside(output, starters_root) != starter_master:
        raise RenderError(
            f"{master}:{header_line}: a starter page, and only a starter page, "
            f"renders below docs/bglab/starters/")
    starter = (_bglab_starter(header["starter"], master, header_line)
               if starter_master else None)
    if starter is not None and output.stem != starter.name:
        raise RenderError(
            f"{master}:{header_line}: the page of {starter.name} is "
            f"{starter.name}.md")

    rendered: list[str] = []
    figures = 0
    for number, text in enumerate(lines, 1):
        if number == header_line:
            continue
        bglab = BGLAB_DIRECTIVE_RE.fullmatch(text)
        if bglab:
            rendered.append(_render_bglab(bglab.group("kind"),
                                          _json(bglab, master, number),
                                          master, number))
            continue
        example = EXAMPLE_DIRECTIVE_RE.fullmatch(text)
        if example:
            if starter is None:
                raise RenderError(
                    f"{master}:{number}: example directives need a starter "
                    f"master")
            kind = example.group("kind")
            if kind == "figure":
                figures += 1
            rendered.append(_render_bglab_starter(
                kind, _json(example, master, number), starter, output,
                figures, master, number))
            continue
        if any(regex.fullmatch(text) for regex in (
                DIRECTIVE_RE, CASE_DIRECTIVE_RE, CASE_DIAGNOSTIC_RE,
                ERROR_INDEX_RE, ACTIVITY_DIRECTIVE_RE, BENCHMARK_DIRECTIVE_RE,
                FOR_AI_DIRECTIVE_RE)):
            raise RenderError(
                f"{master}:{number}: a bglab page draws only on bglab cases "
                f"and its starter")
        rendered.append(text)
    # The same page head as every other generated page: the notice, then the
    # master's licence comment and title.
    result = "\n".join(rendered).rstrip("\n") + "\n"
    if result.startswith("# "):
        first_newline = result.index("\n") + 1
        result = result[:first_newline] + "\n" + GENERATED_NOTICE + result[first_newline:]
    else:
        result = GENERATED_NOTICE + result
    return output, result


def masters() -> list[pathlib.Path]:
    authoring_root = _authoring_root()
    return (sorted(authoring_root.glob(MASTER_GLOB))
            + sorted(authoring_root.glob(EXAMPLE_MASTER_GLOB))
            + sorted(authoring_root.glob(BENCHMARK_MASTER_GLOB))
            + sorted(authoring_root.glob(BOOK_MASTER_GLOB))
            + sorted(authoring_root.glob(ERROR_MASTER_GLOB))
            + sorted(_bglab_root().glob("*_master.md"))
            + sorted(_bglab_root().glob("starters/*_master.md")))


def run(check: bool) -> int:
    failures: list[str] = []
    selected = masters()
    if not selected:
        print("ERROR: no snippet-document masters found", file=sys.stderr)
        return 1
    outputs: set[pathlib.Path] = set()
    _BOUND_ACTIVITIES.clear()
    for master in selected:
        try:
            output, rendered = render_master(master)
            if output in outputs:
                raise RenderError(f"{master}: another master already owns {output}")
            outputs.add(output)
            if check:
                if not output.is_file() or output.read_text(encoding="utf-8") != rendered:
                    failures.append(
                        f"{output.relative_to(ROOT)} is stale; run "
                        "python tests/docs/render_snippet_docs.py"
                    )
            else:
                output.parent.mkdir(parents=True, exist_ok=True)
                output.write_text(rendered, encoding="utf-8", newline="\n")
                print(f"wrote {output.relative_to(ROOT)}")
        except RenderError as error:
            failures.append(str(error))
    # The status pages (DG-UPDATE-42-B) render from the feature catalogues,
    # which cite the same cases, so one command and one --check cover both.
    import render_feature_status
    try:
        status_pages = render_feature_status.outputs()
    except render_feature_status.FeatureError as error:
        failures.append(str(error))
        status_pages = []
    for output, rendered in status_pages:
        if check:
            if not output.is_file() or output.read_text(encoding="utf-8") != rendered:
                failures.append(
                    f"{output.relative_to(ROOT)} is stale; run "
                    "python tests/docs/render_snippet_docs.py"
                )
        else:
            output.write_text(rendered, encoding="utf-8", newline="\n")
            print(f"wrote {output.relative_to(ROOT)}")
    # An Activity's case no page binds proves an exercise nobody is set.
    for source in _activity_cases():
        if source not in _BOUND_ACTIVITIES:
            failures.append(
                f"{source.parent.relative_to(ROOT).as_posix()} solves an "
                f"Activity no book page binds with an activity directive"
            )
    for failure in failures:
        print(f"ERROR: {failure}", file=sys.stderr)
    return 1 if failures else 0


def self_test() -> int:
    """Negative controls for the example and benchmark kinds, run rather than assumed.

    Each asserts that a defect is *refused*. A renderer that silently accepted
    a figure from another example, or an example as a harness snippet, would
    pass every real master and still be wrong.
    """
    master = _authoring_root() / "buchar" / "authoring" / "examples" / "basic" / "self_test_master.md"
    output = _authoring_root() / "buchar" / "examples" / "basic" / "self_test.md"
    hello = "examples/buchar/basic/01_hello"
    failures: list[str] = []

    def refused(label: str, action) -> None:
        try:
            action()
        except RenderError:
            return
        failures.append(f"not refused: {label}")

    def accepted(label: str, action) -> None:
        try:
            action()
        except RenderError as error:
            failures.append(f"refused: {label}: {error}")

    example = _example_program(hello, master, 1)
    render = lambda kind, data: _render_example(kind, data, example, output, 1, master, 1)

    accepted("the example's own source", lambda: render("source", {}))
    accepted("the example's own console", lambda: render("console", {"file": "results/main.console.txt"}))
    refused("a source of another language",
            lambda: render("source", {"file": "results/main.console.txt"}))
    refused("an example outside examples/buchar/",
            lambda: _example_program("tests/buchar", master, 1))
    refused("a folder with no main program",
            lambda: _example_program("examples/buchar/basic", master, 1))
    refused("a console file from another example",
            lambda: render("console", {"file": "../02_read_and_answer/results/main.console.txt"}))
    refused("a console file that does not exist",
            lambda: render("console", {"file": "results/absent.console.txt"}))
    refused("a figure with no caption",
            lambda: render("figure", {"file": "results/main.console.txt"}))
    refused("a figure that is not an SVG, film or PDF",
            lambda: render("figure", {"file": "results/main.console.txt", "caption": "text"}))
    refused("an unknown directive field",
            lambda: render("console", {"file": "results/main.console.txt", "lines": "1-2"}))
    refused("an example as a harness snippet",
            lambda: _render_snippet({"source": f"{hello}/main.bu",
                                     "outcome": "compile-pass"}, master, 1))

    # The benchmark kind. heat2d is recorded and the controls read it; only the
    # control for a benchmark with no record writes, a transient folder,
    # because every benchmark in the tree is recorded.
    bench_master = (_authoring_root() / "buchar" / "authoring" / "benchmarks"
                    / "cross_language" / "self_test_master.md")
    bench_output = (_authoring_root() / "buchar" / "benchmarks"
                    / "cross_language" / "self_test.md")
    heat = "benchmarks/cross_language/heat2d"
    folder = ROOT / heat
    try:
        bench = _benchmark(heat, bench_master, 1)
    except RenderError as error:
        failures.append(f"refused: the recorded heat2d benchmark: {error}")
        bench = None
    if bench is not None:
        draw = lambda kind, data: _render_benchmark(
            kind, data, bench, bench_output, 1, bench_master, 1)
        accepted("a recorded lane's source", lambda: draw("source", {"lane": "BUCHAR"}))
        accepted("the record's table", lambda: draw("table", {"file": "content/results.md"}))
        accepted("the record's provenance", lambda: draw("provenance", {}))
        accepted("the record's figure",
                 lambda: draw("figure", {"file": "content/ratio.svg", "caption": "c"}))
        refused("an unknown lane", lambda: draw("source", {"lane": "Fortran"}))
        refused("a figure from another benchmark",
                lambda: draw("figure", {"file": "../nbody/content/ratio.svg",
                                        "caption": "c"}))
        refused("a table outside content/",
                lambda: draw("table", {"file": "README.md"}))
        refused("a figure that is not an SVG",
                lambda: draw("figure", {"file": "content/results.md", "caption": "c"}))
        refused("an unknown directive field",
                lambda: draw("provenance", {"machine": "other"}))
        stale = generate_content.expected(folder)
        stale["results.md"] += "a number no record holds\n"
        refused("stale content",
                lambda: _check_benchmark_content(folder, stale, bench_master, 1))
    with tempfile.TemporaryDirectory(dir=ROOT / "benchmarks" / "buchar",
                                     prefix="self-test-") as unrecorded:
        (pathlib.Path(unrecorded) / "run.py").write_text("", encoding="utf-8")
        refused("a benchmark with no record",
                lambda: _benchmark(pathlib.Path(unrecorded).relative_to(ROOT)
                                   .as_posix(), bench_master, 1))
    accepted("the recorded solver benchmark",
             lambda: _benchmark("benchmarks/buchar/linear_solve", bench_master, 1))
    refused("a folder that is not a benchmark",
            lambda: _benchmark("benchmarks/cross_language", bench_master, 1))

    # The book kind (DOCS/WEB-11).
    book_master = (_authoring_root() / "buchar" / "authoring" / "by_example"
                   / "01_self_test" / "01_self_test_master.md")
    hello = "tests/buchar/cases/compile/rbe_01_hello_world/main.bu"
    seen: set[pathlib.Path] = set()
    case = lambda kind, data: _render_case(kind, data, seen, book_master, 1)
    refused("a book page's output before its program",
            lambda: case("output", {"source": hello}))
    accepted("a book case's program", lambda: case("source", {"source": hello}))
    accepted("a shown book case's output",
             lambda: case("output", {"source": hello}))
    refused("a case not written for the book",
            lambda: case("source", {"source": "tests/buchar/cases/compile/"
                                    "guide_string_order_good/main.bu"}))
    refused("a compile-error case as a book program",
            lambda: case("source", {"source": "tests/buchar/cases/compile/"
                                    "rbe_11_dimension_mismatch_bad/main.bu"}))
    refused("an unknown directive field",
            lambda: case("source", {"source": hello, "region": "x"}))
    refused("standard input for a case that reads none",
            lambda: case("stdin", {"source": hello}))
    refused("arguments for a case started without any",
            lambda: case("args", {"source": hello}))
    reads = "tests/buchar/cases/compile/rbe_19_standard_input/main.bu"
    takes = "tests/buchar/cases/compile/rbe_19_arguments/main.bu"
    refused("standard input before the program is shown",
            lambda: case("stdin", {"source": reads}))
    case("source", {"source": reads})
    case("source", {"source": takes})
    accepted("a shown case's standard input",
             lambda: case("stdin", {"source": reads}))
    accepted("a shown case's arguments, as a command",
             lambda: case("args", {"source": takes}))

    # A module beside the program, and an Activity's binding (DOCS/WEB-14).
    own = "tests/buchar/cases/compile/rbe_15_own_module/main.bu"
    solved = "tests/buchar/cases/compile/rbe_15_own_module_activity/main.bu"
    module_seen: set[pathlib.Path] = set()
    accepted("a module beside the program",
             lambda: _render_case("source", {"source": own,
                                             "file": "geometry.bu"},
                                  module_seen, book_master, 1))
    refused("a file outside the case",
            lambda: _render_case("source", {"source": own,
                                            "file": "../rbe_01_hello_world/main.bu"},
                                 module_seen, book_master, 1))
    refused("the program itself as its module",
            lambda: _render_case("source", {"source": own, "file": "main.bu"},
                                 module_seen, book_master, 1))
    refused("a file on case-output",
            lambda: _render_case("output", {"source": own,
                                            "file": "geometry.bu"},
                                 module_seen, book_master, 1))
    refused("an Activity's solution shown as a program",
            lambda: _render_case("source", {"source": solved},
                                 module_seen, book_master, 1))
    bound = set(_BOUND_ACTIVITIES)
    try:
        refused("an Activity bound before its page's program is shown",
                lambda: _bind_activity({"source": solved}, module_seen,
                                       book_master, 1))
        _render_case("source", {"source": own}, module_seen, book_master, 1)
        _BOUND_ACTIVITIES.discard((ROOT / solved).resolve())
        accepted("an Activity named for the page's program",
                 lambda: _bind_activity({"source": solved}, module_seen,
                                        book_master, 1))
        refused("an Activity bound twice",
                lambda: _bind_activity({"source": solved}, module_seen,
                                       book_master, 1))
        refused("an Activity named for another page's program",
                lambda: _bind_activity({"source": "tests/buchar/cases/compile/"
                                        "rbe_01_hello_world/main.bu"},
                                       module_seen, book_master, 1))
    finally:
        _BOUND_ACTIVITIES.clear()
        _BOUND_ACTIVITIES.update(bound)

    # The error kind (DOCS/WEB-13), against a pitfall case whose golden
    # reports B0023 and its repair.
    error_master = (_authoring_root() / "buchar" / "authoring" / "errors"
                    / "B0023_master.md")
    bad = "tests/buchar/cases/compile/guide_diag_dimension_bad/main.bu"
    good = "tests/buchar/cases/compile/guide_diag_dimension_good/main.bu"
    coded: dict[pathlib.Path, str] = {}
    snippet = lambda data: _render_snippet(data, error_master, 1, coded)
    diagnostic = lambda: _render_case_diagnostic({"source": bad}, coded,
                                                 error_master, 1)
    refused("a diagnostic before its program is shown", diagnostic)
    refused("a code the golden does not report first",
            lambda: snippet({"source": bad, "outcome": "compile-error",
                             "code": "B0016"}))
    refused("a code on a compile-pass snippet",
            lambda: snippet({"source": good, "outcome": "compile-pass",
                             "code": "B0023"}))
    refused("a code that is not a letter and four digits",
            lambda: snippet({"source": bad, "outcome": "compile-error",
                             "code": "E23"}))
    accepted("the code the golden reports",
             lambda: snippet({"source": bad, "outcome": "compile-error",
                              "code": "B0023"}))
    try:
        quoted = diagnostic()
    except RenderError as error:
        failures.append(f"refused: a shown program's diagnostic: {error}")
    else:
        # Line 14 of the case is line 6 of the program the page shows.
        if "\nmain.bu:6:25: error[B0023]: " not in quoted:
            failures.append("the diagnostic is not located in the shown program")
    refused("an unknown case-diagnostic field",
            lambda: _render_case_diagnostic({"source": bad, "code": "B0023"},
                                            coded, error_master, 1))

    # A line the message names is counted as shown too (DOCS/WEB-15): the
    # golden says 'declared at line 10', line 2 of the program on the page.
    hidden = "tests/buchar/cases/compile/err_b0069_bad/main.bu"
    try:
        snippet({"source": hidden, "outcome": "compile-error",
                 "code": "B0069"})
        named = _render_case_diagnostic({"source": hidden}, coded,
                                        error_master, 1)
    except RenderError as error:
        failures.append(f"refused: a diagnostic naming a line: {error}")
    else:
        if "declared at line 2;" not in named:
            failures.append("a line the message names is not counted as "
                            f"shown: {named.splitlines()[1]!r}")

    # A message the console mangled is not quoted (DOCS/WEB-15). No real
    # golden is relied on to stay mangled, so a transient case holds an em
    # dash as cp1252 mojibake. Its folder is below tests/buchar/ but outside
    # tests/buchar/cases/, where no harness run discovers it.
    with tempfile.TemporaryDirectory(dir=ROOT / "tests" / "buchar",
                                     prefix="self-test-") as transient:
        case_dir = pathlib.Path(transient) / "cases" / "compile" / "mangled"
        case_dir.mkdir(parents=True)
        statement = "var v: view[int, 2] = view[int, 0..1](l);"
        (case_dir / "main.bu").write_text(
            "var l: list[int] = list[int](1, 2, 3);\n" + statement + "\n",
            encoding="utf-8")
        (case_dir / "expect_error").write_text("", encoding="utf-8")
        (case_dir / "expected.error.txt").write_text(
            "main.bu:2:39: error[B0042]: a view can only slice an 'array' "
            "â€” a list has no dense strided layout\n"
            + statement + "\n" + "-" * 38 + "^\n", encoding="utf-8")
        mangled = (case_dir / "main.bu").relative_to(ROOT).as_posix()
        accepted("a program whose golden is mangled, shown",
                 lambda: snippet({"source": mangled, "outcome": "compile-error",
                                  "code": "B0042"}))
        refused("its mangled diagnostic quoted",
                lambda: _render_case_diagnostic({"source": mangled}, coded,
                                                error_master, 1))

    # A module of the case, and a rule it breaks where it is declared
    # (DOCS/WEB-15): the golden reports B0080 in geometry/shapes.bu alone.
    declared = "tests/buchar/cases/compile/t1055_module_path_declaration_mismatch/main.bu"
    module = {"source": declared, "outcome": "compile-error",
              "file": "geometry/shapes.bu"}
    module_diagnostic = lambda: _render_case_diagnostic(
        {"source": declared, "file": "geometry/shapes.bu"}, coded,
        error_master, 1)
    refused("a code the program itself does not report",
            lambda: snippet({"source": declared, "outcome": "compile-error",
                             "code": "B0080"}))
    refused("a module's diagnostic before the module is shown with a code",
            module_diagnostic)
    accepted("a module shown without a code", lambda: snippet(module))
    refused("a module's diagnostic after it is shown without one",
            module_diagnostic)
    refused("a file outside the case",
            lambda: snippet({**module, "file": "../t1317_private_name_not_in_scope/tally.bu"}))
    refused("the program itself as its module",
            lambda: snippet({**module, "file": "main.bu"}))
    refused("a region of another file",
            lambda: snippet({**module, "region": "x"}))
    accepted("the code a module reports",
             lambda: snippet({**module, "code": "B0080"}))
    try:
        quoted = module_diagnostic()
    except RenderError as error:
        failures.append(f"refused: a module's diagnostic: {error}")
    else:
        # Line 9 of the module is line 1 of the module the page shows.
        if not quoted.startswith("```text\ngeometry/shapes.bu:1:8: error[B0080]: "):
            failures.append("a module's diagnostic is not located in the module "
                            f"as shown: {quoted.splitlines()[1]!r}")

    # The for-ai kind (DOCS/WEB-9).
    show = lambda data: _render_for_ai_file(data, master, 1)
    accepted("the AGENTS.md template", lambda: show({"file": "AGENTS.md"}))
    refused("a file outside the for-ai set",
            lambda: show({"file": "../../todo.md"}))
    refused("a for-ai file that does not exist",
            lambda: show({"file": "absent.md"}))
    refused("an unknown directive field",
            lambda: show({"file": "AGENTS.md", "lines": "1-2"}))
    with tempfile.TemporaryDirectory(prefix="for-ai-self-test-") as folder:
        (pathlib.Path(folder) / "tilde.md").write_text(
            "text\n~~~\nmore\n", encoding="utf-8")
        refused("a file holding a '~~~' line",
                lambda: _render_for_ai_file({"file": "tilde.md"}, master, 1,
                                            pathlib.Path(folder)))

    # The bglab kind (DOCS/BGLAB-1). The controls read real doc_ cases and a
    # real starter; none writes.
    bglab_master = _bglab_root() / "self_test_master.md"
    run_bglab = lambda data: _render_bglab("run", data, bglab_master, 1)
    file_bglab = lambda data: _render_bglab("file", data, bglab_master, 1)
    accepted("a doc_ case's run, at its outcome",
             lambda: run_bglab({"case": "doc_learn_hello", "outcome": "pass"}))
    accepted("a doc_ case's grammar",
             lambda: file_bglab({"case": "doc_learn_hello", "file": "hello.bg"}))
    refused("a run whose outcome is not the case's exit code",
            lambda: run_bglab({"case": "doc_learn_hello", "outcome": "source-error"}))
    refused("a run with no outcome",
            lambda: run_bglab({"case": "doc_learn_hello"}))
    refused("a case not written to be shown",
            lambda: run_bglab({"case": "calc_tree_text", "outcome": "pass"}))
    refused("a case that does not exist",
            lambda: run_bglab({"case": "doc_absent", "outcome": "pass"}))
    refused("a file outside its case",
            lambda: file_bglab({"case": "doc_learn_hello",
                                "file": "../doc_learn_greet/greet.bg"}))
    refused("a case's golden shown as a file",
            lambda: file_bglab({"case": "doc_learn_hello",
                                "file": "expected.stdout.txt"}))
    refused("an excerpt from a line the output does not hold",
            lambda: run_bglab({"case": "doc_learn_hello", "outcome": "pass",
                               "from": "no such line"}))
    refused("an unknown directive field",
            lambda: run_bglab({"case": "doc_learn_hello", "outcome": "pass",
                               "lines": "1-2"}))
    refused("a region of a program rather than a grammar",
            lambda: file_bglab({"case": "doc_learn_hello", "file": "hello.txt",
                                "region": "list"}))
    starter = _bglab_starter("examples/bglab/01_arithmetic", bglab_master, 1)
    starter_page = ROOT / "docs" / "bglab" / "starters" / "01_arithmetic.md"
    show = lambda kind, data: _render_bglab_starter(kind, data, starter,
                                                    starter_page, 1,
                                                    bglab_master, 1)
    accepted("a starter's grammar", lambda: show("source", {"file": "arithmetic.bg"}))
    accepted("a starter's result", lambda: show(
        "console", {"file": "results/arithmetic.parse.txt"}))
    refused("a starter's console outside results/",
            lambda: show("console", {"file": "input.txt"}))
    refused("another starter's grammar",
            lambda: show("source", {"file": "../02_statements/statements.bg"}))
    refused("a starter folder that is not one",
            lambda: _bglab_starter("examples/bglab", bglab_master, 1))

    for failure in failures:
        print(f"ERROR: {failure}", file=sys.stderr)
    if not failures:
        print("render_snippet_docs self-test: every control behaved")
    return 1 if failures else 0


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true",
                        help="report stale outputs without writing")
    parser.add_argument("--self-test", action="store_true",
                        help="run the example and benchmark kinds' negative controls")
    args = parser.parse_args()
    if args.self_test:
        return self_test()
    return run(args.check)


if __name__ == "__main__":
    raise SystemExit(main())
