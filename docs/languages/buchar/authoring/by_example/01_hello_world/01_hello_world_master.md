<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/01_hello_world/01_hello_world.md"} -->
# Hello, world

A BUCHAR program is its statements, run in the order they are written: there
is no entry-point function to declare and nothing to import for `print`.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_01_hello_world/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_01_hello_world/main.bu"} -->

## How it works

- `print` writes its arguments on one line and ends the line. Given several
  values, it puts one space between them, and it accepts a string, an
  integer, a float and a `bool` alike.
- A statement ends with `;`.
- `#` starts a comment, which runs to the end of the line.

## Activity

Save the program as `main.bu` and run it with `buchar run main.bu`. Then add a
third `print` that writes your name and the year, as two separate values.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_01_hello_world_activity/main.bu"} -->

## See also

- [Getting started with BUCHAR](../../user/getting_started.md) - installing,
  compiling and running.
- [Coming from Python, MATLAB, or Fortran](../../user/coming_from_python_matlab_fortran.md)
