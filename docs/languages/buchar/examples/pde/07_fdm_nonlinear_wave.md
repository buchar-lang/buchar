<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A nonlinear wave: Newton inside every time step

A cubic restoring term makes the wave equation nonlinear, and each time step
becomes a nonlinear steady problem solved by Newton iteration. The result is
physics a linear equation cannot show: the period depends on the amplitude, and
a bigger wave runs faster. The energy column says the shortening belongs to the
equation and not to the integrator.

## What it demonstrates

- `fdm_newmark_terms` on a nonlinear model.
- The two-part Newton test, `fdm_step_converged` and `fdm_residual_rms`.
- A conserved energy to which the model contributes its own term, the quartic
  potential.
- The period measured from two interpolated zero crossings of the centre point,
  not read off a plot.
- Figures of the levels, the midpoint motion, the energy, and the Newton
  convergence inside three time steps, and a film of the run.

## How little is new

| Example | Adds | Problem |
| --- | --- | --- |
| [01](01_fdm_linear_static_solver.md) | fill and solve | steady, linear |
| [02](02_fdm_nonlinear_static_solver.md) | a Newton loop | steady, nonlinear |
| [05](05_fdm_parabolic_evolution.md) | a time loop instead | evolutionary, linear |
| [06](06_fdm_wave_energy.md) | two history levels, Newmark, energy | hyperbolic, linear |
| 07 | 06 with 02's Newton loop back inside it | hyperbolic, nonlinear |

There is no nonlinear time-stepping machinery, because a time step is a steady
problem and a nonlinear steady problem is what the second example already
solved.

## The problem

```text
u_tt = c2 u_xx - g u^3   on 0 < x < 1,   u(0) = u(1) = 0
u(x, 0) = A sin(pi x),   u_t(x, 0) = 0

energy density   e = (u_t^2 + c2 u_x^2) / 2 + g u^4 / 4
```

At `c2 = 1` the linear period of the first mode is exactly 2 whatever the
amplitude. The cubic term stiffens the medium where the amplitude is large.

## Two convergence tests

The step test asks whether the iteration has stopped moving, judging a point
near zero against an absolute tolerance and a large one against its own size - a
wave passes through zero twice a period at every point, exactly where a purely
relative test says nothing. The equation test asks whether the equation is
satisfied, by the root-mean-square of the assembled residual. A damped iteration
creeping towards the wrong answer passes the first and fails the second;
requiring both is cheap.

## The model and the program

```buchar
# The model, read while the program is compiled.
#
# THE PROBLEM. A nonlinear wave equation on [0, 1], with both ends held:
#
#     u_tt = c2 u_xx - g u^3,     u(0, t) = u(1, t) = 0
#     u(x, 0) = A sin(pi x),      u_t(x, 0) = 0
#
# This is the phi-to-the-fourth wave equation. The cubic term is a restoring
# force that grows faster than linearly, so the medium is STIFFER where the
# amplitude is large and the oscillation runs faster there. That is the whole
# physical content, and it is why the example varies the amplitude: a linear
# equation's period does not depend on how hard you hit it, and this one's
# does.
#
# THERE IS NO EXACT SOLUTION, AND THAT IS THE NORMAL CASE. A manufactured
# source could give one, but it would also inject energy, and the check this
# example needs is the same conserved quantity example 06 built. For this
# equation the conserved energy is
#
#     E = integral [ (1/2) u_t^2 + (c2/2) u_x^2 + (g/4) u^4 ] dx
#
# The first two terms are `fdm_wave_energy`'s; the quartic one belongs to this
# model and `main.bu` adds it. That split is deliberate - the module owns the
# part every wave equation has, and a model's own potential stays with the
# model.
#
# WHAT NEWTON IS FOR. `space` is nonlinear in `uu`, so the residual of a time
# step is nonlinear in the new level and one solve no longer lands on the
# answer. The step becomes exactly example 02's Newton iteration, wrapped in
# example 05's time loop. NOTHING IS LINEARISED BY HAND: `fdm_model` reads
# `space` and produces
#
#     dS/du = -3 g u^2,    dS/du' = 0,    dS/du'' = c2
#
# and `fdm_newmark_terms` combines them with the scheme's own weights. The
# quadratic convergence the run prints is the observable proof that the
# Jacobian is exact rather than approximate.
#
# A QUASILINEAR ALTERNATIVE, which is the shape of the nonlinear demo this
# corpus is ported from - an amplitude-dependent wave speed:
#
#     expr space(uu, du, d2u, c2, gg) =
#         (c2 + gg*uu*uu)*d2u + 2.*gg*uu*du*du;
#
# It is one line and the Jacobian follows as before, including the dS/du' term
# that the first form does not have. It is not the shipped model because
# `u_tt = (phi(u) u_x)_x` has no energy of the simple form above, so the
# printed energy would stop being the quantity that must stay flat - and an
# example whose own instrument does not apply teaches the wrong lesson.

module config;

# 2 is the three-point window, 4 the five-point one. The stencil derived from
# this is compile-time work, so this value is too.
expr scheme_order = 2;

# S, the space side. `uu`, `du` and `d2u` are the placeholder names `pde.fdm`
# recognises; `c2` is the squared wave speed and `gg` the cubic stiffness.
expr cube(t) = t^3;
expr space(uu, du, d2u, c2, gg) = c2*d2u - gg*cube(uu);

# The energy density whose integral must stay flat. The program computes the
# first two terms through `fdm_wave_energy` and the model's own potential, the
# quartic, through `potential` - so the printed density is the one integrated.
expr potential(uu, gg) = gg*uu^4/4.;
expr energy_density(ut, ux, uu, c2, gg) =
    (ut^2 + c2*ux^2)/2. + potential(uu, gg);

# The initial displacement; the medium starts at rest.
expr initial(x, A) = A*sin(pi*x);

# The one case with a closed form: at g = 0 the equation is linear and the
# first mode is a standing wave of period 2/c. The program draws it only when
# the run-time g is exactly zero, and for g > 0 draws its midpoint as the
# linear reference the nonlinear period is measured against.
expr standing_wave(x, t, A, c) = A*sin(pi*x)*cos(pi*c*t);

# The mass in front of u_tt.
expr mass2 = 1.;
```

