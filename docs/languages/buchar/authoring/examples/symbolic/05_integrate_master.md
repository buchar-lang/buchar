<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/symbolic/05_integrate.md","example":"examples/buchar/symbolic/05_integrate"} -->
# Integrals taken by the compiler and differentiated back

Four expressions are integrated in closed form while the program compiles. Each
antiderivative is then differentiated straight back, and the executable itself
compares the result with the integrand it came from. The check is the example:
nothing on this page is asserted by a comment that the program does not test.

## What it demonstrates

- `@integrate[x](...)`, indefinite, and `@integrate[x = a .. b](...)`, definite,
  including an iterated integral over a triangle.
- `@canonical` as an equivalence test.
- A self-checking program: the comparison is made at run time, on strings the
  compiler produced.
- `@table` over `@init`, which samples the antiderivatives while compiling so
  the program can hold them against a numerical integral.

## Why `@canonical` and not `@text`

Differentiating an antiderivative gives back the integrand, but not necessarily
spelled the same way. `@canonical` is the expanded normal form, so two
expressions are equal as functions exactly when their canonical texts match.
`@simplify` would not do: it returns the best-ranked of several spellings, and
two equal expressions can rank differently.

## What the integrator covers

Linearity, the power rule, `1/u`, and `exp`, `sin` and `cos` at a linear
argument, plus integration by parts for a polynomial times one of those. It is a
deliberately small and completely reliable set. Every answer is verified by
differentiation inside the compiler before it is returned, so `@integrate`
either gives a correct antiderivative or declines with an error naming what it
could not do. It never falls back to numerical quadrature and calls the result
an answer: `@integrate[x](sin(x)*cos(x))` declines even though the answer is
elementary.

No constant of integration appears: an antiderivative is returned as one
representative of its family. A definite integral's bounds must be compile-time
constants, which is why `pi/2` is written out as a literal.

## The numbers to check

```text
integral from 0 to 2 of (2x + 3) dx      = [3x + x^2]       = 10
integral from 0 to 1 of x exp(x) dx      = [exp(x)(x - 1)]  = 1
integral from 0 to pi/2 of sin(2x) dx    = [-cos(2x)/2]     = 1
integral from 0 to 1 of integral from 0 to x of (x + y) dy dx = 1/2
```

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

The second integral is the one worth reading twice. `x exp(x)` needs integration
by parts, and `exp(x) * x - exp(x)` is what parts gives. Differentiating it
produces `exp(x) + exp(x) * x - exp(x)`, and the two bare `exp(x)` terms cancel
only after expansion - exactly the cancellation `@canonical` performs and
`@text` alone would not.

All four definite values are exact to the last bit, each reached by evaluating a
closed form at two points rather than by summing anything. The trapezoidal rule,
given the same integrands at 201 points, shows what summing costs: an `h^2`
error of 1.8e-4, 2.8e-5 and 2.4e-5 at `x = 2`, and zero only for the line
`2x + 3`, which it integrates exactly. Compare
[Three quadrature rules](../math/02_quadrature_compare.md), which integrates
numerically and has to tabulate how wrong it is.

## Results

<!-- example-figure {"file":"results/main.antiderivatives.svg","caption":"Each antiderivative F(x) - F(0) on 0 to 2 as the compiler gave it, dashed, against the running trapezoidal integral of its integrand as markers."} -->

<!-- example-figure {"file":"results/main.error.svg","caption":"How far the trapezoid is from the compiler's answer along the way, on a decade axis: growing for the three curved integrands, at rounding level for the line."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
