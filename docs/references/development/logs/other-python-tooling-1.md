<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/PYTHON-TOOLING-1 - A rendered page shows a `{{NAME}}` token in a form the image audit accepts

**Commit:** `6df779bb` (2026-11-27)

**Kind:** fix

**Features:** none

Specification: `docs/references/development/logs/other-python-tooling-1.spec.md`.

`OTHER/HARN-16` made `fill()` in `tests/docs/render_html_docs.py` substitute
in one pass. After that change, `using_an_ai_agent.md` rendered
`BUCHAR {{VERSION}}.` verbatim, in its own page and in `all.html`.
`check_rendered_image.py` reports every `\{\{[A-Z_]+\}\}` in rendered HTML as
an unfilled template placeholder, so
`release.py --build stable --trust none --replace-image` failed BUCHAR at its
`audit` step.

`DG-PYTHON-TOOLING-1-A` resolved on (A). Before `fill()` substitutes a value, it
now writes each `{{` that opens a token of the checker's `PLACEHOLDER` shape as
`&#123;&#123;`. The reader sees the same text. The checker is unchanged. Every
other `{{` in a value stays byte-identical. The rest of `fill()` stays as
HARN-16 left it.

## Files changed

- `tests/docs/render_html_docs.py`: the encoding in `fill()`, with a comment
  that its shape must match `check_rendered_image.py`'s `PLACEHOLDER`. The
  self-test asserts the shown token in its new form: no placeholder-shaped
  match, `html.unescape` gives back `{{C}} {{PRODUCT}}`, and the template's own
  `{{PRODUCT}}` is filled. A new assertion requires
  `<span class="p">{{</span>{{rhoc}}` to pass through byte-identical.
- `docs/decisions/documentation.md`: the record of `DG-PYTHON-TOOLING-1-A`.
- `docs/references/development/logs/other-python-tooling-1.spec.md`: the
  specification, moved from `docs/references/phases/` with its status set to
  implemented.
- `docs/references/development/logs/other-python-tooling-1.md`: this
  completion record.

## Generated files regenerated

- `out/docs/phase_index.md` and `out/docs/decision_index.md`, using
  `python tests/docs/generate_phase_index.py`.

## Validated

- Reproduced before the change. With the old renderer,
  `check_rendered_image.py --root out/docs/html-buchar --product buchar` named
  `{{VERSION}}` in exactly `all.html` and
  `languages/buchar/user/using_an_ai_agent.html`.
- `render_html_docs.py --self-test` (docs venv): 69 assertions passed.
- A render of both products, compared byte for byte with the render before the
  change. bglab is identical. BUCHAR differs in exactly the two pages, by one
  line each: `BUCHAR {{VERSION}}.` becomes `BUCHAR &#123;&#123;VERSION}}.`.
- `check_rendered_image.py --stage`, for `--product buchar` and for
  `--product bglab`: passed. Against the bare render tree (`--root`), the only
  remaining findings are example links with no `examples/` beside them, which
  the checker's docstring expects there. BUCHAR went from 296 such findings
  to 294, the difference being the two placeholder reports.
- Stable configured and built from this branch. Then the documentation was
  re-rendered and
  `release.py --build stable --trust none --replace-image` was run. BUCHAR:
  7 checks, 0 failed, 2 skipped. bglab: 11 checks, 0 failed, 2 skipped. Both
  report `documentation link closure` as ok, and both say not publishable,
  because the build is unsigned and the worktree dirty.
- `python tests/docs/check_license_headers.py`,
  `python tests/docs/validate_agent_docs.py`, and `git diff --check`: passed.
- No compiler harness run: the renderer is not part of the compiler or the
  harness.

## Remaining risk

- The web export and the site import carry the same two pages in the entity
  form. That form is standard HTML, but this phase did not exercise those two
  paths.
- The specification named a queue entry in `docs/todo.md`, but none was ever
  added, so `docs/todo.md` is unchanged.
- The editor packages were not rebuilt before the release run. The release's
  `editors` step compared them with `editors/` and passed.
