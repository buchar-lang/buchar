<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/symbolic/03_legendre_recurrence.md","example":"examples/buchar/symbolic/03_legendre_recurrence"} -->
# Legendre polynomials from a replayed recurrence

Bonnet's recurrence is written once as a compile-time recipe and replayed four
times, producing the Legendre polynomials `P_2` to `P_5` as straight-line code.
The compiler then integrates all 36 of their pairwise products in exact rational
arithmetic and prints the result: an exactly diagonal matrix, which proves the
polynomials orthogonal.

## What it demonstrates

- `derive`, a named recipe replayed while compiling, and four binding sites over
  one recipe - each taking the recipe's own previous output as an operand.
- `@simplify` inside a recipe body.
- A listing of expressions, `{p0(x), ..., p5(x)}`, indexed by `@part`.
- A two-index `@table` of definite `@integrate`s, materialised into a run-time
  `matrix`.

## A `derive` is not a function

A `def` is compiled once and called. A `derive` is a template replayed at each
use, and every replay happens before the program exists. What reaches the
executable is four polynomials: no recursion at run time, no stack of previous
orders, no table to initialise. `P_5(x)` costs what evaluating a fifth-degree
polynomial costs.

A `derive` body admits `expr` bindings and nothing else - no `let`, no `var`, no
statement - because there is no run time in which such a thing could happen. Its
order `n` arrives as a compile-time number, so `(2n + 1)` and `(n + 1)` are
folded during the replay and never appear in the program.

## The recurrence and the checks

```text
(n + 1) P_n+1(x) = (2n + 1) x P_n(x) - n P_n-1(x),   P_0 = 1,  P_1 = x

P_n(1)  = 1
P_n(-1) = (-1)^n
integral from -1 to 1 of P_m P_n dx = 2 / (2n + 1) if m = n, 0 otherwise
```

Differentiating Rodrigues' formula would also give `P_5`. The recurrence is
three multiplications per order and numerically the right way, which is why
every implementation uses it; here it also shows a recipe consuming its own
output.

The orthogonality relation is checked twice: by the compiler, exactly, and by
composite Simpson at run time on the polynomials the recipe produced.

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

Against the textbook forms - `P_4 = (35x^4 - 30x^2 + 3)/8`, `P_5 = (63x^5 -
70x^3 + 15x)/8` - every coefficient agrees as an exact fraction: the replay
divides by `n + 1` in rational arithmetic, so 35/8 stays 35/8 until the program
rounds it to a double. All twelve coefficients happen to be exact doubles, which
is why the endpoint values hold to the last bit.

`@simplify` returned each polynomial in nested-multiplication form,
`(5 * x * x / 2 - 3 / 2) * x` rather than `5 * x^3 / 2 - 3 * x / 2`. That is
Horner's scheme, reached because it is both the shorter form and the one that
evaluates a polynomial most accurately. Nothing asked for it.

The Gram matrix is the strongest check and costs the program nothing: 36
antiderivatives evaluated at +1 and -1 in exact arithmetic, so the zeros are
zeros. Simpson's rule reaches the same matrix only to 7e-8, and its error grows
with the order. That is the quadrature, not the polynomials: Simpson's error
scales with the integrand's fourth derivative, and `P_5^2` has degree ten.

A formal-free `expr` holding a listing prints and indexes, but is refused as the
initialiser of a `matrix`; the same `@table` written in place is accepted, which
is why the program spells it out twice.

## Results

<!-- example-figure {"file":"results/main.polynomials.svg","caption":"P_0 to P_5 on -1 to 1: the two the recurrence was given in grey, the four it derived in colour."} -->

<!-- example-figure {"file":"results/main.quadrature.svg","caption":"Simpson's error in the integral of P_n^2 against the panel count on decade axes, falling at slope -4 until rounding stops it near 1e-15."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
