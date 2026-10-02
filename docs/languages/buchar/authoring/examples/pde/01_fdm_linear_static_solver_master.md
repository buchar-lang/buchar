<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/pde/01_fdm_linear_static_solver.md","example":"examples/buchar/pde/01_fdm_linear_static_solver"} -->
# A linear boundary-value problem by finite differences

A linear second-order equation on the unit interval is solved by finite
differences, with the value fixed at one end and the slope at the other. The
compiler works out the discretisation - the matrix row from the equation, every
stencil weight from its window - and the program only does arithmetic. Neither
the program nor its model contains a number that came from a table.

## What it demonstrates

- `pde.fdm`, the finite-difference library, and a `derive` recipe replayed
  across a module boundary.
- A model written once, in the form a physicist would write it on paper, and
  differentiated by the compiler with `fdm_model`.
- Stencil weights derived rather than tabulated, including one-sided windows
  next to each boundary.
- A Dirichlet and a Neumann boundary condition built by the same mechanism as
  the equation: `fdm_dirichlet` and `fdm_neumann`, side by side.
- A two-file configuration: `config.bu`, read while compiling, and a settings
  file named on the command line, read when running.

## The problem

```text
a u'' + u - 1 + f(x) = 0   on 0 < x < 1
u(0)  = 0                  Dirichlet: the value is fixed
u'(1) = -1/2               Neumann: the slope is fixed
```

The source `f` is manufactured from the exact solution `u = x/2 - x^2/2`, so the
printed error is the discretisation error and nothing else. That solution is a
quadratic, and both schemes here are exact for quadratics, so the error is at
rounding level rather than merely small - a sharper check than a tolerance.

A Neumann condition is the one a finite-difference code most often gets wrong,
because it needs an accurate derivative at the boundary, where no centred window
fits. Here the one-sided window is derived like any other and the condition is
imposed to the scheme's full order.

## Two files, two times

Everything that shapes the discretisation lives in `config.bu` and must be known
before the program exists: the equation is differentiated and the stencils are
worked out while compiling. Change `scheme_order` from 4 to 2 and every weight
in the program changes, including the one-sided ones - and `main.bu` is not
touched.

<!-- example-source {"file":"config.bu"} -->

Numbers that only scale the arithmetic - the grid points and the parameter
`a` - come from a settings file at run time, so a directory of settings files is
a directory of computations from one build. Structural choices such as the
scheme order cannot be run-time data; numerical controls and coefficients can.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds the number of grid points and the parameter `a`. The
second argument names the solution table to write and the third the prefix the
figures are named from. With no arguments the program reads `fdm_run.txt` in the
working directory, and writes it with the defaults first if it is not there - so
starting a new case is running once and editing what the run leaves behind. The
baseline run prints:

<!-- example-console {"file":"results/config_001_baseline.console.txt"} -->

The "derived" block shows two of the weights the compiler computed: the centred
five-point window for `u''`, and the fully one-sided window for `u'` at the right
end that makes the Neumann condition possible at all.

The error at `x = 1` is not an exact zero, because nothing fixes the value
there: the right end carries a slope, so its value is computed like every
interior value. That is the difference between a Neumann and a Dirichlet end,
visible in the output.

## Results

<!-- example-figure {"file":"results/config_001_baseline.solution.svg","caption":"The computed solution against the exact one, u = x/2 - x^2/2, on 21 points."} -->

<!-- example-figure {"file":"results/config_001_baseline.error.svg","caption":"The pointwise error: rounding, about 1e-14, rather than approximation."} -->

## The other runs, and seeing the orders separate

Four times the grid does not lower the error - it drifts up, from 1.4e-14 to
1.7e-13 - and that is the right answer. There is no discretisation error left to
remove; what remains is the linear solve, and a bigger system accumulates a
little more of it. Ten times the diffusion leaves the exact solution unchanged,
because the source is manufactured from `a`, and changes only the conditioning
of the matrix. A tenth of the diffusion leaves a worse-conditioned matrix and an
error an order larger, still at the linear solve's level.

<!-- example-figure {"file":"results/config_002_refined.error.svg","caption":"The pointwise error on 81 points: still rounding, slightly larger than on 21."} -->

To see the orders actually separate, change `exact` in `config.bu` to something
a polynomial window cannot reproduce, such as `sin(3.*x)`, and refine the grid.
Measured that way, the second-order error falls by exactly four each time the
point count doubles - 7.8e-3, 1.9e-3, 4.8e-4, 1.2e-4 - and the fourth-order error
by sixteen or better: 1.9e-4, 6.4e-6, 2.0e-7, 1.4e-8. That the fourth-order rate
survives at all is the check worth understanding. A solver that got the
one-sided weights next to the boundaries wrong would still converge, just at
second order, and only a refinement study would show it.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
