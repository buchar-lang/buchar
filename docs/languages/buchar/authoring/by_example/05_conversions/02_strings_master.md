<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/05_conversions/02_strings.md"} -->
# Converting to and from text

`str` turns a value into text, and `int` and `float` read a number back out
of text, which is how a program takes numbers from its command line.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_05_strings/main.bu"} -->

It reads two command-line arguments. Started with:

<!-- case-args {"source":"tests/buchar/cases/compile/rbe_05_strings/main.bu"} -->

it prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_05_strings/main.bu"} -->

## How it works

- `str` writes an `int`, a `float`, a `bool` or a `char` as a `string`. A
  `float` gets six significant digits, and a large one, such as `2.5e6`,
  turns to scientific notation.
- `"count = " + count` joins a string and a number with no `str` between
  them.
- `argv(1)` and `argv(2)` are the program's first two arguments, as
  strings. `int(...)` and `float(...)` read the numbers they spell.
- `ord(digit) - ord('0')` is the value of a digit character, which is how the
  loop builds the number 2026 one character at a time.
- `chr` turns a byte value back into a `char`: `ord('a') + 25` is `z`.

## Activity

Run the program with other numbers, for example with
`buchar run main.bu -- 3 1.5`, and check the product on the fourth line.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_05_strings_activity/main.bu"} -->

## See also

- [Converting between numbers](01_numeric.md)
- [Booleans and characters](../02_primitives/02_bool_and_char.md)
- [Formatted output](../01_hello_world/02_formatted_output.md) - choosing the
  digits a number is written with.
- [The buchar command](../../../../cli/buchar.md) - passing arguments to
  `buchar run`.
