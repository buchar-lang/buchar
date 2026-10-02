<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# One analysis, three factorisations, seventy solves

A direct sparse solver works in three stages, and a reader used to a single
`solve(A, b)` call will not guess why. This program steps the heat equation
through time at three step sizes and counts what each stage cost: the sparsity
pattern was analysed once, the matrix factorised three times, and seventy
right-hand sides solved. A `solve(A, b)` per step would have factorised seventy
times.

## What it demonstrates

- `direct_analysis` and `direct_factor`, with `direct_analyze_into`,
  `direct_factor_into` and `direct_solve_into` from `math.sparse`.
- `sparse_status_from_native` to read each stage's status, and `direct_release`
  to free the factor.
- `.update` on a stored entry of a `sparsematrix`, which stops the program at an
  entry that is not stored - so the matrix can only ever be refilled with the
  pattern the analysis was made for.
- `relresidual` as the measure of every solve.
- A time evolution drawn as figures and as a film.

## The three stages

| Stage | Depends on | Must be redone when |
| --- | --- | --- |
| analysis | the sparsity pattern only | an entry appears or disappears |
| factorisation | the values | any number in the matrix changes |
| solve | one right-hand side | every time; two triangular sweeps, the cheapest stage |

A `solve(A, b)` that takes a matrix and a vector has to do all three every time,
and there is no way to tell it that only the third is needed. That is the whole
reason the interface is split.

## The problem

```text
u_t = u_xx   on 0 < x < 1,  u = 0 at both ends,  u(x, 0) = sin(pi x)

backward Euler:   (I + dt L) u_next = u_now,   L = tridiag(-1, 2, -1) / h^2
```

There are 9 interior nodes at spacing `h = 0.1`. The matrix depends on `dt` and
not on the step number, so a run at fixed `dt` factorises once and solves once
per step. Changing `dt` changes every value in the matrix while moving no entry,
which is exactly the case the analysis can be reused across.

## The numbers to check

The initial condition `sin(pi x)` is an eigenvector of `L` exactly, with
eigenvalue

```text
lambda = 4 sin^2(pi h / 2) / h^2 = 9.7887
```

- the discrete stand-in for `pi^2 = 9.8696`, low by the usual `O(h^2)`. The
solution therefore stays proportional to `sin(pi x)` and its midpoint value is
the amplitude. Backward Euler multiplies it by `1 / (1 + dt lambda)` per step,
while continuous time decays it to `exp(-lambda t)`. The computed amplitude has
to equal the first to rounding, because a direct solve is exact up to rounding,
and its distance from the second has to halve as `dt` halves, backward Euler
being first order.

The program prints counts rather than timings. A clock reading changes from run
to run; a count is the same on every machine.

## The program

