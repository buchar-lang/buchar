<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/PYTHON-TOOLING-1 - A rendered page shows a `{{NAME}}` token in a form the image audit accepts

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Kind:** fix

**Status:** implemented. The log is
`docs/references/development/logs/other-python-tooling-1.md`. Defined by
prompt, not scheduled. Branch `claude/OTHER/PYTHON-TOOLING-1`, created by the
maintainer.

**Depends on:** `OTHER/HARN-16` (`05c62e02`) in the branch's `integration`
baseline. Without it the defect does not reproduce.

## Defect

On `integration`,
`python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image`
fails BUCHAR at its `audit` step. bglab passes.

`OTHER/HARN-16` made `fill()` in `tests/docs/render_html_docs.py`
substitute in one pass, so a value is never searched again. That was its
intent. As a result, `docs/languages/buchar/user/using_an_ai_agent.md:62`
now renders verbatim as `BUCHAR {{VERSION}}.`. Before HARN-16 it rendered as
`BUCHAR 0.1.`. The line appears in two pages:
`languages/buchar/user/using_an_ai_agent.html` and `all.html`.

`tests/packaging/check_install_image.py` runs
`tests/docs/check_rendered_image.py` over the image's `docs/`. That checker's
`PLACEHOLDER` (`\{\{[A-Z_]+\}\}`) reports every match in rendered HTML as
`unfilled template placeholder`. So the renderer now emits text the checker
refuses. HARN-16 validated by comparing renders and ran no image audit, so the
conflict went unseen.

## Decision DG-PYTHON-TOOLING-1-A (resolved: A)

The renderer and the checker disagree about whether a page may show a token
shaped like a placeholder.

- **A - the renderer writes the token's braces as HTML entities; the
  checker is unchanged.** Chosen. The reader sees the same text, the checker
  keeps refusing every real template leak, and HARN-16's intent holds.
- **B - the checker scans only what the template owns.** Rejected. The
  checker would have to model the template, and it would become weaker.
- **C - reword the page so it shows no token.** Rejected. It leaves the
  mismatch in place for the next page that shows one.

Record the gate in the home given by
`python tests/docs/decision_routes.py tests/docs/render_html_docs.py`.
The phase log keeps the outcome only.

## The change

1. **`fill()` in `tests/docs/render_html_docs.py`.** Before substituting a
   value, rewrite every `{{` that opens a token of the placeholder shape as
   `&#123;&#123;`. The shape is `{{` followed by `[A-Z_]+}}`, for example with
   `re.sub(r"\{\{(?=[A-Z_]+\}\})", "&#123;&#123;", value)`. Everything else
   about `fill()` stays as HARN-16 left it:
   - the template is scanned for its own placeholders;
   - a template placeholder with no value raises `RenderError`;
   - a value is never searched for placeholders;
   - a value the template does not name is ignored.

   Constraints:
   - **Encode only that shape, never every `{{`.** The current BUCHAR render
     holds 68 occurrences of `{{`, including Pygments'
     `<span class="p">{{</span>` and example 12's `{{rhoc}}`. None of them has
     the shape, and each must stay byte-identical.
   - **The shape is the checker's `PLACEHOLDER`.** State in a comment at the
     encoding site that it must match `check_rendered_image.py`'s
     `PLACEHOLDER`. Do not import across the two scripts, and do not change
     the checker.
   - **Where entities are decoded.** `&#123;` is decoded in element text and
     in attribute values. It is not decoded inside `<script>`, `<style>` or
     HTML comments. Both current tokens sit in Pygments-highlighted `<pre>`
     text. The byte comparison under Validation proves that no other context
     is reached.

2. **Self-test.** HARN-16's assertion "a page may show a {{NAME}} token,
   verbatim" changes its expected bytes along with the contract. It does not
   get weaker:
   - The filled output contains no `PLACEHOLDER`-shaped match.
   - `html.unescape` of the shown value gives back `{{C}} {{PRODUCT}}`.
   - The template's own `{{PRODUCT}}` is still filled.

   Add one assertion: a value holding `{{rhoc}}` and
   `<span class="p">{{</span>` passes through byte-identical. The assertions
   "every template placeholder filled" and "a template placeholder with no
   value fails the render" stay unchanged.

**Out of scope:**
- `check_rendered_image.py`, `check_install_image.py` and `release.py`;
- `using_an_ai_agent.md` and `docs/authoring/for-ai/*.md`;
- the Markdown copies the renderer fills with `.replace("{{VERSION}}", ...)`;
- example 12's `{{rhoc}}` workaround;
- HARN-16's log, which is immutable under DT5.

## Validation

Run each step in the phase worktree, and keep every artefact under
`local/tmp/PYTHON-TOOLING-1/` or `out/`.

1. **Reproduce first.** Before editing, render with
   `out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py`. Copy
   `out/docs/html-buchar/` and `out/docs/html-bglab/` to
   `local/tmp/PYTHON-TOOLING-1/before/`. Then run
   `python tests/docs/check_rendered_image.py --root out/docs/html-buchar --product buchar`.
   It must fail, and it must name `{{VERSION}}` in exactly those two pages.
2. `render_html_docs.py --self-test`, using the docs venv, passes every
   assertion.
3. **Compare renders.** Render both products again and compare them byte for
   byte with `before/`:
   - bglab: identical.
   - BUCHAR: exactly the two pages differ, by one line each, `{{VERSION}}`
     becoming `&#123;&#123;VERSION}}`.

   Any other difference is a defect of this phase.
4. `check_rendered_image.py` passes for `--product buchar` and for
   `--product bglab`.
5. **End to end.** Make sure the Stable tree is built from this branch
   (`cmake --build --preset build-llvm-mingw-release-stable`). Re-render
   (installer_from_scratch.md step 5), then run
   `python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image`.
   The required result:
   - both products report `0 failed`;
   - BUCHAR's audit reports `documentation link closure` as ok;
   - each record says not publishable, which is expected: unsigned and dirty.
6. `python tests/docs/check_license_headers.py`,
   `python tests/docs/validate_agent_docs.py`, and `git diff --check`.

No compiler harness run is required, because the renderer is not part of the
compiler or the harness.

## Completion

- Write the phase log `docs/references/development/logs/other-PYTHON-TOOLING-1.md`, with
  **Kind:** fix and **Features:** none.
- Remove the queue entry from `docs/todo.md`.
- Regenerate `out/docs/phase_index.md` with
  `python tests/docs/generate_phase_index.py`.

Expected files changed:
- `tests/docs/render_html_docs.py`;
- the decision home;
- `docs/todo.md`;
- this specification;
- the phase log.

**Known remaining risk:** the web export and the site import carry the same
two pages with the entity form. That form is standard HTML, but this phase
does not exercise those two paths.