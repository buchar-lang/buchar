# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

from pathlib import Path
import re
import sys

import render_snippet_docs
import shipped_docs


ROOT = Path(__file__).resolve().parents[2]


def fail(message: str) -> None:
    print(f"ERROR: {message}")
    raise SystemExit(1)


FENCE_RE = re.compile(r"^```.*?^```", flags=re.MULTILINE | re.DOTALL)
INLINE_CODE_RE = re.compile(r"`[^`\n]*`")


def guide_prose(text: str) -> str:
    """Guide text with fenced blocks and inline code spans removed.

    Banned-phrase rules (AG3, AG4) apply to prose the author wrote, not to a
    diagnostic the compiler emits. Quoting one in a code span stays legal.
    """
    return INLINE_CODE_RE.sub(" ", FENCE_RE.sub("", text))


def guide_prose_ratio(text: str) -> float:
    """Share of lines that are non-blank prose outside fenced blocks (AG2).

    An HTML comment is not prose: it renders as nothing, so a reader never
    sees it and it cannot be the explanation AG2 asks a guide to replace with
    a snippet. It is excluded because OTHER/LICENCE-4 put a two-line SPDX
    header at the top of every document, and counting those two lines took the
    BUBAS guide from two lines of headroom under the ceiling to none - so the
    next sentence anyone writes there would have failed this check for a
    reason that has nothing to do with how the guide is written.
    """
    lines = text.splitlines()
    if not lines:
        return 0.0
    inside = False
    commented = False
    prose = 0
    for line in lines:
        if line.startswith("```"):
            inside = not inside
            continue
        if inside:
            continue
        stripped = line.strip()
        if commented:
            if "-->" in stripped:
                commented = False
            continue
        if stripped.startswith("<!--"):
            if "-->" not in stripped:
                commented = True
            continue
        if stripped:
            prose += 1
    return prose / len(lines)


# AG3 — phase codes and decision-gate codes date a guide and mean nothing to a
# reader without this repository.
GUIDE_BANNED_PATTERNS = (
    (re.compile(r"\b(?:BUCLE|BUCHAR|PASCALLI|BUBAS|DOCS|MSVSC|CLI|OTHER)[-/]\d"),
     "phase code (AG3)"),
    (re.compile(r"\bDG-\d"), "decision-gate code (AG3)"),
    (re.compile(r"\bpre-\d"), "release comparison (AG3)"),
    # AG4 — scheduling. Narrow enough that "a value going out of scope", which
    # is ordinary lexical-lifetime prose, stays legal.
    (re.compile(r"\b(?:is|are|remains?|stays?|permanently|explicitly)\s+"
                r"out of scope\b"),
     "roadmap statement (AG4)"),
)

# AG4 — scheduling language. A guide states what the language does now.
GUIDE_BANNED_PHRASES = (
    "not yet",
    "not implemented",
    "will be built",
    "will be added",
    "will be supported",
    "for now",
    "in this cut",
    "deliberately",
    "by design",
    "roadmap",
    "future work",
    "todo",
    # AG9 — prose that defers to the test suite instead of stating behaviour.
    # A reader without this repository cannot use it, and it usually marks a
    # place where the behaviour should have been demonstrated in a snippet.
    "according to the tested",
    "for the tested",
    "as tested",
    "the test suite",
)

GUIDE_PROSE_CEILING = 0.23

if render_snippet_docs.run(check=True) != 0:
    fail("generated snippet documentation is stale or invalid")


# --- Work tracking contract (DT1-DT7) -------------------------------------

# DT1 — a completion marker in todo.md means a phase was left behind after it
# shipped. Narrow on purpose: the word "done" in ordinary prose is legal.
TODO_COMPLETION_MARKERS = (
    (re.compile(r"\*\*DONE\b", re.IGNORECASE), "bold DONE marker"),
    (re.compile(r"~~"), "struck-through entry"),
    (re.compile(r"^#{1,6} .*\b(?:DONE|SHIPPED|RESOLVED)\b", re.MULTILINE),
     "completed phase heading"),
    (re.compile(r"\*\*Status\.?\*\*\s*Done\b", re.IGNORECASE), "status recap"),
)