```buchar
# One structural analysis, three factorisations, seventy solves - the shape
# every direct sparse solver interface has, and the one a reader coming from a
# single `solve(A, b)` call will not guess.
#
# Demonstrates: `direct_analysis` and `direct_factor`, `direct_analyze_into` /
# `direct_factor_into` / `direct_solve_into`, `sparse_status_from_native`,
# `.update` on a stored entry, `direct_release`, `relresidual` as the measure
# of every solve, and a time evolution drawn as figures and as a film.
#
# THE THREE STAGES, and what each one depends on:
#
#   analysis        the sparsity PATTERN only - which entries exist. Chooses a
#                   fill-reducing ordering and works out how much room the
#                   factor needs. Valid as long as the pattern is unchanged,
#                   whatever the values become.
#   factorisation   the VALUES. Produces the triangular factors. Must be redone
#                   whenever a number in the matrix changes.
#   solve           one right-hand side. Two triangular sweeps, and by far the
#                   cheapest of the three.
#
# A `solve(A, b)` that takes a matrix and a vector has to do all three every
# time it is called, and there is no way to tell it that only the third is
# needed. That is the whole reason the interface is split.
#
# THE PROBLEM. The heat equation on a rod, u_t = u_xx, with the ends held at
# zero and 9 interior nodes at spacing h = 0.1. Backward Euler discretises it as
#
#     (I + dt * L) u_next = u_now,    L = tridiag(-1, 2, -1) / h^2
#
# so one linear system per time step, whose right-hand side is the previous
# step's solution. The matrix depends on dt and not on the step number, so a
# run at fixed dt factors ONCE and solves once per step - and changing dt
# changes every value in it while touching no entry's position, which is
# precisely the case the analysis is reusable across.
#
# THE NUMBERS TO CHECK. The initial condition is sin(pi x), which is an
# eigenvector of L exactly, with eigenvalue
#
#     lambda = 4 sin^2(pi h / 2) / h^2 = 9.7887
#
# - the discrete stand-in for pi^2 = 9.8696, low by the usual O(h^2). So the
# whole solution stays proportional to sin(pi x) and the value at the midpoint
# is the amplitude. Continuous time would decay it to exp(-lambda t); backward
# Euler multiplies it by 1 / (1 + dt lambda) per step, so after m steps of
# size dt the amplitude is (1 + dt lambda)^-m, which for dt = 0.01 and t = 0.1
# is 0.393028. Two checks follow. The computed amplitude must equal that
# prediction to rounding, because a direct solve is exact up to rounding. And
# its distance from exp(-lambda t) must halve as dt halves, backward Euler
# being first-order - the table below is that check, run three times over one
# analysis.
#
# NO TIMINGS. A direct interface is usually sold by its speed, but a clock
# reading changes from run to run and this output is kept as a record that a
# re-run must reproduce byte for byte. The COUNTS say the same thing without
# the noise: how many analyses, factorisations and solves the run needed, and
# how many factorisations a `solve(A, b)` call would have spent instead.
#
# THE FIGURES. Run with one argument, a prefix, the program also draws the
# midpoint amplitude against time for the three step sizes beside
# exp(-lambda t); the profiles u(x, t) of the finest run at five times; the
# error against dt on log-log axes with a slope-1 guide; the relative residual
# of every one of the seventy solves on a decade axis; and a film of the
# finest run, one frame per time step. `tests/examples/check_examples.py`
# runs this as `main.exe results/main` from this directory and keeps the
# console beside the figures under `results/`.

import math.linalg;
import math.sparse;
import io.text.format;
import io.plot.listplot;
import io.plot.film;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

let nodes: int = 9;
let spacing: float = 0.1;
let final_time: float = 0.1;

# I + dt*L, written into a matrix that already has the right entries. `.update`
# writes a STORED entry and stops the program at one that is not stored, so
# this can only be called on a matrix built with the tridiagonal pattern - the
# same requirement that makes the analysis reusable, enforced by the
# representation rather than by a comment.
def set_operator(ref a: sparsematrix[float, 1, 1], dt: float,
                 h: float) -> void:
    let n: int = a.dimensions(0);
    let coefficient: float = dt / (h * h);
    for i in range(n):
        a.update(i, i, 1.0 + 2.0 * coefficient);
        if i > 0:
            a.update(i, i - 1, -coefficient);
        ::
        if i < n - 1:
            a.update(i, i + 1, -coefficient);
        ::
    ::
::

# The pattern, and nothing else: these values are overwritten before the first
# factorisation. What matters is that every entry the operator will ever need
# exists, including the two off-diagonals.
var pattern: sparsearray[float, nodes, nodes];
for i in range(nodes):
    pattern.add(i, i, 1.0);
    if i > 0:
        pattern.add(i, i - 1, -1.0);
    ::
    if i < nodes - 1:
        pattern.add(i, i + 1, -1.0);
    ::
::
var a: sparsematrix[float, nodes, nodes] =
    sparsematrix[float, nodes, nodes](pattern);

var analysis: direct_analysis;
var factor: direct_factor;

print("Example 05 - one analysis, three factorisations, seventy solves");
print(fmt_repeat("=", 72));
print("");

print("The problem");
print("  u_t = u_xx on 0 < x < 1,  u = 0 at both ends,  u(x, 0) = sin(pi x)");
print("  " + str(nodes) + " interior nodes, h = " + fmt_fixed(spacing, 1)
      + ";  backward Euler: (I + dt L) u_next = u_now");
print("  L = tridiag(-1, 2, -1) / h^2 - one linear solve per time step");
print("");

print("The three stages");
print("  " + fmt_left("analysis", 16) + fmt_left("the pattern only", 30)
      + "once per pattern");
print("  " + fmt_left("factorisation", 16) + fmt_left("the values", 30)
      + "once per dt");
print("  " + fmt_left("solve", 16) + fmt_left("one right-hand side", 30)
      + "once per time step");
print("");

# dfc_llt is Cholesky, which applies because I + dt*L is symmetric positive
# definite for every positive dt. dfp_native is the compiled-in solver; an
# installed external provider would be selected by dfp_auto without the source
# naming it.
let analyzed := sparse_status_from_native(
    direct_analyze_into(a, dfc_llt, dfp_native, ref analysis));
print("Analysis  (Cholesky, the compiled-in solver)");
print("  stored entries " + str(a.nnz) + " of " + str(nodes * nodes)
      + ",  analysis status " + str(ord(analyzed.status))
      + "  (0 is success)");
print("");

let decay: float = 4.0 * sin(pi * spacing / 2.0)^2 / (spacing * spacing);
let reference: float = exp(-decay * final_time);
print("The numbers to check");
print("  discrete eigenvalue   lambda = 4 sin^2(pi h / 2) / h^2 = "
      + fmt_fixed(decay, 4));
print("                        the discrete pi^2 = " + fmt_fixed(pi^2, 4)
      + ", low by O(h^2)");
print("  exact in time         exp(-lambda t) at t = 0.1 = "
      + fmt_fixed(reference, 6));
print("  backward Euler        (1 + dt lambda)^-m after m steps of dt");
print("");

# One time level into a row of the profile matrix, and back out.
def keep_row(ref m: matrix[float, 1, 1], k: int, v: vector[float, 1]) -> void:
    for i in range(v.dimensions(0)):
        m[k, i] = v[i];
    ::
::

def row_of(m: matrix[float, 1, 1], k: int) -> vector[float, 1]:
    let n: int = m.dimensions(1);
    var v: vector[float, n];
    for i in range(n):
        v[i] = m[k, i];
    ::
    return v;
::

var dt: float = 0.01;
var steps: int = 10;
var factorisations: int = 0;
var solves: int = 0;
var failures: int = 0;
var worst_residual: float = 0.;

var u: vector[float, nodes] = zeros(nodes);
var previous: vector[float, nodes] = zeros(nodes);

# What the figures read back: per trial, the midpoint amplitude after every
# step and the relative residual of every solve; the finest run's every
# profile, one row per time level, 40 steps and the start; and the table's
# three rows. (A `list[vector[float, 1]]` would be the natural home for the
# profiles, but a list refuses a vector of a run-time extent as its element,
# so they go into a matrix whose size is known.)
var amplitudes: list[list[float]];
var residuals: list[list[float]];
var finest: matrix[float, 41, nodes];
var dts: vector[float, 3];
var errors: vector[float, 3];

print("Time steps to t = 0.1, one factorisation each");
print("  " + fmt_right("dt", 8) + fmt_right("steps", 7)
      + fmt_right("amplitude", 11) + fmt_right("predicted", 11)
      + fmt_right("difference", 12) + fmt_right("error", 10)
      + fmt_right("p", 6));
print("  " + fmt_repeat("-", 65));

for trial in range(3):
    # Every value in the matrix changes; not one entry moves.
    set_operator(ref a, dt, spacing);
    let factored := sparse_status_from_native(
        direct_factor_into(analysis, a, ref factor));
    if factored.status != ns_success:
        failures = failures + 1;
    ::
    factorisations = factorisations + 1;

    for i in range(nodes):
        u[i] = sin(pi * float(i + 1) * spacing);
    ::

    var amplitude: list[float];
    var residual_of: list[float];
    amplitude.append(u[4]);
    if trial == 2:
        keep_row(ref finest, 0, u);
    ::
    for step in range(steps):
        copy_into(u, ref previous);
        let solved := sparse_status_from_native(
            direct_solve_into(factor, previous, ref u));
        if solved.status != ns_success:
            failures = failures + 1;
        ::
        solves = solves + 1;

        # Every solve measured against the operator it was posed on, not
        # against the factor that answered it.
        let r: float = relresidual(a, u, previous);
        worst_residual = max(worst_residual, r);
        residual_of.append(r);
        amplitude.append(u[4]);
        if trial == 2:
            keep_row(ref finest, step + 1, u);
        ::
    ::
    amplitudes.append(amplitude);
    residuals.append(residual_of);

    let predicted: float = (1. + dt * decay) ^ (-float(steps));
    dts[trial] = dt;
    errors[trial] = abs(u[4] - reference);
    var order: string = "";
    if trial > 0:
        order = fmt_fixed(log2(errors[trial - 1] / errors[trial]), 2);
    ::
    var line: string = "  " + fmt_right(fmt_fixed(dt, 4), 8)
                       + fmt_right(str(steps), 7)
                       + fmt_right(fmt_fixed(u[4], 6), 11)
                       + fmt_right(fmt_fixed(predicted, 6), 11)
                       + fmt_right(fmt_sci(u[4] - predicted, 1), 12)
                       + fmt_right(fmt_sci(errors[trial], 2), 10);
    if order.len > 0:
        line = line + fmt_right(order, 6);
    ::
    print(line);

    dt = dt / 2.0;
    steps = steps * 2;
::
print("  difference = amplitude - predicted: the solves are exact to rounding");
print("  error = |amplitude - exp(-lambda t)|;  p -> 1, first order in dt");
print("");

print("The counts");
print("  analyses 1,  factorisations " + str(factorisations) + ",  solves "
      + str(solves) + ",  failures " + str(failures));
print("  a solve(A, b) call per step would have factorised " + str(solves)
      + " times");
print("  largest relresidual over the " + str(solves) + " solves: "
      + fmt_sci(worst_residual, 2));
print("  a direct method: no tolerance to choose, no iteration count to grow");

direct_release(ref factor);
direct_release(ref analysis);

# ------------------------------------------------------------- the figures

def as_vector(values: list[float]) -> vector[float, 1]:
    var v: vector[float, values.len];
    for i in range(values.len):
        v[i] = values[i];
    ::
    return v;
::

# The nodes with the two held ends, 0 to 1.
def rod_axis() -> vector[float, 1]:
    var xs: vector[float, nodes + 2];
    for i in range(nodes + 2):
        xs[i] = float(i) * spacing;
    ::
    return xs;
::

# One interior solution with its two zero ends restored, for drawing.
def with_ends(v: vector[float, 1]) -> vector[float, 1]:
    var full: vector[float, nodes + 2];
    for i in range(nodes):
        full[i + 1] = v[i];
    ::
    return full;
::

# exp(-lambda t) sin(pi x) on a fine grid: the solution exact in time, whose
# shape every computed profile keeps.
def exact_profile(t: float, ref xs: vector[float, 1],
                  ref ys: vector[float, 1]) -> void:
    let fine: int = xs.dimensions(0);
    for i in range(fine):
        xs[i] = float(i) / float(fine - 1);
        ys[i] = exp(-decay * t) * sin(pi * xs[i]);
    ::
::

if argc() >= 1:
    let stem: string = argv(1);
    var colours: list[string] = ["#3b6ea5", "#2e8b57", "#cc6600"];

    # The midpoint amplitude against time, for the three step sizes.
    var d: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "midpoint amplitude, backward Euler against exact in time",
        xlabel = "t", ylabel = "u(0.5, t)", xmin = 0., xmax = final_time,
        ymin = 0.3, ymax = 1.05,
        copyright = figure_copyright, licence = figure_licence));
    let fine: int = 201;
    var ts: vector[float, fine];
    var es: vector[float, fine];
    for i in range(fine):
        ts[i] = final_time * float(i) / float(fine - 1);
        es[i] = exp(-decay * ts[i]);
    ::
    var step_dt: float = 0.01;
    for trial in range(3):
        let values: list[float] = amplitudes[trial];
        var tk: vector[float, values.len];
        for k in range(values.len):
            tk[k] = float(k) * step_dt;
        ::
        plot_add(ref d, tk, as_vector(values),
                 curve_style(colour = colours[trial], width = 1.3,
                             marker = 3.),
                 "dt = " + fmt_fixed(step_dt, 4));
        step_dt = step_dt / 2.;
    ::
    plot_add(ref d, ts, es,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
             "exp(-lambda t)");
    let s1: canvas_status = plot_write_svg(d, stem + ".decay.svg");

    # The profiles of the finest run at five times, each against the
    # solution exact in time. Every tenth of the forty steps is drawn.
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "u(x, t), dt = 0.0025, at t = 0, 0.025, 0.05, 0.075, 0.1",
        xlabel = "x", ylabel = "u(x, t)", xmin = 0., xmax = 1.,
        ymin = 0., ymax = 1.25,
        copyright = figure_copyright, licence = figure_licence));
    var ramp: list[string] = ["#666666", "#3b6ea5", "#2e8b57", "#cc6600",
                              "#7d3c98"];
    for j in range(5):
        let k: int = 10 * j;
        var fx: vector[float, fine];
        var fy: vector[float, fine];
        exact_profile(float(k) * 0.0025, ref fx, ref fy);
        var exact_label: string = "";
        if j == 0:
            exact_label = "exact in time";
        ::
        plot_add(ref p, fx, fy,
                 curve_style(colour = "#c0392b", width = 1.2, dash = "7,4"),
                 exact_label);
        plot_add(ref p, rod_axis(), with_ends(row_of(finest, k)),
                 curve_style(colour = ramp[j], width = 1.4, marker = 3.5),
                 "t = " + fmt_fixed(float(k) * 0.0025, 3));
    ::
    let s2: canvas_status = plot_write_svg(p, stem + ".profiles.svg");

    # The order in dt: the error against the step, with a slope-1 guide
    # through the finest point.
    var gx: vector[float, 2] = [0.001, 0.02];
    var gy: vector[float, 2] = [errors[2] * 0.001 / dts[2],
                                errors[2] * 0.02 / dts[2]];
    var o: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "error at t = 0.1 against the time step",
        xlabel = "dt", ylabel = "|amplitude - exp(-lambda t)|",
        logx = true, logy = true, xmin = 0.001, xmax = 0.02,
        ymin = 1.e-3, ymax = 1.e-1,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref o, gx, gy,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "slope 1, first order");
    plot_add(ref o, dts, errors,
             curve_style(colour = "#3b6ea5", width = 1.5, marker = 4.),
             "backward Euler");
    let s3: canvas_status = plot_write_svg(o, stem + ".order.svg");

    # The relative residual of every solve, numbered across the whole run and
    # coloured by the factorisation that answered it.
    var q: plot = plot_new(plot_options(
        width = 720., height = 340.,
        title = "relresidual of each of the " + str(solves) + " solves",
        xlabel = "solve", ylabel = "||b - A u|| / ||b||", logy = true,
        xmin = 0., xmax = float(solves + 1), ymin = 1.e-18, ymax = 1.e-13,
        copyright = figure_copyright, licence = figure_licence));
    var first: int = 1;
    step_dt = 0.01;
    for trial in range(3):
        let values: list[float] = residuals[trial];
        # A residual of exactly zero has no place on a decade axis.
        var kept: int = 0;
        for r in values:
            if r > 0.:
                kept = kept + 1;
            ::
        ::
        var sx: vector[float, kept];
        var sy: vector[float, kept];
        var j: int = 0;
        for k in range(values.len):
            if values[k] > 0.:
                sx[j] = float(first + k);
                sy[j] = values[k];
                j = j + 1;
            ::
        ::
        plot_add(ref q, sx, sy,
                 curve_style(colour = colours[trial], width = 1., marker = 3.),
                 "factorisation " + str(trial + 1) + ", dt = "
                 + fmt_fixed(step_dt, 4));
        first = first + values.len;
        step_dt = step_dt / 2.;
    ::
    let s4: canvas_status = plot_write_svg(q, stem + ".residual.svg");

    # The film: the finest run, one frame per time step, against the
    # solution exact in time - sampled more coarsely than in the figures,
    # since a film pays for every point once per frame.
    var reel: film = film_new(plot_options(
        width = 720., height = 440.,
        title = "u_t = u_xx, backward Euler, dt = 0.0025",
        xlabel = "x", ylabel = "u(x, t)", xmin = 0., xmax = 1.,
        ymin = 0., ymax = 1.2,
        copyright = figure_copyright, licence = figure_licence),
        film_options(interval_ms = 150));
    let sampled: int = 51;
    for k in range(finest.dimensions(0)):
        var frame: plot = film_plot(reel);
        var fx: vector[float, sampled];
        var fy: vector[float, sampled];
        exact_profile(float(k) * 0.0025, ref fx, ref fy);
        plot_add(ref frame, rod_axis(), with_ends(row_of(finest, k)),
                 curve_style(colour = "#3b6ea5", width = 1.5, marker = 3.5),
                 "backward Euler");
        plot_add(ref frame, fx, fy,
                 curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
                 "exact in time");
        plot_epilog_text(ref frame, 0.5, 1.1,
                         "step " + str(k) + ",  t = "
                         + fmt_fixed(float(k) * 0.0025, 4),
                         "#222222", 13.);
        let kept: bool = film_frame(ref reel, frame);
    ::
    let s5: canvas_status = film_write(reel, stem + ".film.html");

    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2) and plot_ok(s3) and plot_ok(s4)
       and film_ok(s5):
        print("  " + fmt_left(stem + ".decay.svg", 54) + "amplitude against t");
        print("  " + fmt_left(stem + ".profiles.svg", 54)
              + "u(x, t) at 5 times");
        print("  " + fmt_left(stem + ".order.svg", 54) + "error against dt");
        print("  " + fmt_left(stem + ".residual.svg", 54) + "every solve");
        print("  " + fmt_left(stem + ".film.html", 54) + "one frame per step");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 05 - one analysis, three factorisations, seventy solves
#   ========================================================================
#
#   The problem
#     u_t = u_xx on 0 < x < 1,  u = 0 at both ends,  u(x, 0) = sin(pi x)
#     9 interior nodes, h = 0.1;  backward Euler: (I + dt L) u_next = u_now
#     L = tridiag(-1, 2, -1) / h^2 - one linear solve per time step
#
#   The three stages
#     analysis        the pattern only              once per pattern
#     factorisation   the values                    once per dt
#     solve           one right-hand side           once per time step
#
#   Analysis  (Cholesky, the compiled-in solver)
#     stored entries 25 of 81,  analysis status 0  (0 is success)
#
#   The numbers to check
#     discrete eigenvalue   lambda = 4 sin^2(pi h / 2) / h^2 = 9.7887
#                           the discrete pi^2 = 9.8696, low by O(h^2)
#     exact in time         exp(-lambda t) at t = 0.1 = 0.375736
#     backward Euler        (1 + dt lambda)^-m after m steps of dt
#
#   Time steps to t = 0.1, one factorisation each
#           dt  steps  amplitude  predicted  difference     error     p
#     -----------------------------------------------------------------
#       0.0100     10   0.393028   0.393028     2.2e-16  1.73e-02
#       0.0050     20   0.384555   0.384555    -1.0e-15  8.82e-03  0.97
#       0.0025     40   0.380190   0.380190    -1.9e-15  4.45e-03  0.99
#     difference = amplitude - predicted: the solves are exact to rounding
#     error = |amplitude - exp(-lambda t)|;  p -> 1, first order in dt
#
#   The counts
#     analyses 1,  factorisations 3,  solves 70,  failures 0
#     a solve(A, b) call per step would have factorised 70 times
#     largest relresidual over the 70 solves: 5.79e-16
#     a direct method: no tolerance to choose, no iteration count to grow
#
# The error column halves as dt halves: 1.73e-2, 8.82e-3, 4.45e-3, and p reads
# 0.97 and 0.99. That is backward Euler's first order, measured rather than
# asserted, and it is visible only because the amplitude has a closed form to
# be wrong against - 25 stored entries, 9 of them the diagonal, and the
# eigenvector survives the discretisation exactly. The difference column is
# the other check: the computed amplitude IS (1 + dt lambda)^-m to within a
# few units in the last place, so every digit of the error belongs to the time
# discretisation and none to the linear algebra.
#
# The counts are the example. The pattern was analysed once. The values
# changed three times, so the factorisation ran three times. Seventy time
# steps each needed a solve, and not one of them needed a factorisation,
# because within a run dt is fixed and the matrix with it. A `solve(A, b)`
# interface would have factored seventy times, and on a matrix large enough to
# be worth solving sparsely that is the difference between a run that finishes
# and one that does not. They are counts rather than timings on purpose: a
# count is the same on every machine and every run.
#
# `relresidual` at under 6e-16 for all seventy solves is what a direct method
# is for: the answer is exact to rounding in one pass, with no tolerance to
# choose and no iteration count to grow with the grid - which
# `04_sparse_laplacian_cg` pays in exchange for never forming a factor at all.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures and the film are named from; without it
the program prints its tables and draws nothing. It prints:

```text
Example 05 - one analysis, three factorisations, seventy solves
========================================================================

