<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/08_strings/01_building_strings.md"} -->
# Building strings

A string is built by joining pieces with `+` and `+=`, and changed in place
with `insert` and `delete`; a number joined to a string is written as text.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_08_building_strings/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_08_building_strings/main.bu"} -->

## How it works

- `name + ": " + length + " m"` joins strings, and `length`, a `float`,
  joins as its text.
- `str(2)` turns a number into a `string` explicitly; `line.len` is the
  string's length in bytes.
- `line += ...` appends to a string variable.
- A string literal decodes no escape sequences, so `chr(10)`, the character
  with code 10, is how a newline gets into a string.
- `insert("max ", ref label, 1)` puts `"max "` before position 1, and
  `delete(ref label, 1, 4)` removes 4 characters from position 1. Both count
  from 1 and change the variable they are given, which is written with `ref`.
- `bar += "#"` inside a loop builds a string one piece at a time.

## Activity

Change `range(5)` to `range(int(length * 20.))`, so that the bar's length
follows `length`, and count the `#` marks.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_08_building_strings_activity/main.bu"} -->

## See also

- [Slicing, searching and comparing](02_slicing_and_searching.md)
- [Formatted output](../01_hello_world/02_formatted_output.md) - fixed
  digits and padded columns.
- [Builtin lookup](../../reference/builtins.md) - `str`, `chr`, `insert`,
  `delete` and the other string builtins.
