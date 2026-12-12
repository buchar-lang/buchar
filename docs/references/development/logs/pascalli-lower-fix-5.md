<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/LOWER-FIX-5 - a routine value passed from a field or stored into a routine result is kept

**Commit:** `06c77212` (2026-11-08)

One phase for two routine-value drops that `PASCALLI/LOWER-FIX-4` found. It
absorbs the code `LOWER-FIX-6`, which that log cites; the code is not reissued.
Both defects are in the same core lowering file, and both have one cause: a
consumer of a routine value recognised only some of its forms, and emitted
nothing for the others. Neither needed a semantic change.

| Form | Before | Now |
| --- | --- | --- |
| `Apply(holder.f, 11)`, `Apply(table[2], 12)`, `Apply(outer.inner.f, 13)`, `Apply(recs[2].f, 15)` | BIR verification failed: `passes 1 argument(s), but that function declares 2` | the field's or element's routine is passed |
| `Run(holder.p, 1)`, `runVar(holder.p, 4)` of a procedure parameter, in a statement and through a routine variable | the same | the same |
| `Pick := f`, `Pick := fv`, a routine variable or parameter of a type with parameters | the result slot was never stored; a call of the returned value segfaulted | the routine is stored |
| `Pick := Twice`, `PickProc := Show`, a function's or a procedure's name | the routine's address, typed as the enclosing function | the routine's address, typed as the result |
| `Pick := holder.f`, `Pick := table[2]`, `Pick := Through(f)` | stored, through the generic path | unchanged |

## How

- **`collect_call_args`, a routine parameter.** The argument was resolved
  only through its symbol: a named routine, or a routine variable or parameter.
  A field or element names no symbol, so nothing was pushed and the call came
  out one argument short. Its access already loads the routine pointer as its
  value, as `fv := holder.f` reads it, so that value is now the argument. It is
  lowered here for a statement call and read from the prior evaluation for an
  expression call. An argument that still has no value is an internal lowering
  error, as `BUCLE/CALLBIND-1` made an undeclared subprogram, rather than a
  short call.
- **`impl_lower_assign`, a routine result.** The routine-value branch, which
  takes a routine's address or loads a routine variable without calling it,
  ran only for a routine variable or parameter as the destination. It now also
  runs for the function's own result when that result is of a routine type.
  Before, the source was lowered as an implicit call. A routine variable of a
  type with parameters then produced no value, so nothing was stored. The
  address of a named routine is typed by the destination's routine type, which
  for a result is the result type rather than the enclosing function's.

## Files changed

- `src/compiler/lowering/ops/lower_ops.cpp`: the argument fallback in
  `collect_call_args`, and the routine-result destination in
  `impl_lower_assign`.
- A new PASCALLI compile case, `routine_value_arguments_results_balanced`. It
  is heap-balanced, with `--deep` goldens, and covers every form in the table:
  a field, an element, a nested field, a field of an element and an element of
  a field. These are passed to a function in an expression, to a procedure in
  a statement, and through a routine variable in both. Results are assigned
  from a routine variable, a parameter, a function's and a procedure's name, a
  field, an element, a call, and a parameterless function variable.
- `docs/todo.md`: both entries removed; one entry for the defect below.

No existing golden moved.

## Generated files regenerated

- `bucle gen` for all three languages with the Stable compiler, before the
  first Dev build. No canonical JSON changed, so nothing was submitted.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Both defects reproduced on the unchanged Stable compiler. `Apply(holder.f,
  11)` failed BIR verification, and the BIR of `Pick := f` loaded `f` without
  storing it. The new case fails there on its first field argument.
- Dev and Stable builds: passed, warning-free.
- The new case, hardcoded at `-O 0` and `-O 2`: the expected output. Under
  parity it is heap-balanced in both modes.
- `--strategy parity` on Dev: PASCALLI compile 351 (also with `--deep`),
  PASCALLI frontend 87, BUBAS frontend 32, BUBAS compile 150, BUCHAR frontend
  203, BUCHAR compile 1827. No failure.
- `--strategy parity --deep` on Stable: PASCALLI compile 351 passed, PASCALLI
  frontend 87 passed.
- `test.py diagnose --build dev`: all six suites and regeneration idempotence
  passed. `test.py idempotence --language pascalli --build dev`: OK, 76
  indexed files match the Stable tree.
- `python tests/docs/validate_agent_docs.py`: OK.

## Remaining risk

- **A parameterless function returning a routine, named alone, is refused.**
  `other := PickVar` of a `function PickVar: TFunc` fails `type mismatch:
  cannot assign 'function' to 'function'`. Semantics keeps a function's name as
  the function itself where a routine is expected. Whether it should be called
  is a gate. The case gives such functions a parameter. Recorded in `todo.md`
  (`PASCALLI/SEM-FIX-7`).
- An expression call still evaluates a routine variable argument twice: once
  in the prior evaluation, whose load is dead, and once here. This did not
  change, and optimisation removes the load.
