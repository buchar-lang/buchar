<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/GRAMMAR-FIX-3 - `new` and `dispose` take only a variable name

**Commit:** `5974eedb` (2026-11-10)

`new(c^.next)` failed `Expected ')', got '^'` in `new_statement`, in Dev and
Stable alike, and `new(a[1])` failed the same way at `[`. Both rules took an
`<identifier>`, and their semantic check and lowering read the operand's
symbol, so every linked-structure build needed a temporary,
`new(d); c^.next := d`. The operand is now any variable reference, a name or
a selector chain, as an assignment target is.

| Operand | Before | Now |
| --- | --- | --- |
| `new(c^.next)`, `new(c^.next^.next)`, `new(a[1]^.next)` | refused | allocated through the field |
| `new(a[1])`, `new(r.p)`, `new(hs[2].p)`, `new(pp^)` | refused | allocated into the element, field or pointee |
| `dispose` of each of the above | refused | released and freed; nil stays a no-op |
| `new(r.count)`, `dispose(c^.v)`, `new(a[1])` of integers, `dispose(c^)` of a record | refused at the parser | `new() argument must be a pointer variable` (or `dispose()`), at the outermost selector |
| `new(p)`, `dispose(p)` | accepted | accepted, same trees and diagnostics |

## How

- **Grammar.** A new `<pointer_variable_reference>` is `<identifier>` followed
  by `<after_pointer_variable_name>`, whose first `[`, `.` or `^` link gives
  the name its base role as an assignment target's first link does, then hands
  the chain to `<lhs_after_subscript>`, `<lhs_after_field>` or
  `<lhs_after_deref>`, which promote its outermost link to an lvalue. Its
  `empty` alternative leaves a bare name exactly as it was, with no role.
- **Semantics.** `resolve_new_stmt` and `resolve_dispose_stmt` share one check:
  a bound name is typed by its symbol, as before; anything else by the type
  semantics resolved for its outermost link. A name bound to nothing, or a
  chain already `error` (an unknown field, a field of a call's result), was
  reported where it failed and is not refused again.
- **Lowering.** `lower_new_stmt` and `lower_dispose_stmt` share one storage
  lookup: a name's slot, as before, or for a chain the address its outermost
  link publishes once lowered in its lvalue role, as `lower_assign` takes a
  target's. Everything after - the pointee's inline footprint, the null guard,
  the ARC zeroing, the release before free - is unchanged and now reaches
  chains too.
- Both modes call the same core ops, so no op site, emitter or JSON changed.

## Files changed

- `languages/pascalli/grammar/modules/pascalli_statements.bg`:
  `<pointer_variable_reference>` and `<after_pointer_variable_name>`, used by
  `<new_statement>` and `<dispose_statement>`.
- `languages/pascalli/parser/`: regenerated and submitted. Besides the new
  rules, the diff renumbers rule ids.
- `src/compiler/sem/ops/sem_ops.cpp`: `check_pointer_operand`, shared by
  `impl_sem_resolve_new_stmt` and `impl_sem_resolve_dispose_stmt`.
- `src/compiler/lowering/ops/lower_ops.cpp`: `pointer_operand_storage`, shared
  by `impl_lower_new_stmt` and `impl_lower_dispose_stmt`.
- `docs/languages/pascalli/grammar/grammar_reference.md`: the new rule's row.
- `docs/languages/pascalli/grammar/grammar_rules_reference.md`: the
  `new`/`dispose` rules and the two new ones, in BGL and BNF. The page's
  assignment-target rules predate `PASCALLI/FIELD-INDEX` and were left as they
  were.
- `tests/pascalli/cases/frontend/smoke/new_dispose_selector_chain`: new case
  pinning the trees of every operand form, bare names included.
- `tests/pascalli/cases/compile/new_dispose_selector_chain_balanced`: new
  heap-balanced case covering every accepted row, with string, record and
  array pointees, with `--deep` goldens.
- `tests/pascalli/cases/compile/new_dispose_non_pointer_error`: new
  expected-error case covering every refused row, an unknown field, a field of
  a function's result and an unknown name, each reported once.
- `docs/todo.md`: the entry removed.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build, after the
  grammar change.
- `bucle submit --language pascalli --what all`: only the parser files changed.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Reproduced on the baseline Dev compiler first: `new(c^.next)` failed as the
  entry says.
- The new cases by hand with `bucle run --heaptrc`, hardcoded and dynamic, at
  `-O 0` and `-O 2`: each value checked against the source, 23 allocations
  and 23 frees. The `pascalli` cut CLI on Dev and Stable: the same output, and
  the same 8 diagnostics for the error case.
- Dev and Stable builds: passed, warning-free.
- `--strategy parity` PASCALLI frontend on Dev and Stable: 92 passed each.
- `--strategy parity --deep` PASCALLI compile on Dev: 370 passed.
- `--strategy parity` PASCALLI compile on Stable: 370 passed.
- `test.py idempotence --language pascalli --build dev`: passed.
- `test.py diagnose` on Dev and Stable: all six suites - PASCALLI, BUBAS and
  BUCHAR, frontend and compile - and regeneration idempotence passed. Neither
  BUBAS's nor BUCHAR's JSON names the four changed ops.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`: OK.

## Remaining risk

- **A field of a `const` parameter is assignable**, `k.p := nil` and now
  `new(k.p)` alike: no diagnostic, and the store reaches a copy and is lost.
  Baseline Stable behaves the same for the assignment; this phase only
  inherits it, as the target-building rules are shared. Queued as
  `PASCALLI/SEM-FIX-10`.
