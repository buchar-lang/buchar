<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/SEM-FIX-4 - a field that does not exist is reported at its name

**Commit:** `a6723b05` (2026-11-08)

A field its base does not have was typed `error` and never reported. Nothing
downstream reports that type, so the assigned forms compiled and stored
nothing, and the read forms reached lowering. Each is now a located semantic
error at the field name (SG1):

| Form | Before | Now |
| --- | --- | --- |
| `r.nosuch := 'x'`, `p^.nosuch := 'y'`, `r.inner.nosuch := 1`, `a[1].nosuch := 'z'`, `e.nosuch := 1` of a `var` record parameter, `Make.nosuch := 'm'` in `Make`'s body | compiled; the store went nowhere | `a value of type 'record' has no field 'nosuch'` |
| `i.name := 2`, `r.inner.v.w := 1` with integer bases | compiled; the store went nowhere | `a value of type 'integer' has no field 'name'` |
| `p.name := 'q'`, a pointer selected without `^` | compiled; the store went nowhere | `a value of type 'pointer' has no field 'name'` |
| `writeln(i.name)`, `writeln(r.inner.nosuch)`, `i := p^.inner.missing` | `internal: no writer for a write argument of type 'error'`, or a silent read | `a value of type '<type>' has no field '<name>'` |

The todo entry said `writeln(i.name)` printed nothing. On the baseline it
already failed in lowering with the internal message above, which is the same
defect seen from the other side.

## How

- **One check in `impl_sem_resolve_field_access_type`** (core
  `src/compiler/sem/ops/sem_ops.cpp`). Once the base type is known, a field
  name that a record base lacks, or any field name of a base that is not a
  record, gets a diagnostic at the `FIELD_NAME` node. The wording follows the
  subscript check's `a value of type '...' cannot be indexed`. Every PASCALLI
  record type is named `record`, so the message names the field, not the
  record.
- **A base already in error is not reported again.** An `error` base, or one
  with no type, was reported where it failed. So `r.nosuch.deeper` reports
  `nosuch` once, and `zz.x` reports only `unknown identifier 'zz'`.
- PASCALLI is the only language that calls this op, so no other language's
  behaviour changes. No canonical JSON changed, so nothing was regenerated or
  submitted for it. PASCALLI has no `Reference` type kind (a `var` record
  parameter is typed as the record), so unlike the subscript op this one needs
  no unwrap.

## Files changed

- `src/compiler/sem/ops/sem_ops.cpp`: the unknown-field diagnostic.
- `tests/pascalli/cases/compile/unknown_field_error`: new `expect_error` case,
  with empty `--deep` goldens like its siblings. It covers a plain, a chained,
  a dereferenced, an indexed, a `var` parameter, a function-result and a
  non-record base, both read and assigned. It also covers a pointer selected
  without `^`, and the two bases that must not report again.
- `docs/todo.md`: the entry removed, and the `var`-argument defect below
  queued.

No existing golden moved.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Every form reproduced on the unchanged Stable compiler: the assignments
  compiled and ran silently, and the reads failed in lowering.
- Dev and Stable builds: passed, warning-free.
- `--strategy parity --deep` on Dev: PASCALLI compile 356 passed. No failure.
- `test.py diagnose --build dev`: all six suites (PASCALLI frontend and
  compile, BUBAS frontend and compile, BUCHAR frontend and compile) and
  regeneration idempotence passed. Dev/Stable equivalence: 76 PASCALLI, 51
  BUBAS and 66 BUCHAR indexed files match the Stable tree.
- `--strategy parity --deep` on Stable: PASCALLI compile 356, PASCALLI
  frontend 87. No failure.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`: OK.

## Remaining risk

- **An element or a field is refused as a `var` argument.** While probing,
  `SetIt(a[2], r)` with `procedure SetIt(var e: TEntry; ...)` failed with
  `argument 1 must be a variable ('var' parameter)` in Dev and Stable, and so
  does every selector, field or element. This predates the phase and is
  outside it, so it is queued in `docs/todo.md`.
