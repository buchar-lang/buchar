<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/SEM-FIX-9 - a function's result is dereferenced untyped

**Commit:** `732247a9` (2026-11-10)

A `^` after a function's name, or after a variable of a parameterless function
type, was typed from the function itself rather than from its call's result,
so the dereference was typed `error` and every check of it was skipped, in Dev
and Stable alike, hardcoded and dynamic, at `-O 0` and `-O 2`. A pointer result
is now dereferenced as its pointee, and any other result is reported at the
`^` as a non-pointer is (SG1):

| Form | Before | Now |
| --- | --- | --- |
| `writeln(GetP^)` of `function GetP: PInt`, `writeln(f^)` of `f: function: PInt` | `internal: no writer for a write argument of type 'error'` | runs; `Bump(GetP^)`, `GetPP^^`, `GetN^.v`, `fs^ := fs^ + 'def'` and `f^ := 3` too |
| `s := GetP^` of a string `s` | LLVM verification failed | `type mismatch: cannot assign 'integer' to 'string'` |
| `GetI^` of `function GetI: integer`, read, assigned or passed `var`, inside its body or out; `fi^` of `fi: function: integer` | typed `error`, unreported | `a value of type 'integer' cannot be dereferenced` |
| `g^` of `g: function(v: integer): PInt` | typed `error`, unreported | `a value of type 'function' cannot be dereferenced`, as `h[1]` reports `... cannot be indexed` |
| `i := Cell^` of `function Cell(v: integer): PInt` | `call to 'Cell' expects 1 argument(s), but 0 provided` | unchanged, once; `s := Cell^` reports no mismatch after it |

## How

- **`impl_sem_resolve_deref_type` names a function's result** (core
  `src/compiler/sem/ops/sem_ops.cpp`), as the subscript and field ops already
  did: the result variable inside the function's own body, its call's result
  outside. A function that takes arguments has no call to make outside its
  body; it is left to PASCALLI's routine-call rules, which report it, so the
  `function_name_missing_arguments_error` golden keeps its single report.
- **A function value is called only when the language asks.** The op takes the
  `callFunctionBase` argument its subscript and field siblings take; PASCALLI's
  `deref_type` rule passes `true`. A variable or parameter of a parameterless
  function type is then typed as its result at the operand as well, so
  lowering calls it rather than loading through the function's address, and
  `impl_lower_deref` reads the pointee from it. No lowering changed.
- **The `function` exemption of `PASCALLI/SEM-FIX-8` narrows to that one
  case.** Any other operand still typed as a function, a function value taking
  arguments or one no language calls, is no pointer and is reported.
- **The argument reaches all four op sites**: the declaration in
  `sem_ops.hpp`, the dynamic dispatch in `src/compiler/sem/interpreter.cpp`,
  and the hardcoded emitter in `src/gen/emit_sem_passes.cpp`, which writes the
  argument only when it is set, so no other language's generated pass moves.
  PASCALLI is the only language that calls the op.

## Files changed

- `src/compiler/sem/ops/sem_ops.cpp`: the function operand and the narrowed
  exemption.
- `include/bucle/compiler/sem/ops/sem_ops.hpp`: the `callFunctionBase`
  parameter and its contract.
- `src/compiler/sem/interpreter.cpp`, `src/gen/emit_sem_passes.cpp`: the
  argument in the dynamic dispatch and the hardcoded emitter.
- `languages/pascalli/sem/pascalli_sem.json`: `"callFunctionBase": true` on
  `deref_type`.
- `tests/pascalli/cases/compile/function_result_dereference_balanced`: new
  heap-balanced case. It reads, assigns and passes to a `var` parameter the
  pointee of a function's result, for integer, string and record pointees and
  through `^^`, through a function's name, a function variable and a function
  parameter, inside the function's own body and in a routine nested in it, and
  checks that every call runs once, left to right.
- `tests/pascalli/cases/compile/function_result_dereference_error`: new
  `expect_error` case covering every rejected form in the table.

## Generated files regenerated

- `bucle gen` for BUCHAR, PASCALLI and BUBAS before the first Dev build, and
  for PASCALLI again after the JSON change.
- `bucle submit --language pascalli --what all`: content changed only in
  `languages/pascalli/sem/src/passes.cpp` (the `true` argument) and
  `languages/pascalli/sem/src/package.cpp` (the embedded JSON).

## Validated

- Dev and Stable builds: no warning.
- Before the change, every form in the table failed as described in both
  modes at `-O 0` and `-O 2`. After it, each accepted form prints the same
  output in hardcoded and dynamic mode at `-O 0` and `-O 2`, with
  `--heaptrc` balanced (8 allocations, 8 frees), and each rejected form
  reports the same diagnostics in all four.
- `test.py diagnose --build dev`: all six suites under `--strategy parity`
  and regeneration idempotence pass, with Dev/Stable equivalence for all
  three languages - PASCALLI frontend 92 and compile 372, BUBAS frontend 32
  and compile 150, BUCHAR frontend 203 and compile 1831.
- PASCALLI compile `--strategy parity --deep` on Dev: 372 passed. The only
  goldens written are the two new cases'; no existing golden moved.
- `--strategy parity` on Stable: PASCALLI compile 372, PASCALLI frontend 92.
  No failure.
- `git diff --check`: OK. `python tests/docs/validate_agent_docs.py`: OK.

## Remaining risk

- **A call with arguments takes no selector.** `Cell(10)^` fails to parse
  with `Expected <after_ident_statement_forking>, got '^'`, so a function
  taking arguments has its result dereferenced only through a temporary,
  `i := Cell(10); writeln(i^)`. ISO Pascal admits no selector after a function
  designator either, which Turbo Pascal and Delphi do; the PASCALLI grammar
  documentation states no intent. It predates the phase and is not queued.