The problem
  u_t = u_xx on 0 < x < 1,  u = 0 at both ends,  u(x, 0) = sin(pi x)
  9 interior nodes, h = 0.1;  backward Euler: (I + dt L) u_next = u_now
  L = tridiag(-1, 2, -1) / h^2 - one linear solve per time step

The three stages
  analysis        the pattern only              once per pattern
  factorisation   the values                    once per dt
  solve           one right-hand side           once per time step

Analysis  (Cholesky, the compiled-in solver)
  stored entries 25 of 81,  analysis status 0  (0 is success)

The numbers to check
  discrete eigenvalue   lambda = 4 sin^2(pi h / 2) / h^2 = 9.7887
                        the discrete pi^2 = 9.8696, low by O(h^2)
  exact in time         exp(-lambda t) at t = 0.1 = 0.375736
  backward Euler        (1 + dt lambda)^-m after m steps of dt

Time steps to t = 0.1, one factorisation each
        dt  steps  amplitude  predicted  difference     error     p
  -----------------------------------------------------------------
    0.0100     10   0.393028   0.393028     2.2e-16  1.73e-02
    0.0050     20   0.384555   0.384555    -1.0e-15  8.82e-03  0.97
    0.0025     40   0.380190   0.380190    -1.9e-15  4.45e-03  0.99
  difference = amplitude - predicted: the solves are exact to rounding
  error = |amplitude - exp(-lambda t)|;  p -> 1, first order in dt

