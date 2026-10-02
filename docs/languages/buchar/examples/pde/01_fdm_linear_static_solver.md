<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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

```buchar
# The model, read while the program is compiled.
#
# Everything here shapes the discretisation, so it must be known before the
# program exists: the equation is differentiated and the stencil is worked out
# at compile time. Numbers that only scale the arithmetic - how many points, the
# parameter value - are not here; they live in `fdm_run.txt`, which the program
# reads when it runs and writes for you the first time.
#
# THE PROBLEM. A steady linear equation on [0, 1] with fixed ends:
#
#     a u'' + u - 1 + f(x) = 0,     u(0) = u(1) = 0
#
# f is manufactured so the answer is known: choosing u = x/2 - x^2/2 and putting
# it back into the equation gives f = a + 1 - x/2 + x^2/2, and the program can
# then print the error rather than a picture.

module config;

# The scheme order. 2 is the three-point window, 4 the five-point one; a
# near-boundary point gets a one-sided window of the same width. This is a
# compile-time value because the stencil derived from it is.
expr scheme_order = 4;

# The exact solution and the source term it implies. Written once, used twice -
# once by the equation below and once by the program to measure its own error.
expr exact(x)       = 0.5*x - 0.5*x*x;
expr source(x, a)   = a + 1. - 0.5*x + 0.5*x*x;

# The equation, as a residual that must vanish. `uu`, `du` and `d2u` are the
# placeholders `pde.fdm` recognises - the value, the first derivative and the
# second. Nothing else in this file is a name the module knows. The operator is
# kept apart from the source only so the program can print the equation the way
# it is written here, with f(x) as a name rather than expanded.
expr operator(uu, du, d2u, a)       = a*d2u + uu - 1.;
expr equation(uu, du, d2u, x, a)    = operator(uu, du, d2u, a) + source(x, a);

# THE TWO ENDS, AND THEY ARE DIFFERENT ON PURPOSE. The left end fixes the value
# (Dirichlet); the right end fixes the SLOPE (Neumann), which a finite-difference
# code can only do if it has an accurate one-sided derivative there. Both are
# taken from the same exact solution, so the two conditions are consistent:
# u(0) = 0, and u'(x) = 0.5 - x gives u'(1) = -0.5.
expr left_value  = 0.;
expr right_slope = -0.5;
```

Numbers that only scale the arithmetic - the grid points and the parameter
`a` - come from a settings file at run time, so a directory of settings files is
a directory of computations from one build. Structural choices such as the
scheme order cannot be run-time data; numerical controls and coefficients can.

## The program

```buchar
# A linear boundary-value problem solved by finite differences, where the
# compiler works out the discretisation and the program only does arithmetic.
#
#     a u'' + u - 1 + f(x) = 0 on [0, 1],   u(0) = 0,  u'(1) = -1/2
#
# Demonstrates: `pde.fdm`, a `derive` recipe replayed across a module boundary,
# a model written once and differentiated by the compiler, stencil weights
# derived rather than tabulated, a Dirichlet and a Neumann boundary condition
# built by the same mechanism as the equation, and a two-file configuration -
# `config.bu` read while compiling, a settings file named on the command line
# read when running.
#
# THE TWO ENDS ARE DIFFERENT KINDS OF CONDITION on purpose. The left fixes the
# value, the right fixes the slope. A Neumann condition is the one a
# finite-difference code most often gets wrong, because it needs an accurate
# derivative AT the boundary, where no centred window fits. Here the one-sided
# window is derived like any other and the condition is imposed to the scheme's
# full order - and in this file it is one call, `fdm_neumann`, sitting beside
# `fdm_dirichlet` in the same switch.
#
# WHAT IS NOT IN THIS FILE. No stencil. No matrix row. No derivative. The
# equation is written once, in `config.bu`, in the form a physicist would write
# it on paper; `fdm_model` turns it into the residual and its three partial
# derivatives, and `pde.fdm` combines those with the window weights to build
# each row. Change `scheme_order` from 2 to 4 in `config.bu` and every weight
# in the program changes, including the one-sided windows next to the
# boundaries - and nothing in this file is touched.
#
# THE SETTINGS FILE, AND WHY ONE BUILD SERVES MANY RUNS. The run-time numbers
# come from a text file named on the command line, or from `fdm_run.txt` when no
# name is given:
#
#     solver.exe               reads fdm_run.txt
#     solver.exe coarse.txt    reads coarse.txt
#
# A file that is not there yet is written with the defaults below, one number
# per row, so starting a new case is choosing a new name and editing what the
# run leaves behind. None of it is compiled, so a directory of settings files is
# a directory of computations from a single build. (The rows are bare numbers
# because BUCHAR writes numbers to text files, not strings.)
#
# THE CONFIG SET. `configs/` holds one settings file per thing this example is
# meant to show, each carrying its own explanation in `#` lines that `loadtxt`
# skips. `tests/examples/check_examples.py` runs the built executable once per
# config, from this directory, as
#
#     main.exe configs/<name>.txt results/<name>.solution.txt
#
# and keeps both what the program wrote and what it printed under `results/`,
# which is part of the example and is tracked. So every answer below is there to
# read without building anything, and a re-run has to reproduce it byte for
# byte.
#
#     row 0   grid points
#     row 1   the parameter a
#
# THE NUMBER TO CHECK. The source term is manufactured from the exact solution
# u = x/2 - x^2/2, so the printed error is the discretisation error and nothing
# else. That solution is a quadratic, and both schemes here are exact for
# quadratics, so the error is at rounding level rather than merely small - which
# is a sharper check than a tolerance would be.