# DT2 — a queue entry is capped; anything longer needs a specification file. A
# queue entry is a heading that CARRIES an entry, which is one with no
# sub-headings of its own; a heading that groups other headings is a part
# section however deep it sits.
TODO_ENTRY_CAP = 20
PHASE_SPEC_DIR = "docs/references/phases/"

# DT6 — most of the log predates the heading convention, and DT5 forbids
# rewriting history, so only the newest phases are checked. The window is the
# newest phases by commit date, which walks forward on its own: a legacy title
# leaves it permanently as conforming phases land above it. A log whose phase
# is not committed yet is outside the window, because Git cannot date it.
LOG_HEADING_CHECK_DEPTH = 10
LOG_DIR = ROOT / "docs" / "references" / "development" / "logs"
LOG_HEADING_RE = re.compile(
    r"^(?:BUCLE|BUCHAR|PASCALLI|BUBAS|DOCS|MSVSC|CLI|OTHER)"
    r"(?:/[^\s]+)?\s+[-—]\s+\S"
)


def recent_logs(generate_phase_index) -> list:
    """The newest committed phases' log files, where the phase owns one.

    The file is found by the phase's identity, never by reading it: a title
    that stopped parsing is exactly what this checks for, so it must not be
    able to remove its own file from the window.
    """
    parts, _ = generate_phase_index.collect_committed()
    rows = sorted(
        ((row["date"], part, row["code"])
         for part, part_rows in parts.items() for row in part_rows),
        reverse=True,
    )
    recent = []
    for _, part, code in rows:
        path = LOG_DIR / generate_phase_index.log_name(part, code)
        if path.is_file():
            recent.append(path)
        if len(recent) == LOG_HEADING_CHECK_DEPTH:
            break
    return recent


# DT10 — `local/` is disposable, so a phase log naming a path in it is a
# reference the next housekeeping breaks. DT5 keeps older logs as written; the
# rule binds the logs of phases committed from its adoption on, and every log
# still marked `pending`. A bare `local/` is the folder's name, not a path.
LOCAL_PATH_SINCE = "2026-10-19"
LOCAL_PATH_RE = re.compile(
    r"(?<![\w.$-])local[/\\](?:[\w.<>-]+[/\\]|(?:playground|tmp|logs)\b)"
)


def local_path_logs(generate_phase_index, since: str = LOCAL_PATH_SINCE) -> list:
    """Logs a dated rule binds: committed since `since`, or still pending.

    DT10 binds from LOCAL_PATH_SINCE, DT11 from PHASE_KIND_SINCE.
    """
    parts, _ = generate_phase_index.collect_committed()
    committed = {(part, row["code"])
                 for part, rows in parts.items() for row in rows}
    paths = {LOG_DIR / generate_phase_index.log_name(part, row["code"])
             for part, rows in parts.items() for row in rows
             if row["date"] >= since}
    # A stale `pending` marker on a log that predates the rule is not new work.
    for log in generate_phase_index.read_logs():
        if (log["part"] and (log["part"], log["code"]) not in committed
                and log["commit"].lower().strip("`") == "pending"
                and log["date"] >= since):
            paths.add(LOG_DIR / log["name"])
    return sorted(path for path in paths if path.is_file())


# DT11 - every phase has one kind, known from its queue entry onwards, and a
# phase that changes a feature names the catalogue entries it changed. The log
# half binds phases committed from the rule's adoption on, as DT10 does.
PHASE_KIND_SINCE = "2026-11-11"
PHASE_KINDS = ("feature-implementation", "fix", "refactor", "other-maintenance")
KIND_RE = re.compile(r"^\*\*Kind:\*\*\s*`?(?P<kind>[a-z-]+)`?\s*$", re.MULTILINE)
FEATURES_RE = re.compile(r"^\*\*Features:\*\*\s*(?P<list>.+)$", re.MULTILINE)
PHASE_HEADING_RE = re.compile(
    r"^#{3,4} (?:BUCLE|BUCHAR|PASCALLI|BUBAS|DOCS|MSVSC|CLI|OTHER)/\S+ - ")


def catalogue_ids() -> dict[str, set[str]]:
    """Every `<lang>` feature catalogue's ids."""
    import json
    found = {}
    for path in (ROOT / "docs" / "languages").glob("*/authoring/*_features.json"):
        data = json.loads(path.read_text(encoding="utf-8"))
        found[data["language"]] = {feature["id"] for group in data["groups"]
                                   for feature in group["features"]}
    return found


