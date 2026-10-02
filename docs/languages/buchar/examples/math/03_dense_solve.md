<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A dense Cholesky solve, measured rather than trusted

A symmetric positive-definite system is solved by Cholesky factorisation, for
two right-hand sides from one factorisation, and then the answer is measured
instead of trusted: four numbers say how nearly it satisfies the system and how
far it is from the true solution. Three sizes pull those numbers apart, and show
that a small residual and a small error are different things.

## What it demonstrates

- `import math.linalg;` and its `relresidual` and `residual` as external checks
  on a solution.
- One factorisation reused across two right-hand sides.
- The rank-marker convention in a signature, which lets one function take a
  matrix of any size - here a size read from a file at run time.
- A matrix assembled as `sparsearray`, three entries per row, then made dense
  with `to_dense` for the dense factorisation.

## The problem

```text
A x = b,   A = tridiag(-1, 2, -1),  n by n

b = (1, 1, ..., 1)   x_i = i (n + 1 - i) / 2
b = e_m              x = column m of A^-1,  m = (n + 1) // 2
```

This is the second-difference operator, the matrix that appears whenever a
second derivative is discretised on a uniform grid with fixed ends. It is
symmetric, and positive definite because `x^T A x` is a sum of squared
differences, so `A = L L^T` with `L` lower triangular, at half the work of a
general LU and with no pivoting. For n = 5 the two solutions are
`(2.5, 4, 4.5, 4, 2.5)` - the discrete parabola a constant load bends the grid
into - and `(0.5, 1, 1.5, 1, 0.5)`, what a unit load at the middle node produces
everywhere.

## A residual is not an error

The residual `r = b - A x` says how nearly `x` satisfies the system; the error
`||x - x*|| / ||x*||` says how far it is from the answer `x*`. The program
prints four measurements:

```text
relresidual   ||r|| / ||b||               what math.linalg reports
backward      ||r|| / (||A|| ||x||)       the residual scaled by what the
                                          arithmetic could achieve
error         ||x - x*|| / ||x*||         against the closed form
bound         ||A^-1|| ||r|| / ||x*||     how large the error could be
```

A stable method keeps the backward error at rounding level however large n is.
The error is tied to it by the condition number, and for this `A` the extreme
eigenvalues are known, `2 - 2 cos(k pi / (n + 1))` for k = 1 and k = n, so
`cond(A)` is exact and grows like `0.4 (n + 1)^2`.

## The rank marker is not a size

`math.linalg` writes its signatures with `1` where a length might be expected:

```text
def relresidual(a: sparsematrix[float, 1, 1], x: vector[float, 1],
                b: vector[float, 1]) -> float
```

The 1s are a rank marker. Collection compatibility is decided by rank, because
an extent is run-time state, so `vector[float, 1]` in a parameter reads as "some
rank-one vector of float", and the real length is `b.dimensions(0)`. The
program's own `cholesky_factor` is written the same way.

## The program

