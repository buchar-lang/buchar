<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A whole run in one page you can step through

The heat equation of [the parabolic example](05_fdm_parabolic_evolution.md) is
solved again, unchanged. What differs is what the program does with each time
level once it has it: it keeps every one and writes a single page that plays the
run, with a slider to step through it. The page needs no server and no network
and opens by double-click, which makes it the thing you can send to someone.

## What it demonstrates

- `io.plot.film`, with `film_plot` and `film_frame`.
- The frame budget: `film_options` caps both the frame count and the total point
  count, and `film_dropped` reports what did not fit.
- One self-contained page carrying a whole run.

## Why a film rather than a plot per step

Fifty steps would be fifty files, and the reader of a run wants to scrub through
it rather than open fifty windows. A film holds every frame's geometry in one
file. Its axes, grid, ticks and legend are drawn once for the whole film and
every frame is mapped through that one frame of reference, so a frame costs only
its own data - and axes that do not rescale every step keep the decay readable
instead of sliding about under the curve.

A page a browser cannot open is not a result, so the budget is not optional. A
solve that runs past either cap keeps what it had, counts the rest, and says so
on the page.

Every line, tick and curve in the page was drawn by `io.plot.listplot`. The
script in it only shows one group of frames at a time; it has no scales, ticks
or path builder of its own, so what opens is the geometry the program computed.

## The model and the program

```buchar
# The model, written once. This is example 05's heat problem unchanged - the
# point of this example is what happens to the ANSWER, not to the equation, so
# the physics is deliberately one a reader has already met.

module config;

# 2 is the three-point window. The stencil derived from it is compile-time
# work, so this value is too.
expr scheme_order = 2;

# The manufactured exact solution and the source it implies. Having an exact
# answer is what lets the film be checked rather than merely admired.
expr exact(x, t)      = exp(-t) * sin(pi*x);
expr source(x, t, a)  = exp(-t) * sin(pi*x) * (-1. + a*pi*pi);

# S, the space side. `uu`, `du` and `d2u` are the placeholder names `pde.fdm`
# recognises; the rest are ordinary parameters.
expr space(uu, du, d2u, x, t, a) = a*d2u + source(x, t, a);

# The mass in front of u_t.
expr mass = 1.;
```