def check_phase_kinds(lines: list[str], starts: list[tuple[int, int]]) -> None:
    """DT11 for todo.md: each entry headed by a phase code carries a Kind."""
    for position, (start, depth) in enumerate(starts):
        if not PHASE_HEADING_RE.match(lines[start]):
            continue
        end = next((later for later, later_depth in starts[position + 1:]
                    if later_depth <= depth), len(lines))
        body = "\n".join(lines[start + 1:end])
        match = KIND_RE.search(body)
        if not match or match.group("kind") not in PHASE_KINDS:
            fail(f"docs/todo.md entry {lines[start].strip()!r} carries no "
                 f"**Kind:** {' | '.join(PHASE_KINDS)} (DT11)")


def check_log_kinds(generate_phase_index) -> None:
    """DT11 for the logs it binds."""
    ids = catalogue_ids()
    for path in local_path_logs(generate_phase_index, PHASE_KIND_SINCE):
        text = path.read_text(encoding="utf-8")
        name = path.relative_to(ROOT)
        match = KIND_RE.search(text)
        if not match or match.group("kind") not in PHASE_KINDS:
            fail(f"{name} carries no **Kind:** {' | '.join(PHASE_KINDS)} (DT11)")
        features = FEATURES_RE.search(text)
        if match.group("kind") == "feature-implementation" and not features:
            fail(f"{name} is a feature-implementation phase with no "
                 "**Features:** line (DT11)")
        if not features or features.group("list").strip() == "none":
            continue
        for item in (part.strip().strip("`") for part
                     in features.group("list").split(",")):
            lang, _, feature = item.partition(":")
            if feature not in ids.get(lang, set()):
                fail(f"{name} names {item!r}, which no feature catalogue "
                     "defines (DT11)")


