<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/14_finite_differences/02_newton.md"} -->
# Newton's method for a nonlinear problem

A nonlinear equation takes the same rows as a linear one, rebuilt and stepped
in a loop: each `fdm_step` is one step of Newton's method, and
`fdm_step_converged` says when to stop.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_14_newton/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_14_newton/main.bu"} -->

## How it works

- The source term is built from `exact(x)`, so the equation's solution is
  known and the last line can compare against it.
- The first line is what `fdm_model` derived. The second formula, the
  derivative of the residual with respect to u, is `-2 * u`: it depends on u,
  which is what makes the problem nonlinear. Nobody wrote it by hand.
- Every pass of the loop rebuilds the derivatives and the rows at the current
  `u`, then `fdm_step` takes one Newton step, because
  `fdm_control(max_iterations=1, ...)` allows it one.
- `report.step_norm` measures how far that step moved `u`, relative to `u`.
  `report.residual_rms` is the root-mean-square residual of the rows the step
  was built from.
- `fdm_step_converged(report, ctl)` checks the step against `min_step` and,
  because `max_residual` is set, the residual against `max_residual` as well.
  Both pass at the fourth iteration.
- From the second line to the fourth, the exponent of each number roughly
  doubles: that is how Newton's method converges when its derivative is
  exact.
- `(i == 0) or (i == n - 1)` gives both ends the same condition, `u = 0`.

## Activity

Make the equation cubic: replace `uu * uu` with `uu * uu * uu`, and
`exact(x) * exact(x)` with its cube. Read in the first line of output what
`fdm_model` derives now, and count the iterations.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_14_newton_activity/main.bu"} -->

## See also

- [A boundary-value problem](01_boundary_value_problem.md)
- [Finite differences](../../reference/finite_differences.md) - the two
  convergence tests and every field of `fdm_control` and `fdm_report`.
- [Derivatives while compiling](../12_symbolic_computation/01_derivatives.md) -
  Newton's method on a single equation.
