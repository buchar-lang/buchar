<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-14 - BUCHAR by Example: a module of your own, proven Activities, the evaluation re-run

**Commit:** `b0d4780f` (2026-10-16)

`DOCS/WEB-12` left three follow-ups: no page could show a module beside its
program, every Activity was compiled once by its author and by nothing after,
and `tests/ai_eval/` had not run against the bundle the book had grown by a
third. Specified by its queue entry; the campaign is
`docs/references/phases/docs-learn.md`. Gate DG-WEB-14-A resolved at the
maintainer's choice: Activities are solved by cases the page does not show.

## What changed

- **`case-source` takes a `"file"`**, another source of the same case - a
  module the program imports from beside itself - shown without its banner.
  It refuses a file outside the case, the program itself, and `case-output`
  with one. Chapter 15 gains its second page, *A module of your own*: a
  `geometry.bu` with a private helper, and a program importing it
  (`rbe_15_own_module`). The book is 50 pages.
- **Every Activity is proven** (DG-WEB-14-A): 58 cases
  `rbe_<...>_activity` and `rbe_<...>_activity_<step>`, one per state an
  Activity asks the reader to reach, bound by a new `activity` directive that
  renders nothing. 48 are compile-pass with a run golden, 8 compile-error
  (the refusals Activities ask the reader to read), 2 runtime-error. The
  renderer refuses an Activity bound to no case, a case named for no program
  the page shows, a compile-pass solution with no run golden, `case-source`
  on a solution, and - at the end of a run - a solution no page binds. The 49
  existing pages render byte-identical; nine self-test controls and two unit
  tests.
- **Three Activities reworded** where the solving showed the text misleads:
  *Sparse matrices* says where the added `build.add` goes, so both `.nnz`
  lines change; *Derivatives* no longer asks to print a line the program
  already prints; *Complex numbers* names the `root` binding it uses.
- **`evaluate.py prepare --inside-repository`**, at the maintainer's
  instruction: a run folder outside the tree trips the antivirus shield and a
  Sandbox slows the run. The flag admits a folder below the untracked
  `local/` only; `run.json` and the record carry `location`, and the README
  states that such a run is a development measurement. `prepare` also writes
  the task folder into the prompt as an absolute path, which a relative
  `--out` had left relative.

## The evaluation

Four subagents, one per task, each handed only its prompt, in folders under
`local/ai_eval/web14/` prepared from an image staged with `cmake --install`
from the Stable tree. `buchar-for-ai.md` was 445 KB. Every task passed its
checker on the first compile: newton, primes, projectile and word_count, 7,000
to 18,000 documentation tokens read by the agents' own estimate. The record,
`tests/ai_eval/records/0.1.0/claude-opus-5-5.json`, replaces `DOCS/WEB-9`'s
for the same release and model, as the README's one-record-per-release rule
has it; WEB-9's is in history. Its provenance says `subagent`,
`inside-repository` and a dirty tree: a development measurement, not a
release's record.

## Found on the way

None is this phase's to fix; each is a note for whoever next touches the page.

- *Match*: moving `case 5:` below `else:` gives a generic parse error and a
  second one after it, not a message saying that `else` comes last.
- *Scope*: printing a name after its block reports `unknown identifier`, with
  nothing about the block having ended.
- *Enums*: an enum `match` missing a value reports B0072 (a path returns no
  value) for each function, not a non-exhaustive match.
- *For loops*: "print each odd prime with its index" - `at i` is the position
  in `primes`, 1 to 5, not among the odd primes.
- *Iterative solvers*: neither GMRES nor BiCGSTAB changes the output; the
  Activity asks the reader to check, and there is nothing to see.
- *The buchar tool*: `buchar fmt --check` on the case file also deletes the
  blank line after the repository banner, so the Activity's claim holds for
  the program the page shows and not for the case file. The known formatter
  regression, already queued.
- *Solver status*: in the final Jacobi state the printed label
  `100 iterations:` no longer matches its 1,000-iteration options.

## Validation

- `test.py update buchar compile --case ... --write-missing --build dev` for
  the 61 new cases: all parity-gated, 61 passed. `test.py run buchar compile
  --strategy parity --filter rbe_ --build dev`: 117 passed, every book case,
  refusal and solution.
- `render_snippet_docs.py` and `--check`, `--self-test`, its unit tests (13);
  `check_doc_closure.py`, `check_shipped_commands.py`,
  `scan_doc_constructs.py`, `render_html_docs.py --self-test` and a full
  render, `check_rendered_image.py --stage` (144 pages);
  `check_diagnostic_codes.py`; `check_license_headers.py`;
  `check_reproducible_paths.py --tracked`; `evaluate.py --self-test`;
  `validate_agent_docs.py`; `git diff --check`: all pass.
- `check_install_image.py --image out/install_web14`, an image staged with
  `cmake --install` from the Stable tree: 15 checks pass, oneMKL skipped as
  absent, the 978 paths equal to `image_baseline.txt` with this phase's two
  and `DOCS/WEB-13`'s fourteen, and `buchar explain` printing all seven error
  pages from the non-ASCII copy.
