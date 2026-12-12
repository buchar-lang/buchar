<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/HARN-16 - The HTML renderer refuses a page that shows `{{NAME}}`

**Commit:** `2844a4d3` (2026-11-26)

**Kind:** fix

**Features:** none

`render_html_docs.py` `fill()` put a page into its template with one
`str.replace` per value, in order, and then searched the result for
`\{\{([A-Z_]+)\}\}`. Any match raised "template placeholder(s) never filled".
`BUCHAR/7-28` met the visible form: example 12 printed the `@text` of a 1 x 1
Jacobian, `{{C}}`, and the render stopped with `{'C'}`.

The same mechanism had a silent form. A value replaced early was searched again
by every later replacement. So a page that showed the token of a later value,
such as `{{VERSION}}`, had it filled with that value and was not refused. One
shipped page relied on this without saying so.
`docs/languages/buchar/user/using_an_ai_agent.md` shows the `AGENTS.md`
template, "shown as it is". Its prose says the *installed* copy states the
release. The rendered page nevertheless showed `BUCHAR 0.1.` where the template
reads `BUCHAR {{VERSION}}.`.

`fill()` now makes one pass over the template. Only the template's own
placeholders are tokens, and each is replaced once by its value, which is never
searched again. A placeholder in the template with no value still raises the
same error. A value the template does not name is still ignored, as before.

The page now shows the template's line verbatim, as its prose describes. This
is the only change to rendered output. Example 12 of `BUCHAR/7-28` keeps its
`{{rhoc}}` workaround; it renders the same either way.

## Files changed

- `tests/docs/render_html_docs.py`: `fill()` substitutes in one pass and checks
  the template, not the result. Two self-test assertions: a value showing
  `{{C}}` and `{{PRODUCT}}` comes through verbatim while the template's own
  `{{PRODUCT}}` is filled, and a template placeholder with no value fails the
  render.
- `docs/todo.md`: the queue entry, removed on completion.
- `docs/references/development/logs/other-harn-16.md`: this completion record.

## Generated files regenerated

- `out/docs/phase_index.md`, using `python tests/docs/generate_phase_index.py`.

## Validated

- `render_html_docs.py --self-test` (docs venv): 66 assertions passed before
  the change, and 68 after it.
- A full render of both products with the renderer before and after the change,
  compared byte for byte. `bglab`: 42 files, identical. `buchar`: 541 files,
  all exit 0. Two files differ, each by one line:
  `languages/buchar/user/using_an_ai_agent.html` and its copy in `all.html`,
  `BUCHAR 0.1.` becoming `BUCHAR {{VERSION}}.`.
- `python tests/docs/check_license_headers.py`: passed.
- `python tests/docs/validate_agent_docs.py`: one error, present on the branch
  before this phase. DT5 finds the log of `OTHER/HARN-15`, committed as
  `0c016ccd`, still `pending`. Nothing else is reported.
- `git diff --check`: passed.
- No build or harness run: the renderer is not part of either.

## Remaining risk

- The shipped page `using_an_ai_agent.html` changes one visible line. A reader
  of it now sees the placeholder, not the release. The release is stated on
  the installed copy, and in the page's footer.
- The installation images and web export carry the old line until they are
  rebuilt from `integration`.
