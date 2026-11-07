<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../overview/pascalli_ai_guide.md"} -->
# PASCALLI AI Guide

Self-contained syntax guide for the implemented PASCALLI language. The snippets
are distilled from semantic, lowering, LLVM, and executable harness cases.

## Principles and rules

- Keywords and identifiers are case-insensitive.
- A program is `program Name;` followed by declarations and `begin ... end.`.
- The final `.` is required for programs and units.
- `;` separates declarations and statements; omit it immediately before
  `else`, and it may be omitted before a closing `end`.
- Blocks use `begin ... end`; whitespace and newlines are not significant.
- Assignment is `:=`; equality is `=`; inequality is `<>`.
- Literals are quoted, `'text'` or `"text"`; `'q'` is a `char` where a char
  or ordinal is expected. Chars take no arithmetic: use `Ord`, `Chr`.
- Array, subrange, and string operations use Pascal-style one-based positions
  where shown; declared array bounds are preserved, and every index is checked
  against them.

## Control flow

### If-then
<!-- snippet {"source":"tests/pascalli/cases/compile/ai001_if_then/main.pas","outcome":"compile-pass","region":"example"} -->

### If-then-else
<!-- snippet {"source":"tests/pascalli/cases/compile/ai002_if_then_else/main.pas","outcome":"compile-pass","region":"example"} -->

### While loop
<!-- snippet {"source":"tests/pascalli/cases/compile/ai003_while_loop/main.pas","outcome":"compile-pass","region":"example"} -->

### Repeat-until
<!-- snippet {"source":"tests/pascalli/cases/compile/ai004_repeat_until/main.pas","outcome":"compile-pass","region":"example"} -->

### For-to and for-down-to
<!-- snippet {"source":"tests/pascalli/cases/compile/ai005_for_to_and_for_down_to/main.pas","outcome":"compile-pass","region":"example"} -->

### Break and continue
<!-- snippet {"source":"tests/pascalli/cases/compile/ai006_break_and_continue/main.pas","outcome":"compile-pass","region":"example"} -->

### Case
<!-- snippet {"source":"tests/pascalli/cases/compile/ai007_case/main.pas","outcome":"compile-pass","region":"example"} -->

### Goto and label entry
<!-- snippet {"source":"tests/pascalli/cases/compile/ai008_goto_and_label_entry/main.pas","outcome":"compile-pass","region":"example"} -->

## Procedures

### Procedure
<!-- snippet {"source":"tests/pascalli/cases/compile/ai009_procedure/main.pas","outcome":"compile-pass","region":"example"} -->

No-argument procedures accept both `SayHello` and `SayHello()`.

### Function and result assignment
<!-- snippet {"source":"tests/pascalli/cases/compile/ai010_function_and_result_assignment/main.pas","outcome":"compile-pass","region":"example"} -->

No-argument functions may be called as a bare identifier.

### Parameter modes
<!-- snippet {"source":"tests/pascalli/cases/compile/ai011_parameter_modes/main.pas","outcome":"compile-pass","region":"example"} -->

### Forward declaration
<!-- snippet {"source":"tests/pascalli/cases/compile/ai012_forward_declaration/main.pas","outcome":"compile-pass","region":"example"} -->

### Procedure value
<!-- snippet {"source":"tests/pascalli/cases/compile/ai013_procedure_value/main.pas","outcome":"compile-pass","regions":"declarations statements"} -->

### Function value
<!-- snippet {"source":"tests/pascalli/cases/compile/ai014_function_value/main.pas","outcome":"compile-pass","regions":"declarations statements"} -->

### External declaration — syntax surface
<!-- snippet {"source":"tests/pascalli/cases/frontend/guide/ai015_external_declaration_syntax_surface/main.pas","outcome":"frontend-pass","region":"example"} -->

## Data types

### Scalars
<!-- snippet {"source":"tests/pascalli/cases/compile/ai016_scalars/main.pas","outcome":"compile-pass","region":"example"} -->

