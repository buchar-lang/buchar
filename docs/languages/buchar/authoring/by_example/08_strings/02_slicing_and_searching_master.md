<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/08_strings/02_slicing_and_searching.md"} -->
# Slicing, searching and comparing

`pos` finds text inside a string, `string[a..b](s)` copies part of one, and
`s[i]` reads a single character; strings compare for equality only, while
characters are ordered.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_08_slicing_and_searching/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_08_slicing_and_searching/main.bu"} -->

## How it works

- `reading[0]` is the first byte, as a `char`, and
  `reading[reading.len - 1]` the last. Indices start at 0.
- `pos(";", reading)` is 9: positions from `pos` start at 1, and 0 means the
  text is absent, as for `"Q"`.
- Slice bounds start at 0, so the `;` found at position 9 is at index 8.
  `string[..split - 2](reading)` copies indices 0 to 7, both included, and
  `string[split..](reading)` copies from index 9 to the end. An omitted bound
  means the start or the end of the string.
- A slice is a new `string`, so `string[2..](first)` slices it again.
- `==` and `!=` compare whole strings. `<` compares two `char` values, such as
  `first[0]` and `second[0]`.
- No builtin changes case: `ord(c)` gives a character's code, and
  `chr(ord(c) - 32)` turns a lower-case ASCII letter into its capital.

## What the compiler refuses

Two strings have no order, so `<` between them does not compile:

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_08_string_order_bad/main.bu","outcome":"compile-error"} -->

A program that needs an order compares the strings character by character.

## Activity

Read the number after the `=` of `second`: slice it from index
`pos("=", second)` to the end and print it.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_08_slicing_and_searching_activity/main.bu"} -->

## See also

- [Building strings](01_building_strings.md)
- [Current limits](../../user/current_limits.md) - strings, sorting and case
  conversion.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - string slicing and
  byte indexing.