import pde.fdm;
import math.sparse;
import io.plot.listplot;
import io.text.format;
import config;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# The model in the one form `pde.fdm` asks for: the residual and its three
# partial derivatives, as a listing the compiler fills in. This is the only
# place the two files meet, and it is the whole of the plumbing.
expr model_terms(uu, du, d2u, x, a) =
    fdm_model(equation(uu, du, d2u, x, a));

# The same four numbers behind a `def`, so the interior equation and the two
# boundary conditions are all callable the same way and the loop below can
# choose between them. A listing materialises where it is declared, which is
# what this wrapper is for.
def interior(uu: float, du: float, d2u: float, x: float,
             a: float) -> vector[float, 1]:
    var t: vector[float, 4] = model_terms(uu, du, d2u, x, a);
    return t;
::

# One line of the "derived" block: a name, what the compiler produced for it,
# and what it is for. The middle column is text the compiler rendered with
# `@text` while compiling; the program only pads it.
def derived(name: string, value: string, meaning: string) -> void:
    print("  " + fmt_left(name, 12) + fmt_left(value, 42) + meaning);
::

# The run-time settings, seeded on a first run and read on every later one.
var settings: vector[float, 2] = [21., 1.0];
let run_file: string = fdm_settings_path("fdm_run.txt");
let loaded: bool = fdm_settings(run_file, ref settings);
let n: int = int(settings[0]);
var params: vector[float, 1] = [settings[1]];
# A compile-time constant folds into an ordinary run-time value here.
let order: int = scheme_order;

print("Example 01 - a linear boundary-value problem by finite differences");
print(fmt_repeat("=", 72));
print("");

# THE PROBLEM, AS THE COMPILER READ IT. Every right-hand side below is `@text`
# of an `expr` in `config.bu`, rendered while compiling - so what is printed is
# what was differentiated, not a comment that could disagree with it. The
# placeholders print as `u`, `ux` and `uxx` because that is what they are
# called here; `pde.fdm` knows them as `uu`, `du` and `d2u`.
print("The problem  (ux = u', uxx = u'')");
print("  " + @text(operator(u, ux, uxx, a)) + " + f(x) = 0,   0 < x < 1");
print("  f(x)       = " + @text(source(x, a)));
print("  u(0)       = " + fmt_left(@text(left_value), 24)
      + "Dirichlet: the value is fixed");
print("  u'(1)      = " + fmt_left(@text(right_slope), 24)
      + "Neumann: the slope is fixed");
print("  exact u(x) = " + fmt_left(@text(exact(x)), 24)
      + "the manufactured solution");
print("");

# WHAT THE COMPILER DERIVED. `fdm_model` differentiates the residual once per
# placeholder, and those three partial derivatives are the whole of what the
# matrix needs from the equation. The stencil weights are derivatives too - of
# the Lagrange basis of each window - and they print as exact fractions because
# the compiler derived them exactly before they were rounded to doubles.
print("What the compiler derived");
derived("dR/du", @text(@d[u](equation(u, ux, uxx, x, a))),
        "couples u_i to itself");
derived("dR/dux", @text(@d[ux](equation(u, ux, uxx, x, a))),
        "weights the u' stencil");
derived("dR/duxx", @text(@d[uxx](equation(u, ux, uxx, x, a))),
        "weights the u'' stencil");
derived("R(exact)", @text(@simplify(equation(exact(x), @d[x](exact(x)),
                                             @d[x:2](exact(x)), x, a))),
        "f(x) does manufacture u");