### Fixed-capacity strings

`string[N]` stores at most `N` characters. It supports assignment and
conversion with `string`, parameters and function results, record and array
fields, comparison, `+`, `s[i]`, `length`, `concat`, `copy`, `pos`,
`insert`, `delete`, and text I/O.

<!-- snippet {"source":"tests/pascalli/cases/compile/ai017_fixed_capacity_strings/main.pas","outcome":"compile-pass"} -->

### Constants and aliases
<!-- snippet {"source":"tests/pascalli/cases/compile/ai018_constants_and_aliases/main.pas","outcome":"compile-pass","region":"example"} -->

Constant expressions accept earlier constants, unary `+` and `-`, and numeric
`+`, `-`, and `*` operations.

### Label declaration
<!-- snippet {"source":"tests/pascalli/cases/compile/ai019_label_declaration/main.pas","outcome":"compile-pass","region":"example"} -->

### Enumeration
<!-- snippet {"source":"tests/pascalli/cases/compile/ai020_enumeration/main.pas","outcome":"compile-pass","regions":"declarations statements"} -->

### Subrange
<!-- snippet {"source":"tests/pascalli/cases/compile/ai021_subrange/main.pas","outcome":"compile-pass","regions":"declarations statements"} -->

A value stored into a subrange outside its range is an error: at compile time
for a constant, otherwise at runtime.

<!-- snippet {"source":"tests/pascalli/cases/compile/ai058_subrange_value_out_of_range/main.pas","outcome":"runtime-error","region":"example"} -->

### Arrays
<!-- snippet {"source":"tests/pascalli/cases/compile/ai022_arrays/main.pas","outcome":"compile-pass","regions":"declarations statements"} -->

An index outside the declared bounds is an error: at compile time for a
constant, otherwise at runtime.

<!-- snippet {"source":"tests/pascalli/cases/compile/ai057_array_index_constant_error/main.pas","outcome":"compile-error","region":"example"} -->
<!-- snippet {"source":"tests/pascalli/cases/compile/ai056_array_index_out_of_range/main.pas","outcome":"runtime-error","region":"example"} -->

### Array alias and nested array
<!-- snippet {"source":"tests/pascalli/cases/compile/ai023_array_alias_and_nested_array/main.pas","outcome":"compile-pass","regions":"declarations statements"} -->

### Record
<!-- snippet {"source":"tests/pascalli/cases/compile/ai024_record/main.pas","outcome":"compile-pass","regions":"declarations statements"} -->

### Pointer, nil, allocation, and dereference
<!-- snippet {"source":"tests/pascalli/cases/compile/ai025_pointer_nil_allocation_and_dereference/main.pas","outcome":"compile-pass","regions":"declarations statements"} -->

### Set
<!-- snippet {"source":"tests/pascalli/cases/compile/ai026_set/main.pas","outcome":"compile-pass","regions":"declarations statements"} -->

## Operators

### Arithmetic
<!-- snippet {"source":"tests/pascalli/cases/compile/ai027_arithmetic/main.pas","outcome":"compile-pass","region":"example"} -->

`/` always yields a real; `div` and `mod` are the integer pair. A `div` or `mod`
divisor the compiler can prove is zero — a literal, or a `const` — is rejected;
the rest is a runtime error.

<!-- snippet {"source":"tests/pascalli/cases/compile/ai028_arithmetic_division_by_zero/main.pas","outcome":"compile-error","region":"example"} -->
<!-- snippet {"source":"tests/pascalli/cases/compile/ai029_arithmetic_runtime_zero_divisor/main.pas","outcome":"runtime-error","region":"example"} -->

### Unary
<!-- snippet {"source":"tests/pascalli/cases/compile/ai030_unary/main.pas","outcome":"compile-pass","region":"example"} -->

### Comparison
<!-- snippet {"source":"tests/pascalli/cases/compile/ai031_comparison/main.pas","outcome":"compile-pass","region":"example"} -->

