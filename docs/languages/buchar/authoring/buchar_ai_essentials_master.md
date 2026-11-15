<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../overview/buchar_ai_essentials.md"} -->
# BUCHAR essentials

What most programs need, in one read. Every program here compiles and prints
the output shown under it; a line whose comment says `error:` is refused with
that message. For anything else, search `buchar_ai_index.md`.

## Rules every line obeys

- `:` opens a block and `::` closes it. Indentation is conventional only.
- `;` ends each simple statement and declaration. A newline ends nothing, so
  a statement may continue on the next line.
- `let` is immutable, `var` is mutable, `expr` is a formula. A declaration
  either annotates its type, `let x: int = 1;`, or infers it, `let x := 1;`.
- `2.` is a `float` and `2` is an `int`. An `int` widens to `float` by itself;
  narrowing is written, `int(x)`.
- `//` is integer division, `%` the remainder, `^` the power.
- `range(a, b)` runs from `a` to `b - 1`, and `range(a, b, step)` steps by
  `step`, downward when it is negative. Indices start at 0.
- A `def` is declared at the top level of a file, and a top-level `let` or
  `var` is visible inside it. There are no closures.
- `#` starts a comment. A string decodes no escapes: `chr(10)` is a newline.
- There are no exceptions. A file or solver call returns a status the program
  must use, and `int(s)` on text that is not a number stops the program.

## A program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_01_hello_world/main.bu"} -->
<!-- case-output {"source":"tests/buchar/cases/compile/rbe_01_hello_world/main.bu"} -->

## Decisions and loops

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai002_if_else/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai003_while/main.bu","outcome":"frontend-pass"} -->
<!-- case-source {"source":"tests/buchar/cases/compile/rbe_06_for_loops/main.bu"} -->
<!-- case-output {"source":"tests/buchar/cases/compile/rbe_06_for_loops/main.bu"} -->
<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai014_match_with_else/main.bu","outcome":"frontend-pass"} -->

- An `if` chain is `if ...: ... else: if ...: ... :: ::`; there is no `elif`.
- `for ref x in xs:` changes the elements; without `ref` they are read only.

## Functions

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_07_defining_functions/main.bu"} -->
<!-- case-output {"source":"tests/buchar/cases/compile/rbe_07_defining_functions/main.bu"} -->
<!-- case-source {"source":"tests/buchar/cases/compile/rbe_07_ref_and_own/main.bu"} -->
<!-- case-output {"source":"tests/buchar/cases/compile/rbe_07_ref_and_own/main.bu"} -->
<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai022_function_type_and_function_value/main.bu","outcome":"frontend-pass"} -->

- A plain parameter is read only. `ref` writes the caller's variable and is
  written at the call too; `own` gives the function a copy to change.
- A function body may call a function defined below it; top-level code calls
  only functions defined above it.

## Numbers and operators

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai069_numbers_convert_one_way/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai279_bitwise_and_shift_operators/main.bu","outcome":"compile-pass"} -->

- `and`, `or`, `xor`, `not` are logical on `bool` and bitwise on integers.
  On `bool`, the right operand runs only when the left one leaves the answer
  open: `i < n and s[i] == c` never reads past the end.
- `pi`, `e` and `I` are constants, and no name may redeclare them.
- `sqrt`, `sin`, `exp`, `ln`, `abs`, `round`, `floor` and `ceil` are built
  in; `min` and `max` take exactly two arguments.

