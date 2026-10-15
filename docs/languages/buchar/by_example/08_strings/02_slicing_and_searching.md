<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Slicing, searching and comparing

`pos` finds text inside a string, `string[a..b](s)` copies part of one, and
`s[i]` reads a single character; strings compare for equality only, while
characters are ordered.

## The program

```buchar
let reading: string = "T=293.15;P=101325";

# s[i] reads one byte as a char; indices start at 0.
print(reading[0], reading[reading.len - 1]);

# pos finds the first occurrence and counts from 1; 0 means not found.
let split: int = pos(";", reading);
print("';' at", split, "and 'Q' at", pos("Q", reading));

# string[a..b](s) copies bytes a to b, both included, into a new string.
let first: string = string[..split - 2](reading);
let second: string = string[split..](reading);
print(first, "|", second);
print(string[2..](first));

# Strings compare with == and != only; chars are ordered.
print(first == "T=293.15", first != second);
print(first[0] < second[0]);

# There is no case conversion: ord and chr do it one char at a time.
var upper: string = "";
for c in "kelvin":
    if c >= 'a' and c <= 'z':
        upper += chr(ord(c) - 32);
    else:
        upper += c;
    ::
::
print(upper);
```

It prints:

```text
T 5
';' at 9 and 'Q' at 0
T=293.15 | P=101325
293.15
true true
false
KELVIN
```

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

```buchar
let first: string = "apple";
let second: string = "banana";
print(first < second);   # error: no operator '<' between 'string' and 'string'
```

A program that needs an order compares the strings character by character.

## Activity

Read the number after the `=` of `second`: slice it from index
`pos("=", second)` to the end and print it.

## See also

- [Building strings](01_building_strings.md)
- [Current limits](../../user/current_limits.md) - strings, sorting and case
  conversion.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - string slicing and
  byte indexing.