if order == 2:
    derived("h^2 u''", @text(fd_d2_3({-1., 0., 1.})), "centred, offsets -1..1");
    derived("h u'(1)", @text(fd_d1_3({-2., -1., 0.})),
            "one-sided, offsets -2..0");
else:
    derived("h^2 u''", @text(fd_d2_5({-2., -1., 0., 1., 2.})),
            "centred, offsets -2..2");
    derived("h u'(1)", @text(fd_d1_5({-4., -3., -2., -1., 0.})),
            "one-sided, offsets -4..0");
::
print("  matrix row i: dR/du [j = i] + dR/dux w1_j / h + dR/duxx w2_j / h^2");
print("");

print("Run settings");
if loaded:
    print("  read from      " + run_file);
else:
    print("  no settings file - wrote " + run_file + " with the defaults");
::
print("  scheme order   " + str(order));
print("  grid points    " + str(n) + "   (h = "
      + fmt_fixed(1. / float(n - 1), 5) + ")");
print("  parameter a    " + str(params[0]));
print("");

let grid: vector[float, 1] = fdm_grid(0., 1., n);
var u: vector[float, n];

# A linear equation needs exactly ONE step. Its residual is affine in u, so the
# Newton step from any starting point lands on the solution - which is the
# practical content of the claim that a matrix row is a derivative. Example 02
# writes the same three statements inside a loop and calls it Newton's method.
var slope: vector[float, n];
var curvature: vector[float, n];
var terms: matrix[float, n, 4];

let ok: bool = fdm_derivatives(order, grid, u, ref slope, ref curvature);
for i in range(n):
    # Which equation does this point carry? The interior carries the PDE, the
    # two ends carry their boundary conditions - and all three are the same kind
    # of object, a residual with its partial derivatives.
    var t: vector[float, 4];
    if i == 0:
        t = fdm_dirichlet(u[i], left_value);
    else:
        if i == n - 1:
            t = fdm_neumann(slope[i], right_slope);
        else:
            t = interior(u[i], slope[i], curvature[i], grid[i], params[0]);
        ::
    ::
    terms[i, 0] = t[0];
    terms[i, 1] = t[1];
    terms[i, 2] = t[2];
    terms[i, 3] = t[3];
::
let ctl: fdm_control = fdm_control(max_iterations=1, min_step=0., damping=1.0,
                                   tolerance=1.e-14, solver_iterations=5000);
let report: fdm_report = fdm_step(order, grid, terms, ref u, ctl);

# The error against the closed form the source term was built from.
var exact_u: vector[float, n];
var worst: float = 0.;
for i in range(n):
    exact_u[i] = 0.5*grid[i] - 0.5*grid[i]*grid[i];
    worst = max(worst, abs(u[i] - exact_u[i]));
::

if report.status == ns_success:
    print("Solution  (one linear solve)");
else:
    print("Solution  (the linear solve FAILED)");
::
print("  " + fmt_right("x", 8) + fmt_right("computed", 14)
      + fmt_right("exact", 14) + fmt_right("error", 12));
