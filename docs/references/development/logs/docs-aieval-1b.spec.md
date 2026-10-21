<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/AIEVAL-1B - the for-ai set an agent reads in few requests

Specification of a closed phase; its log is beside it.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open, gates DG-AIEVAL-1B-A..C resolved (2026-10-21,
`docs/visions.md`).** Runs before `DOCS/AIEVAL-2` fixes its tasks, and tunes
on the pilot's four tasks only, never on that study's.

## Why

The pilot (`docs/references/development/logs/docs-aieval-1.md`) measured a
BUCHAR session's median input at 222k tokens against 38k for the other
languages. Its Claude Code transcripts show where it goes:

- **Not reading.** Peak context was 30-48k against a 10k baseline, so a
  session held 20-37k tokens of documentation, never the whole 122k of
  `buchar-for-ai.md`.
- **Round trips.** 8-19 requests against 2-4, each resending the context.
  Every session ran the same loop: read `index.md`, grep every heading of the
  bundle for line numbers, then four to ten `Read` calls at guessed offsets
  and lengths, then small greps for `not`, `pi`, a dimensionless quantity.
- **A polluted heading search.** 305 lines of `buchar-for-ai.md` start with
  `# `; 67 are sections and the rest are BUCHAR comments in code. The heading
  grep returned 11-17 KB, the largest single read of each session.

## What the phase builds

Four files replace the three of `DG-WEB-9-B` in `docs/for-ai/`:

| File | Role | Read as | Built from |
| --- | --- | --- | --- |
| `buchar_ai_essentials.md` | What a typical program needs | whole, first | a snippet-first master, then the Python comparison and the limits pages |
| `buchar_ai_index.md` | One line per section: file, line range, heading path, the synonyms an agent searches with | by grep, never whole | generated from the two bundles and the authored synonym table |
| `buchar_ai_reference.md` | Today's `buchar-for-ai.md` | by range | unchanged pages, unchanged order |
| `buchar_ai_anthology.md` | Today's `buchar-examples-for-ai.md` | by range; optional copy | unchanged pages, unchanged order |

`AGENTS.md` states one protocol: read the essentials whole; grep the index for
anything else and read that range; on a refusal run `buchar explain <code>`.
The instruction to read the whole reference before writing goes.

## Stages

1. **A - the index and the names.** Rename the bundles; generate
   `buchar_ai_index.md` with line ranges, its anthology lines in a part of
   their own that says they need the optional file; `AGENTS.md`, `README.md`,
   the agent page, the image checks, the image baseline, the eval harness and
   the pipeline reference follow the names. `check_rendered_image.py` checks
   every range against the file it names.
2. **Measure A.** The pilot's four tasks, BUCHAR lane, both agents, one
   session each, from a staged image; compared with the pilot's BUCHAR cells.
3. **B - the essentials.** A master under
   `docs/languages/buchar/authoring/`, snippets from passing cases, a Traps
   section, rendered by `render_snippet_docs.py`; the bundle appends
   `coming_from_python_matlab_fortran` and `current_limits`. A budget in
   `check_rendered_image.py` holds it near 15k tokens.
4. **Measure A+B** as in 2.

## Constraints

- The reference and the anthology keep every page and its order: this phase
  changes how an agent reaches the text, not the text.
- The essentials file obeys LA7: no phase code, no rationale, no construct the
  grammar refuses, every output in a trailing comment from a case.
- The published pilot page keeps the old names: they are what its sessions
  held.
- Measurement records stay internal; the phase log carries the numbers.
- `buchar-lang` is told the new names when the phase lands; it imports the
  export and links the for-ai page, not the files.