```buchar
# Watching a solve, and sending what you watched.
#
# Demonstrates: `io.plot.film`, `film_plot`, `film_frame`, the frame budget,
# and one page carrying a whole run.
#
# THE PROBLEM IS EXAMPLE 05's, UNCHANGED - the heat equation by Rothe's method,
# with a manufactured solution to check against. What is different is what the
# program does with each level once it has it: example 05 prints the last one,
# and this one keeps every one of them and writes a page you can step through.
#
# WHY A FILM RATHER THAN A PLOT PER STEP. Fifty steps is fifty files, and the
# reader of a run wants to scrub through it rather than open fifty windows. A
# film is ONE file: it holds every frame's geometry, it needs no server and no
# network, and it opens by double-click - which is what makes it the thing you
# can actually send to someone.
#
# WHY THE AXES ARE DRAWN ONCE. A frame costs its own data and nothing else,
# because the axes, the grid, the ticks and the legend are drawn once for the
# whole film and every frame is mapped through that one frame of reference.
# That is why a film of fifty levels is a few hundred kilobytes rather than
# fifty whole documents - and it is also what makes the motion readable, since
# axes that rescaled every step would slide about under the curve and hide the
# very decay this run exists to show.
#
# THE BUDGET IS NOT OPTIONAL. A page a browser cannot open is not a result, so
# `film_options` caps both the frame count and the total point count. A solve
# that runs past either keeps what it had, counts the rest, and says so on the
# page. This run sits well inside both, and `film_dropped` proves it rather
# than assuming it.
#
# WHAT THE PAGE DOES NOT DO. Every line, tick and curve in it was drawn by
# `io.plot.listplot` in BUCHAR. The script in the page sets `display` on one
# group and nothing else - it has no scales, no ticks and no path builder - so
# what you open is the geometry this program computed, not a recipe a browser
# has to run to produce one.

import pde.fdm;
import math.sparse;
import io.plot.listplot;
import io.plot.film;
import config;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# The row: the theta-scheme residual and its three partial derivatives.
expr row_terms(uu, du, d2u, uold, sold, dtv, th, x, t, a) =
    fdm_theta_terms(mass, uu, uold, dtv,
                    space(uu, du, d2u, x, t, a), sold, th);

# S at one point as a NUMBER, out of column 0 of the same recipe.
expr space_terms(uu, du, d2u, x, t, a) = fdm_model(space(uu, du, d2u, x, t, a));

def row_at(uu: float, du: float, d2u: float, uold: float, sold: float,
           dtv: float, th: float, x: float, t: float,
           a: float) -> vector[float, 1]:
    var r: vector[float, 4] =
        row_terms(uu, du, d2u, uold, sold, dtv, th, x, t, a);
    return r;
::

def space_at(uu: float, du: float, d2u: float, x: float, t: float,
             a: float) -> vector[float, 1]:
    var r: vector[float, 4] = space_terms(uu, du, d2u, x, t, a);
    return r;
::

let n: int = 61;
let diffusivity: float = 1.0;
let dt: float = 0.004;
let nsteps: int = 50;
let theta: float = 0.5;
let order: int = scheme_order;

let ctl: fdm_control = fdm_control(max_iterations=1, min_step=1.e-12,
                                   damping=1.0, tolerance=1.e-10,
                                   solver_iterations=5000, restart=0,
                                   method=fm_gmres);

print("a filmed heat equation");
print("  grid points  ", n);
print("  time step    ", dt);
print("  steps        ", nsteps);
print("  theta        ", theta);
print("");

let grid: vector[float, 1] = fdm_grid(0., 1., n);
var u: vector[float, n];
var slope: vector[float, n];
var curv: vector[float, n];
var snew: vector[float, n];
var truth: vector[float, n];
var terms: matrix[float, n, 4];

for i in range(n):
    u[i] = sin(pi*grid[i]);
::
let d0: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
for i in range(n):
    var s0: vector[float, 4] =
        space_at(u[i], slope[i], curv[i], grid[i], 0., diffusivity);
    snew[i] = s0[0];
::
var hist: fdm_history = fdm_history_make(n, dt, 0.);
let primed: bool = fdm_history_prime(ref hist, u, snew, u, snew);

# THE FILM. Its options are the whole film's: every frame is drawn through
# them, so the axes cannot move between frames. The range is fixed here rather
# than autoscaled because this solution DECAYS - an autoscaled film would
# renormalise the peak at every step and show a pulse that never shrinks,
# which is the opposite of what the run does.
var reel: film = film_new(plot_options(
    width = 760.,
    height = 460.,
    title = "u_t = u_xx, decaying to zero",
    xlabel = "x",
    ylabel = "u(x, t)",
    xmin = 0., xmax = 1.,
    ymin = -0.05, ymax = 1.05,
    copyright = figure_copyright, licence = figure_licence),
    film_options(interval_ms = 60));

# The initial level is a frame too: a film that started at step 1 would not
# show the condition the run started from.
var first: plot = film_plot(reel);
for i in range(n):
    truth[i] = sin(pi*grid[i]);
::
plot_add(ref first, grid, u, curve_style(width = 2.), "computed");
plot_add(ref first, grid, truth, curve_style(dash = "6,4"), "exact");
let began: bool = film_frame(ref reel, first);

var failed: bool = false;
for s in range(nsteps):
    let tnew: float = hist.t + hist.dt;
    let d1: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
    for i in range(n):
        var t4: vector[float, 4];
        if (i == 0) or (i == n - 1):
            t4 = fdm_dirichlet(u[i], 0.);
        else:
            t4 = row_at(u[i], slope[i], curv[i], hist.uprev[i],
                        hist.sold[i], hist.dt, theta, grid[i], tnew,
                        diffusivity);
        ::
        terms[i, 0] = t4[0];
        terms[i, 1] = t4[1];
        terms[i, 2] = t4[2];
        terms[i, 3] = t4[3];
    ::
    let report: fdm_report = fdm_step(order, grid, terms, ref u, ctl);
    if report.status != ns_success:
        print("  the linear solve failed at step", s + 1);
        failed = true;
        break;
    ::
    let d2: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
    for i in range(n):
        var sn: vector[float, 4] =
            space_at(u[i], slope[i], curv[i], grid[i], tnew, diffusivity);
        snew[i] = sn[0];
    ::
    let advanced: bool = fdm_advance(ref hist, u, snew);

    # ONE FRAME PER STEP. `film_plot` hands out a plot already carrying the
    # film's options, so a frame never has to restate them - and cannot
    # disagree with the furniture that was drawn from them.
    var frame: plot = film_plot(reel);
    for i in range(n):
        truth[i] = exp(-hist.t) * sin(pi*grid[i]);
    ::
    plot_add(ref frame, grid, u, curve_style(width = 2.), "computed");
    plot_add(ref frame, grid, truth, curve_style(dash = "6,4"), "exact");
    let kept: bool = film_frame(ref reel, frame);
::

var worst: float = 0.;
for i in range(n):
    worst = max(worst, abs(u[i] - exp(-hist.t) * sin(pi*grid[i])));
::

if failed:
    print("  the run stopped after", hist.step, "of", nsteps, "steps");
else:
    print("  reached t =", hist.t, "in", hist.step, "steps");
::
print("  worst error  ", worst);
print("");

# The film, and what it holds. `film_dropped` is zero here, and printing it is
# how this example shows that the page carries the WHOLE run rather than as
# much of it as fitted.
print("  frames       ", film_count(reel));
print("  points       ", film_points(reel));
print("  dropped      ", film_dropped(reel));

# A first argument is a prefix to write the film under - the example checker
# passes `results/main`, so the page is kept beside the example as
# `results/main.heat.html` - and without one it is `heat.html` right here.
var page: string = "heat.html";
if argc() >= 1:
    page = argv(1) + ".heat.html";
::
let written: canvas_status = film_write(reel, page);
print("  film written ", film_ok(written));
print("");
print("Open " + page + " and press play, or drag the slider to a step.");
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the film is named from; without it the program writes
`heat.html` in the working directory. It prints:

```text
a filmed heat equation
  grid points   61
  time step     0.004
  steps         50
  theta         0.5

  reached t = 0.2 in 50 steps
  worst error   0.000172743

  frames        51
  points        6222
  dropped       0
  film written  true

Open results/main.heat.html and press play, or drag the slider to a step.
```

Crank-Nicolson on 61 points takes 50 steps of 0.004 to `t = 0.2`, with a worst
error against the manufactured solution of 1.7e-4. The film holds all 51 levels,
6,222 points, and dropped none: the page carries the whole run rather than as
much of it as fitted.

## Results

*Figure 1.* The heat equation as a film of all 51 time levels: press play, or drag the slider to a step. [Open the page](../../../../../examples/buchar/pde/10_fdm_evolution_film/results/main.heat.html).

Watching the same computation while it is still running, in a browser that stays
put while only the drawing inside it changes, is
[the served example](11_fdm_evolution_served.md).

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
