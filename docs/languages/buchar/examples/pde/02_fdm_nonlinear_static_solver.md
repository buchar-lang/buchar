<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A nonlinear boundary-value problem by Newton's method

Add a cubic term to the equation of
[the linear example](01_fdm_linear_static_solver.md) and one solve is no longer
enough: the same assembly has to run inside a Newton loop until the step stops
moving and the equation is satisfied. The compiler supplies the Jacobian nobody
wrote, and quadratic convergence in the printed table is the evidence that it is
exact.

## What it demonstrates

- `pde.fdm` on a nonlinear model, with `fdm_model` producing the Jacobian.
- A Newton loop a reader can see and change: the linear example with a `for`
  around it and a convergence test at the bottom.
- `fdm_step`, which reports the residual it assembled, and
  `fdm_step_converged`, which asks two questions at once.
- Iteration controls - damping, an iteration cap, a step threshold and a
  residual tolerance - carried by a run-time settings file.
- Every iterate drawn as a figure and as a film.

## The problem

```text
a u'' + u + b u^3 - 1 + f(x) = 0   on 0 < x < 1,   u(0) = u(1) = 0
exact u(x) = x/2 - x^2/2
```

The step solves `J du = -R`, where `J` is the derivative of the residual with
respect to every neighbouring value. `fdm_model` differentiates the residual
with respect to `u`, `u'` and `u''`, and `fdm_step` combines those with the
stencil weights by the chain rule. For this model the diagonal works out as
`-2a/h^2 + 3 b u^2 + 1`, and the `3 b u^2` in it is the entire content of
"linearise the equation".

## Two tests, not one

A small step is not a small residual. Damping shortens every step on purpose, so
a damped run can stop moving a long way from the answer.
`fdm_step_converged` therefore asks both whether the iteration has stopped
moving and whether the equation is satisfied where it stopped; setting the
residual tolerance to 0 disables the second question.

## The model and the program

```buchar
# The model, read while the program is compiled.
#
# THE PROBLEM. The same steady equation as example 01 with a cubic term added,
# which is what makes it nonlinear and Newton's method necessary:
#
#     a u'' + u + b u^3 - 1 + f(x) = 0,     u(0) = u(1) = 0
#
# f is manufactured from the same exact solution u = x/2 - x^2/2, so the printed
# error is again the discretisation error and nothing else. Putting that u back
# into the equation, and using u'' = -1, gives
#
#     f = a + 1 - u - b u^3
#
# NOTHING BELOW IS DIFFERENTIATED BY HAND. `fdm_model` takes this residual and
# produces dR/du, dR/du' and dR/du'' with it - the `3 b u^2` that a textbook
# derivation writes out for the Jacobian is worked out by the compiler.
#
# TO TRY ANOTHER MODEL, replace `nonlinearity` below. The demo notebooks this
# example is ported from use three: the cubic here, `exp(c u) - 1`, and
# `u^3/(c^2 + u^2) + c/4`. Each is one line, and the Jacobian follows.

module config;

# 2 is the three-point window, 4 the five-point one. The stencil derived from
# this is compile-time work, so this value is too.
expr scheme_order = 2;

expr cube(t)          = t^3;
expr nonlinearity(uu, b) = b*cube(uu);

expr exact(x)         = 0.5*x - 0.5*x*x;
# The source is written in terms of U = u_exact(x) so the program can print it
# in the form it was manufactured in, rather than with the quadratic expanded.
expr source_of(U, a, b) = a + 1. - U - nonlinearity(U, b);
expr source(x, a, b)  = source_of(exact(x), a, b);

# The equation, as a residual that must vanish. `uu`, `du` and `d2u` are the
# placeholders `pde.fdm` recognises. The operator is kept apart from the source
# only so the program can print the equation with f(x) as a name.
expr operator(uu, du, d2u, a, b) = a*d2u + uu + nonlinearity(uu, b) - 1.;
expr equation(uu, du, d2u, x, a, b) =
    operator(uu, du, d2u, a, b) + source(x, a, b);

expr left_value  = 0.;
expr right_value = 0.;
```