```buchar
# A nonlinear wave equation: Newton inside the time loop.
#
#     u_tt = c2 u_xx - g u^3 on [0, 1],   u(0) = u(1) = 0
#
# Demonstrates: `fdm_newmark_terms` on a nonlinear model, the two-part Newton
# test (`fdm_step_converged` and `fdm_residual_rms`), a conserved energy that
# the model contributes a term to, and the amplitude-dependent period that is
# the physics a linear equation cannot show.
#
# THIS IS THE WHOLE CORPUS IN ONE PROGRAM, and the point is how little is new:
#
#     01  fill, solve                                 steady, linear
#     02  + a Newton loop                             steady, nonlinear
#     05  + a time loop instead                       evolutionary, linear
#     06  + two history levels, Newmark, energy       hyperbolic, linear
#     07  = 06 with 02's Newton loop back inside it   hyperbolic, NONLINEAR
#
# Every line below appears in one of those four. There is no nonlinear
# time-stepping machinery, because a time step is a steady problem and a
# nonlinear steady problem is what example 02 already solved.
#
# THE TWO CONVERGENCE TESTS, and why one is not enough. This is taken from the
# nonlinear evolutionary demos this corpus is ported from, which run both:
#
#   the STEP test    has the iteration stopped moving?
#                    mean[ du^2 - (rel u^2 + abs) ] < 0, so a point near zero
#                    is judged against an absolute tolerance and a large one
#                    against its own size. A wave passes through zero twice a
#                    period at every point, which is exactly where a purely
#                    relative test says nothing.
#
#   the EQUATION test is the equation actually satisfied?
#                    the root-mean-square of the assembled residual.
#
# A damped iteration creeping toward the wrong answer passes the first and
# fails the second; a well-scaled problem far from convergence can pass the
# second early in a step. Requiring both is cheap and the demos require both.
#
# WHAT TO WATCH IN THE NEWTON TABLE. Within one time step the size of the
# Newton update should fall by roughly its own square each iteration, which is
# quadratic convergence and the observable signature of an EXACT Jacobian.
# Nobody wrote that Jacobian; `@d` did, from `space` in `config.bu`, while
# compiling. A Jacobian that is close but not exact converges linearly instead,
# and the table and the `newton` figure would show it immediately.
#
# THE SETTINGS FILE AND THE CONFIG SET. The run-time numbers come from a text
# file named on the command line, or from `fdm_run.txt` when no name is given,
# which is written with the defaults below if it is not there yet.
# `tests/examples/check_examples.py` runs the built executable once per config
# in `configs/`, from this directory, as
#
#     main.exe configs/<name>.txt results/<name>.solution.txt results/<name>
#
# and keeps what it wrote and printed under `results/`, which is tracked. The
# third argument is a prefix the figures are named from: `<name>.film.html`,
# about eighty frames of the run; `<name>.levels.svg`, six time levels;
# `<name>.midpoint.svg`, u(0.5, t) against the linear motion;
# `<name>.energy.svg`, the relative energy drift; and `<name>.newton.svg`, the
# Newton convergence inside three time steps.
#
#     row 0   grid points
#     row 1   c2, the squared wave speed
#     row 2   dt, the time step
#     row 3   number of steps
#     row 4   beta
#     row 5   g, the cubic stiffness
#     row 6   A, the initial amplitude
#     row 7   Newton step tolerance, ABSOLUTE and in SQUARED units
#     row 8   the Newton iteration cap
#     row 9   the linear solver's relative tolerance
#
# THE NUMBERS TO CHECK, all measured by the shipped configs at c2 = 1, where
# the LINEAR period of the first mode is exactly 2 whatever the amplitude:
#
#     config              A       measured period    energy drift   Newton
#     004 linear limit    1.0     2.00004            -9.7e-7        2
#     002 weakly nonlin   0.125   1.9831             -7.0e-7        2 or 3
#     001 baseline        1.0     1.41013            +9.0e-6        3
#     003 strongly nonlin 2.0     0.95154            +3.1e-4        3
#
# READ THE PERIOD COLUMN. It is the physics: a linear medium's period does not
# depend on how hard you hit it, and every row here but the first is a period
# that does. The cubic term stiffens the medium where the amplitude is large,
# so a bigger wave runs faster - a factor of two across these four runs. The
# period is measured from two interpolated zero crossings of the centre point,
# not read off a plot.
#
# READ THE ENERGY COLUMN BESIDE IT. It stays at the 1e-5 level while the period
# changes by a factor of two, which is what says the shortening is the equation
# and not the integrator losing hold of it. The strongly nonlinear row is the
# largest drift at 3e-4, and it is the row where the step resolves the shortest
# period least well.
#
# AND THE NEWTON COLUMN. Three iterations a step at the larger amplitudes, two
# or three at the smallest, with the update falling by roughly its own square
# each time. The linear config takes two: one to land on the answer and one to
# confirm it, whose update comes out exactly zero.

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

# The row: the Newmark residual and its three partial derivatives. S at the new
# level is passed SYMBOLICALLY so `fdm_model` differentiates through it, which
# is where the Newton Jacobian comes from; the two stored levels are numbers.
expr row_terms(uu, du, d2u, uold, uolder, sold, solder, dtv, bt, c2, gg) =
    fdm_newmark_terms(mass2, 0., uu, uold, uolder, dtv,
                      space(uu, du, d2u, c2, gg), sold, solder, bt);

# S at one point as a NUMBER, out of column 0 of the same recipe.
expr space_terms(uu, du, d2u, c2, gg) = fdm_model(space(uu, du, d2u, c2, gg));

def row_at(uu: float, du: float, d2u: float, uold: float, uolder: float,
           sold: float, solder: float, dtv: float, bt: float, c2: float,
           gg: float) -> vector[float, 1]:
    var r: vector[float, 4] = row_terms(uu, du, d2u, uold, uolder, sold,
                                        solder, dtv, bt, c2, gg);
    return r;
::

def space_at(uu: float, du: float, d2u: float, c2: float,
             gg: float) -> vector[float, 1]:
    var r: vector[float, 4] = space_terms(uu, du, d2u, c2, gg);
    return r;
::

# One line of the "derived" block: a name, the text the compiler rendered for
# it while compiling, and what it is for.
def derived(name: string, value: string, meaning: string) -> void:
    print("  " + fmt_left(name, 10) + fmt_left(value, 38) + meaning);
::

# A colour between a light and a dark blue, so successive time levels darken
# towards the last one and the eye reads the order without a legend.
def hex_byte(v: int) -> string:
    let digits: string = "0123456789abcdef";
    return string[v // 16..v // 16](digits) + string[v % 16..v % 16](digits);
::

def ramp(f: float) -> string:
    let r: int = int(round(158. + f * (8. - 158.)));
    let g: int = int(round(202. + f * (48. - 202.)));
    let b: int = int(round(225. + f * (107. - 225.)));
    return "#" + hex_byte(r) + hex_byte(g) + hex_byte(b);
::

# The diagnostic colours, one per watched Newton step.
def diag_colour(j: int) -> string:
    if j == 0:
        return "#3b6ea5";
    ::
    if j == 1:
        return "#2e8b57";
    ::
    return "#7d3c98";
::

# How many points a curve keeps when every `stride`-th grid point is drawn,
# the last one included whether or not the stride lands on it.
def sample_count(count: int, stride: int) -> int:
    if ((count - 1) % stride) == 0:
        return (count - 1) // stride + 1;
    ::
    return (count - 1) // stride + 2;
::

def sample_index(j: int, count: int, stride: int) -> int:
    return min(j * stride, count - 1);
::

def sample_label(count: int, stride: int) -> string:
    if stride == 1:
        return "computed, " + str(count) + " points";
    ::
    return "computed (every " + str(stride) + "th of " + str(count)
           + " points)";
::

# The energy: the module's linear part, plus this model's quartic potential.
# `fdm_wave_energy` knows about u_t and u_x because every wave equation has
# them; g u^4/4 belongs to this equation and is added here, from the same
# `potential` the "derived" block prints.
def quartic_energy(gg: float, spacing: float, count: int,
                   unew: vector[float, 1],
                   uold: vector[float, 1]) -> float:
    var total: float = 0.;
    for i in range(count):
        var w: float = spacing;
        if (i == 0) or (i == count - 1):
            w = 0.5 * spacing;
        ::
        let mid: float = 0.5 * (unew[i] + uold[i]);
        total = total + w * potential(mid, gg);
    ::
    return total;
::

# The standing wave of `config.bu` as a number, for g = 0 and for the linear
# reference drawn beside the centre point. `initial` and `standing_wave` there
# are what the problem block prints; an `expr` holding `sin` of a formal does
# not become a float here, so the same formulas are written out once more.
def standing(xv: float, tv: float, amp: float, cv: float) -> float:
    return amp * sin(pi*xv) * cos(pi*cv*tv);
::

# grid points, c2, dt, steps, beta, g, A, step tol, Newton cap, solver tol
var settings: vector[float, 10] =
    [161., 1.0, 0.0025, 800., 0.25, 20., 1.0, 1.e-24, 20., 1.e-10];
let run_file: string = fdm_settings_path("fdm_run.txt");
let loaded: bool = fdm_settings(run_file, ref settings);
let n: int = int(settings[0]);
let csq: float = settings[1];
let dt: float = settings[2];
let nsteps: int = int(settings[3]);
let beta: float = settings[4];
let cubic: float = settings[5];
let amplitude: float = settings[6];
let step_tol: float = settings[7];
let newton_cap: int = int(settings[8]);
let solver_tolerance: float = settings[9];
let order: int = scheme_order;
let speed: float = sqrt(csq);

# `step_absolute` switches `fdm_step_converged` from the mean-relative test to
# the blended one. `step_relative` stays at zero here because the amplitude is
# order one and a purely absolute step test is the honest one for a field that
# crosses zero everywhere twice a period.
let ctl: fdm_control = fdm_control(max_iterations=newton_cap,
                                   min_step=1.e-12, damping=1.0,
                                   tolerance=solver_tolerance,
                                   solver_iterations=5000, restart=0,
                                   method=fm_gmres,
                                   step_relative=0., step_absolute=step_tol);

let grid: vector[float, 1] = fdm_grid(0., 1., n);
let h: float = grid[1] - grid[0];

print("Example 07 - a nonlinear wave equation, Newton inside every time step");
print(fmt_repeat("=", 72));
print("");

# THE PROBLEM, AS THE COMPILER READ IT. Each right-hand side is `@text` of an
# `expr` in `config.bu`, rendered while compiling.
print("The problem  (ux = u', uxx = u'', utt = d2u/dt2)");
print("  utt        = " + @text(space(u, ux, uxx, c2, g))
      + ",   0 < x < 1,  t > 0");
print("  u(0, t)    = " + fmt_left("0", 24) + "Dirichlet");
print("  u(1, t)    = " + fmt_left("0", 24) + "Dirichlet");
print("  u(x, 0)    = " + fmt_left(@text(initial(x, A)), 24)
      + "the initial displacement");
print("  ut(x, 0)   = " + fmt_left("0", 24) + "released from rest");
print("  exact u    none while g != 0; at g = 0, with c = sqrt(c2),");
print("             " + @text(standing_wave(x, t, A, c)));
print("");

# WHAT THE COMPILER DERIVED. `dS/du` is the cubic linearised, and it reaches
# the Newton diagonal as `dR/du` through the Newmark weight beta. The Newmark
# row itself is written out by hand below: `@text` renders it faithfully, but
# with the zero damping term and the unit mass still in it, which reads worse
# than the formula it is.
print("What the compiler derived");
derived("S(u)", @text(space(u, ux, uxx, c2, g)), "the space side");
derived("dS/du", @text(@d[u](space(u, ux, uxx, c2, g))),
        "the linearised cubic");
print("  R         (u - 2 u1 + u2)/dt^2"
      + " - (beta S + (1 - 2 beta) S1 + beta S2)");
derived("dR/du", @text(@d[u](fdm_newmark_residual(mass2, 0., u, u1, u2, dt,
                             space(u, ux, uxx, c2, g), S1, S2, beta))),
        "the Newton diagonal");
derived("dR/duxx", @text(@d[uxx](fdm_newmark_residual(mass2, 0., u, u1, u2,
                               dt, space(u, ux, uxx, c2, g), S1, S2, beta))),
        "weights the u'' stencil");
derived("e", @text(energy_density(ut, ux, u, c2, g)), "energy density");
if order == 2:
    derived("h^2 u''", @text(fd_d2_3({-1., 0., 1.})), "centred, offsets -1..1");
else:
    derived("h^2 u''", @text(fd_d2_5({-2., -1., 0., 1., 2.})),
            "centred, offsets -2..2");
::
print("  u1, u2 and S1, S2: the two stored levels.  Each Newton step solves");
print("  J du = -R,  J_ij = dR/du [j = i] + dR/duxx w2_j / h^2");
print("");

print("Run settings");
if loaded:
    print("  read from      " + run_file);
else:
    print("  no settings file - wrote " + run_file + " with the defaults");
::
print("  scheme order   " + str(order));
print("  grid points    " + str(n) + "   (h = " + fmt_fixed(h, 5) + ")");
print("  c2             " + str(csq) + "   (the squared wave speed)");
print("  time step dt   " + str(dt) + ",  " + str(nsteps)
      + " steps,  Newmark beta = " + str(beta));
print("  cubic g        " + str(cubic) + ",  amplitude A = " + str(amplitude));
print("  Newton cap     " + str(newton_cap) + "   (step test: mean du^2 < "
      + fmt_sci(step_tol, 0) + ")");
print("");

var u: vector[float, n];
var slope: vector[float, n];
var curv: vector[float, n];
var snew: vector[float, n];
var v0: vector[float, n];
var older: vector[float, n];
var space_older: vector[float, n];
var c2vec: vector[float, n];
var before: vector[float, n];
var terms: matrix[float, n, 4];

for i in range(n):
    u[i] = amplitude * sin(pi*grid[i]);
    v0[i] = 0.;
    c2vec[i] = csq;
::

let d0: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
for i in range(n):
    var s0: vector[float, 4] =
        space_at(u[i], slope[i], curv[i], c2vec[i], cubic);
    snew[i] = s0[0];
::
let started: bool = fdm_start_older(u, v0, snew, mass2, 0., dt, ref older);
let d1: bool = fdm_derivatives(order, grid, older, ref slope, ref curv);
for i in range(n):
    var sm: vector[float, 4] =
        space_at(older[i], slope[i], curv[i], c2vec[i], cubic);
    space_older[i] = sm[0];
::

var hist: fdm_history = fdm_history_make(n, dt, 0.);
let primed: bool = fdm_history_prime(ref hist, u, snew, older, space_older);

let energy0: float = fdm_wave_energy(order, grid, c2vec, mass2, u, older,
                                     dt, beta)
                   + quartic_energy(cubic, h, n, u, older);

var peak0: float = 0.;
for i in range(n):
    peak0 = max(peak0, abs(u[i]));
::
var peak_limit: float = 10. * peak0;
if peak0 <= 0.:
    peak_limit = 1.e3;
::
var peak: float = peak0;

# THE PERIOD, MEASURED. The centre point oscillates; the time between two
# successive zero crossings of it is half a period. A linear equation gives the
# same answer whatever A is - the period of u_tt = c2 u_xx for the first mode
# is 2/c, independent of amplitude. This one does not, and printing the number
# is how the example shows it rather than claims it. The crossing time is
# interpolated between the two levels that straddle it, so the answer is not
# quantised to the step.
let centre: int = (n - 1) // 2;
var crossings: int = 0;
var t_first: float = 0.;
var t_second: float = 0.;
var previous_centre: float = u[centre];

# WHAT IS KEPT FOR THE FIGURES. u(0.5, t) and the energy at every level; the
# whole field at about eighty levels for the film and at six, spread over the
# first half of the run, for the levels figure - later ones would lie on top of
# earlier ones once a period has passed; and the size of every Newton update
# in three representative steps - the first, the middle and the last.
let film_every: int = max(1, (nsteps + 79) // 80);
let frames: int = nsteps // film_every + 1;
var film_u: matrix[float, frames, n];
var film_t: vector[float, frames];
let nlevels: int = 6;
var level_step: vector[float, nlevels];
for j in range(nlevels):
    level_step[j] = float((j * nsteps) // (2 * (nlevels - 1)));
::
var level_u: matrix[float, nlevels, n];
var mid_of: vector[float, nsteps + 1];
var drift_of: vector[float, nsteps + 1];
var time_of: vector[float, nsteps + 1];
var watch_step: vector[float, 3] =
    [1., float(max(1, nsteps // 2)), float(nsteps)];
var watch_count: vector[float, 3];
var watch_norm: matrix[float, 3, max(1, newton_cap)];

for i in range(n):
    film_u[0, i] = u[i];
    level_u[0, i] = u[i];
::
mid_of[0] = u[centre];

print("Time stepping");
print("  " + fmt_right("step", 6) + fmt_right("t", 8) + fmt_right("energy", 12)
      + fmt_right("rel. drift", 12) + fmt_right("u(0.5, t)", 12)
      + fmt_right("Newton", 8));
print("  " + fmt_repeat("-", 58));
print("  " + fmt_right("0", 6) + fmt_right(fmt_fixed(0., 3), 8)
      + fmt_right(fmt_fixed(energy0, 6), 12) + fmt_right(fmt_sci(0., 2), 12)
      + fmt_right(fmt_fixed(u[centre], 6), 12));

let report_every: int = max(1, nsteps // 8);
var failed: bool = false;
var diverged: bool = false;
var capped: int = 0;
var total_iterations: int = 0;
var fewest: int = newton_cap;
var most: int = 0;
var worst_drift: float = 0.;

for s in range(nsteps):
    var taken: int = 0;
    var settled: bool = false;
    var watched: int = -1;
    for j in range(3):
        if int(watch_step[j]) == s + 1:
            watched = j;
        ::
    ::
    # THE NEWTON LOOP. Identical to example 02's, inside the time loop.
    for iteration in range(newton_cap):
        let d2: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
        for i in range(n):
            var t4: vector[float, 4];
            if (i == 0) or (i == n - 1):
                t4 = fdm_dirichlet(u[i], 0.);
            else:
                t4 = row_at(u[i], slope[i], curv[i], hist.uprev[i],
                            hist.uprev2[i], hist.sold[i], hist.solder[i],
                            hist.dt, beta, c2vec[i], cubic);
            ::
            terms[i, 0] = t4[0];
            terms[i, 1] = t4[1];
            terms[i, 2] = t4[2];
            terms[i, 3] = t4[3];
            before[i] = u[i];
        ::
        let equation_rms: float = fdm_residual_rms(terms);
        let rep: fdm_report = fdm_step(order, grid, terms, ref u, ctl);
        taken = iteration + 1;
        if rep.status != ns_success:
            print("  the linear solve failed at step " + str(s + 1));
            if peak > 2. * peak0:
                print("    the solution had already grown to "
                      + fmt_sci(peak, 3)
                      + " - this is instability, not a tolerance problem");
            else:
                print("    try a looser row 9: a relative tolerance below");
                print("    norm(A) * eps is unreachable, and 1/h^2 raises");
                print("    norm(A) as the grid refines.");
            ::
            failed = true;
            break;
        ::
        # The size of this update, as the root-mean-square of du - the quantity
        # whose square the step test compares with row 7.
        if watched >= 0:
            var moved: float = 0.;
            for i in range(n):
                moved = moved + (u[i] - before[i]) * (u[i] - before[i]);
            ::
            watch_norm[watched, iteration] = sqrt(moved / float(n));
            watch_count[watched] = float(taken);
        ::
        # BOTH tests, as described at the top of this file.
        if fdm_step_converged(rep, ctl) and (equation_rms < 1.e-6):
            settled = true;
            break;
        ::
    ::
    if failed:
        break;
    ::
    total_iterations = total_iterations + taken;
    fewest = min(fewest, taken);
    most = max(most, taken);
    if not settled:
        capped = capped + 1;
    ::

    let d3: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
    for i in range(n):
        var sn: vector[float, 4] =
            space_at(u[i], slope[i], curv[i], c2vec[i], cubic);
        snew[i] = sn[0];
    ::
    let advanced: bool = fdm_advance(ref hist, u, snew);

    # A zero crossing of the centre point, located between the two levels.
    let now_centre: float = u[centre];
    if (previous_centre * now_centre) < 0.:
        let fraction: float = abs(previous_centre)
                            / (abs(previous_centre) + abs(now_centre));
        let t_cross: float = hist.t - dt + fraction * dt;
        crossings = crossings + 1;
        if crossings == 1:
            t_first = t_cross;
        ::
        if crossings == 2:
            t_second = t_cross;
        ::
    ::
    previous_centre = now_centre;

    peak = 0.;
    for i in range(n):
        peak = max(peak, abs(u[i]));
    ::
    if peak > peak_limit:
        print("  the peak reached " + fmt_sci(peak, 3) + " against a limit of "
              + fmt_sci(peak_limit, 3) + " at step " + str(s + 1));
        print("  the run is unstable and was stopped");
        diverged = true;
        break;
    ::

    let energy_now: float = fdm_wave_energy(order, grid, c2vec, mass2,
                              hist.uprev, hist.uprev2, dt, beta)
                          + quartic_energy(cubic, h, n, hist.uprev,
                                           hist.uprev2);
    let drift: float = (energy_now - energy0) / energy0;
    worst_drift = max(worst_drift, abs(drift));
    mid_of[s + 1] = u[centre];
    drift_of[s + 1] = drift;
    time_of[s + 1] = hist.t;
    if ((s + 1) % film_every) == 0:
        let f: int = (s + 1) // film_every;
        film_t[f] = hist.t;
        for i in range(n):
            film_u[f, i] = u[i];
        ::
    ::
    for j in range(nlevels):
        if int(level_step[j]) == s + 1:
            for i in range(n):
                level_u[j, i] = u[i];
            ::
        ::
    ::

    if ((s + 1) % report_every) == 0:
        print("  " + fmt_right(str(s + 1), 6)
              + fmt_right(fmt_fixed(hist.t, 3), 8)
              + fmt_right(fmt_fixed(energy_now, 6), 12)
              + fmt_right(fmt_sci(drift, 2), 12)
              + fmt_right(fmt_fixed(u[centre], 6), 12)
              + fmt_right(str(taken), 8));
    ::
::
print("");

if failed:
    print("  the run stopped after " + str(hist.step) + " of " + str(nsteps)
          + " steps");
else:
    if diverged:
        print("  the run diverged after " + str(hist.step) + " of "
              + str(nsteps) + " steps");
    ::
::

if (not failed) and (not diverged):
    # THE NEWTON ITERATION INSIDE A STEP, for three representative steps. Each
    # column is one time step and each row one Newton iteration, so reading
    # down a column is watching one steady nonlinear problem converge.
    var deepest: int = 0;
    for j in range(3):
        deepest = max(deepest, int(watch_count[j]));
    ::
    print("Newton iteration within a step  (rms of the update du)");
    var head: string = "  " + fmt_right("k", 4);
    for j in range(3):
        head = head + fmt_right("step " + str(int(watch_step[j])), 14);
    ::
    print(head);
    print("  " + fmt_repeat("-", 46));
    for k in range(deepest):
        var line: string = "  " + fmt_right(str(k + 1), 4);
        for j in range(3):
            if k < int(watch_count[j]):
                line = line + fmt_right(fmt_sci(watch_norm[j, k], 3), 14);
            else:
                line = line + fmt_right("-", 14);
            ::
        ::
        print(line);
    ::
    print("  iterations per step: fewest " + str(fewest) + ", most "
          + str(most) + ", mean "
          + fmt_fixed(float(total_iterations) / float(nsteps), 2) + ",  "
          + str(total_iterations) + " in all");
    if capped > 0:
        print("  " + str(capped) + " of " + str(nsteps)
              + " steps stopped at the cap without passing both tests");
    ::
    print("");

    # At g = 0 the equation is linear and the standing wave is exact, so the
    # final level can be measured against it.
    let linear: bool = cubic == 0.;
    var exact_u: vector[float, n];
    var worst: float = 0.;
    for i in range(n):
        exact_u[i] = standing(grid[i], hist.t, amplitude, speed);
        worst = max(worst, abs(u[i] - exact_u[i]));
    ::

    print("Solution at t = " + fmt_fixed(hist.t, 3));
    if linear:
        print("  " + fmt_right("x", 8) + fmt_right("computed", 14)
              + fmt_right("exact", 14) + fmt_right("error", 12));
        print("  " + fmt_repeat("-", 48));
    else:
        print("  " + fmt_right("x", 8) + fmt_right("computed", 14));
        print("  " + fmt_repeat("-", 22));
    ::
    for k in range(5):
        let i: int = k * ((n - 1) // 4);
        var line: string = "  " + fmt_right(fmt_fixed(grid[i], 4), 8)
                           + fmt_right(fmt_fixed(u[i], 8), 14);
        if linear:
            line = line + fmt_right(fmt_fixed(exact_u[i], 8), 14)
                   + fmt_right(fmt_sci(u[i] - exact_u[i], 2), 12);
        ::
        print(line);
    ::
    if linear:
        print("  largest |error| against the standing wave: "
              + fmt_sci(worst, 3));
    ::
    let energy1: float = fdm_wave_energy(order, grid, c2vec, mass2,
                           hist.uprev, hist.uprev2, dt, beta)
                       + quartic_energy(cubic, h, n, hist.uprev,
                                        hist.uprev2);
    print("  energy, start and end:   " + fmt_fixed(energy0, 6) + "  "
          + fmt_fixed(energy1, 6));
    print("  relative energy drift:   "
          + fmt_sci((energy1 - energy0) / energy0, 2)
          + " at the end,  " + fmt_sci(worst_drift, 2) + " at most");
    if crossings >= 2:
        print("  measured period:         "
              + fmt_fixed(2. * (t_second - t_first), 5)
              + "   (linear, g = 0: " + fmt_fixed(2. / speed, 5) + ")");
    else:
        print("  period not measured: the run covered " + str(crossings)
              + " zero crossings of the centre, and two are needed");
    ::

    # THE SOLUTION FILE, one row per grid point at the final time, the columns
    # named on standard output because `savetxt` writes numbers only.
    if argc() >= 2:
        var solution: matrix[float, n, 2];
        for i in range(n):
            solution[i, 0] = grid[i];
            solution[i, 1] = u[i];
        ::
        let written := savetxt(argv(2), solution, "whitespace", 12);
        print("");
        print("Files");
        if written == io_success:
            print("  " + fmt_left(argv(2), 52) + "x, u at the final time");
        else:
            print("  could not write " + argv(2));
        ::
    ::

    # THE FIGURES, named from the prefix in the third argument. The computed
    # field is drawn with markers on every fourth grid point, the closed form
    # at g = 0 as a dashed line on a fine grid. The film's range is fixed and
    # taken over EVERY frame, so the axes stand still while the wave moves.
    if argc() >= 3:
        let stem: string = argv(3);
        let fine: int = 101;
        let xs: vector[float, 1] = fdm_grid(0., 1., fine);
        let stride: int = max(1, (n - 1) // 40);
        let kept: int = sample_count(n, stride);
        var gx: vector[float, kept];
        for j in range(kept):
            gx[j] = grid[sample_index(j, n, stride)];
        ::
        var lo: float = 0.;
        var hi: float = 0.;
        for f in range(frames):
            for i in range(n):
                lo = min(lo, film_u[f, i]);
                hi = max(hi, film_u[f, i]);
            ::
        ::
        let pad: float = 0.06 * (hi - lo);
        let title: string = "utt = c2 uxx - g u^3,   c2 = " + str(csq)
                            + ",  g = " + str(cubic) + ",  A = "
                            + str(amplitude);

        # The film: one frame per stored level, the starting one included.
        var reel: film = film_new(plot_options(
            width = 720., height = 440., title = title,
            xlabel = "x", ylabel = "u(x, t)", xmin = 0., xmax = 1.,
            ymin = lo - pad, ymax = hi + 3. * pad,
            copyright = figure_copyright, licence = figure_licence),
            film_options(interval_ms = 80));
        for f in range(frames):
            var frame: plot = film_plot(reel);
            var row: vector[float, kept];
            for j in range(kept):
                row[j] = film_u[f, sample_index(j, n, stride)];
            ::
            plot_add(ref frame, gx, row,
                     curve_style(colour = "#3b6ea5", width = 1.5, marker = 3.),
                     sample_label(n, stride));
            if linear:
                var ys: vector[float, fine];
                for i in range(fine):
                    ys[i] = standing(xs[i], film_t[f], amplitude, speed);
                ::
                plot_add(ref frame, xs, ys,
                         curve_style(colour = "#c0392b", width = 1.5,
                                     dash = "7,4"),
                         "exact standing wave");
            ::
            # Epilog text is centred on its point, which here is above the
            # curves in the headroom the film's range leaves for it.
            plot_epilog_text(ref frame, 0.5, hi + 1.8 * pad,
                             "t = " + fmt_fixed(film_t[f], 3), "#222222", 13.);
            let taken_frame: bool = film_frame(ref reel, frame);
        ::
        let s1: canvas_status = film_write(reel, stem + ".film.html");

        # Six time levels of the first half of the run in one figure, light to
        # dark in time.
        var p: plot = plot_new(plot_options(
            width = 720., height = 440., title = title,
            xlabel = "x", ylabel = "u(x, t)", xmin = 0., xmax = 1.,
            ymin = lo - pad, ymax = hi + 5. * pad,
            copyright = figure_copyright, licence = figure_licence));
        for j in range(nlevels):
            var row: vector[float, kept];
            for i in range(kept):
                row[i] = level_u[j, sample_index(i, n, stride)];
            ::
            let when: float = level_step[j] * dt;
            plot_add(ref p, gx, row,
                     curve_style(colour = ramp(float(j) / float(nlevels - 1)),
                                 width = 1.3, marker = 3.),
                     "t = " + fmt_fixed(when, 3));
            if linear:
                var ys: vector[float, fine];
                for i in range(fine):
                    ys[i] = standing(xs[i], when, amplitude, speed);
                ::
                var tag: string = "";
                if j == nlevels - 1:
                    tag = "exact";
                ::
                plot_add(ref p, xs, ys,
                         curve_style(colour = "#c0392b", width = 1.5,
                                     dash = "7,4"),
                         tag);
            ::
        ::
        let s2: canvas_status = plot_write_svg(p, stem + ".levels.svg");

        # The centre point over time, against the motion it would have at
        # g = 0 - the exact solution when g IS zero, a reference otherwise. The
        # nonlinear period is the gap that opens between the two.
        let every: int = max(1, (nsteps + 49) // 50);
        let marks: int = sample_count(nsteps + 1, every);
        var mt: vector[float, marks];
        var mu: vector[float, marks];
        var md: vector[float, marks];
        for j in range(marks):
            let k: int = sample_index(j, nsteps + 1, every);
            mt[j] = time_of[k];
            mu[j] = mid_of[k];
            md[j] = drift_of[k];
        ::
        let tfine: int = 401;
        let ts: vector[float, 1] = fdm_grid(0., time_of[nsteps], tfine);
        var ms: vector[float, tfine];
        for i in range(tfine):
            ms[i] = standing(0.5, ts[i], amplitude, speed);
        ::
        var steps_label: string = "computed, every step";
        if every > 1:
            steps_label = "computed (every " + str(every) + "th step)";
        ::
        let mpad: float = 0.06 * 2. * amplitude;
        var mtitle: string = "the centre point u(0.5, t)";
        if not linear:
            mtitle = mtitle + ":  the period depends on A";
        ::
        var m: plot = plot_new(plot_options(
            width = 720., height = 360.,
            title = mtitle,
            xlabel = "t", ylabel = "u(0.5, t)", xmin = 0.,
            xmax = time_of[nsteps],
            ymin = -amplitude - mpad, ymax = amplitude + 6. * mpad,
            copyright = figure_copyright, licence = figure_licence));
        plot_add(ref m, mt, mu,
                 curve_style(colour = "#3b6ea5", width = 1.3, marker = 3.),
                 steps_label);
        if linear:
            plot_add(ref m, ts, ms,
                     curve_style(colour = "#c0392b", width = 1.5,
                                 dash = "7,4"),
                     "exact standing wave");
        else:
            plot_add(ref m, ts, ms,
                     curve_style(colour = "#999999", width = 1., dash = "3,3"),
                     "linear motion, g = 0,  period "
                     + fmt_fixed(2. / speed, 3));
        ::
        let s3: canvas_status = plot_write_svg(m, stem + ".midpoint.svg");

        # The energy, as the relative drift from its starting value.
        var q: plot = plot_new(plot_options(
            width = 720., height = 360.,
            title = "relative energy drift  (E(t) - E(0)) / E(0)",
            xlabel = "t", ylabel = "drift", xmin = 0.,
            xmax = time_of[nsteps], legend = false,
            copyright = figure_copyright, licence = figure_licence));
        plot_add(ref q, mt, md,
                 curve_style(colour = "#3b6ea5", width = 1.3, marker = 3.),
                 steps_label);
        let s4: canvas_status = plot_write_svg(q, stem + ".energy.svg");

        # THE SPEED OF CONVERGENCE INSIDE A STEP. One curve per watched step,
        # the size of each Newton update on a decade axis: quadratic
        # convergence shows as a curve that steepens, each value near the
        # square of the one before. An update that came out EXACTLY zero has
        # no place on a decade axis, so it is named in text where it would be.
        let tol_line: float = sqrt(step_tol);
        var ylo: float = tol_line;
        var yhi: float = tol_line;
        for j in range(3):
            for k in range(int(watch_count[j])):
                if watch_norm[j, k] > 0.:
                    ylo = min(ylo, watch_norm[j, k]);
                    yhi = max(yhi, watch_norm[j, k]);
                ::
            ::
        ::
        var r: plot = plot_new(plot_options(
            width = 720., height = 440.,
            title = "Newton convergence inside a time step",
            xlabel = "Newton iteration k", ylabel = "rms of the update du",
            logy = true, xmin = 0., xmax = float(deepest) + 1.,
            ymin = ylo / 100., ymax = yhi * 1000., xticks = deepest + 1,
            copyright = figure_copyright, licence = figure_licence));
        var gk: vector[float, 2] = [0., float(deepest) + 1.];
        var gt: vector[float, 2] = [tol_line, tol_line];
        plot_add(ref r, gk, gt,
                 curve_style(colour = "#999999", width = 1., dash = "3,3"),
                 "step test, rms " + fmt_sci(tol_line, 0));
        var zero_at: vector[float, max(1, deepest)];
        for j in range(3):
            let count: int = int(watch_count[j]);
            var ks: vector[float, count];
            var vs: vector[float, count];
            for k in range(count):
                ks[k] = float(k + 1);
                vs[k] = watch_norm[j, k];
                if watch_norm[j, k] <= 0.:
                    zero_at[k] = 1.;
                ::
            ::
            plot_add(ref r, ks, vs,
                     curve_style(colour = diag_colour(j), width = 1.3,
                                 marker = 3.5),
                     "step " + str(int(watch_step[j])) + ",  t = "
                     + fmt_fixed(watch_step[j] * dt, 4));
        ::
        for k in range(deepest):
            if zero_at[k] > 0.:
                plot_epilog_text(ref r, float(k + 1), ylo / 10.,
                                 "du = 0 exactly", "#222222", 12.);
            ::
        ::
        let s5: canvas_status = plot_write_svg(r, stem + ".newton.svg");

        if film_ok(s1) and plot_ok(s2) and plot_ok(s3) and plot_ok(s4)
                and plot_ok(s5) and (film_dropped(reel) == 0):
            print("  " + fmt_left(stem + ".film.html", 52)
                  + "the wave, " + str(frames) + " frames");
            print("  " + fmt_left(stem + ".levels.svg", 52)
                  + "six time levels");
            print("  " + fmt_left(stem + ".midpoint.svg", 52)
                  + "u(0.5, t) and its period");
            print("  " + fmt_left(stem + ".energy.svg", 52)
                  + "the energy drift");
            print("  " + fmt_left(stem + ".newton.svg", 52)
                  + "Newton inside three steps");
        else:
            print("  could not write the figures under " + stem);
        ::
    ::
::

# Output:
#
#   Example 07 - a nonlinear wave equation, Newton inside every time step
#   ========================================================================
#
#   The problem  (ux = u', uxx = u'', utt = d2u/dt2)
#     utt        = c2 * uxx - g * u^3,   0 < x < 1,  t > 0
#     u(0, t)    = 0                       Dirichlet
#     u(1, t)    = 0                       Dirichlet
#     u(x, 0)    = A * sin(pi * x)         the initial displacement
#     ut(x, 0)   = 0                       released from rest
#     exact u    none while g != 0; at g = 0, with c = sqrt(c2),
#                A * sin(pi * x) * cos(pi * c * t)
#
#   What the compiler derived
#     S(u)      c2 * uxx - g * u^3                    the space side
#     dS/du     -3 * u^2 * g                          the linearised cubic
#     R         (u - 2 u1 + u2)/dt^2 - (beta S + (1 - 2 beta) S1 + beta S2)
#     dR/du     3 * u^2 * beta * g + 1 / dt^2         the Newton diagonal
#     dR/duxx   -beta * c2                            weights the u'' stencil
#     e         (ut^2 + c2 * ux^2) / 2 + g * u^4 / 4  energy density
#     h^2 u''   {1, -2, 1}                            centred, offsets -1..1
#     u1, u2 and S1, S2: the two stored levels.  Each Newton step solves
#     J du = -R,  J_ij = dR/du [j = i] + dR/duxx w2_j / h^2
#
#   Run settings
#     no settings file - wrote fdm_run.txt with the defaults
#     scheme order   2
#     grid points    161   (h = 0.00625)
#     c2             1   (the squared wave speed)
#     time step dt   0.0025,  800 steps,  Newmark beta = 0.25
#     cubic g        20,  amplitude A = 1
#     Newton cap     20   (step test: mean du^2 < 1e-24)
#
#   Time stepping
#       step       t      energy  rel. drift   u(0.5, t)  Newton
#     ----------------------------------------------------------
#          0   0.000    4.341847    0.00e+00    1.000000
#        100   0.250    4.342215    8.48e-05    0.336407       3
#        200   0.500    4.342111    6.08e-05   -0.566284       3
#        300   0.750    4.341882    8.07e-06   -0.933170       3
#        400   1.000    4.342350    1.16e-04   -0.171830       3
#        500   1.250    4.341992    3.34e-05    0.782500       3
#        600   1.500    4.341903    1.29e-05    0.788207       3
#        700   1.750    4.342349    1.16e-04   -0.048957       3
#        800   2.000    4.341886    8.95e-06   -0.887356       3
#
#   Newton iteration within a step  (rms of the update du)
#        k        step 1      step 400      step 800
#     ----------------------------------------------
#        1     5.587e-05     7.279e-03     3.410e-03
#        2     3.937e-13     9.527e-10     1.314e-09
#        3             -     0.000e+00     0.000e+00
#     iterations per step: fewest 2, most 3, mean 3.00,  2399 in all
#
#   Solution at t = 2.000
#            x      computed
#     ----------------------
#       0.0000    0.00000000
#       0.2500   -0.67788938
#       0.5000   -0.88735603
#       0.7500   -0.67788938
#       1.0000    0.00000000
#     energy, start and end:   4.341847  4.341886
#     relative energy drift:   8.95e-06 at the end,  1.21e-04 at most
#     measured period:         1.41013   (linear, g = 0: 2.00000)
#
# THE PERIOD IS THE RESULT. 1.41 against a linear 2, produced by a cubic term
# and nothing else. Run config 002 at an eighth of the amplitude and it returns
# to 1.983; run config 003 at twice the amplitude and it falls to 0.95. A linear
# medium cannot do this - its period is 2 whatever you put in - so that number
# IS the nonlinearity, measured rather than asserted.
#
# THE NEWTON COLUMN STAYS AT TWO OR THREE at every amplitude, because the
# previous level is already a good guess and the Jacobian is exact. Nobody wrote
# that Jacobian: the compiler produced -3 g u^2 from `space` in config.bu. An
# approximate one would show as five, then eight, then the cap, as A rose.
#
# CONFIG 005 CAPS NEWTON AT ONE ITERATION, so every step reports the cap - and
# the answer still lands: u(0.5, 2) is -0.887316 against the baseline's
# -0.887356, and the period agrees to four digits. One Newton step from a
# converged previous level is already nearly exact; hitting the cap says the
# tests were not passed, not that the result is wrong.
#
# AND THE ENERGY HOLDS at 9e-6 while the period changes by a third. That is what
# says the shortening is the equation rather than the integrator losing hold of
# it. The two columns have to be read together, which is why both are printed.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds, one per row: the grid points, `c2`, the time step, the
number of steps, `beta`, the cubic stiffness `g`, the initial amplitude `A`, the
Newton step tolerance (absolute, in squared units), the Newton iteration cap,
and the linear solver's relative tolerance. The second argument names the
solution table, the third the prefix the film and figures are named from. The
baseline, `g = 20` at amplitude 1, prints:

```text
Example 07 - a nonlinear wave equation, Newton inside every time step
========================================================================

