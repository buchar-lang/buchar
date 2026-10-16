<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/15_modules/02_your_own_module.md"} -->
# A module of your own

A module is a `.bu` file that starts with `module <name>;`. A program beside
it imports it by that name, and uses every top-level name the module does not
mark private with a leading underscore.

## The module

Saved as `geometry.bu`:

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_15_own_module/main.bu","file":"geometry.bu"} -->

## The program

Saved as `main.bu`, in the same folder:

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_15_own_module/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_15_own_module/main.bu"} -->

## How it works

- `import geometry;` finds `geometry.bu` beside `main.bu` before it looks in
  the standard library, so `buchar run main.bu` in that folder needs nothing
  else.
- `hypotenuse`, `golden_diagonal` and the constant `golden_ratio` are exported,
  so the program uses them as if it had declared them.
- `_square` is private to the module. The module's own functions call it, and
  the program cannot.

## Activity

Add a private constant `let _pi: float = 3.14159265;` to `geometry.bu`, and a
function `circle_area(r: float) -> float` that returns `_pi * _square(r)`.
Print `circle_area(2.)` from the program. Then print `_pi` from the program
as well, and read what the compiler says.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_15_own_module_activity/main.bu"} -->
<!-- activity {"source":"tests/buchar/cases/compile/rbe_15_own_module_activity_private/main.bu"} -->

## See also

- [Importing modules](01_importing_modules.md) - modules of the standard
  library, and the alias `as`.
- [BUCHAR style contract](../../buchar_style_contract.md) - the naming rules,
  the leading underscore among them.