```buchar
# A nonlinear boundary-value problem solved by damped Newton iteration, where
# the compiler supplies the Jacobian.
#
#     a u'' + u + b u^3 - 1 + f(x) = 0 on [0, 1],   u(0) = u(1) = 0
#
# Demonstrates: `pde.fdm` on a nonlinear model, `fdm_model` producing a Jacobian
# nobody wrote, a Newton loop a reader can see and change, and a run-time
# settings file carrying the iteration controls.
#
# THE ONLY DIFFERENCE FROM EXAMPLE 01 is the loop. Example 01 assembles once and
# solves once, because a linear residual is affine in u and one Newton step
# lands on the answer. Add `b u^3` and the same three statements have to run
# until the step stops moving AND the equation is satisfied - so the program
# below is example 01 with a `for` around it and a convergence test at the
# bottom. The assembly, the stencil and the Jacobian are identical, and neither
# file mentions a derivative.
#
# TWO TESTS, NOT ONE. A small step is not a small residual. Damping shortens
# every step on purpose, so a damped run can stop moving a long way from the
# answer, and `config_006` does exactly that: it reports convergence with an
# error of 8.99e-3 where `config_007`, differing only in arming the residual
# tolerance, reaches 6.70e-9. `fdm_step_converged` asks both questions and
# `fdm_step` reports the residual it assembled, so neither costs a second pass.
#
# WHAT NEWTON NEEDS, AND WHERE IT COMES FROM. The step solves J dx = -R, where
# J is the derivative of the residual with respect to every neighbouring value.
# `fdm_model` differentiates the residual with respect to u, u' and u'', and
# `fdm_step` combines those three with the stencil weights by the chain rule.
# For this model the diagonal entry works out as
#
#     -2a/h^2 + 3 b u^2 + 1
#
# and the `3 b u^2` in it is the entire content of "linearise the equation".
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
#     main.exe configs/<name>.txt results/<name>.solution.txt results/<name>
#
# and keeps what the program wrote and what it printed under `results/`, which
# is part of the example and is tracked. The third argument is a prefix the
# figures are named from: every iterate against the exact solution
# (`.iterations.svg`), a film with one frame per iterate (`.film.html`), the
# error decrease (`.convergence.svg`) and the speed of convergence
# (`.rate.svg`). So every answer below is there to read - and to watch -
# without building anything, and a re-run has to reproduce it byte for byte.
#
#     row 0   grid points
#     row 1   the parameter a
#     row 2   the parameter b          - larger is more nonlinear
#     row 3   damping, 0 < d <= 1      - below 1 shortens every step
#     row 4   the Newton iteration cap
#     row 5   the convergence threshold on the mean relative step
#     row 6   the residual tolerance, 0 to disable the second test
#
# THE NUMBERS TO CHECK. The final error against the manufactured solution, and
# the step norms on the way: Newton converges quadratically near the answer, so
# the printed norms should fall by roughly their own square each time before
# they hit rounding level. A run that creeps down linearly instead is the sign
# of a Jacobian that is close but not exact - which is what this example is
# demonstrating cannot happen here, because it is not an approximation.

import pde.fdm;
import math.sparse;
import io.plot.listplot;
import io.plot.film;
import io.text.format;
import config;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# The residual and its three partial derivatives, produced from the residual.
expr model_terms(uu, du, d2u, x, a, b) =
    fdm_model(equation(uu, du, d2u, x, a, b));

# The interior equation behind a `def`, so it is callable like the boundary
# conditions and the loop can switch between them.
def interior(uu: float, du: float, d2u: float, x: float, a: float,
             b: float) -> vector[float, 1]:
    var t: vector[float, 4] = model_terms(uu, du, d2u, x, a, b);
    return t;
::

# One line of the "derived" block: a name, the text the compiler rendered for
# it while compiling, and what it is for.
def derived(name: string, value: string, meaning: string) -> void:
    print("  " + fmt_left(name, 12) + fmt_left(value, 36) + meaning);
::

# A colour between a light and a dark blue, so successive iterates darken
# towards the converged one and the eye reads the order without a legend.
def hex_byte(v: int) -> string:
    let digits: string = "0123456789abcdef";
    return string[v // 16..v // 16](digits) + string[v % 16..v % 16](digits);
::

def ramp(t: float) -> string:
    let r: int = int(round(158. + t * (8. - 158.)));
    let g: int = int(round(202. + t * (48. - 202.)));
    let b: int = int(round(225. + t * (107. - 225.)));
    return "#" + hex_byte(r) + hex_byte(g) + hex_byte(b);
::

# grid points, a, b, damping, iteration cap, step threshold, residual tolerance
var settings: vector[float, 7] = [41., 1.0, 2.1, 1.0, 40., 1.e-12, 1.e-10];
let run_file: string = fdm_settings_path("fdm_run.txt");
let loaded: bool = fdm_settings(run_file, ref settings);

# A settings file decides the vector's own length - `loadtxt` reports success
# and shrinks it - so a file written before row 6 existed leaves the default
# standing instead of trapping on an index that is not there.
var residual_tolerance: float = 1.e-10;
if settings.dimensions(0) >= 7:
    residual_tolerance = settings[6];
::
let n: int = int(settings[0]);
var params: vector[float, 2] = [settings[1], settings[2]];
let max_steps: int = int(settings[4]);
let order: int = scheme_order;

let ctl: fdm_control = fdm_control(max_iterations=1, min_step=settings[5],
                                   damping=settings[3], tolerance=1.e-14,
                                   solver_iterations=5000,
                                   max_residual=residual_tolerance);

print("Example 02 - a nonlinear boundary-value problem by Newton's method");
print(fmt_repeat("=", 72));
print("");

# THE PROBLEM, AS THE COMPILER READ IT. Each right-hand side is `@text` of an
# `expr` in `config.bu`, rendered while compiling.
print("The problem  (ux = u', uxx = u'')");
print("  " + @text(operator(u, ux, uxx, a, b)) + " + f(x) = 0,   0 < x < 1");
print("  f(x)       = " + @text(source_of(U, a, b)) + ",   U = exact u(x)");
print("  u(0)       = " + fmt_left(@text(left_value), 24) + "Dirichlet");
print("  u(1)       = " + fmt_left(@text(right_value), 24) + "Dirichlet");
print("  exact u(x) = " + fmt_left(@text(exact(x)), 24)
      + "the manufactured solution");
print("");

# WHAT THE COMPILER DERIVED. The three partial derivatives are the Jacobian's
# ingredients; `dR/du` is the one the cubic makes depend on u, which is the
# whole of what "linearise the equation" means here.
print("What the compiler derived");
derived("dR/du", @text(@d[u](equation(u, ux, uxx, x, a, b))),
        "the linearised cubic");
derived("dR/dux", @text(@d[ux](equation(u, ux, uxx, x, a, b))),
        "weights the u' stencil");
derived("dR/duxx", @text(@d[uxx](equation(u, ux, uxx, x, a, b))),
        "weights the u'' stencil");
derived("R(exact)", @text(@simplify(equation(exact(x), @d[x](exact(x)),
                                             @d[x:2](exact(x)), x, a, b))),
        "f(x) does manufacture u");
if order == 2:
    derived("h^2 u''", @text(fd_d2_3({-1., 0., 1.})), "centred, offsets -1..1");
else:
    derived("h^2 u''", @text(fd_d2_5({-2., -1., 0., 1., 2.})),
            "centred, offsets -2..2");
::
print("  Newton step:  J du = -R,  J_ij = dR/du [j = i] + dR/duxx w2_j / h^2");
print("");

print("Run settings");
if loaded:
    print("  read from      " + run_file);
else:
    print("  no settings file - wrote " + run_file + " with the defaults");
::
print("  scheme order   " + str(order));
print("  grid points    " + str(n));
print("  parameters     a = " + str(params[0]) + ",  b = " + str(params[1]));
print("  damping        " + str(ctl.damping)
      + "   (1 is the full Newton step)");
print("  iteration cap  " + str(max_steps));
print("");

let grid: vector[float, 1] = fdm_grid(0., 1., n);
var u: vector[float, n];
var slope: vector[float, n];
var curvature: vector[float, n];
var terms: matrix[float, n, 4];

var exact_u: vector[float, n];
for i in range(n):
    exact_u[i] = 0.5*grid[i] - 0.5*grid[i]*grid[i];
::

# EVERY ITERATE IS KEPT. Row k is u after k steps, row 0 the starting guess, so
# the figures can draw the iteration and the convergence study can measure each
# iterate against the last one once the loop is over.
var iterates: matrix[float, max_steps + 1, n];
var step_of: vector[float, max_steps + 1];
var residual_of: vector[float, max_steps + 1];
var error_of: vector[float, max_steps + 1];
for i in range(n):
    error_of[0] = max(error_of[0], abs(u[i] - exact_u[i]));
::

# Newton's method. Three statements: evaluate the model over the grid, take one
# step, ask how far it moved.
var taken: int = 0;
var converged: bool = false;
var failed: bool = false;
for iteration in range(max_steps):
    let ok: bool = fdm_derivatives(order, grid, u, ref slope, ref curvature);
    for i in range(n):
        var t: vector[float, 4];
        if i == 0:
            t = fdm_dirichlet(u[i], left_value);
        else:
            if i == n - 1:
                t = fdm_dirichlet(u[i], right_value);
            else:
                t = interior(u[i], slope[i], curvature[i],
                             grid[i], params[0], params[1]);
            ::
        ::
        terms[i, 0] = t[0];
        terms[i, 1] = t[1];
        terms[i, 2] = t[2];
        terms[i, 3] = t[3];
    ::
    let report: fdm_report = fdm_step(order, grid, terms, ref u, ctl);
    if report.status != ns_success:
        failed = true;
        break;
    ::
    taken = iteration + 1;
    step_of[taken] = report.step_norm;
    residual_of[taken] = report.residual_rms;
    for i in range(n):
        iterates[taken, i] = u[i];
        error_of[taken] = max(error_of[taken], abs(u[i] - exact_u[i]));
    ::
    # Both questions at once: has the iteration stopped moving, AND is the
    # equation satisfied where it stopped. A damped run can answer the first
    # long before the second.
    if fdm_step_converged(report, ctl):
        converged = true;
        break;
    ::
::

# THE SPEED OF CONVERGENCE. d_k = max |u_k - u_N| is the distance of iterate k
# from the last one, and if d_{k+1} ~ C d_k^p then
#
#     p_k = ln(d_{k+1} / d_k) / ln(d_k / d_{k-1})
#
# is the observed order: 2 for Newton with an exact Jacobian near the answer, 1
# for an iteration that only gains a constant factor per step. It is measured
# only while d is above rounding, since a ratio of two rounding errors is noise.
var distance: vector[float, max_steps + 1];
var rate: vector[float, max_steps + 1];
var rate_valid: vector[bool, max_steps + 1];
for k in range(taken + 1):
    for i in range(n):
        distance[k] = max(distance[k], abs(iterates[k, i] - u[i]));
    ::
::
let noise: float = 1.e-12;
for k in range(1, taken - 1):
    # Only while each step shrinks the distance by a tenth or more: before
    # that the iteration has no rate to measure, and the ratio of two
    # near-unit contractions - a descent step, a stalled start - is noise.
    if (distance[k + 1] > noise) and (distance[k + 1] < 0.9 * distance[k])
            and (distance[k] < 0.9 * distance[k - 1]):
        rate[k] = ln(distance[k + 1] / distance[k])
                  / ln(distance[k] / distance[k - 1]);
        rate_valid[k] = true;
    ::
::

# The iteration table. A long run keeps its first eight rows and its last three,
# which is where the two regimes - the approach and the final convergence - are.
print("Newton iteration");
print("  " + fmt_right("k", 4) + fmt_right("mean rel. step", 16)
      + fmt_right("residual rms", 15) + fmt_right("max error", 13)
      + fmt_right("order p", 10));
print("  " + fmt_repeat("-", 58));
for k in range(1, taken + 1):
    if (k <= 8) or (k > taken - 3):
        var line: string = "  " + fmt_right(str(k), 4)
                           + fmt_right(fmt_sci(step_of[k], 3), 16)
                           + fmt_right(fmt_sci(residual_of[k], 3), 15)
                           + fmt_right(fmt_sci(error_of[k], 2), 13);
        if rate_valid[k]:
            line = line + fmt_right(fmt_fixed(rate[k], 2), 10);
        ::
        print(line);
    else:
        if k == 9:
            print("  " + fmt_right("...", 4) + fmt_right("("
                  + str(taken - 11) + " more)", 16));
        ::
    ::
::
if failed:
    print("  the linear solve failed after " + str(taken) + " iterations");
else:
    if converged:
        print("  converged in " + str(taken) + " iterations");
    else:
        print("  stopped at the iteration cap after " + str(taken)
              + " iterations");
    ::
::
print("  order p_k is measured from d_k = max |u_k - u_N|;"
      + " p -> 2 is quadratic");
print("");

var worst: float = 0.;
for i in range(n):
    worst = max(worst, abs(u[i] - exact_u[i]));
::
print("Solution");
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

# THE SOLUTION FILE, one row per grid point, the columns named on standard
# output because `savetxt` writes numbers only.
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

# THE FIGURES, named from the prefix in the third argument. Iterates are drawn
# with a marker at every grid point and the exact solution as a dashed line on a
# fine grid. The fixed y range of the film is taken over EVERY iterate, so the
# axes do not move while the iteration does.
if argc() >= 3:
    let stem: string = argv(3);
    let fine: int = 101;
    let xs: vector[float, 1] = fdm_grid(0., 1., fine);
    var ys: vector[float, fine];
    for i in range(fine):
        ys[i] = 0.5*xs[i] - 0.5*xs[i]*xs[i];
    ::
    var lo: float = 0.;
    var hi: float = 0.125;
    for k in range(taken + 1):
        for i in range(n):
            lo = min(lo, iterates[k, i]);
            hi = max(hi, iterates[k, i]);
        ::
    ::
    let pad: float = 0.06 * (hi - lo);
    let title: string = "a u'' + u + b u^3 - 1 + f(x) = 0,   a = "
                        + str(params[0]) + ",  b = " + str(params[1]);

    # The iterates in one figure: up to seven, spaced geometrically so a long
    # damped run shows its approach and its end rather than eighty curves.
    var p: plot = plot_new(plot_options(
        width = 720., height = 440., title = title,
        xlabel = "x", ylabel = "u(x)", xmin = 0., xmax = 1.,
        ymin = lo - pad, ymax = hi + pad,
        copyright = figure_copyright, licence = figure_licence));
    var last_drawn: int = 0;
    for j in range(7):
        var k: int = int(round(float(taken) ^ (float(j) / 6.)));
        if k > last_drawn:
            var row: vector[float, n];
            for i in range(n):
                row[i] = iterates[k, i];
            ::
            var t: float = 1.;
            if taken > 1:
                t = float(k - 1) / float(taken - 1);
            ::
            plot_add(ref p, grid, row,
                     curve_style(colour = ramp(t), width = 1.3, marker = 3.),
                     "iterate " + str(k));
            last_drawn = k;
        ::
    ::
    plot_add(ref p, xs, ys,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
             "exact");
    let s1: canvas_status = plot_write_svg(p, stem + ".iterations.svg");

    # The film: one frame per iterate, the starting guess included. A run
    # longer than forty iterations keeps its first seven frames, its last ten
    # and every few in between, and the label names the iteration, so a
    # skipped one shows.
    var stride: int = 1;
    if taken + 1 > 40:
        while (taken + 1) // stride > 24:
            stride = stride + 1;
        ::
    ::
    var reel: film = film_new(plot_options(
        width = 720., height = 440., title = title,
        xlabel = "x", ylabel = "u(x)", xmin = 0., xmax = 1.,
        ymin = lo - pad, ymax = hi + 3. * pad,
        copyright = figure_copyright, licence = figure_licence),
        film_options(interval_ms = 400));
    for k in range(taken + 1):
        if (k <= 6) or (k % stride == 0) or (k >= taken - 9):
            var frame: plot = film_plot(reel);
            var row: vector[float, n];
            for i in range(n):
                row[i] = iterates[k, i];
            ::
            plot_add(ref frame, grid, row,
                     curve_style(colour = "#3b6ea5", width = 1.5,
                                 marker = 3.5),
                     "iterate");
            plot_add(ref frame, xs, ys,
                     curve_style(colour = "#c0392b", width = 1.5,
                                 dash = "7,4"),
                     "exact");
            var label: string = "starting guess";
            if k > 0:
                label = "iteration " + str(k) + ",  step "
                        + fmt_sci(step_of[k], 2);
            ::
            # Epilog text is centred on its point, which here is above the
            # curves in the headroom the film's range leaves for it.
            plot_epilog_text(ref frame, 0.5, hi + 1.8 * pad, label,
                             "#222222", 13.);
            let kept: bool = film_frame(ref reel, frame);
        ::
    ::
    let s2: canvas_status = film_write(reel, stem + ".film.html");

    # The error decrease, on a decade axis. The distance to the last iterate is
    # what Newton's rate is about; the error against the exact solution stops
    # falling at the discretisation error, where it stops being about Newton.
    var ks: vector[float, taken];
    var sv: vector[float, taken];
    var rv: vector[float, taken];
    var ev: vector[float, taken];
    var dv: vector[float, taken];
    for k in range(taken):
        ks[k] = float(k + 1);
        sv[k] = step_of[k + 1];
        rv[k] = residual_of[k + 1];
        ev[k] = error_of[k + 1];
        dv[k] = distance[k + 1];
    ::
    var c: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "convergence of the Newton iteration",
        xlabel = "iteration k", ylabel = "size", logy = true,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref c, ks, sv,
             curve_style(colour = "#3b6ea5", width = 1.3, marker = 3.),
             "mean relative step");
    plot_add(ref c, ks, rv,
             curve_style(colour = "#2e8b57", width = 1.3, marker = 3.),
             "residual rms");
    plot_add(ref c, ks, dv,
             curve_style(colour = "#7d3c98", width = 1.3, marker = 3.),
             "max |u_k - u_N|");
    plot_add(ref c, ks, ev,
             curve_style(colour = "#cc6600", width = 1.3, marker = 3.),
             "max |u_k - exact|");
    let s3: canvas_status = plot_write_svg(c, stem + ".convergence.svg");

    # THE SPEED OF CONVERGENCE, as a picture. Each point is one step, plotted as
    # the distance after it against the distance before it, on decade axes. An
    # iteration of order p puts its points on a line of slope p, so a Newton run
    # climbs a slope-2 line and a damped one lies along a slope-1 line - the
    # two guides drawn through the last point, where the rate is asymptotic.
    var before: list[float];
    var after: list[float];
    for k in range(taken):
        if (distance[k] > noise) and (distance[k + 1] > noise):
            before.append(distance[k]);
            after.append(distance[k + 1]);
        ::
    ::
    var bx: vector[float, before.len];
    var ay: vector[float, before.len];
    var x_lo: float = 1.;
    var x_hi: float = 1.;
    var y_lo: float = 1.;
    var y_hi: float = 1.;
    for j in range(before.len):
        bx[j] = before[j];
        ay[j] = after[j];
        if j == 0:
            x_lo = bx[j];
            x_hi = bx[j];
            y_lo = ay[j];
            y_hi = ay[j];
        ::
        x_lo = min(x_lo, bx[j]);
        x_hi = max(x_hi, bx[j]);
        y_lo = min(y_lo, ay[j]);
        y_hi = max(y_hi, ay[j]);
    ::
    # The range is the data's, a decade wider each way, so the guides are
    # clipped to it rather than stretching it.
    var o: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "speed of convergence:  d_k+1 against d_k,  d_k = max |u_k - u_N|",
        xlabel = "d_k", ylabel = "d_k+1", logx = true, logy = true,
        xmin = x_lo / 10., xmax = x_hi * 10.,
        ymin = y_lo / 10., ymax = y_hi * 1.e4,
        copyright = figure_copyright, licence = figure_licence));
    if before.len > 0:
        let xl: float = bx[before.len - 1];
        let yl: float = ay[before.len - 1];
        let x0: float = x_lo / 10.;
        let x1: float = x_hi * 10.;
        var gx: vector[float, 2] = [x0, x1];
        var g1: vector[float, 2] = [yl * x0 / xl, yl * x1 / xl];
        var g2: vector[float, 2] = [yl * (x0 / xl) ^ 2, yl * (x1 / xl) ^ 2];
        plot_add(ref o, gx, g2,
                 curve_style(colour = "#999999", width = 1., dash = "3,3"),
                 "slope 2, quadratic");
        plot_add(ref o, gx, g1,
                 curve_style(colour = "#bbbbbb", width = 1., dash = "1,3"),
                 "slope 1, linear");
    ::
    plot_add(ref o, bx, ay,
             curve_style(colour = "#3b6ea5", width = 1.3, marker = 4.),
             "Newton steps");
    let s4: canvas_status = plot_write_svg(o, stem + ".rate.svg");

    if plot_ok(s1) and film_ok(s2) and plot_ok(s3) and plot_ok(s4):
        print("  " + fmt_left(stem + ".iterations.svg", 54)
              + "the iterates against exact");
        print("  " + fmt_left(stem + ".film.html", 54)
              + "one frame per iterate");
        print("  " + fmt_left(stem + ".convergence.svg", 54)
              + "the error decrease");
        print("  " + fmt_left(stem + ".rate.svg", 54)
              + "the speed of convergence");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 02 - a nonlinear boundary-value problem by Newton's method
#   ========================================================================
#
#   The problem  (ux = u', uxx = u'')
#     a * uxx + u + b * u^3 - 1 + f(x) = 0,   0 < x < 1
#     f(x)       = a + 1 - U - b * U^3,   U = exact u(x)
#     u(0)       = 0                       Dirichlet
#     u(1)       = 0                       Dirichlet
#     exact u(x) = 0.5 * x - 0.5 * x * x   the manufactured solution
#
#   What the compiler derived
#     dR/du       3 * u^2 * b + 1                     the linearised cubic
#     dR/dux      0                                   weights the u' stencil
#     dR/duxx     a                                   weights the u'' stencil
#     R(exact)    0                                   f(x) does manufacture u
#     h^2 u''     {1, -2, 1}                          centred, offsets -1..1
#     Newton step:  J du = -R,  J_ij = dR/du [j = i] + dR/duxx w2_j / h^2
#
#   Run settings
#     no settings file - wrote fdm_run.txt with the defaults
#     scheme order   2
#     grid points    41
#     parameters     a = 1,  b = 2.1
#     damping        1   (1 is the full Newton step)
#     iteration cap  40
#
#   Newton iteration
#        k  mean rel. step   residual rms    max error   order p
#     ----------------------------------------------------------
#        1       9.512e-01      8.908e-01     3.78e-04      1.82
#        2       2.540e-03      2.345e-03     9.77e-09
#        3       6.477e-08      6.130e-08     1.39e-16
#        4       3.835e-17      1.441e-14     1.39e-16
#     converged in 4 iterations
#     order p_k is measured from d_k = max |u_k - u_N|; p -> 2 is quadratic
#
#   Solution
#            x      computed         exact       error
#     ------------------------------------------------
#       0.0000    0.00000000    0.00000000    0.00e+00
#       0.2500    0.09375000    0.09375000   -8.33e-17
#       0.5000    0.12500000    0.12500000   -1.25e-16
#       0.7500    0.09375000    0.09375000   -4.16e-17
#       1.0000    0.00000000    0.00000000    0.00e+00
#     largest |error| over the grid: 1.388e-16
#
# READ THE ORDER COLUMN. Each distance to the converged answer is roughly the
# square of the one before, so p_k sits near 2: quadratic convergence, the
# observable signature of an EXACT Jacobian. An approximate one converges
# linearly, with p near 1. Nobody wrote that Jacobian. `@d` did, from the
# residual in `config.bu`, while compiling - the "derived" block prints the
# `dR/du` it produced.
#
# THINGS WORTH CHANGING IN THE SETTINGS FILE, all of them shipped as configs.
# Raise b to 200 and Newton needs more steps, the first few gaining only a
# constant factor because the cubic dominates far from the solution and
# quadratic convergence is a statement about the neighbourhood of the answer.
# Raise it to 1000 and a full step overshoots: the iteration wanders and never
# settles. Cut damping to 0.3 there and it converges again, in eighty steps and
# at order 1 - a damped step is a fixed fraction of the Newton step, so it can
# gain no more than a constant factor per iteration, and the order figure shows
# exactly that. Set the iteration cap to 2 to watch it stop short and say so.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds, one per row: the grid points, the parameters `a` and
`b`, the damping, the iteration cap, the threshold on the mean relative step,
and the residual tolerance. The second argument names the solution table, the
third the prefix the figures and the film are named from. With no arguments the
program reads `fdm_run.txt`, writing it with the defaults first if it is not
there. The baseline run prints:

```text
Example 02 - a nonlinear boundary-value problem by Newton's method
========================================================================

