<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/DIAG-CODE-1 - a semantic diagnostic can carry a stable code

**Commit:** `94878de7` (2026-10-15)

A semantic diagnostic may now name a stable code, printed as
`path:line:col: error[B0001]: message`. An uncoded diagnostic prints exactly as
before, so the full suite moved one golden: the case the proof code reaches.
Specification: [bucle-diag-code.md](../../phases/bucle-diag-code.md), which
still carries `BUCHAR/8-2`.

## Gates

The maintainer resolved three of the four gates at the start of the phase;
their records are in `docs/visions.md`, *A diagnostic code names a rule, and
the language owns it*.

- **DG-DIAG-CODE-A: A1**, `error[<code>]:`, with the matchers widened.
- **DG-DIAG-CODE-B: B1**, one letter per language and a sequential four-digit
  number, never reused. Owned by `8-2`, but decided now because the proof code
  is its first number.
- **DG-DIAG-CODE-D: D1**, a core call site passes a neutral key and each
  language maps it to its own code.
- DG-DIAG-CODE-C, per rule or per template, stays open with `8-2`.

## The mechanism

| Piece | Where |
| --- | --- |
| `SemDiagnostic::code` (opaque, empty = uncoded) and `::key` (neutral core key) | `include/bucle/compiler/sem/context.hpp` |
| `addDiagnostic(sem, node, code, message)`; `addKeyedDiagnostic(sem, node, key, message)` | `helpers.hpp` / `src/compiler/sem/helpers.cpp` |
| `registerDiagnosticKeyCode(language, key, code)`; `diagnosticCode(language, d)` | new `diagnostic_codes.hpp` / `.cpp`, in `bucle_sem` |
| the printer: `error[<code>]:` when `diagnosticCode` is non-empty | `src/cli/cmd/compile_engine.cpp`, `run_pipeline_on_ast` |
| BUCHAR's registry, prefix `B`, one code | `languages/buchar/diagnostics/buchar_diagnostics.json` |
| the checker, with ten negative controls (`--self-test`) | `tests/diagnostics/check_diagnostic_codes.py` |

The key is resolved at print time, under the language being compiled, not
when the diagnostic is recorded, so no `sem::Context` field is added and the
interpreter reset (P2) is untouched. No core site carries a key yet and no
language registers one: the path exists for `8-2` and is guarded by the
checker's rule 6, which its self-test exercises in both directions.

The registry is read by no compiler code. It is not a generator input, so it
is not in `manifest.json`'s handwritten resources, which list only what `gen`
and `submit` read. The checker is what holds the registry and the call sites
equal: an unlisted or retired code in use, an active code nothing emits, a code
in core or in another language's tree, and a `core_key` core does not emit or
the language does not register.

**The proof: `B0001`**, *a function declared to return 'void' returns a
value*, on `t80_return_unexpected_value`. It was chosen as a static message,
one call site in `json_hooks.cpp`, one case reaching it, and quoted by no
document. The call site keeps its `push_back` aggregate and adds the code as a
fourth member: `addDiagnostic` takes its width from the token's lexeme, which
would have turned the caret into `^~~~~~` and moved the golden a second way.
Seventy-one `json_hooks.cpp` sites use the aggregate form, so `8-2` needs both.

## Matchers and the renderer

- Vim: `%E%f:%l:%c:\ error[B%n]:\ %m` before the uncoded entry, rust.vim's
  form; the quickfix entry carries the number (`nr` 1).
- Emacs: an optional `\[[A-Z][0-9]\{4\}\]` after `error`, as a shy group, so
  the group numbers the `compilation-error-regexp-alist` entry names are
  unchanged.
- VS Code: an optional `(?:\[([A-Z]\d{4})\])?` captured as `code` (group 5);
  `message` moves to group 6.
- `render_snippet_docs.py`: a coded line owns its region; a unit test proves it.

Each fixture now holds a coded line beside the uncoded one, and
`check_buchar_syntax.py` compiles both `guide_diag_extent_bad` and `t80` with
the cut CLI and checks the captured code against the golden.

## Validated

- Dev: regenerated all three languages, built warning-free.
- `test.py run all all --strategy parity --jobs auto --build dev`: six suites,
  2,182 cases, 0 failures (79, 272, 30, 146, 201, 1,454). `t80`'s golden was
  rewritten through `test.py update --force` and is the only one that moved.
- Stable: built; `t80` parity and `check_buchar_syntax.py --build stable`.
- `check_buchar_syntax.py --build dev`; the Vim suite headless, with negative
  controls (a changed assertion fails it; the old `errorformat` drops a coded
  line). Emacs is not installed here, so its ERT case was not run: the regexp
  was translated to Python and matched against both lines and a malformed code.
- `check_diagnostic_codes.py` and `--self-test`; `test_render_snippet_docs.py`
  (7) and `render_snippet_docs.py --self-test`; `check_license_headers.py`;
  `validate_agent_docs.py`; `git diff --check`.

## Remaining risk

- The Emacs ERT case is unrun.
- The key-to-code path has no compiled caller until `8-2` codes a core message.
- Neither editor package's version was bumped; that is the release's to decide.