print("  " + fmt_repeat("-", 48));
for k in range(5):
    let i: int = k * ((n - 1) // 4);
    print("  " + fmt_right(fmt_fixed(grid[i], 4), 8)
          + fmt_right(fmt_fixed(u[i], 8), 14)
          + fmt_right(fmt_fixed(exact_u[i], 8), 14)
          + fmt_right(fmt_sci(u[i] - exact_u[i], 2), 12));
::
print("  largest |error| over the grid: " + fmt_sci(worst, 3));

# THE SOLUTION FILE. A second command-line argument names a file to write the
# solution into, one row per grid point. `savetxt` writes one value type for
# the whole array, so the numeric block stays numeric and carries no header of
# its own; the columns are named on standard output instead, which is what the
# checker captures beside the file.
if argc() >= 2:
    var solution: matrix[float, n, 4];
    for i in range(n):
        solution[i, 0] = grid[i];
        solution[i, 1] = u[i];
        solution[i, 2] = exact_u[i];
        solution[i, 3] = u[i] - exact_u[i];
    ::
    let written := savetxt(argv(2), solution, "whitespace", 12);
    print("");
    print("Files");
    if written == io_success:
        print("  " + fmt_left(argv(2), 54) + "x, computed, exact, error");
    else:
        print("  could not write " + argv(2));
    ::
::

# THE FIGURES. A third argument is a prefix every figure is named from. The
# computed solution is drawn with a marker at each grid point, because those are
# the only places it exists; the exact solution is a dashed line sampled far
# more finely, because it exists everywhere. The error gets a figure of its own:
# at rounding level it would be invisible on the solution's scale.
if argc() >= 3:
    let stem: string = argv(3);
    let fine: int = 201;
    let xs: vector[float, 1] = fdm_grid(0., 1., fine);
    var ys: vector[float, fine];
    for i in range(fine):
        ys[i] = 0.5*xs[i] - 0.5*xs[i]*xs[i];
    ::
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "a u'' + u - 1 + f(x) = 0,   u(0) = 0,   u'(1) = -1/2",
        xlabel = "x", ylabel = "u(x)", xmin = 0., xmax = 1.,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, grid, u,
             curve_style(colour = "#3b6ea5", width = 1.5, marker = 3.5),
             "computed, " + str(n) + " points");
    plot_add(ref p, xs, ys,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
             "exact");
    let s1: canvas_status = plot_write_svg(p, stem + ".solution.svg");

    # The error is plotted in units of its own decade. A tick label carries at
    # most six decimals, so an axis spanning 1e-14 would read 0 at every tick.
    var err_unit: float = 1.;
    if worst > 0.:
        err_unit = 10. ^ floor(log10(worst));
    ::
    var err: vector[float, n];
    for i in range(n):
        err[i] = (u[i] - exact_u[i]) / err_unit;
    ::
    var q: plot = plot_new(plot_options(
        width = 720., height = 320.,
        title = "pointwise error, computed - exact",
        xlabel = "x", ylabel = "error / " + fmt_sci(err_unit, 0),
        xmin = 0., xmax = 1., legend = false,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref q, grid, err,
             curve_style(colour = "#3b6ea5", width = 1.2, marker = 3.), "");
    let s2: canvas_status = plot_write_svg(q, stem + ".error.svg");

    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".solution.svg", 54)
              + "computed against exact");
        print("  " + fmt_left(stem + ".error.svg", 54)
              + "the pointwise error");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 01 - a linear boundary-value problem by finite differences
#   ========================================================================
#
#   The problem  (ux = u', uxx = u'')
#     a * uxx + u - 1 + f(x) = 0,   0 < x < 1
#     f(x)       = a + 1 - 0.5 * x + 0.5 * x * x
#     u(0)       = 0                       Dirichlet: the value is fixed
#     u'(1)      = -0.5                    Neumann: the slope is fixed
#     exact u(x) = 0.5 * x - 0.5 * x * x   the manufactured solution
#
#   What the compiler derived
#     dR/du       1                                         couples u_i to itself
#     dR/dux      0                                         weights the u' stencil
#     dR/duxx     a                                         weights the u'' stencil
#     R(exact)    0                                         f(x) does manufacture u
#     h^2 u''     {-1 / 12, 4 / 3, -5 / 2, 4 / 3, -1 / 12}  centred, offsets -2..2
#     h u'(1)     {1 / 4, -4 / 3, 3, -4, 25 / 12}           one-sided, offsets -4..0
#     matrix row i: dR/du [j = i] + dR/dux w1_j / h + dR/duxx w2_j / h^2
#
#   Run settings
#     no settings file - wrote fdm_run.txt with the defaults
#     scheme order   4
#     grid points    21   (h = 0.05000)
#     parameter a    1
#
#   Solution  (one linear solve)
#            x      computed         exact       error
#     ------------------------------------------------
#       0.0000    0.00000000    0.00000000    0.00e+00
#       0.2500    0.09375000    0.09375000   -5.70e-15
#       0.5000    0.12500000    0.12500000   -1.04e-14
#       0.7500    0.09375000    0.09375000   -1.31e-14
#       1.0000    0.00000000    0.00000000   -1.38e-14
#     largest |error| over the grid: 1.379e-14
#
# THE LAST POINT IS NOT PINNED. The error at x = 1 is not an exact zero because
# nothing fixes u there: the right end carries a slope, so the value is computed
# like every interior value and lands on the exact one only because the slope
# condition and the equation agree it should. That is the difference between a
# Neumann and a Dirichlet end, visible in the output.
#
# THE ERROR IS ROUNDING, NOT APPROXIMATION. The exact solution is a quadratic;
# a second-order scheme differentiates a quadratic exactly and so does a
# fourth-order one, so neither carries truncation error here and what is left
# is the arithmetic. Set `scheme_order` to 2 in `config.bu` and the error moves
# - different rounding, not a different method being worse. To see the orders
# actually separate, change `exact` to something a polynomial window cannot
# reproduce, such as `sin(3.*x)`, and refine the grid. Measured that way, the
# second-order error falls by exactly four each time the point count doubles -
# 7.8e-3, 1.9e-3, 4.8e-4, 1.2e-4 - and the fourth-order error by sixteen or
# better: 1.9e-4, 6.4e-6, 2.0e-7, 1.4e-8. That the fourth-order rate survives at
# all is the check worth understanding, because the points nearest each
# boundary cannot have a centred window and use a one-sided one instead; a
# solver that got those weights wrong would still converge, just at second
# order, and only a refinement study would show it.
#
# WHAT THE COMPILER DID. Every stencil weight in the executable was derived from
# the Lagrange basis of its window while compiling - the centred ones, the
# one-sided ones next to each boundary, and the fully one-sided one that makes
# the Neumann condition possible at all; the "derived" block prints two of them.
# The matrix row came from differentiating the residual. Neither this file nor
# `config.bu` contains a number that came from a table.
```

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

```text
Example 01 - a linear boundary-value problem by finite differences
========================================================================

