<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/LOWER-FIX-2 - a function with parameters named without arguments is refused in semantics

**Commit:** `95e785c8` (2026-11-08)

With `function Half(v: integer): integer`, `i := Half`, `1 + Half` and
`writeln(Half)` passed semantics and failed `BIR verification failed: ...
call to '__bucle.src.4.half' passes 0 argument(s), but that function declares
1`. A bare function name is a call of it, and semantics typed it as the call's
result whatever the function's parameter count, so the missing arguments
surfaced only in lowering. Each such name is now refused where it is used, as
`call to 'Half' expects 1 argument(s), but 0 provided`, the wording an
explicit call with the wrong count already gets (SG1).

Probing the same construct turned up two more forms with the same cause:

- A pointer base, `i := Cell^` with `Cell` returning a pointer, failed BIR
  verification the same way. It is refused too. A subscript or field base,
  `Arr[1]` and `Rec.x`, was already refused by the core typing ops.
- A function's name stored into a record field or an array element of a
  routine type, `holder.greet := Greet` and `greeters[1] := Greet`, failed BIR
  verification although it is legal. It now stores the function's address.

## How

- **A seventh PASCALLI semantic pass, `validate_function_names`.** It runs
  after `validate_contracts` and calls one hook on every identifier. The check
  cannot sit in `validate_contracts`: that pass walks postorder, so an
  identifier is checked before the call or assignment above it types it as a
  function value. By the time the new pass runs, every position that takes a
  function value has typed the name as the function itself.
- **`hook_pascalli_check_function_name_arguments`.** It reports a name in the
  value or pointer-base role that is bound to a function taking parameters and
  still typed as its call's result. It skips a name typed `error`, which was
  refused already (a routine argument of another signature). Inside the
  function's own body the name is the result variable, as lowering reads it,
  so `Half := Half + 1` stays legal; inside a routine nested in it the name is
  a call and is refused.
- **`hook_validate_assignment`** types a function's name assigned to a routine
  as the function itself, as it already did for a function variable
  (`PASCALLI/SEM-FIX-2`). Without that, the new check would refuse `g := Half`.
  Lowering of a routine-variable destination keys on the symbol kind, so its
  BIR is unchanged. A field or element destination is lowered through the
  identifier, which now takes the function's address
  (`PASCALLI/VAR-FUNC-FIX-1`) instead of calling it.
- **`helpers::insideOwnRoutine`.** The test of whether a node lies in its
  function's own body was a static function in `sem_ops.cpp`, used by the
  subscript and field checks. It moved unchanged into the shared semantic
  helpers so the PASCALLI hook uses the same definition.

## Files changed

- `languages/pascalli/sem/pascalli_sem.json`: the `validate_function_names`
  pass.
- `languages/pascalli/sem/src/json_hooks.cpp` and
  `languages/pascalli/sem/include/bucle/langs/pascalli/sem/json_hooks.hpp`: the
  new hook, its registration, and the assignment retype.
- `languages/pascalli/interface/src/pascalli_control_panel.cpp`: the
  `validate-function-names` alias and its place in the hardcoded pass plan.
- `include/bucle/compiler/sem/helpers.hpp`, `src/compiler/sem/helpers.cpp` and
  `src/compiler/sem/ops/sem_ops.cpp`: `insideOwnRoutine` moved.
- Submitted: `languages/pascalli/sem/src/package.cpp` and `passes.cpp`.
- `docs/languages/pascalli/semantics/semantic_hooks_reference.md`,
  `semantic_passes_reference.md` and `semantic_rules_reference.md`.
- Two new PASCALLI compile cases. `function_name_missing_arguments_error`
  covers an assignment, an expression operand and a `writeln` argument, a
  function of two parameters, a string result, a pointer base, and the name
  inside a routine nested in the function. `function_name_value_forms_balanced`
  is heap-balanced, with `--deep` goldens: the result variable read in its own
  body, also after a forward declaration, and a function's name assigned to a
  routine variable, a record field and an array element.
- Moved goldens, one `expected.sem.txt` line per `g := F` in 12 cases: the
  right-hand side is typed as the function instead of its result. No BIR,
  LLVM or stdout golden changed.
- `docs/todo.md`: the entry removed; two new entries for the gaps below.

## Generated files regenerated

- `bucle gen` for all three languages with the rebuilt Stable compiler before
  the first Dev build, and for PASCALLI after the JSON change.
- `bucle submit --language pascalli --what all`: of 76 indexed files, only
  `package.cpp` and `passes.cpp` changed.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Every form reproduced on the unchanged Stable compiler: the three named by
  the entry, the pointer base, and the field and element stores fail BIR
  verification. Both new cases fail it there.
- Dev and Stable builds: passed, warning-free.
- `--strategy parity --deep` on Dev and on Stable: PASCALLI compile 342
  passed, PASCALLI frontend 86 passed.
- Dev, `--strategy parity`: BUBAS frontend 32, BUBAS compile 150, BUCHAR
  frontend 203, BUCHAR compile 1827. No failure.
- `test.py diagnose --build dev`: all six suites and regeneration idempotence
  passed. `test.py idempotence --language pascalli --build dev`: OK.
- `function_name_value_forms_balanced` under `--heaptrc`, hardcoded, Dev,
  `-O 0` and `-O 2`: the expected output, 32 allocations and 32 frees.
- `check_examples.py --build dev --filter pascalli`: 5 examples compiled and
  ran.

## Remaining risk

- **`@F` of a function with parameters still fails BIR verification.** The
  identifier under `@` has no role and is lowered as a call. What `@` of a
  routine should mean is a design question. Recorded in `todo.md`
  (`PASCALLI/LOWER-FIX-3`).
- **A procedure passed to `writeln` prints nothing.** `writeln(Show)` compiles
  and prints an empty line in Dev and Stable, while the procedure is refused
  in an assignment. Recorded in `todo.md` (`PASCALLI/LOWER-FIX-4`).
- **The check reads two identifier roles.** `variable_operand_rhs` covers
  every expression position, `case` selectors and `for` bounds included, and
  `pointer_base` the dereference. A future grammar role for a value position
  would need adding to the hook.
