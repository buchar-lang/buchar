<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/SEM-FIX-2 - a parameterless function value is its result

**Commit:** `d760f777` (2026-11-05)

A parameterless function named where a value is expected is a call of it, and
two positions missed that rule. Semantics typed a variable or parameter of a
parameterless function type as the function, although lowering already called
it, so every value consumer refused it: with `g: function: string`,
`Concat(g, '?')` was `string builtin requires a string argument`, and with
`h: function: TPair`, `Show(h)` was `'function' cannot be passed as 'array'`
and `h[2]` was `a value of type 'function' cannot be indexed`. Outside a
function's own body, `Pair[2]` was typed as the element, but lowering looked
for the function's own slot and stored a constant 0 in its place: `IR
verification failed` for a string element at `-O 2`, and 0 for an integer
element or a character of a string result. The phase merged
`PASCALLI/CODE-UNASSIGNED` into this one.

## The decisions

DG-SEM-FIX-2-A: outside its own body, `F[i]` calls F and indexes its result;
inside it, `F[i]` still names an element of the result. DG-SEM-FIX-2-B: the
rule is Pascal's, since BUCHAR spells a call `g()` and its bare `g` is the
function value, so the two shared semantic operations apply it only when a
language opts in through an argument in its semantic JSON. Both are recorded
in the PASCALLI design document.

## Semantics

- `set_type_and_category_from_symbol` takes `roleField` and `callRole`. A
  variable or parameter of a parameterless function type whose node has the
  call role is typed as its result. PASCALLI passes `variable_operand_rhs`, so
  an assignment target, `@g` and a callee keep the variable.
- `resolve_array_access_type` takes `callFunctionBase`. A function base outside
  its own body, or a function-value base, is bound in `resolvedCall` as the
  call to make, and its result is the indexed type. Inside its own body is the
  nearest routine scope whose declaration has a child bound to the function,
  which holds for a forward declaration's definition too. Two spellings with no
  meaning are located errors (SG1): a function that takes arguments, `'Nums'
  takes arguments, so it can be indexed only inside its own body`, and an
  element of a call's result as an assignment target, `cannot assign to an
  element of the result of 'Pair'`.
- Where a function value is expected, the name is the value. The core argument
  check gives a function variable passed to a function or procedure parameter
  its function type back, and treats one passed to a `var` parameter of
  another type as a call's result, which is no variable. PASCALLI's
  assignment check keeps `p := g` a function value, and `Read` refuses a
  function variable and an element of its result as a store target.
- The interpreter and the hardcoded emitter pass both arguments; the emitter
  writes them only when a language sets them, so BUCHAR's and BUBAS's
  generated semantic passes are unchanged.

## Lowering

`impl_lower_array_access` indexes what a bound base published, as it indexes
a nested access: a function base was already called where it was lowered, and
a function-value base now is, because the auto-call of a parameterless
function variable admits a subscript base that semantics bound. A string
result is a handle, so it is stored into a hoisted slot for the byte kernel.
Lowering decides nothing itself; a language that never binds the base is
unaffected.

## Files changed

- `include/bucle/compiler/sem/ops/sem_ops.hpp`,
  `src/compiler/sem/ops/sem_ops.cpp`, `src/compiler/sem/interpreter.cpp`,
  `src/gen/emit_sem_passes.cpp`: the two op arguments, the argument check.
- `src/compiler/lowering/ops/lower_ops.cpp`: `bound_call_callee`,
  `impl_load_symbol_value`, `impl_lower_array_access`.
- `languages/pascalli/sem/pascalli_sem.json`: the opt-in;
  `languages/pascalli/sem/src/json_hooks.cpp`: assignment and `Read`; the
  submitted `languages/pascalli/sem/src/passes.cpp` and `package.cpp`.
- Extended PASCALLI compile cases `func_noarg_string_result_balanced`
  (`Concat(g, '?')`, `Length(g)`) and `func_string_array_result_balanced`
  (`Show(h)`). New cases `func_result_index_outside_body_balanced`,
  `func_result_index_with_arguments_error`,
  `func_result_element_assignment_error`,
  `func_value_element_assignment_error`, `func_value_read_target_error` and
  `func_value_var_argument_error`.
- `expected.sem.txt` of five more PASCALLI compile cases: see *Validated*.
- `docs/languages/pascalli/design_visions_and_plans.md`; `docs/todo.md`.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build, and again
  after the emitter change; `bucle submit --language pascalli --what all`,
  which moved only `sem/src/passes.cpp` and `sem/src/package.cpp`.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- The defect reproduced on the unchanged Dev compiler, hardcoded:
  `Concat(g, '?')`, `h[2]` and `Show(h)` were refused as quoted above. The
  `Pair[2]` half was not re-run on an unchanged binary; it is as the merged
  entry recorded it.
- Dev and Stable builds after the change: passed, warning-free.
- The moved set was predicted before any golden was written: every PASCALLI
  compile case that names a function variable or parameter as a value, and the
  two extended cases. The `--deep` run failed on exactly those 7; in the 5
  cases with unchanged source, on `expected.sem.txt` alone, one line each - the
  value's type, from the function type to its result. `func_arg_var`'s
  `Use(f)` and `function_value_argument`'s `Apply(selected, 4.0)` keep the
  function type, as a function parameter takes them. Each moved golden was
  backed up and audited after it was written: in the two extended cases the BIR
  delta is the added statements - two indirect calls of `g` with a release of
  each temporary, and one call of `h` into a hidden destination, `Show`, and
  both elements released - and renumbering after it.
- Complete `--strategy parity --deep --build dev`: PASCALLI compile 321
  passed; PASCALLI frontend 85; BUBAS frontend 32; BUBAS compile 149; BUCHAR
  frontend 203; BUCHAR compile 1789 passed and 24 failed, the 24 stale cases
  of `BUCLE/LIBM-FOLD`, each on `expected.ll` alone. BUCHAR's and BUBAS's
  generated semantic passes are unchanged.
- `test.py diagnose --build dev`: OK. `test.py idempotence --build dev` for
  PASCALLI, BUCHAR and BUBAS: OK. `check_runtime_fragments.py`: OK.
- `--strategy parity --build stable`: PASCALLI compile 321 and BUBAS compile
  149 passed.
- The three changed and new stdout cases by hand under the JIT, hardcoded and
  dynamic, at `-O 0` and `-O 2`, under `--heaptrc`: 12 runs, each reproducing
  its golden and balanced.
- `check_program_target.py` failed on instructions outside its pinned
  vocabulary - FMA, LZCNT/TZCNT and AVX forms, all within `x86-64-v3`, in
  counts of thousands across the corpus. Its baseline was recorded on
  2026-10-15, before the vendored libm reached every program; it was not
  re-recorded.

## Remaining risk

- **A hidden result destination takes new stack every iteration.** `Pair[2]`
  in a loop inherits it at `-O 0`, as `p := Pair` already did at `-O 0` and
  `-O 2`. Recorded in `todo.md` (`BUCLE/CODE-UNASSIGNED-B`).
- **A function assigned to a `var` function parameter corrupts the caller**,
  found while checking that such a parameter still takes a function variable.
  Recorded in `todo.md` (`PASCALLI/CODE-UNASSIGNED-A`).
- **BUCHAR accepts a subscript of a bare function name and prints nothing.**
  It does not opt in, so it is unchanged by this phase. Recorded in `todo.md`
  (`BUCHAR/CODE-UNASSIGNED-C`).
- **A field of a record result is not covered.** `Rec.x` outside the function's
  body is not a subscript and was not examined.