The problem  (ux = u', uxx = u'')
  a * uxx + u - 1 + f(x) = 0,   0 < x < 1
  f(x)       = a + 1 - 0.5 * x + 0.5 * x * x
  u(0)       = 0                       Dirichlet: the value is fixed
  u'(1)      = -0.5                    Neumann: the slope is fixed
  exact u(x) = 0.5 * x - 0.5 * x * x   the manufactured solution

What the compiler derived
  dR/du       1                                         couples u_i to itself
  dR/dux      0                                         weights the u' stencil
  dR/duxx     a                                         weights the u'' stencil
  R(exact)    0                                         f(x) does manufacture u
  h^2 u''     {-1 / 12, 4 / 3, -5 / 2, 4 / 3, -1 / 12}  centred, offsets -2..2
  h u'(1)     {1 / 4, -4 / 3, 3, -4, 25 / 12}           one-sided, offsets -4..0
  matrix row i: dR/du [j = i] + dR/dux w1_j / h + dR/duxx w2_j / h^2

Run settings
  read from      configs/config_001_baseline.txt
  scheme order   4
  grid points    21   (h = 0.05000)
  parameter a    1

Solution  (one linear solve)
         x      computed         exact       error
  ------------------------------------------------
    0.0000    0.00000000    0.00000000    0.00e+00
    0.2500    0.09375000    0.09375000   -5.70e-15
    0.5000    0.12500000    0.12500000   -1.04e-14
    0.7500    0.09375000    0.09375000   -1.31e-14
    1.0000    0.00000000    0.00000000   -1.38e-14
  largest |error| over the grid: 1.379e-14

Files
  results/config_001_baseline.solution.txt              x, computed, exact, error
  results/config_001_baseline.solution.svg              computed against exact
  results/config_001_baseline.error.svg                 the pointwise error
```

The "derived" block shows two of the weights the compiler computed: the centred
five-point window for `u''`, and the fully one-sided window for `u'` at the right
end that makes the Neumann condition possible at all.

The error at `x = 1` is not an exact zero, because nothing fixes the value
there: the right end carries a slope, so its value is computed like every
interior value. That is the difference between a Neumann and a Dirichlet end,
visible in the output.

## Results

![The computed solution against the exact one, u = x/2 - x^2/2, on 21 points.](../../../../../examples/buchar/pde/01_fdm_linear_static_solver/results/config_001_baseline.solution.svg)

*Figure 1.* The computed solution against the exact one, u = x/2 - x^2/2, on 21 points.

![The pointwise error: rounding, about 1e-14, rather than approximation.](../../../../../examples/buchar/pde/01_fdm_linear_static_solver/results/config_001_baseline.error.svg)

*Figure 2.* The pointwise error: rounding, about 1e-14, rather than approximation.

## The other runs, and seeing the orders separate

Four times the grid does not lower the error - it drifts up, from 1.4e-14 to
1.7e-13 - and that is the right answer. There is no discretisation error left to
remove; what remains is the linear solve, and a bigger system accumulates a
little more of it. Ten times the diffusion leaves the exact solution unchanged,
because the source is manufactured from `a`, and changes only the conditioning
of the matrix. A tenth of the diffusion leaves a worse-conditioned matrix and an
error an order larger, still at the linear solve's level.

![The pointwise error on 81 points: still rounding, slightly larger than on 21.](../../../../../examples/buchar/pde/01_fdm_linear_static_solver/results/config_002_refined.error.svg)

*Figure 3.* The pointwise error on 81 points: still rounding, slightly larger than on 21.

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
