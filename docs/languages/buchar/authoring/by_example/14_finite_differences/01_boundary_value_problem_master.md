<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/14_finite_differences/01_boundary_value_problem.md"} -->
# A boundary-value problem

The standard module `pde.fdm` solves a differential equation on an interval
by finite differences: you write the equation once as an `expr`, give every
grid point either that equation or a boundary condition, and take one step.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_14_boundary_value_problem/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_14_boundary_value_problem/main.bu"} -->

## How it works

- `import pde.fdm;` needs `import math.sparse;` beside it: the step's report
  carries a `numerical_status`.
- The equation `u'' + 1 = 0` is written as a residual that must vanish, in the
  three names the module recognises: `uu` for u, `du` for u' and `d2u` for
  u''. Those names are then taken for the rest of the file.
- `fdm_model` turns the residual into a list of four formulas: the residual
  and its derivatives with respect to u, u' and u''. `@text` prints them,
  and the compiler worked them out while compiling.
- `interior` evaluates the four formulas at one point into a
  `vector[float, 4]`, which is one row of `table`.
- `fdm_grid(0., 1., n)` is `n` equally spaced points with both ends included.
  `fdm_derivatives` computes u' and u'' at every point; `order` 2 uses
  three-point stencils.
- The loop asks each point which equation it carries.
  `fdm_dirichlet(u[i], 0.)` fixes the value at the left end,
  `fdm_neumann(slope[i], 0.)` fixes the slope at the right end, and every
  other point carries the equation.
- `fdm_step` solves for `u` from the table. The equation is linear, so one
  step reaches the solution, and it agrees with the exact `x - x^2/2` in every
  printed digit.

## Activity

Fix the value at the right end too, with `fdm_dirichlet(u[i], 0.)`. The exact
solution becomes `x (1 - x) / 2`: change `exact` to match and compare the
middle value.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_14_boundary_value_problem_activity/main.bu"} -->

## See also

- [Newton's method for a nonlinear problem](02_newton.md)
- [Finite differences](../../reference/finite_differences.md) - the whole
  module, boundary conditions and limits included.
- [Derivatives while compiling](../12_symbolic_computation/01_derivatives.md)
