<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/LOWER-FIX-1 - a field of a dereferenced record pointer parses in both positions

**Commit:** `6a4cd54b` (2026-11-08)

With `p: ^TEntry`, `p^.name := 'x'` and `writeln(p^.name)` failed to parse
(`got token ... '.'`) in Dev and Stable. After `^` the expression grammar took
only a subscript chain (`<deref_subscript_continuation>`), and the statement
grammar only `:=` and `[`. The only route to a field was a whole-record copy
through `r := p^`.

Semantics and lowering needed nothing. The dereference already publishes the
pointee's address in every role (`impl_lower_deref`), and a field access whose
base is not a symbol takes its address from the base node and its record type
from the base's resolved type, as for `a[i].f`. The defect was the grammar
alone.

## How

- **Expression position** (`pascalli_arithmetics.bg`). The `^` branch of
  `<after_ident_operand_forking>` takes `[ <selector_continuation> ]`, the chain
  `a[i]` and `r.f` already take, so `p^.f`, `p^.f[i]`, `p^.f.g` and `p^[i].f`
  all parse. `<deref_subscript_continuation>` was one subscript followed by that
  same chain, so it is removed rather than left dead.
- **Statement position** (`pascalli_statements.bg`). `<after_deref_statement_forking>`
  gains a `.` branch: `<field_access_continuation>`, then `<lhs_after_field>`,
  which promotes the outermost link to the lvalue role, then `:=` with its cut.
  This is the shape of the identifier `.` branch. The rule keeps its name,
  because `synerr_cut_deref_assign` reports it.
- The dereference stays the rvalue base (`deref_rhs`) of the chain, as it is for
  `p^[i]`.

## Files changed

- `languages/pascalli/grammar/modules/pascalli_arithmetics.bg` and
  `pascalli_statements.bg`: the two branches above and their comments.
- `tests/pascalli/cases/compile/ptr_record_field_balanced`: new, heap-balanced,
  with `--deep` goldens. It writes and reads integer, string and nested fields
  and a string element of an array field through `p^`. A string field is read
  into a variable that outlives its overwrite, then written through a second
  pointer to the same record. A whole-record copy `r := p^` stays independent
  of a later `p^.inner.tag` write.
- `tests/pascalli/cases/frontend/smoke/pointer_field_selector`: new. It parses
  `p^.f`, `p^.f.g` and `p^.f[i]`, assigned and read.
- `docs/todo.md`: the entry removed; one new entry for the gap below.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build.
- `bucle submit --language pascalli --what all`: the PASCALLI parser
  (`pascalli_parser.hpp` and the 13 rule files). Removing one rule renumbers the
  rule tags after it, so the 11 rule files whose grammar did not change differ
  in tag numbers only.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Dev and Stable builds: passed, warning-free.
- Dev, `--strategy parity --deep`: PASCALLI compile 341 passed, PASCALLI
  frontend 87. No failure.
- Stable, `--strategy parity --deep`: PASCALLI compile 341, PASCALLI frontend
  87. No failure.
- `test.py idempotence --language pascalli --build dev`: OK, 76 indexed files
  match the Stable tree.
- `ptr_record_field_balanced` under `--heaptrc`, hardcoded, Dev and Stable,
  `-O 0` and `-O 2`: the same output in all four, 31 allocations and 31 frees.
  A wider probe ran in dynamic mode too, at `-O 0` and `-O 2`, with the same
  output and balanced heap as hardcoded.
- BUCHAR and BUBAS suites were not run. Only the PASCALLI grammar and its
  generated parser changed.

## Remaining risk

- **A field that does not exist is not reported.** `r.nosuch := 'x'` and
  `i.name` with `i: integer` pass semantics and run silently, in Dev and Stable,
  for every field base. `p^.nosuch` now does the same. This predates the phase
  and is queued as `PASCALLI/SEM-FIX-4`.
- **The dereference still loads its whole pointee.** In `deref_rhs` role it
  loads the pointee value even when only its address is used, as `p^[i]`
  already did. That costs a dead load at `-O 0` and changes no result.
