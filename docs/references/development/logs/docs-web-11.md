<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-11 - BUCHAR by Example: the tooling and three pilot chapters

**Commit:** `3794cd70` (2026-10-15)

BUCHAR had a dense guide, worked examples and references, and nothing that
teaches the language one idea at a time with a program a reader can copy. This
phase builds Rust by Example's form for it - one concept, one whole program,
its output, how it works, an activity, links on - with the tooling that keeps
every page proven, and three pilot chapters. Specified in
`docs/references/phases/docs-learn.md`. The maintainer resolved
`DG-WEB-11-A..D` as recommended, recorded in `docs/visions.md`: a page is a
whole program (A1); its cases are named `rbe_<nn>_<topic>` (B1); the book
joins `buchar-for-ai.md` after the guide (C1); the twenty-chapter list stands
(D).

## What changed

- **`render_snippet_docs.py`.** Book masters at
  `authoring/by_example/<nn>_<chapter>/<nn>_<topic>_master.md` render below
  `by_example/`, and only they do. Two directives: `case-source` renders a
  case's whole program minus its banner and refuses a case that is not
  compile-pass or not an `rbe_` case; `case-output` renders the case's
  `expected.stdout.txt` and refuses a case with no run golden, or one the page
  has not shown above it. Six self-test controls and two unit tests (a page
  showing a program and its output; output refused without a golden).
- **`render_html_docs.py`.** A book navigation kind: `BOOK_CHAPTER_TITLES`
  holds the twenty chapter titles, and a chapter folder it does not name is
  refused; chapters and pages are ordered by their numbers. A generated
  contents page `languages/buchar/by_example/index.html`; a *BUCHAR by
  Example* entry in the *Learn* group with its chapters beneath it; previous,
  contents and next links at the foot of every page; a card per chapter on
  the index. Book pages sit outside `nav_problems`' group rule, as example
  pages do. `bundle_pages` puts the book after the guide. Four self-test
  assertions; `docs.css` styles the pager.
- **The pilot**, six pages over three chapters, each a new compile case:
  - *Hello world and formatted output*: `rbe_01_hello_world`,
    `rbe_01_formatted_output`, the first language-side page to teach
    `io.text.format`;
  - *Units and dimensions*: `rbe_11_quantities`, `rbe_11_dimensions`, and
    `rbe_11_dimension_mismatch_bad`, the refusal the second page shows
    through a `compile-error` snippet;
  - *Symbolic computation at compile time*: `rbe_12_derivatives`,
    `rbe_12_integrals_and_roots`.
- **The shipped set.** Six pages in `shipped_docs.py` under one reason;
  `DG-INSTALL-1-H` amended with a row and a paragraph; `image_baseline.txt`
  gains thirteen paths. `validate_agent_docs.py` holds book pages to the
  example pages' AG rules - no phase or gate code, no repository-dependent
  guidance.
- The pipeline page has a row on writing a book page and one on the contents
  page; the campaign spec records the resolution and the terms WEB-12 writes
  under.

## Decisions taken without a gate

- **Pages within a chapter are ordered by number too**, not by their place in
  `shipped_docs.py`, so the numbering is the one order, as the spec intends
  for chapters.
- **A refusal is shown from its own case.** A page may show what the compiler
  refuses through a `snippet` with `outcome: compile-error` from an
  `rbe_..._bad` case, so the claim *this does not compile* is proven as the
  program beside it is.
- **No claim without a case.** Two program comments in the first drafts said
  an annotation that disagrees would not compile; no case proved it, so they
  were reworded. Every activity was compiled once from
  `local/playground/buchar/web-11/` to confirm it does what it suggests.

## Validated

- The seven `rbe_` cases: goldens written through `test.py update
  --write-missing` (parity-gated), then `--strategy parity`, 7 passed.
- `render_snippet_docs.py --check` and `--self-test`;
  `test_render_snippet_docs.py`, 6 tests.
- `render_html_docs.py --self-test`, 54 assertions; the render, 219 files;
  `--check`, 215 pages.
- `check_doc_closure.py`, 88 pages; `check_shipped_commands.py`;
  `scan_doc_constructs.py`; `check_rendered_image.py --stage`, 93 pages and
  6,862 references.
- An image staged to `out/install-web11/0.1.0`: `check_install_image.py`, 15
  checks, 877 files matching the baseline.
- `validate_agent_docs.py`, `check_license_headers.py`,
  `check_reproducible_paths.py --tracked`, `git diff --check`.
- `buchar-for-ai.md` is 328 KB with the book in it, within the 400 KB that
  `DG-WEB-9-B` set.

## Remaining risk

- `tests/ai_eval/` was not re-run, though the language bundle changed; the
  protocol asks for a run when it does. Chapter 1 now puts `fmt_fixed` in the
  language file, which is the gap the WEB-9 run found, and a re-run would show
  whether an agent finds it.
- Chapters 2-10 and 13-20 have titles and no pages. The contents page lists
  only chapters with pages, so nothing dangles, but the book reads as three
  chapters until WEB-12.
