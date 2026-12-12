<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/LOWER-FIX-4 - a `write` argument with no writer is refused in semantics

**Commit:** `e79c54d8` (2026-11-08)

With `procedure Show(v: integer)`, `writeln(Show)` compiled, printed an empty
line and exited 0. Nothing checked a `Write` or `WriteLn` argument, and
lowering skipped any argument whose kind had no writer. Probing the same
construct showed that the routine named by the entry was one case of a wider
defect. Each form below is now a located semantic error (SG1).

| Form | Before | Now |
| --- | --- | --- |
| `writeln(Show)`, `writeln(pv)` of a procedure | empty line | `WriteLn cannot write a value of type 'procedure'` |
| a record, an array, a set, a pointer, `nil` | empty line | `... of type 'record'`, `'array'`, `'set of char'`, `'pointer'` |
| `writeln(fv)`, `fv` a one-parameter function variable | printed `0`: a call with no arguments | `call to 'fv' expects 1 argument(s), but 0 provided` |
| `i := fv` | the same call, stored | the same diagnostic |
| `i := holder.g`, `i := table[1]`, a field or element of a function type | stored the function's address | `type mismatch: cannot assign 'function' to 'integer'` |
| `writeln(holder.g)` | IR verification failed: a pointer passed to `write_i64` | `WriteLn cannot write a value of type 'function'` |

The maintainer widened the phase at two gates. Refusing only a routine was
rejected because every kind with no writer failed the same way
(DG-LOWER-FIX-4-A). A field or element of a function type is not called
implicitly, because the grammar cannot call one at all; it is refused as a
function (DG-LOWER-FIX-4-B). Both are recorded in
`docs/languages/pascalli/design_visions_and_plans.md`.

## How

- **A `Write`/`WriteLn` branch in `hook_validate_fixed_string_call`**, beside
  the `Read`/`ReadLn` one that `PASCALLI/STR-PLUS` added. An argument must have
  a writable kind: every readable kind, `boolean` or an enumeration. A type
  alias resolves to its base kind, and lowering finds the writer through that
  base kind's name, so the two lists agree.
- **`refuse_function_value_without_arguments`.** A function variable or
  parameter named where no function value is expected is a call of it. If its
  type takes parameters, it gets the argument-count diagnostic that
  `PASCALLI/LOWER-FIX-2` gives a function's name. Such a name keeps its
  function type, so the identifier hook from LOWER-FIX-2 cannot tell
  `i := fv` from `g := fv`. The check therefore runs where the value is used:
  in `Write`/`WriteLn` and in `hook_validate_assignment` when the destination
  is not a routine.
- **`assignment_type` calls only a name.** Its fallback typed every
  function-typed source assigned to a non-function as its call's result. It now
  does this only for a source that resolves to a symbol. A field or element
  keeps its function type, and the mismatch is reported.
- **Lowering backstop.** The write op in `lower_ops.cpp` skipped an argument
  with no writer through `continue`. It now sets an internal lowering error, as
  `BUCLE/CALLBIND-1` did for an unresolved callee. Only PASCALLI maps the
  `Write` builtins, and semantics now refuses every such argument first.

## Files changed

- `languages/pascalli/sem/src/json_hooks.cpp`: `is_writable_type`,
  `refuse_function_value_without_arguments`, the `Write`/`WriteLn` branch, the
  assignment check, and the `assignment_type` fallback.
- `src/compiler/lowering/ops/lower_ops.cpp`: the lowering backstop.
- Three new PASCALLI compile cases:
  - `write_argument_unwritable_error` covers each kind above, under `write`
    and `writeln`, with a function parameter inside a routine.
  - `function_value_without_arguments_error` covers a variable of one and of
    two parameters, a parameter assigned to its function's result, and a
    parameterless and a one-parameter field and element. A legal
    `Through(fv)` sits among them.
  - `function_value_copies_balanced` is heap-balanced, with `--deep` goldens.
    It copies a field and an element into routine variables and calls them,
    writes and assigns a parameterless function variable, passes a function
    variable to a function parameter, stores it back into a field, and writes
    `boolean`, `char` and `real`.
- `docs/languages/pascalli/design_visions_and_plans.md`: DG-LOWER-FIX-4-A and
  DG-LOWER-FIX-4-B.
- `docs/languages/pascalli/semantics/semantic_hooks_reference.md`: the
  assignment row and section, and a row for `hook_validate_fixed_string_call`,
  which had none.
- `docs/todo.md`: the entry removed; two entries for the defects below.

No existing golden moved.

## Generated files regenerated

- `bucle gen` for all three languages with the Stable compiler, before the
  first Dev build. The two build trees predated `PASCALLI/LOWER-FIX-2`. No
  canonical JSON changed, so nothing was submitted.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Every form reproduced on the unchanged Stable and Dev compilers. Both error
  cases fail on the unchanged Stable compiler. The balanced case passes on
  both, so it guards against a regression.
- Dev and Stable builds: passed, warning-free.
- `--strategy parity --deep` on Stable: PASCALLI compile 348 passed, PASCALLI
  frontend 87 passed.
- `--strategy parity` on Dev: PASCALLI compile 348 (also with `--deep`),
  PASCALLI frontend 87, BUBAS frontend 32, BUBAS compile 150, BUCHAR frontend
  203, BUCHAR compile 1827. No failure.
- `test.py diagnose --build dev`: all six suites and regeneration idempotence
  passed. `test.py idempotence --language pascalli --build dev`: OK, 76
  indexed files match the Stable tree.
- `python tests/docs/validate_agent_docs.py`: OK.
- `function_value_copies_balanced`, its program under `--heaptrc`, hardcoded,
  Dev and Stable: the expected output, 14 allocations and 14 frees.

## Remaining risk

- **A field or element of a routine type passed as an argument is dropped.**
  `Apply(holder.f, 11)` fails BIR verification, while `Apply(fv, 10)` runs.
  Recorded in `todo.md` (`PASCALLI/LOWER-FIX-5`).
- **A routine assigned to a function's routine-typed result is dropped.**
  `Pick := f` never stores `f`, and a call of the returned value segfaults.
  Recorded in `todo.md` (`PASCALLI/LOWER-FIX-6`).
- **The numeric built-ins check no argument.** `x := trunc(s)` of a set,
  `x := round(p)` of a pointer and `writeln(sqrt(fv))` fail LLVM IR
  verification. `abs(r)` of a record is refused only by its consumer, which is
  now also the case for `Write`. Recorded in `todo.md` (`PASCALLI/SEM-FIX-6`).
