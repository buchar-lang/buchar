<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/symbolic/07_newton_raphson_symbolic.md","example":"examples/buchar/symbolic/07_newton_raphson_symbolic"} -->
# Newton's method with the derivative taken by the compiler

Newton's method needs a function and its derivative, and when the caller writes
both, nothing checks that the second is the derivative of the first -
[Newton's method, one solver for two equations](../math/01_newton_raphson.md)
is such a program. Here the caller writes only the function, and `@d` writes the
derivative. The solver is unchanged. A derivative computed
from the function immediately above it cannot disagree with it - and the program
measures what a hand-typed derivative with one wrong digit would have cost.

## What it demonstrates

- `@d[x](f)` replacing a hand-written derivative, and `@d[x:2]` predicting the
  rate of convergence before the iteration runs.
- An `expr` wrapped in a one-line `def`, so it can be passed as a
  `def(float) -> float` value. `expr` is not a type and a symbolic name cannot be
  passed as a value; the wrapper can. It costs nothing at run time, because an
  `expr` is expanded at its call site.
- A derivative of a factored form, `(x^2 + 1)(x - 3)(x + 2)`, that nobody
  expanded by hand, and `@expand` to check it.
- What a wrong derivative costs, measured.

## Not only polynomials

The fourth equation is `cos(x) = x`, which
[Newton's method, one solver for two equations](../math/01_newton_raphson.md)
solves with a derivative written by hand. Here `@d` writes `-sin(x) - 1`, and
the solver calls both exactly as it calls the polynomials: an `expr` body may
apply `cos`, `sin`, `exp`, `sqrt` and the other math functions to its formal.
[A derivative taken by the compiler](01_differentiate.md) takes the other route,
folding its derivatives to constants at compile time with `@init`.

## The numbers to check

```text
x^3 - 2x - 5              2.0945514815423265, Newton's own example
x^2 - x - 1               1.618033988749895, the golden ratio
(x^2 + 1)(x - 3)(x + 2)   3 exactly
cos(x) - x                0.7390851332151607, the Dottie number
```

With the exact derivative the error is squared each step, `e_k+1 ~ C e_k^2`
with `C = f''(r) / 2 f'(r)` = 0.5630 for the cubic, `f''` being `@d[x:2]` of the
same `expr`. With the derivative mistyped as `g'(x) = 3x^2 - 3` - one digit
changed - the error shrinks by a constant factor `|1 - f'(r)/g'(r)|` = 0.0984 per
step.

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

The factored equation's derivative came out in product-rule form, exactly what
the chain of rules produces and exactly what nobody wants to write; `@expand`
flattens it to `4x^3 - 3x^2 - 10x - 1`. All four errors are 0 against sixteen-
digit references: the derived derivatives land the iteration on the double
nearest each root, the cosine's in the same five steps the hand-written
derivative takes.

The step table is the argument for deriving `f'`. Both runs solve the same cubic
from the same start; only the derivative differs, by one digit. The left column
squares its error every step and `e_k / e_k-1^2` settles on 0.5630, the
constant `@d[x:2]` predicted: quadratic convergence. The right column divides its
error by about 10.2 every step, and `e_k / e_k-1` settles on 0.0984: linear
convergence. A wrong derivative does not make Newton's method fail. It quietly
demotes it to first order, the answer is still right, and 5 steps against 15 is a
cost rather than an error - which is what makes the mistake expensive to find by
reading output.

## Results

<!-- example-figure {"file":"results/main.convergence.svg","caption":"The error of each iterate against the step on a decade axis, with the derived derivative and with the one-digit typo."} -->

<!-- example-figure {"file":"results/main.rate.svg","caption":"The error after a step against the error before it on decade axes: the derived steps climb the slope-2 line, the mistyped ones lie on the slope-1 line, both lines drawn from the predicted constants."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
