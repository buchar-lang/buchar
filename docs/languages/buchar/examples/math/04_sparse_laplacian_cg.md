<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Sparse assembly and conjugate gradients

The Poisson equation on the unit square is discretised by the five-point
stencil, assembled as a sparse matrix, and solved by conjugate gradients. The
number the example is about is the iteration count: how it grows with the grid,
and why a preconditioner that does nothing on one operator cuts the count
sevenfold on another.

## What it demonstrates

- `sparsearray` assembly, converted to a `sparsematrix` and never made dense:
  at n = 32 a dense copy would be a million entries of which 5000 are non-zero.
- The allocation-free kernels `spmv_into`, `axpy`, `axpby_into` and
  `hadamard_into`.
- `jacobi_precondition` from `math.sparse`, and `relresidual` from
  `math.linalg` as the measurement no solver's own estimate can replace.
- A residual history recorded into a `ref` list.
- The library's `linsolve_pcg` run on the same system, agreeing with the loop
  written out by hand.

## The problem

```text
-(u_xx + u_yy) = f   on an n by n interior grid,  u = 0 on the boundary
```

The five-point stencil puts 4 on the diagonal and -1 for each neighbour inside
the grid, so the matrix has n^2 rows and under 5 n^2 entries however large n is.
With `b` a vector of ones, `h^2 x` approximates the solution of
`-(u_xx + u_yy) = 1`, `h = 1/(n + 1)`, which has a series solution to check
against.

The conjugate-gradient loop is written out rather than calling the library
solver, because the iteration count is what the example is about and a solver
that returns a status has nowhere to report it.

## Why the count grows like n

Conjugate gradients converges in a number of steps governed by
`sqrt(cond(A))`, and for this operator `cond(A) = cot^2(pi / (2 (n + 1)))`
exactly, which grows like n^2. So doubling the grid should roughly double the
count, while the work per step grows fourfold with the unknowns. The classical
bound,

```text
k = sqrt(cond(A)) / 2 * ln(2 / tol)
```

grows at the same rate and is pessimistic by a factor of about four here.

## A preconditioner is chosen for an operator

Jacobi preconditioning replaces `A` by `M^-1 A` with `M` the diagonal of `A`.
Every row of the uniform operator has diagonal 4, so `M` is `4I`, `M^-1 A` is
`A/4`, and conjugate gradients is invariant under that scaling: the
preconditioner costs one multiply per element and buys nothing.

The second operator is the same problem with a coefficient that jumps by a
factor read from the settings file - a thousand by default - across the middle
of the grid: a layered material, the ordinary case in practice. Now the
diagonal varies by that factor, and the same preconditioner is worth having.

## The program

