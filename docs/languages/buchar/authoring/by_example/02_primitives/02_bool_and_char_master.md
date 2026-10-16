<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/02_primitives/02_bool_and_char.md"} -->
# Booleans and characters

A `bool` is `true` or `false` and is what every comparison produces; a `char`
is one byte, written in single quotes, and is what a string is made of.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_02_bool_and_char/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_02_bool_and_char/main.bu"} -->

## How it works

- `-5 < 0` is a `bool`, and so is every other comparison: `==`, `!=`, `<`,
  `<=`, `>` and `>=`.
- `and`, `or` and `not` combine booleans. A comparison binds tighter than
  `and`, so `letter >= 'A' and letter <= 'Z'` needs no parentheses.
- `'B'` is a `char`. `ord` gives its byte value, 66, and `chr` turns a byte
  value back into a `char`.
- `pred` and `succ` step a `char` back and forward by one, and two `char`
  values compare by their byte values.
- `"grade " + grade` joins a string and a `char` into a new string.
- `word[0]` reads one byte of a string as a `char`; indices start at 0, and
  `word.len` is the string's length.
- `for letter in word` visits each `char` of the string in turn.

## Activity

Count the lowercase letters of `word` as well, with a second loop that tests
`letter >= 'a' and letter <= 'z'`, and print the count after `capitals`.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_02_bool_and_char_activity/main.bu"} -->

## See also

- [Integers and floats](01_numbers.md)
- [Working with complex numbers](03_complex.md)
- [Current limits](../../user/current_limits.md) - what strings and
  characters do not do yet.
