<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Building strings

A string is built by joining pieces with `+` and `+=`, and changed in place
with `insert` and `delete`; a number joined to a string is written as text.

## The program

```buchar
# `+` joins strings, and a number joined to a string is written as text.
let name: string = "pendulum";
let length: float = 0.75;
var line: string = name + ": " + length + " m";
print(line);

# `+=` appends to a string variable.
line += ", period " + str(2) + " s";
print(line, "(" + str(line.len) + " bytes)");

# A string has no escape sequences: chr makes a character from its code.
let two_lines: string = "first" + chr(10) + "second";
print(two_lines);

# insert and delete change the variable they are given, counting from 1.
var label: string = "speed";
insert("max ", ref label, 1);
print(label);
delete(ref label, 1, 4);
print(label);

# A string built in a loop, one character at a time.
var bar: string = "";
for i in range(5):
    bar += "#";
::
print("[" + bar + "]");
```

It prints:

```text
pendulum: 0.75 m
pendulum: 0.75 m, period 2 s (28 bytes)
first
second
max speed
speed
[#####]
```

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

## See also

- [Slicing, searching and comparing](02_slicing_and_searching.md)
- [Formatted output](../01_hello_world/02_formatted_output.md) - fixed
  digits and padded columns.
- [Builtin lookup](../../reference/builtins.md) - `str`, `chr`, `insert`,
  `delete` and the other string builtins.
