<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Newton's method for a nonlinear problem

A nonlinear equation takes the same rows as a linear one, rebuilt and stepped
in a loop: each `fdm_step` is one step of Newton's method, and
`fdm_step_converged` says when to stop.

## The program

```buchar
import pde.fdm;
import math.sparse;
import io.text.format;

# A nonlinear problem: u'' - u^2 + f(x) = 0, u(0) = u(1) = 0.
# f is chosen so that the exact solution is u = x - x^2.
expr exact(x) = x - x * x;
expr equation(uu, du, d2u, x) = d2u - uu * uu + 2. + exact(x) * exact(x);
expr model(uu, du, d2u, x) = fdm_model(equation(uu, du, d2u, x));
print(@text(model(u, ux, uxx, x)));

def interior(uu: float, du: float, d2u: float, x: float) -> vector[float, 1]:
    var t: vector[float, 4] = model(uu, du, d2u, x);
    return t;
::

let n: int = 11;
let order: int = 2;
let grid: vector[float, 1] = fdm_grid(0., 1., n);
var u: vector[float, n];
var slope: vector[float, n];
var curvature: vector[float, n];
var table: matrix[float, n, 4];
let ctl: fdm_control = fdm_control(max_iterations=1, min_step=1.e-9,
                                   tolerance=1.e-12, max_residual=1.e-10);

# Newton's method: rebuild the rows at the current u, then take one step.
for iteration in range(1, 21):
    let ok: bool = fdm_derivatives(order, grid, u, ref slope, ref curvature);
    for i in range(n):
        var t: vector[float, 4];
        if (i == 0) or (i == n - 1):
            t = fdm_dirichlet(u[i], 0.);
        else:
            t = interior(u[i], slope[i], curvature[i], grid[i]);
        ::
        table[i, 0] = t[0]; table[i, 1] = t[1];
        table[i, 2] = t[2]; table[i, 3] = t[3];
    ::
    let report: fdm_report = fdm_step(order, grid, table, ref u, ctl);
    print(iteration, fmt_sci(report.step_norm, 2),
          fmt_sci(report.residual_rms, 2));
    if fdm_step_converged(report, ctl):
        break;
    ::
::
print(fmt_fixed(u[5], 6), fmt_fixed(exact(grid[5]), 6));
```

It prints:

```text
{uxx - u * u + 2 + (x - x * x) * (x - x * x), -2 * u, 0, 1}
1 8.18e-01 1.84e+00
2 1.73e-02 3.97e-02
3 8.16e-06 1.91e-05
4 1.85e-12 4.36e-12
0.250000 0.250000
```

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

## See also

- [A boundary-value problem](01_boundary_value_problem.md)
- [Finite differences](../../reference/finite_differences.md) - the two
  convergence tests and every field of `fdm_control` and `fdm_report`.
- [Derivatives while compiling](../12_symbolic_computation/01_derivatives.md) -
  Newton's method on a single equation.
