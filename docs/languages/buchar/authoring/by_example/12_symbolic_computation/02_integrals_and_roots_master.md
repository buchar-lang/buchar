<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/12_symbolic_computation/02_integrals_and_roots.md"} -->
# Integrals and roots while compiling

`@integrate` and `@solve` work on formulas as `@d` does: an antiderivative, a
definite integral and the roots of an equation are found while the program
compiles, and a result that is a number can be used as one.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_12_integrals_and_roots/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_12_integrals_and_roots/main.bu"} -->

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

<!-- activity {"source":"tests/buchar/cases/compile/rbe_12_integrals_and_roots_activity/main.bu"} -->

## See also

- [Derivatives while compiling](01_derivatives.md)
- [Recipes while compiling](03_derive_recipes.md)
- [Symbolic workflows](../../user/symbolic_workflows.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - every `@` operator,
  and the formulas each one declines.
