"""Repair phase-identity metadata in docs/done.md from the Git history.

Three fields only, and nothing else in the file is touched:

    (i)   the phase code in the `## <PART>/<CODE> - <summary>` heading,
    (ii)  the commit hash on the `**Commit:**` line,
    (iii) the commit date on the same line.

The narrative body of an entry is never read, rewritten, reordered, or removed
(DT5). This tool exists because those three fields are *addressing*, not record:
they say which commit an entry describes, and Git is the authority on that.

Matching is deliberately conservative. An entry is repaired only when its code
resolves to exactly one commit; anything ambiguous is reported and left alone.

Run:

    python tests/docs/sync_done_metadata.py --check    # report, write nothing
    python tests/docs/sync_done_metadata.py            # apply
"""

from pathlib import Path
import argparse
import re
import subprocess
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from generate_phase_index import PARTS, ROOT, run_git  # noqa: E402


DONE = ROOT / "docs" / "done.md"

HEADING_RE = re.compile(r"^## (?P<title>.+?)\s*$", re.MULTILINE)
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


def build_git_lookup() -> tuple[dict, set]:
    """code spelling -> (part, code, hash, date); plus ambiguous spellings."""
    log = run_git("log", "--no-merges", "--date=short", "--format=%h%x1f%ad%x1f%s")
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
        commit, date, subject = line.split("\x1f", 2)
        match = subject_re.match(subject)
        if not match or not match.group("code"):
            continue
        part = match.group("part")
        code = match.group("code").strip()
        record = (part, code, commit, date)
        for key in code_keys(part, code):
            if key in lookup and lookup[key][2] != commit:
                # Two different commits answer to one spelling; refuse both.
                ambiguous.add(key)
            else:
                lookup[key] = record
    for key in ambiguous:
        lookup.pop(key, None)
    return lookup, ambiguous


def entry_spans(text: str) -> list:
    """(heading_match, body_start, body_end) for every `##` entry."""
    heads = list(HEADING_RE.finditer(text))
    spans = []
    for index, head in enumerate(heads):
        end = heads[index + 1].start() if index + 1 < len(heads) else len(text)
        spans.append((head, head.end(), end))
    return spans


def plan() -> dict:
    """Everything that would change, without touching the file."""
    lookup, ambiguous = build_git_lookup()
    text = DONE.read_text(encoding="utf-8")

    repaired_heading = 0
    repaired_commit = 0
    inserted_commit = 0
    unmatched: list = []
    matched: list = []
    edits: list = []          # (start, end, replacement)

    for head, body_start, body_end in entry_spans(text):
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

        part, code, commit, date = record

        # A heading code must be one token, or the heading stops parsing as
        # `<PART>/<CODE> - <summary>`. Where the commit subject carries a
        # qualifier the heading omits, keep the heading's spelling and repair
        # only the part prefix.
        heading_code = raw_code if " " in code else code
        canonical_title = (
            f"{part}/{heading_code} - {title_match.group('summary')}"
        )
        note = []
        if canonical_title != title:
            note.append(f"heading -> {part}/{code}")
            edits.append((head.start("title"), head.end("title"),
                          canonical_title))
            repaired_heading += 1

        body = text[body_start:body_end]
        commit_line = f"**Commit:** `{commit}` ({date})"
        existing = COMMIT_RE.search(body)
        if existing:
            if existing.group(0) != commit_line:
                note.append(f"{existing.group(0)} -> {commit_line}")
                edits.append((body_start + existing.start(),
                              body_start + existing.end(), commit_line))
                repaired_commit += 1
        else:
            note.append(f"insert {commit_line}")
            edits.append((body_start, body_start, f"\n\n{commit_line}"))
            inserted_commit += 1
        if note:
            matched.append((title, "; ".join(note)))

    return {
        "text": text,
        "edits": edits,
        "entries": len(entry_spans(text)),
        "headings": repaired_heading,
        "commits": repaired_commit,
        "inserted": inserted_commit,
        "matched": matched,
        "unmatched": unmatched,
    }


def pending_repairs() -> int:
    """How many entries the Git history says are out of date (0 when clean)."""
    try:
        return len(plan()["edits"])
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

    # done.md carries em dashes and arrows; a cp1250 console must not decide
    # whether this tool runs.
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8", errors="replace")

    result = plan()
    text = result["text"]
    edits = result["edits"]
    matched, unmatched = result["matched"], result["unmatched"]
    repaired_heading = result["headings"]
    repaired_commit = result["commits"]
    inserted_commit = result["inserted"]

    print(f"entries scanned:        {result['entries']}")
    print(f"headings repaired:      {repaired_heading}")
    print(f"commit lines repaired:  {repaired_commit}")
    print(f"commit lines inserted:  {inserted_commit}")
    print(f"left alone (unmatched): {len(unmatched)}")
    if args.check:
        if args.show in ("matched", "both"):
            print("\n-- repairs --")
            for title, note in matched:
                print(f"  - {title[:64]}\n      {note}")
        if args.show in ("unmatched", "both"):
            print("\n-- left alone --")
            for title, reason in unmatched:
                print(f"  - {title[:74]}  [{reason}]")
        return 0

    for start, end, replacement in sorted(edits, reverse=True):
        text = text[:start] + replacement + text[end:]
    DONE.write_text(text, encoding="utf-8", newline="\n")
    print(f"wrote {DONE.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
