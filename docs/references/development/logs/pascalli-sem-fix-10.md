<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/SEM-FIX-10 - a field of a `const` parameter is assignable

**Commit:** `1cf0f956` (2026-11-11)

**Kind:** fix

A store to an element or a field of a `const` parameter compiled with no
diagnostic, in Dev and Stable alike, hardcoded and dynamic, at `-O 0` and
`-O 2`; it reached the callee's copy and the caller's record was unchanged.
`validate_assignment_lhs` checked only a bare name, and `new` and `dispose`
did not call it at all. Each target is now refused as a bare name already was,
with `cannot assign to 'const' parameter '<name>'` at the parameter's name:

| Form, in a routine with `const k: THolder`, `const a: TArr`, `const s: string`, `const p: PInt` | Before | Now |
| --- | --- | --- |
| `k.n := 5`, `k.a[1] := 6`, `k.inner.m := 7`, `k.items[2].m := 8` | accepted; the store reached a copy | refused at `k` |
| `a[2] := 1`, `s[1] := 'y'` | accepted | refused at `a`, at `s` |
| `new(k.p)`, `dispose(k.p)` | accepted since `PASCALLI/GRAMMAR-FIX-3` | refused at `k` |
| `new(p)`, `dispose(p)` | accepted | refused at `p` |
| `k.p^ := v`, `p^ := v`, `q^.n := v`, `q^.a[1] := v`, `new(q^.p)` of `const q: PHolder` | accepted | accepted: the pointee is no part of the parameter |
| `k := h` | refused | unchanged |
| `Bump(k.n)` to a `var` parameter, `Read(k.n)` | refused | unchanged |

## How

- **`impl_sem_validate_assignment_lhs` walks a selector chain** (core
  `src/compiler/sem/ops/sem_ops.cpp`). When the target is no named symbol,
  it follows each link's base to the root name; a dereference ends the walk
  accepted, a call's result is left to the subscript and field ops that
  already report it, and a root whose `paramMode` is `Const` is reported at
  the root and the target typed `error`, as the bare name is.
- **The op takes the three selector fields** `validate_call_arguments`
  already takes, `elementBaseField`, `fieldBaseField` and `dereferenceField`,
  at all four sites: the declaration in `sem_ops.hpp`, the dynamic dispatch in
  `src/compiler/sem/interpreter.cpp`, and the hardcoded emitter in
  `src/gen/emit_sem_passes.cpp`, which writes them only when one is set.
  PASCALLI is the only language that calls the op.
- **`new` and `dispose` validate their operand as a store target.**
  PASCALLI's `new_stmt_validate` and `dispose_stmt_validate` rules run
  `validate_assignment_lhs` on `POINTER_VAR` after the pointer check, and
  `assignment_lhs_mutability` passes the chain fields
  (`languages/pascalli/sem/pascalli_sem.json`).

## Files changed

- `src/compiler/sem/ops/sem_ops.cpp`: the chain walk.
- `include/bucle/compiler/sem/ops/sem_ops.hpp`: the three parameters and
  their contract.
- `src/compiler/sem/interpreter.cpp`, `src/gen/emit_sem_passes.cpp`: the
  arguments in the dynamic dispatch and the hardcoded emitter.
- `languages/pascalli/sem/pascalli_sem.json`: the chain fields on
  `assignment_lhs_mutability`, and the step on the `new` and `dispose` rules.
- `tests/pascalli/cases/compile/const_param_selector_assignment_error`: new
  `expect_error` case covering every refused form in the table.
- `tests/pascalli/cases/compile/const_param_pointee_store_balanced`: new
  heap-balanced case. Each accepted store through a `^` reaches the caller's
  storage, a field stored into a value parameter stays in the copy, and one
  stored into a `var` parameter reaches the caller.

## Generated files regenerated

- `bucle gen` for BUCHAR, PASCALLI and BUBAS with the Stable `bucle.exe`
  before the first Dev build, the Dev binary predating the last integration
  merge; for PASCALLI again after the JSON change.
- `bucle submit --language pascalli --what all`: content changed only in
  `languages/pascalli/sem/src/passes.cpp` (the three arguments at three call
  sites) and `languages/pascalli/sem/src/package.cpp` (the embedded JSON).

## Validated

- Dev and Stable builds: no warning.
- Before the change, every refused form in the table compiled and ran in
  both modes, the caller's record unchanged. After it, each reports the same
  diagnostics in hardcoded and dynamic mode at `-O 0` and `-O 2`, and the
  accepted forms print the same output in all four with `--heaptrc` balanced
  (9 allocations, 9 frees).
- `test.py diagnose --build dev`: all six suites under `--strategy parity`
  and regeneration idempotence pass, with Dev/Stable equivalence for all
  three languages - PASCALLI frontend 92 and compile 374, BUBAS frontend 32
  and compile 150, BUCHAR frontend 203 and compile 1847.
- PASCALLI compile `--strategy parity --deep` on Dev: 374 passed. The only
  goldens written are the two new cases'; no existing golden moved.
- `--strategy parity` on Stable: PASCALLI compile 374, PASCALLI frontend 92.
  No failure.
- `git diff --check`: OK. `python tests/docs/validate_agent_docs.py`: OK.

## Remaining risk

- **A non-pointer `const` operand of `new` or `dispose` is reported twice.**
  `new(k.n)` of an integer field, and `new(i)` of `const i: integer`, report
  `new() argument must be a pointer variable` and then `cannot assign to
  'const' parameter`. Both are true, and the two modes agree; no case pins it.
- **`Insert` and `Delete` never check their string target.** Found during
  the phase and outside its entry: `Insert('a', t, 1)` of `const t: string`
  compiles and runs, and so do a literal, a constant, a function's result and
  an expression as the target. Queued as `PASCALLI/SEM-FIX-11`.