```buchar
# The 5-point Laplacian on a square grid, solved by conjugate gradients, and
# what the iteration count depends on.
#
# Demonstrates: `sparsearray` assembly and conversion to `sparsematrix`, the
# allocation-free kernels (`spmv_into`, `axpy`, `axpby_into`, `hadamard_into`),
# `jacobi_precondition` from `math.sparse`, `relresidual` from `math.linalg`
# as the measurement no solver's own estimate can replace, a residual history
# recorded into a `ref` list, and run-time settings read from a config.
#
#     -(u_xx + u_yy) = f  on an n by n interior grid, u = 0 on the boundary
#
# discretised by the standard five-point stencil, which gives 4 on the diagonal
# and -1 for each of the up-to-four neighbours inside the grid. The matrix has
# n^2 rows and under 5 n^2 entries however large n is, so it is assembled
# sparse and never densified: at n = 32 the dense copy would be a million
# entries of which 5000 are non-zero.
#
# WHY THE ITERATION COUNT IS THE INTERESTING NUMBER. Conjugate gradients
# converges in a number of steps governed by sqrt(cond(A)), and for this
# operator cond(A) grows like n^2, being the ratio of the largest to the
# smallest eigenvalue of a second difference. So the count should grow roughly
# like n: doubling the grid roughly doubles the iterations, while the work per
# iteration goes up fourfold with the number of unknowns. The table below
# measures that rather than assuming it, and the doubling is clean from side 16
# onwards. The side-8 row is off the trend because 64 unknowns is small enough
# for CG's other property to take over: in exact arithmetic it terminates in at
# most n steps, and its residual falls off a cliff near the end rather than
# gliding to the tolerance asked for.
#
# The classical bound says the same with a constant: CG reduces the error by
# the tolerance tol in at most
#
#     k = sqrt(cond(A)) / 2 * ln(2 / tol)
#
# steps, and for this A, cond(A) = cot^2(pi / (2 (n + 1))) exactly. The bound
# is pessimistic by a factor of about four here, and grows at the same rate.
#
# WHY A JACOBI PRECONDITIONER DOES NOTHING HERE, AND WHERE IT DOES SOMETHING.
# Preconditioned CG replaces A by M^-1 A; the Jacobi choice takes M to be the
# diagonal of A. Every row of this matrix has the same diagonal, 4, so M is 4I
# and M^-1 A is A/4, the same matrix scaled. CG is invariant under that
# scaling, so the preconditioner costs one multiply per element and buys
# nothing, which the first pair of runs shows by reaching identical counts.
#
# The second operator is the same problem with a coefficient that jumps by a
# factor of a thousand across the middle of the grid, which is a layered
# material and the ordinary case in practice. Now the diagonal varies by that
# factor, M is not a multiple of the identity, and the same Jacobi
# preconditioner is worth having. That contrast is why a preconditioner is
# chosen for an operator rather than for a method.
#
# WHAT THE ANSWER IS. With b a vector of ones, A x = b is h^2 (-Laplacian) u = 1
# on a grid of spacing h = 1 / (n + 1), so h^2 x is the discrete solution of
# -(u_xx + u_yy) = 1 on the unit square. Its continuous counterpart has a
# series that converges fast away from the top and bottom edges,
#
#     u(x, y) = x (1 - x) / 2
#             - sum over odd m of 4 / (pi^3 m^3) sin(m pi x)
#                                 cosh(m pi (y - 1/2)) / cosh(m pi / 2),
#
# and the difference between the two along the middle column of the grid is
# the discretisation error, O(h^2) - a check on the whole chain, stencil to
# solver. The problem with the jump has no such series; beside it, the same
# column shows what the jump does to the answer: the stiff upper half is
# held almost flat, and the lower half bends as if the jump were a wall.
#
# `math.sparse` ships `linsolve_pcg`, which is this recurrence with the counter
# removed; a later block runs it on the same system to show the two agree. The
# loop is written out here because the iteration count is what the example is
# about, and a solver that returns a status has nowhere to report it.
#
# THE CONFIGS AND THE FIGURES. The doubling table is the fixed study of how
# the counts scale with n; the run-time settings choose the size of the
# coefficient jump it and everything after it use, and the grid of the
# preconditioner study and the solution profile.
# `tests/examples/check_examples.py` runs the executable once per config,
# from this directory, as
#
#     main.exe configs/<name>.txt results/<name>.solution.txt results/<name>
#
# The second argument receives the middle column - y, the uniform solution,
# the series, their difference, the solution with the jump. The third is a
# prefix for three figures, each drawn from the config's own grid and jump:
# the residual histories of plain CG and Jacobi-PCG on the operator with the
# jump, with plain CG on the uniform one for reference, on a decade axis; the
# step counts of the doubling table against n on log-log axes, with the bound,
# a slope-1 guide and the config's own grid marked; and the middle column,
# uniform against the series and with the jump.

import math.linalg;
import math.sparse;
import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# Interior grid point (i, j) is unknown i*side + j. A neighbour outside the
# grid is a boundary value of zero, so it contributes to the diagonal and to no
# off-diagonal entry, which is exactly why the stencil is the matrix.
def laplacian_5point(side: int) -> sparsematrix[float, 1, 1]:
    let count: int = side * side;
    var entries: sparsearray[float, count, count];

    for i in range(side):
        for j in range(side):
            let k: int = i * side + j;
            entries.add(k, k, 4.0);
            if i > 0:
                entries.add(k, k - side, -1.0);
            ::
            if i < side - 1:
                entries.add(k, k + side, -1.0);
            ::
            if j > 0:
                entries.add(k, k - 1, -1.0);
            ::
            if j < side - 1:
                entries.add(k, k + 1, -1.0);
            ::
        ::
    ::

    return sparsematrix[float, count, count](entries);
::

# The conductivity at grid row i: 1 on the lower half, `contrast` on the upper.
def conductivity(i: int, side: int, contrast: float) -> float:
    if i >= side // 2:
        return contrast;
    ::
    return 1.0;
::

# The same stencil with that coefficient. Each edge carries the average of the
# two cells it joins, and each row's diagonal is the sum of its four incident
# edge coefficients, counting an edge to the boundary at the cell's own value.
# This is the finite-volume assembly, and it stays symmetric positive definite
# whatever the coefficients are.
def graded_laplacian(side: int, contrast: float) -> sparsematrix[float, 1, 1]:
    let count: int = side * side;
    var entries: sparsearray[float, count, count];

    for i in range(side):
        for j in range(side):
            let k: int = i * side + j;
            let here: float = conductivity(i, side, contrast);
            var diagonal: float = 0.0;

            if i > 0:
                let edge: float =
                    0.5 * (here + conductivity(i - 1, side, contrast));
                entries.add(k, k - side, -edge);
                diagonal = diagonal + edge;
            else:
                diagonal = diagonal + here;
            ::

            if i < side - 1:
                let edge: float =
                    0.5 * (here + conductivity(i + 1, side, contrast));
                entries.add(k, k + side, -edge);
                diagonal = diagonal + edge;
            else:
                diagonal = diagonal + here;
            ::

            if j > 0:
                entries.add(k, k - 1, -here);
            ::
            if j < side - 1:
                entries.add(k, k + 1, -here);
            ::
            diagonal = diagonal + 2.0 * here;

            entries.add(k, k, diagonal);
        ::
    ::

    return sparsematrix[float, count, count](entries);
::


# Preconditioned conjugate gradients, counting its steps. `inverse_diagonal` is
# the preconditioner: the reciprocal diagonal for Jacobi, or a vector of ones
# for no preconditioning at all. M = I is unpreconditioned CG, which is why one
# loop serves both, and why the comparison below is exact rather than two
# implementations being trusted to agree. `history` receives ||r_k|| / ||b||
# for every k, the starting residual included - the convergence picture.
def pcg_count(a: sparsematrix[float, 1, 1], b: vector[float, 1],
              inverse_diagonal: vector[float, 1],
              ref solution: vector[float, 1],
              relative_tolerance: float, step_limit: int,
              ref history: list[float]) -> int:
    let n: int = b.dimensions(0);
    var residual: vector[float, n];
    var preconditioned: vector[float, n];
    var direction: vector[float, n];
    var product: vector[float, n];

    let b_norm: float = norm(b);
    let target: float = relative_tolerance * b_norm;
    fill_into(0.0, ref solution);
    copy_into(b, ref residual);
    hadamard_into(inverse_diagonal, residual, ref preconditioned);
    copy_into(preconditioned, ref direction);
    var rz: float = dot(residual, preconditioned);
    history.clear();
    history.append(1.0);

    for step in range(step_limit):
        spmv_into(a, direction, ref product);
        let curvature: float = dot(direction, product);
        if curvature <= 0.0:
            return step;
        ::
        let alpha: float = rz / curvature;
        axpy(alpha, direction, ref solution);
        axpy(-alpha, product, ref residual);
        let r_norm: float = norm(residual);
        history.append(r_norm / b_norm);
        if r_norm < target:
            return step + 1;
        ::
        hadamard_into(inverse_diagonal, residual, ref preconditioned);
        let next_rz: float = dot(residual, preconditioned);
        axpby_into(preconditioned, next_rz / rz, direction, ref direction);
        rz = next_rz;
    ::

    return step_limit;
::

# cond(A) of the n by n five-point Laplacian, from its extreme eigenvalues
# 8 sin^2(k pi / (2 (n + 1))) at k = n and k = 1.
def laplacian_condition(side: int) -> float:
    let t: float = tan(pi / (2. * float(side + 1)));
    return 1. / (t * t);
::

# The continuous solution of -(u_xx + u_yy) = 1 on the unit square, zero on
# the boundary, from the series in the header. The odd terms up to m = 61
# leave a truncation far below the discretisation error whenever the second
# argument, the one inside the hyperbolic factor, is near the middle. There is
# no `cosh` among the builtins, so the ratio cosh(a) / cosh(b) is written with
# `exp`, divided through by e^b so that nothing overflows however large m gets.
def poisson_series(x: float, y: float) -> float:
    var u: float = 0.5 * x * (1. - x);
    for j in range(31):
        let m: float = float(2 * j + 1);
        let a: float = m * pi * (y - 0.5);
        let b: float = m * pi / 2.;
        let ratio: float = (exp(a - b) + exp(-a - b)) / (1. + exp(-2. * b));
        u = u - 4. / (pi^3 * m^3) * sin(m * pi * x) * ratio;
    ::
    return u;
::

# One row of the preconditioner table: the operator, its diagonal range, and
# the two runs' step counts and relative residuals.
def preconditioner_row(name: string, lo: float, hi: float, plain: int,
                       plain_res: float, jacobi: int,
                       jacobi_res: float) -> void:
    print("  " + fmt_left(name, 20)
          + fmt_right(fmt_fixed(lo, 0) + " .. " + fmt_fixed(hi, 0), 16)
          + fmt_right(str(plain), 8) + fmt_right(fmt_sci(plain_res, 2), 10)
          + fmt_right(str(jacobi), 10) + fmt_right(fmt_sci(jacobi_res, 2), 10));
::

# The smallest and largest diagonal entry, read back from the Jacobi vector.
def diagonal_range(inverse_diagonal: vector[float, 1], ref lo: float,
                   ref hi: float) -> void:
    lo = 1. / inverse_diagonal[0];
    hi = lo;
    for i in range(inverse_diagonal.dimensions(0)):
        lo = min(lo, 1. / inverse_diagonal[i]);
        hi = max(hi, 1. / inverse_diagonal[i]);
    ::
::

let tolerance: float = 1.e-10;
let step_limit: int = 4000;

# A step count for a table: the number, or `limit` for a run that used every
# step it was allowed and so did not converge.
def step_text(steps: int) -> string:
    if steps >= step_limit:
        return "limit";
    ::
    return str(steps);
::

# The step counts that converged, against the grid side, for the figure: a
# run stopped at the limit has no count to plot.
def converged_counts(sides: list[int], counts: list[int], ref xs: list[float],
                     ref ys: list[float]) -> void:
    for d in range(sides.len):
        if counts[d] < step_limit:
            xs.append(float(sides[d]));
            ys.append(float(counts[d]));
        ::
    ::
::

# The run-time settings: the side of the grid the preconditioner study and
# the profile use, and the factor the coefficient jumps by.
var settings: vector[float, 2] = [16.0, 1000.0];
var settings_from: string = "compiled-in defaults (no config given)";
if argc() >= 1:
    var read: vector[float, 2];
    let r := loadtxt(argv(1), ref read);
    if (r == io_success) and (read.dimensions(0) == 2) and (read[0] >= 2.)
       and (read[1] > 0.):
        settings = read;
        settings_from = argv(1);
    else:
        settings_from = "could not read " + argv(1) + " - using the defaults";
    ::
::
let grid: int = int(settings[0]);
let contrast: float = settings[1];

print("Example 04 - conjugate gradients on the 5-point Laplacian");
print(fmt_repeat("=", 72));
print("");

print("The problem");
print("  -(u_xx + u_yy) = 1 on the unit square, u = 0 on the boundary");
print("  5-point stencil on an n by n interior grid: 4 on the diagonal, -1 "
      + "per");
print("  neighbour; b = ones, so h^2 x approximates u, h = 1 / (n + 1)");
print("  stop when ||r|| < 1e-10 ||b||, or after " + str(step_limit)
      + " steps");
print("");

print("Run settings");
print("  read from          " + settings_from);
print("  study grid         n = " + str(grid) + ",  " + str(grid * grid)
      + " unknowns");
print("  coefficient jump   1 on the lower half, " + fmt_fixed(contrast, 0)
      + " on the upper");
print("");

# THE DOUBLING TABLE, the fixed study: plain CG on the uniform operator, and
# plain and Jacobi-preconditioned CG on the operator with the jump, whose
# counts are kept for the steps figure.
print("Iterations against the grid");
print("  " + fmt_right("n", 6) + fmt_right("unknowns", 10)
      + fmt_right("nnz", 8) + fmt_right("CG steps", 10)
      + fmt_right("bound", 7) + fmt_right("relresidual", 13)
      + fmt_right("jump CG", 9) + fmt_right("jump PCG", 10));
print("  " + fmt_repeat("-", 73));
var sides: list[int];
var counts: list[int];
var jump_counts: list[int];
var jump_jacobi_counts: list[int];
var stopped: bool = false;
var side: int = 8;
for doubling in range(4):
    let count: int = side * side;
    let a: sparsematrix[float, count, count] = laplacian_5point(side);
    let jumped: sparsematrix[float, count, count] =
        graded_laplacian(side, contrast);
    var b: vector[float, count] = ones(count);
    var x: vector[float, count] = zeros(count);
    var unpreconditioned: vector[float, count] = ones(count);
    var jacobi: vector[float, count];
    let prepared: bool = jacobi_precondition(jumped, ref jacobi) == ns_success;
    var unused: list[float];

    let steps: int = pcg_count(a, b, unpreconditioned, ref x,
                               tolerance, step_limit, ref unused);
    let measured: float = relresidual(a, x, b);
    let jump_steps: int = pcg_count(jumped, b, unpreconditioned, ref x,
                                    tolerance, step_limit, ref unused);
    let jump_jacobi: int = pcg_count(jumped, b, jacobi, ref x,
                                     tolerance, step_limit, ref unused);
    let bound: float = sqrt(laplacian_condition(side)) / 2.
                       * ln(2. / tolerance);
    print("  " + fmt_right(str(side), 6) + fmt_right(str(count), 10)
          + fmt_right(str(a.nnz), 8) + fmt_right(step_text(steps), 10)
          + fmt_right(str(int(ceil(bound))), 7)
          + fmt_right(fmt_sci(measured, 2), 13)
          + fmt_right(step_text(jump_steps), 9)
          + fmt_right(step_text(jump_jacobi), 10));
    if (steps >= step_limit) or (jump_steps >= step_limit)
       or (jump_jacobi >= step_limit):
        stopped = true;
    ::
    sides.append(side);
    counts.append(steps);
    jump_counts.append(jump_steps);
    jump_jacobi_counts.append(jump_jacobi);
    side = side * 2;
::
if stopped:
    print("  limit: stopped at " + str(step_limit)
          + " steps without converging");
::
print("  CG steps, bound, relresidual: plain CG, uniform coefficient");
print("  jump CG, jump PCG: plain and Jacobi CG with the coefficient jump");
print("  steps about double with n, as sqrt(cond(A)) ~ 2 (n + 1) / pi does;");
print("  bound = sqrt(cond(A)) / 2 ln(2 / tol), pessimistic by about four");
print("");

# JACOBI AGAINST NOTHING, on the uniform operator and on the graded one.
let count: int = grid * grid;
let uniform: sparsematrix[float, count, count] = laplacian_5point(grid);
let graded: sparsematrix[float, count, count] =
    graded_laplacian(grid, contrast);
var b: vector[float, count] = ones(count);
var x: vector[float, count] = zeros(count);
var unpreconditioned: vector[float, count] = ones(count);
var uniform_jacobi: vector[float, count];
var graded_jacobi: vector[float, count];
let ok_uniform: bool =
    jacobi_precondition(uniform, ref uniform_jacobi) == ns_success;
let ok_graded: bool =
    jacobi_precondition(graded, ref graded_jacobi) == ns_success;

# The three histories the residual figure draws: plain CG on the uniform
# operator for reference, and plain and Jacobi CG on the one with the jump.
var scratch: list[float];
var uniform_history: list[float];
var plain_history: list[float];
var jacobi_history: list[float];

let u_plain: int = pcg_count(uniform, b, unpreconditioned, ref x, tolerance,
                             step_limit, ref uniform_history);
let u_plain_res: float = relresidual(uniform, x, b);
let u_jacobi: int = pcg_count(uniform, b, uniform_jacobi, ref x, tolerance,
                              step_limit, ref scratch);
let u_jacobi_res: float = relresidual(uniform, x, b);
let g_plain: int = pcg_count(graded, b, unpreconditioned, ref x, tolerance,
                             step_limit, ref plain_history);
let g_plain_res: float = relresidual(graded, x, b);
let g_jacobi: int = pcg_count(graded, b, graded_jacobi, ref x, tolerance,
                              step_limit, ref jacobi_history);
let g_jacobi_res: float = relresidual(graded, x, b);
# The solution of the problem with the jump, for the profile below.
var jump_x: vector[float, count] = x;

print("Jacobi preconditioning, n = " + str(grid));
print("  " + fmt_left("operator", 20) + fmt_right("diagonal", 16)
      + fmt_right("CG", 8) + fmt_right("relres", 10)
      + fmt_right("Jacobi", 10) + fmt_right("relres", 10));
print("  " + fmt_repeat("-", 74));
var lo: float = 0.;
var hi: float = 0.;
if ok_uniform and ok_graded:
    diagonal_range(uniform_jacobi, ref lo, ref hi);
    preconditioner_row("uniform coefficient", lo, hi, u_plain, u_plain_res,
                       u_jacobi, u_jacobi_res);
    diagonal_range(graded_jacobi, ref lo, ref hi);
    preconditioner_row("jump 1 to " + fmt_fixed(contrast, 0), lo, hi,
                       g_plain, g_plain_res, g_jacobi, g_jacobi_res);
else:
    print("  jacobi_precondition failed");
::
print("  uniform: M = 4I is a scaling, and CG does not see a scaling");
if g_plain >= step_limit:
    print("  jump: plain CG stopped at the step limit without converging");
else:
    if g_jacobi < g_plain:
        print("  jump: Jacobi takes " + str(g_plain) + " steps down to "
              + str(g_jacobi) + ", for one multiply per element");
    else:
        print("  jump: the diagonal does not vary, so neither do the counts");
    ::
::
print("");

# The library's own solver on the uniform system: the same recurrence with the
# counter removed and a status returned in its place. Its tolerance is
# absolute, so the relative one used above is scaled by ||b|| to ask for the
# same thing.
let options: solver_options = solver_options(
    max_iterations=step_limit, tolerance=tolerance * norm(b), restart=30);
var library_x: vector[float, count] = zeros(count);
let library_ok: bool =
    linsolve_pcg(uniform, b, ref library_x, options) == ns_success;
print("The library solver on the uniform system");
if library_ok:
    print("  math.sparse linsolve_pcg converged, relresidual "
          + fmt_sci(relresidual(uniform, library_x, b), 2)
          + " - as the loop above");
else:
    print("  math.sparse linsolve_pcg did not converge");
::
print("");

# THE ANSWER, along the middle column of the grid, which crosses the jump:
# h^2 x of the uniform problem against the series, and h^2 x of the problem
# with the jump beside it. The series is symmetric in x and y, and it
# converges fastest with its hyperbolic factor in the coordinate nearest the
# middle, so a column is evaluated as `poisson_series(y, x)`.
let h: float = 1. / float(grid + 1);
let column: int = grid // 2;
let column_x: float = float(column + 1) * h;
var profile: matrix[float, grid, 5];
var worst: float = 0.;
var below: float = 0.;
var above: float = 0.;
for i in range(grid):
    let py: float = float(i + 1) * h;
    let computed: float = h * h * library_x[i * grid + column];
    let series: float = poisson_series(py, column_x);
    let jumped: float = h * h * jump_x[i * grid + column];
    profile[i, 0] = py;
    profile[i, 1] = computed;
    profile[i, 2] = series;
    profile[i, 3] = computed - series;
    profile[i, 4] = jumped;
    worst = max(worst, abs(computed - series));
    if i >= grid // 2:
        above = max(above, jumped);
    else:
        below = max(below, jumped);
    ::
::
print("The solution along the middle column, x = " + fmt_fixed(column_x, 4)
      + ", across the jump");
print("  " + fmt_right("y", 8) + fmt_right("h^2 x", 14)
      + fmt_right("series u(x, y)", 16) + fmt_right("difference", 12)
      + fmt_right("with the jump", 15));
print("  " + fmt_repeat("-", 65));
let shown: vector[int, 5] = [0, (grid - 1) // 4, (grid - 1) // 2,
                             (3 * (grid - 1)) // 4, grid - 1];
for k in range(5):
    let i: int = shown[k];
    print("  " + fmt_right(fmt_fixed(profile[i, 0], 4), 8)
          + fmt_right(fmt_fixed(profile[i, 1], 8), 14)
          + fmt_right(fmt_fixed(profile[i, 2], 8), 16)
          + fmt_right(fmt_sci(profile[i, 3], 2), 12)
          + fmt_right(fmt_fixed(profile[i, 4], 8), 15));
::
print("  largest |difference| " + fmt_sci(worst, 2) + " = "
      + fmt_fixed(worst / (h * h), 3) + " h^2 - the O(h^2) discretisation "
      + "error");
if contrast > 1.:
    print("  with the jump: the stiff upper half peaks at "
          + fmt_sci(above / below, 2) + " of the lower");
else:
    print("  with no jump the last column is the first: the same problem");
::

if argc() >= 2:
    let written := savetxt(argv(2), profile, "whitespace", 17);
    print("");
    print("Files");
    if written == io_success:
        print("  " + fmt_left(argv(2), 54) + "the middle column");
    else:
        print("  could not write " + argv(2));
    ::
::

# ------------------------------------------------------------- the figures

# One residual history on a decade axis, thinned to about sixty markers with
# the stride named in the legend and the last point always kept.
def add_history(ref p: plot, history: list[float], colour: string,
                label: string) -> void:
    let n: int = history.len;
    var stride: int = 1;
    if n > 60:
        stride = (n + 59) // 60;
    ::
    var kept: int = (n - 1) // stride + 1;
    if (n - 1) % stride != 0:
        kept = kept + 1;
    ::
    var ks: vector[float, kept];
    var rs: vector[float, kept];
    for j in range(kept):
        let k: int = min(j * stride, n - 1);
        ks[j] = float(k);
        rs[j] = history[k];
    ::
    var name: string = label;
    if stride > 1:
        name = label + ", 1 step in " + str(stride);
    ::
    plot_add(ref p, ks, rs,
             curve_style(colour = colour, width = 1.3, marker = 2.5), name);
::

def as_vector(values: list[float]) -> vector[float, 1]:
    var v: vector[float, values.len];
    for i in range(values.len):
        v[i] = values[i];
    ::
    return v;
::

# The tolerance as a horizontal guide across a history figure.
def add_tolerance(ref p: plot, last: int) -> void:
    var tx: vector[float, 2] = [0., float(last)];
    var ty: vector[float, 2] = [tolerance, tolerance];
    plot_add(ref p, tx, ty,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "tolerance 1e-10");
::

if argc() >= 3:
    let stem: string = argv(3);
    var colours: list[string] = ["#3b6ea5", "#2e8b57", "#cc6600", "#7d3c98"];

    # The convergence picture for this config's own grid and jump: plain CG
    # and Jacobi-PCG on the operator with the jump, and plain CG on the
    # uniform operator for reference.
    let longest: int = max(max(plain_history.len, jacobi_history.len),
                           uniform_history.len) - 1;
    var c: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "CG residual histories,  n = " + str(grid)
                + ",  coefficient jump 1 to " + fmt_fixed(contrast, 0),
        xlabel = "iteration k", ylabel = "||r_k|| / ||b||", logy = true,
        xmin = 0., xmax = float(longest), ymin = 1.e-16, ymax = 1.e4,
        yticks = 10,
        copyright = figure_copyright, licence = figure_licence));
    add_tolerance(ref c, longest);
    add_history(ref c, uniform_history, "#cc6600",
                "plain CG, uniform coefficient");
    add_history(ref c, plain_history, "#3b6ea5", "plain CG, with the jump");
    add_history(ref c, jacobi_history, "#2e8b57", "Jacobi-PCG, with the jump");
    let s1: canvas_status = plot_write_svg(c, stem + ".residual.svg");

    # The step counts against the side, with the bound and a slope-1 guide
    # through the largest grid.
    var ns: vector[float, 4];
    var ks: vector[float, 4];
    var bs: vector[float, 4];
    var plain_x: list[float];
    var plain_y: list[float];
    var jacobi_x: list[float];
    var jacobi_y: list[float];
    converged_counts(sides, jump_counts, ref plain_x, ref plain_y);
    converged_counts(sides, jump_jacobi_counts, ref jacobi_x, ref jacobi_y);
    for d in range(4):
        ns[d] = float(sides[d]);
        ks[d] = float(counts[d]);
        bs[d] = sqrt(laplacian_condition(sides[d])) / 2. * ln(2. / tolerance);
    ::
    var gx: vector[float, 2] = [5., 100.];
    var gy: vector[float, 2] = [ks[3] * 5. / ns[3], ks[3] * 100. / ns[3]];
    var s: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "CG steps against the grid side,  jump 1 to "
                + fmt_fixed(contrast, 0),
        xlabel = "grid side n", ylabel = "steps to 1e-10",
        logx = true, logy = true, xmin = 5., xmax = 100.,
        ymin = 5., ymax = 1.e7,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref s, gx, gy,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "slope 1, steps ~ n");
    plot_add(ref s, ns, bs,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
             "bound sqrt(cond) / 2 ln(2 / tol)");
    plot_add(ref s, as_vector(plain_x), as_vector(plain_y),
             curve_style(colour = "#cc6600", width = 1.5, marker = 4.),
             "plain CG, jump 1 to " + fmt_fixed(contrast, 0));
    plot_add(ref s, as_vector(jacobi_x), as_vector(jacobi_y),
             curve_style(colour = "#2e8b57", width = 1.5, marker = 4.),
             "Jacobi-PCG, jump 1 to " + fmt_fixed(contrast, 0));
    plot_add(ref s, ns, ks,
             curve_style(colour = "#3b6ea5", width = 1.5, marker = 4.),
             "plain CG, uniform");
    # This config's own study grid, marked on the two counts it produced
    # with the jump. The two points share an n, so they are separate series
    # rather than one joined by a line.
    if g_plain < step_limit:
        var sx: vector[float, 1] = [float(grid)];
        var sy: vector[float, 1] = [float(g_plain)];
        plot_add(ref s, sx, sy,
                 curve_style(colour = "#222222", width = 1., marker = 7.),
                 "this config's grid, n = " + str(grid));
    ::
    if g_jacobi < step_limit:
        var sx: vector[float, 1] = [float(grid)];
        var sy: vector[float, 1] = [float(g_jacobi)];
        var mark: string = "";
        if g_plain >= step_limit:
            mark = "this config's grid, n = " + str(grid);
        ::
        plot_add(ref s, sx, sy,
                 curve_style(colour = "#222222", width = 1., marker = 7.),
                 mark);
    ::
    let s2: canvas_status = plot_write_svg(s, stem + ".steps.svg");

    # The profile along the middle column: the uniform problem at the grid
    # points against the series on a fine grid, and the problem with the
    # jump, whose stiff upper half barely moves.
    let fine: int = 201;
    var fy: vector[float, fine];
    var fu: vector[float, fine];
    for i in range(fine):
        fy[i] = float(i) / float(fine - 1);
        fu[i] = poisson_series(fy[i], column_x);
    ::
    var py: vector[float, grid];
    var pu: vector[float, grid];
    var pj: vector[float, grid];
    for i in range(grid):
        py[i] = profile[i, 0];
        pu[i] = profile[i, 1];
        pj[i] = profile[i, 4];
    ::
    var o: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "the solution along x = " + fmt_fixed(column_x, 4)
                + ",  n = " + str(grid) + ",  jump 1 to "
                + fmt_fixed(contrast, 0) + " above y = 0.5",
        xlabel = "y", ylabel = "u(x, y)", xmin = 0., xmax = 1.,
        ymin = 0., ymax = 0.1,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref o, py, pu,
             curve_style(colour = "#3b6ea5", width = 1.5, marker = 3.5),
             "h^2 x, uniform coefficient");
    plot_add(ref o, fy, fu,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
             "series, uniform continuous problem");
    plot_add(ref o, py, pj,
             curve_style(colour = "#2e8b57", width = 1.5, marker = 3.5),
             "h^2 x, with the jump");
    let s4: canvas_status = plot_write_svg(o, stem + ".profile.svg");

    if plot_ok(s1) and plot_ok(s2) and plot_ok(s4):
        print("  " + fmt_left(stem + ".residual.svg", 54)
              + "residual histories");
        print("  " + fmt_left(stem + ".steps.svg", 54) + "steps against n");
        print("  " + fmt_left(stem + ".profile.svg", 54)
              + "the middle column");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 04 - conjugate gradients on the 5-point Laplacian
#   ========================================================================
#
#   The problem
#     -(u_xx + u_yy) = 1 on the unit square, u = 0 on the boundary
#     5-point stencil on an n by n interior grid: 4 on the diagonal, -1 per
#     neighbour; b = ones, so h^2 x approximates u, h = 1 / (n + 1)
#     stop when ||r|| < 1e-10 ||b||, or after 4000 steps
#
#   Run settings
#     read from          compiled-in defaults (no config given)
#     study grid         n = 16,  256 unknowns
#     coefficient jump   1 on the lower half, 1000 on the upper
#
#   Iterations against the grid
#          n  unknowns     nnz  CG steps  bound  relresidual  jump CG  jump PCG
#     -------------------------------------------------------------------------
#          8        64     288        10     68     1.67e-15       88        26
#         16       256    1216        31    128     9.44e-12      365        53
#         32      1024    4992        66    249     5.11e-11     1141       103
#         64      4096   20224       132    491     9.29e-11     3080       195
#     CG steps, bound, relresidual: plain CG, uniform coefficient
#     jump CG, jump PCG: plain and Jacobi CG with the coefficient jump
#     steps about double with n, as sqrt(cond(A)) ~ 2 (n + 1) / pi does;
#     bound = sqrt(cond(A)) / 2 ln(2 / tol), pessimistic by about four
#
#   Jacobi preconditioning, n = 16
#     operator                    diagonal      CG    relres    Jacobi    relres
#     --------------------------------------------------------------------------
#     uniform coefficient           4 .. 4      31  9.44e-12        31  9.44e-12
#     jump 1 to 1000             4 .. 4000     365  5.50e-11        53  8.99e-11
#     uniform: M = 4I is a scaling, and CG does not see a scaling
#     jump: Jacobi takes 365 steps down to 53, for one multiply per element
#
#   The library solver on the uniform system
#     math.sparse linsolve_pcg converged, relresidual 9.44e-12 - as the loop above
#
#   The solution along the middle column, x = 0.5294, across the jump
#            y         h^2 x  series u(x, y)  difference  with the jump
#     -----------------------------------------------------------------
#       0.0588    0.01810172      0.01814640   -4.47e-05     0.01130315
#       0.2353    0.05496008      0.05510958   -1.50e-04     0.02560046
#       0.4706    0.07304051      0.07323937   -1.99e-04     0.00017530
#       0.7059    0.06239998      0.06257062   -1.71e-04     0.00010074
#       0.9412    0.01810172      0.01814640   -4.47e-05     0.00002490
#     largest |difference| 1.99e-04 = 0.057 h^2 - the O(h^2) discretisation error
#     with the jump: the stiff upper half peaks at 5.70e-03 of the lower
#
# 31, 66, 132: each doubling of the grid doubles the count, which is sqrt of a
# condition number growing like n^2 - the bound column grows at the same rate
# from a constant about four times too high. The stored entries grow fourfold
# over the same rows, 1216 to 4992 to 20224, so each solve costs about eight
# times the previous one while the dense storage it avoids costs sixteen.
#
# The n = 8 row converged to 1.7e-15, five orders past what was asked. That is
# CG's finite termination showing through at 64 unknowns, not a better
# tolerance: the recurrence exhausts the Krylov space and the residual
# collapses, so the first check past the threshold is far past it.
#
# The last two columns and the middle table are the point about
# preconditioners. The uniform operator has the same diagonal in every row,
# the Jacobi preconditioner is therefore a constant scaling, and 31 steps
# become 31 steps. On the graded operator, whose diagonal runs from 4 to 4000,
# plain CG needs 365 steps and grows faster than n, while the same
# preconditioner takes 53 and doubles with n as the uniform count does - one
# elementwise multiply per iteration. Nothing about the METHOD changed between
# those runs; only the operator did. The residual figure shows it as three
# histories: plain CG with the jump wandering for hundreds of steps, and
# Jacobi-PCG falling almost as fast as plain CG on the uniform operator.
#
# The solution itself is the last check. h^2 x along the middle column sits
# 2e-4 below the continuous series, which is 0.057 h^2; `config_004_fine_grid`
# repeats the study at n = 64 and finds 0.058 h^2 - the same constant, so the
# difference is the O(h^2) discretisation error and not the solver's. The
# last column is the same line through the problem with the jump: the upper
# half, a thousand times stiffer, peaks at 0.6 percent of the lower, which
# bends between the bottom edge and the jump as between two walls.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds the side n of the grid the preconditioner study and the
solution profile use, and the factor the coefficient jumps by. The doubling
table is a fixed study at n = 8 to 64 whatever the settings. The second argument
names the middle column to write, the third the prefix the figures are named
from. The baseline, n = 16 with a thousandfold jump, prints:

```text
Example 04 - conjugate gradients on the 5-point Laplacian
========================================================================

