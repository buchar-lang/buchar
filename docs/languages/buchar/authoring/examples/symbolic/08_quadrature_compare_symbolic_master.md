<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/symbolic/08_quadrature_compare_symbolic.md","example":"examples/buchar/symbolic/08_quadrature_compare_symbolic"} -->
# Quadrature errors predicted by derivatives

The error a quadrature rule will make can be predicted before it runs, from
derivatives of the integrand at the ends of the interval.
[Three quadrature rules](../math/02_quadrature_compare.md) measures two
convergence rates and explains one of them only with calculus worked out by hand
in a comment. This program has the compiler take the derivatives instead, before
any quadrature runs, and uses them as a quantitative prediction: the error each
rule will make, sign included, to four significant figures or better.

## What it demonstrates

- `@d[x:n]`, a repeated derivative.
- `@init`, folding a derivative to a constant at compile time.
- A symbolic result used as a number to test against, rather than as a printed
  expression.

## Where the prediction comes from

```text
integral from 0 to 1 of 4/(1 + x^2) dx = pi
integral from 0 to 1 of exp(x) dx      = e - 1
```

The Euler-Maclaurin formula gives each composite rule's error as a series in
`h`, the width of one interval, whose leading coefficient is a boundary
difference of a derivative:

```text
trapezoid:  T(h) - I  =  (h^2/12)  [f'(1)   - f'(0)]   + O(h^4)
Simpson:    S(h) - I  =  (h^4/180) [f'''(1) - f'''(0)] + O(h^6)
```

So the order a rule achieves is decided by whether that bracket is zero, and the
bracket is a question about the integrand that `@d` answers exactly. The program
compares signed errors, computed minus exact, so a prediction with the wrong
sign would fail in plain view.

At n = 64 the predictions are:

| Rule | Prediction |
| --- | --- |
| trapezoid, `4/(1+x^2)` | `(h^2/12)(-2)` = -4.06901e-5 |
| Simpson, `4/(1+x^2)` | the bracket is 0: no `h^4` term |
| trapezoid, `exp` | `(h^2/12)(e - 1)` = 3.49585e-5 |
| Simpson, `exp` | `(h^4/180)(e - 1)` = 5.68987e-10 |

`exp_integrand` restates `exp(x)` as an ordinary function, because a symbolic
formal cannot be passed to `exp` at run time; the `expr` serves only the
derivatives. `arctan_integrand` can call its `expr` directly, because the body
is arithmetic.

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

The ratios confirm the orders - 4, 64, 4, 16 - but a ratio only gives a slope.
The last block compares the leading term, computed from a symbolic derivative,
with the error the quadrature actually made: they agree to 7e-10, 4e-6 and
3e-5 relative. The gap is the next term of the series, smaller by `h^2`, so the
agreement improves as n grows.

The fourth row is the one the measuring program could not explain. Its bracket
is exactly zero: `f'''` has a leading factor of `x`, and at `x = 1` its two terms
are 96/8 and 192/16, both 12. So Simpson's `h^4` term is absent for this
integrand and the `h^6` term leads - the 64 in the ratio row. The same zero
reaches the trapezoid's second term, which is `(h^4/720)` times the same bracket,
so the trapezoid on `4/(1+x^2)` matches its prediction to `h^4` rather than
`h^2`.

Change `g_arctan` to any other smooth expression and the boundary differences,
the predicted orders and the predicted errors all follow it without another line
being edited. The derivatives cost the executable nothing: `@init` folded each
to a constant, so the program holds -2, 0, 1.71828... and 1.71828... and never
differentiates anything.

## Results

<!-- example-figure {"file":"results/main.error.svg","caption":"The four signed errors against n on decade axes, each measurement a marker and each predicted leading term a dashed line in the same colour, with a slope -6 guide for the rate no leading term predicts."} -->

<!-- example-figure {"file":"results/main.prediction.svg","caption":"How far each measurement is from its prediction, relative: falling as h^2 because the gap is the next term of the series, and as h^4 for the trapezoid on 4/(1+x^2)."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
