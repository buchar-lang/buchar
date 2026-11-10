# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Render each language's status page from its feature catalogue.

DOCS/UPDATE-42, implementing DG-UPDATE-42-B and
`docs/references/development/feature_catalogue_contract.md`. A catalogue is
`docs/languages/<lang>/authoring/<lang>_features.json`; its page is
`docs/languages/<lang>/overview/implementation_status.md`.

The renderer is build-independent, like `render_snippet_docs.py`, which runs it:
it proves that every cited case exists, is active, and has the outcome class the
status needs, and the language harness proves the outcome itself. A status its
evidence does not prove is refused (FC2), so the page cannot claim more than the
cases show.

Run:

    python tests/docs/render_snippet_docs.py            # renders these pages too
    python tests/docs/render_feature_status.py --self-test
"""

from pathlib import Path
import argparse
import json
import os
import re
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import check_doc_closure  # noqa: E402
import decision_routes  # noqa: E402
import render_snippet_docs  # noqa: E402


ROOT = Path(__file__).resolve().parents[2]
DOCS = ROOT / "docs" / "languages"
TODO = ROOT / "docs" / "todo.md"
DEFERRED = ROOT / "docs" / "references" / "phases" / "deferred-until-first-release.md"
PHASES = ROOT / "docs" / "references" / "phases"
OUTPUT = "overview/implementation_status.md"
NAMES = {"buchar": "BUCHAR", "pascalli": "PASCALLI", "bubas": "BUBAS"}

FIELDS = {"id", "title", "status", "guide", "evidence", "limit", "phase",
          "gate", "decision"}
ID_RE = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*(?:\.[a-z0-9]+(?:-[a-z0-9]+)*)*$")
RUNS = {"compile-pass", "runtime-error"}
STATUS_TEXT = {
    "supported": "supported",
    "partial": "partial",
    "syntax-only": "syntax only",
    "refused": "refused",
    "planned": "planned",
    "absent": "absent",
}
LIMITED = ("partial", "syntax-only", "absent", "planned")


class FeatureError(RuntimeError):
    """A catalogue entry its evidence does not prove."""


def catalogues() -> list[Path]:
    return sorted(DOCS.glob("*/authoring/*_features.json"))


def _guide_master(lang: str) -> Path:
    found = sorted((DOCS / lang / "authoring").glob("*_ai_guide_master.md"))
    if len(found) != 1:
        raise FeatureError(f"{lang}: expected one *_ai_guide_master.md")
    return found[0]


def guide_sections(lang: str) -> tuple[dict[str, bool], Path]:
    """Every `Group` and `Group/Section` name, with whether it cites a snippet,
    and the generated guide the sections render into."""
    master = _guide_master(lang)
    sections: dict[str, bool] = {}
    output = None
    group = name = None
    for line in master.read_text(encoding="utf-8").splitlines():
        header = render_snippet_docs.HEADER_RE.fullmatch(line)
        if header:
            output = (master.parent / json.loads(header.group("json"))["output"]).resolve()
        if line.startswith("## "):
            group = line[3:].strip()
            name = group
            sections.setdefault(name, False)
        elif line.startswith("### ") and group:
            name = f"{group}/{line[4:].strip()}"
            sections.setdefault(name, False)
        elif name and render_snippet_docs.DIRECTIVE_RE.fullmatch(line):
            sections[name] = True
    if output is None:
        raise FeatureError(f"{master.relative_to(ROOT)}: no snippet-doc header")
    return sections, output


def case_class(lang: str, source: str, where: str) -> str:
    path = ROOT / source
    cases = ROOT / "tests" / lang / "cases"
    if cases not in path.parents or not path.is_file():
        raise FeatureError(f"{where}: {source} is not a case under "
                           f"tests/{lang}/cases/ (FC3)")
    if (path.parent / "harness.skip").exists():
        raise FeatureError(f"{where}: {source} carries harness.skip (FC3)")
    try:
        return render_snippet_docs._case_outcome(path)
    except render_snippet_docs.RenderError as error:
        raise FeatureError(f"{where}: {error} (FC3)") from error


def check_limit(lang: str, limit: str, where: str) -> None:
    page, _, anchor = limit.partition("#")
    path = DOCS / lang / page
    if not anchor or not path.is_file():
        raise FeatureError(f"{where}: limit {limit!r} names no page and anchor "
                           f"under docs/languages/{lang}/ (FC4)")
    if anchor not in check_doc_closure.headings(path):
        raise FeatureError(f"{where}: no heading of {page} produces #{anchor} (FC4)")


def _open_texts() -> str:
    texts = [TODO.read_text(encoding="utf-8")]
    if DEFERRED.is_file():
        texts.append(DEFERRED.read_text(encoding="utf-8"))
    return "\n".join(texts)


def check_plan(entry: dict, resolved: set[str], where: str) -> None:
    phase, gate = entry.get("phase"), entry.get("gate")
    if not phase and not gate:
        raise FeatureError(f"{where}: planned needs a phase or a gate (FC2)")
    if phase and not re.search(rf"(?<![\w/-]){re.escape(phase)}(?![\w-])", _open_texts()):
        raise FeatureError(f"{where}: phase {phase} is not open in docs/todo.md or "
                           "its deferred list; the plan outlived it (FC5)")
    if gate:
        specs = "\n".join(p.read_text(encoding="utf-8") for p in PHASES.glob("*.md"))
        named = re.search(rf"(?<![\w-]){re.escape(gate)}(?![\w-])",
                          TODO.read_text(encoding="utf-8") + specs)
        if gate in resolved or not named:
            raise FeatureError(f"{where}: gate {gate} is not open; the plan "
                               "outlived it (FC5)")


def validate(lang: str, data: dict, source: str) -> list[dict]:
    """The catalogue's features in page order, each with its evidence classes."""
    if data.get("language") != lang or not isinstance(data.get("groups"), list):
        raise FeatureError(f"{source}: needs \"language\": \"{lang}\" and \"groups\"")
    sections, _ = guide_sections(lang)
    resolved = {row["code"] for row in decision_routes.index_rows()}
    seen: set[str] = set()
    named: set[str] = set()
    checked = []
    for group in data["groups"]:
        if set(group) != {"title", "features"}:
            raise FeatureError(f"{source}: a group has exactly title and features")
        for entry in group["features"]:
            where = f"{source}: {entry.get('id', '?')}"
            unknown = set(entry) - FIELDS
            if unknown:
                raise FeatureError(f"{where}: unknown fields {sorted(unknown)}")
            for field in ("id", "title", "status"):
                if not entry.get(field):
                    raise FeatureError(f"{where}: missing {field}")
            if not ID_RE.match(entry["id"]):
                raise FeatureError(f"{where}: id must be lowercase words joined by - "
                                   "and . (FC6)")
            if entry["id"] in seen:
                raise FeatureError(f"{where}: duplicate id (FC6)")
            seen.add(entry["id"])
            status = entry["status"]
            if status not in STATUS_TEXT:
                raise FeatureError(f"{where}: unknown status {status!r} (FC2)")
            if "guide" in entry:
                if entry["guide"] not in sections:
                    raise FeatureError(f"{where}: guide names no section "
                                       f"{entry['guide']!r} (FC1)")
                named.add(entry["guide"])
            classes = [(case, case_class(lang, case, where))
                       for case in entry.get("evidence", [])]
            kinds = {kind for _, kind in classes}
            runs = bool(kinds & RUNS)
            if status in ("supported", "partial") and not runs:
                raise FeatureError(f"{where}: {status} needs a compile-pass or "
                                   "runtime-error case (FC2)")
            if status == "syntax-only" and (runs or "frontend-pass" not in kinds):
                raise FeatureError(f"{where}: syntax-only needs a frontend-pass case "
                                   "and no stronger one (FC2)")
            if status == "refused" and "compile-error" not in kinds:
                raise FeatureError(f"{where}: refused needs a compile-error case (FC2)")
            if status == "absent" and classes:
                raise FeatureError(f"{where}: absent cites no evidence (FC2)")
            if status in ("partial", "syntax-only", "absent"):
                if "limit" not in entry:
                    raise FeatureError(f"{where}: {status} needs a limit (FC2)")
            if "limit" in entry:
                check_limit(lang, entry["limit"], where)
            if status == "planned":
                check_plan(entry, resolved, where)
            elif "phase" in entry or "gate" in entry:
                raise FeatureError(f"{where}: only a planned entry names a phase "
                                   "or gate (FC2)")
            decision = entry.get("decision")
            if decision and decision not in resolved:
                raise FeatureError(f"{where}: decision {decision} is defined by no "
                                   "record (FC2)")
            checked.append({**entry, "group": group["title"], "classes": classes})
    missing = sorted(name for name, cited in sections.items()
                     if cited and name not in named)
    if missing:
        raise FeatureError(f"{source}: guide sections no feature names (FC1): "
                           + "; ".join(missing))
    return checked