The problem
  -(u_xx + u_yy) = 1 on the unit square, u = 0 on the boundary
  5-point stencil on an n by n interior grid: 4 on the diagonal, -1 per
  neighbour; b = ones, so h^2 x approximates u, h = 1 / (n + 1)
  stop when ||r|| < 1e-10 ||b||, or after 4000 steps

Run settings
  read from          configs/config_001_baseline.txt
  study grid         n = 16,  256 unknowns
  coefficient jump   1 on the lower half, 1000 on the upper

Iterations against the grid
       n  unknowns     nnz  CG steps  bound  relresidual  jump CG  jump PCG
  -------------------------------------------------------------------------
       8        64     288        10     68     1.67e-15       88        26
      16       256    1216        31    128     9.44e-12      365        53
      32      1024    4992        66    249     5.11e-11     1141       103
      64      4096   20224       132    491     9.29e-11     3080       195
  CG steps, bound, relresidual: plain CG, uniform coefficient
  jump CG, jump PCG: plain and Jacobi CG with the coefficient jump
  steps about double with n, as sqrt(cond(A)) ~ 2 (n + 1) / pi does;
  bound = sqrt(cond(A)) / 2 ln(2 / tol), pessimistic by about four

Jacobi preconditioning, n = 16
  operator                    diagonal      CG    relres    Jacobi    relres
  --------------------------------------------------------------------------
  uniform coefficient           4 .. 4      31  9.44e-12        31  9.44e-12
  jump 1 to 1000             4 .. 4000     365  5.50e-11        53  8.99e-11
  uniform: M = 4I is a scaling, and CG does not see a scaling
  jump: Jacobi takes 365 steps down to 53, for one multiply per element

