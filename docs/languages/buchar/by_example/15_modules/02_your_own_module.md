<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A module of your own

A module is a `.bu` file that starts with `module <name>;`. A program beside
it imports it by that name, and uses every top-level name the module does not
mark private with a leading underscore.

## The module

Saved as `geometry.bu`:

```buchar
module geometry;

# Every top-level name is exported unless it starts with an underscore.
let golden_ratio: float = 1.618034;

def _square(x: float) -> float:
    return x * x;
::

def hypotenuse(a: float, b: float) -> float:
    return sqrt(_square(a) + _square(b));
::

# The diagonal of a golden rectangle whose long side is `width`.
def golden_diagonal(width: float) -> float:
    return hypotenuse(width, width / golden_ratio);
::
```

## The program

Saved as `main.bu`, in the same folder:

```buchar
# `geometry` is the file geometry.bu beside this program.
import geometry;

print(hypotenuse(3., 4.));
print(golden_ratio);
print(golden_diagonal(10.));
```

It prints:

```text
5
1.61803
11.7557
```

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

## See also

- [Importing modules](01_importing_modules.md) - modules of the standard
  library, and the alias `as`.
- [BUCHAR style contract](../../buchar_style_contract.md) - the naming rules,
  the leading underscore among them.
