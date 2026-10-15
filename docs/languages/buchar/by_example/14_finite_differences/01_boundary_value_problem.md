<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A boundary-value problem

The standard module `pde.fdm` solves a differential equation on an interval
by finite differences: you write the equation once as an `expr`, give every
grid point either that equation or a boundary condition, and take one step.

## The program

```buchar
import pde.fdm;
import math.sparse;
import io.text.format;

# u'' + 1 = 0 on [0, 1], with u(0) = 0 and u'(1) = 0.
# `uu`, `du` and `d2u` stand for u, u' and u''.
expr equation(uu, du, d2u) = d2u + 1.;
expr model(uu, du, d2u) = fdm_model(equation(uu, du, d2u));
print(@text(model(u, ux, uxx)));     # the residual and its three partials

def interior(uu: float, du: float, d2u: float) -> vector[float, 1]:
    var t: vector[float, 4] = model(uu, du, d2u);
    return t;
::

let n: int = 11;
let order: int = 2;
let grid: vector[float, 1] = fdm_grid(0., 1., n);
var u: vector[float, n];
var slope: vector[float, n];
var curvature: vector[float, n];
var table: matrix[float, n, 4];

# Each point gets one row: a boundary condition or the equation.
let ok: bool = fdm_derivatives(order, grid, u, ref slope, ref curvature);
for i in range(n):
    var t: vector[float, 4];
    if i == 0:
        t = fdm_dirichlet(u[i], 0.);
    else:
        if i == n - 1:
            t = fdm_neumann(slope[i], 0.);
        else:
            t = interior(u[i], slope[i], curvature[i]);
        ::
    ::
    table[i, 0] = t[0]; table[i, 1] = t[1];
    table[i, 2] = t[2]; table[i, 3] = t[3];
::

# The equation is linear, so one step reaches the solution.
let ctl: fdm_control = fdm_control(max_iterations=1, tolerance=1.e-12);
let report: fdm_report = fdm_step(order, grid, table, ref u, ctl);
print(report.status == ns_success);

for k in range(3):
    let i: int = k * (n - 1) // 2;
    let exact: float = grid[i] - 0.5 * grid[i] * grid[i];
    print(fmt_fixed(grid[i], 1), fmt_fixed(u[i], 6), fmt_fixed(exact, 6));
::
```

It prints:

```text
{uxx + 1, 0, 0, 1}
true
0.0 0.000000 0.000000
0.5 0.375000 0.375000
1.0 0.500000 0.500000
```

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

## See also

- [Newton's method for a nonlinear problem](02_newton.md)
- [Finite differences](../../reference/finite_differences.md) - the whole
  module, boundary conditions and limits included.
- [Derivatives while compiling](../12_symbolic_computation/01_derivatives.md)
