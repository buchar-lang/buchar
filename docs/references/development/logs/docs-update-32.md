<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-32 - the statements the website will quote agree

**Commit:** `aae917ee` (2026-10-11)

`buchar-lang.org` states nothing about the compiler that a page in its import
does not, so four pairs of pages that contradicted each other had to agree
before its Features page cites them. Each was settled at the code, on a Dev
build regenerated and rebuilt for this phase, never by choosing the more
flattering page.

## What was settled

- **`min`/`max` and dimension agreement.** The guide's dimensions snippet said
  `min` and `max` require their arguments to agree, as `atan2` does. They do
  not: the concrete hook in `json_hooks.cpp` checks agreement for `atan2` only,
  and `@dimcheck` alone checks `min`/`max`. `max(a, t)` of 2 meters and
  3 seconds prints `3 [meter]`. The probable gate was answered by correcting
  the guide, as recommended: the comment in `ai135` and `ai136` now says only
  that `min` and `max` of two lengths is a length, with the line count kept so
  `ai136`'s error golden does not move. The check itself stays an unowned
  defect in `todo.md`, now naming its site and class H, and the snippet can say
  so again once it lands.
- **The Symbolic VM is not incomplete.** `language_overview.md` and
  `tests/known_limitations.md` said the stage that eliminates symbolic nodes
  before BIR is not complete. `symbolic-eliminate` and `symbolic-render` run
  in both modes, at least 189 compile cases use a bracketed `@` operator, and
  `implementation_status.md` already said so. Both pages now describe it as
  the code runs it, and point at `current_limits.md` for what an operator
  declines.
- **Which direct factorisations ship.** `implementation_status.md` said the
  lifecycle used the dense reference backend and that sparse providers were
  future work. `buchar_direct_provider_v1.h` was right: a native sparse LU and
  a native sparse Cholesky (LLT, pivot-free LDLT) ship and are what `native`
  selects; QR is the dense reference's alone, selected explicitly and never a
  fallback; SuperLU and oneMKL PARDISO are optional providers under `auto` and
  `external_required`. The bullet now says that.
- **`current_limits.md` gained *Physical units*.** The four unit-system
  defects, re-run on this build. Two of the `todo.md` statements were no longer
  exact and were corrected from the reproductions:
  - `rebase`/`show` in the second of two top-level blocks does not quietly
    convert the first block's quantities; it tries to, and a quantity it cannot
    convert refuses the program with `cannot fully convert 'j'`.
  - "In a `def` it takes every quantity of the frame" cannot be written any
    more - a quantity outside `using` is refused - but its successor holds: a
    `rebase` or `show` in a later `using` block of a `def` takes the earlier
    blocks' quantities. A `rebase` in the first block of a `def` converts
    correctly.

## Files

- `tests/buchar/cases/frontend/guide/ai135_dimensions_in_mathematical_functions/main.bu`,
  `tests/buchar/cases/compile/ai136_dimensions_in_mathematical_functions/main.bu`
  (one comment line each), and the regenerated
  `docs/languages/buchar/overview/buchar_ai_guide.md`.
- `docs/languages/buchar/overview/language_overview.md`,
  `docs/languages/buchar/tests/known_limitations.md`,
  `docs/languages/buchar/overview/implementation_status.md`,
  `docs/languages/buchar/user/current_limits.md`.
- `docs/todo.md`: the queue entry and its gate row removed; the unit-system
  defects re-dated, tied to `current_limits.md`, and corrected.
- `docs/references/development/logs/docs-update-31.md`: its commit line, by
  `sync_log_metadata.py`.

## Validated

- Dev regenerated for all three languages and rebuilt
  (`build-llvm-mingw-release-dev`), the binaries predating `BUCHAR/1-66`.
- `ai135` frontend and `ai136` compile under `--strategy parity --build dev`:
  1 passed each.
- Reproductions, hardcoded, under `local/playground/buchar/update-32/`: the
  four defects, a control for each import- or block-dependent one, and the
  `def` forms.
- `validate_agent_docs.py`, `render_snippet_docs.py --check`,
  `render_html_docs.py --self-test` and `--check` (134 pages), and
  `git diff --check`.

## Remaining risk

- `docs/howto/enable_external_direct_solvers.md`, a shipped page the site may
  cite, still contradicts itself: "one sparse direct solver of its own" (there
  are two), and provider DLLs "present in no default install" beside "your
  BUCHAR installation ships a complete, working SuperLU pack" (the installer
  carries it as an optional component). Outside this phase's four.
- Two internal lowering pages still call Symbolic VM work incomplete:
  `docs/languages/buchar/lowering/lowering_overview.md` and
  `ast_to_bir_rules_reference.md`. They do not ship, and whether their no-op
  surfaces are still reachable was not examined.
- The BUCHAR, PASCALLI and BUBAS suites were not run in full; the change to
  test sources is two comment lines.
