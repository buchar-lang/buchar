<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Functions as values

A function is a value of a function type, so it can be passed to another
function or kept in a variable; here one integration routine works on any
function of a `float`.

## The program

```buchar
import io.text.format;

# A function type lists the parameter types and the result type.
type real_fn = def(float) -> float;

def square(x: float) -> float:
    return x * x;
::

def cube(x: float) -> float:
    return x * x * x;
::

# A function value is passed like any other argument.
def midpoint_sum(f: real_fn, a: float, b: float, n: int) -> float:
    let h: float = (b - a) / float(n);
    var total: float = 0.;
    for i in range(n):
        total += f(a + (float(i) + 0.5) * h);
    ::
    return total * h;
::

print("x^2 on [0, 1]:", fmt_fixed(midpoint_sum(square, 0., 1., 100), 6));
print("x^3 on [0, 1]:", fmt_fixed(midpoint_sum(cube, 0., 1., 100), 6));

# A variable of a function type can be pointed at another function.
var chosen: real_fn = square;
print(chosen(3.));
chosen = cube;
print(chosen(3.));
```

It prints:

```text
x^2 on [0, 1]: 0.333325
x^3 on [0, 1]: 0.249988
9
27
```

## How it works

- `type real_fn = def(float) -> float;` names the type of every function
  that takes one `float` and returns a `float`.
- `midpoint_sum(f: real_fn, ...)` takes such a function as a parameter and
  calls it as `f(...)`, like any function.
- `midpoint_sum(square, 0., 1., 100)` passes `square` by its name, without
  parentheses. The midpoint rule with 100 strips gives 0.333325 for the exact
  1/3, and 0.249988 for the exact 1/4.
- `var chosen: real_fn = square;` holds a function in a variable, and
  `chosen = cube;` points it at another one.

## Activity

Add `def reciprocal(x: float) -> float` returning `1. / x`, and print
`midpoint_sum(reciprocal, 1., 2., 100)`. Compare it with `ln(2.)`.

## See also

- [Defining functions](01_defining_functions.md)
- [Current limits](../../user/current_limits.md) - a function value does not
  cross a module boundary.
- [Formatted output](../01_hello_world/02_formatted_output.md) - the
  `fmt_fixed` the program prints with.
