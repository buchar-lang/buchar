<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L2 complete: R2-5 (tests)

Four golden test cases bootstrapped under `tests/pascalli/sem/`:

- `record_basic/` — declares `type Point = record x: integer; y: integer; end;`,
  assigns `p.x := 42; p.y := 7`, prints `42`, `7`, `49` (`x+y`). Exercises basic
  field assignment and read-back.
- `record_alias/` — record type (`Box`) with an aliased field type
  (`Meters = integer`). Fields passed to a function by value; prints `5`, `3`, `15`.
  Exercises `set_type_from_scalar_field` fallback through alias chain.
- `record_nested/` — `Outer` record containing an `Inner` record field; chained
  access `o.inner.v` on both LHS and RHS; prints `10`, `99`, `109`. Exercises
  `<field_access_continuation>` grammar rule and the chained-access fallback path
  in both `impl_sem_resolve_field_access_type` and `impl_lower_field_access`.
- `record_param/` — `increment(var r: Counter)` procedure modifies `r.n` through
  a `var` pointer parameter; prints `10`, `11`, `13`. Exercises record-typed `var`
  parameter lowering (pointer slot → gep_struct → store).

Validated: `run_sem.py` → OK (44 tests, up from 40).

**L2 — Record types is fully complete.** All five phases (R2-0 through R2-5) shipped:
BIR struct GEP infrastructure, sem `TypeKind::Record`, grammar + AST, semantic passes,
lowering, and test coverage. Record types with named fields, type aliases, inline
record specs, chained field access (`p.inner.x`), and `var` parameters all work
end-to-end.

---
