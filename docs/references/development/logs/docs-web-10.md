<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-10 - the shipped documentation takes the Learn shape

**Commit:** `6265eb3c` (2026-10-14)

The sidebar and the index of the shipped documentation were grouped as the set
had grown: Start, Guide, Reference, Commands, Going further, How BUCHAR is
built, then generated Examples and Benchmarks groups. The Commands group named
four pages that no longer ship; `installed_editor_support` was in no group, so
it fell into a catch-all *More* and had no card on the index; and every card
carried `shipped_docs.REASON`, so an installation's index showed its reader
`DOCS/WEB-9: ...`, `DG-LICENCE-F's reasoning ...` and `DG-INSTALL-1-E's E1 ...`.
Specified in `docs/references/phases/docs-learn.md`. Gate `DG-WEB-10-A`
resolved by the maintainer as **A1**, with the card text decided beside it;
both recorded in `docs/visions.md`.

## What changed

- **`NAV_GROUPS`** in `tests/docs/render_html_docs.py` is five groups, each
  `(label, id, stems)`: *Get started*, *Learn*, *Use*, *Go deeper*, *For AI*.
  The example index and its bundles are one nested entry of *Learn*
  (`EXAMPLES_GROUP`), the benchmark index and its sets one of *Go deeper*
  (`BENCHMARKS_GROUP`); `docs.css` indents the nested list.
- **`nav_problems`** refuses a render of the shipped set when a shipped page
  is in no group or in two, or a group names a stem that no shipped page, or
  more than one, answers. The *More* fallback is gone: there is nothing left
  for a forgotten page to fall into, and the four dead Commands stems are
  gone with it.
- **The index.** Each group is an `h2` carrying its id - `get-started`,
  `learn`, `use`, `go-deeper`, `for-ai` - and the example bundles and
  benchmark sets are `h3` sections (`examples`, `benchmarks`) of their group.
  Every card carries the page's lead sentence through the existing
  `lead_sentence`, as the examples index does; `REASON` is no longer printed.
- Seven self-test assertions: the shipped set satisfies `nav_problems`; an
  ungrouped page and a group naming an unshipped page are each refused; an
  index heading carries its id; a card is the lead sentence and not the
  `REASON`; the examples nest under *Learn* and the benchmarks under *Go
  deeper*; no catch-all group appears.
- `DG-INSTALL-1-H` amended (its index "carries the one-line reason each page
  is in the set" no longer holds); the pipeline page states the group ids as
  part of the export contract; the campaign spec notes that WEB-11's book
  joins *Learn* the way the examples do.

## Decisions taken without a gate

- **Membership.** The gate fixed the names; the placement followed the
  specification's lists, with three calls it did not make:
  `installed_editor_support` in *Get started* (setting up the editor is a
  first step), `diagnostics_and_pitfalls` in *Use* (where the error index will
  join it), and `compiler-output` in *Go deeper* beside the external solvers.
- **Ids are stable, labels are not.** The site's Learn hub links to the
  index's group ids, so the id, not the label, is the contract.
- **No page's prose was changed for its card.** Every lead sentence read as a
  usable summary; the weakest - the style contract's *This contract governs
  new and substantially changed BUCHAR source* - is accurate, and rewriting
  page openings for the index was not asked for.

## Validated

- `render_html_docs.py --self-test`, 50 assertions; the full render, 206
  files; `--check`, 202 pages.
- `check_rendered_image.py --stage`, 86 pages and 6,078 references;
  `check_doc_closure.py`, 82 pages; `render_snippet_docs.py --check`.
- `validate_agent_docs.py`: passes once the `DOCS/WEB-8` and `DOCS/WEB-9`
  logs are synced to their commits, which is those phases' pending hash
  record and was left untouched here; `check_license_headers.py`;
  `git diff --check`.
- The image's path set is unchanged - the phase rewrites `index.html`, every
  page's sidebar and `docs.css`, and adds no file - so the install image was
  not re-staged.

## Remaining risk

- `buchar-lang`'s Learn hub does not exist yet; the ids are a contract with a
  consumer that has not been written. `SITE/DOCBRAND-1` still precedes any
  import of a current export.
- Lead sentences are as good as each page's opening; a page whose opening is
  rewritten changes its card, which is the intent and is not reviewed
  separately.
