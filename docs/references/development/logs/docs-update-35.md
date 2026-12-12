<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-35 - five untrue statements in the BUCHAR guide, and a mangled comment

**Commit:** `02151315` (2026-10-16)

`DOCS/WEB-15`'s writers found four statements in the BUCHAR AI guide that the
compiler contradicts, and an em dash in two cases' `# error:` comments that
reached their goldens as mojibake. Checking them found a fifth, which the
maintainer added to the phase. No class, no gate; LA7 applies. Each
replacement was run on the Dev build before it was written.

## What changed

- **Fixed-capacity string.** "An overflowing write leaves the destination
  unchanged" became "A write that overflows at run time stops the program",
  shown by a runtime-error snippet. `t211_fixed_string_runtime_overflow`
  gained a `rejected_1` region and a `# stops: runtime error: ...` comment;
  its golden has no line numbers, so it did not move.
- **`@simplify` of a non-finite value.** `ai161`'s `1./0.`, `1.0e308 *
  1.0e308` and `0. * (1./0.)` read `1 / 0`, `1e308 * 1e308` and `0 / 0`; each
  is `undefined`, as `t540` records. "Neither folds to a value that is not a
  number" became "a result that is not a finite number is `undefined`: `@text`
  shows it, and compiling it is an error" - `print` or `let` of one is B0107.
- **Module search.** `ai141`/`ai142` said a module is searched "under each
  `-I` root". `buchar run` and `buchar compile` refuse `-I`; a module beside
  neither the file nor the library is found through `BUCLE_MODULE_PATH`, and
  the comment now names it. `ai142`'s golden echoes other lines, so it did
  not move.
- **Declaration order.** "Declaration order does not matter" is replaced by
  the rule as measured: an operator's operand (`@d`, `@simplify`, `@text`) may
  name an `expr` declared below it; an `expr` body, a function body, a `let`
  initializer or a statement naming a later `expr` is B0059, and so is an
  `expr` body naming a later `let`.
- **`@factor` of inexact coefficients.** `ai211`'s only guide snippet,
  `@factor(0.3*x + 0.6*y);  # error: declines - 0.3 is not exact`, was false:
  `@factor` returns `0.3 * x + 0.6 * y` finished, and the case fails only on
  B0063 for its free symbols. The line moved to `ai209`'s positive snippet
  with its real result; the master no longer cites `ai211`, which stays as a
  case.
- **Mojibake.** The em dash in `ai210`'s and `ai211`'s `# error:` comments is
  `-`; both goldens refreshed, differing only in that comment, LF kept.
- `docs/todo.md` loses the entry and its place in the follow-up order;
  `buchar-8-3.md`'s ASCII finish condition no longer excepts `ai210`/`ai211`.

## Validated

- Dev regenerated for all three languages and rebuilt, warning-free.
- `test.py run buchar compile --strategy parity` on `ai142_import`,
  `ai210_factor`, `ai211_factor`, `t211_fixed_string_runtime_overflow`: 4
  pass. `test.py run buchar frontend --strategy hardcoded` on `ai141_import`,
  `ai161_simplify_and_canonical`, `ai209_factor`: 3 pass.
- `render_snippet_docs.py` rewrote only `buchar_ai_guide.md`; `--check` is
  clean. `render_html_docs.py` (docs venv) and `check_rendered_image.py
  --stage` pass; `buchar-for-ai.md` is 444,392 bytes against its 500,000.
- `check_doc_closure.py`, `check_license_headers.py`,
  `check_reproducible_paths.py --tracked`, `git diff --check`: pass.
  `validate_agent_docs.py` passes but for DT5 on `docs-web-14.md` and
  `docs-web-15.md`, whose `pending` hashes the maintainer's record step
  replaces; with both synced in a throwaway copy it reports OK.
- No compile golden holds a non-ASCII byte outside a diagnostic literal; the
  eight that remain are `BUCHAR/8-3`'s.

## Left as found

The guide's bare symbolic statements - `@simplify(a*x + b*x);  # x * (a + b)`
and the like in `ai161` and `ai209` - are `frontend-pass` only; compiled, a
statement whose operand has free symbols is B0063. `ai209`'s line
`@text(@factor(x + y));  # x + y — finished, not a decline` keeps its em dash,
since no golden carries it.
