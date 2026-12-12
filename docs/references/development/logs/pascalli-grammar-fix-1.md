<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/GRAMMAR-FIX-1 - a field's pointer cannot be dereferenced in place

**Commit:** `71101ced` (2026-11-09)

`writeln(c^.next^.v)` failed `Expected <after_ident_statement_forking>, got
'^'` and `c^.next^.v := 2` failed `Expected ':=', got '^'`, in Dev and Stable
alike. The selector chain took `^` only straight after the identifier, so a
pointer reached through a field, an element or another dereference could not
be dereferenced, and every linked-structure walk needed a temporary. `^` now
follows any selector, in statement and expression position.

| Form | Before | Now |
| --- | --- | --- |
| `c^.next^.v`, `a[1]^`, `r.p^`, `pp^^` as a value | refused | read through the pointer |
| the same as an assignment target, `c^.next^ := t^` | refused | stored through the pointer |
| `Bump(c^.next^.v)` with a `var` parameter | refused | written through |
| `p^`, `p^.f`, `p^[i]` | accepted | accepted, same trees |

## How

- **Grammar only.** A new `<deref_continuation>` wraps the current node in a
  `DereferenceASTNode` with role `deref_rhs`, as `<field_access_continuation>`
  and `<subscript_continuation>` wrap theirs. It is the third alternative of
  `<selector_continuation>`, so every expression chain takes it.
- **Targets.** A new `<lhs_after_deref>` joins `<lhs_after_subscript>` and
  `<lhs_after_field>`, each of which can now pass to it; its `empty` end
  promotes the outermost dereference to `deref_lhs`. `<after_deref_statement_forking>`
  gains one alternative, `<deref_continuation>` followed by itself, for
  `p^^ := v`. Only the outermost link of a target is promoted, as before.
- **Nothing below the parser changed.** `resolve_deref_type` already falls back
  to the operand's resolved type when the operand is not a symbol, and
  `lower_deref` reads the operand's value, so a field or an element operand
  types and lowers as an identifier does.

## Files changed

- `languages/pascalli/grammar/modules/pascalli_arithmetics.bg`:
  `<deref_continuation>` and its place in `<selector_continuation>`.
- `languages/pascalli/grammar/modules/pascalli_statements.bg`:
  `<lhs_after_deref>`, its alternative in `<lhs_after_subscript>` and
  `<lhs_after_field>`, and the `p^^` alternative of
  `<after_deref_statement_forking>`.
- `languages/pascalli/parser/...`: regenerated and submitted. Beyond the two
  new rules, the diff renumbers rule ids.
- `tests/pascalli/cases/frontend/smoke/pointer_selector_chain`: new case
  pinning the trees of every new form.
- `tests/pascalli/cases/compile/pointer_selector_chain_balanced`: new
  heap-balanced case covering every accepted row, with `--deep` goldens.
- `docs/todo.md`: the entry removed.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build;
  `bucle gen --language pascalli` after the grammar change.
- `bucle submit --language pascalli --what all`.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Reproduced on the baseline Dev compiler first: `c^.next^.v := 2` failed
  `Expected ':=', got '^'`.
- The new compile case by hand in both modes: each value checked against the
  source; sem, BIR and LLVM identical between the modes.
- Dev and Stable builds: passed, warning-free.
- `--strategy parity` PASCALLI frontend on Dev and Stable: 88 passed each.
- `--strategy parity --deep` PASCALLI compile on Dev: 365 passed, 1 failed.
  `forward_pointer_linked_structures_balanced`'s `expected.ll` predates the
  `BUCLE/RUNTIME-16` merge: the difference is that phase's foreign-block
  check, its `free`/`realloc` names and message, and the renumbered constants
  after it. The case uses no form this phase adds. Its golden was not touched.
- `--strategy parity` PASCALLI compile on Stable: 366 passed.
- `test.py idempotence --language pascalli --build dev`: passed.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`: OK.
- Not run: BUCHAR and BUBAS suites. The change is PASCALLI grammar and its
  submitted parser only.

## Remaining risk

- **`^` on a non-pointer has no semantic diagnostic**, now on any selector as
  it was on an identifier: `n^ := 1` is accepted, and `writeln(n^)` fails in
  lowering with `internal: no writer for a write argument of type 'error'`,
  the first such error differing between the modes. Baseline Stable behaves
  the same. Queued as `PASCALLI/SEM-FIX-8`.
- **`new` and `dispose` still take only an identifier**, so `new(c^.next)`
  needs a temporary. Queued as `PASCALLI/GRAMMAR-FIX-3`.
