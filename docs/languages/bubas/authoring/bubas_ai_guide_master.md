<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../overview/language_ai_guide.md"} -->
# BUBAS AI Guide

Self-contained syntax guide for the implemented BUBAS language. Examples marked
**executable** are derived from compile cases; examples marked **parser-only**
are accepted by the frontend but are not executable.

## Principles and rules

- Keywords and identifiers are case-insensitive.
- Every nonblank program line starts with an integer line number.
- Newline ends a program line; `:` separates statements on the same line.
- Numeric variables are floating-point and need no suffix.
- String variables and arrays use a `$` suffix; strings use double quotes.
- `LET` is required for assignment.
- `IF ... THEN` controls the remainder of the line; there is no `ELSE` form.
- Array indices and substring positions use parentheses.
- Blank lines are accepted; indentation has no meaning.

## Control flow

### If-then

<!-- snippet {"source":"tests/bubas/cases/compile/ai001_if_then/main.bas","outcome":"compile-pass"} -->

### For-next

<!-- snippet {"source":"tests/bubas/cases/compile/ai002_for_next/main.bas","outcome":"compile-pass"} -->

### For-next with step

<!-- snippet {"source":"tests/bubas/cases/compile/ai003_for_next_with_step/main.bas","outcome":"compile-pass"} -->

### Goto

<!-- snippet {"source":"tests/bubas/cases/compile/ai004_goto/main.bas","outcome":"compile-pass"} -->

### Gosub-return

<!-- snippet {"source":"tests/bubas/cases/compile/ai005_gosub_return/main.bas","outcome":"compile-pass"} -->

### Stop

<!-- snippet {"source":"tests/bubas/cases/compile/ai006_stop/main.bas","outcome":"compile-pass"} -->

## Procedures

### DEF FN with parameters

<!-- snippet {"source":"tests/bubas/cases/compile/ai007_def_fn_with_parameters/main.bas","outcome":"compile-pass"} -->

### DEF FN without parameters

<!-- snippet {"source":"tests/bubas/cases/compile/ai008_def_fn_without_parameters/main.bas","outcome":"compile-pass"} -->

## Data types

### Numeric variable

<!-- snippet {"source":"tests/bubas/cases/compile/ai009_numeric_variable/main.bas","outcome":"compile-pass"} -->

### String variable

<!-- snippet {"source":"tests/bubas/cases/compile/ai010_string_variable/main.bas","outcome":"compile-pass"} -->

### One-dimensional numeric array

<!-- snippet {"source":"tests/bubas/cases/compile/ai011_one_dimensional_numeric_array/main.bas","outcome":"compile-pass"} -->

### Multidimensional numeric array

<!-- snippet {"source":"tests/bubas/cases/compile/ai012_multidimensional_numeric_array/main.bas","outcome":"compile-pass"} -->

### String array — parser-only

<!-- snippet {"source":"tests/bubas/cases/frontend/guide/ai013_string_array_parser_only/main.bas","outcome":"frontend-pass"} -->

### String slice — parser-only

<!-- snippet {"source":"tests/bubas/cases/frontend/guide/ai014_string_slice_parser_only/main.bas","outcome":"frontend-pass"} -->

Parentheses and square brackets are accepted by the slice/subscript grammar.

### String-array element followed by slice — parser-only

<!-- snippet {"source":"tests/bubas/cases/frontend/guide/ai015_string_array_element_followed_by_slice_parser_only/main.bas","outcome":"frontend-pass"} -->

## Operators

### Arithmetic and precedence

<!-- snippet {"source":"tests/bubas/cases/compile/ai016_arithmetic_and_precedence/main.bas","outcome":"compile-pass"} -->

Precedence, highest first: parentheses/functions, power `^`, unary `+ -`,
`* /`, `+ -`, comparisons, `NOT`, `AND`, `OR`.

### Comparison

<!-- snippet {"source":"tests/bubas/cases/compile/ai017_comparison/main.bas","outcome":"compile-pass"} -->

Comparison operators: `=`, `<>`, `<`, `<=`, `>`, `>=`.

### Boolean

<!-- snippet {"source":"tests/bubas/cases/compile/ai018_boolean/main.bas","outcome":"compile-pass"} -->

### String concatenation

<!-- snippet {"source":"tests/bubas/cases/compile/ai019_string_concatenation/main.bas","outcome":"compile-pass"} -->

## Keywords

`LET`, `PRINT`, `INPUT`, `DIM`, `IF`, `THEN`, `FOR`, `TO`, `STEP`, `NEXT`,
`GOTO`, `GOSUB`, `RETURN`, `DEF`, `FN`, `STOP`, `NOT`, `AND`, `OR`, `RND`,
`TIMER`, `TICKS`, `MSEC`, `COMMANDCOUNT`.

## Built-ins

### Print values and separators

<!-- snippet {"source":"tests/bubas/cases/compile/ai020_print_values_and_separators/main.bas","outcome":"compile-pass"} -->

`PRINT` accepts numeric/string expressions. `;` concatenates print fields and
`,` uses the runtime tab separator.

### Input

<!-- snippet {"source":"tests/bubas/cases/compile/ai021_input/main.bas","outcome":"compile-pass"} -->

### Numeric functions

<!-- snippet {"source":"tests/bubas/cases/compile/ai022_numeric_functions/main.bas","outcome":"compile-pass"} -->

### Clocks

<!-- snippet {"source":"tests/bubas/cases/compile/ai023_clocks/main.bas","outcome":"compile-pass"} -->

`TIMER` is monotonic seconds with no specified zero point, so differences are
meaningful. `TICKS` is the processor cycle count, not a fixed duration. `MSEC`
is Unix time in milliseconds and can move when the machine clock changes. All
three are numeric values.

A computation between two clock reads can be removed when its result is never
used. Print or otherwise use the measured result to keep the work observable.

### Running another program

<!-- snippet {"source":"tests/bubas/cases/compile/ai028_running_another_program/main.bas","outcome":"compile-pass"} -->

`SHELL(path$, arg$, ...)` runs the program at `path$` and answers its exit code.
`path$` names the file; the system path is not searched. Its output goes where
this program's output goes and cannot be captured. A program that could not be
started answers `-1`.

<!-- snippet {"source":"tests/bubas/cases/compile/ai029_shell_arguments/main.bas","outcome":"compile-pass"} -->

Arguments are written one per value and reach the program exactly as written.

### Command-line arguments

<!-- snippet {"source":"tests/bubas/cases/compile/ai024_command_line_arguments/main.bas","outcome":"compile-pass"} -->

```text
2
alpha
two words
```

For `program.exe alpha "two words"`: `COMMANDCOUNT` counts the arguments;
`COMMAND$(N)` returns argument `N`, `0` being the program path. Other numbers
give `""`.

### String-producing functions

<!-- snippet {"source":"tests/bubas/cases/compile/ai025_string_producing_functions/main.bas","outcome":"compile-pass"} -->

### String-consuming numeric functions

<!-- snippet {"source":"tests/bubas/cases/compile/ai026_string_consuming_numeric_functions/main.bas","outcome":"compile-pass"} -->

## Complete executable program

<!-- snippet {"source":"tests/bubas/cases/compile/ai027_complete_executable_program/main.bas","outcome":"compile-pass"} -->
