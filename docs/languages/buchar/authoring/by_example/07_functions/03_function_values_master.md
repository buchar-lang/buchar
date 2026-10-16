<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/07_functions/03_function_values.md"} -->
# Functions as values

A function is a value of a function type, so it can be passed to another
function or kept in a variable; here one integration routine works on any
function of a `float`.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_07_function_values/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_07_function_values/main.bu"} -->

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

<!-- activity {"source":"tests/buchar/cases/compile/rbe_07_function_values_activity/main.bu"} -->

## See also

- [Defining functions](01_defining_functions.md)
- [Current limits](../../user/current_limits.md) - a function value does not
  cross a module boundary.
- [Formatted output](../01_hello_world/02_formatted_output.md) - the
  `fmt_fixed` the program prints with.
