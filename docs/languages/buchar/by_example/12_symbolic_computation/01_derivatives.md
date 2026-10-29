<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Derivatives while compiling

An `expr` is a formula the compiler keeps as a formula, and `@d`
differentiates it while the program compiles, so Newton's method gets its
derivative without a hand-written one.

## The program

```buchar
import io.text.format;

# An `expr` is a formula the compiler keeps symbolic.
expr f(x) = x^3. - 2. * x - 5.;

# @d differentiates it while the program compiles.
expr df(x) = @d[x](f);

# @text shows a formula as the compiler holds it.
print("f(x)  =", @text(f(x)));
print("f'(x) =", @text(df(x)));

# Newton's method: the executable evaluates both as ordinary arithmetic.
var x: float = 2.;
for step in range(1, 6):
    x = x - f(x) / df(x);
    print(step, fmt_fixed(x, 15));
::
```

It prints:

```text
f(x)  = x^3 - 2 * x - 5
f'(x) = 3 * x^2 - 2
1 2.100000000000000
2 2.094568121104185
3 2.094551481698199
4 2.094551481542327
5 2.094551481542327
```

## How it works

- `expr f(x) = x^3. - 2. * x - 5.;` declares a formula with one formal, `x`.
  Its formals carry no types.
- `@d[x](f)` is the derivative of `f` with respect to `x`. The square
  brackets name the variable and the parentheses the formula.
- `@text` turns a formula into its text, which is how the first two lines show
  `f` and its derivative exactly as the compiler holds them.
- Called with a `float`, as in `f(x) / df(x)`, an `expr` is evaluated like a
  function. The loop is ordinary run-time code; the derivative it calls was
  worked out before the program ran.
- Newton's method roughly doubles the correct digits at every step, until the
  last two lines agree to all fifteen printed places.

## Activity

Replace `f` with `cos(x) - x` and start from `x = 1.`. The second line of
output, `df` printed with `@text`, shows what `@d` makes of `cos`.

## See also

- [Integrals and roots while compiling](02_integrals_and_roots.md)
- [Recipes while compiling](03_derive_recipes.md) - a derivation written
  once with `derive` and replayed for each equation.
- [Symbolic workflows](../../user/symbolic_workflows.md)
- [Formatted output](../01_hello_world/02_formatted_output.md) - the
  `fmt_fixed` the loop prints with.
