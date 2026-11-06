# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Repair phase-identity metadata in the phase logs from the Git history.

One log file per completed phase lives in
`docs/references/development/logs/`. Three fields only, and nothing else in a
file is touched:

    (i)   the phase code in the `# <PART>/<CODE> - <summary>` title,
    (ii)  the commit hash on the `**Commit:**` line,
    (iii) the commit date on the same line.

The narrative body of a log is never read, rewritten, reordered, or removed
(DT5). This tool exists because those three fields are *addressing*, not record:
they say which commit a log describes, and Git is the authority on that.

A file is never renamed. Its name is the phase identity and is what every link
to it uses; a name repaired behind the links would be the drift this record was
split to avoid. A title repair that disagrees with the file name is reported so
the author can decide.

Matching is deliberately conservative. A log is repaired only when its code
resolves to exactly one commit; anything ambiguous is reported and left alone.

Run:

    python tests/docs/sync_log_metadata.py --check    # report, write nothing
    python tests/docs/sync_log_metadata.py            # apply
"""

from pathlib import Path
import argparse
import re
import subprocess
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from generate_phase_index import PARTS, ROOT, run_git  # noqa: E402


LOGS = ROOT / "docs" / "references" / "development" / "logs"

HEADING_RE = re.compile(r"^# (?P<title>.+?)\s*$", re.MULTILINE)
COMMIT_RE = re.compile(r"^\*\*Commit:\*\*.*$", re.MULTILINE)

# A heading's identity is its leading token run, before the ` - ` / ` — ` that
# introduces the summary.
TITLE_RE = re.compile(r"^(?P<ident>\S+)\s+[-—]\s+(?P<summary>.+)$")

PART_ALTS = "|".join(PARTS)
# `BUCHAR/3-2X`, `BUCHAR-5/5-11E`, `BUCHAR-RET`, or a bare `HARN-3`.
IDENT_RE = re.compile(
    rf"^(?:(?P<part>{PART_ALTS})(?:-\w+)?[/-])?(?P<code>.+)$"
)


def code_keys(part: str, code: str) -> set:
    """Every spelling a heading might use for one commit's code.

    A subject may carry a qualifier the heading omits (`3-2E1 follow-up` vs
    `3-2E1`) or a compound the heading truncates (`DIM1 + DIM2`), so the first
    whitespace-delimited token is registered too. Two commits reaching one
    spelling that way make it ambiguous, and the caller then refuses both.
    """
    keys = {f"{part}/{code}".lower(), code.lower()}
    if "/" in code:
        keys.add(code.rsplit("/", 1)[1].lower())
    head = code.split()[0].lower() if code.split() else ""
    if head and head != code.lower():
        keys.add(head)
        keys.add(f"{part}/{head}".lower())
    return keys


# Hash width written onto a `**Commit:**` line. Git's default `%h` width grows
# with the object count, so it is pinned here; Git still lengthens one that
# would be ambiguous.
ABBREV = 8
LOG_HASH_RE = re.compile(r"^\*\*Commit:\*\* `(?P<hash>[0-9a-f]{7,40})` "
                         r"\((?P<date>[0-9-]+)\)$")


def build_git_lookup() -> tuple[dict, set]:
    """code spelling -> (part, code, hash, date, full hash); plus ambiguous."""
    log = run_git("log", "--no-merges", "--date=short", f"--abbrev={ABBREV}",
                  "--format=%h%x1f%ad%x1f%s%x1f%H")
    subject_re = re.compile(
        rf"^(?P<part>{PART_ALTS})(?:-\w+)?"
        r"(?:[/-](?P<code>[^:\s][^:]*?))?"
        r"\s*(?::|\s-\s|\s—\s)\s*\S"
    )
    lookup: dict = {}
    ambiguous: set = set()
    for line in log.splitlines():
        if not line.strip():
            continue
        commit, date, rest = line.split("\x1f", 2)
        subject, _, full = rest.rpartition("\x1f")
        match = subject_re.match(subject)
        if not match or not match.group("code"):
            continue
        part = match.group("part")
        code = match.group("code").strip()
        record = (part, code, commit, date, full)
        for key in code_keys(part, code):
            if key in lookup and lookup[key][2] != commit:
                # Two different commits answer to one spelling; refuse both.
                ambiguous.add(key)
            else:
                lookup[key] = record
    for key in ambiguous:
        lookup.pop(key, None)
    return lookup, ambiguous


def log_files() -> list:
    """Every phase log. A closed specification filed beside one is not a log."""
    if not LOGS.is_dir():
        return []
    return sorted(
        path for path in LOGS.glob("*.md")
        if not path.name.endswith(".spec.md")
    )


def plan() -> dict:
    """Everything that would change, without touching any file."""
    lookup, ambiguous = build_git_lookup()

    repaired_heading = 0
    repaired_commit = 0
    inserted_commit = 0
    unmatched: list = []
    matched: list = []
    renames: list = []
    files: dict = {}          # path -> [(start, end, replacement), ...]
    scanned = 0

    for path in log_files():
        text = path.read_text(encoding="utf-8")
        head = HEADING_RE.search(text)
        if not head:
            unmatched.append((path.name, "file carries no `# ` title"))
            continue
        scanned += 1
        body_start = head.end()
        title = head.group("title")
        title_match = TITLE_RE.match(title)
        if not title_match:
            unmatched.append((title, "heading has no ` - <summary>` split"))
            continue
        ident_match = IDENT_RE.match(title_match.group("ident"))
        if not ident_match:
            unmatched.append((title, "no code in heading"))
            continue

        raw_code = ident_match.group("code")
        part_hint = ident_match.group("part")
        # A part-qualified heading is already unambiguous intent. Never fall
        # back to a bare code from another part (for example BUCHAR/1-2 must not
        # bind the historical BUBAS/1-2 commit). Legacy bare headings still use
        # the code-only lookup.
        keys = ([f"{part_hint}/{raw_code}".lower()]
                if part_hint else [raw_code.lower()])
        record = next((lookup[key] for key in keys if key in lookup), None)
        if record is None:
            reason = "ambiguous code" if any(k in ambiguous for k in keys) \
                else "no commit carries this code"
            unmatched.append((title, reason))
            continue

        part, code, commit, date, full = record

        # A heading code must be one token, or the heading stops parsing as
        # `<PART>/<CODE> - <summary>`. Where the commit subject carries a
        # qualifier the heading omits, keep the heading's spelling and repair
        # only the part prefix.
        heading_code = raw_code if " " in code else code
        canonical_title = (
            f"{part}/{heading_code} - {title_match.group('summary')}"
        )
        note = []
        edits: list = []
        if canonical_title != title:
            note.append(f"title -> {part}/{code}")
            edits.append((head.start("title"), head.end("title"),
                          canonical_title))
            repaired_heading += 1
            # The name is the phase identity every link uses, so it is never
            # rewritten here; a disagreement is reported for the author.
            expected = f"{part}-{heading_code}".lower().replace("/", "-")
            if path.stem.lower() != expected:
                renames.append((path.name, f"{expected}.md"))

        body = text[body_start:]
        commit_line = f"**Commit:** `{commit}` ({date})"
        existing = COMMIT_RE.search(body)
        if existing:
            # Any unambiguous abbreviation of the right commit is correct; only
            # a wrong commit or date is repaired, never the hash width alone.
            logged = LOG_HASH_RE.match(existing.group(0))
            current = (logged is not None
                       and full.startswith(logged.group("hash"))
                       and logged.group("date") == date)
            if not current and existing.group(0) != commit_line:
                note.append(f"{existing.group(0)} -> {commit_line}")
                edits.append((body_start + existing.start(),
                              body_start + existing.end(), commit_line))
                repaired_commit += 1
        else:
            note.append(f"insert {commit_line}")
            edits.append((body_start, body_start, f"\n\n{commit_line}"))
            inserted_commit += 1
        if note:
            matched.append((path.name, "; ".join(note)))
        if edits:
            files[path] = edits

    return {
        "files": files,
        "edits": sum(len(edits) for edits in files.values()),
        "entries": scanned,
        "headings": repaired_heading,
        "commits": repaired_commit,
        "inserted": inserted_commit,
        "matched": matched,
        "unmatched": unmatched,
        "renames": renames,
    }


def pending_repairs() -> int:
    """How many logs the Git history says are out of date (0 when clean)."""
    try:
        return plan()["edits"]
    except RuntimeError:
        return 0        # no Git available; nothing can be verified


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true",
                        help="report what would change and write nothing")
    parser.add_argument("--show", choices=("matched", "unmatched", "both"),
                        default="unmatched",
                        help="which entries to list under --check")
    args = parser.parse_args()

    # log files carry em dashes and arrows; a cp1250 console must not decide
    # whether this tool runs.
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8", errors="replace")

    result = plan()
    matched, unmatched = result["matched"], result["unmatched"]

    print(f"logs scanned:           {result['entries']}")
    print(f"titles repaired:        {result['headings']}")
    print(f"commit lines repaired:  {result['commits']}")
    print(f"commit lines inserted:  {result['inserted']}")
    print(f"left alone (unmatched): {len(unmatched)}")
    for name, expected in result["renames"]:
        print(f"NOTE: {name} now titles a phase whose identity is {expected}; "
              "the file is not renamed")
    if args.check:
        if args.show in ("matched", "both"):
            print("\n-- repairs --")
            for name, note in matched:
                print(f"  - {name}\n      {note}")
        if args.show in ("unmatched", "both"):
            print("\n-- left alone --")
            for name, reason in unmatched:
                print(f"  - {name[:74]}  [{reason}]")
        return 0

    for path, edits in result["files"].items():
        text = path.read_text(encoding="utf-8")
        for start, end, replacement in sorted(edits, reverse=True):
            text = text[:start] + replacement + text[end:]
        path.write_text(text, encoding="utf-8", newline="\n")
    print(f"wrote {len(result['files'])} log "
          f"file{'' if len(result['files']) == 1 else 's'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
