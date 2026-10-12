<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-5 - the rendered pages' brand belongs offline, not on the site

Specification. Queue entry: `docs/todo.md`.

## Why

`docs/authoring/page.html` puts the brand - the BUCHAR mark and name, `<a
class="brand">` - as the first child of `nav.sidebar` on every page,
`all.html` and both indexes included. Offline it is the corpus's only
identity. On `buchar-lang.org` the site shell's header carries the same mark
directly above it, so every documentation page shows it twice. The site may
insert at the three `bucle:shell-*` markers and change nothing else (its SB1),
so the change is the renderer's.

## Gate DG-WEB-5-A - how the offline brand stays off the site

| Option | Shape | Trade-off |
| --- | --- | --- |
| W1 | `render_html_docs.py --target web`, passed by `web_export.py`, fills a `{{BRAND}}` placeholder with nothing | Nothing changes on the site. It breaks DG-HELP-1-K's "one generator, two destinations, same bytes": the pages differ by destination, and `check_release_current.py` sees rendered docs only through commit and dirty, so it would not notice the variants drifting |
| W2 | The brand is wrapped in `<!-- bucle:offline-begin -->` ... `<!-- bucle:offline-end -->`; the site drops the marked region | The same bytes in both destinations. Widens the site's SB1 from "insert" to "insert, and drop marked regions", which `buchar-lang` implements in `SITE/DOCBRAND-1` |
| W3 | `bucle:shell-header` becomes a begin/end pair whose content is the offline header, a top bar with the brand moved out of the sidebar. The site replaces the slot's content with its own header | The same bytes. One rule: the offline header is the default content of the slot the site fills - a slot with fallback content - so any later offline-only chrome has a place. It changes the offline layout as well as the markers, and `SITE/DOCBRAND-1` changes `check_wrap.py` to match |

**Recommendation: W3.** It keeps DG-HELP-1-K's same-bytes rule and states the
relationship as it is: the site's header replaces the offline header. W2 does
the same for one element only, and W1 gives up the property the export is
built on.

## Scope

- `docs/authoring/page.html` and `docs.css`: the brand's new place (W2, W3) or
  placeholder (W1). The offline layout is reviewed in light and dark.
- `render_html_docs.py`: the self-test asserts the new markers, paired, once
  per page, and the old single markers no longer (W2, W3). Under W1 it asserts
  both targets.
- The contract's statement wherever the markers are described:
  `docs/references/development/shipped_documentation_pipeline.md`, and the
  page template's own comment.
- A re-export for `buchar-lang`, which runs `SITE/DOCBRAND-1` under W2 or W3.

## Validation

`render_html_docs.py --self-test` and `--check`, the documentation validator,
`check_release_current.py`, a rendered preview offline, and the site's
`check_wrap.py` on its side.
