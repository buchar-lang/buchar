<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../overview/buchar_ai_guide.md"} -->
# BUCHAR AI Guide

Self-contained syntax guide for BUCHAR. Unless marked **syntax/AST only**,
snippets are derived from semantic/lowering coverage; executable forms are
derived from compile/runtime cases.

## Principles and rules

- Keywords are lowercase; identifiers are case-sensitive.
- A program is a sequence of top-level declarations/statements; no entry-point
  wrapper is required.
- `;` separates simple statements and declarations. A trailing `;` is accepted.
- `:` opens a block and `::` closes it. Indentation is conventional only.
- `#` starts a line comment; newlines do not terminate statements by themselves.
- `let` declares an immutable value; `var` declares mutable storage; `expr`
  declares a symbolic expression. One keyword per kind — a declaration's first
  token says what it is.
- A `let`/`var` either annotates its type (`let x: int = 1;`) or infers with
  `:=` (`let x := 1;`). A bare `=` without an annotation does not parse.
- Function return types use `->`; integer division is `//`.
- Integer arithmetic wraps around on overflow; it is never undefined.
- Collection indices are zero-based. Multidimensional indices are comma-separated.
- Numeric loops are written `range(...)`. The `..` token is a **closed** bound
  and appears only in view slice specifiers and symbolic bounds.
- Type, rank, arity, mutability, dimension, and capacity errors are rejected
  before LLVM emission.

## Control flow

### If

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai001_if/main.bu","outcome":"frontend-pass"} -->

### If-else

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai002_if_else/main.bu","outcome":"frontend-pass"} -->

### While

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai003_while/main.bu","outcome":"frontend-pass"} -->

### For with range

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai004_for_with_range/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/t1449_range_step/main.bu","outcome":"compile-pass","region":"stepped"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/t1452_range_step_errors/main.bu","outcome":"compile-error","region":"zero_step"} -->

- A third argument is an integer step, downward when negative. A zero step that
  is only known at run time stops the program.

`range(...)` is only the source of a `for`; it is not a value.

<!-- snippet {"source":"tests/buchar/cases/compile/t1329_range_outside_for/main.bu","outcome":"compile-error","region":"range_value"} -->

### For over a collection

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai005_for_over_a_collection/main.bu","outcome":"frontend-pass"} -->

A bare bracket literal is iterated as the `list` that `:=` infers from it:

<!-- snippet {"source":"tests/buchar/cases/compile/t1253_for_bracket_literal/main.bu","outcome":"compile-pass","region":"for_literal"} -->

### Nested loops and multidimensional index

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai006_nested_loops_and_multidimensional_index/main.bu","outcome":"frontend-pass"} -->

### For with an index — `at`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai007_for_with_an_index_at/main.bu","outcome":"frontend-pass"} -->

The index names are visible only in the loop body, and their count must match
the source's rank. Sources include `array`, `dynarray`, `list`, and `string`.

A finalised sparse matrix requires row and column bindings and visits stored
entries only:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai008_for_with_an_index_at/main.bu","outcome":"frontend-pass"} -->

Sparse iteration is by value. Use `.update(row, col, value)` to replace an
existing stored entry; `for ref` and iteration over an assembly `sparsearray`
are rejected.

`assoc[K, T]` iteration binds each value and its key:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai009_for_with_an_index_at/main.bu","outcome":"frontend-pass"} -->

### For with a filter — `where`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai010_for_with_a_filter_where/main.bu","outcome":"frontend-pass"} -->

The predicate is evaluated per element and must be `bool`. It combines with
`at`: `for v at i in xs where v > 2:`.

### For that mutates — `ref`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai011_for_that_mutates_ref/main.bu","outcome":"frontend-pass"} -->

Without `ref` the loop variable is an immutable borrow. A `ref` loop needs a
mutable source and cannot iterate a `set`, whose elements are keys.

### With — block scope with bindings

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai012_with_block_scope_with_bindings/main.bu","outcome":"frontend-pass"} -->

Each binding is immutable and uses `:=`. A later binding sees the earlier ones.
The separator is `;`, since `,` is reserved for co-equal item lists. The
bindings end at `::`, and none may reuse the name of a value already declared
(see *Names are not masked*).

### Break and continue

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai013_break_and_continue/main.bu","outcome":"frontend-pass"} -->

### Match with else

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai014_match_with_else/main.bu","outcome":"frontend-pass"} -->

### Match with multiple selectors and empty arm

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai015_match_with_multiple_selectors_and_empty_arm/main.bu","outcome":"frontend-pass"} -->

## Procedures

### Typed function

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai016_typed_function/main.bu","outcome":"frontend-pass"} -->

### A `def` and the file's top-level values

There are no closures. A `let`/`var` at the top level of the file has *program*
lifetime, so a `def` may read and write it, in a program and in a `module` file
alike:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai017_a_def_and_the_file_s_top_level_values/main.bu","outcome":"frontend-pass"} -->

An initializer runs where it is written, in declaration order, so a top-level
value may depend on a statement above it. A **`view`** (or `ref`) borrows into
the frame that declares it, stays a frame local, and a `def` cannot read it —
pass it as a parameter.

A `def` is declared only at the top level, never inside another block:

<!-- snippet {"source":"tests/buchar/cases/compile/t1201_def_inside_def/main.bu","outcome":"compile-error","region":"def_in_def"} -->

### Void function and empty return

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai018_void_function_and_empty_return/main.bu","outcome":"frontend-pass"} -->

### Inferred symbolic-style function

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai019_inferred_symbolic_style_function/main.bu","outcome":"frontend-pass"} -->

A symbolic declaration takes no annotation on either side. Its dimension comes
from the body under the actual arguments and is checked at the slot being
initialised.

### Parameter modes — `ref` and `own`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai020_parameter_modes_ref_and_own/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai274_parameter_modes_ref_and_own/main.bu","outcome":"compile-error","region":"rejected_1"} -->

A plain parameter is an immutable, non-escaping borrow. `ref` aliases the
caller's storage and is spelled at both the declaration and the call. `own`
gives the callee an independent value from a checked copy, so the argument may
be a literal or a value of a different fixed capacity.

A `ref` changes no representation, so it aliases storage of exactly its own
type: a `ref float` does not accept an `int`.

<!-- snippet {"source":"tests/buchar/cases/compile/t1328_aggregate_component_not_converted/main.bu","outcome":"compile-error","region":"ref_number"} -->

### Tuple return and unpacking

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai021_tuple_return_and_unpacking/main.bu","outcome":"frontend-pass"} -->

The tuple value of a `return`, an unpacking assignment, or an unpacking
declaration may be written without parentheses.

<!-- snippet {"source":"tests/buchar/cases/compile/ai285_tuple_without_parentheses/main.bu","outcome":"compile-pass"} -->

A tuple literal takes the types of the slots it fills, so an unpacking
declaration's annotation or an unpacking assignment's targets widen its
elements.

<!-- snippet {"source":"tests/buchar/cases/compile/t1327_tuple_unpack_widens_literal/main.bu","outcome":"compile-pass","region":"unpack_widens"} -->

A tuple held in a variable or returned by a function is copied as it is
stored, so its element types must match the slots exactly. Unpacking targets
are written without parentheses.

