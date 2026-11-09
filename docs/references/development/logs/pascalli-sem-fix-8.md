<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/SEM-FIX-8 - a dereference of a non-pointer is reported at its `^`

**Commit:** `5b6a8925` (2026-11-09)

A `^` after anything but a pointer was typed `error` and never reported, so an
assignment through it compiled and stored nothing, and a read reached lowering
with `internal: no writer for a write argument of type 'error'`, in Dev and
Stable alike. Each is now a located semantic error at the `^` (SG1):

| Form | Before | Now |
| --- | --- | --- |
| `n^ := 1`, `r.v^ := 3`, `a[1]^ := 4`, `c^.v^ := 5`, `p^^ := 6`, `w^ := v` of a `var` parameter | compiled; the store went nowhere | `a value of type 'integer' cannot be dereferenced` |
| `writeln(n^)` twice, `writeln(c^.v^)`, `writeln(K^)` of a constant, `writeln(v^)` of a value parameter | the internal lowering error, at the second read in hardcoded mode and the first in dynamic mode | the same diagnostic, at every `^` |
| `writeln(s^)`, `r^.v := 2` | as above | `... type 'string' ...`, `... type 'record' ...` |
| `Bump(n^)` with a `var` parameter | `argument 1 must be a variable ('var' parameter)` | the dereference diagnostic, once |
| `i := Show^` of a procedure | typed `error` with no diagnostic | `a value of type 'procedure' cannot be dereferenced` |

## How

- **One check in `impl_sem_resolve_deref_type`** (core
  `src/compiler/sem/ops/sem_ops.cpp`). Once the operand's type is known, any
  type but a pointer gets a diagnostic at the `DereferenceASTNode`, whose
  token is its `^`, and the node stays typed `error`. The wording follows the
  subscript and field checks' `a value of type '...' cannot be indexed` and
  `... has no field '...'`.
- **Each failure is reported once.** An operand already `error`, or with no
  type, was reported where it failed: `n^^` reports its inner `^` only, and
  `zz^` only `unknown identifier 'zz'`. The `var`-argument check in
  `impl_sem_validate_call_arguments` now passes over an argument already
  `error`, as its type check already did, so `Bump(n^)` is not refused a second
  time. Before this phase that refusal was the only report the form had.
- **A function operand is left to the call rules.** A function name, or a
  function variable, stands for its call's result, which the language's
  routine-call resolution types and checks in a later pass. Judging its
  declared `function` type here reported `Cell^` of a function missing its
  argument twice, the second time wrongly, so a `function` operand is not
  checked: `function_name_missing_arguments_error` keeps its golden. What such
  an operand does when its result is a pointer is unchanged; see *Remaining
  risk*.
- PASCALLI is the only language that calls the dereference op. The
  `var`-argument change is core and reaches every language, which only drops
  a second report of an argument already `error`. No canonical JSON or
  grammar changed, so nothing was submitted.

## Files changed

- `src/compiler/sem/ops/sem_ops.cpp`: the dereference diagnostic and the
  `var`-argument skip.
- `tests/pascalli/cases/compile/dereference_non_pointer_error`: new
  `expect_error` case, with empty `--deep` goldens like its siblings. It covers
  a variable, a value and a `var` parameter, a constant, a field, an element,
  a pointee and a procedure, of integer, string and record types, read,
  assigned and passed to a `var` parameter, the three operands that must not
  report again, and pointer dereferences beside them that must stay accepted.
- `docs/todo.md`: the entry removed, and the function-result defect below
  queued.

No existing golden moved.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Reproduced on the unchanged Stable compiler first: every form compiled or
  failed in lowering, and only `Bump(n^)` and `zz^` were reported.
- The new case's forms by hand in both modes on Dev: each diagnostic checked
  against its source column; the two modes' output identical.
- Dev and Stable builds: passed, warning-free.
- `--strategy parity --deep` PASCALLI compile on Dev: 366 passed, 1 failed.
  `forward_pointer_linked_structures_balanced` fails on `expected.ll` alone,
  the stale golden `PASCALLI/GRAMMAR-FIX-1` recorded, which predates the
  `BUCLE/RUNTIME-16` merge. Its golden was not touched.
- `test.py diagnose --build dev`: all six suites passed - PASCALLI frontend
  88 and compile 367, BUBAS frontend 32 and compile 150, BUCHAR frontend 203
  and compile 1831 - with regeneration idempotence and Dev/Stable equivalence
  for all three languages.
- `--strategy parity` on Stable: PASCALLI compile 367, PASCALLI frontend 88.
  No failure.
- `git diff --check`: OK. `python tests/docs/validate_agent_docs.py` reports
  one error, not this phase's: `pascalli-grammar-fix-1.md` still reads
  `pending` though its commit has landed, which the post-commit
  `sync_log_metadata.py` pass repairs.

## Remaining risk

- **A function's result is dereferenced untyped.** `writeln(GetP^)` of a
  parameterless `function GetP: PInt`, and `writeln(f^)` of a variable
  `f: function: PInt`, still fail in lowering with `internal: no writer for a
  write argument of type 'error'`, and `s := GetP^` of a string `s` fails LLVM
  verification. The op reads the symbol's declared `function` type, not its
  call's result, so every check of the dereference is skipped; `i := GetP^`
  and `GetP^ := 42` run correctly only because lowering reads the value
  anyway. Found while probing; it predates the phase, and the first form fails
  the same way on the baseline. Queued as `PASCALLI/SEM-FIX-9`.