The library solver on the uniform system
  math.sparse linsolve_pcg converged, relresidual 9.44e-12 - as the loop above

The solution along the middle column, x = 0.5294, across the jump
         y         h^2 x  series u(x, y)  difference  with the jump
  -----------------------------------------------------------------
    0.0588    0.01810172      0.01814640   -4.47e-05     0.01130315
    0.2353    0.05496008      0.05510958   -1.50e-04     0.02560046
    0.4706    0.07304051      0.07323937   -1.99e-04     0.00017530
    0.7059    0.06239998      0.06257062   -1.71e-04     0.00010074
    0.9412    0.01810172      0.01814640   -4.47e-05     0.00002490
  largest |difference| 1.99e-04 = 0.057 h^2 - the O(h^2) discretisation error
  with the jump: the stiff upper half peaks at 5.70e-03 of the lower

Files
  results/config_001_baseline.solution.txt              the middle column
  results/config_001_baseline.residual.svg              residual histories
  results/config_001_baseline.steps.svg                 steps against n
  results/config_001_baseline.profile.svg               the middle column
```

The count about doubles with n from side 16 onwards. The side-8 row is off the
trend because 64 unknowns is few enough for conjugate gradients' other property
to show: in exact arithmetic it terminates in at most as many steps as there are
unknowns, and its residual falls off a cliff near the end.

On the uniform operator the preconditioner turns 31 steps into 31 steps. On the
operator with the jump, whose diagonal runs from 4 to 4000, plain conjugate
gradients needs 365 steps and grows faster than n, while the same preconditioner
takes 53 and doubles with n as the uniform count does. Nothing about the method
changed between those runs; only the operator did.

`h^2 x` along the middle column sits 2e-4 below the continuous series, which is
0.057 `h^2` - the discretisation error, a check on the whole chain from stencil
to solver.

## Results

![Residual histories on a decade axis, n = 16: plain CG on the operator with the jump wandering for hundreds of steps, Jacobi-PCG on it falling almost as fast as plain CG on the uniform operator.](../../../../../examples/buchar/math/04_sparse_laplacian_cg/results/config_001_baseline.residual.svg)

*Figure 1.* Residual histories on a decade axis, n = 16: plain CG on the operator with the jump wandering for hundreds of steps, Jacobi-PCG on it falling almost as fast as plain CG on the uniform operator.

![The step counts of the doubling table against n on log-log axes, with the classical bound and a slope-1 guide.](../../../../../examples/buchar/math/04_sparse_laplacian_cg/results/config_001_baseline.steps.svg)

*Figure 2.* The step counts of the doubling table against n on log-log axes, with the classical bound and a slope-1 guide.

![The middle column of the solution: the uniform problem against its series, and the problem with the jump, where the stiff upper half is held almost flat.](../../../../../examples/buchar/math/04_sparse_laplacian_cg/results/config_001_baseline.profile.svg)

*Figure 3.* The middle column of the solution: the uniform problem against its series, and the problem with the jump, where the stiff upper half is held almost flat.

## Changing the jump and the grid

With no jump at all, the graded operator is the uniform one and every count in
the jump columns equals the uniform count.

A millionfold jump spreads the diagonal over six decades. Plain conjugate
gradients then needs 712 steps for 256 unknowns, as rounding keeps undoing what
exact arithmetic would finish, and at n = 64 it stops at the 4000-step limit
without converging. Jacobi-PCG takes 51 steps at n = 16, barely more than with
the thousandfold jump: the jump it removes is the whole of what made plain
conjugate gradients slow.

![Residual histories with a millionfold jump, n = 16.](../../../../../examples/buchar/math/04_sparse_laplacian_cg/results/config_003_strong_jump.residual.svg)

*Figure 4.* Residual histories with a millionfold jump, n = 16.

On a 64 by 64 grid, 4096 unknowns, plain conjugate gradients on the operator
with the jump needs 3080 steps and Jacobi-PCG 195. The middle column lies
1.37e-5 from the series, 0.058 `h^2`: the same constant as at n = 16, so the
difference is the `O(h^2)` discretisation error and not the solver's.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
