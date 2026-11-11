<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/13_linear_systems/04_solve_while_compiling.md"} -->
# A linear system solved while compiling

When the coefficients of a linear system are known while the program compiles,
`@solve` can solve it there. The program then holds the answer, or a formula
for it, and no solver runs.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_13_solve_while_compiling/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_13_solve_while_compiling/main.bu"} -->

## How it works

- The equations are the rows of the matrix on the
  [dense-solve page](01_dense_solve.md), written as equations. `@solve` takes
  them in any order and in any arrangement, with `==` or as an expression
  equal to zero.
- The unknowns in brackets are the order of the answer, so `x[0]` is `x0`.
  A listing of numbers initialises an `array[float, 3]` directly.
- `expr solution(c) = ...` leaves `c` as a symbol, and the answer is a
  formula in it. Calling `solution(c)` with a run-time value evaluates that
  formula as ordinary arithmetic.
- The system must have as many equations as unknowns, and be linear in them.
  A singular system, a nonlinear one, or one too large to solve as a formula
  is refused with an error while compiling. A system known only at run time
  belongs to the solvers on the other pages of this chapter.

## Activity

Solve `x + y + z = 9`, `x - y = 1` and `y - z = 1` with `@solve`. Work out the
answer by hand first.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_13_solve_while_compiling_activity/main.bu"} -->

## See also

- [A dense linear system](01_dense_solve.md) - the same system solved at run
  time.
- [Integrals and roots while compiling](../12_symbolic_computation/02_integrals_and_roots.md) -
  `@solve` on one equation.
- [Resistor networks solved by the compiler](../../examples/symbolic/09_resistor_networks.md) -
  a circuit of 26 unknowns, and a bridge solved with every resistance a
  symbol.
