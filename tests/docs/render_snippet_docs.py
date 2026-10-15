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

``case-args`` renders the case's ``args.json`` as the ``buchar run`` command
that passes those arguments; ``case-stdin`` renders its ``stdin.txt``. Each
refuses a case without the file, or one the page has not shown.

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


def _validate_region_diagnostic(source: pathlib.Path, region: str) -> None:
    lines = source.read_text(encoding="utf-8").splitlines()
    _, _, comment = _source_language(source)
    begin = f"{comment} snippet-doc:begin {region}"
    end = f"{comment} snippet-doc:end {region}"
    start = lines.index(begin) + 2
    finish = lines.index(end)
    golden = source.parent / "expected.error.txt"
    diagnostic_lines = {
        int(match.group(1))
        for line in golden.read_text(encoding="utf-8").splitlines()
        if (match := re.search(
            rf"{re.escape(source.name)}:(\d+):\d+: error(?:\[[A-Z]\d{{4}}\])?:",
            line
        ))
    }
    if not any(start <= line <= finish for line in diagnostic_lines):
        relative = source.relative_to(ROOT).as_posix()
        raise RenderError(
            f"{relative}: region {region!r} has no source-located diagnostic"
        )


def _render_snippet(data: dict[str, str], master: pathlib.Path,
                    line: int) -> str:
    allowed = {"source", "outcome", "region", "regions"}
    unexpected = set(data) - allowed
    if unexpected or "source" not in data or "outcome" not in data:
        raise RenderError(
            f"{master}:{line}: snippet needs source/outcome and only supports "
            f"region/regions; unexpected={sorted(unexpected)}"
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
    code = _source_text(source, regions)
    if outcome == "compile-error" and regions:
        if len(regions) != 1:
            raise RenderError(
                f"{master}:{line}: compile-error supports one named region"
            )
        _validate_region_diagnostic(source, regions[0])
    if not code:
        raise RenderError(f"{master}:{line}: snippet is empty")
    return f"```{fence}\n{code}\n```"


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


def _is_example_master(master: pathlib.Path) -> bool:
    relative = master.resolve().relative_to(_authoring_root().resolve()).parts
    return len(relative) > 2 and relative[1:3] == ("authoring", "examples")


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
    if set(data) != {"source"}:
        raise RenderError(f"{master}:{line}: case-{kind} needs exactly ['source']")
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
    outcome = _case_outcome(source)
    if outcome != "compile-pass":
        raise RenderError(
            f"{master}:{line}: {relative} is {outcome}; a book page shows a "
            f"whole compile-pass program"
        )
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
    example = (_example_program(header["example"], master, header_line)
               if example_master else None)
    benchmark = (_benchmark(header["benchmark"], master, header_line)
                 if "benchmark" in header else None)

    rendered: list[str] = []
    figures = 0
    shown: set[pathlib.Path] = set()
    for line_number, line in enumerate(lines, 1):
        if line_number == header_line:
            continue
        directive = DIRECTIVE_RE.fullmatch(line)
        if directive:
            rendered.append(_render_snippet(
                _json(directive, master, line_number), master, line_number
            ))
            continue
        case_directive = CASE_DIRECTIVE_RE.fullmatch(line)
        if case_directive:
            if not book_master:
                raise RenderError(
                    f"{master}:{line_number}: case directives belong to a "
                    f"book page"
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
            + sorted(authoring_root.glob(BOOK_MASTER_GLOB)))


def run(check: bool) -> int:
    failures: list[str] = []
    selected = masters()
    if not selected:
        print("ERROR: no snippet-document masters found", file=sys.stderr)
        return 1
    outputs: set[pathlib.Path] = set()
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