### Boolean, bitwise, and shifts
<!-- snippet {"source":"tests/pascalli/cases/compile/ai032_boolean_bitwise_and_shifts/main.pas","outcome":"compile-pass","region":"example"} -->

`and`, `or`, and `xor` accept boolean and integer operands.

`shr` is a logical shift: it shifts in zeros, so a negative value becomes a
large positive one. Use `div` to halve a signed value. A shift count of 64 or
more gives 0.

<!-- snippet {"source":"tests/pascalli/cases/compile/ai051_shift_count_and_sign/main.pas","outcome":"compile-pass","region":"example"} -->

A negative count is rejected when it is a literal or a `const`, and is a
runtime error otherwise.

<!-- snippet {"source":"tests/pascalli/cases/compile/ai052_shift_negative_count/main.pas","outcome":"compile-error","region":"example"} -->
<!-- snippet {"source":"tests/pascalli/cases/compile/ai053_shift_runtime_negative_count/main.pas","outcome":"runtime-error","region":"example"} -->

### Set operations and membership
<!-- snippet {"source":"tests/pascalli/cases/compile/ai033_set_operations_and_membership/main.pas","outcome":"compile-pass","region":"example"} -->

### Address, dereference, index, and member access
<!-- snippet {"source":"tests/pascalli/cases/compile/ai034_address_dereference_index_and_member_access/main.pas","outcome":"compile-pass","region":"example"} -->

## Keywords

`program`, `unit`, `interface`, `implementation`, `initialization`,
`finalization`, `uses`, `const`, `type`, `var`, `out`, `label`,
`begin`, `end`, `procedure`, `function`, `forward`, `external`,
`if`, `then`, `else`, `while`, `do`, `repeat`, `until`, `for`,
`down`, `to`, `case`, `of`, `otherwise`, `goto`, `break`,
`continue`, `array`, `record`, `set`, `in`, `new`, `dispose`,
`nil`, `true`, `false`, `not`, `and`, `or`, `xor`, `div`,
`mod`, `shl`, `shr`.

## Built-ins

### Output
<!-- snippet {"source":"tests/pascalli/cases/compile/ai035_output/main.pas","outcome":"compile-pass","region":"example"} -->

### Input
<!-- snippet {"source":"tests/pascalli/cases/compile/ai036_input/main.pas","outcome":"compile-pass","region":"example"} -->

### Numeric and ordinal functions
<!-- snippet {"source":"tests/pascalli/cases/compile/ai037_numeric_and_ordinal_functions/main.pas","outcome":"compile-pass","region":"example"} -->

### String queries and construction
<!-- snippet {"source":"tests/pascalli/cases/compile/ai038_string_queries_and_construction/main.pas","outcome":"compile-pass","region":"example"} -->

`+` joins any two of `string`, `string[N]` and `char` into a `string`, so two
chars make a two-character string. A number is not converted.

<!-- snippet {"source":"tests/pascalli/cases/compile/ai054_string_plus_type_error/main.pas","outcome":"compile-error","region":"example"} -->

`s[i]` is the `char` at position `i`, counted from 1, of a `string` or
`string[N]`; it can be read and assigned. A position outside `1..Length(s)` is
a runtime error.

<!-- snippet {"source":"tests/pascalli/cases/compile/ai055_string_index_out_of_range/main.pas","outcome":"runtime-error","region":"example"} -->

### String mutation
<!-- snippet {"source":"tests/pascalli/cases/compile/ai039_string_mutation/main.pas","outcome":"compile-pass","region":"example"} -->

### Clocks
<!-- snippet {"source":"tests/pascalli/cases/compile/ai040_clocks/main.pas","outcome":"compile-pass","region":"example"} -->

`Now`, `Ticks` and `MSecNow` take no argument list, so they are written as bare
names in the way `InputLn` is.