def check_work_tracking() -> None:
    todo = ROOT / "docs" / "todo.md"
    if not todo.is_file():
        fail("missing docs/todo.md")
    if not LOG_DIR.is_dir():
        fail("missing docs/references/development/logs/ (DT5)")

    todo_text = todo.read_text(encoding="utf-8")
    for pattern, label in TODO_COMPLETION_MARKERS:
        match = pattern.search(todo_text)
        if match:
            fail(
                f"docs/todo.md holds completed work ({label}): "
                f"{match.group(0).strip()} (DT1)"
            )

    # DT2 — measure each queue entry: a heading at ### or deeper that groups no
    # other heading. Depth alone cannot separate an entry from a part section,
    # because this file nests them - `### BUCHAR language implementation` sits
    # at depth 3 and groups six `####` phases that are each within the cap, so
    # summing them reported 91 lines against a section with nothing to move out.
    # Measuring leaves also scopes the specification-link search to the entry
    # that needs it: over a grouping heading the search reached a `Spec:` line
    # belonging to one CHILD, so `### Deferred - BUCHAR language` - the same
    # shape, 104 lines - passed on a link that was not its own.
    lines = todo_text.splitlines()
    starts = [
        (index, len(match.group(1)))
        for index, line in enumerate(lines)
        if (match := re.match(r"^(#{1,6}) \S", line))
    ]
    for position, (start, depth) in enumerate(starts):
        if depth < 3:  # only phase entries are capped, not part sections
            continue
        end = len(lines)
        groups_headings = False
        for later_start, later_depth in starts[position + 1:]:
            if later_depth <= depth:
                end = later_start
                break
            groups_headings = True
        if groups_headings:  # a part section, whose body is its entries' sum
            continue
        body = lines[start + 1:end]
        if len(body) <= TODO_ENTRY_CAP:
            continue
        if PHASE_SPEC_DIR not in "\n".join(body):
            fail(
                f"docs/todo.md queue entry {lines[start].strip()!r} is "
                f"{len(body)} lines with no {PHASE_SPEC_DIR} link (DT2)"
            )

    check_phase_kinds(lines, starts)

    # DT5 — every log is one file carrying one phase, titled with `# `.
    log_files = sorted(
        path for path in LOG_DIR.glob("*.md")
        if not path.name.endswith(".spec.md")
    )
    if not log_files:
        fail("docs/references/development/logs/ holds no phase log (DT5)")
    for path in log_files:
        text = path.read_text(encoding="utf-8")
        titles = re.findall(r"^# (.+)$", text, flags=re.MULTILINE)
        if len(titles) != 1:
            fail(
                f"{path.relative_to(ROOT)} carries {len(titles)} `# ` titles; "
                "a log is one file for one phase (DT5)"
            )

    # DR1-DR7 — every resolved gate sits in the home its governing path routes
    # to, under one code; the routing is decision_routes.py's alone.
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import decision_routes
    for error in decision_routes.check():
        fail(f"{error} - see decision_record_contract.md")

    # DT7 — the index is generated from Git and is not tracked, so the check is
    # that it still builds, not that a stored copy matches.
    try:
        import generate_phase_index
    except ImportError:
        fail("missing tests/docs/generate_phase_index.py (DT7)")
    try:
        generate_phase_index.build()
    except RuntimeError as error:
        # No Git available (archive export); nothing below can be verified.
        print(f"NOTE: skipping phase-index and log freshness checks ({error})")
        return

    # DT6 — the newest committed phases must carry a conforming log.
    for path in recent_logs(generate_phase_index):
        text = path.read_text(encoding="utf-8")
        title = re.search(r"^# (.+)$", text, flags=re.MULTILINE)
        if not LOG_HEADING_RE.match(title.group(1)):
            fail(
                f"{path.relative_to(ROOT)} title does not parse as "
                f"'<PART>/<CODE> - <summary>': {title.group(1)!r} (DT6)"
            )
        if not re.search(r"^\*\*Commit:\*\*", text, flags=re.MULTILINE):
            fail(f"{path.relative_to(ROOT)} carries no Commit field (DT5)")

    for path in local_path_logs(generate_phase_index):
        match = LOCAL_PATH_RE.search(path.read_text(encoding="utf-8"))
        if match:
            fail(f"{path.relative_to(ROOT)} names a path under local/, which "
                 f"housekeeping may delete: {match.group(0)!r} (DT10)")

    check_log_kinds(generate_phase_index)

    # DT5 — the same freshness obligation for the logs' phase-identity fields.
    # A `pending` log no commit carries is not a repair, so this stays quiet
    # until the maintainer commits and nobody re-syncs.
    import sync_log_metadata
    stale = sync_log_metadata.pending_repairs()
    if stale:
        fail(
            f"phase log metadata is stale in {stale} "
            "place" + ("" if stale == 1 else "s") +
            "; run python tests/docs/sync_log_metadata.py (DT5)"
        )


# AGENTS.md is the policy; each tool's file only imports it (DG-UPDATE-48-C),
# so a rule written into one of them would reach that tool alone.
agents = (ROOT / "AGENTS.md").read_bytes()
POLICY_IMPORTS = {"CLAUDE.md": "@AGENTS.md", "GEMINI.md": "@./AGENTS.md"}
for name, line in POLICY_IMPORTS.items():
    expected = (
        "<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->\n"
        "<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->\n"
        "\n" + line + "\n"
    )
    if (ROOT / name).read_text(encoding="utf-8") != expected:
        fail(f"{name} must hold only the license header and {line} (DG-UPDATE-48-C)")

required_policy = (
    "Fast session bootstrap",
    "Decision-gate protocol",
    "Educational guidance",
    "Work tracking and completion",
    "Safety and scope",
)
policy_text = agents.decode("utf-8")
for heading in required_policy:
    if f"## {heading}" not in policy_text:
        fail(f"agent policy is missing section: {heading}")

check_work_tracking()

critical_rules = (
    "**P1 —",
    "**P2 —",
    "**P3 —",
    "**P4 —",
    "**P5 —",
    "**P6 —",
    "**LA1 —",
    "**LA2 —",
    "**LA3 —",
    "**LA4 —",
    "**LA5 —",
    "**LA6 —",
    "**LA7 —",
    "**SG1 —",
    "src/compiler/dyn-lower/validator.cpp",
    "src/compiler/dyn-lower/interpreter.cpp",
    "src/gen/emit_lower_package.cpp",
    "registerLanguageRuntime",
    "registerLanguageOpcodes",
    "registerLangOpcodeDispatcher",
    "generated_files.json",
    "F.blocks.empty()",
)
for rule in critical_rules:
    if rule not in policy_text:
        fail(f"agent policy is missing critical rule marker: {rule}")