def _built(lang: str) -> list[str]:
    """Section A, from the tree alone."""
    manifest = json.loads((ROOT / "languages" / lang / "manifest.json")
                          .read_text(encoding="utf-8"))
    rows = [
        ("Grammar", "grammar"), ("AST", "ast"), ("Semantics", "sem"),
        ("Lowering", "lower"), ("Formatter", "fmt"),
    ]
    lines = ["| Layer | Canonical input |", "| --- | --- |"]
    for label, key in rows:
        value = manifest.get("inputs", {}).get(key)
        enabled = manifest.get(key, {}).get("enabled", True) if key in manifest else True
        cell = f"`languages/{lang}/{value}`" if value and enabled else "none"
        lines.append(f"| {label} | {cell} |")
    tools = (ROOT / "languages" / lang / "tools" / lang).is_dir()
    adapters = ROOT / "tests" / "harness" / "bucle_harness" / "languages"
    suites = [suite for suite, file in (("frontend", f"{lang}_frontend.py"),
                                        ("compile", f"{lang}.py"))
              if (adapters / file).is_file()]
    deep = any((ROOT / "tests" / lang).rglob("expected.bir"))
    lines += [
        "",
        f"* **Command line.** `bucle --language {lang}` in both modes"
        + (f", and the `{lang}` cut CLI, hardcoded only." if tools else "."),
        f"* **Harness suites.** {', '.join(suites) if suites else 'none'}; each "
        "runs every case in both modes and compares them.",
        "* **Deep goldens.** "
        + ("present: some cases also pin their semantic, BIR and LLVM IR dumps."
           if deep else "none."),
    ]
    return lines


