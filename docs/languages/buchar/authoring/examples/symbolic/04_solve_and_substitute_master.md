<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/symbolic/04_solve_and_substitute.md","example":"examples/buchar/symbolic/04_solve_and_substitute"} -->
# A quadratic solved by the compiler, then checked

The compiler solves `x^2 + b x + c = 0` once with `b` and `c` left free. The
program specialises that answer to two concrete equations, puts each root back
into its equation, and finds residuals of exactly zero. It then runs the same
general formula at run time on coefficients the compiler never saw, and shows
that an exact formula is not an exact computation.

## What it demonstrates

- `@solve[x]` over a free unknown, with the other symbols left symbolic.
- `@substitute`, which supplies coefficients while compiling, and `@simplify`,
  which folds what is left - so the roots of a specific equation reach the
  executable as constants.
- A symbolic listing materialised into a run-time `array[float, 2]`.
- The general solution compiled into ordinary arithmetic with a square root and
  evaluated at run time.
- `@solve[x, y]` over a linear system, which returns Cramer's rule.

`@solve` handles linear and quadratic forms. A cubic is refused with a
compile-time diagnostic rather than solved.

## The numbers to check

```text
x^2 + b x + c = 0   ->   x = (-b +- sqrt(b^2 - 4c)) / 2

x^2 - 3x + 2   roots 1 and 2, exactly
x^2 -  x - 1   roots (1 +- sqrt 5)/2: 1.618033988749895 and -0.6180339887498949
```

The golden ratio is the better check, because it is irrational: an exactly
representable answer would not distinguish a correct formula from a lucky one.

## Solving is not specialising

A quadratic with a negative discriminant has complex roots, and `@solve` finds
them when it sees the coefficients: `x^2 + 2x + 5` gives `-1 - 2i` and
`-1 + 2i`. Substituting `b = 2, c = 5` into the general formula instead leaves
the square root of -16 on the real branch the formula was derived on, and
`@simplify` reports it as undefined rather than silently moving to the complex
plane. Solving a specific equation and specialising a general solution are
different operations; only the first chooses its branch with the coefficients
in hand.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

All four residuals are exactly zero, and so is `phi^2 - phi - 1`. For the golden
ratio that is stronger than it looks: the stored value is wrong by about 1e-16,
but the same rounded `phi` appears on both sides of the identity, so the error
cancels.

The general solution prints as `(-sqrt(-4 * c + b^2) - b) / 2`, the textbook
form with its terms in canonical order. The negative branch comes first, which
is why the first element of the array is 1 and not 2. The linear system's answer
carries the determinant `a d - b c` in both denominators: Cramer's rule, derived
from the two equations rather than recognised as a special case.

The last table is about floating point, not algebra. At `c = 1e-14` the formula
gives the small root with three correct digits, and its residual says so without
being told the answer. `sqrt(1 - 4c)` is a double near 1, good to about 1e-16
absolute, and subtracting it from 1 leaves `2c` carrying that same absolute
error. Vieta's `c / x_large` divides instead of subtracting and is correct to
the last bit all the way down. The symbolic answer is right; which of its
algebraically equal forms to evaluate is a numerical decision it does not make
for you.

## Results

<!-- example-figure {"file":"results/main.roots.svg","caption":"Three quadratics with the real roots the compiler found marked where they cross zero, and x^2 + 2x + 5 floating clear of the axis with its complex roots -1 +- 2i."} -->

<!-- example-figure {"file":"results/main.residual.svg","caption":"The relative residual of the small root of x^2 - x + c against c on decade axes: the formula climbs along the slope -1 line eps / c, Vieta's form stays at rounding."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