```buchar
# Solve a symmetric positive-definite system by Cholesky factorisation, then
# measure the answer instead of trusting it.
#
# Demonstrates: `import math.linalg;`, the rank-marker signature convention,
# one factorisation reused across two right-hand sides, `relresidual` and
# `residual` as external checks on a solution, a matrix whose size is read at
# run time, and the difference between a small residual and a small error.
#
#     A x = b,  A = tridiag(-1, 2, -1), n by n  (n = 5 unless a config says)
#
# This is the second difference operator - the matrix that appears whenever a
# second derivative is discretised on a uniform grid with the ends held fixed.
# It is symmetric, and positive definite because x^T A x is a sum of squared
# differences, so Cholesky applies: A = L L^T with L lower triangular, at half
# the work of a general LU and with no pivoting to arrange.
#
# THE NUMBERS TO CHECK. For this A of size n, both right-hand sides below have
# a closed form, with m = (n + 1) // 2 the middle node.
#
#   b = (1, 1, ..., 1)   gives  x_i = i (n + 1 - i) / 2
#   b = e_m              gives  column m of A^-1:
#                               x_i = i (n + 1 - m) / (n + 1)   for i <= m
#                               x_i = m (n + 1 - i) / (n + 1)   for i >= m
#
# For n = 5 those are (2.5, 4, 4.5, 4, 2.5) and (0.5, 1, 1.5, 1, 0.5). The
# first is the discrete parabola a constant load bends the grid into; the
# second is a column of the inverse, which is what a unit load at one point
# produces everywhere - so the same factorisation answers a different physical
# question with no new factorisation.
#
# A RESIDUAL IS NOT AN ERROR. The residual r = b - A x says how nearly x
# satisfies the system; the error ||x - x*|| / ||x*|| is how far x is from the
# answer x*. Scaled by what the arithmetic could have achieved,
#
#     backward error = ||r|| / (||A|| ||x||),
#
# and a stable method such as Cholesky keeps that at rounding level however
# large n is. The error is tied to it by the condition number,
#
#     error <= ||A^-1|| ||r|| / ||x*||  ~  cond(A) * backward error,
#
# and for this A the extreme eigenvalues are known, 2 - 2 cos(k pi/(n+1)) for
# k = 1 and k = n, so cond(A) is exact and grows like 0.4 (n + 1)^2. So the
# error grows with n while the backward error does not - the configs show
# both. `relresidual` divides ||r|| by ||b|| instead of ||A|| ||x||, and here
# x grows like n^2 while b stays a vector of ones, so it grows with n too
# without the solve being any worse.
#
# THE RANK MARKER IS NOT A SIZE. `math.linalg` writes its signatures as
#
#     def relresidual(a: sparsematrix[float, 1, 1], x: vector[float, 1],
#                     b: vector[float, 1]) -> float
#
# and the 1s there are a RANK MARKER, not a length: collection assignment
# compatibility in BUCHAR is rank-based, because an extent is runtime state. So
# `vector[float, 1]` in a parameter reads as "some rank-1 vector of float", and
# the real length is `b.dimensions(0)`. The two functions below are written the
# same way, which is why `cholesky_factor` can be applied to a matrix of any
# size without being told one - including a size read from a file. A reader
# who takes the 1 for a length will think this library only handles
# one-element vectors.
#
# WHY THE MATRIX IS ASSEMBLED SPARSE AND THEN DENSIFIED. A second-difference
# operator has three entries per row however large it is, so `sparsearray` is
# how it is naturally written - one loop, no zeros. This file then solves it
# densely, so `to_dense` materialises those entries into full storage, which is
# only sensible while n is small: at n = 500 the dense copy holds 250000
# numbers for 1498 non-zeros, and the factorisation costs n^3/6 multiply-adds
# for a matrix a sparse solver would finish in O(n). `04_sparse_laplacian_cg`
# solves the same operator in two dimensions and never densifies it; that is
# the crossover this pair of examples marks.
#
# THE CONFIGS AND THE FIGURES. `configs/` holds one number, the size n, with
# an explanation in `#` lines. `tests/examples/check_examples.py` runs the
# executable once per config, from this directory, as
#
#     main.exe configs/<name>.txt results/<name>.solution.txt results/<name>
#
# The second argument receives the two solutions beside their closed forms; the
# third is a prefix for four figures - each solution against its closed form,
# and the error and the residual of both, component by component, each scaled
# by its own solution's size so the two right-hand sides can share an axis.
# They are drawn in units of their own decade, because at 1e-15 a tick label
# with six decimals would read 0 everywhere.

import math.linalg;
import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# A = L L^T, L lower triangular, computed a row at a time: each entry is its
# own matrix entry minus the dot product of the two partial rows above it. The
# diagonal takes a square root, which is where positive definiteness is needed
# and where its absence would show up as a square root of a negative number.
def cholesky_factor(a: matrix[float, 1, 1]) -> matrix[float, 1, 1]:
    let n: int = a.dimensions(0);
    var factor: matrix[float, n, n] = zeros_matrix(n, n);

    for i in range(n):
        for j in range(i + 1):
            var total: float = a[i, j];
            for k in range(j):
                total = total - factor[i, k] * factor[j, k];
            ::
            if i == j:
                factor[i, j] = sqrt(total);
            else:
                factor[i, j] = total / factor[j, j];
            ::
        ::
    ::

    return factor;
