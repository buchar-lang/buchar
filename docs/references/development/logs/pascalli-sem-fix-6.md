<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/SEM-FIX-6 - the numeric built-ins check their argument, and narrow integers are numbers

**Commit:** `e7d2a49b` (2026-11-08)

`Abs`, `Sqr`, `Trunc`, `Round` and `Sqrt` took any argument, and any number of
them. Each form below is now a located semantic error (SG1):

| Form | Before | Now |
| --- | --- | --- |
| `x := trunc(s)` of a set, `x := round(p)` of a pointer, `sqrt(nil)` | IR verification failed | `Trunc requires a numeric argument, not 'set of subrange'`, `... not 'pointer'` |
| `writeln(sqrt(fv))`, `fv` a one-parameter function variable | IR verification failed | `call to 'fv' expects 1 argument(s), but 0 provided` |
| `r := abs(r)` of a record | compiled: `Abs` is typed as its argument | `Abs requires a numeric argument, not 'record'` |
| a char, a boolean, a string, an enumeration, an array, a routine | refused by the consumer, or not at all | `... requires a numeric argument, not '<type>'` |
| `abs(1, 2)`, `sqrt(4.0, 9.0)` | the second argument dropped | `Abs expects 1 argument(s)` |

An argument is numeric if it has an integer kind, a subrange or `real`. Every
PASCALLI subrange has an `integer` base. A refused call is typed `error`, so
`writeln(sqr(r))` and `abs(abs(r))` each report once.

Probing the accepted kinds showed that `Trunc`, `Round` and `Sqrt` of a
subrange also failed IR verification. Probing the success case then turned up
a wider defect, which the maintainer folded into this phase. A `byte`,
`shortint`, `word`, `longword` or integer subrange was refused beside a `real`
(`r + b`, `b < r`), under `/`, under a sign or `not`, and under the bitwise
operators. Fixing `/` then exposed a defect present in Stable:
`integer / integer` was the integer quotient. `r := i / j` with 7 and 2
stored 3, and `writeln(7 / 2)` failed IR verification. The guide's example
`r := i / 2` sits in a `compile_only` case, which never runs, so nothing saw
the value. The maintainer chose to extend the ordinal typing rows
(DG-SEM-FIX-6-A, in `docs/languages/pascalli/design_visions_and_plans.md`).

## How

- **A numeric branch in `hook_validate_fixed_string_call`.** It sits beside
  the `Ord`/`Succ`/`Pred`/`Chr` branch and has the same shape: the arity is
  checked at the call and the kind at the argument. A function variable that
  takes arguments gets `refuse_function_value_without_arguments`
  (`PASCALLI/LOWER-FIX-4`). A parameterless one is its call, typed as its
  result, so `sqrt(g)` of a `function: real` is accepted.
- **Ordinal rows (DG-SEM-FIX-6-A).** `pascalli_sem.json` gains `ordinal × real`
  and `real × ordinal` rows for `+ - * /` and the comparisons, `ordinal /
  ordinal`, `ordinal` rows for `and or xor shl shr << >>`, and unary `+ - not`
  of an ordinal. Each gives `integer`, `real` or `boolean`, never the operand's
  own type, so `-b` of a `byte` is negative. `hook_resolve_binary_operator_type`
  extends DG-CHAR-LITERAL-B's char/enum refusal to `/` and the bitwise
  operators, and to a comparison of either with a `real`.
  `hook_resolve_unary_operator_type` refuses a sign or `not` of either.
- **Lowering classifies an operand by `domainOf`.** Core `lower_ops.cpp` decided
  integer-to-real conversion with `isIntegerFamilyKind`, which leaves out
  `Subrange`. Three sites now use `domainOf`, as `impl_widen_to_complex`
  already did: the numeric built-ins, the mixed `real` comparison, and the
  power operands. A subrange takes its base's domain.
- **`/` converts its operands.** With a `real` result, the `/` arm passed
  `i64` operands to `fdiv_f64`. The backend picks the instruction from the
  operand type, so it emitted `sdiv`. Each integer operand is now converted
  by its own type first, unless the unsigned-wide conversion above already did
  it.

## Files changed

- `languages/pascalli/sem/src/json_hooks.cpp`: the numeric built-in branch,
  and the char/enum refusals in both operator hooks.
- `languages/pascalli/sem/pascalli_sem.json`: 28 binary and 3 unary rows.
- `languages/pascalli/sem/src/package.cpp`: submitted from the JSON.
- `src/compiler/lowering/ops/lower_ops.cpp`: three `domainOf` conversions and
  the `/` operand conversion.
- Four new PASCALLI compile cases:
  - `numeric_builtin_argument_error` covers each refused kind and the arity of
    all five built-ins. It includes a function parameter, a function name, a
    function-typed field, and the consumers that must not report again.
  - `numeric_builtin_integer_kinds`, with `--deep` goldens, runs all five over
    every integer kind, a subrange, `real` and a parameterless function
    variable.
  - `narrow_integer_real_operators`, with `--deep` goldens, runs every newly
    admitted operator over each narrow kind and a subrange, and covers
    `i / j`, `7 / 2` and `r := i / j`.
  - `char_enum_operator_error` refuses a char and an enumeration under each
    newly admitted operator.
- `docs/languages/pascalli/design_visions_and_plans.md`: DG-SEM-FIX-6-A.
- `docs/languages/pascalli/semantics/semantic_hooks_reference.md`: the
  `hook_validate_fixed_string_call` row and the binary hook section.
- `docs/todo.md`: the entry removed.

No existing golden moved.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build, and for
  PASCALLI again after the JSON change. The build trees predated the
  `PASCALLI/LOWER-FIX-3` and `-4` merges, but no generator source or canonical
  input changed in between.
- `bucle submit --language pascalli --what all`: 76 records promoted, and only
  `package.cpp` changed content.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Every form reproduced on the unchanged Stable compiler, including
  `r := i / j` storing 3. `numeric_builtin_argument_error`,
  `numeric_builtin_integer_kinds` and `narrow_integer_real_operators` fail on
  it. `char_enum_operator_error` passes on it, so it guards the new rows against
  admitting a char or an enumeration.
- Dev and Stable builds: passed, warning-free.
- `--strategy parity` on Dev: PASCALLI compile 354 (with `--deep`), PASCALLI
  frontend 87, BUBAS frontend 32, BUBAS compile 150, BUCHAR frontend 203,
  BUCHAR compile 1827. No failure.
- `--strategy parity --deep` on Stable: PASCALLI compile 354, PASCALLI frontend
  87. No failure.
- `test.py diagnose --build dev`: all six suites and regeneration idempotence
  passed. `test.py idempotence --language pascalli --build dev`: OK, 76
  indexed files match the Stable tree.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`: OK.

## Remaining risk

- **`Abs` and `Sqr` of a subrange are typed as the subrange.** `t := abs(t)`
  is range-checked at the store, so it cannot store an out-of-range value
  silently. But a `writeln(sqr(t))` result is typed as a subrange whose range
  it may exceed. The values printed are right.
- **`not` of a narrow integer is integer-promoted.** `not b` of a `byte` 4 is
  -5, as `-b` is -4. A dialect that keeps the operand's width would give 251.
  This follows DG-SEM-FIX-6-A's rule that every new operator gives an
  `integer`.
