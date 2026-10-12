<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-5 - the rendered pages' brand belongs offline, not on the site

**Commit:** `da28784e` (2026-10-12)

Every rendered page put the brand - the mark and the name - as the first child
of `nav.sidebar`. Offline that is the corpus's only identity; on
`buchar-lang.org` it sat under the site header's own mark, so each
documentation page showed it twice, and the site may only insert at the
`bucle:shell-*` markers. `DG-WEB-5-A` was resolved with the maintainer as
**W3**, a header slot with fallback content, and recorded in `docs/visions.md`.
The specification is beside this log as `docs-web-5.spec.md`.

## What changed

- **`docs/authoring/page.html`.** The single `bucle:shell-header` marker became
  the pair `bucle:shell-header-begin` ... `bucle:shell-header-end`. Between
  them, `header.offline-header` carries the brand, moved out of the sidebar,
  with a 32 px mark instead of 44. The skip link moved above the slot, so it
  stays the first focus stop offline and, on the site, skips the site's
  navigation too. The begin marker's comment states the contract.
- **`docs/authoring/docs.css`.** A top bar ruled off below. Its side padding is
  `max(1.5rem, (100% - 78rem) / 2 + 1.5rem)`, which lines the brand up with the
  left edge of `.page` at every width without an inner wrapper; narrow screens
  take `.page`'s 1rem. Print hides it, as it hid the sidebar that held the
  brand before, so a printout is unchanged.
- **`tests/docs/render_html_docs.py`.** `shell_header_slot_holds_brand` asserts,
  for every rendered HTML page: one begin and one end, in order; no old single
  marker; exactly one `class="brand"`, inside the slot. The head and footer
  markers are now matched as comments rather than as substrings, because
  `bucle:shell-header` is a substring of its own successor.
- **Documentation.** `docs/visions.md` gains `DG-WEB-5-A`;
  `shipped_documentation_pipeline.md`'s change table gains a row for offline-only
  content. The spec expected the markers to be described there; they were not,
  and `web_export.py` never reads them, so nothing else in this repository
  consumed the old marker.

## Decision taken without a gate

- **The pair keeps the `bucle:shell-header` prefix.** A wrapper still searching
  for the old marker by substring finds the begin marker and keeps the offline
  header beside its own - the duplication this phase removes. The hazard and a
  non-colliding alternative were put to the maintainer before the branch was
  created, with the `shell-*` names as the default unless they objected, and
  they did not; the self-test refuses the old marker, and `buchar-lang`'s
  `SITE/DOCBRAND-1` must
  replace the slot rather than insert at it before it imports this render.

## Validated

- `render_html_docs.py --self-test`: 32 assertions over 4 rendered pages, all
  pass. The new check was mutation-tested: it refuses the previous template and
  a template with a second brand outside the slot.
- `render_html_docs.py --check`: 134 pages render. A full render to
  `out/docs/html/`: one brand on each page inspected, `index.html` and
  `all.html` included.
- Headless Edge screenshots of a rendered page at 1400 px, light and dark, and
  at 420 px, kept under `local/web5/`: the bar aligns with the sidebar and
  content column, the mark variant matches its ground in both schemes, and the
  narrow layout stacks as before.
- `validate_agent_docs.py` and `git diff --check`.
- `check_release_current.py --build dev` runs and fails four release checks -
  a dirty tree, a release record from `94bbd658` and Stable, no export - none of
  which this phase can or should satisfy: the export is made from the committed
  tree.

## Remaining risk

- The site shows one mark only once `SITE/DOCBRAND-1` replaces the slot. Until
  then a wrapper inserting at the begin marker shows the brand twice, as before.
- No re-export was made; it belongs to the committed tree, and `buchar-lang`
  re-imports it with `--replace`.
- The screenshots cover one ordinary page; the indexes and `all.html` were
  checked by assertion, not by eye.
