<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/19_outside_world/01_arguments.md"} -->
# Reading the command line

`argc()` counts the arguments a program was started with, and `argv(i)`
returns each one as a string, which the program converts before computing
with it.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_19_arguments/main.bu"} -->

Started with three arguments:

<!-- case-args {"source":"tests/buchar/cases/compile/rbe_19_arguments/main.bu"} -->

it prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_19_arguments/main.bu"} -->

## How it works

- `argc()` is the number of arguments after the program's name.
- `argv(i)` returns argument `i` as a `string`, for `i` from 1 to `argc()`.
  `argv(0)` is the program's own path, and any other index gives an empty
  string, as the last line shows.
- Quotes on the command line group words into one argument, so `"my run"`
  arrives as one string.
- `int(argv(1))` and `float(argv(2))` turn the text into numbers.
- The program starts from defaults and replaces them only when all three
  arguments are there, so it also runs with none.

## Activity

Run the program with `buchar run main.bu -- 2 1.5 "second run"`: everything
after `--` becomes the program's arguments, and it prints two steps of 1.5.
Then run it with no arguments and read which defaults it used.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_19_arguments_activity/main.bu"} -->
<!-- activity {"source":"tests/buchar/cases/compile/rbe_19_arguments_activity_defaults/main.bu"} -->

## See also

- [Standard input](02_standard_input.md)
- [Using the buchar tool](../20_the_buchar_tool/01_compile_and_run.md)
- [The buchar command](../../../../cli/buchar.md) - `buchar run` and its
  arguments.
- [Builtin lookup](../../reference/builtins.md) - `argc` and `argv`.
