<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Integrals and roots while compiling

`@integrate` and `@solve` work on formulas as `@d` does: an antiderivative, a
definite integral and the roots of an equation are found while the program
compiles, and a result that is a number can be used as one.

## The program

```buchar
expr g(x) = 2. * x + 3.;

# An antiderivative, a definite integral, and the roots of an equation,
# each found while compiling.
print("integral of g    :", @text(@integrate[x](g(x))));
print("over [0, 2]      :", @text(@integrate[x = 0. .. 2.](g(x))));
print("roots of x^2 - 4 :", @text(@solve[x](x^2. - 4.)));

# A definite integral is a number, so it can initialise a float.
expr area = @integrate[x = 0. .. 2.](g(x));
let value: float = area;
print(value * 10.);
```

It prints:

```text
integral of g    : 3 * x + x^2
over [0, 2]      : 10
roots of x^2 - 4 : {-2, 2}
100
```

## How it works

- `@integrate[x](g(x))` is an antiderivative of `g`, `3 * x + x^2`. It carries
  no constant of integration.
- `@integrate[x = 0. .. 2.](g(x))` integrates over a range, and its result is
  the number `10`.
- `@solve[x](x^2. - 4.)` reads a bare formula as an equation equal to zero,
  and gives every root, `{-2, 2}`.
- `expr area = ...` names a formula with no formals. This one is closed - it
  is a number - so it initialises a `float` directly, and run-time arithmetic
  takes it from there.

## Activity

Solve `x^2. - 5.*x + 6.` with `@solve`, then integrate the same formula from
the smaller root to the larger one and print both with `@text`.

## See also

- [Derivatives while compiling](01_derivatives.md)
- [Recipes while compiling](03_derive_recipes.md)
- [Symbolic workflows](../../user/symbolic_workflows.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - every `@` operator,
  and the formulas each one declines.
