<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/19_outside_world/02_standard_input.md"} -->
# Standard input

`input()` reads one line of standard input as a string, so a program can take
its data from the keyboard or from a file given to it.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_19_standard_input/main.bu"} -->

Given these lines on standard input:

<!-- case-stdin {"source":"tests/buchar/cases/compile/rbe_19_standard_input/main.bu"} -->

it prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_19_standard_input/main.bu"} -->

## How it works

- `input()` waits for one line and returns it as a `string`, without its line
  ending. The first call reads the sample's name.
- `int(input())` reads the second line and turns it into the number of
  readings that follow; `float(input())` reads each reading.
- A line that is not wholly one number stops the program with a runtime error
  that quotes it. So does reading past the last line, where `input()` returns
  the empty string.
- Saying first how many lines follow lets the `for` loop read exactly that
  many.
- Run from a console, the program waits for you to type each line. Saved in a
  file such as `readings.txt`, the same lines reach it with
  `buchar run main.bu < readings.txt`.

## Activity

Keep the smallest reading as well, the way the loop keeps the largest, and
print it after `largest`. It prints `smallest 0.750`.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_19_standard_input_activity/main.bu"} -->

## See also

- [Reading the command line](01_arguments.md)
- [Formatted output](../01_hello_world/02_formatted_output.md) - `fmt_fixed`.
- [Builtin lookup](../../reference/builtins.md) - `input`.
