<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/VAR-FUNC-FIX-1 - a function named as a function-value argument is passed as its address

**Commit:** `3ac9cbe3` (2026-11-08)

`Apply(Half, 10)`, with `Half` a function of one parameter passed to a
function-typed parameter, failed `BIR verification failed: ... call to
'__bucle.src.4.half' passes 0 argument(s), but that function declares 1` in
every build, mode and `-O` level. The generated and the dynamic lowering
engines lower every argument of a call before the call op runs. The core
identifier loader turned a bare function name into a zero-argument call, the
Pascal idiom. The call op's own `fn_addr` for that argument position came too
late. Semantics typed the argument as the function's result, so nothing earlier
could tell the two uses apart.

Probing the same construct turned up three more defects with the same cause or
the same gap:

- A parameterless named function, `Bump(Seven)`, compiled and called `Seven`
  once for nothing before passing it, so a side effect ran twice.
- A parameterless function variable did the same, `Bump(g)` with `g := Seven`.
  So did `Swap(g)` with a `var` parameter, whose golden carried the extra call
  and its release.
- The core argument check admitted any function or procedure wherever any
  routine was expected, and never compared a routine variable's signature.
  `Apply(Show, 10)` with a procedure and `Combine(Half)` with a function of one
  parameter where two were expected both compiled. Once the name is passed as
  an address, that would have been a silent call through a mismatched
  signature.

## How

- **PASCALLI semantics.** `hook_pascalli_char_literal_arguments` already
  retypes an argument by the parameter that takes it before the core check. It
  now also types a function's bare name passed to a function value parameter as
  the function itself (`retype_function_name`). That is the rule
  DG-SEM-FIX-2-A states: a name is its call's result except where a function
  value is expected. It is a PASCALLI hook, not core, because BUCHAR relies on
  core typing a function-bound node as its result: its own hook tells the bare
  `g.twice` from the call `g.twice(1.)` by that type. A first attempt retyped in
  core and accepted `t1175_alias_call_not_function_argument`.
- **Core argument check** (`impl_sem_validate_call_arguments`). A routine
  passed by value to a routine parameter must have that parameter's signature,
  by `areTypesStructurallyEquivalent`, the comparison assignment to a routine
  variable already used. A named subprogram a language still types as its
  result is compared by its declared type. Whether a call of it is refused
  stays the language's, so BUCHAR's diagnostic is unchanged. The old arm that
  admitted any function or procedure by symbol kind is removed. The diagnostic
  keeps the key `sem.call-argument-type-mismatch` and names the routine.
- **Core lowering** (`impl_load_symbol_value`). A function name semantics typed
  as its own function type yields its address. A parameterless function
  variable typed so yields its pointer, not a call. A subscript or field base
  keeps that type but is bound as a call (`bound_call_callee`), so it is still
  called. Leaving that out broke `func_result_index_outside_body_balanced` and
  `func_result_field_balanced` on the first run.

## Files changed

- `src/compiler/sem/ops/sem_ops.cpp`: the routine-signature check in
  `impl_sem_validate_call_arguments`.
- `src/compiler/lowering/ops/lower_ops.cpp`: two arms of
  `impl_load_symbol_value`.
- `languages/pascalli/sem/src/json_hooks.cpp`: `retype_function_name` and its
  call from `hook_pascalli_char_literal_arguments`.
- `docs/languages/pascalli/semantics/semantic_hooks_reference.md`: the hook's
  row.
- Two new PASCALLI compile cases. `function_name_argument_balanced` is
  heap-balanced, with `--deep` goldens: functions of one and of two parameters,
  a string-returning function, and a parameterless function and function
  variable whose side effect is counted. `function_argument_signature_error`
  covers a procedure, another result type, another parameter count, and a
  function variable of another signature.
- Moved goldens, each the intended delta only:
  `func_arg_named/expected.sem.txt` (the argument `GetAnswer` is typed as the
  function) and `func_value_param_assign_balanced/expected.bir` and
  `expected.ll` (the extra call of `g` before `Swap(g)` is gone, 8 indirect
  calls become 7; stdout unchanged).
- `docs/todo.md`: the entry removed; one new entry for the gap below.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build. No canonical
  JSON changed, so nothing was submitted; idempotence confirms the 76 PASCALLI
  indexed files match the Stable tree.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Dev and Stable builds: passed, warning-free.
- Dev, `--strategy parity`: PASCALLI compile 337 passed with `--deep`,
  PASCALLI frontend 86, BUBAS frontend 32, BUBAS compile 150, BUCHAR frontend
  203, BUCHAR compile 1827. No failure.
- Stable, `--strategy parity`: PASCALLI compile 337, PASCALLI frontend 86.
- `test.py idempotence --language pascalli --build dev`: OK.
- `function_name_argument_balanced` under `--heaptrc`, hardcoded, Dev and
  Stable, `-O 0` and `-O 2`: the same output in all four, 10 allocations and
  10 frees. The harness ran it heap-balanced in both modes.
- A function passing itself from its own body, `Apply(Descend, v - 1)`,
  printed the expected result.

## Remaining risk

- **A function with parameters named without arguments still reaches
  lowering.** `i := Half` and `writeln(Half)` pass semantics and fail BIR
  verification, as before. Queued as `PASCALLI/LOWER-FIX-2`.
- **The signature check is core, so it reaches BUCHAR.** A BUCHAR function or
  routine variable passed to a function parameter of a different signature is
  now refused by the core check. No BUCHAR case exercised that, and all 1827
  pass.
- **Beyond the entry.** The parameterless and `var` spurious calls and the
  signature check were not named in the entry. They are fixed here because
  each has the same cause, or because passing the address without the check
  would have turned a loud failure into a silent mismatched call.