The problem  (ux = u', uxx = u'', utt = d2u/dt2)
  utt        = c2 * uxx - g * u^3,   0 < x < 1,  t > 0
  u(0, t)    = 0                       Dirichlet
  u(1, t)    = 0                       Dirichlet
  u(x, 0)    = A * sin(pi * x)         the initial displacement
  ut(x, 0)   = 0                       released from rest
  exact u    none while g != 0; at g = 0, with c = sqrt(c2),
             A * sin(pi * x) * cos(pi * c * t)

What the compiler derived
  S(u)      c2 * uxx - g * u^3                    the space side
  dS/du     -3 * u^2 * g                          the linearised cubic
  R         (u - 2 u1 + u2)/dt^2 - (beta S + (1 - 2 beta) S1 + beta S2)
  dR/du     3 * u^2 * beta * g + 1 / dt^2         the Newton diagonal
  dR/duxx   -beta * c2                            weights the u'' stencil
  e         (ut^2 + c2 * ux^2) / 2 + g * u^4 / 4  energy density
  h^2 u''   {1, -2, 1}                            centred, offsets -1..1
  u1, u2 and S1, S2: the two stored levels.  Each Newton step solves
  J du = -R,  J_ij = dR/du [j = i] + dR/duxx w2_j / h^2

Run settings
  read from      configs/config_001_baseline.txt
  scheme order   2
  grid points    161   (h = 0.00625)
  c2             1   (the squared wave speed)
  time step dt   0.0025,  800 steps,  Newmark beta = 0.25
  cubic g        20,  amplitude A = 1
  Newton cap     20   (step test: mean du^2 < 1e-24)

Time stepping
    step       t      energy  rel. drift   u(0.5, t)  Newton
  ----------------------------------------------------------
       0   0.000    4.341847    0.00e+00    1.000000
     100   0.250    4.342215    8.48e-05    0.336407       3
     200   0.500    4.342111    6.08e-05   -0.566284       3
     300   0.750    4.341882    8.07e-06   -0.933170       3
     400   1.000    4.342350    1.16e-04   -0.171830       3
     500   1.250    4.341992    3.34e-05    0.782500       3
     600   1.500    4.341903    1.29e-05    0.788207       3
     700   1.750    4.342349    1.16e-04   -0.048957       3
     800   2.000    4.341886    8.95e-06   -0.887356       3

Newton iteration within a step  (rms of the update du)
     k        step 1      step 400      step 800
  ----------------------------------------------
     1     5.587e-05     7.279e-03     3.410e-03
     2     3.937e-13     9.527e-10     1.314e-09
     3             -     0.000e+00     0.000e+00
  iterations per step: fewest 2, most 3, mean 3.00,  2399 in all

Solution at t = 2.000
         x      computed
  ----------------------
    0.0000    0.00000000
    0.2500   -0.67788938
    0.5000   -0.88735603
    0.7500   -0.67788938
    1.0000    0.00000000
  energy, start and end:   4.341847  4.341886
  relative energy drift:   8.95e-06 at the end,  1.21e-04 at most
  measured period:         1.41013   (linear, g = 0: 2.00000)

Files
  results/config_001_baseline.solution.txt            x, u at the final time
  results/config_001_baseline.film.html               the wave, 81 frames
  results/config_001_baseline.levels.svg              six time levels
  results/config_001_baseline.midpoint.svg            u(0.5, t) and its period
  results/config_001_baseline.energy.svg              the energy drift
  results/config_001_baseline.newton.svg              Newton inside three steps
```

Within a step the Newton update falls by roughly its own square each iteration:
quadratic convergence, the signature of an exact Jacobian. Nobody wrote it; the
compiler produced `-3 g u^2` from `space` in `config.bu`. An approximate one would
show as five, then eight, then the cap, as the amplitude rose.

## Results

![u(0.5, t) against the linear motion of the same amplitude: the nonlinear wave completes a period in 1.41 rather than 2.](../../../../../examples/buchar/pde/07_fdm_nonlinear_wave/results/config_001_baseline.midpoint.svg)

*Figure 1.* u(0.5, t) against the linear motion of the same amplitude: the nonlinear wave completes a period in 1.41 rather than 2.

![The relative energy drift, at the 1e-4 level and returning, while the period changes by a third.](../../../../../examples/buchar/pde/07_fdm_nonlinear_wave/results/config_001_baseline.energy.svg)

*Figure 2.* The relative energy drift, at the 1e-4 level and returning, while the period changes by a third.

![The Newton update inside three time steps on a decade axis: quadratic convergence in each.](../../../../../examples/buchar/pde/07_fdm_nonlinear_wave/results/config_001_baseline.newton.svg)

*Figure 3.* The Newton update inside three time steps on a decade axis: quadratic convergence in each.

*Figure 4.* The nonlinear wave as a film, 81 frames. [Open the page](../../../../../examples/buchar/pde/07_fdm_nonlinear_wave/results/config_001_baseline.film.html).

## The period is the nonlinearity

| Run | A | Measured period | Energy drift | Newton per step |
| --- | --- | --- | --- | --- |
| linear limit, `g = 0` | 1.0 | 2.00004 | -9.7e-7 | 2 |
| weakly nonlinear | 0.125 | 1.9831 | -7.0e-7 | 2 or 3 |
| baseline | 1.0 | 1.41013 | +9.0e-6 | 3 |
| strongly nonlinear | 2.0 | 0.95154 | +3.1e-4 | 3 |

A linear medium's period does not depend on how hard it is struck, and every row
but the first is a period that does - a factor of two across the four runs. The
energy stays small while the period changes, and the largest drift is in the row
where the time step resolves the shortest period least well. The linear run
takes two Newton iterations a step: one to land on the answer and one to confirm
it, with an update of exactly zero.

![The midpoint at amplitude 2: the period falls to 0.95.](../../../../../examples/buchar/pde/07_fdm_nonlinear_wave/results/config_003_strongly_nonlinear.midpoint.svg)

*Figure 5.* The midpoint at amplitude 2: the period falls to 0.95.

Capping Newton at one iteration makes every step report the cap, and the answer
still lands: `u(0.5, 2)` is -0.887316 against the baseline's -0.887356, and the
period agrees to four digits. One Newton step from a converged previous level is
already nearly exact; hitting the cap says the tests were not passed, not that
the result is wrong.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
