<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/symbolic/01_differentiate.md","example":"examples/buchar/symbolic/01_differentiate"} -->
# A derivative taken by the compiler

The function `f(x) = x^2 sin(x)` is differentiated while the program is being
compiled. The derivative is then read three ways - as text, as LaTeX, and as
numbers the finished program already knows - and checked twice at run time:
against the formula written by hand, and against a finite difference whose error
the compiler's own third derivative predicts.

Every `@` operator in this program runs while the compiler is running. The
executable carries numbers only: no expression tree, no interpreter, and no
symbolic library. `f'(0.5)` costs the finished program exactly what the literal
0.6988211790767962 costs it.

## What it demonstrates

- `expr`, a symbolic expression of a formal variable.
- `@d` and `@d[x:n]`, the first and the n-th derivative.
- `@simplify`, `@text` and `@latex`, which turn the result into a simpler
  expression, a string and LaTeX.
- `@init`, which folds a symbolic expression to a constant at compile time, and
  `@table` over `@init`, which samples an expression at many points while
  compiling and hands the program an array of the values.

## Two checks

The first is the formula written out by hand as ordinary run-time code,
`2x sin(x) + x^2 cos(x)`, compared with the values `@init` folded. They agree in
every bit.

The second needs no hand-written formula at all. The central difference
`(f(x+h) - f(x-h)) / 2h` approaches `f'(x)` with an error whose leading term is
`h^2 f'''(x) / 6`. So `error / h^2` should settle on one number as `h` shrinks,
and `@d[x:3]` says in advance which: `f'''(0.5) / 6 = 0.601304`. Once `h` is so
small that rounding in `f(x+h) - f(x-h)` outweighs the truncation, the error
grows again.

A symbolic expression that applies a function such as `sin` to its formal is not
called at run time: at that point the formal is still a symbol. This program
evaluates every such expression through `@init`, the figures' samples included.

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

## Results

<!-- example-figure {"file":"results/main.derivatives.svg","caption":"f, f' and f'' on the interval from 0 to 6, with the four values of f' folded by @init marked."} -->

<!-- example-figure {"file":"results/main.finite_difference.svg","caption":"The error of the central difference at x = 0.5 against h on decade axes, beside the h^2 line the compiled third derivative predicts; below about h = 2^-17 rounding takes over."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
