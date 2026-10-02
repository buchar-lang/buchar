<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/math/02_quadrature_compare.md","example":"examples/buchar/math/02_quadrature_compare"} -->
# Three quadrature rules and the order each achieves

Three integration rules are applied to two smooth integrands, and the order of
convergence of each is measured from its errors rather than quoted. On one
integrand the measurement agrees with the textbook. On the other, two
fourth-order rules converge at sixth order, and the reason is a derivative that
happens to vanish.

## What it demonstrates

- An integrand passed as a `def(float) -> float` value, so one table compares
  rules rather than programs.
- A `void` reporting function reused across integrands.
- Vector literals as a table of constants: the five-point Gauss nodes and
  weights.
- An order of convergence measured from the errors, printed per refinement and
  drawn on log-log axes against slope guides.

## The integrals and the rules

```text
integral from 0 to 1 of 4 / (1 + x^2) dx = 4 arctan(1) = pi
integral from 0 to 1 of exp(x) dx        = e - 1
```

| Rule | Over n subintervals of width h = 1/n | Error |
| --- | --- | --- |
| trapezoid | a straight line across each subinterval | O(h^2) |
| Simpson | a parabola across each pair of subintervals | O(h^4) |
| Gauss-2 | two points per pair, placed where a straight-line fit's error cancels | O(h^4) |

Each row of the table doubles n and so halves h, and a rule of order p divides
its error by 2^p. The `p` column is that exponent measured:
`p = log2(error at n/2 / error at n)`.

The first integral is the pi of [Two ways to compute pi](../basic/03_machin_pi.md),
reached the other way. That program sums the arctangent series and needs two
million terms at x = 1; this one integrates the series' own derivative and is
finished in tens of points. A series converges at the rate its terms shrink, a
quadrature rule at the rate its error term does, and for a smooth integrand that
is far faster.

## The order is a floor, not a promise

Both fourth-order rules have an `h^4` error term proportional to
`f'''(1) - f'''(0)`. For `f = 4/(1+x^2)` that difference is exactly zero:

```text
f'''(x) = 96x/(1+x^2)^3 - 192x^3/(1+x^2)^4
f'''(0) = 0,   f'''(1) = 96/8 - 192/16 = 12 - 12 = 0
```

So the leading term is absent, and the `h^6` term leads. Nothing in the program
knows this; it falls out of the measurement, which is why `exp` is there too:
it has no such cancellation and reports the textbook orders.
[Generated quadrature formulas](../symbolic/08_quadrature_compare_symbolic.md)
has the compiler take that third derivative instead.

Both integrands are analytic on `[0, 1]`, so every rule converges at its full
order. None of these orders survives a kink in the integrand.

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

Read the `p` columns down. The trapezoid rule reads 2.00 on both integrands.
Simpson and Gauss-2 read 4.00 on `exp` - a factor of 16 per halving - and 6.00
on `4/(1+x^2)`, a factor of 64. The 7.3 in the first arctangent row is the terms
beyond `h^6` still competing at n = 8; one row later only `h^6` is left.

Read a row across and the comparison is between rules at equal cost. At n = 64
the trapezoid rule has spent 65 evaluations to reach 4e-5, Simpson 65 to reach
6e-13, and Gauss-2 64 to reach 4e-13. The last block compares at the other end
of the scale: a Gauss rule with m points integrates every polynomial of degree
2m - 1 exactly, and five placed points beat sixty-five equally spaced ones by
three orders of magnitude.

## Results

<!-- example-figure {"file":"results/main.arctan.svg","caption":"The error of each rule against the function evaluations it spent, 4/(1+x^2) on decade axes: Simpson and Gauss-2 run along the slope -6 guide until the rounding floor near 1e-15; the 5-point Gauss rule is the single point at five evaluations."} -->

<!-- example-figure {"file":"results/main.exp.svg","caption":"The same for exp(x): the fourth-order rules run along slope -4, the trapezoid along slope -2."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
