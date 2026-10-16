<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/15_modules/01_importing_modules.md"} -->
# Importing modules

`import` brings a module's exported names into a program, either directly or
behind an alias written with `as`; a name that starts with an underscore
stays private to its module.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_15_importing_modules/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_15_importing_modules/main.bu"} -->

## How it works

- A module's name is its path with dots: `io.text.format` is the file
  `io/text/format.bu`, looked for beside the program first and then in the
  standard library.
- `import io.text.format;` makes its exported names usable as they are, so
  the program calls `fmt_left` and `fmt_fixed` directly.
- `import math.linalg as la;` puts the exports behind the alias: the program
  writes `la.linspace` and `la.eye`.
- `la.linspace(0., 1., 5)` is five evenly spaced points from 0 to 1, and
  `la.eye(3)` is the 3 by 3 identity matrix. In their declared types, the
  `1`s give the rank, not the size.

## What the compiler refuses

Every top-level name in a module is exported unless it starts with `_`. A
private name cannot be reached from outside, not even through the module's
alias:

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_15_private_name_bad/main.bu","outcome":"compile-error"} -->

## Activity

Add `import math.linalg;` beside the aliased import, and create a second
identity matrix with a plain `eye(2)`. Print the number of rows of both.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_15_importing_modules_activity/main.bu"} -->

## See also

- [Formatted output](../01_hello_world/02_formatted_output.md) - the
  `io.text.format` functions.
- [BUCHAR style contract](../../buchar_style_contract.md) - the naming rules,
  the leading underscore among them.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - imports and modules in
  full.