guide_sections = (
    "Principles and rules",
    "Control flow",
    "Procedures",
    "Data types",
    "Operators",
    "Keywords",
    "Built-ins",
)
guide_names = {
    "pascalli": "pascalli_ai_guide.md",
    "bubas": "language_ai_guide.md",
    "buchar": "buchar_ai_guide.md",
}
guide_master_names = {
    "pascalli": "pascalli_ai_guide_master.md",
    "bubas": "bubas_ai_guide_master.md",
    "buchar": "buchar_ai_guide_master.md",
}
for language, guide_name in guide_names.items():
    guide = ROOT / "docs" / "languages" / language / "overview" / guide_name
    if not guide.is_file():
        fail(f"missing {guide.relative_to(ROOT)}")
    master = (ROOT / "docs" / "languages" / language / "authoring"
              / guide_master_names[language])
    if not master.is_file():
        fail(f"missing {master.relative_to(ROOT)}")
    text = guide.read_text(encoding="utf-8")
    for heading in guide_sections:
        if f"## {heading}" not in text:
            fail(f"{guide.relative_to(ROOT)} is missing section: {heading}")
    headings = re.findall(r"^(#+) ", text, flags=re.MULTILINE)
    if any(len(markers) > 3 for markers in headings):
        fail(f"{guide.relative_to(ROOT)} exceeds one subsection level")
    forbidden_offline_dependencies = (
        "tests/",
        "languages/",
        "local/playground",
        "```powershell",
        "rg -",
        "python ",
    )
    for dependency in forbidden_offline_dependencies:
        if dependency.lower() in text.lower():
            fail(
                f"{guide.relative_to(ROOT)} contains repository-dependent "
                f"guidance: {dependency}"
            )

    prose = guide_prose(text)
    for pattern, label in GUIDE_BANNED_PATTERNS:
        match = pattern.search(prose)
        if match:
            fail(
                f"{guide.relative_to(ROOT)} contains a {label}: "
                f"{match.group(0)}"
            )
    lowered_prose = prose.lower()
    for phrase in GUIDE_BANNED_PHRASES:
        if phrase in lowered_prose:
            fail(
                f"{guide.relative_to(ROOT)} contains roadmap or rationale "
                f"language (AG4): {phrase}"
            )

    ratio = guide_prose_ratio(text)
    if ratio > GUIDE_PROSE_CEILING:
        fail(
            f"{guide.relative_to(ROOT)} is {ratio:.0%} prose, over the "
            f"{GUIDE_PROSE_CEILING:.0%} ceiling (AG2)"
        )

    lexspecs = list((ROOT / "languages" / language / "lexer" / "src").glob("*lexspec.cpp"))
    spellings = set()
    for lexspec in lexspecs:
        source = lexspec.read_text(encoding="utf-8")
        spellings.update(re.findall(r'\.spelling="([^"]+)"', source))
    keyword_spellings = {
        spelling
        for spelling in spellings
        if re.fullmatch(r"@?[A-Za-z][A-Za-z0-9_$]*", spelling)
    }
    missing_spellings = sorted(
        spelling for spelling in keyword_spellings if spelling.lower() not in text.lower()
    )
    if missing_spellings:
        fail(
            f"{guide.relative_to(ROOT)} omits lexer spellings: "
            + ", ".join(missing_spellings)
        )

# DG-AIEVAL-1B-C: a language's essentials is read whole by an agent with no
# repository before it writes a program, so it is held to a guide's rules.
for essentials in sorted((ROOT / "docs" / "languages").glob(
        "*/overview/*_ai_essentials.md")):
    text = essentials.read_text(encoding="utf-8")
    prose = guide_prose(text)
    for pattern, label in GUIDE_BANNED_PATTERNS:
        match = pattern.search(prose)
        if match:
            fail(f"{essentials.relative_to(ROOT)} contains a {label}: "
                 f"{match.group(0)}")
    for phrase in GUIDE_BANNED_PHRASES:
        if phrase in prose.lower():
            fail(f"{essentials.relative_to(ROOT)} contains roadmap or "
                 f"rationale language (AG4): {phrase}")
    for dependency in ("tests/", "languages/", "local/playground"):
        if dependency in prose:
            fail(f"{essentials.relative_to(ROOT)} contains "
                 f"repository-dependent guidance: {dependency}")
    ratio = guide_prose_ratio(text)
    if ratio > GUIDE_PROSE_CEILING:
        fail(f"{essentials.relative_to(ROOT)} is {ratio:.0%} prose, over the "
             f"{GUIDE_PROSE_CEILING:.0%} ceiling (AG2)")