::

# L y = b forwards, then L^T x = y backwards. This is the half of the work that
# depends on b, and the reason a factorisation is worth keeping: it is O(n^2)
# against the factorisation's O(n^3).
def solve_with_factor(factor: matrix[float, 1, 1],
                      b: vector[float, 1]) -> vector[float, 1]:
    let n: int = b.dimensions(0);
    var y: vector[float, n] = zeros(n);
    var x: vector[float, n] = zeros(n);

    for i in range(n):
        var total: float = b[i];
        for k in range(i):
            total = total - factor[i, k] * y[k];
        ::
        y[i] = total / factor[i, i];
    ::

    for step in range(n):
        let i: int = n - 1 - step;
        var total: float = y[i];
        for k in range(i + 1, n):
            total = total - factor[k, i] * x[k];
        ::
        x[i] = total / factor[i, i];
    ::

    return x;
::

# The node a table row shows: every node for a small system, and otherwise
# the ends, the quarters and the middle.
def shown_node(row: int, n: int) -> int:
    if n <= 9:
        return row;
    ::
    let quarters: vector[int, 5] = [0, (n - 1) // 4, (n - 1) // 2,
                                    (3 * (n - 1)) // 4, n - 1];
    return quarters[row];
::

# One solution, measured four ways: against its closed form node by node, by
# `relresidual`, by the backward error, and against the bound that ties the
# error to the residual. `lambda_min` and `lambda_max` are the extreme
# eigenvalues of A, so ||A|| = lambda_max and ||A^-1|| = 1 / lambda_min.
def report(title: string, a: sparsematrix[float, 1, 1], x: vector[float, 1],
           exact: vector[float, 1], b: vector[float, 1],
           lambda_min: float, lambda_max: float) -> void:
    let n: int = x.dimensions(0);
    print(title);
    print("  " + fmt_right("i", 6) + fmt_right("computed", 20)
          + fmt_right("exact", 20) + fmt_right("error", 12));
    print("  " + fmt_repeat("-", 58));
    var rows: int = n;
    if n > 9:
        rows = 5;
    ::
    for row in range(rows):
        let i: int = shown_node(row, n);
        print("  " + fmt_right(str(i + 1), 6)
              + fmt_right(fmt_fixed(x[i], 12), 20)
              + fmt_right(fmt_fixed(exact[i], 12), 20)
              + fmt_right(fmt_sci(x[i] - exact[i], 2), 12));
    ::
    if n > 9:
        print("  rows at i = 1, n/4, n/2, 3n/4, n of " + str(n));
    ::
    let r_norm: float = norm(residual(a, x, b));
    let backward: float = r_norm / (lambda_max * norm(x));
    let relerr: float = norm(x - exact) / norm(exact);
    let bound: float = r_norm / (lambda_min * norm(exact));
    measure("relresidual", "||r|| / ||b||", relresidual(a, x, b),
            "what math.linalg reports");
    measure("backward", "||r|| / (||A|| ||x||)", backward,
            "rounding level: stable");
    measure("error", "||x - x*|| / ||x*||", relerr, "against the closed form");
    var verdict: string = "error <= bound: holds";
    if relerr > bound:
        verdict = "error <= bound: VIOLATED";
    ::
    measure("bound", "||A^-1|| ||r|| / ||x*||", bound, verdict);
::

# One measured line: a name, its formula, the value, and what it means.
def measure(name: string, formula: string, value: float,
            meaning: string) -> void:
    print("  " + fmt_left(name, 13) + fmt_left(formula, 25)
          + fmt_right(fmt_sci(value, 2), 10) + "   " + meaning);
::

# The run-time setting: the size of the system.
var settings: vector[float, 1] = [5.0];
var settings_from: string = "compiled-in defaults (no config given)";
if argc() >= 1:
    var read: vector[float, 1];
    let r := loadtxt(argv(1), ref read);
    if (r == io_success) and (read.dimensions(0) == 1) and (read[0] >= 2.):
        settings = read;
        settings_from = argv(1);
    else:
        settings_from = "could not read " + argv(1) + " - using the defaults";
    ::
::
let size: int = int(settings[0]);
let middle: int = (size + 1) // 2;

# Three entries a row: the diagonal, and the two neighbours that make it a
# second difference.
var build: sparsearray[float, size, size];
for i in range(size):
    build.add(i, i, 2.0);
    if i > 0:
        build.add(i, i - 1, -1.0);
        build.add(i - 1, i, -1.0);
    ::
::
let a: sparsematrix[float, size, size] = sparsematrix[float, size, size](build);

# The eigenvalues of this A are 2 - 2 cos(k pi / (n + 1)), k = 1..n, so its
# norm, its inverse's norm and its condition number are known exactly rather
# than estimated.
let angle: float = pi / float(size + 1);
let lambda_min: float = 2. - 2. * cos(angle);
let lambda_max: float = 2. - 2. * cos(float(size) * angle);
let condition: float = lambda_max / lambda_min;

print("Example 03 - a dense Cholesky solve, measured rather than trusted");
print(fmt_repeat("=", 72));
print("");

print("The problem");
print("  A x = b,  A = tridiag(-1, 2, -1), n by n     "
      + "symmetric positive definite");
print("  b = ones   x_i = i (n + 1 - i) / 2           the discrete parabola");
print("  b = e_m    x = column m of A^-1              a unit load at node m");
print("  r = b - A x, the residual;  x* = the closed form");
print("");

print("Run settings");
print("  read from        " + settings_from);
print("  size n           " + str(size) + "   (middle node m = " + str(middle)
      + ")");
print("  stored entries   " + str(a.nnz) + " of " + str(size * size)
      + " in sparse storage, 3n - 2");
print("  cond(A)          " + fmt_sci(condition, 2)
      + "   closed form, grows like 0.4 (n + 1)^2");
print("");

var dense: matrix[float, size, size] = to_dense(a);
let factor: matrix[float, size, size] = cholesky_factor(dense);

# det(A) = det(L)^2 = product of the squared diagonal, which for this matrix is
# n + 1 exactly - a check on the factorisation that costs one loop.
var determinant: float = 1.0;
for i in range(size):
    determinant = determinant * factor[i, i] * factor[i, i];
::
print("Factorisation  A = L L^T, one for both right-hand sides");
print("  det(A) = prod L_ii^2 = " + fmt_fixed(determinant, 12)
      + "   expected n + 1 = " + str(size + 1));
print("");

var uniform: vector[float, size] = ones(size);
var x: vector[float, size] = solve_with_factor(factor, uniform);
var x_exact: vector[float, size];
for i in range(size):
    x_exact[i] = float(i + 1) * float(size - i) / 2.0;
::

# The same factor, a different right-hand side: a unit load at the middle grid
# point, whose answer is column m of the inverse.
var point_load: vector[float, size] = zeros(size);
point_load[middle - 1] = 1.0;
var influence: vector[float, size] = solve_with_factor(factor, point_load);
var influence_exact: vector[float, size];
for i in range(size):
    let node: int = i + 1;
    if node <= middle:
        influence_exact[i] = float(node * (size + 1 - middle))
                             / float(size + 1);
    else:
        influence_exact[i] = float(middle * (size + 1 - node))
                             / float(size + 1);
    ::
::

# `relresidual` measures ||b - A x|| / ||b|| with the sparse operator, which is
# the operator that was actually posed - not the dense copy the solve used, and
# not the factor. A solver that reported success while returning nonsense would
# be caught here and nowhere earlier.
report("b = ones", a, x, x_exact, uniform, lambda_min, lambda_max);
print("");
report("b = e_" + str(middle) + ", a unit load at the middle node", a,
       influence, influence_exact, point_load, lambda_min, lambda_max);

# THE SOLUTION FILE: one row per node - i, then the computed solution and its
# closed form for b = ones, then the same pair for b = e_m.
if argc() >= 2:
    var solution: matrix[float, size, 5];
    for i in range(size):
        solution[i, 0] = float(i + 1);
        solution[i, 1] = x[i];
        solution[i, 2] = x_exact[i];
        solution[i, 3] = influence[i];
        solution[i, 4] = influence_exact[i];
    ::
    let written := savetxt(argv(2), solution, "whitespace", 17);
    print("");
    print("Files");
    if written == io_success:
        print("  " + fmt_left(argv(2), 54) + "both solutions, exact");
    else:
        print("  could not write " + argv(2));
    ::
::

# ------------------------------------------------------------- the figures

# The node numbers as a vector, for the x axis.
def node_axis(n: int) -> vector[float, 1]:
    var nodes: vector[float, n];
    for i in range(n):
        nodes[i] = float(i + 1);
    ::
    return nodes;
::

# Every `stride`-th node, the last one included, so a large system is drawn
# with a readable number of markers.
def every(values: vector[float, 1], stride: int) -> vector[float, 1]:
    let n: int = values.dimensions(0);
    var count: int = (n - 1) // stride + 1;
    if (n - 1) % stride != 0:
        count = count + 1;
    ::
    var kept: vector[float, count];
    for j in range(count):
        kept[j] = values[min(j * stride, n - 1)];
    ::
    return kept;
::

def max_abs(v: vector[float, 1]) -> float:
    var largest: float = 0.;
    for i in range(v.dimensions(0)):
        largest = max(largest, abs(v[i]));
    ::
    return largest;
::

# The power of ten a set of tiny numbers is drawn in units of.
def decade_of(v: vector[float, 1], w: vector[float, 1]) -> float:
    var worst: float = 0.;
    for i in range(v.dimensions(0)):
        worst = max(worst, max(abs(v[i]), abs(w[i])));
    ::
    if worst > 0.:
        return 10. ^ floor(log10(worst));
    ::
    return 1.;
::

# A computed solution with markers against its closed form as a dashed line.
def solution_figure(title: string, x: vector[float, 1],
                    exact_t: vector[float, 1], exact_y: vector[float, 1],
                    stride: int, path: string) -> canvas_status:
    let n: int = x.dimensions(0);
    var label: string = "computed, " + str(n) + " nodes";
    if stride > 1:
        label = "computed, 1 node in " + str(stride);
    ::
    var p: plot = plot_new(plot_options(
        width = 720., height = 440., title = title,
        xlabel = "node i", ylabel = "x_i",
        xmin = 0., xmax = float(n + 1),
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, every(node_axis(n), stride), every(x, stride),
             curve_style(colour = "#3b6ea5", width = 1.5, marker = 3.5),
             label);
    plot_add(ref p, exact_t, exact_y,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
             "closed form");
    return plot_write_svg(p, path);
::

# Two component-wise quantities of one kind - the errors, or the residuals -
# for both right-hand sides, in units of their shared decade.
def component_figure(title: string, ylabel: string, first: vector[float, 1],
                     second: vector[float, 1], second_label: string,
                     stride: int, path: string) -> canvas_status:
    let n: int = first.dimensions(0);
    let scale: float = decade_of(first, second);
    # The y range is the data's with headroom above it, so the legend at the
    # top right does not sit on the curves.
    var lo: float = 0.;
    var hi: float = 0.;
    for i in range(n):
        lo = min(lo, min(first[i], second[i]) / scale);
        hi = max(hi, max(first[i], second[i]) / scale);
    ::
    if hi - lo <= 0.:
        hi = lo + 1.;
    ::
    var p: plot = plot_new(plot_options(
        width = 720., height = 340., title = title,
        xlabel = "node i", ylabel = ylabel + " / " + fmt_sci(scale, 0),
        xmin = 0., xmax = float(n + 1),
        ymin = lo - 0.05 * (hi - lo), ymax = hi + 0.45 * (hi - lo),
        copyright = figure_copyright, licence = figure_licence));
    var s: string = "";
    if stride > 1:
        s = ", 1 node in " + str(stride);
    ::
    plot_add(ref p, every(node_axis(n), stride), every(first / scale, stride),
             curve_style(colour = "#3b6ea5", width = 1.2, marker = 3.),
             "b = ones" + s);
    plot_add(ref p, every(node_axis(n), stride), every(second / scale, stride),
             curve_style(colour = "#2e8b57", width = 1.2, marker = 3.),
             second_label + s);
    return plot_write_svg(p, path);
::

if argc() >= 3:
    let stem: string = argv(3);
    var stride: int = 1;
    if size > 60:
        stride = (size + 49) // 50;
    ::

    # The closed forms on a fine grid of the continuous node coordinate t:
    # the parabola t (n + 1 - t) / 2, and the influence line, which is
    # exactly piecewise linear and so needs only its three corners.
    let fine: int = 201;
    var ts: vector[float, fine];
    var ps: vector[float, fine];
    for j in range(fine):
        ts[j] = float(size + 1) * float(j) / float(fine - 1);
        ps[j] = ts[j] * (float(size + 1) - ts[j]) / 2.;
    ::
    var corner_t: vector[float, 3] = [0., float(middle), float(size + 1)];
    var corner_y: vector[float, 3] =
        [0., float(middle * (size + 1 - middle)) / float(size + 1), 0.];

    let s1: canvas_status = solution_figure(
        "b = ones:  x_i = i (n + 1 - i) / 2,  n = " + str(size),
        x, ts, ps, stride, stem + ".solution.svg");
    let s2: canvas_status = solution_figure(
        "b = e_" + str(middle) + ":  column " + str(middle) + " of A^-1",
        influence, corner_t, corner_y, stride, stem + ".influence.svg");
    # The two right-hand sides give solutions hundreds of times apart in size
    # at large n, so each is measured against its own scale: the error
    # against the largest |x*_i|, the residual against ||A|| times the
    # largest |x_i| - which is what rounding in A x could have left behind.
    let s3: canvas_status = component_figure(
        "error per component,  (x - x*) / max |x*|", "relative error",
        (x - x_exact) / max_abs(x_exact),
        (influence - influence_exact) / max_abs(influence_exact),
        "b = e_" + str(middle), stride, stem + ".error.svg");
    let s4: canvas_status = component_figure(
        "residual per component,  (b - A x) / (||A|| max |x|)",
        "scaled residual",
        residual(a, x, uniform) / (lambda_max * max_abs(x)),
        residual(a, influence, point_load)
            / (lambda_max * max_abs(influence)),
        "b = e_" + str(middle), stride, stem + ".residual.svg");

    if plot_ok(s1) and plot_ok(s2) and plot_ok(s3) and plot_ok(s4):
        print("  " + fmt_left(stem + ".solution.svg", 54)
              + "b = ones against exact");
        print("  " + fmt_left(stem + ".influence.svg", 54)
              + "b = e_m against exact");
        print("  " + fmt_left(stem + ".error.svg", 54) + "the error per node");
        print("  " + fmt_left(stem + ".residual.svg", 54)
              + "the residual per node");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 03 - a dense Cholesky solve, measured rather than trusted
#   ========================================================================
#
#   The problem
#     A x = b,  A = tridiag(-1, 2, -1), n by n     symmetric positive definite
#     b = ones   x_i = i (n + 1 - i) / 2           the discrete parabola
#     b = e_m    x = column m of A^-1              a unit load at node m
#     r = b - A x, the residual;  x* = the closed form
#
#   Run settings
#     read from        compiled-in defaults (no config given)
#     size n           5   (middle node m = 3)
#     stored entries   13 of 25 in sparse storage, 3n - 2
#     cond(A)          1.39e+01   closed form, grows like 0.4 (n + 1)^2
#
#   Factorisation  A = L L^T, one for both right-hand sides
#     det(A) = prod L_ii^2 = 6.000000000000   expected n + 1 = 6
#
#   b = ones
#          i            computed               exact       error
#     ----------------------------------------------------------
#          1      2.500000000000      2.500000000000    0.00e+00
#          2      4.000000000000      4.000000000000    8.88e-16
#          3      4.500000000000      4.500000000000    0.00e+00
#          4      4.000000000000      4.000000000000   -8.88e-16
#          5      2.500000000000      2.500000000000   -8.88e-16
#     relresidual  ||r|| / ||b||              1.05e-15   what math.linalg reports
#     backward     ||r|| / (||A|| ||x||)      7.82e-17   rounding level: stable
#     error        ||x - x*|| / ||x*||        1.91e-16   against the closed form
#     bound        ||A^-1|| ||r|| / ||x*||    1.09e-15   error <= bound: holds
#
#   b = e_3, a unit load at the middle node
#          i            computed               exact       error
#     ----------------------------------------------------------
#          1      0.500000000000      0.500000000000    1.11e-16
#          2      1.000000000000      1.000000000000    4.44e-16
#          3      1.500000000000      1.500000000000    2.22e-16
#          4      1.000000000000      1.000000000000    0.00e+00
#          5      0.500000000000      0.500000000000   -1.11e-16
#     relresidual  ||r|| / ||b||              7.45e-16   what math.linalg reports
#     backward     ||r|| / (||A|| ||x||)      9.16e-17   rounding level: stable
#     error        ||x - x*|| / ||x*||        2.39e-16   against the closed form
#     bound        ||A^-1|| ||r|| / ||x*||    1.28e-15   error <= bound: holds
#
# Both solutions are the closed forms to every digit printed: i(6-i)/2 is 2.5,
# 4, 4.5, 4, 2.5, and column 3 of the inverse is 0.5, 1, 1.5, 1, 0.5 -
# symmetric, because A is, and peaked under the load. The errors are one or
# two units in the last place, and the determinant is 6 = n + 1, which holds
# for a second-difference matrix of any size and is the cheapest check there
# is that the factorisation is the right one.
#
# READ THE FOUR MEASUREMENTS AS A CHAIN. The backward error, around 1e-16, is
# the solve's own quality: x satisfies a system within rounding of the one
# posed. The bound multiplies that by cond(A) - here 14 - and says how large
# the error could be; the error against the closed form, 2e-16, is well
# inside it. At n = 5 all four numbers sit at the rounding floor. The configs
# pull them apart: at n = 500 the backward error is still 5e-17 while cond(A)
# is 1e5, the error is 2e-13 and the bound 5e-12 - and `relresidual`, divided
# by ||b|| rather than by ||A|| ||x||, reads 4e-12, larger than the error it
# is so often taken for. The figures show the same thing per node: the scaled
# residual is noise of size 1e-16 at every n, while the error is a smooth
# curve that grows with n.
#
# `relresidual` is still the check that generalises - it needs only the
# operator, while the error needs an answer known in advance, which only a
# system with a closed form supplies.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds one number, the size n. The second argument names the
table to write - both solutions beside their closed forms - and the third the
prefix the figures are named from. With no arguments the program solves the
5 by 5 system and writes no files. The baseline run prints:

```text
Example 03 - a dense Cholesky solve, measured rather than trusted
========================================================================

The problem
  A x = b,  A = tridiag(-1, 2, -1), n by n     symmetric positive definite
  b = ones   x_i = i (n + 1 - i) / 2           the discrete parabola
  b = e_m    x = column m of A^-1              a unit load at node m
  r = b - A x, the residual;  x* = the closed form

Run settings
  read from        configs/config_001_baseline.txt
  size n           5   (middle node m = 3)
  stored entries   13 of 25 in sparse storage, 3n - 2
  cond(A)          1.39e+01   closed form, grows like 0.4 (n + 1)^2

Factorisation  A = L L^T, one for both right-hand sides
  det(A) = prod L_ii^2 = 6.000000000000   expected n + 1 = 6

b = ones
       i            computed               exact       error
  ----------------------------------------------------------
       1      2.500000000000      2.500000000000    0.00e+00
       2      4.000000000000      4.000000000000    8.88e-16
       3      4.500000000000      4.500000000000    0.00e+00
       4      4.000000000000      4.000000000000   -8.88e-16
       5      2.500000000000      2.500000000000   -8.88e-16
  relresidual  ||r|| / ||b||              1.05e-15   what math.linalg reports
  backward     ||r|| / (||A|| ||x||)      7.82e-17   rounding level: stable
  error        ||x - x*|| / ||x*||        1.91e-16   against the closed form
  bound        ||A^-1|| ||r|| / ||x*||    1.09e-15   error <= bound: holds

b = e_3, a unit load at the middle node
       i            computed               exact       error
  ----------------------------------------------------------
       1      0.500000000000      0.500000000000    1.11e-16
       2      1.000000000000      1.000000000000    4.44e-16
       3      1.500000000000      1.500000000000    2.22e-16
       4      1.000000000000      1.000000000000    0.00e+00
       5      0.500000000000      0.500000000000   -1.11e-16
  relresidual  ||r|| / ||b||              7.45e-16   what math.linalg reports
  backward     ||r|| / (||A|| ||x||)      9.16e-17   rounding level: stable
  error        ||x - x*|| / ||x*||        2.39e-16   against the closed form
  bound        ||A^-1|| ||r|| / ||x*||    1.28e-15   error <= bound: holds

Files
  results/config_001_baseline.solution.txt              both solutions, exact
  results/config_001_baseline.solution.svg              b = ones against exact
  results/config_001_baseline.influence.svg             b = e_m against exact
  results/config_001_baseline.error.svg                 the error per node
  results/config_001_baseline.residual.svg              the residual per node
```

Both solutions are the closed forms to every digit printed, and the errors are
one or two units in the last place. The determinant is 6 = n + 1, which holds for
a second-difference matrix of any size and is the cheapest check there is that
the factorisation is the right one. At n = 5 all four measurements sit at the
rounding floor, because `cond(A)` is only 14.

## Results

![The solution for b = ones against its closed form, the discrete parabola, n = 5.](../../../../../examples/buchar/math/03_dense_solve/results/config_001_baseline.solution.svg)

*Figure 1.* The solution for b = ones against its closed form, the discrete parabola, n = 5.

![The solution for a unit load at the middle node against its closed form: column 3 of the inverse, symmetric and peaked under the load.](../../../../../examples/buchar/math/03_dense_solve/results/config_001_baseline.influence.svg)

*Figure 2.* The solution for a unit load at the middle node against its closed form: column 3 of the inverse, symmetric and peaked under the load.

## Larger systems

The other two settings files pull the four measurements apart. For b = ones:

| n | cond(A) | relresidual | backward | error | bound |
| --- | --- | --- | --- | --- | --- |
| 5 | 1.4e+01 | 1.05e-15 | 7.8e-17 | 1.9e-16 | 1.1e-15 |
| 50 | 1.05e+03 | 4.25e-14 | 4.4e-17 | 4.3e-15 | 4.7e-14 |
| 500 | 1.02e+05 | 4.44e-12 | 4.8e-17 | 1.7e-13 | 4.9e-12 |

The backward error stays at rounding level: the solve is as good as a double
allows at every size. The condition number grows ten-thousandfold, and the error
grows with it, always under its bound. `relresidual` grows too, only because the
solution grows like `n^2` while `b` stays a vector of ones - at n = 500 it is
larger than the error it is so often taken for. It is still the check that
generalises: it needs only the operator, while the error needs an answer known
in advance.

![The residual per node at n = 500, scaled by its solution's size: noise at rounding level, every 10th node drawn.](../../../../../examples/buchar/math/03_dense_solve/results/config_003_size_500.residual.svg)

*Figure 3.* The residual per node at n = 500, scaled by its solution's size: noise at rounding level, every 10th node drawn.

![The error per node at n = 500, scaled likewise: a smooth curve, a thousand times the n = 5 error and still a good answer.](../../../../../examples/buchar/math/03_dense_solve/results/config_003_size_500.error.svg)

*Figure 4.* The error per node at n = 500, scaled likewise: a smooth curve, a thousand times the n = 5 error and still a good answer.

At n = 500 dense storage stops being sensible: 250,000 stored numbers for 1,498
non-zeros, and `n^3/6` multiply-adds for a matrix a sparse solver finishes in
O(n). [Sparse assembly and conjugate gradients](04_sparse_laplacian_cg.md)
solves the same operator in two dimensions and never makes it dense.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
