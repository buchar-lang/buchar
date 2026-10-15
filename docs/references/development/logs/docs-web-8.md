<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-8 - the AI bundle carries code intact

**Commit:** `9909dd1b` (2026-10-14)

Four fresh agents, each confined to a project folder holding only the shipped
`CLAUDE.md`, `index.md` and `buchar-for-ai.md`, wrote working BUCHAR - primes,
a projectile with units and drag, Newton's method with `@d` and
`@integrate`, a word count with `assoc` and a record - but three of the four
needed a second compile, and every one met corrupted code in the bundle. The
cause was `build_bundle`'s two Markdown rewrites, applied to the whole page
text: link stripping turned every `name[params](operands)` inside a code block
into `nameparams` (`@d[x](f)` became `@dx`; 317 code lines), and heading
demotion turned every BUCHAR `#` comment into `##`. The phase is specified in
`docs/references/phases/docs-learn.md`; it had no gate.

## What changed

- **`tests/docs/check_doc_closure.py`** gains `code_runs`, a lossless
  partition of a page into prose and code by the module's existing fence and
  indented-block rules, `code_blocks`, and `altered_code`, which names the code
  blocks of a derived text that no source holds verbatim. One definition of
  "what is code" now serves the closure check, the bundle and the image check.
- **`tests/docs/render_html_docs.py`**: `build_bundle` builds each section
  through `bundle_section`, which rewrites prose runs only and leaves code
  spans untouched inside them; it writes a contents list of the sections under
  the header, because a search for `#` also finds every program comment; and
  it refuses to produce a bundle whose code `altered_code` reports. Six
  self-test assertions cover the section form, a code span shaped like a link,
  a fenced block byte for byte, and the detector.
- **`tests/docs/check_rendered_image.py`**: `check_agent_bundle` asks the same
  of an image against its shipped `markdown/` tree; `check_agent_index`
  resolves the index's new `§ **<heading>**` targets against the bundle's
  headings, requiring each to name exactly one, and refuses the old `G#` and
  `../markdown/` forms. The old check never saw the three `../markdown/`
  targets at all, because each sat inside a code span its regex could not
  start in.
- **`docs/authoring/for-ai/index.md`** names bundle headings, qualified as
  *section › heading* for the two guide headings that recur in the examples.
  **`README.md`** lists `index.md` in the copy workflow; **`AGENTS.md`** and
  **`bundle_header.md`** say what the bundle holds and in which order, name its
  sections by their titles, and state the snippet claim as it is - compiled,
  parsed, or refused with the message in the trailing comment.
- **Content the agents found missing**, each confirmed by the Dev compiler:
  - the guide: a reciprocal dimension (`quantity[1 / meter]`); strings compare
    for equality only while a `char` is ordered; a source unit belongs to a
    declaration and is refused in an assignment; a closed `expr` is already a
    value and `@init` refuses it. Seven cases, `guide_reciprocal_unit_good`,
    `guide_string_order_good`/`_bad`, `guide_source_unit_good`/`_assign_bad`,
    `guide_closed_expr_good`/`_init_bad`.
  - `current_limits.md`: *Strings and sorting* - no string ordering, no sort,
    no case conversion.
  - `builtins.md`: `ord` takes an enum or a `char`, as its diagnostic says.
  - `ai072_ref_an_alias_for_existing_storage` declares the `p` its `ref p.a`
    line used; the corrected program compiles and runs.
- **`shipped_documentation_pipeline.md`** lists `index.md` and the two new
  image checks.

## Decisions taken without a gate

- **The contents list.** Not in the specification. Every agent built its own
  table of contents with `grep '^#'`, and with the code carried intact that
  search returns program comments at column zero; a generated list is the one
  table of contents that cannot. Two re-evaluation agents named it as their
  most useful find.
- **Inline code is protected as well as blocks.** The prose of
  `current_limits.md` itself carried `` `view[T, ...](collection)` ``, which the
  old rewrite stripped; a fence-only fix would have left it broken.
- **The string-ordering case was split.** Its first form put a `true true`
  output comment on a line of a program that never runs, a claim no golden
  verifies. The positive line moved to its own case, whose stdout is compared.

## Measured after the change

The same four tasks, re-run by fresh agents against the new `for-ai/` files:
**all four compiled on the first attempt**, against one in four before; none
met a corrupted snippet; every `§` reference resolved. The projectile agent
found `quantity[1 / meter]` by search and the word-count agent planned around
*Strings and sorting* rather than discovering it as a diagnostic. Programs and
outputs are kept untracked under `local/playground/buchar/web-8/`.

Remaining observations, none of them a defect in a shipped claim: no page says
`range(a, b)` excludes `b`; string `+` is shown only through `+=` and prose; a
`vector[quantity[...], n]` element type and unary minus on a quantity are
accepted but never shown.

## Validated

- `render_html_docs.py --self-test`: 41 assertions pass; the full render
  writes 203 files with the code guard satisfied.
- `check_doc_closure.py`: 81 shipped pages resolve; `--self-test` 7 controls.
- `check_rendered_image.py --stage`: 85 pages, every reference resolves, the
  bundle carries no altered code, every index heading resolves once. Against
  the old 0.1.0 image, as a negative control, it reports the stale index
  targets and 139 altered code blocks.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`,
  `check_license_headers.py`, `check_reproducible_paths.py --tracked`,
  `git diff --check`: pass.
- Harness, Dev build regenerated first: the seven new cases' goldens written
  through `test.py update` (parity-gated); every `guide_` case under `parity`,
  22 passed; BUCHAR frontend under `parity`, 201 passed; the complete BUCHAR
  compile suite under `hardcoded`, 1386 passed, 0 failed.

## Remaining risk

- The published 0.1.0 install image and web export still carry the old bundle
  until the next release render; `check_rendered_image.py` now refuses them.
- `index.md`'s synonyms remain authored and unchecked; only its targets are.