# Example pages (DG-WEB-1-K) ship and publish to a reader with no repository,
# so their prose obeys AG3 as a guide's does. The AG4 phrase list is a guide's
# alone: an example page may explain why a program is written as it is, which
# is rationale about the example rather than a roadmap for the language. Fenced
# blocks - the example's own source and output - are its program, not prose.
# A BUCHAR by Example page (DOCS/WEB-11) and an error page (DOCS/WEB-13) ship
# to the same reader and are held to the same rules.
for page in sorted(
        list((ROOT / "docs" / "languages").glob("*/examples/**/*.md"))
        + list((ROOT / "docs" / "languages").glob("*/by_example/**/*.md"))
        + list((ROOT / "docs" / "languages").glob("*/errors/*.md"))):
    prose = guide_prose(page.read_text(encoding="utf-8"))
    for pattern, label in GUIDE_BANNED_PATTERNS:
        match = pattern.search(prose)
        if match:
            fail(f"{page.relative_to(ROOT)} contains a {label}: {match.group(0)}")
    for dependency in ("tests/", "local/playground"):
        if dependency in prose:
            fail(
                f"{page.relative_to(ROOT)} contains repository-dependent "
                f"guidance: {dependency}"
            )

# The bglab set (DG-BGLAB-1-A) ships and publishes to a teacher with no
# repository, so its pages are held to an example page's rules.
for key in shipped_docs.BGLAB_PAGES:
    page = ROOT / key
    prose = guide_prose(page.read_text(encoding="utf-8"))
    for pattern, label in GUIDE_BANNED_PATTERNS:
        match = pattern.search(prose)
        if match:
            fail(f"{key} contains a {label}: {match.group(0)}")
    for dependency in ("tests/", "local/playground"):
        if dependency in prose:
            fail(f"{key} contains repository-dependent guidance: {dependency}")

router = ROOT / "docs" / "references" / "development" / "agent_session_bootstrap_router.md"
if not router.is_file():
    fail("missing agent session bootstrap router")
router_text = router.read_text(encoding="utf-8")
required_routes = (
    "Semantic pipeline or bridge pass",
    "Symbolic VM",
    "Modules, units, or providers",
    "Documentation or agent policy",
    "Live Repository Inventory",
)
for route in required_routes:
    if route not in router_text:
        fail(f"agent session bootstrap router is missing route: {route}")
if "sem/src/symbolic_*.cpp" in router_text:
    fail("agent session bootstrap router contains a PowerShell-incompatible path glob")

inventory = (
    ROOT
    / "docs"
    / "references"
    / "development"
    / "live_repository_inventory.md"
)
if not inventory.is_file():
    fail("missing live repository inventory")

volatile_snapshot_patterns = (
    re.compile(r"\bcurrent (?:tree|inventory)[^\n]*\b\d+\b", re.IGNORECASE),
    re.compile(r"\bcurrently t\d+\b", re.IGNORECASE),
    re.compile(r"\bcontains \d+ (?:case|test) directories\b", re.IGNORECASE),
    re.compile(r"\b\d+ active (?:[A-Za-z-]+ )?cases\b", re.IGNORECASE),
)
for document in (ROOT / "docs").rglob("*.md"):
    # A phase log states what was true when it was written and is immutable
    # (DT5), so a count inside one is a record, not a stale snapshot.
    if LOG_DIR in document.parents:
        continue
    text = document.read_text(encoding="utf-8")
    for pattern in volatile_snapshot_patterns:
        match = pattern.search(text)
        if match:
            fail(
                f"{document.relative_to(ROOT)} contains a volatile inventory "
                f"snapshot: {match.group(0)}"
            )

print(
    "OK: synchronized agent policy, router, live inventory, "
    "language guides, and freshness rules"
)
