<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-16 - BUCHAR by Example: recipes with `derive`

**Commit:** `72efb327` (2026-10-29)

Chapter 12 showed `@d`, `@integrate` and `@solve` on single formulas, and
nothing in the book taught `derive`, the construct that makes a derivation
reusable. This phase adds the chapter's third page, *Recipes while compiling*.
It was unscheduled, and its queue entry is the specification. No gate: the
page joins the shipped set under the book's existing reason (`DG-WEB-11-A`,
`DG-INSTALL-1-H` as amended 2026-10-15). No class.

## What changed

- **The page**, `by_example/12_symbolic_computation/03_derive_recipes.md`,
  from a new master. Its program, `rbe_12_derive_recipes`, is one recipe,
  `root_steps(f, x) -> (newton, halley)`, replayed for `x^2 - 2` and for
  Kepler's equation, with both iterations run. *How it works* is followed by
  *What a recipe is* (replayed rather than called, nothing in the
  executable, a closed body, outputs named in the header, replay at the
  import site) and *The rules a recipe follows*, at the maintainer's choice
  of proven rules over prose. Each rule is a whole program of its own:
  `rbe_12_derive_wrt` (`wrt =` against a literal name, and the placeholder
  trap), `_hygiene`, `_layered` (a recipe replaying another), `_select` (a
  literal against a free symbol) and `_log`. Three refusals follow:
  `rbe_12_derive_body_bad` (a `let` in the body, a parse error),
  `_targets_bad` (B0078) and `_recursion_bad` (B0092), the last two with
  their diagnostics quoted from the goldens. The Activity solution is
  `rbe_12_derive_recipes_activity`.
- **Links.** Pages 01 and 02 list the new page under *See also*.
- **Shipping.** `shipped_docs.py` lists the page after page 02;
  `image_baseline.txt` gains its `.html` and its `docs/markdown/` `.md`.

## Decisions taken without a gate

- **Rules are whole programs, not regions.** The first draft took the rule
  fragments from regions of one case. Three of them then depended on recipes
  declared in other regions, which is the copyability `DG-WEB-11-A1` refused
  regions for, so each rule became a case shown entire.
- **Recipe names are snake_case**, as the style contract and the standard
  library's recipes have them, where the guide's snippets use `Grad` and
  `Legendre`.

## Found on the way

None is this phase's to fix. The first two are queued as `BUCHAR/3-21` and
`BUCHAR/3-22`.

- **B0078 miscounts when a replay's result is undefined.** A placeholder
  equation, `expr {pn(g, y), ph(g, y)} = root_steps(g, y);`, makes `@d` give
  0 and Newton's step divide by it. The binding is then refused with
  *"names 2 target(s) but the 'derive' produces 1"*, because the undefined
  term seems to absorb the whole output list. The count is wrong, and the
  real cause, a non-finite result, is not named.
- **A group binding inside a `derive` body is refused, and the message is
  printed two to four times for one site.** The grammar's comment on
  `<derive_body>` says that form is admitted; semantics says *"a group
  binding inside a 'derive' body is not supported"*. The page avoids it and
  states only that a single-output recipe stands where a formula stands.
- **`render_snippet_docs.py --self-test` fails one control on a clean
  tree**: *"not refused: its mangled diagnostic quoted"*. The control relies
  on `t446_view_of_view_source_error`'s golden holding mojibake, which
  `BUCHAR/8-3` made ASCII, so nothing is left for it to refuse.
- `buchar run` finds the standard library through the working directory, so
  a program importing it runs from the repository root and not from a
  scratch folder. Recorded as an observation.

## Validated

- Dev regenerated for all three languages and rebuilt: no warnings.
- `test.py update buchar compile --case ... --write-missing --build dev` for
  the ten new cases: all parity-gated, ten passed. The goldens were written
  CRLF and converted to LF, as their `eol=lf` attribute requires.
  `test.py run buchar compile --strategy parity --filter rbe_ --jobs auto
  --build dev`: 127 passed, 0 failed.
- `render_snippet_docs.py` and `--check`: pass. `--self-test`: one failure,
  the stale control above, independent of this phase. The unit tests did not
  run, because this machine's Python has no `pytest`.
- `check_doc_closure.py` (242 pages), `check_shipped_commands.py`,
  `scan_doc_constructs.py`, `render_html_docs.py --check` (525 pages) and a
  full render (529 files), `check_rendered_image.py --stage` (247 pages),
  `render_html_docs.py --self-test` (57 assertions),
  `check_reproducible_paths.py --tracked`, `check_license_headers.py`,
  `check_diagnostic_codes.py`, `validate_agent_docs.py`, `git diff --check`:
  all pass.
- Not run: the full BUCHAR compile suite (only cases and documentation
  changed), and an installed image (`check_install_image.py`).
