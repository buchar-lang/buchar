<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-12 - BUCHAR by Example: the remaining chapters

**Commit:** `bc877c35` (2026-10-15)

`DOCS/WEB-11` built BUCHAR by Example's format and three pilot chapters. This
phase writes the other seventeen of `DG-WEB-11-D`'s list on that format:
43 pages, each one concept shown as one whole program that is a compile case
under `parity`, with the output the harness compares. The book is now 49
pages over all twenty chapters. Specified in
`docs/references/phases/docs-learn.md`; no gate of its own. One decision was
the maintainer's, on the bundle budget below.

## What changed

- **43 pages** under `docs/languages/buchar/authoring/by_example/`, chapters
  2 to 10 and 13 to 20, two or three pages a chapter and one for chapters 15
  and 20, rendered to `docs/languages/buchar/by_example/`.
- **51 cases** `tests/buchar/cases/compile/rbe_<nn>_<topic>/`: 43 programs and
  8 `_bad` cases, the refusals a page shows through a `compile-error`
  snippet. Goldens written through `test.py update --write-missing`, which
  runs the parity gate first.
- **`case-args` and `case-stdin`**, two more kinds beside `case-output` in
  `render_snippet_docs.py`. A program that reads its command line or its
  standard input shows what the harness gives it - `args.json` as the
  `buchar run main.bu -- ...` command that passes it, `stdin.txt` as text -
  instead of the page restating it by hand, which two drafts did. Four
  self-test controls.
- **The budget of `buchar-for-ai.md`.** With the whole book after the guide
  it is 432 KB, past `DG-WEB-9-B`'s 400 KB. The maintainer raised the budget
  to 500 KB rather than move the book out (`docs/visions.md`, the gate
  amended), and `check_rendered_image.py` now refuses a language file past
  it; checked against a 400 KB budget, it reports this one.
- `shipped_docs.py` lists the 43 pages; `image_baseline.txt` gains 86 paths;
  the pipeline page names the two new kinds.

## How it was written

The pages were drafted by four agents in parallel, one per chapter range,
each confined to its chapters' playground, cases and masters and forbidden
the harness, the renderers and Git, from a brief requiring every claim to be
shown by the program, its output or the guide. Every program and every
Activity was compiled and run while drafting. Goldens, rendering, the shipped
set and every check were done once, serially, by the coordinating session,
which then read every page against its program, its output and the guide or
reference it leans on. That review changed:

- **`rbe_03_ref`**, rewritten. Chapters 3 and 7 both taught `ref` and `own`
  parameters with the same two functions; chapter 3, *Bindings*, now teaches
  `ref[T]` aliases of a variable, an array element and a record field, which
  it had claimed in a sentence and not shown.
- **Two claims narrowed.** *Narrowing is always written as a call* holds for a
  variable; a `let` folded from a constant narrows silently (below), so the
  page and its `_bad` case's comment now say *variable*.
- **Repository paths removed.** The file and plotting programs wrote below
  `out/test/`, the harness's own folder, and their pages told a reader to
  create it; `check_shipped_commands.py` refused all ten uses. The harness runs
  each case in its own folder, so the programs now write bare file names.
- **Two titles changed**, *Command-line arguments* and *Complex numbers*,
  which repeated guide headings that `for-ai/index.md` names, so a search for
  either found two sections; `check_rendered_image.py` caught both.

## Found on the way

None is this phase's to fix. Each now has a queue entry in `docs/todo.md`,
joined where they share files: `BUCHAR/1-80` (the four compiler acceptance
defects), `BUCHAR/1-81` (string conversion, `insert`/`delete`'s `ref`, which
statuses must be used - three gates), `BUCHAR/1-82` (the misleading
diagnostics in `json_hooks.cpp`), `BUCLE/SYNERR-6` (a keyword used as a name),
`CLI/BANNER-1` (the banner on standard output) and `DOCS/WEB-14` (a module
beside `main.bu` on a page, and the Activities). Those marked *reproduced* were
rerun by the coordinating session.

- **Compiler.**
  - A `for` loop over a `ref` collection parameter is refused,
    `for-in range is not iterable`, though the same loop over a plain
    parameter compiles (*reproduced*).
  - A `def` whose every path returns inside a `match` that lists every value
    is refused, `must return a value on all paths`, against the guide's
    *list all four, or add else* (*reproduced*).
  - `range` accepts and ignores a third and fourth argument:
    `range(0, 10, 5)` counts 0 to 9 with no diagnostic (*reproduced*).
  - `let byte: uint8 = measured;` compiles when `measured` is a `let` folded
    from a constant, and prints 200; with `var` it is refused, as the guide's
    *narrowing never happens by itself* says it always is (*reproduced*).
  - `int` and `float` on a string work and are documented nowhere;
    `int("abc")` is 0, `int("12abc")` is 12, and `float(input())` past the
    end of input is 0, each silently.
  - Only `io_status` must be used; a `numerical_status` or a user enum
    returned and dropped compiles without a word.
- **The command line.** `buchar fmt` writes its two-line banner to standard
  output with the formatted source, as `buchar run` does before a program's
  output, so `buchar fmt main.bu > formatted.bu` writes a file that does not
  parse. The page recommends `--in-place`.
- **Documentation.** `reference/builtins.md` gives `insert(text, ref target,
  index)` and `delete(ref target, ...)`, and the compiler refuses that `ref`
  with `string builtin requires a string argument` (*reproduced*); the guide's
  form without it compiles. The guide's name-hiding message differs from the
  compiler's.
- **Diagnostics that mislead.** A keyword used as a name - `record`, `at`,
  `unit`, `show` - gets a parser-internal message; a private or alias-only
  name is *not callable*; `print` of a collection names an internal type
  spelling; `swap` is reserved; a tuple assignment needs parentheses.
- **Tooling.** `case-source` shows only `main.bu`, so no page can show a
  module the program imports from beside itself; chapter 15 has one page,
  on standard imports and private names, until it can.

## Validated

- The 58 `rbe_` cases under `--strategy parity`: 58 passed.
- `render_snippet_docs.py --check` and `--self-test`;
  `test_render_snippet_docs.py`.
- `render_html_docs.py --self-test`, 54 assertions; the render, 305 files;
  `--check`, 301 pages.
- `check_doc_closure.py`, 131 pages; `check_shipped_commands.py`;
  `scan_doc_constructs.py`; `check_rendered_image.py --stage`, with the new
  budget and its 400 KB negative control.
- An image staged to `out/install-web12/0.1.0`: `check_install_image.py`, 15
  checks, 963 files matching the baseline.
- `validate_agent_docs.py`, which holds book pages to the AG rules;
  `check_license_headers.py`; `check_reproducible_paths.py --tracked`;
  `git diff --check`.

## Remaining risk

- The Activities were compiled once each by their drafting agent, not by the
  harness; one that stops working later fails nothing.
- `tests/ai_eval/` was not re-run, though the language bundle grew by a third.
- The defects above are documented around rather than fixed; a page that
  avoids one (an index loop instead of a `for` over a `ref` list, `else` in a
  `match` that lists every value) should be simplified when it is fixed.