<!-- snippet {"source":"tests/buchar/cases/compile/t1328_aggregate_component_not_converted/main.bu","outcome":"compile-error","region":"tuple_value"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/t1330_assignment_to_literal/main.bu","outcome":"compile-error","region":"parenthesized_targets"} -->

### Functions defined later

<!-- snippet {"source":"tests/buchar/cases/compile/ai270_functions_defined_later/main.bu","outcome":"compile-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai271_functions_defined_later/main.bu","outcome":"compile-error","region":"rejected_1"} -->

A function body may call any function of its file, itself included. Top-level
code runs in order and calls only functions defined above it.

### Function type and function value

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai022_function_type_and_function_value/main.bu","outcome":"frontend-pass"} -->

### No-argument function type

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai023_no_argument_function_type/main.bu","outcome":"frontend-pass"} -->

## Data types

### Scalar values and inference

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai024_scalar_values_and_inference/main.bu","outcome":"frontend-pass"} -->

Integer type names are `int`, `int8`, `int16`, `int32`, `int64`, `uint8`,
`uint16`, `uint32`, and `uint64`. Other primitive types are `bigint`, `float`,
`complex`, `bool`, `variant`, `string`, and `void`.

A number written with a decimal point or an exponent is a `float`, and one
written with digits alone is an `int`, which holds it exactly up to
9223372036854775807. A declared type decides instead: a literal whose value is a
whole number fills an integer slot it fits, so `1.5e3` initialises an `int` as
1500, while `1.5` is refused. An integer literal larger than 9223372036854775807
is a `bigint` where a `bigint` is expected, and an error anywhere else.

<!-- snippet {"source":"tests/buchar/cases/compile/ai275_numeric_literals/main.bu","outcome":"compile-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai276_numeric_literals/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai276_numeric_literals/main.bu","outcome":"compile-error","region":"rejected_2"} -->

### Dividing by zero

<!-- snippet {"source":"tests/buchar/cases/compile/ai025_dividing_by_zero/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai026_dividing_by_zero/main.bu","outcome":"runtime-error","region":"rejected_1"} -->

- A provable integer divisor of zero — a literal, or a folded `let` — is
  rejected; the rest is a runtime error.
- A real divisor is never rejected: `1. / 0.` is an infinity, `0. / 0.` a `nan`.

### Comparing reals and detecting a `nan`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai027_comparing_reals_and_detecting_a_nan/main.bu","outcome":"frontend-pass"} -->

- `!=` is the exact negation of `==` for every value, `nan` included.
- `<`, `<=`, `>` and `>=` are all false when either side is a `nan`.

### Complex numbers

`complex` is a numeric scalar holding a real and an imaginary component, both
`float`. Build one with `complex(re, im)`.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai028_complex_numbers/main.bu","outcome":"frontend-pass"} -->

An `int` or a `float` widens to `complex` wherever one is expected — at a
declaration, an assignment, an argument, and a result. The imaginary component
of a widened value is zero. The reverse direction is an error.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai029_complex_numbers/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai030_complex_numbers/main.bu","outcome":"compile-error","region":"rejected_1"} -->

Each constructor argument widens independently, and both are required.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai031_complex_numbers/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai032_complex_numbers/main.bu","outcome":"compile-error","region":"rejected_1"} -->

`I` is the imaginary unit, a predefined constant beside `pi` and `e`. Names are
case-sensitive, so the lowercase `i` stays free as an ordinary identifier.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai033_complex_numbers/main.bu","outcome":"frontend-pass"} -->

No declaration may take the name of a predefined constant: not `let`, `var`,
`def`, `type` or `expr`, not a parameter, not a `for` element or index, not a
`with` or `case type` binder, and not a symbolic range index such as the `k` of
`@sum[k = 1..n]`. A record field may take one, since it is a member name.

<!-- snippet {"source":"tests/buchar/cases/compile/ai283_reserved_constant_names/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai283_reserved_constant_names/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai283_reserved_constant_names/main.bu","outcome":"compile-error","region":"rejected_3"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai283_reserved_constant_names/main.bu","outcome":"compile-error","region":"rejected_4"} -->

`+`, `-`, `*`, and `/` work on complex values, and mixing a complex with an
`int` or a `float` widens the other operand.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai034_complex_numbers/main.bu","outcome":"frontend-pass"} -->

`==` and `!=` compare both components. Ordering operators are not defined for
complex values, because the complex numbers are not ordered.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai035_complex_numbers/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai036_complex_numbers/main.bu","outcome":"compile-error","region":"rejected_1"} -->

`z ^ n` raises a complex value to an integer power, including a negative one.
A fractional or complex exponent is an error.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai037_complex_numbers/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai038_complex_numbers/main.bu","outcome":"compile-error","region":"rejected_1"} -->

The augmented assignments `+=`, `-=`, `*=`, and `/=` follow the same rules.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai039_complex_numbers/main.bu","outcome":"frontend-pass"} -->

`//` and `%` are not defined for complex values.

Components, conjugation, magnitude, and phase are functions. `norm(z)` is the
same 2-norm as `abs(z)`; `abs2(z)` is the squared magnitude.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai040_complex_numbers/main.bu","outcome":"frontend-pass"} -->

Complex elementary functions use principal values.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai041_complex_numbers/main.bu","outcome":"frontend-pass"} -->

Complex values can be stored in records, tuples, and fixed arrays. Integer and
real values widen to complex when they initialize one of these typed positions.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai042_complex_numbers/main.bu","outcome":"frontend-pass"} -->

### Integer widths

A narrow integer name is a promise about storage: `int8` occupies one byte,
`uint16` two. An operation between two operands of the same width produces that
width, and a literal takes the width of the operand it is written against, so
`n + 1` on an `int8` is an `int8` and lands back in `n`. Mixing two different
widths promotes to the wider one and says so, which keeps an operand from being
truncated by the operation itself. The unsigned names carry the same arithmetic,
ordering, and equality as the signed ones.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai043_integer_widths/main.bu","outcome":"frontend-pass"} -->

A narrow result wraps at its width wherever it is read:

<!-- snippet {"source":"tests/buchar/cases/compile/t1235_narrow_arithmetic_wraps/main.bu","outcome":"compile-pass","region":"narrow_arithmetic"} -->

A `uint64` holds every value up to 18446744073709551615, including those past
the largest `int`, and prints, divides, and compares them as the unsigned
numbers they are. A negative signed value is below, and unequal to, every
`uint64`.

<!-- snippet {"source":"tests/buchar/cases/compile/ai277_unsigned_integers/main.bu","outcome":"compile-pass"} -->

A literal must fit the type it is declared with.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai044_integer_widths/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai045_integer_widths/main.bu","outcome":"compile-error","region":"rejected_1"} -->

Narrowing never happens by itself. Write the target type as a conversion, which
asserts that the value fits and reports it if not.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai046_integer_widths/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai047_integer_widths/main.bu","outcome":"compile-error","region":"rejected_1"} -->

`int8(x)` … `uint64(x)` check the value rather than discarding bits. A constant
that does not fit is a compile error; a runtime value that does not fit stops the
program.

<!-- snippet {"source":"tests/buchar/cases/compile/ai048_integer_widths/main.bu","outcome":"runtime-error"} -->

### Arbitrary-precision integer — `bigint`

<!-- snippet {"source":"tests/buchar/cases/compile/t1400_bigint_arithmetic/main.bu","outcome":"compile-pass","region":"bigint_overview"} -->

- `+ - * // % ^` and the six comparisons take a `bigint` beside a `bigint` or
  beside any integer width. `//` and `%` truncate as they do for `int`.
- Every integer widens into a `bigint` by itself; `int64(x)` … `uint8(x)` check
  the value, and `float(x)` rounds to the nearest double.
- A `bigint` has no `/`, no bitwise words or shifts, and does not mix with
  `float` or `string`.

<!-- snippet {"source":"tests/buchar/cases/compile/t1402_bigint_literal_out_of_range/main.bu","outcome":"compile-error","region":"wide_literal"} -->

### Mutable and immutable declarations

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai049_mutable_and_immutable_declarations/main.bu","outcome":"frontend-pass"} -->

### Names are not masked

A name is declared once per scope, and an inner declaration never hides a value.
Inside one `def` body with its parameters, or inside the top-level code, a
block, loop, `with` or `case type` binding may not reuse the name of a value
declared before it in an enclosing scope. Sibling scopes may reuse a name, and a
`def`'s parameters and locals may reuse a top-level name:

<!-- snippet {"source":"tests/buchar/cases/compile/t1257_declaration_name_rules_accepted/main.bu","outcome":"compile-pass","region":"reuse"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai284_names_are_not_masked/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai284_names_are_not_masked/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai284_names_are_not_masked/main.bu","outcome":"compile-error","region":"rejected_3"} -->

An `expr` formal and a symbolic range index are dummy variables of a
compile-time term, so they may share a value's name.

### Grouped declaration

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai050_grouped_declaration/main.bu","outcome":"frontend-pass"} -->

### Tuple declaration and literal

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai051_tuple_declaration_and_literal/main.bu","outcome":"frontend-pass"} -->

### Type alias

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai052_type_alias/main.bu","outcome":"frontend-pass"} -->

### Variant

`variant` holds one `int`, `float`, `complex`, or `string` and defaults to
`int(0)`.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai053_variant/main.bu","outcome":"frontend-pass"} -->

`is` tests the exact alternative; `as` exposes it without conversion and stops
on a mismatch. A type alias may name the alternative.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai054_variant/main.bu","outcome":"frontend-pass"} -->

A type-pattern binds the native static type. List all four, or add `else`.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai055_variant/main.bu","outcome":"frontend-pass"} -->

Equality requires the same alternative and equal payload. Records, tuples,
`array`, and `list` may store variants; numerical collections and `set` reject
them.

A `variant` parameter accepts whatever a `variant` variable accepts. A
`ref variant` parameter aliases the caller's storage, so its argument must
already be a variant.

<!-- snippet {"source":"tests/buchar/cases/compile/t1323_variant_parameter_boxes_argument/main.bu","outcome":"compile-pass","region":"variant_parameter"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/t1324_variant_parameter_rejections/main.bu","outcome":"compile-error","region":"ref_variant"} -->

### Enumeration

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai056_enumeration/main.bu","outcome":"frontend-pass"} -->

- Enumerators are unqualified constants; separately declared enums never mix.
- Use `ord` before arithmetic. `pred`/`succ` do not check the enum bounds.

### Character

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai057_character/main.bu","outcome":"frontend-pass"} -->

- `char` is one byte. It is what `for c in s` and `s[i]` yield.
- A character literal uses single quotes and holds exactly one character. A
  one-character string literal fills a `char` too.
- A backslash protects the next character, as it does in a string: `'\''` is the
  quote and `'\\'` the backslash. No escape is decoded anywhere in BUCHAR, so
  `chr(10)` is how a newline is named.
- It is an ordinal, not an arithmetic type. `ord`, `chr` and `str` are the only
  conversions; `pred` and `succ` step by one and do not check 0 and 255.
- The operators are `==`, `!=`, `<`, `<=`, `>`, `>=`, and concatenation with a
  string. `char + char` and `string == char` are refused.
- It goes wherever a scalar goes: a record field, an `array`/`dynarray`/`list`
  element, a `tuple` element, a `set` element, an `assoc` key, a parameter, a
  return value, a `match` selector, a `.bud` container.
- A `char` fills a `string` wherever a whole `string` value goes, as the
  one-character string; a `ref string` and a `string[n]` take none.

<!-- snippet {"source":"tests/buchar/cases/compile/t1453_char_to_string/main.bu","outcome":"compile-pass","region":"widen"} -->

<!-- snippet {"source":"tests/buchar/cases/compile/ai058_character/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai058_character/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai058_character/main.bu","outcome":"compile-error","region":"rejected_3"} -->

A string is not writable through a byte; build a new one from slices.

<!-- snippet {"source":"tests/buchar/cases/compile/ai058_character/main.bu","outcome":"compile-error","region":"rejected_4"} -->

### Fixed-capacity string

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai059_fixed_capacity_string/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai060_fixed_capacity_string/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai060_fixed_capacity_string/main.bu","outcome":"compile-error","region":"rejected_2"} -->

A write that overflows at run time stops the program:

<!-- snippet {"source":"tests/buchar/cases/compile/t211_fixed_string_runtime_overflow/main.bu","outcome":"runtime-error","region":"rejected_1"} -->

### Record and constructor

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai061_record_and_constructor/main.bu","outcome":"frontend-pass"} -->

Named fields may be omitted when defaults exist. Unknown fields are errors.

### Static array and literal

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai062_static_array_and_literal/main.bu","outcome":"frontend-pass"} -->

A static-array extent may be any expression over compile-time constants.

### Generic array constructor — syntax/AST only

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai063_generic_array_constructor_syntax_ast_only/main.bu","outcome":"frontend-pass"} -->

The constructor parses and has an AST/lowering placeholder; use declared
`array[T, extents]` or `dynarray[T, extents]` literals for executable code.

### Dynamic array

<!-- snippet {"source":"tests/buchar/cases/compile/ai064_dynamic_array/main.bu","outcome":"compile-pass"} -->

### Runtime-sized dynamic array and resize

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai065_runtime_sized_dynamic_array_and_resize/main.bu","outcome":"frontend-pass"} -->

Ranks must match across assignment/resize. Dimensions must be integers.
A `dynarray` extent may be any integer expression; it need not be constant.

### Rank-only array types

<!-- snippet {"source":"tests/buchar/cases/compile/ai286_rank_only_array_types/main.bu","outcome":"compile-pass"} -->

- A parameter, return type or record field written with `..` takes an array of
  that rank and any extents; a declaration makes an empty one.
- Every axis is `..` or every axis is an extent.
- Write "any extent" this way, never as placeholder extents (`vector[float, 1]`).

<!-- snippet {"source":"tests/buchar/cases/compile/ai287_rank_only_array_types/main.bu","outcome":"compile-error","region":"rejected_1"} -->

### Array literal value copy

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai066_array_literal_value_copy/main.bu","outcome":"frontend-pass"} -->

### Bracket literal rules

One set of rules covers `array`, `dynarray`, `vector`, `matrix`, `list` and
`set`, at every position a value goes: declaration, assignment, argument, return.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai067_bracket_literal_rules/main.bu","outcome":"frontend-pass"} -->

A literal for a rank-*N* target is written either flat, with one value per
element, or nested one level per dimension with every level matching its declared
extent. Anything between is an error:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai068_bracket_literal_rules/main.bu","outcome":"frontend-pass"} -->

- The element count must be exact. `[]` is the one shorthand and means zeroed.
- A `dynarray` whose extent is a runtime expression is checked when it runs, and
  stops the program on a mismatch.
- `list` and `set` take the values they are given — there is no count to match.
  A `set` literal deduplicates: `set[int] = [1, 2, 2]` has length 2.
- A sparse type is built by `.add(...)` and `sparsematrix[...](k)`, never by a
  bracket literal.

### Numbers convert one way

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai069_numbers_convert_one_way/main.bu","outcome":"frontend-pass"} -->

An integer fills a `float` or `complex` slot anywhere a value goes, and a
`float` fills a `complex` slot: variables, array elements, list elements,
arguments, and returns all follow the same rule. Conversion never runs in the
other direction on its own: `var y: int = 5.7;` and `s.add(1.5)` on a `set[int]`
are errors, and `int(...)` is how a value is narrowed.

### View — non-owning strided slice

`view[T, n1, …, nN]` is a rank-N *borrowed* window onto an `array` or a
`dynarray`. It copies nothing and owns nothing. Each `n` may be any integer
expression.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai070_view_non_owning_strided_slice/main.bu","outcome":"frontend-pass"} -->

Write one specifier per **source** axis. Result rank = specifier count minus the
number of fixed indices:

| Form | Meaning | Axis |
| --- | --- | --- |
| `i` | fix index `i` | dropped (rank reduction) |
| `a..b` | crop, **`b` included** | kept |
| `a..` | crop at the start | kept |
| `..b` | crop at the end | kept |
| `..` | whole axis | kept |

`.rank` and `.dimensions(i)` read the view's own shape; subscripting and
`for … in` work as on any collection, and writes go through to the source:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai071_view_non_owning_strided_slice/main.bu","outcome":"frontend-pass"} -->

Sources are `array` and `dynarray` only; a `list` or `set` has no dense strided
layout. **Lifetime is not checked** — a later `.resize(…)` on the source, or the
source leaving its scope, leaves the view dangling.

### Ref — an alias for existing storage

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai072_ref_an_alias_for_existing_storage/main.bu","outcome":"frontend-pass"} -->

A `ref[T]` is initialised where it is declared and aliases mutable storage: a
`let`, a literal, or a whole container is not addressable this way. Like `view`
it stays a frame local, so pass it as a parameter rather than reading it from a
`def`.

### Conversion between collections

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai073_conversion_between_collections/main.bu","outcome":"frontend-pass"} -->

Every conversion is an explicit constructor call; BUCHAR has no implicit
conversion between collections. Element types must agree, and a fixed-extent
target whose count differs from a dynamic-length source traps at run time.

### List

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai074_list/main.bu","outcome":"frontend-pass"} -->

### Set

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai075_set/main.bu","outcome":"frontend-pass"} -->

Sets accept scalar, string, tuple, list, and record keys where hash/equality are
implemented. A set cannot be a set key.

### Assoc

`assoc[K, T]` owns one value of type `T` for each key of type `K`. It can be
default-constructed, written as a bracket literal of `(key, value)` pairs, or
constructed explicitly:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai076_assoc/main.bu","outcome":"frontend-pass"} -->

Every literal entry has exactly two items, and duplicate constant keys are an
error. Keys follow the same hash/equality rules as `set` keys; values may be
managed values such as strings, lists, records, variants, and other
associations, but not `ref[T]` aliases.

Insertion, replacement, and insert-or-replace are distinct operations:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai077_assoc/main.bu","outcome":"frontend-pass"} -->

`.insert(key, value)` stops the program when the key already exists. Lookup and
subscript assignment stop the program when the key is absent. `.put(key,
value)` handles either case and returns `true` only for insertion.

### Vector and matrix

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai078_vector_and_matrix/main.bu","outcome":"frontend-pass"} -->

`vector[T, n]` is a rank-1 dynamic array and `matrix[T, n, m]` a rank-2 one, so
every `dynarray` member and behaviour applies. `vector` takes exactly one extent
and `matrix` exactly two; `vector[T]` and `matrix[T]` state the rank alone. With
extents, both also work as constructors:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai079_vector_and_matrix/main.bu","outcome":"frontend-pass"} -->

### Sparse array — assembly

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai080_sparse_array_assembly/main.bu","outcome":"frontend-pass"} -->

A `sparsearray` holds coordinate/value pairs of any rank. Duplicates are kept
and summed when it is converted. It cannot be indexed.

An extent may be any integer expression, here as in every collection type:
`sparsearray[float, n + 1, n]`.

### Sparse matrix — computation

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai081_sparse_matrix_computation/main.bu","outcome":"frontend-pass"} -->

`sparsematrix[T, n, m]` is rank 2 and stores rows in compressed form. Writing
`sparsematrix[T, n, m](k)` converts a rank-2 `sparsearray`: entries are sorted,
duplicates summed, zeros dropped.

- Reading a coordinate that is not stored yields zero.
- `a[i, j] = v` is an error; use `.update(i, j, v)` on a stored entry.
- `.update` at an unstored coordinate stops the program.
- A storage format may be written last: `sparsematrix[float, 4, 4, csr]`. `csr`
  is the one available.
- `sparsematrix[T]` is `sparsematrix[T, .., ..]`, a rank-only type as above.
- Elements are any integer width, `float`, `complex`, or a dimension; a narrow
  width is the storage, and a merged duplicate wraps there. Finalization may
  widen integer entries to `float` or `complex`, and float entries to `complex`.

### Persistent direct factors

- An analysis is reusable after values change, while the sparse pattern does not.
- Inputs are dimensionless `float`. Matrix columns are separate right-hand sides.
- A failure leaves destinations unchanged.
- Scope exit releases resources; `direct_release` releases early.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai082_persistent_direct_factors/main.bu","outcome":"frontend-pass"} -->

`sparse_status_from_native` names the returned pair as `.status` and
`.position`. The status is a `numerical_status`:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai083_persistent_direct_factors/main.bu","outcome":"frontend-pass"} -->

Factor classes: `dfc_llt`, `dfc_ldlt`, `dfc_lu` take a square matrix, `dfc_qr`
a square or tall one.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai084_persistent_direct_factors/main.bu","outcome":"frontend-pass"} -->

Provider policies. An external provider is installed beside the program, never
named in source:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai085_persistent_direct_factors/main.bu","outcome":"frontend-pass"} -->

### Quantity and expression declarations

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai086_quantity_and_expression_declarations/main.bu","outcome":"frontend-pass"} -->

`expr` is a declaration keyword, not a type, and no type names a symbolic
expression. Ordinary numeric execution uses `float` or a concrete
dimension/`quantity[D]` type. Quantity arrays use `vector[D, n]`;
`quantity[D, n]` is rejected.

A reciprocal dimension is written as a quotient:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_reciprocal_unit_good/main.bu","outcome":"compile-pass"} -->

## Operators

### Arithmetic and power

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai087_arithmetic_and_power/main.bu","outcome":"frontend-pass"} -->

An integer raised to an integer is an exact `int`. Past `int64` it wraps, as
`*` does. A negative exponent truncates toward zero. A `float` operand gives a
`float` power.

<!-- snippet {"source":"tests/buchar/cases/compile/t1232_integer_power_exact_and_wrapping/main.bu","outcome":"compile-pass","region":"integer_power"} -->

An integer zero raised to a negative power is a compile error where the source
states both, and stops the program otherwise:

<!-- snippet {"source":"tests/buchar/cases/compile/t1234_integer_power_zero_negative_errors/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/t1233_integer_power_zero_negative_runtime/main.bu","outcome":"runtime-error","region":"rejected_1"} -->

### Linear algebra

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai088_linear_algebra/main.bu","outcome":"frontend-pass"} -->

`*` contracts the last axis of the left operand with the first axis of the
right, which covers the inner product, both matrix-vector products, and the
matrix product; a scalar operand scales instead. `+` and `-` are elementwise.

`+`, `-` and scaling by a scalar work at any rank, so a `dynarray` with three or
more axes takes them:

<!-- snippet {"source":"tests/buchar/cases/compile/t1145_aug_assign_higher_rank/main.bu","outcome":"compile-pass","region":"rank_any"} -->

`*` and `/` between two collections are defined over rank 1 and rank 2 only:

<!-- snippet {"source":"tests/buchar/cases/compile/t1146_linalg_rank_bound/main.bu","outcome":"compile-error","region":"rank_bound"} -->

Integer, real, and complex elements mix by widening to the broadest input
domain. Complex vector contraction is Hermitian: it conjugates the left
operand. `dot` and rank-1 `*` therefore agree.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai089_linear_algebra/main.bu","outcome":"frontend-pass"} -->

`><` is the outer product of two vectors. It has multiplicative precedence and
is left associative:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai090_linear_algebra/main.bu","outcome":"frontend-pass"} -->

<!-- snippet {"source":"tests/buchar/cases/compile/ai091_linear_algebra/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai091_linear_algebra/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai091_linear_algebra/main.bu","outcome":"compile-error","region":"rejected_3"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai091_linear_algebra/main.bu","outcome":"compile-error","region":"rejected_4"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai091_linear_algebra/main.bu","outcome":"compile-error","region":"rejected_5"} -->

Dimensions propagate through the ordinary quantity algebra: an outer product's
element dimension is the product of its operands', exactly as for `*`.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai092_linear_algebra/main.bu","outcome":"frontend-pass"} -->

A sparse matrix carries `+`, `-` and `*`; a sparse pair stays sparse, and a
sparse matrix times a dense vector is dense. Storage classes are never mixed:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai093_linear_algebra/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai094_linear_algebra/main.bu","outcome":"compile-error","region":"rejected_1"} -->

Sparse kernels use the same widening and fixed-result rule. A mixed operation
does not rewrite either input collection; it creates a result whose element
domain is the joined domain.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai095_linear_algebra/main.bu","outcome":"frontend-pass"} -->

### Unary and boolean

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai096_unary_and_boolean/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/t1448_short_circuit_and_or/main.bu","outcome":"compile-pass","region":"guard"} -->

- On `bool`, `and`, `or` and `nand` evaluate the right operand only when the
  left one leaves the answer open.

### Comparison

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai097_comparison/main.bu","outcome":"frontend-pass"} -->

Strings compare for equality only; a `char` is ordered:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_string_order_good/main.bu","outcome":"compile-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/guide_string_order_bad/main.bu","outcome":"compile-error"} -->

### Bitwise words and shifts

<!-- snippet {"source":"tests/buchar/cases/compile/ai279_bitwise_and_shift_operators/main.bu","outcome":"compile-pass"} -->

- `and`, `or`, `xor`, `nand`, `not` are logical on `bool`, bitwise on integers;
  integer operands are both evaluated, and an integer never mixes with a `bool`.
- `shr` keeps a signed value's sign and shifts zeros into an unsigned one. A
  count of 64 or more gives 0, or -1 for a negative value shifted right.
- Loosest to tightest: `or`, `xor`, `and` `nand`, `not`, comparisons, `is`,
  `shl` `shr`, `+ -`, `* / // % ><`, `^`.

<!-- snippet {"source":"tests/buchar/cases/compile/ai280_bitwise_and_shift_operators/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai280_bitwise_and_shift_operators/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai280_bitwise_and_shift_operators/main.bu","outcome":"compile-error","region":"rejected_3"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai281_bitwise_and_shift_operators/main.bu","outcome":"runtime-error","region":"rejected_1"} -->

### Assignment and augmented assignment

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai098_assignment_and_augmented_assignment/main.bu","outcome":"frontend-pass"} -->

`a op= b` means `a = a op b`, so an augmented assignment is accepted exactly
where its binary spelling is and refused exactly where that is refused. `s += t`
concatenates two strings, and `s -= t` is refused because `s - t` is. It carries
no conversion of its own: `i += 2.5` on an `int` is refused for the same reason
`i = i + 2.5` is, while `n += 2` on an `int8` is accepted because `n + 2` is
itself an `int8` operation. The target may be a variable, an element, or a field.

### Calls, members, and subscripts

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai099_calls_members_and_subscripts/main.bu","outcome":"frontend-pass"} -->

## Keywords

Declarations/modules: `let`, `var`, `expr`, `derive`, `def`, `type`, `module`,
`import`, `initialization`, `finalization`.

Control: `if`, `else`, `while`, `for`, `at`, `where`, `in`, `match`, `case`,
`with`, `return`, `break`, `continue`.

Types/literals: `int`, `int8`, `int16`, `int32`, `int64`, `uint8`, `uint16`,
`uint32`, `uint64`, `float`, `complex`, `bool`, `str`, `string`, `void`,
`record`, `tuple`,
`enum`, `array`, `dynarray`, `view`, `ref`, `list`, `set`, `quantity`, `true`,
`false`.

Parameter modes: `ref` (by-reference alias), `own` (independent callee-local
copy). A parameter with neither is an immutable, non-escaping borrow.

Dimensions/rules: `basedim`, `dim`, `unit`, `prefix`, `using`, `rules`, `rule`,
`rebase`, `show`.

Operators: `and`, `nand`, `or`, `xor`, `not`, `shl`, `shr`.

## Built-ins

### Output and input

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai100_output_and_input/main.bu","outcome":"frontend-pass"} -->

`print` writes integers, `float`, `bool`, strings, `char`, enumerations (as
their ordinal), quantities, `complex` and `variant`, separated by one space and
followed by a newline. A tuple, record, array, collection, view or function
value has no printed form; print its parts.

<!-- snippet {"source":"tests/buchar/cases/compile/ai272_printing_aggregates/main.bu","outcome":"compile-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai273_printing_aggregates/main.bu","outcome":"compile-error","region":"rejected_1"} -->

`write` takes what `print` takes and leaves the line open. Output reaches a pipe
or a file only when its buffer fills or the program ends; `flush()` sends it now.

<!-- snippet {"source":"tests/buchar/cases/compile/t1487_write_and_flush/main.bu","outcome":"compile-pass","region":"writing"} -->

### Conversions

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai101_conversions/main.bu","outcome":"frontend-pass"} -->

`int(s)` and `float(s)` read the whole string as one number, with surrounding
spaces allowed. Any other text stops the program, and so does the empty string
`input()` returns past the end of input.

<!-- snippet {"source":"tests/buchar/cases/compile/t1303_string_cast_reads_whole_number/main.bu","outcome":"compile-pass","region":"reading"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/t1304_int_cast_trailing_text_traps/main.bu","outcome":"runtime-error","region":"rejected_1"} -->

### Numeric and mathematical

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai102_numeric_and_mathematical/main.bu","outcome":"frontend-pass"} -->

`min` and `max` take exactly two numeric arguments. Two `int` arguments produce
an exact `int`; if either argument is a `float`, the result is a `float`.

`pi` and `e` are values, not callable functions. `expm1(x)` is `exp(x) - 1` and
`log1p(x)` is `ln(1 + x)`, computed without forming the difference or sum that
would cost the answer its digits near zero; `@simplify` rewrites into them.
`log2` and `log10` are one step each, not a quotient of two logarithms.

### Clocks

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai103_clocks/main.bu","outcome":"frontend-pass"} -->

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai104_clocks/main.bu","outcome":"frontend-pass"} -->

`now()` has no specified zero point: a difference is meaningful, the value alone
is not. `cycles()` is not time — a cycle is not a fixed duration on a machine
whose clock rate varies. `unix_ms()` is the calendar, and the only one of the
three that can jump, because setting the machine's clock moves it either way.

All three take no arguments; passing one is an error.

<!-- snippet {"source":"tests/buchar/cases/compile/ai105_clocks/main.bu","outcome":"compile-error","region":"rejected_1"} -->

Two `now()` calls around a computation nobody uses may measure nothing, because
the computation itself can be removed. Print the result, as above, and it stays.

### Command-line arguments

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai106_command_line_arguments/main.bu","outcome":"frontend-pass"} -->

`argc()` is the number of arguments after the program name. `argv(i)` returns
argument `i` as a `string`: `1` to `argc()` are the arguments, `0` is the
program's own path, and any other index gives an empty string. Quotes group
words into one argument, and non-ASCII text arrives as UTF-8.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai107_command_line_arguments/main.bu","outcome":"frontend-pass"} -->

`argc` takes no arguments and `argv` takes one `int`; anything else is an error.

<!-- snippet {"source":"tests/buchar/cases/compile/ai108_command_line_arguments/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai108_command_line_arguments/main.bu","outcome":"compile-error","region":"rejected_2"} -->

### Vector and matrix functions

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai109_vector_and_matrix_functions/main.bu","outcome":"frontend-pass"} -->

For complex matrices, `transpose` only swaps axes and never changes values.
`adjoint` is the separate conjugate transpose. The outer product is plain
bilinear, while `dot` is Hermitian.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai110_vector_and_matrix_functions/main.bu","outcome":"frontend-pass"} -->

`axpby_into(x, s, y, ref d)` writes `d = x + s*y` in a single pass, which is
what `copy_into` followed by `axpy`, or `scale_into` followed by `axpy`, spelled
in two:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai111_vector_and_matrix_functions/main.bu","outcome":"frontend-pass"} -->

`sum`, `minimum` and `maximum` reduce a whole vector to one element, beside
`dot` and `norm`:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai112_vector_and_matrix_functions/main.bu","outcome":"frontend-pass"} -->

`divide_into` divides; it is not `scale_into` with a reciprocal. `x * (1/s)` and
`x / s` differ in the last bits, so reach for the one that says what you mean:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai113_vector_and_matrix_functions/main.bu","outcome":"frontend-pass"} -->

Setting and copying are separate functions, and they differ in what the first
argument is:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai114_vector_and_matrix_functions/main.bu","outcome":"frontend-pass"} -->

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai115_vector_and_matrix_functions/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai116_vector_and_matrix_functions/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai116_vector_and_matrix_functions/main.bu","outcome":"compile-error","region":"rejected_2"} -->

A rank-1 `view` goes wherever a `vector` goes, read or written, and nothing is
copied — a row or a column of a matrix is worked on where it lies:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai117_vector_and_matrix_functions/main.bu","outcome":"frontend-pass"} -->

- Vector functions take dense vectors or rank-1 views. `transpose` and
  `adjoint` also accept a sparse matrix and return a sparse matrix.
- A rank-1 `view` is a vector argument everywhere, including the `ref`
  destination; a rank-2 one is not, and the operators (`*`, `+`, `-`, `><`)
  take collections rather than views.
- `norm(v)` is `float`, or the element's own dimension for a dimensioned vector.
  `norm` of a single number or quantity is its `abs`.
- `dot`, `outer` and `hadamard` need two vectors; `transpose` and `adjoint`
  need a matrix.
- `scale_into`, `divide_into`, `hadamard_into`, `spmv_into`, `copy_into`,
  `axpby_into` and `axpy` reuse the destination named by their explicit `ref`
  argument.
- `axpby_into(x, s, y, ref d)` is `d = x + s*y`; `d` may be `y`, which is how an
  in-place update is spelled. Both operands and the destination must be one
  length, and `s * y` must have `x`'s dimension.
- `sum`, `minimum` and `maximum` answer the element's own type - a sum of `int`
  is an `int`, a minimum of `vector[meter]` is a `meter` - and none of them
  widens. `sum` of an empty vector is `0`; `minimum` and `maximum` of one is a
  runtime error, having no answer to give.
- A `nan` anywhere makes `sum`, `minimum`, `maximum`, `min(a, b)` and
  `max(a, b)` all answer `nan`.
- `scale_into(s, v, ref d)` takes the scalar first and `divide_into(v, s, ref d)`
  the vector, each in the order the operation reads: `d = s * v` and `d = v / s`.
  `divide_into` follows `/` exactly — truncating for `int`, IEEE for `float`.
- `fill_into(value, ref d)` takes one number; `copy_into(source, ref d)` takes a
  vector. Each rejects the other's first argument.
- `fill_into` is the one that needs no source, so its length is the
  destination's own and it stays correct after `d.resize(n)`. Every other
  destination function requires the lengths to match.
- Setting and copying are not arithmetic: `fill_into(0., ref d)` clears `d`
  whatever it held, where multiplying by zero would leave a `nan` or an
  infinity in place.

### Swapping two collections

`swap(ref a, ref b)` exchanges two collection variables without touching a
single element - what moves is the handle, so the cost is the same whether the
collections hold three values or three million:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai118_swapping_two_collections/main.bu","outcome":"frontend-pass"} -->

- Both arguments are `ref`, because both variables are rewritten.
- The two must be the same type: same kind, same element, same rank. Their
  lengths need not match, since a swap writes no element.
- Works on every owning collection - `string`, `vector`, `matrix`, `dynarray`,
  `list`, `set`, `sparsearray`, `sparsematrix`. A `view` borrows rather than
  owns and is rejected; so is a value type such as a number, a record or an
  `array`, which would be copied rather than exchanged.
- A three-way rotation is two swaps, and the vector left holding the displaced
  value is only safe to reuse once it has been written whole again.

### Sparse iterative solvers

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai119_sparse_iterative_solvers/main.bu","outcome":"frontend-pass"} -->

- `linsolve_cg`, `linsolve_pcg` — symmetric positive definite; PCG preconditions
  with the Jacobi diagonal.
- `linsolve_minres` — symmetric indefinite.
- `linsolve_bicgstab`, `linsolve_gmres`, `linsolve_tfqmr` — general nonsymmetric.
- `linsolve_jacobi` — the diagonal iteration; a zero diagonal is `ns_singular`.
- `linsolve` selects CG.
- Every solver overwrites the caller-owned solution from a zero initial guess and
  reports through `numerical_status`, which must be used:

<!-- snippet {"source":"tests/buchar/cases/compile/t1309_numerical_status_must_be_used/main.bu","outcome":"compile-error","region":"rejected_1"} -->

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai120_sparse_iterative_solvers/main.bu","outcome":"frontend-pass"} -->

A preconditioned method takes the factor as an argument, so one factorisation
serves many right-hand sides:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai121_sparse_iterative_solvers/main.bu","outcome":"frontend-pass"} -->

`linsolve_iccg` and `linsolve_icminres` take an IC(0) factor from `ic0_into`,
which exists only for a symmetric positive-definite matrix.
`linsolve_ilubicgstab`, `linsolve_pgmres`, and `linsolve_fgmres` take an ILU(0)
factor from `ilu0_into` and accept a general matrix. A factor whose shape
differs from the matrix it approximates is `ns_invalid_input`.

`linsolve_lsqr` and `linsolve_lsmr` accept a rectangular matrix: the right-hand
side has one entry per row, the solution one per column. When no solution makes
the residual zero, they minimise it.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai122_sparse_iterative_solvers/main.bu","outcome":"frontend-pass"} -->

### String operations

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai123_string_operations/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/t1307_string_mutator_requires_ref/main.bu","outcome":"compile-error","region":"rejected_1"} -->

String/numeric concatenation is accepted with dynamic and fixed strings.

A string is a value. `insert` and `delete` change only the variable they name;
a copy made earlier by assignment, or kept in a collection, keeps its text.

<!-- snippet {"source":"tests/buchar/cases/compile/ai278_string_value_semantics/main.bu","outcome":"compile-pass"} -->

### String slicing and byte indexing

A string is a sequence of bytes. `string[a..b](s)` copies the bytes from index
`a` to index `b`, both included, into a new `string`; `s[i]` reads one byte as
a `char`. Indices start at 0 and the bounds may be computed at run time.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai124_string_slicing_and_byte_indexing/main.bu","outcome":"frontend-pass"} -->

A bound outside the string stops the program: `from` must be between 0 and
`s.len`, and `to` between -1 and `s.len - 1`.

<!-- snippet {"source":"tests/buchar/cases/compile/ai125_string_slicing_and_byte_indexing/main.bu","outcome":"runtime-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai126_string_slicing_and_byte_indexing/main.bu","outcome":"runtime-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai127_string_slicing_and_byte_indexing/main.bu","outcome":"compile-error","region":"rejected_1"} -->

### Array and dynamic-array members

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai128_array_and_dynamic_array_members/main.bu","outcome":"frontend-pass"} -->

### List members

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai129_list_members/main.bu","outcome":"frontend-pass"} -->

### Set members

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai130_set_members/main.bu","outcome":"frontend-pass"} -->

### Assoc members

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai131_assoc_members/main.bu","outcome":"frontend-pass"} -->

## Dimensions and units

### Base dimensions and derived dimensions

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai132_base_dimensions_and_derived_dimensions/main.bu","outcome":"frontend-pass"} -->

### Prefix and unit

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai133_prefix_and_unit/main.bu","outcome":"frontend-pass"} -->

### Using scope and source unit

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai134_using_scope_and_source_unit/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/t1192_quantity_program_level_let/main.bu","outcome":"compile-error","region":"outside_using"} -->

A `def` signature may name quantities; a `def` body binds one inside `using`:

<!-- snippet {"source":"tests/buchar/cases/compile/t1191_quantity_inside_using/main.bu","outcome":"compile-pass","region":"def_body_using"} -->

A `def` is declared only at the top level, never inside `using`:

<!-- snippet {"source":"tests/buchar/cases/compile/t1200_def_inside_using/main.bu","outcome":"compile-error","region":"def_in_using"} -->

A source unit belongs to a declaration; an assignment or a comparison takes a
quantity declared with one:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_source_unit_assign_bad/main.bu","outcome":"compile-error"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/guide_source_unit_good/main.bu","outcome":"compile-pass"} -->

### Dimensions in mathematical functions

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai135_dimensions_in_mathematical_functions/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai136_dimensions_in_mathematical_functions/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai136_dimensions_in_mathematical_functions/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai136_dimensions_in_mathematical_functions/main.bu","outcome":"compile-error","region":"rejected_3"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai268_dimensions_in_mathematical_functions/main.bu","outcome":"compile-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai269_dimensions_in_mathematical_functions/main.bu","outcome":"compile-error","region":"rejected_1"} -->

### Quantity metadata and views

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai137_quantity_metadata_and_views/main.bu","outcome":"frontend-pass"} -->

### Conversion rules

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai138_conversion_rules/main.bu","outcome":"frontend-pass"} -->

### Rebase and show

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai139_rebase_and_show/main.bu","outcome":"frontend-pass"} -->

## Modules

### Import

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai140_import/main.bu","outcome":"frontend-pass"} -->

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai141_import/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai142_import/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai142_import/main.bu","outcome":"compile-error","region":"rejected_2"} -->

### Module and exported declaration

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai143_module_and_exported_declaration/main.bu","outcome":"frontend-pass"} -->

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai144_module_and_exported_declaration/main.bu","outcome":"frontend-pass"} -->

A module declares the path it is imported by. Leading-underscore declarations
are private. Composite globals, parameters, and return values are supported for
arrays, tuples, records, strings, lists, sets, dynarrays, and resource handles.

<!-- snippet {"source":"tests/buchar/cases/compile/ai282_imported_let_and_var/main.bu","outcome":"compile-error","region":"rejected_1"} -->

An imported `var` accepts every write its module can make; an imported `let`
accepts none.

### Module lifecycle

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai145_module_lifecycle/main.bu","outcome":"frontend-pass"} -->

## Symbolic syntax

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai146_symbolic_syntax/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai147_symbolic_syntax/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai148_symbolic_syntax/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai149_symbolic_syntax/main.bu","outcome":"compile-error","region":"rejected_3"} -->

- The dimension is inferred from the body under the actual arguments.
- It is checked where the result is used, and nowhere else.
- A symbolic call goes anywhere an expression goes.
- Differentiating `b^e` needs a numeric constant `e`.

### `derive` — a replayable recipe

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai150_derive_a_replayable_recipe/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai151_derive_a_replayable_recipe/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai152_derive_a_replayable_recipe/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai153_derive_a_replayable_recipe/main.bu","outcome":"compile-error","region":"rejected_3"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/t1369_derive_body_helper/main.bu","outcome":"compile-pass","region":"body_helper"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/t1370_derive_body_helper_bare_error/main.bu","outcome":"compile-error","region":"rejected_1"} -->

- `def` runs at run time; `derive` is replayed at compile time.
- Body binds `expr`; standalone `@log` and `@dimcheck` effects are also legal.
- A body `expr` with formals is a helper that only later body lines can apply.
- No `let`, `var`, `return`, or run-time statement is legal in the body.
- `->` names the exported bindings; `::` closes the declaration.
- Pass the expression, not a placeholder name: a bare name differentiates to zero.
- Take variables through `@d[wrt = x]`; `@d[x]` names the literal symbol `x`.

### Several outputs at once

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai154_several_outputs_at_once/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai155_several_outputs_at_once/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/t1365_derive_body_group_binding/main.bu","outcome":"compile-pass","region":"body_group"} -->

- Targets match outputs one for one, in order.
- Inside a `derive` body, a group binding unpacks another recipe into locals.
- Body targets take no formals; top-level targets must name them.
- A result may omit a target formal or capture a symbol outside its formals.

### `@select` — choosing while compiling

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai156_select_choosing_while_compiling/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai157_select_choosing_while_compiling/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai157_select_choosing_while_compiling/main.bu","outcome":"compile-error","region":"rejected_2"} -->

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai158_select_choosing_while_compiling/main.bu","outcome":"frontend-pass"} -->

- Operands alternate condition and value; an odd count makes the last the default.
- Only the chosen branch is used, so an unchosen one may hold a listing.
- Compare with `==`, `!=`, `<`, `<=`, `>`, `>=`.
- `<` and friends need numbers; `==` and `!=` also compare plain names.
- `@table`, `@sum` and `@product` cover compile-time iteration — recipes need no loop.

### The one symbolic form

```text
@<name> [ '[' <params> ']' ] '(' <operands> ')'

<param> = <name> [ ('=' | ':') <expr> [ '..' <expr> ] ]
```

- Operand parentheses are mandatory: `@d[x](a) + b` differs from `@d[x](a + b)`.
- Bare name binds positionally, `=` binds a value, `:` binds a count.
- `..` makes the value a closed range.

### `@d` — differentiation

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai159_d_differentiation/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai160_d_differentiation/main.bu","outcome":"compile-error","region":"rejected_1"} -->

- A reference leaves formals free; an application is arity-checked.
- Names resolve lexically. An operator's operand may name an `expr` declared
  below it; anywhere else, an `expr` must be declared before its use.

### `@simplify` and `@canonical`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai161_simplify_and_canonical/main.bu","outcome":"frontend-pass"} -->

- `@canonical` is the expanded normal form, so it is the equivalence test.
- `@simplify` ranks candidate spellings and returns the first.
- A result that is not a finite number is `undefined`: `@text` shows it, and
  compiling it is an error.

### `@simplify[goal = ...]`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai162_simplify_goal/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai163_simplify_goal/main.bu","outcome":"compile-error","region":"rejected_1"} -->

- `accuracy` is the default.
- `goal` ranks candidates; it does not select a rewrite set.
- `structure` is the only spelling returning an `^`-bearing form.

### `@text`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai164_text/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai165_text/main.bu","outcome":"compile-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai166_text/main.bu","outcome":"compile-error","region":"rejected_2"} -->

- Renders at compile time and compiles to a string literal.
- Applies no simplification of its own.
- Term order is deterministic, not the source spelling.
- `mode` defaults to `plain`; `units` appends one result-unit suffix.
- Labels: a named dim, else the coherent base formula, else `[dimensionless]`.

### `@latex`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai167_latex/main.bu","outcome":"frontend-pass"} -->

- Produces a LaTeX math fragment without `$` delimiters.
- Uses mathematical fractions, powers, products, functions, and delimiters.
- Preserves identifier spelling; `_` stays a literal underscore, not a subscript.
- Applies no simplification of its own.

### `@log`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai168_log/main.bu","outcome":"frontend-pass"} -->

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai169_log/main.bu","outcome":"frontend-pass"} -->

<!-- snippet {"source":"tests/buchar/cases/compile/ai170_log/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai171_log/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai172_log/main.bu","outcome":"compile-error","region":"rejected_3"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai173_log/main.bu","outcome":"compile-error","region":"rejected_4"} -->

- Outside `derive`, the default is `when=declaration`.
- Inside `derive`, the default is `when=replay`.
- `declaration` runs once; `replay` runs once per expansion; `both` does both.
- Legal only as a statement of its own.
- `rewrite` truncates on the site's first emission to a file; later emissions append.
- No form runs at run time.

### `@snapshot`, `@save`, `@load`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai174_snapshot_save_load/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai175_snapshot_save_load/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai175_snapshot_save_load/main.bu","outcome":"compile-error","region":"rejected_2"} -->

A `.buex` file is ordinary BUCHAR source, read back by the real parser:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai176_snapshot_save_load/main.bu","outcome":"frontend-pass"} -->

- `@snapshot` keeps what it saves and belongs in a value slot.
- `@save` discards it and belongs in a statement slot.
- `@load`'s operands bind the saved formals positionally.
- `_buex_key` is checked on load, over the normal form.
- One save per path per compile.
- Free names that are not formals re-bind lexically at the load site.
- `name="..."` overrides the saved name; `provenance` adds a timestamp.

### `@substitute`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai177_substitute/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai178_substitute/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai179_substitute/main.bu","outcome":"compile-error","region":"rejected_1"} -->

- Replaces symbols simultaneously in one pass; key order never matters.
- A replacement is never re-substituted.
- Applies no simplification.
- May introduce free symbols the operand never had — above, `R` and `phi`.

### `@replace`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai180_replace/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai181_replace/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai182_replace/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai183_replace/main.bu","outcome":"compile-error","region":"rejected_3"} -->

- Rules are tried in written order; the first match wins.
- `==` is punctuation here, never a comparison.
- Matching is syntactic, single-pass, and never descends into a replacement.
- A repeat variable must agree with itself by canonical key.
- Sums and products match by first fit, exact arity, no backtracking.
- `x + y + z` is `(x + y) + z`, so `A + B` binds `A` to the nested sum.

### `@expand`, `@collect`, `@coefficient`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai184_expand_collect_coefficient/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai185_expand_collect_coefficient/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai185_expand_collect_coefficient/main.bu","outcome":"compile-error","region":"rejected_2"} -->

- `@expand` and `@canonical` return the same term.
- `@collect` emits `(coefficient) * x^n`, powers ascending, constants last.
- The coefficient is never redistributed.

### Complex values in a symbolic expression

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai186_complex_values_in_a_symbolic_expression/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai187_complex_values_in_a_symbolic_expression/main.bu","outcome":"compile-error","region":"rejected_1"} -->

- `I` is an exact constant: `I^2` is `-1` with no rounding, unlike `pi` and `e`,
  which stay symbolic.
- A free symbol is complex, so `real`, `imag`, `conj` and `abs2` decline on one.
- `conj` distributes over `+`, `*` and an integer power, and through `exp`,
  `sin`, `cos` and `tan`; it declines on `ln`, `sqrt` and `arg`.
- `arg(z * w)` does not split: the identity holds only modulo `2*pi`.
- The domain follows the operand: `sqrt` of a real `-1` is `undefined`, and only
  a complex operand takes a principal branch.
- `complex(re, 0.)` is left as written, because it is complex-typed at run time.
- A `complex` value crosses an `expr` in both directions; `z ^ n` there needs an
  integer exponent, as it does everywhere else.

### `@expand[form = complex]` and `@polar`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai188_expand_form_complex_and_polar/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai189_expand_form_complex_and_polar/main.bu","outcome":"compile-error","region":"rejected_1"} -->

- `form` is `rectangular` (the default) or `complex`.
- `form = complex` gives the Cartesian form `a + I*b` and rationalises quotients.
- `@polar` is its inverse and reports when it cannot invert the operand.
- `@polar` of a numeric constant is not re-simplified, so the form survives.

### `@limit` and `@series`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai190_limit_and_series/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai191_limit_and_series/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai191_limit_and_series/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai191_limit_and_series/main.bu","outcome":"compile-error","region":"rejected_3"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai191_limit_and_series/main.bu","outcome":"compile-error","region":"rejected_4"} -->

- `@limit` resolves `0/0` and `infinity/infinity` by L'Hopital's rule.
- Substituting instead reports the form: `@substitute[x = 0.](sin(x)/x)` is `0 / 0`.
- It declines rather than guessing; one-sided and infinite limits decline too.
- `@series` is the truncated Taylor expansion, each coefficient a limit.
- Terms ascend in degree, `k!` stays an explicit divisor, zeros are dropped.
- No simplification is applied.

### `@numerator`, `@denominator`, `@together`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai192_numerator_denominator_together/main.bu","outcome":"frontend-pass"} -->

- They partition and never rewrite: `@numerator(e) / @denominator(e)` is `e`.
- They read the simplified form, where `a / b` is stored as `a * b^-1`.
- `@together` takes the LCM, works bottom-up, and does not reduce.
- It leaves a sum with no denominators alone, and `@expand` undoes it.

### `{...}` listings — `@table`, `@sum`, `@product`, `@part`, `@length`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai193_listings_listings_table_sum_product_part_length/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai194_listings_listings_table_sum_product_part_length/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai195_listings_listings_table_sum_product_part_length/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai196_listings_listings_table_sum_product_part_length/main.bu","outcome":"compile-error","region":"rejected_3"} -->

- A listing is a compile-time sequence, never the runtime `list[T]`.
- Braces write one; `[a, b]` is the runtime array literal.
- Ranges are closed at both ends.
- `@length` sizes real storage: `var jac: array[float, @length(F), @length(V)];`.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai197_listings_listings_table_sum_product_part_length/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai198_listings_listings_table_sum_product_part_length/main.bu","outcome":"compile-error","region":"rejected_1"} -->

- `@d[x]` takes a name; `@d[wrt = e]` computes the variable.
- A listing in `wrt` gives the gradient; a listing operand differentiates
  elementwise; both together give the Jacobian.
- `shape(result) = shape(operand) ⊗ shape(wrt)`, `J[i][j]` being `∂F_i/∂V_j`.
- Rows are functions, columns are variables.
- A scalar on either side drops that level; the `wrt` listing stays flat.
- `@d`, `@simplify`, `@substitute`, `@replace`, `@together` map elementwise.
- `@integrate` takes one element at a time.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai199_listings_listings_table_sum_product_part_length/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai200_listings_listings_table_sum_product_part_length/main.bu","outcome":"compile-error","region":"rejected_1"} -->

- Inside an `expr` body take a listing apart with `r[i]`, not `@part`.
- `u[1][0]` and `u[1, 0]` both mean `@part(u, 1, 0)`.

### Compile-time strings — `+`, `@length`, `@part`, `@slice`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai201_compile_time_strings_length_part_slice/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai202_compile_time_strings_length_part_slice/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai202_compile_time_strings_length_part_slice/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai203_compile_time_strings_length_part_slice/main.bu","outcome":"compile-error","region":"rejected_3"} -->

- `+` beside a string joins text; a number is auto-stringified.
- Either operand may be any value already known while compiling, not just a literal.
- The join folds where it is written, so `b` above is one literal in the program.
- A formal is bound where the expression is applied; join there, not before.
- `@length` counts characters, `@part` gives one as a string of length one.
- `@slice` ranges are closed: `0..2` is three characters, `@length(s) - 1` is last.
- The range is written `chars = a..b`; a bare `@slice[0..2]` does not parse.
- A string is a listing element, and a listing of strings materialises into `list[string]`.
- A string is not a number: `*`, `/`, `^`, `-` and unary `-` are all errors.
- `@d` and `@integrate` decline a string.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai204_compile_time_strings_length_part_slice/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai205_compile_time_strings_length_part_slice/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai205_compile_time_strings_length_part_slice/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai205_compile_time_strings_length_part_slice/main.bu","outcome":"compile-error","region":"rejected_3"} -->

- A string never becomes an identifier; the direction is one-way.
- A binding key names a symbol and never reaches inside text spelling the same.
- No operator makes a name from text, and none splices a result back as source.

### Materialising a listing into a collection

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai206_materialising_a_listing_into_a_collection/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai207_materialising_a_listing_into_a_collection/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai208_materialising_a_listing_into_a_collection/main.bu","outcome":"compile-error","region":"rejected_2"} -->

- The declared type chooses the shape.
- With no annotation you get a nested `list`, since rows may differ in length.
- Ragged lengths are legal; mixed depth is not.
- Leaf type follows the declaration, else all-integral infers `int`, else `float`.
- An argument that computes something is bound to a temporary first, so it is
  evaluated once however many elements repeat it. The temporaries are named
  `_t1`, `_t2`, ...; declaring one of those names yourself is an error.

### `@factor`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai209_factor/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai210_factor/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai210_factor/main.bu","outcome":"compile-error","region":"rejected_2"} -->

- `@expand`'s named inverse, and the only rewriting operator that can decline.
- A decline is a positioned error, not a quiet return.
- Numeric content over integral coefficients.
- Common monomial by least exponent per atom.
- Univariate square-free plus rational roots.
- Two-term difference of squares, sum or difference of cubes.
- An *atom* is anything the polynomial view cannot look inside, so `sin(x)` comes out.
- `@factor` is one of `@simplify`'s ranked candidates.

### `@integrate`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai212_integrate/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai213_integrate/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai213_integrate/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai213_integrate/main.bu","outcome":"compile-error","region":"rejected_3"} -->

- Linearity, the power rule, `1/u`, and `exp`/`sin`/`cos` at a linear argument.
- Integration by parts for a polynomial times one of those.
- No constant of integration.
- Every answer is verified by differentiation, so a slip declines.
- Numeric quadrature is never a silent fallback.
- Iterated integrals apply left to right, innermost first.

### `@solve`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai214_solve/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai215_solve/main.bu","outcome":"compile-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai216_solve/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai216_solve/main.bu","outcome":"compile-error","region":"rejected_3"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai216_solve/main.bu","outcome":"compile-error","region":"rejected_4"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai216_solve/main.bu","outcome":"compile-error","region":"rejected_5"} -->

- A bare operand is a residual with `= 0` implied; `a == b` becomes `a - b`.
- Several operands are a system; a listing operand contributes its elements.
- `shape(result) = shape(branches) ⊗ shape(wrt)`, each degeneracy dropping a level.
- A quadratic returns two roots, negative branch first, complex when the
  discriminant is negative.
- `@solve[x]` names an unknown while free; `@solve[wrt = V]` waits until `V` binds.
- Not both at once.
- Scope: a linear system with as many equations as unknowns, univariate degree
  1 and 2, and isolation through a chain of invertible calls and odd powers.
- A linear system is bounded by a work budget, not a count of unknowns: dense,
  up to 13 numeric or 5 symbolic unknowns; split into small blocks, dozens.
- A system that is not square, is singular, or is nonlinear in several
  unknowns declines, with no numeric fallback.
- Isolation needs the unknown exactly once; `sin`, `cos` and `tan` give the principal branch.
- Every answer is verified by substitution, so a cleared denominator invents no root.

### Compile-time initialization

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai217_compile_time_initialization/main.bu","outcome":"frontend-pass"} -->

Every free symbol must fold away. Use `@substitute` followed by `@simplify` when
the result should remain symbolic.

An `expr` with no free symbol is already a value, so `@init` has nothing to do:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_closed_expr_good/main.bu","outcome":"compile-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/guide_closed_expr_init_bad/main.bu","outcome":"compile-error"} -->

### Parsed and shape-checked only

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai218_parsed_and_shape_checked_only/main.bu","outcome":"frontend-pass"} -->

These report `recognised but not supported`.

## Files and raw bytes

### Opening a file

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai219_opening_a_file/main.bu","outcome":"frontend-pass"} -->

- `open(path, mode)` answers a `file`; the mode is one of `"read"`, `"write"`,
  `"append"`, `"readwrite"`, written as a literal word at the call.
- A failed open answers a *closed* handle whose `status` says why, so nothing
  stops.

### The handle carries its own status

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai220_the_handle_carries_its_own_status/main.bu","outcome":"frontend-pass"} -->

- `f.status` is the *first* failure since the handle was opened or cleared, so
  a loop may check once at the end; `f.clearstatus()` is the only reset.
- Every call on a closed handle answers `io_closed` and does nothing.
- A handle never opened answers `io_invalid`, not `io_closed`; a socket,
  `net_invalid`.

### Reading and writing bytes

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai221_reading_and_writing_bytes/main.bu","outcome":"frontend-pass"} -->

- `f.readbytes(ref target)` fills a `dynarray[uint8, n]` up to its declared
  size - never resizing it - and answers how many bytes it read. A short read at
  the end of the file is ordinary, not a failure: read until it answers 0.
- `f.writebytes(value)` writes a byte buffer and answers an `io_status`;
  `f.seek(offset)` counts bytes from the start and is 64-bit.
- `f.close()` reports a deferred write failure no earlier call could see.

### `readraw` and `writeraw` are not portable

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai222_readraw_and_writeraw_are_not_portable/main.bu","outcome":"frontend-pass"} -->

- These move a value's memory representation, with no shape, element type or
  byte order beside it: a file written on one machine is not guaranteed to be
  readable on another, and nothing in the file says so. `readraw` is for a byte
  layout someone else already fixed.

### Files without a handle

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai223_files_without_a_handle/main.bu","outcome":"frontend-pass"} -->

- `exists(path)` answers a `bool`; `remove(path)` answers an `io_status` you
  must use, having no handle to latch on.
- `exists` is true for a file and for a directory alike.

### Folders, listing and renaming

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai268_folders_listing_and_renaming/main.bu","outcome":"frontend-pass"} -->

- `isdir`, `isfile` answer a `bool`; `mkdir`, `mkpath`, `rename` and
  `listdir` answer an `io_status` that must be used.
- `listdir(path, ref names)` replaces a `list[string]` with the names in byte
  order, `.` and `..` left out; on failure the list is empty.
- `rename` stays on one volume: across volumes it answers `io_invalid`.

### Digests, local time and the environment

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai269_digests_time_and_environment/main.bu","outcome":"frontend-pass"} -->

- `sha256_file(path, ref hex)` writes `hex` on every outcome: the digest, or
  `""` on failure.
- `local_time()` changes each call; `getenv` answers `""` for an unset or
  empty variable.

## Saving and reloading a value

### `savebin` and `loadbin`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai224_savebin_and_loadbin/main.bu","outcome":"frontend-pass"} -->

- `savebin(path, value)` writes one whole value, `loadbin(path, ref target)`
  reads it back, and both return an `io_status`.
- A load writes its destination and takes `ref`; a save does not.
- No failure here stops the program. It is a value you check.

### The status is a value, and it must be used

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai225_the_status_is_a_value_and_it_must_be_used/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai226_the_status_is_a_value_and_it_must_be_used/main.bu","outcome":"compile-error","region":"rejected_1"} -->

- `io_success`, `io_not_found`, `io_permission`, `io_exists`, `io_closed`,
  `io_invalid`, `io_full`, `io_device`, `io_format`.
- `io_format`: the file was read and is not what it claims - foreign, newer, a
  failed checksum, or a shape the destination cannot hold. `io_invalid`: the
  call was wrong. One sends you to the file, the other to your code.

### What round-trips

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai227_what_round_trips/main.bu","outcome":"frontend-pass"} -->

- Every scalar; `string` and `string[n]`; `array`, `dynarray`, `vector`,
  `matrix`, `list` and `set` over a carried element, at any nesting; `record`
  and `tuple` whose every field is carried.
- `sparsearray` and `sparsematrix` are narrower: their entries must be a single
  numeric scalar.
- `assoc[K, T]` whenever its key and its value are themselves carried, and
  `variant` whenever its alternatives are.
- A `view`, a `ref`, a `file`, an `expr` and a function value are refused, and
  the message names what it refused.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai228_what_round_trips/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai229_what_round_trips/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai229_what_round_trips/main.bu","outcome":"compile-error","region":"rejected_2"} -->

A reloaded `assoc` is read through a key, never through an order:

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai230_what_round_trips/main.bu","outcome":"frontend-pass"} -->

### Extents, and which ones the file may change

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai231_extents_and_which_ones_the_file_may_change/main.bu","outcome":"frontend-pass"} -->

- An `array`'s extents are part of its type, so a file that disagrees is
  refused. A `vector`, `matrix` or `dynarray` is resized to what the file
  holds: its declared size is a starting value, not a guarantee.
- Element type, rank and storage kind must always match - a file of `float`
  never loads into an array of `int`.

### Sparse values keep their own shape

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai232_sparse_values_keep_their_own_shape/main.bu","outcome":"frontend-pass"} -->

- A `sparsearray` travels as coordinates and values, duplicates included;
  merging them is what building a `sparsematrix` does.
- A `sparsematrix` travels as compressed rows and reloads ready to query. Only
  stored entries are written, so the file is the size of the data, not the grid.

## Writing a record at a time

### `binwriter` and `binreader`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai233_binwriter_and_binreader/main.bu","outcome":"frontend-pass"} -->

- `savebin` writes one whole value; `binwriter` writes a sequence of them.
- The prototype fixes the record type and is **not** written: `count` is 0
  until the first `append`. `binreader` needs none - the file carries the type.
- `next(ref target)` says whether there was another record, so the loop ends by
  itself; `status` says whether anything went wrong, asked once afterwards.

### Reopening a file to add more

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai234_reopening_a_file_to_add_more/main.bu","outcome":"frontend-pass"} -->

- `"write"` is the default and truncates; `"append"` reopens and continues but
  does not create - a path that is not there reports `io_not_found`.
- The mode is a literal string, checked where you write it, and the record type
  must be exactly the file's: `io_format` and a closed handle if it is not.

### Reading one record by number

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai235_reading_one_record_by_number/main.bu","outcome":"frontend-pass"} -->

- `read(index, ref target)` reaches any record and leaves the cursor after it;
  `seek(index)` moves the cursor without reading.
- Past the end is `io_invalid` - your code asked for a record that is not
  there. A file that does not hold what it claims is `io_format`.

### A file whose writer never finished

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai236_a_file_whose_writer_never_finished/main.bu","outcome":"frontend-pass"} -->

- A program killed mid-run leaves a readable file: `binreader` recovers every
  complete record and reports `io_format` for the torn tail. Nothing is
  silently rounded off, and taking the prefix is a deliberate `clearstatus()`.
- `close()` states the record count and finishes the file. A handle you never
  close is finished when it goes out of scope - but only `close()` can tell you
  whether that worked.

### The record type

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai237_the_record_type/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai238_the_record_type/main.bu","outcome":"compile-error","region":"rejected_1"} -->

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai239_the_record_type/main.bu","outcome":"frontend-pass"} -->

- A record is one `array`, `dynarray`, `vector`, `matrix`, `sparsearray` or
  `sparsematrix` over a numeric element - what `savebin` accepts.
- Appending a different type is `io_invalid` and writes nothing; reading into
  one is `io_format` and leaves the destination as it was.

## Saving numbers as text

### `savetxt` and `loadtxt`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai240_savetxt_and_loadtxt/main.bu","outcome":"frontend-pass"} -->

```
1 2 3
4 5 6
```

- `savetxt(path, value)` writes one dense value, `loadtxt(path, ref target)`
  reads one back; both return an `io_status` that must be used.
- Rank 1 is one value per line; rank 2 is one line per row.
- The value is a rank-1 or rank-2 `array`, `dynarray`, `vector` or `matrix` over
  an integer or `float`.
- A float is written at seventeen significant digits, so a value read back is
  exactly the value written.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai241_savetxt_and_loadtxt/main.bu","outcome":"frontend-pass"} -->

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai242_savetxt_and_loadtxt/main.bu","outcome":"frontend-pass"} -->

- The separator is a literal `"whitespace"`, `"csv"`, `"tsv"` or one
  character, whitespace when omitted; the digit count is 1 to 17, and 17 when
  omitted.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai270_one_character_separators_and_comments/main.bu","outcome":"frontend-pass"} -->

- A one-character separator follows the `"csv"` rules, quoting included;
  `","` is `"csv"`. A space, a quote, a letter, a digit, `+`, `-` and `.` are
  refused.
- A reader skips lines starting with its comment prefix, `"#"` when omitted;
  the prefix is one to eight characters.

### What the destination's shape decides

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai243_what_the_destination_s_shape_decides/main.bu","outcome":"frontend-pass"} -->

- An `array` guarantees its extents, so they must match the file exactly.
- A `dynarray`, `vector` or `matrix` is resized to what the file holds.
- A rank-1 destination takes the file's values in order whatever its lines are.
- A failed load leaves an `array` exactly as it was.

### Reading a file something else wrote

```
# energy trace
# t      E

  0.5    1.25

  1.5    2.25
```

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai244_reading_a_file_something_else_wrote/main.bu","outcome":"frontend-pass"} -->

- Blank lines and lines beginning with `#` are skipped.
- Lines may end with either a newline or a carriage return and newline.
- Under `"whitespace"`, a run of spaces or tabs is one separator, so aligned
  columns read correctly.
- A field that is not a number is `io_format`, and so is one too large for the
  destination's element type - it is never truncated silently.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai245_reading_a_file_something_else_wrote/main.bu","outcome":"frontend-pass"} -->

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai246_reading_a_file_something_else_wrote/main.bu","outcome":"frontend-pass"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai247_reading_a_file_something_else_wrote/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai247_reading_a_file_something_else_wrote/main.bu","outcome":"compile-error","region":"rejected_2"} -->

- Numbers, `char`, `string` and `string[N]` travel as text.
- `complex` and `bool` do not, because a text file has no agreed spelling for
  either; `savebin` carries every type exactly.

## Writing a row at a time

### `textwriter` and `textreader`

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai248_textwriter_and_textreader/main.bu","outcome":"frontend-pass"} -->

- `textwriter(path)` creates or truncates a file and returns a handle.
- `w.append(...)` writes one row, taking one value per column.
- A column may be an integer, a `float`, a `char`, a `string` or a `string[N]`.
- The first row fixes how many columns the file has.
- `w.count` is how many rows have been written.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai249_textwriter_and_textreader/main.bu","outcome":"frontend-pass"} -->

- A row of the wrong width is rejected and nothing of it is written.
- `w.status` latches the first failure and survives `close`.
- `w.clearstatus()` is the only way to unlatch it.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai250_textwriter_and_textreader/main.bu","outcome":"frontend-pass"} -->

- `r.next(ref row)` fills one row and answers `true` while there was one.
- The row is a rank-1 value, resized if it is a `dynarray` and matched exactly
  if it is an `array`.
- A row whose columns have different types is a `record` instead; see below.
- `r.status` reports a failure the loop cannot; check it after the loop ends.
- A `textreader` has no row count; use `loadtxt` to read a file at once.
- `loadtxt` holds the whole file in memory - about twenty bytes per value
  against eight parsed - so a file too large for that wants a `textreader`.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai251_textwriter_and_textreader/main.bu","outcome":"frontend-pass"} -->

- A handle closes itself when its last reference goes away, but only `close()`
  says whether the data arrived.

### A row of mixed columns

A row such as `3.5, "copper", 7` has a column of each type, so the value that
holds it is a `record`: its fields are the columns, left to right.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai252_a_row_of_mixed_columns/main.bu","outcome":"frontend-pass"} -->

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai253_a_row_of_mixed_columns/main.bu","outcome":"frontend-pass"} -->

- The record's fields are matched to the file's columns in declaration order.
- The number of fields is the number of columns the line must have; a line with
  more or fewer is `io_format`.
- A refused line leaves the record holding the row before it.
- A record is a row of a `textwriter` and a `textreader` only. `savetxt` and
  `loadtxt` take an array of one element type.

### Text fields and the delimiter

Under `"csv"` and `"tsv"`, a field is quoted with `"` when it contains the
delimiter, a quote, a newline, or a space at either end, and a quote inside a
field is doubled. This is what a spreadsheet writes and reads, so such a file
opens elsewhere and reads back here unchanged.

```
plain,"has,comma","says ""hi""",café
```

- An empty field is written as `""`.
- A quoted field may contain newlines; the row continues to the closing quote.
- A field that is not closed by a quote is `io_format`.

Under `"whitespace"` there is no quoting, because a run of spaces or tabs is one
separator. A field that contains a space, a tab or a newline, or that is empty,
cannot be written there.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai254_text_fields_and_the_delimiter/main.bu","outcome":"frontend-pass"} -->

- The whole row is dropped, so the file keeps only the rows that were accepted.
- `w.status` latches `io_invalid`; `w.clearstatus()` unlatches it.
- Use `"csv"` or `"tsv"` for text that may contain spaces.

### Characters and fixed strings

- A `char` travels as one character, not as its number: `'A'` is written `A`.
- A field of any other length read into a `char` is `io_format`.
- A `string[N]` reads back only if the field fits in `N` bytes; a longer field
  is `io_format` and is never cut short.

## Running another program

Nothing searches: a path names the file, and a program wanting a shell names one.

### Starting one and waiting

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai265_running_another_program/main.bu","outcome":"frontend-pass"} -->

- `run(path, arg...)` runs the executable at `path`, waits, and answers its exit
  code. Arguments are written one per operand and arrive exactly as written.
- The child shares this program's console: nothing is redirected.

### Capturing what it wrote

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai266_capturing_what_a_child_wrote/main.bu","outcome":"frontend-pass"} -->

- `run_process(path, arg...)` captures both output directions and answers a
  `process_results`: `status`, `code`, `output` and `error`, the two strings
  being ordinary ones the record owns.
- Nothing streams: the record is complete when the call returns, so a child's
  whole output is held in memory and there is no way to ask for less.

### A child that never ran

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai267_a_child_that_never_ran/main.bu","outcome":"frontend-pass"} -->

- `run` answers `-1` when the child could not be STARTED, which a real program
  can also return — so use `run_process` and read `status` to tell them apart.
- On any failure `output` and `error` are empty strings rather than absent.
- There is no background child, no way to stop one, and an argument containing a
  NUL byte reaches the child truncated at that byte.

## Listening on a socket

A program can accept connections on the loopback interface, `127.0.0.1`. It
cannot make one: there is no dialling out, no name lookup, no encryption and no
other interface.

### Opening a listener

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai255_opening_a_listener/main.bu","outcome":"frontend-pass"} -->

- `listen(port, backlog)` answers a `listener`. A `port` of 0 asks for a free
  one and `l.port` reports which; a `backlog` of 0 or less asks for the
  platform's default.
- A failed listen answers a listener whose `status` says why, so nothing stops.
- `l.open` is `true` while it holds a socket. `l.close()` answers a
  `net_status`; closing twice answers `net_closed` and is not a failure.

### Nothing waits

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai256_nothing_waits/main.bu","outcome":"frontend-pass"} -->

- `l.accept()` answers a `connection` immediately, whether or not one arrived.
  `net_would_block` means none had, and is the ordinary answer - a program
  calls `accept` again next time round its own loop and computes in between.
- `c.receive(ref buffer)` fills a `dynarray[uint8, n]` up to its declared size
  and answers how many bytes arrived.
- Zero bytes means one of two things and `c.status` is what tells them apart:
  `net_would_block` is *nothing yet, ask again*, and `net_closed` is *the peer
  has finished, there will be no more*. Treating them alike either spins
  forever or hangs up on a live connection.

### Sending, and sending again

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai257_sending_and_sending_again/main.bu","outcome":"frontend-pass"} -->

- `c.send(buffer, offset, length)` and `c.sendtext(text, offset)` answer how
  many bytes left, which may be fewer than asked for. That is success: the
  caller adds the answer to its offset and calls again until nothing is left.
- `c.receivetext(capacity)` answers a `string` of what arrived, empty when
  nothing did.
- `c.shutdown()` says *that is the whole answer* without hanging up, so a peer
  knows the reply is complete and the program can still read what it is sent.
- `c.close()` ends it. A handle left to go out of scope closes itself.

### A listener and a connection are different types

<!-- snippet {"source":"tests/buchar/cases/compile/ai258_a_listener_and_a_connection_are_different_types/main.bu","outcome":"compile-error","region":"rejected_1"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai258_a_listener_and_a_connection_are_different_types/main.bu","outcome":"compile-error","region":"rejected_2"} -->
<!-- snippet {"source":"tests/buchar/cases/compile/ai258_a_listener_and_a_connection_are_different_types/main.bu","outcome":"compile-error","region":"rejected_3"} -->

- Only a `listener` accepts; only a `connection` transfers. Both carry
  `status`, `open`, `oserror`, `statustext`, `close()`, `clearstatus()` and
  `setblocking(flag)`.
- `net_ok`, `net_invalid`, `net_would_block`, `net_closed`, `net_in_use`,
  `net_refused`, `net_unavailable`, `net_platform`. `c.statustext` words the
  current one and `c.oserror` carries the operating system's own number.
- A `net_status` a statement throws away is an error, as an `io_status` is.
  The byte counts are not: `receive` and `send` answer a number, and the
  failure they might hide is on `status`, which the loop reads anyway.

## Plotting computed data

`import io.plot.listplot;` draws data a program already holds and writes it as
SVG or PDF, alone or inside an HTML page.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai259_plotting_computed_data/main.bu","outcome":"frontend-pass"} -->

- The caller samples and passes vectors; there is no form that takes a function.
- `plot_add(ref p, x, y, style, label)` pairs its two vectors element by
  element: point `i` is `(x[i], y[i])`. The abscissae are the caller's own and
  need not be evenly spaced, increasing, or even distinct, so a curve may
  double back or close on itself. The shorter of the two vectors decides how
  many points are drawn.
- `plot_options(...)`, `curve_style(...)` — every setting is a field with a
  default, and a caller names only what it changes. Construct these records;
  `var o: plot_options;` zeroes them instead, and a zero width draws nothing.
- A range whose bounds are equal is taken from the data, padded. An explicit
  range crops, and what falls outside it is clipped away.
- `curve_style` carries `colour`, `width`, `dash` such as `"6,3"`, and
  `marker`, a point radius that is 0 for no markers. An empty `colour` takes
  the next entry of `plot_colour`.
- `plot_epilog_line`, `plot_epilog_point`, `plot_epilog_text` and
  `plot_epilog_rect` annotate in data coordinates, so an annotation stays on
  its feature when the range changes.
- `logx` and `logy` are decade axes. A value a log axis cannot represent breaks
  the curve there rather than being drawn somewhere it is not.
- `plot_write_svg` writes a vector document, `plot_write_html` a page, and
  `plot_write_html_refresh(p, path, seconds)` a page that reloads itself — so
  a running solve that rewrites the file is watched while it proceeds.
- `plot_write_pdf` writes the same plot as a PDF.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai260_the_same_plot_as_pdf/main.bu","outcome":"frontend-pass"} -->

- Each answers a `canvas_status`; `plot_ok` says whether it arrived. Telling
  the three failures apart needs `import io.plot.canvas;` for the enumerators,
  which also exports `canvas_text_width` and the drawing primitives an epilog
  is made of.

## A run you can step through

`import io.plot.film;` keeps every frame of an evolving solve and writes them
as one page with play, pause and a slider.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai262_a_run_you_can_step_through/main.bu","outcome":"frontend-pass"} -->

- `film_new(plot_options(...), film_options(...))` takes both records: the
  first is how every frame is drawn, the second is what the page may hold.
- `film_plot(fl)` answers a `plot` already carrying the film's options, and
  `film_frame(ref fl, p)` records one. A frame contributes its series and its
  epilog; the film's options govern everything else.
- The axes, grid, ticks and legend are drawn ONCE and every frame is mapped
  through them, so a frame costs its own data alone. The range covers every
  frame, so a curve that grows does not move the axes under itself.
- The legend names the first frame's series, because it is drawn once.
- `film_options` carries `max_frames`, `max_points`, `interval_ms` and
  `replay`. A film at either limit keeps what it has, answers `false` from
  `film_frame`, counts the refusal in `film_dropped`, and says so on the page.
- `film_count`, `film_points` and `film_dropped` report what was recorded.
- `film_write(fl, path)` answers a `canvas_status` and `film_ok` says whether
  it arrived. The page needs no server and no second file.
- The page's script sets `display` on one frame at a time and computes no
  geometry, so what it shows is what the program drew.
- A film with no frames is still a document, and carries no controls.

## A run you can watch

`import io.plot.serve;` lets a solve answer a browser on the same machine while
it runs, so an update replaces the drawing without replacing the page — and
scroll position and zoom survive it, which a reloading page cannot offer.

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai263_a_run_you_can_watch/main.bu","outcome":"frontend-pass"} -->

- `serve_url` is the address to open and the only spelling guaranteed to reach
  the program: `localhost` resolves to `::1` first on a normal Windows stack
  and this listener is IPv4.
- The revision advances once per `serve_poll`, and the page fetches the drawing
  only when it has moved — so the page updates no faster than the solve polls.
- `serve_port`, `serve_token`, `serve_revision`, `serve_served` and
  `serve_refused` report what happened; a `serve_refused` above zero means
  something asked and was turned away.
- The page draws nothing. It puts the SVG this library produced into an
  element, so what a reader sees is what the program drew.
- Recording and serving are two objects: `io.plot.film` writes a page that can
  be emailed, this answers one that cannot.

### When the port is refused

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai264_when_the_port_is_refused/main.bu","outcome":"frontend-pass"} -->

- There is no silent fallback, because the two regimes need different loops:
  one polls and one rewrites a file.

## Finite volume elements

`import pde.fve;` solves `d/dt e = d/dx(K du/dx) + S` for `k` coupled fields
on a nonuniform 1D mesh; the caller writes `e`, `K` and `S` as listings and
fills them per element in its own loop.

<!-- snippet {"source":"tests/buchar/cases/compile/ai288_finite_volume_elements/main.bu","outcome":"compile-pass"} -->

- Every `breaks` entry is a node, so a material interface is a node.
- `fve_set_element` takes `K` at the element mean; `fve_set_node` takes `e`
  and `S` at each end node with that element's material.
- `fve_set_present(ref m, el, f, false)` confines field `f`; no row is needed.
- Each `fve_set_*` writer answers `false` on a shape or range mismatch.
- In time: `fve_history_start`, then per step `fve_step_for`, `fve_bdf_make`,
  `fve_predict`, the Newton loop with `fve_newton`, one more fill, and
  `fve_accept`, which answers `false` for a rejected step to retry.
- Build `fve_stepper(...)` and `fve_control(...)`; a bare `var` zeroes them.

## Complete executable program

<!-- snippet {"source":"tests/buchar/cases/frontend/guide/ai261_complete_executable_program/main.bu","outcome":"frontend-pass"} -->