def _link(path: str) -> str:
    return "../../../../" + path


def _evidence(classes: list[tuple[str, str]]) -> str:
    if not classes:
        return "-"
    return ", ".join(f"[`{Path(case).parent.name}`]({_link(Path(case).parent.as_posix())}) "
                     f"({kind})" for case, kind in classes)


def _limit(lang: str, entry: dict) -> str:
    if entry.get("limit"):
        page, _, anchor = entry["limit"].partition("#")
        target = os.path.relpath(DOCS / lang / page, (DOCS / lang / OUTPUT).parent)
        return f"[{page}#{anchor}]({Path(target).as_posix()}#{anchor})"
    if entry.get("phase"):
        return f"phase `{entry['phase']}`"
    if entry.get("gate"):
        return f"gate `{entry['gate']}`"
    return "-"


def render(catalogue: Path) -> tuple[Path, str]:
    lang = catalogue.parent.parent.name
    source = catalogue.relative_to(ROOT).as_posix()
    try:
        data = json.loads(catalogue.read_text(encoding="utf-8"))
    except json.JSONDecodeError as error:
        raise FeatureError(f"{source}: invalid JSON: {error}") from error
    features = validate(lang, data, source)
    _, guide = guide_sections(lang)
    anchors = check_doc_closure.headings(guide)
    output = DOCS / lang / OUTPUT
    guide_rel = Path(os.path.relpath(guide, output.parent))
    name = NAMES.get(lang, lang.upper())
    out = [
        render_snippet_docs.GENERATED_NOTICE.rstrip("\n"),
        "<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->",
        "<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->",
        "",
        f"# {name} Implementation Status",
        "",
        f"Generated from `{source}`",
        "by `python tests/docs/render_snippet_docs.py`; do not edit it. Every status",
        "cites the test cases that prove it, and the renderer refuses a status its",
        "cases do not prove. Whether a case passes is the harness's to say; this page",
        "says which cases carry each claim. The rules are in the",
        "[Feature Catalogue Contract](../../../references/development/feature_catalogue_contract.md).",
        "",
        "## How the language is built",
        "",
        *_built(lang),
        "",
        "## What it supports",
        "",
        "| Status | Meaning |",
        "| --- | --- |",
        "| supported | compiles in both modes and runs as its goldens say |",
        "| partial | works, within the limit linked below |",
        "| syntax only | parsed and checked, with no runtime meaning yet |",
        "| refused | deliberately rejected, with a located diagnostic |",
    ]
    group = None
    for entry in features:
        if entry["status"] in ("absent", "planned"):
            continue
        if entry["group"] != group:
            group = entry["group"]
            out += ["", f"### {group}", "", "| Feature | Status | Evidence |",
                    "| --- | --- | --- |"]
        title = entry["title"]
        section = entry.get("guide", "").split("/")[-1]
        slug = check_doc_closure.heading_slug(section) if section else ""
        if slug in anchors:
            title = f"[{title}]({guide_rel.as_posix()}#{slug})"
        out.append(f"| {title} | {STATUS_TEXT[entry['status']]} "
                   f"| {_evidence(entry['classes'])} |")
    limited = [entry for entry in features if entry["status"] in LIMITED]
    out += ["", "## What it does not do", ""]
    if limited:
        out += ["| Feature | Status | Stated in |", "| --- | --- | --- |"]
        for entry in limited:
            out.append(f"| {entry['title']} | {STATUS_TEXT[entry['status']]} "
                       f"| {_limit(lang, entry)} |")
    else:
        out.append("The catalogue records no limit.")
    return output, "\n".join(out) + "\n"