## Text

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_05_strings/main.bu"} -->
<!-- case-args {"source":"tests/buchar/cases/compile/rbe_05_strings/main.bu"} -->
<!-- case-output {"source":"tests/buchar/cases/compile/rbe_05_strings/main.bu"} -->
<!-- case-source {"source":"tests/buchar/cases/compile/rbe_08_slicing_and_searching/main.bu"} -->
<!-- case-output {"source":"tests/buchar/cases/compile/rbe_08_slicing_and_searching/main.bu"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai278_string_value_semantics/main.bu","outcome":"compile-pass"} -->

- `print` shows a `float` to six significant digits; `str` does the same.
- `pos`, `insert` and `delete` count from 1; `s[i]` and `string[a..b](s)`
  count from 0, and `b` is included.
- `argc()` counts the arguments and `argv(1)` is the first; `input()` reads
  one line of standard input.

## Formatted output

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_01_formatted_output/main.bu"} -->
<!-- case-output {"source":"tests/buchar/cases/compile/rbe_01_formatted_output/main.bu"} -->

## Collections

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_09_lists_and_sets/main.bu"} -->
<!-- case-output {"source":"tests/buchar/cases/compile/rbe_09_lists_and_sets/main.bu"} -->
<!-- case-source {"source":"tests/buchar/cases/compile/rbe_09_assoc/main.bu"} -->
<!-- case-output {"source":"tests/buchar/cases/compile/rbe_09_assoc/main.bu"} -->
<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai062_static_array_and_literal/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai065_runtime_sized_dynamic_array_and_resize/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai088_linear_algebra/main.bu","outcome":"frontend-pass"} -->

- `array` has a fixed extent, `dynarray` a run-time one, `list` grows; an
  `assoc` maps keys to values and a `set` holds each value once.
- A parameter that takes an array of any size states the rank alone:
  `vector[float]`, `matrix[float]`, `sparsematrix[float]`,
  `dynarray[float, .., .., ..]`.
- A collection converts only through a constructor call: `list[int](table)`.
- There is no sort builtin; a program sorts with its own loop.
- `print` takes scalars, strings and quantities, not a whole collection.

## Records and enumerations

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_04_records/main.bu"} -->
<!-- case-output {"source":"tests/buchar/cases/compile/rbe_04_records/main.bu"} -->
<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai056_enumeration/main.bu","outcome":"frontend-pass"} -->

## Quantities and units

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_11_quantities/main.bu"} -->
<!-- case-output {"source":"tests/buchar/cases/compile/rbe_11_quantities/main.bu"} -->

- A quantity is declared only inside a `using` block. A `def` may take and
  return quantities, and binds new ones inside its own `using` block.
- `sin`, `exp` and `ln` take a dimensionless argument; a ratio of two
  quantities of one dimension is one. `sqrt` halves the exponents.
- `.mag[unit]` is the plain number a quantity measures in that unit.

## Symbolic work while compiling

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_12_derivatives/main.bu"} -->
<!-- case-output {"source":"tests/buchar/cases/compile/rbe_12_derivatives/main.bu"} -->
<!-- case-source {"source":"tests/buchar/cases/compile/rbe_12_integrals_and_roots/main.bu"} -->
<!-- case-output {"source":"tests/buchar/cases/compile/rbe_12_integrals_and_roots/main.bu"} -->

- `@d[x, y](g)` differentiates by `x` and then by `y`, and `@d[x:2](g)` twice
  by `x`.
- `@solve` handles linear systems, one-variable equations of degree 1 and 2,
  and an unknown it can isolate; what it cannot solve is refused while
  compiling.
- The executable holds only the resulting arithmetic.

## Status values

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai225_the_status_is_a_value_and_it_must_be_used/main.bu","outcome":"frontend-pass"} -->

- A function of the program's own reports failure the same way: it returns
  an enumeration value, and its results travel back through `ref`
  parameters.

## Traps

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_02_float_literal_bad/main.bu","outcome":"compile-error"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/rbe_05_narrowing_bad/main.bu","outcome":"compile-error"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/rbe_03_name_hiding_bad/main.bu","outcome":"compile-error"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/rbe_07_immutable_parameter_bad/main.bu","outcome":"compile-error"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/rbe_10_missing_ref_bad/main.bu","outcome":"compile-error"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/rbe_08_string_order_bad/main.bu","outcome":"compile-error"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai280_bitwise_and_shift_operators/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/t1329_range_outside_for/main.bu","outcome":"compile-error","region":"range_value"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai273_printing_aggregates/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/rbe_11_dimension_mismatch_bad/main.bu","outcome":"compile-error"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/t1192_quantity_program_level_let/main.bu","outcome":"compile-error","region":"outside_using"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/rbe_17_ignored_status_bad/main.bu","outcome":"compile-error"} -->

## Finding the rest

- `buchar_ai_index.md` maps what you would search for - `dictionary`,
  `lambda`, `derivative` - onto BUCHAR's names, and lists every section of
  `buchar_ai_reference.md` with its lines. Search it; read the lines it names.
- *Current BUCHAR limits*, at the end of this file, is what does not exist. A
  construct in neither this file nor the reference is not in the language.
- `buchar explain B0023` prints the page of the code a refusal names.
