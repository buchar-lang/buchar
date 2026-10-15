<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Importing modules

`import` brings a module's exported names into a program, either directly or
behind an alias written with `as`; a name that starts with an underscore
stays private to its module.

## The program

```buchar
# A plain import makes the module's exported names usable directly.
import io.text.format;

# An import with `as` keeps them behind the alias.
import math.linalg as la;

let grid: vector[float, 1] = la.linspace(0., 1., 5);
let identity: matrix[float, 1, 1] = la.eye(3);

print(fmt_left("x", 6) + fmt_right("x^2", 8));
for x in grid:
    print(fmt_left(fmt_fixed(x, 2), 6) + fmt_right(fmt_fixed(x * x, 4), 8));
::
print(identity.dimensions(0), identity[1, 1], identity[1, 2]);
```

It prints:

```text
x          x^2
0.00    0.0000
0.25    0.0625
0.50    0.2500
0.75    0.5625
1.00    1.0000
3 1 0
```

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

```buchar
import io.text.format as f;

print(f.fmt_fixed(1., 3));
print(f._fmt_pow10(3));   # error: module 'io.text.format' has no exported name '_fmt_pow10'
```

## Activity

Add `import math.linalg;` beside the aliased import, and create a second
identity matrix with a plain `eye(2)`. Print the number of rows of both.

## See also

- [Formatted output](../01_hello_world/02_formatted_output.md) - the
  `io.text.format` functions.
- [BUCHAR style contract](../../buchar_style_contract.md) - the naming rules,
  the leading underscore among them.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - imports and modules in
  full.
