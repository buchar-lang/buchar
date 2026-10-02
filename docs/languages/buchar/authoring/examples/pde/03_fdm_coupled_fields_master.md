<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/pde/03_fdm_coupled_fields.md","example":"examples/buchar/pde/03_fdm_coupled_fields"} -->
# Two coupled fields by Newton's method

Two nonlinear equations, each pulling on the other's unknown, are solved
together by Newton iteration. The compiler supplies the whole Jacobian,
including the blocks that couple one field to the other, and quadratic
convergence in the printed table is the only observable proof that those
coupling blocks are exact.

## What it demonstrates

- `pde.fdm` on a system of fields, with `fdm_model_system` producing the
  residual and three blocks of partial derivatives nobody wrote.
- Several fields named by the caller: listings of the values, the first and the
  second derivatives take the place of the one-field placeholders.
- A Newton loop on the system, with every iterate of both fields drawn as
  figures and a film.
- A refinement study over three settings files.

## The problem

```text
u'' + a u v - 1 + fu(x) = 0              u(0) = u(1) = 0
v'' + b (u^2 + v^2) - 1 + fv(x) = 0      v(0) = v(1) = 0

exact u(x) = sin(pi x),   exact v(x) = x (1 - x)
```

The only difference from [the one-field Newton example](02_fdm_nonlinear_static_solver.md)
is the shape of the unknown: two values per grid point, two residuals, and
2 by 2 blocks of partial derivatives. The window, the stencil weights, the chain
rule and the sparse assembly are the same code; the one-field step is the system
step with one field.

## Where the coupling lives

The row for equation `a` at point `i` gains a column for every field `b` at every
node its window reaches:

```text
dR_a/du_b(j) = dR_a/du_b   (j the point itself)
             + dR_a/du'_b  w1_j / h
             + dR_a/du''_b w2_j / h^2
```

The off-diagonal entries of the first block are the coupling. Drop them and the
program still finds the same answer to the same accuracy - in fifteen iterations
instead of five, falling by a roughly constant factor each time instead of
squaring. That difference is the only thing in the output that separates an
exact Jacobian from a plausible one, which is why it is printed.

## The model and the program

<!-- example-source {"file":"config.bu"} -->

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds, one per row: the grid points, the coupling parameters
`a` and `b`, the damping, the iteration cap, the threshold on the mean relative
step, and the residual tolerance. The second argument names the solution table,
the third the prefix the figures and the film are named from. With no arguments
the program reads `fdm_run.txt`, writing it with the defaults first if it is not
there. The baseline run prints:

<!-- example-console {"file":"results/config_001_baseline.console.txt"} -->

Read the step and order columns: 0.98, 1.4e-1, 9.4e-4, 5.5e-8, 7.7e-17. Each
step norm is roughly the square of the one before, so `p` sits near 2. With a
coupled system that says something the one-field examples cannot: the
off-diagonal blocks in `dR/dU` are right.

The errors are the discretisation error of the three-point scheme. With
`h = 1/80`, `h^2` is 1.6e-4 and the error in `u` is 1.4e-4. `v` is a quadratic,
which the three-point second difference reproduces exactly, so its error is an
order smaller and comes from its coupling to `u` rather than from its own
stencil.

## Results

<!-- example-figure {"file":"results/config_001_baseline.iterations_u.svg","caption":"The iterates of u against sin(pi x), baseline run."} -->

<!-- example-figure {"file":"results/config_001_baseline.iterations_v.svg","caption":"The iterates of v against x (1 - x)."} -->

<!-- example-figure {"file":"results/config_001_baseline.rate.svg","caption":"Each distance to the converged answer against the one before on decade axes: quadratic convergence on a coupled system."} -->

<!-- example-figure {"file":"results/config_001_baseline.film.html","caption":"Both fields as a film, one frame per iterate."} -->

## Refinement and strong coupling

Three runs on 41, 81 and 161 points are a refinement study:

| Grid points | Largest error in u | Largest error in v |
| --- | --- | --- |
| 41 | 5.42e-4 | 7.39e-5 |
| 81 | 1.36e-4 | 1.85e-5 |
| 161 | 3.39e-5 | 4.61e-6 |

Both errors fall by four each time the spacing halves, the second order the
scheme promises.

With `a = 20` the `u` equation is pulled thirteen times harder by `v`. Newton
still converges, in seven steps, and the last three norms still fall by roughly
their own square. An approximate coupling term would degrade here first, and
nothing else in the output would say so.

<!-- example-figure {"file":"results/config_004_strong_coupling.convergence.svg","caption":"The error decrease with a = 20: seven steps, quadratic at the end."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
