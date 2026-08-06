"""Generate docs/references/development/phase_index.md from commit subjects.

The index is a lookup table, not a record: it answers "which phase codes are
already taken for this part" and "which commit carried a given code". The
authority is Git, because a phase *is* its commit and a commit subject cannot
drift away from the work it names. `docs/done.md` supplies only the phase that
is written but not yet committed.

Run:

    python tests/docs/generate_phase_index.py

`--check` regenerates in memory and reports drift without writing; this is what
`tests/docs/validate_agent_docs.py` calls.
"""

from pathlib import Path
import argparse
import re
import subprocess
import sys


ROOT = Path(__file__).resolve().parents[2]
INDEX = ROOT / "docs" / "references" / "development" / "phase_index.md"
DONE = ROOT / "docs" / "done.md"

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


def collect_pending() -> list[tuple[str, str, str, str]]:
    """Phases written into done.md whose commit is still `pending`."""
    if not DONE.is_file():
        return []
    text = DONE.read_text(encoding="utf-8")
    pending = []
    entries = re.findall(
        r"^## (?P<title>.+?)$\n+\*\*Commit:\*\*\s*(?P<commit>[^\n(]+)"
        r"(?:\((?P<date>[0-9-]+)\))?",
        text,
        flags=re.MULTILINE,
    )
    for title, commit, date in entries:
        if commit.strip().lower() != "pending":
            continue
        match = SUBJECT_RE.match(title)
        if not match:
            continue
        pending.append(
            (
                match.group("part"),
                (match.group("code") or "—").strip(),
                (date or "").strip(),
                shorten(match.group("summary")),
            )
        )
    return pending


def render(parts: dict[str, list[dict]], unclassified: int,
           pending: list[tuple[str, str, str, str]]) -> str:
    lines = [
        "# Phase Index",
        "",
        "Generated file - do not edit by hand. Regenerate with:",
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
        "Use `Codes in use` to choose the next code for a part. Full narrative",
        "for any phase is in `docs/done.md` under the same code; open work is in",
        "`docs/todo.md`.",
        "",
    ]

    pending_by_part: dict[str, list[tuple[str, str, str]]] = {}
    for part, code, date, summary in pending:
        # A phase whose commit landed is no longer pending, whatever done.md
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
            lines.append(f"| `{code}` | {date} | pending | {summary} |")
        for row in rows:
            lines.append(
                f"| `{row['code']}` | {row['date']} | `{row['commit']}` "
                f"| {row['summary']} |"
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


def build() -> str:
    parts, unclassified = collect_committed()
    return render(parts, unclassified, collect_pending())


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--check",
        action="store_true",
        help="report drift instead of writing the index",
    )
    args = parser.parse_args()

    generated = build()
    if not args.check:
        INDEX.write_text(generated, encoding="utf-8", newline="\n")
        print(f"wrote {INDEX.relative_to(ROOT)}")
        return 0

    if not INDEX.is_file():
        print(f"ERROR: missing {INDEX.relative_to(ROOT)}")
        return 1
    current = INDEX.read_text(encoding="utf-8")
    if current != generated:
        print(
            f"ERROR: {INDEX.relative_to(ROOT)} is stale; regenerate with "
            "python tests/docs/generate_phase_index.py"
        )
        return 1
    print(f"OK: {INDEX.relative_to(ROOT)} matches the commit history")
    return 0


if __name__ == "__main__":
    sys.exit(main())