The problem  (ux = u', uxx = u'')
  a * uxx + u + b * u^3 - 1 + f(x) = 0,   0 < x < 1
  f(x)       = a + 1 - U - b * U^3,   U = exact u(x)
  u(0)       = 0                       Dirichlet
  u(1)       = 0                       Dirichlet
  exact u(x) = 0.5 * x - 0.5 * x * x   the manufactured solution

What the compiler derived
  dR/du       3 * u^2 * b + 1                     the linearised cubic
  dR/dux      0                                   weights the u' stencil
  dR/duxx     a                                   weights the u'' stencil
  R(exact)    0                                   f(x) does manufacture u
  h^2 u''     {1, -2, 1}                          centred, offsets -1..1
  Newton step:  J du = -R,  J_ij = dR/du [j = i] + dR/duxx w2_j / h^2

Run settings
  read from      configs/config_001_baseline.txt
  scheme order   2
  grid points    41
  parameters     a = 1,  b = 2.1
  damping        1   (1 is the full Newton step)
  iteration cap  40

Newton iteration
     k  mean rel. step   residual rms    max error   order p
  ----------------------------------------------------------
     1       9.512e-01      8.908e-01     3.78e-04      1.82
     2       2.540e-03      2.345e-03     9.77e-09
     3       6.477e-08      6.130e-08     1.39e-16
     4       3.835e-17      1.441e-14     1.39e-16
  converged in 4 iterations
  order p_k is measured from d_k = max |u_k - u_N|; p -> 2 is quadratic

Solution
         x      computed         exact       error
  ------------------------------------------------
    0.0000    0.00000000    0.00000000    0.00e+00
    0.2500    0.09375000    0.09375000   -8.33e-17
    0.5000    0.12500000    0.12500000   -1.25e-16
    0.7500    0.09375000    0.09375000   -4.16e-17
    1.0000    0.00000000    0.00000000    0.00e+00
  largest |error| over the grid: 1.388e-16

Files
  results/config_001_baseline.solution.txt              x, computed, exact, error
  results/config_001_baseline.iterations.svg            the iterates against exact
  results/config_001_baseline.film.html                 one frame per iterate
  results/config_001_baseline.convergence.svg           the error decrease
  results/config_001_baseline.rate.svg                  the speed of convergence
```

Read the order column. Each distance to the converged answer is roughly the
square of the one before, so `p` sits near 2: quadratic convergence, the
observable signature of an exact Jacobian. An approximate one converges
linearly, with `p` near 1.

## Results

![Every Newton iterate against the exact solution, baseline run.](../../../../../examples/buchar/pde/02_fdm_nonlinear_static_solver/results/config_001_baseline.iterations.svg)

*Figure 1.* Every Newton iterate against the exact solution, baseline run.

![The step norm, the residual and the error against the iteration on a decade axis.](../../../../../examples/buchar/pde/02_fdm_nonlinear_static_solver/results/config_001_baseline.convergence.svg)

*Figure 2.* The step norm, the residual and the error against the iteration on a decade axis.

![Each distance to the converged answer against the one before on decade axes: a slope-2 line, quadratic convergence.](../../../../../examples/buchar/pde/02_fdm_nonlinear_static_solver/results/config_001_baseline.rate.svg)

*Figure 3.* Each distance to the converged answer against the one before on decade axes: a slope-2 line, quadratic convergence.

*Figure 4.* The iteration as a film, one frame per iterate. [Open the page](../../../../../examples/buchar/pde/02_fdm_nonlinear_static_solver/results/config_001_baseline.film.html).

## Stiffer problems, damping, and stopping early

With the cubic a hundred times stronger, `b = 200`, Newton still converges, in
eight steps rather than four. Far from the solution each step gains only a factor
of three or four, and convergence turns quadratic only over the last three:
quadratic convergence is a statement about the neighbourhood of the answer, not
about the whole iteration.

![b = 200 without damping: a slow approach, then the quadratic plunge.](../../../../../examples/buchar/pde/02_fdm_nonlinear_static_solver/results/config_002_stiff_undamped.convergence.svg)

*Figure 5.* b = 200 without damping: a slow approach, then the quadratic plunge.

At `b = 1000` a full step overshoots and the iteration wanders without settling.
Cut every step to three tenths and it converges again, in eighty iterations and
at order 1: a damped step is a fixed fraction of the Newton step, so it can gain
no more than a constant factor per iteration.

![b = 1000 with damping 0.3: the points lie along a slope-1 line, linear convergence.](../../../../../examples/buchar/pde/02_fdm_nonlinear_static_solver/results/config_003_stiff_damped.rate.svg)

*Figure 6.* b = 1000 with damping 0.3: the points lie along a slope-1 line, linear convergence.

A cap of two iterations stops the solver short, and it says so; the solution
file then holds a half-converged field.

The last pair of settings files differ only in the residual tolerance. Damped to
a tenth with a loose step threshold and the residual test disabled, the run
reports convergence after 37 iterations with a largest error of 8.99e-3 - three
digits of a solution the other runs reach to rounding. Arm the residual test and
the same run continues to 174 iterations and an error of 6.70e-9, six orders of
magnitude better. Nothing in the first run is wrong except the question being
asked.

![Heavily damped with the step test alone: the iteration stops moving well short of the exact solution.](../../../../../examples/buchar/pde/02_fdm_nonlinear_static_solver/results/config_006_step_test_alone.iterations.svg)

*Figure 7.* Heavily damped with the step test alone: the iteration stops moving well short of the exact solution.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
