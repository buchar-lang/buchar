<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/SEM-FIX-7 - a parameterless routine whose call returns the routine expected is called

**Commit:** `50c42c74` (2026-11-08)

Where a routine is expected, a routine's name was always the routine itself,
so a call that would have produced the expected routine was never considered.
The name is now the routine when its own type is the one expected, and its call
when it takes no parameters and only the call's result is (DG-SEM-FIX-7-A, the
Delphi and Turbo Pascal reading). The rule applies at every place that expects
a routine and to every kind of name. With `TFunc = function(v: integer): integer`,
`TProc = procedure(v: integer)` and `mk: function: TFunc`:

| Written | Before | Now |
| --- | --- | --- |
| `other := PickVar` of `function PickVar: TFunc`; `gv := PickNoArg` of `function PickNoArg: TNoArg` | `cannot assign 'function' to 'function'` | PickVar is called and its result stored |
| `p := GetProc` of `function GetProc: TProc` | compiled, and stored GetProc itself: `p(1)` ran GetProc again | GetProc is called |
| `Pass := PickVar` in `function Pass: TFunc` | refused | PickVar is called |
| `Apply(PickVar, 5)` to a `TFunc` parameter; `Run(GetProc, 2)` to a `TProc` one | refused; the procedure case passed GetProc itself | the call's result is passed |
| `other := mk`, `Apply(mk, 9)`, `p := pm` | refused, or `p` held `pm` itself | mk is called |
| `mk := PickVar`, `PassMaker(PickVar)` to a `TMaker` parameter | the routine itself | unchanged: its own type is the one expected |
| `other := GetProc`, `other := Make` of `function Make(n: integer): TFunc` | `cannot assign 'function' to 'function'` | `cannot assign 'function: procedure(var integer)' to 'function(integer): integer'` |

The rule cannot be ambiguous: for a function's type to be its own result, the
type would have to be recursive, which cannot be declared. Refusing the call
with a clearer message was rejected, because `PickVar()` does not parse and no
spelling of the call would have remained.

## How

- **Semantics chooses, in PASCALLI hooks.** `routine_value_type` returns the
  routine's declared type or its parameterless call's result, whichever is the
  expected type, and the declared type otherwise. `assignment_type` uses it for
  every routine-typed name assigned to a routine, and `retype_function_name`
  uses it for a function's name passed to a function or procedure parameter.
  `hook_validate_assignment` records the choice as the source's type.
- **Core argument check.** `sem_ops.cpp` typed every parameterless routine
  variable passed to a routine parameter as itself. It keeps the call when only
  the call's result matches the parameter's type. No other language has a
  called value, so only PASCALLI reaches this path.
- **Lowering follows semantics.** `impl_lower_assign` and `collect_call_args`
  took a named function's address, or loaded a routine variable's pointer,
  without looking at semantics' type. A function-typed name whose resolved type
  is not its declared type is now lowered as an expression, which
  `load_symbol_value` already called. This is the same test `load_symbol_value`
  makes, and it names no language.
- **The message.** When both sides of a failed assignment are routines, both
  are spelled as signatures with parameter modes. Other messages that name a
  routine type are unchanged.

## Files changed

- `languages/pascalli/sem/src/json_hooks.cpp`: `is_routine_type`,
  `routine_value_type`, `describe_signature`, and their use in
  `assignment_type`, `hook_validate_assignment` and
  `hook_pascalli_char_literal_arguments`.
- `src/compiler/sem/ops/sem_ops.cpp`: a called value whose result matches a
  routine parameter stays a call.
- `src/compiler/lowering/ops/lower_ops.cpp`: `impl_lower_assign` and
  `collect_call_args` call a name semantics typed as its call.
- `tests/pascalli/cases/compile/routine_value_call_result_balanced`: new
  heap-balanced case covering every accepted row, with a call counter showing
  each name is called once, or not at all where it is the routine itself.
- `tests/pascalli/cases/compile/routine_value_call_result_mismatch_error`: new
  `expect_error` case covering the refused forms, with empty `--deep` goldens
  like its siblings.
- `docs/languages/pascalli/design_visions_and_plans.md`: DG-SEM-FIX-7-A.
- `docs/todo.md`: the entry removed.

No existing golden moved. `routine_value_arguments_results_balanced` keeps its
`PickVar(0)` workaround, which is still valid.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build. No canonical
  JSON changed, and the 76 PASCALLI, 51 BUBAS and 66 BUCHAR indexed files match
  the Stable tree, so nothing was submitted.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Reproduced on the unchanged Dev compiler first: `other := PickVar`,
  `gv := PickNoArg`, `Apply(PickVar, 5)` and `other := mk` refused, and
  `p := GetProc` compiled as a wrong program.
- Dev and Stable builds: passed, warning-free.
- `--strategy parity` on Dev: PASCALLI compile 359, PASCALLI frontend 87,
  BUBAS frontend 32, BUBAS compile 150, BUCHAR frontend 203, BUCHAR compile
  1827. No failure.
- `--strategy parity --deep` on Dev: PASCALLI compile 359 passed.
- `--strategy parity --deep` on Stable: PASCALLI compile 359, PASCALLI
  frontend 87. No failure.
- `test.py diagnose --build dev`: all six suites and regeneration idempotence
  passed.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`: OK.

## Remaining risk

- **A routine argument's mismatch message still reads `'function' parameter`.**
  `argument 1 type mismatch: 'GetProc' does not have the signature of its
  'function' parameter` names the argument but not the signature. It is core's
  message, spelled through `spellType`, for which PASCALLI registers no
  speller.
- **A function's own name inside its body reads its result.** `other := PickVar`
  in PickVar's body stores the result variable, as every other value read of a
  function's name there does, rather than calling PickVar recursively.