The counts
  analyses 1,  factorisations 3,  solves 70,  failures 0
  a solve(A, b) call per step would have factorised 70 times
  largest relresidual over the 70 solves: 5.79e-16
  a direct method: no tolerance to choose, no iteration count to grow

Files
  results/main.decay.svg                                amplitude against t
  results/main.profiles.svg                             u(x, t) at 5 times
  results/main.order.svg                                error against dt
  results/main.residual.svg                             every solve
  results/main.film.html                                one frame per step
```

The error column halves as `dt` halves - 1.73e-2, 8.82e-3, 4.45e-3, with `p`
reading 0.97 and 0.99 - which is backward Euler's first order, measured. The
difference column is the other check: the computed amplitude is
`(1 + dt lambda)^-m` to within a few units in the last place, so every digit of
the error belongs to the time discretisation and none to the linear algebra.

`relresidual` under 6e-16 for all seventy solves is what a direct method is for:
an answer exact to rounding in one pass, with no tolerance to choose and no
iteration count to grow with the grid. [Sparse assembly and conjugate
gradients](04_sparse_laplacian_cg.md) pays those in exchange for never forming a
factor at all.

## Results

![The midpoint amplitude against time for the three step sizes, beside exp(-lambda t).](../../../../../examples/buchar/math/05_direct_factor_reuse/results/main.decay.svg)

*Figure 1.* The midpoint amplitude against time for the three step sizes, beside exp(-lambda t).

![The error at t = 0.1 against the step size on log-log axes, beside a slope-1 guide: first order in dt.](../../../../../examples/buchar/math/05_direct_factor_reuse/results/main.order.svg)

*Figure 2.* The error at t = 0.1 against the step size on log-log axes, beside a slope-1 guide: first order in dt.

![The relative residual of every one of the seventy solves on a decade axis, all at rounding level.](../../../../../examples/buchar/math/05_direct_factor_reuse/results/main.residual.svg)

*Figure 3.* The relative residual of every one of the seventy solves on a decade axis, all at rounding level.

![The profiles u(x, t) of the finest run at five times: one shape, sin(pi x), decaying.](../../../../../examples/buchar/math/05_direct_factor_reuse/results/main.profiles.svg)

*Figure 4.* The profiles u(x, t) of the finest run at five times: one shape, sin(pi x), decaying.

*Figure 5.* The finest run as a film, one frame per time step. [Open the page](../../../../../examples/buchar/math/05_direct_factor_reuse/results/main.film.html).

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
