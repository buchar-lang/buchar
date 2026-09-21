<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Symbolic workflows

BUCHAR symbolic work happens while the program is compiled. The executable
contains the resulting arithmetic, tables, or constants, not a symbolic
runtime. See the [language guide](../overview/language_ai_guide.md#symbolic-expressions)
for exact syntax.

## Differentiate a model

Start with [differentiate](../../../../examples/buchar/symbolic/01_differentiate/main.bu).
It declares an expression, takes derivatives with `@d`, simplifies them, and
prints their compile-time text beside numerical evaluations.

## Build a series

[Taylor series](../../../../examples/buchar/symbolic/02_taylor_series/main.bu)
uses `@series` to choose a finite order while compiling. Use this when the
order is structural and every execution evaluates the same polynomial.

## Define a recurrence

[Legendre recurrence](../../../../examples/buchar/symbolic/03_legendre_recurrence/main.bu)
uses a `derive` recipe to generate a family of expressions. A recipe is useful
when several programs should replay the same source transformation.

## Solve and substitute

[Solve and substitute](../../../../examples/buchar/symbolic/04_solve_and_substitute/main.bu)
solves a supported equation and substitutes the result into another
expression. Treat a decline as a compile-time refusal, not as an unchanged
operand.

## Integrate and tabulate

[Integrate](../../../../examples/buchar/symbolic/05_integrate/main.bu) shows the
supported antiderivative forms. [Compile-time table](../../../../examples/buchar/symbolic/06_compile_time_table/main.bu)
turns a bounded symbolic listing into ordinary runtime storage.

## Generate a numerical method

[Symbolic Newton-Raphson](../../../../examples/buchar/symbolic/07_newton_raphson_symbolic/main.bu)
derives the derivative used by a runtime iteration. [Symbolic quadrature](../../../../examples/buchar/symbolic/08_quadrature_compare_symbolic/main.bu)
generates and compares integration formulas.

## Check dimensions while compiling

Use `@dimcheck` in a symbolic recipe when the recipe's algebra has a required
dimension relation. The compiler checks the relation at each replay site,
before lowering the generated numerical expression.