def outputs() -> list[tuple[Path, str]]:
    return [render(catalogue) for catalogue in catalogues()]


def self_test() -> int:
    """Negative controls: each entry must be refused for the reason named."""
    sections, _ = guide_sections("buchar")
    guide = next(name for name, cited in sections.items() if cited and "/" in name)
    frontend = "tests/buchar/cases/frontend/guide/ai001_if/main.bu"
    passing = "tests/buchar/cases/compile/rbe_06_if_and_while/main.bu"
    cases = {
        "supported needs a compile-pass": {"status": "supported", "evidence": [frontend]},
        "syntax-only needs a frontend-pass": {"status": "syntax-only", "evidence": [passing],
                                              "limit": "user/current_limits.md#views-and-slicing"},
        "absent cites no evidence": {"status": "absent", "evidence": [passing],
                                     "limit": "user/current_limits.md#views-and-slicing"},
        "partial needs a limit": {"status": "partial", "evidence": [passing]},
        "no heading": {"status": "absent", "limit": "user/current_limits.md#no-such-heading"},
        "the plan outlived it": {"status": "planned", "phase": "BUCHAR/NO-SUCH-PHASE"},
        "is not open": {"status": "planned", "gate": "DG-1-42-A"},
        "unknown fields": {"status": "absent", "note": "x",
                           "limit": "user/current_limits.md#views-and-slicing"},
    }
    failures = 0
    for reason, entry in cases.items():
        features = [{"id": "probe", "title": "Probe", "guide": guide, **entry}]
        data = {"language": "buchar", "groups": [{"title": "G", "features": features}]}
        try:
            validate("buchar", data, "self-test")
        except FeatureError as error:
            if reason not in str(error):
                print(f"FAIL: {reason}: refused for another reason: {error}")
                failures += 1
            continue
        print(f"FAIL: {reason}: accepted")
        failures += 1
    if not failures:
        print(f"OK: {len(cases)} negative controls refused")
    return 1 if failures else 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--self-test", action="store_true")
    args = parser.parse_args()
    if args.self_test:
        return self_test()
    for output, _ in outputs():
        print(f"valid: {output.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