`Now` is a `real`: seconds on a clock that never runs backwards. Its zero point
is not specified, so a difference is meaningful and the value on its own is not.

<!-- snippet {"source":"tests/pascalli/cases/compile/ai041_clocks/main.pas","outcome":"compile-pass","region":"example"} -->

`Ticks` is the processor's cycle counter. It advances across work, but it is not
time: on a machine whose clock rate varies, a cycle is not a fixed duration.

`MSecNow` is the calendar, in milliseconds since 1970-01-01 UTC. It is the only
one of the three that can jump, because setting the machine's clock moves it in
either direction — so it answers what time it is, never how long something took.

<!-- snippet {"source":"tests/pascalli/cases/compile/ai042_clocks/main.pas","outcome":"compile-pass","region":"example"} -->

Two reads of `Now` around a computation whose result nobody uses may measure
nothing, because the computation itself can be removed. Write the result out, or
store it somewhere that is read, and the work stays.

### Running another program
<!-- snippet {"source":"tests/pascalli/cases/compile/ai049_running_another_program/main.pas","outcome":"compile-pass","region":"example"} -->

`ExecuteProcess(path, arg...)` starts the executable at `path`, lets it share
this program's console, waits for it, and returns its exit code.
`CaptureProcess(path, arg...)` captures both output directions instead and
returns a `TProcessResult` with `status`, `code`, `output` and `error`.

Nothing searches for the program: `path` names the file, so the system path is
not consulted. A program that wants a shell names one and passes the line as an
argument. The arguments are written at the call, one per operand, and reach the
child exactly as written — a space, a quote or a trailing backslash inside one
neither splits it nor swallows the next.

<!-- snippet {"source":"tests/pascalli/cases/compile/ai050_a_child_that_never_ran/main.pas","outcome":"compile-pass","region":"example"} -->

`ExecuteProcess` returns `-1` for a child that could not be STARTED, which is
also a code a real program can return — so a caller that must tell the two apart
uses `CaptureProcess` and reads `status`. `TProcStatus` has eight values:
`ProcOk`, `ProcInvalid`, `ProcNotFound`, `ProcNotExecutable`, `ProcDenied`,
`ProcUnavailable`, `ProcCapture` and `ProcPlatform`. `ProcCapture` is the only
failure that still carries a real exit code: the child ran and finished, and
only its text was lost. On any failure `output` and `error` are empty strings
rather than absent.

Nothing streams: the result is complete when the call returns, so a child's whole
output is held in memory. There is no background child and no way to stop one.

### Command-line arguments
<!-- snippet {"source":"tests/pascalli/cases/compile/ai043_command_line_arguments/main.pas","outcome":"compile-pass","region":"example"} -->

`ParamCount` is the number of arguments after the program name, written as a
bare name like `Now`. `ParamStr(i)` returns argument `i` as a `string`: `1` to
`ParamCount` are the arguments, `0` is the program's own path, and any other
index gives an empty string. Quotes group words into one argument, and non-ASCII
text arrives as UTF-8.

<!-- snippet {"source":"tests/pascalli/cases/compile/ai044_command_line_arguments/main.pas","outcome":"compile-pass","region":"example"} -->

`ParamStr` takes exactly one integer.

<!-- snippet {"source":"tests/pascalli/cases/compile/ai045_command_line_arguments/main.pas","outcome":"compile-error","region":"example"} -->

## Modules

### Program import
<!-- snippet {"source":"tests/pascalli/cases/frontend/guide/ai046_program_import/main.pas","outcome":"frontend-pass"} -->

### Unit, exports, and lifecycle
<!-- snippet {"source":"tests/pascalli/cases/frontend/guide/ai047_unit_exports_and_lifecycle/main.pas","outcome":"frontend-pass"} -->

## Complete executable program

<!-- snippet {"source":"tests/pascalli/cases/compile/ai048_complete_executable_program/main.pas","outcome":"compile-pass"} -->
