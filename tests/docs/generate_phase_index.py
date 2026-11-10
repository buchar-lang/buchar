# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Generate out/docs/phase_index.md from commit subjects.

The index is a lookup table, not a record: it answers "which phase codes are
already taken for this part", "which commit carried a given code", and "where
is that phase's log". The authority is Git, because a phase *is* its commit and
a commit subject cannot drift away from the work it names. The log directory
`docs/references/development/logs/` supplies only the phase that is written but
not yet committed.

The index is generated and *not tracked*: it is derived from Git in full, and a
tracked copy conflicted on every merge of two branches that had both
regenerated it. It is written under `out/`, which is already ignored, so a
session that needs `Codes in use` regenerates it first.

It also writes `out/docs/decision_index.md` (DOCS/UPDATE-42): every gate code
the decision record defines, with its home, and the open gates the queue and
the phase specifications carry. The routing and the record parsing are
`decision_routes.py`'s; this script only lays them out.

Run:

    python tests/docs/generate_phase_index.py

`--check` builds in memory and reports what it would write; this is what
`tests/docs/validate_agent_docs.py` calls.
"""

from pathlib import Path
import argparse
import re
import subprocess
import sys


ROOT = Path(__file__).resolve().parents[2]
INDEX = ROOT / "out" / "docs" / "phase_index.md"
DECISION_INDEX = ROOT / "out" / "docs" / "decision_index.md"
LOGS = ROOT / "docs" / "references" / "development" / "logs"
# Written into the index, which sits two levels down in `out/docs/`.
LOGS_FROM_INDEX = "../../docs/references/development/logs"

# Codebase parts, as enumerated by the branch-naming rule in AGENTS.md. A
# subject whose prefix is not one of these is left unclassified rather than
# inventing a part, so a typo cannot quietly create a category.
PARTS = (
    "BUCLE",
    "BUCHAR",
    "PASCALLI",
    "BUBAS",
    "DOCS",
    "MSVSC",
    "CLI",
    "OTHER",
)

# `PART/CODE: summary` is the current convention. `PART/CODE - summary` and
# the `PART-CODE` spellings are older and appear only in history; accepting
# them costs one alternation and keeps the index complete backwards.
SUBJECT_RE = re.compile(
    r"^(?P<part>" + "|".join(PARTS) + r")"
    r"(?:[/-](?P<code>[^:\s][^:]*?))?"
    r"\s*(?::|\s-\s|\s—\s)\s*"
    r"(?P<summary>.+)$"
)

SUMMARY_LIMIT = 88
CODE_LINE_WIDTH = 76


def natural_key(code: str) -> tuple:
    """Sort `1-4` before `1-10`, and numbered codes before named ones."""
    chunks = [
        int(chunk) if chunk.isdigit() else chunk.lower()
        for chunk in re.split(r"(\d+)", code)
        if chunk
    ]
    return (0 if re.search(r"\d", code) else 1,
            tuple((1, chunk) if isinstance(chunk, str) else (0, chunk)
                  for chunk in chunks))


def wrap_codes(codes: list[str]) -> list[str]:
    """Codes as a few filled lines rather than one unreadable run."""
    lines: list[str] = []
    current = ""
    for code in codes:
        cell = f"`{code}`"
        candidate = f"{current}, {cell}" if current else cell
        if current and len(candidate) > CODE_LINE_WIDTH:
            lines.append(current + ",")
            current = cell
        else:
            current = candidate
    if current:
        lines.append(current)
    return lines


def run_git(*args: str) -> str:
    result = subprocess.run(
        ("git", "-C", str(ROOT)) + args,
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
    )
    if result.returncode != 0:
        raise RuntimeError(f"git {' '.join(args)} failed: {result.stderr.strip()}")
    return result.stdout


def shorten(summary: str) -> str:
    """First clause of a subject, collapsed to one short cell."""
    summary = summary.strip()
    # Long subjects carry their whole body after the headline; cut at the
    # first bullet-style separator before falling back to a length cap.
    for separator in (". - ", " - ", " — "):
        head, found, _ = summary.partition(separator)
        if found and len(head) >= 12:
            summary = head
            break
    summary = re.sub(r"\s+", " ", summary).rstrip(" .")
    summary = summary.replace("|", "\\|")
    if len(summary) > SUMMARY_LIMIT:
        summary = summary[: SUMMARY_LIMIT - 1].rstrip() + "…"
    return summary


def collect_committed() -> tuple[dict[str, list[dict]], int]:
    """Phase records per part, newest first, plus the unclassified count."""
    log = run_git("log", "--no-merges", "--date=short", "--format=%h%x1f%ad%x1f%s")
    parts: dict[str, list[dict]] = {part: [] for part in PARTS}
    seen: set[tuple[str, str]] = set()
    unclassified = 0
    for line in log.splitlines():
        if not line.strip():
            continue
        commit, date, subject = line.split("\x1f", 2)
        match = SUBJECT_RE.match(subject)
        if not match:
            unclassified += 1
            continue
        part = match.group("part")
        code = (match.group("code") or "—").strip()
        # A code can be re-touched by a later follow-up commit; the first hit
        # walking newest-first is the one worth showing.
        if (part, code) in seen:
            continue
        seen.add((part, code))
        parts[part].append(
            {
                "code": code,
                "date": date,
                "commit": commit,
                "summary": shorten(match.group("summary")),
            }
        )
    return parts, unclassified


def log_name(part: str, code: str) -> str:
    """The log file a phase owns: its identity, lowercased and slugged.

    This is the one place the mapping lives. A log is addressed by identity
    rather than by anything Git can restate, so the name is what every link
    uses and what the freshness checks look the file up by - a title that
    stops parsing must not be able to remove its own file from a check.
    """
    text = f"{part}-{code}".lower().replace("+", "-plus-")
    text = re.sub(r"[^a-z0-9]+", "-", text)
    return re.sub(r"-{2,}", "-", text).strip("-") + ".md"


LOG_TITLE_RE = re.compile(r"^# (?P<title>.+?)\s*$", flags=re.MULTILINE)
LOG_COMMIT_RE = re.compile(
    r"^\*\*Commit:\*\*\s*(?P<commit>[^\n(]+)(?:\((?P<date>[0-9-]+)\))?",
    flags=re.MULTILINE,
)


def read_logs() -> list[dict]:
    """Every phase log, with the identity its own title claims."""
    if not LOGS.is_dir():
        return []
    logs = []
    for path in sorted(LOGS.glob("*.md")):
        if path.name.endswith(".spec.md"):
            continue            # a closed specification, not a log
        text = path.read_text(encoding="utf-8")
        title = LOG_TITLE_RE.search(text)
        if not title:
            continue
        match = SUBJECT_RE.match(title.group("title"))
        commit = LOG_COMMIT_RE.search(text)
        logs.append(
            {
                "name": path.name,
                "part": match.group("part") if match else None,
                "code": (match.group("code") or "—").strip() if match else None,
                "summary": shorten(match.group("summary")) if match else "",
                "commit": (commit.group("commit").strip() if commit else ""),
                "date": ((commit.group("date") or "").strip()
                         if commit else ""),
            }
        )
    return logs


def log_link(part: str, code: str) -> str | None:
    """The log file for a phase, when the phase owns one under its identity.

    Twelve legacy codes carry two unrelated entries each, inherited from
    headings that were repaired onto one commit before the record was split.
    Neither file is named for the code alone, so those rows carry no link and
    the two files are found by name.
    """
    name = log_name(part, code)
    return name if (LOGS / name).is_file() else None


def collect_pending(logs: list[dict]) -> list[tuple[str, str, str, str]]:
    """Phase logs whose commit field is still `pending`."""
    return [
        (log["part"], log["code"], log["date"], log["summary"])
        for log in logs
        if log["part"] and log["commit"].lower().strip("`") == "pending"
    ]


def render(parts: dict[str, list[dict]], unclassified: int,
           pending: list[tuple[str, str, str, str]]) -> str:
    lines = [
        "# Phase Index",
        "",
        "Generated and untracked - do not edit by hand. Regenerate with:",
        "",
        "```powershell",
        "python tests/docs/generate_phase_index.py",
        "```",
        "",
        "One row per completed phase, newest first within each codebase part.",
        "The source is the commit subject, so this index cannot drift from the",
        "work it names. Phase branches follow `<agent>/<part>/<code>` and are",
        "retired after promotion, so the code, not the branch, is the durable",
        "identifier.",
        "",
        "Use `Codes in use` to choose the next code for a part. Each summary",
        "links to that phase's log in `docs/references/development/logs/`,",
        "which holds one file per completed phase; open work is in",
        "`docs/todo.md`.",
        "",
    ]

    pending_by_part: dict[str, list[tuple[str, str, str]]] = {}
    for part, code, date, summary in pending:
        # A phase whose commit landed is no longer pending, whatever its log
        # still says; 44 entries carry a stale `pending` marker today. Git
        # wins, and this is what makes the index self-healing.
        if any(row["code"] == code for row in parts.get(part, [])):
            continue
        pending_by_part.setdefault(part, []).append((code, date, summary))

    for part in PARTS:
        rows = parts[part]
        waiting = pending_by_part.get(part, [])
        if not rows and not waiting:
            continue
        codes = sorted(
            ({row["code"] for row in rows} | {code for code, _, _ in waiting})
            - {"—"},
            key=natural_key,
        )
        lines.append(f"## {part}")
        lines.append("")
        lines.append("Codes in use:")
        lines.append("")
        lines.extend(wrap_codes(codes))
        lines.append("")
        lines.append("| Code | Date | Commit | Summary |")
        lines.append("| --- | --- | --- | --- |")
        for code, date, summary in waiting:
            cell = link_cell(part, code, summary)
            lines.append(f"| `{code}` | {date} | pending | {cell} |")
        for row in rows:
            cell = link_cell(part, row["code"], row["summary"])
            lines.append(
                f"| `{row['code']}` | {row['date']} | `{row['commit']}` "
                f"| {cell} |"
            )
        lines.append("")

    lines.append("## Unclassified history")
    lines.append("")
    lines.append(
        f"{unclassified} commit subjects predate the `<part>/<code>:` "
        "convention and carry no phase code. They are reachable only through "
        "`git log`; none of them owns a code that could collide with a new one."
    )
    lines.append("")
    return "\n".join(lines)


def link_cell(part: str, code: str, summary: str) -> str:
    """The summary, linked to the log the phase owns under its identity."""
    name = log_link(part, code)
    if not name:
        return summary or "—"
    return f"[{summary or 'log'}]({LOGS_FROM_INDEX}/{name})"


def build() -> str:
    parts, unclassified = collect_committed()
    return render(parts, unclassified, collect_pending(read_logs()))


OPEN_GATE_RE = re.compile(r"^\| (?P<code>DG-[^|]+?) \| (?P<phase>[^|]+?) \|")
SPEC_GATE_RE = re.compile(
    r"^#{3,4} (?P<code>DG-[A-Z0-9]+(?:-[A-Z0-9]+)*)\b(?P<rest>.*)$")


def build_decision_index() -> str:
    """The decision index: resolved codes by home, then the open gates."""
    import decision_routes
    lines = [
        "<!-- Generated by tests/docs/generate_phase_index.py. Do not edit. -->",
        "",
        "# Decision Index",
        "",
        "Every gate code the decision record defines, and the gates still open.",
        "Homes and routing: "
        "`docs/references/development/decision_record_contract.md`.",
        "",
        "## Resolved",
        "",
        "| Code | Home | Status | Record |",
        "| --- | --- | --- | --- |",
    ]
    rows = sorted(decision_routes.index_rows(),
                  key=lambda row: natural_key(row["code"]))
    for row in rows:
        title = row["title"].replace("|", "\\|")
        link = f"../../{row['home']}#L{row['line']}"
        lines.append(f"| `{row['code']}` | [{row['home']}]({link}) "
                     f"| {row['status']} | {title} |")
    lines += ["", "## Open", "", "| Code | Phase | Where |",
              "| --- | --- | --- |"]
    todo = ROOT / "docs" / "todo.md"
    for line in todo.read_text(encoding="utf-8").splitlines():
        match = OPEN_GATE_RE.match(line)
        if match:
            lines.append(f"| `{match.group('code').strip()}` "
                         f"| {match.group('phase').strip()} "
                         "| [docs/todo.md](../../docs/todo.md) |")
    # A specification keeps the heading of a gate its phase resolved, so a gate
    # there is open only while no record defines its code.
    resolved = {row["code"] for row in rows}
    for spec in sorted((ROOT / "docs" / "references" / "phases").glob("*.md")):
        for line in spec.read_text(encoding="utf-8").splitlines():
            match = SPEC_GATE_RE.match(line)
            if match and match.group("code") not in resolved:
                relative = f"docs/references/phases/{spec.name}"
                lines.append(f"| `{match.group('code')}` | specification "
                             f"| [{relative}](../../{relative}) |")
    return "\n".join(lines) + "\n"


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--check",
        action="store_true",
        help="build in memory and report, writing nothing",
    )
    args = parser.parse_args()

    generated = build()
    rows = sum(1 for line in generated.splitlines()
               if line.startswith("| `"))
    if args.check:
        print(f"OK: index builds from the commit history ({rows} phases)")
        return 0

    INDEX.parent.mkdir(parents=True, exist_ok=True)
    INDEX.write_text(generated, encoding="utf-8", newline="\n")
    print(f"wrote {INDEX.relative_to(ROOT)} ({rows} phases)")
    decisions = build_decision_index()
    DECISION_INDEX.write_text(decisions, encoding="utf-8", newline="\n")
    codes = sum(1 for line in decisions.splitlines() if line.startswith("| `"))
    print(f"wrote {DECISION_INDEX.relative_to(ROOT)} ({codes} codes)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
