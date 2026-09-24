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
"""

from __future__ import annotations

import argparse
import json
import pathlib
import re
import sys


ROOT = pathlib.Path(__file__).resolve().parents[2]
AUTHORING_ROOT = ROOT / "docs" / "languages"
MASTER_GLOB = "*/authoring/*_master.md"
HEADER_RE = re.compile(r"^<!-- snippet-doc (?P<json>\{.*\}) -->$")
DIRECTIVE_RE = re.compile(r"^<!-- snippet (?P<json>\{.*\}) -->$")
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


def _source_text(source: pathlib.Path, regions: list[str] | None) -> str:
    text = source.read_text(encoding="utf-8")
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
            rf"{re.escape(source.name)}:(\d+):\d+: error:", line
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


def render_master(master: pathlib.Path) -> tuple[pathlib.Path, str]:
    text = master.read_text(encoding="utf-8")
    lines = text.splitlines()
    headers: list[tuple[int, re.Match[str]]] = []
    rendered: list[str] = []
    for line_number, line in enumerate(lines, 1):
        header = HEADER_RE.fullmatch(line)
        if header:
            headers.append((line_number, header))
            continue
        directive = DIRECTIVE_RE.fullmatch(line)
        if directive:
            rendered.append(_render_snippet(
                _json(directive, master, line_number), master, line_number
            ))
        else:
            rendered.append(line)
    if len(headers) != 1:
        raise RenderError(f"{master}: expected exactly one snippet-doc header")
    header_line, header_match = headers[0]
    header = _json(header_match, master, header_line)
    if set(header) != {"output"}:
        raise RenderError(f"{master}:{header_line}: header needs only output")
    output = (master.parent / header["output"]).resolve()
    docs_root = ROOT / "docs" / "languages"
    if not _inside(output, docs_root) or output == master:
        raise RenderError(f"{master}:{header_line}: output must stay under docs/languages")
    result = "\n".join(rendered).rstrip("\n") + "\n"
    if result.startswith("# "):
        first_newline = result.index("\n") + 1
        result = result[:first_newline] + "\n" + GENERATED_NOTICE + result[first_newline:]
    else:
        result = GENERATED_NOTICE + result
    return output, result


def masters() -> list[pathlib.Path]:
    return sorted(AUTHORING_ROOT.glob(MASTER_GLOB))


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


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true",
                        help="report stale outputs without writing")
    args = parser.parse_args()
    return run(args.check)


if __name__ == "__main__":
    raise SystemExit(main())
