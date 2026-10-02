<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/symbolic/02_taylor_series.md","example":"examples/buchar/symbolic/02_taylor_series"} -->
# Taylor polynomials written by the compiler

The compiler writes out the Taylor polynomials of `exp(x)` of orders 2, 4, 6 and
8 while it compiles the program. The program then runs them against the
library's `exp` across `[-1, 1]`, and the largest gap it measures is the sum of
the terms each polynomial left out - mostly the first of them.

## What it demonstrates

- `@series[x = 0., order = n](exp(x))`, which takes the limit that defines each
  coefficient while compiling and writes out the polynomial, keeping `k!` as an
  explicit divisor so the result reads as a Taylor series.
- `@text`, which renders the derived polynomial as a string.
- A symbolic expression called at run time. A truncated series is a polynomial,
  and a polynomial applies no function to its formal, so `taylor8(t)` is an
  ordinary run-time call: the polynomial expanded at the call site.

The executable contains the polynomials and nothing else: no factorials computed
at run time, no loop accumulating terms, no series object. The order has to be
known while compiling - a run-time variable cannot decide how many terms are
written out - which is why the four orders are four declarations.

## The number to check

```text
exp(x) = 1 + x + x^2/2! + x^3/3! + ... + x^n/n! + remainder
```

The error of a truncated series is the sum of the terms left out. Past `x^8`, at
`x = 1`, that is

```text
1/9! + 1/10! + 1/11! + ... = 2.75573e-6 + 2.75573e-7 + 2.50521e-8 + ...
                           = 3.05862e-6
```

and 3.05862e-6 is the largest deviation the sweep reports. The first omitted
term alone accounts for 90% of it.

At `x = -1` the omitted terms alternate in sign and partly cancel, so the gap
there is 2.50e-6 rather than 3.06e-6. An alternating tail is bounded by its
first term; a positive one is not.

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

Each two orders buy one and a half to two more digits: 0.218, 0.00995, 2.26e-4,
3.06e-6. That is what a factorial denominator does.

The ratio column is the check worth keeping. The measured error at `x = 1`
divided by the first omitted term is the whole tail over its first term,
`1 + 1/10 + 1/110 + ... = 1.10991` for order 8. At order 2 the first omitted
term carries only 76% of the error, which is the 1.3097. A reader who wants a
different accuracy can read the order off that relation rather than guess.

## Results

<!-- example-figure {"file":"results/main.polynomials.svg","caption":"The four Taylor polynomials against exp on -3.5 to 2.5, peeling away from it once |x| passes 2; the interval the sweep measures is marked."} -->

<!-- example-figure {"file":"results/main.error.svg","caption":"The error of each polynomial across -1 to 1 on a decade axis: every curve climbs away from x = 0 and ends higher on the right, where the omitted terms add rather than alternate."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
