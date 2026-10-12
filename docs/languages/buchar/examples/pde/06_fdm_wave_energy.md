<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# The wave equation, watched by its own energy

The wave equation is stepped through time with the Newmark scheme, and every
printed row carries the total energy. A hyperbolic problem is not a parabolic one
with a second time derivative: a scheme that loses a little amplitude per step
loses all of it over a long run, silently, because the answer stays smooth and
plausible the whole way down. An undamped wave has a conserved energy, and
printing it is the cheapest guard there is against that failure.

## What it demonstrates

- `fdm_newmark_terms`, the Newmark weighting of the space side across three time
  levels.
- `fdm_start_older`, the second-order start-up value a three-level scheme needs.
- `fdm_wave_energy`, the one printed column that tells a reader whether the
  integration is honest.
- A run that becomes unstable, detected and stopped, with its growth drawn.
- A film of each run, its time levels and its energy over time.

## The problem and the scheme

```text
m2 u_tt + m1 u_t - c2 u_xx = 0   on 0 < x < 1,   u(0) = u(1) = 0
u(x, 0) = sin(pi x),   u_t(x, 0) = 0

exact u = sin(pi x) cos(pi c t)   when m1 = 0
```

Written as a recurrence over three levels, a scheme weights the space side by
`w0, w1, w2`. Weights summing to 1 make it consistent, and consistency is the
check usually performed. It is not enough: unless the weights are also
symmetric, `w0 = w2`, every mode decays at a rate nobody chose. On a single mode,
a consistent but unsymmetric `(0.5, 1, -0.5)` weighting keeps 0.674 of its
amplitude after four periods at `dt = T/200`, where Newmark's
`(0.25, 0.5, 0.25)` keeps 0.999998. Refining the grid raises the highest
frequency it carries and makes that decay worse, not better.

`fdm_newmark_terms` is symmetric for every `beta`, so the whole family is
lossless:

| `beta` | Scheme | Stability |
| --- | --- | --- |
| 0.25 | average acceleration, the default | unconditional |
| 0 | explicit central differences | only while `c dt / h <= 1` |

Both are second order and both conserve energy; the difference is the step you
are allowed to take, which is why the printed CFL number sits beside the energy.

## The start-up value is not a detail

A three-level scheme needs two starting levels and the problem gives one.
`fdm_start_older` supplies `u(-dt)` from the Taylor expansion, taking the second
derivative from the equation itself:

```text
u(-dt) = u0 - dt v0 + (dt^2 / 2) S(u0) / m2
```

Dropping the quadratic term is the usual shortcut, and it silently costs a global
order: the scheme stays second order and the run converges at first. The program
measures the observed order rather than trusting either.

## The model and the program

```buchar
# The model, read while the program is compiled.
#
# THE PROBLEM. The undamped wave equation on [0, 1], with both ends held:
#
#     u_tt = c2 u_xx,     u(0, t) = u(1, t) = 0
#     u(x, 0) = sin(pi x),   u_t(x, 0) = 0
#
# That initial state is the first standing mode at rest, so the exact solution
# is known for all time:
#
#     u = sin(pi x) cos(pi c t)
#
# It oscillates forever. Nothing in the equation removes energy, and that is
# what makes this the right problem for the diagnostic this example is built
# around: any amplitude the computed answer loses was lost by the SCHEME.
#
# THE SPACE SIDE IS ONE TERM. `space` is S in
#
#     m2 u_tt + m1 u_t = S(u, u', u''),
#
# so a damped run is `m1` above zero and nothing else, and a layered medium is
# `c2` varying with x - which is what example 08 does. The Newmark weighting,
# the three levels, the start-up value and the Jacobian are all `pde.fdm`'s.
#
# NO SOURCE TERM APPEARS. A manufactured source would let the exact solution be
# anything, but it would also inject energy, and an energy check against a
# driven problem tests bookkeeping rather than the scheme. Driving belongs in
# example 08, where the pulse is the subject.

module config;

# 2 is the three-point window, 4 the five-point one. The stencil derived from
# this is compile-time work, so this value is too.
expr scheme_order = 2;

# The initial velocity: the wave starts at rest. The initial displacement is
# the exact solution at t = 0, sin(pi x), the first standing mode.
expr initial_rate = 0.;

# The exact standing wave.
expr exact(x, t, c) = sin(pi*x) * cos(pi*c*t);

# S, the space side. `uu`, `du` and `d2u` are the placeholder names `pde.fdm`
# recognises; `c2` is the squared wave speed.
expr space(uu, du, d2u, c2) = c2*d2u;

# The mass in front of u_tt. The damping m1 in front of u_t is a run-time
# setting, row 5 of the settings file: a run with m1 above zero loses energy for
# a PHYSICAL reason, which is the control this example needs beside the
# numerical one.
expr mass2 = 1.;

# The whole equation as one residual, m2 u_tt + m1 u_t - S = 0. The solver does
# not call this - Newmark needs S on its own, weighted across three levels - it
# is here so the program can print the equation as it is written on paper and
# check that the exact solution satisfies it. `utt` and `ut` are the time
# derivatives; `m2` is a formal so the mass prints as a name.
expr operator(utt, ut, uu, du, d2u, m2, m1, c2) =
    m2*utt + m1*ut - space(uu, du, d2u, c2);

# Both ends are held.
expr left_value  = 0.;
expr right_value = 0.;
```

```buchar
# The wave equation stepped with Newmark, and its energy watched.
#
#     u_tt = c2 u_xx on [0, 1],   u(0) = u(1) = 0,   u(x,0) = sin(pi x)
#
# Demonstrates: `fdm_newmark_terms`, the second-order start-up value
# `fdm_start_older`, and `fdm_wave_energy` - the one printed column that tells
# a reader whether the integration is honest.
#
# WHY THIS EXAMPLE EXISTS. A hyperbolic problem is not a parabolic one with a
# second derivative. A parabolic scheme that loses a little accuracy loses a
# little accuracy; a hyperbolic scheme that loses a little AMPLITUDE PER STEP
# loses all of it over a long run, and it does so silently, because the answer
# stays smooth and plausible the whole way down. An undamped wave equation has
# a conserved energy, and printing it is the cheapest possible guard against
# the failure that is otherwise invisible.
#
# WHAT GOES WRONG, CONCRETELY. Write the scheme as
#
#     (u^i - 2u^(i-1) + u^(i-2))/dt^2 = c2 (w0 u^i + w1 u^(i-1) + w2 u^(i-2))''
#
# Three weights summing to 1 make it consistent, and consistency is the check
# usually performed. It is not enough. Unless the weights are also SYMMETRIC,
# w0 = w2, the recurrence has an amplification factor below one and every mode
# decays at a rate nobody chose. Measured on a single mode u_tt = -w^2 u, a
# consistent but unsymmetric (0.5, 1, -0.5) weighting converges at FIRST order
# and keeps 0.674 of its amplitude after four periods at dt = T/200, where
# Newmark's (0.25, 0.5, 0.25) keeps 0.999998. The decay goes like
# exp(-w^2 dt T / 2), so refining the GRID - which raises the highest w the
# grid carries - makes it worse, not better.
#
# `fdm_newmark_terms` is symmetric by construction, so this example cannot
# demonstrate that failure by choosing a bad beta: every member of the family
# is lossless. What it demonstrates instead is the guard itself - the energy
# column is flat here, it is flat at beta = 0 until the step crosses the CFL
# limit, and it falls for a real reason as soon as damping is switched on. A
# reader who then ports a scheme from somewhere else has the instrument to
# check it with.
#
# BETA, AND WHAT IT BUYS.
#
#     0.25   average acceleration: unconditionally stable. The default.
#     0.     explicit central differences: stable only while c dt / h <= 1.
#
# Both are second order and both conserve energy. The difference is entirely
# the step you are allowed to take, which is why the printed CFL number sits
# beside the energy.
#
# THE START-UP VALUE IS NOT A DETAIL. A three-level scheme needs two starting
# levels and the problem gives one. `fdm_start_older` supplies u(-dt) from the
# Taylor expansion, TAKING THE SECOND DERIVATIVE FROM THE EQUATION:
#
#     u(-dt) = u0 - dt v0 + (dt^2/2) S(u0)/m2
#
# Dropping the quadratic term is the usual shortcut and it silently costs a
# global order - the scheme stays second order and the run converges at first.
# That is the same class of defect as an unsymmetric weight set, and this
# example measures the observed order rather than trusting either.
#
#     row 0   grid points
#     row 1   c2, the squared wave speed
#     row 2   dt, the time step
#     row 3   number of steps
#     row 4   beta
#     row 5   damping m1, zero for the undamped equation
#     row 6   the linear solver's relative tolerance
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
# figures are named from: `<name>.film.html` plays the run, `<name>.levels.svg`
# draws six time levels, and `<name>.energy.svg` the energy over time - or, for
# a run that blew up, how fast it grew.
#
# THE NUMBERS TO CHECK, all measured by the shipped configs:
#
#     config                       energy drift      error
#     001 newmark, one period      -9.7e-7           1.5e-8
#     002 newmark, dt = 0.02       -9.5e-6           5.5e-4
#     003 newmark, dt = 0.005      +5.0e-6           3.4e-5
#     004 explicit, CFL = 0.8      -3.9e-6           6.6e-10
#     005 explicit, CFL = 1.28     stopped at step 28, unstable
#     006 damped, m1 = 0.5         -0.633            not applicable
#
# THE ENERGY COLUMN IS THE POINT. It is flat for every undamped config, at the
# 1e-6 level and with no trend - within a period it rises and falls by about
# 9e-5 and comes back, because the energy is computed from the same stencils as
# the solution and so is exact only to the order of the SPATIAL discretisation.
# It is the absence of a trend that carries the information, not the value.
# Config 006 is the control: there the drift is -0.63 because the equation is
# genuinely damped, and a reader can see the difference between the two kinds
# of loss in one column.
#
# THE ORDER IS MEASURED, NOT ASSERTED. Configs 002 and 003 differ by a factor
# of four in dt and by a factor of sixteen in error, at an end time where the
# exact solution crosses zero so that the phase error shows up directly. That
# factor is the observable proof that the START-UP VALUE is right: a first-
# order start would give a factor of four here and would look perfectly
# reasonable on its own.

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
# level is passed SYMBOLICALLY so `fdm_model` differentiates through it; the
# two stored levels are numbers, because history is data.
expr row_terms(uu, du, d2u, uold, uolder, sold, solder, dtv, bt, m1v, c2) =
    fdm_newmark_terms(mass2, m1v, uu, uold, uolder, dtv,
                      space(uu, du, d2u, c2), sold, solder, bt);

# S at one point as a NUMBER, out of column 0 of the same recipe that produces
# its derivatives - so the model is written once and the history stores exactly
# what the Jacobian differentiated.
expr space_terms(uu, du, d2u, c2) = fdm_model(space(uu, du, d2u, c2));

def row_at(uu: float, du: float, d2u: float, uold: float, uolder: float,
           sold: float, solder: float, dtv: float, bt: float, m1v: float,
           c2: float) -> vector[float, 1]:
    var r: vector[float, 4] = row_terms(uu, du, d2u, uold, uolder, sold,
                                        solder, dtv, bt, m1v, c2);
    return r;
::

def space_at(uu: float, du: float, d2u: float, c2: float) -> vector[float, 1]:
    var r: vector[float, 4] = space_terms(uu, du, d2u, c2);
    return r;
::

# One line of the "derived" block: a name, the text the compiler rendered for
# it while compiling, and what it is for.
def derived(name: string, value: string, meaning: string) -> void:
    print("  " + fmt_left(name, 12) + fmt_left(value, 42) + meaning);
::

# A colour between a light and a dark blue, so later time levels are darker and
# the eye reads the order without a legend.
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

# Every `stride`-th entry of `v`, the last one always included, so a dense grid
# is drawn with a readable number of markers and both ends are on the curve.
def every(v: vector[float, 1], stride: int) -> vector[float, 1]:
    let n: int = v.dimensions(0);
    var count: int = (n - 1) // stride + 1;
    if ((n - 1) % stride) != 0:
        count = count + 1;
    ::
    var out: vector[float, count];
    for k in range(count):
        out[k] = v[min(k * stride, n - 1)];
    ::
    return out;
::

# The exact standing wave as a number. It is the formula of `exact` in
# `config.bu` written out again, because an `expr` there is compile-time
# algebra for `@text` and `@d`, and this is the run-time arithmetic.
def standing(xv: float, tv: float, cv: float) -> float:
    return sin(pi*xv) * cos(pi*cv*tv);
::

# An energy for the table: six decimals while it is of the order of the
# initial one, and a mantissa and exponent once an unstable run has made it
# too large for the column.
def energy_text(en: float) -> string:
    if abs(en) < 1000.:
        return fmt_fixed(en, 6);
    ::
    return fmt_sci(en, 4);
::

def ordinal(k: int) -> string:
    if k == 2:
        return "2nd";
    ::
    if k == 3:
        return "3rd";
    ::
    return str(k) + "th";
::

# grid points, c2, dt, steps, beta, damping, solver tolerance
var settings: vector[float, 7] = [161., 1.0, 0.0025, 800., 0.25, 0., 1.e-10];
let run_file: string = fdm_settings_path("fdm_run.txt");
let loaded: bool = fdm_settings(run_file, ref settings);
let n: int = int(settings[0]);
let csq: float = settings[1];
let dt: float = settings[2];
let nsteps: int = int(settings[3]);
let beta: float = settings[4];
let m1: float = settings[5];
let solver_tolerance: float = settings[6];
let order: int = scheme_order;

# THE EXACT SOLUTION IS ONLY EXACT FOR THE UNDAMPED EQUATION. sin(pi x)
# cos(pi c t) solves u_tt = c2 u_xx and nothing else, so a run with damping has
# no closed form here and this program must not print an error against one.
# Reporting it anyway would put a large, meaningless number in the column a
# reader trusts, which is worse than reporting nothing.
let has_exact: bool = (m1 == 0.);

let ctl: fdm_control = fdm_control(max_iterations=1, min_step=1.e-12,
                                   damping=1.0, tolerance=solver_tolerance,
                                   solver_iterations=5000, restart=0,
                                   method=fm_gmres);

let grid: vector[float, 1] = fdm_grid(0., 1., n);
let h: float = grid[1] - grid[0];
let speed: float = sqrt(csq);
let cfl: float = speed * dt / h;

print("Example 06 - the wave equation by Newmark, with its energy watched");
print(fmt_repeat("=", 72));
print("");

# THE PROBLEM, AS THE COMPILER READ IT. Each right-hand side is `@text` of an
# `expr` in `config.bu`, rendered while compiling.
print("The problem  (ux = u', uxx = u'', ut = du/dt, utt = d2u/dt2)");
print("  " + @text(operator(utt, ut, u, ux, uxx, m2, m1, c2))
      + " = 0,   0 < x < 1");
print("  m2         = " + fmt_left(@text(mass2), 24)
      + "the mass; m1, c2 are settings");
print("  u(0, t)    = " + fmt_left(@text(left_value), 24) + "Dirichlet");
print("  u(1, t)    = " + fmt_left(@text(right_value), 24) + "Dirichlet");
print("  u(x, 0)    = " + fmt_left(@text(@simplify(exact(x, 0., c))), 24)
      + "the first standing mode");
print("  ut(x, 0)   = " + fmt_left(@text(initial_rate), 24) + "at rest");
print("  exact u    = " + @text(exact(x, t, c))
      + ",   c = sqrt(c2), m1 = 0");
print("");

# WHAT THE COMPILER DERIVED. The row is the Newmark residual at one grid point,
# rendered with the mass as the name `m2` it has above, with S the space side
# at the NEW level and `sold`, `solder` the stored S of the two levels behind
# it; `uold` and `uolder` are u there. It is one long expression, so it is
# printed across three lines, cut where the compiler's own rendering has its
# top-level `+` and `-`. The derivatives are of the same row with S = c2 uxx
# put in, which is how the unknown's neighbours enter it.
print("What the compiler derived");
derived("S", @text(space(u, ux, uxx, c2)), "the space operator");
let row_text: string = @text(fdm_newmark_residual(m2, m1, u, uold, uolder,
                                                  dt, S, sold, solder, beta));
let cut1: int = pos(" + m1 * ", row_text);
let cut2: int = pos(" - (", row_text);
if (cut1 > 0) and (cut2 > cut1):
    derived("R", string[0..cut1 - 2](row_text), "the Newmark row");
    derived("", string[cut1..cut2 - 2](row_text), "S = S(u), new level");
    print("  " + fmt_repeat(" ", 12)
          + string[cut2..row_text.len - 1](row_text));
else:
    print("  R           " + row_text);
::
derived("dR/du", @text(@d[u](fdm_newmark_residual(m2, m1, u, uold, uolder,
                               dt, space(u, ux, uxx, c2), sold, solder,
                               beta))),
        "couples u_i to itself");
derived("dR/duxx", @text(@d[uxx](fdm_newmark_residual(m2, m1, u, uold,
                                 uolder, dt, space(u, ux, uxx, c2), sold,
                                 solder, beta))),
        "weights the u'' stencil");
derived("R(exact)", @text(@simplify(operator(@d[t:2](exact(x, t, c)),
                                             @d[t](exact(x, t, c)),
                                             exact(x, t, c),
                                             @d[x](exact(x, t, c)),
                                             @d[x:2](exact(x, t, c)),
                                             mass2, 0., c*c))),
        "the exact u, if m1 = 0");
if order == 2:
    derived("h^2 u''", @text(fd_d2_3({-1., 0., 1.})), "centred, offsets -1..1");
else:
    derived("h^2 u''", @text(fd_d2_5({-2., -1., 0., 1., 2.})),
            "centred, offsets -2..2");
::
print("  matrix row i: dR/du [j = i] + dR/duxx w2_j / h^2");
# The energy is a `def` in `pde.fdm`, not an `expr`, so there is nothing for
# `@text` to render: these two lines are written out by hand.
print("  E = sum_i w_i [m2 v^2 + c2 (um')^2 + (beta - 1/4) dt^2 c2 (v')^2] / 2");
print("  v = (u - uold)/dt, um = (u + uold)/2, w = trapezoid weights");
print("");

print("Run settings");
if loaded:
    print("  read from      " + run_file);
else:
    print("  no settings file - wrote " + run_file + " with the defaults");
::
print("  scheme order   " + str(order));
print("  grid points    " + str(n) + "   (h = " + fmt_fixed(h, 5) + ")");
print("  c2             " + str(csq));
print("  time step dt   " + str(dt));
print("  steps          " + str(nsteps) + "   (to t = "
      + fmt_fixed(dt * float(nsteps), 3) + ")");
if beta == 0.:
    print("  beta           0   (explicit central differences)");
else:
    print("  beta           " + str(beta));
::
print("  damping m1     " + str(m1));
if (beta == 0.) and (cfl > 1.):
    print("  CFL c dt / h   " + fmt_fixed(cfl, 3)
          + "   above 1 with beta = 0: expect growth");
else:
    print("  CFL c dt / h   " + fmt_fixed(cfl, 3));
::
print("");

var u: vector[float, n];
var slope: vector[float, n];
var curv: vector[float, n];
var snew: vector[float, n];
var v0: vector[float, n];
var older: vector[float, n];
var space_older: vector[float, n];
var c2vec: vector[float, n];
var terms: matrix[float, n, 4];

# The initial level: the first standing mode, at rest.
for i in range(n):
    u[i] = sin(pi*grid[i]);
    v0[i] = initial_rate;
    c2vec[i] = csq;
::

# S on the initial level, then the level before it, then S on that one. Both
# are needed before the first step, because Newmark reads three levels and the
# problem supplies one.
let d0: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
for i in range(n):
    var s0: vector[float, 4] = space_at(u[i], slope[i], curv[i], c2vec[i]);
    snew[i] = s0[0];
::
let started: bool = fdm_start_older(u, v0, snew, mass2, m1, dt, ref older);
let d1: bool = fdm_derivatives(order, grid, older, ref slope, ref curv);
for i in range(n):
    var sm: vector[float, 4] = space_at(older[i], slope[i], curv[i], c2vec[i]);
    space_older[i] = sm[0];
::

var hist: fdm_history = fdm_history_make(n, dt, 0.);
let primed: bool = fdm_history_prime(ref hist, u, snew, older, space_older);

let energy0: float = fdm_wave_energy(order, grid, c2vec, mass2, u, older,
                                     dt, beta);

# THE DIVERGENCE GUARD'S REFERENCE, and why it is relative. An unstable run
# does not fail, it grows - and it grows out of ROUNDING NOISE in the modes the
# initial condition never excited, so nothing is visibly wrong until the last
# few steps, when it goes up by a factor of four per step. Measured on the
# CFL = 1.28 config: the peak is still 0.84 at step 24 and 17.8 at step 28.
# Judging that against the amplitude the problem started with catches it; an
# absolute threshold either fires on a large-amplitude problem that is fine, or
# is never reached before the linear solve gives up on a right-hand side whose
# dynamic range has become hopeless.
var peak0: float = 0.;
for i in range(n):
    peak0 = max(peak0, abs(u[i]));
::
var peak_limit: float = 10. * peak0;
if peak0 <= 0.:
    peak_limit = 1.e3;
::
var peak: float = peak0;

# EVERY LEVEL IS KEPT, row s being u after s steps, together with the energy,
# the peak and - when there is one - the error against the exact solution, so
# the table and the figures are drawn once the run is over and from the same
# numbers.
var levels: matrix[float, nsteps + 1, n];
var time_of: vector[float, nsteps + 1];
var energy_of: vector[float, nsteps + 1];
var peak_of: vector[float, nsteps + 1];
var error_of: vector[float, nsteps + 1];
for i in range(n):
    levels[0, i] = u[i];
    error_of[0] = max(error_of[0], abs(u[i] - standing(grid[i], 0., speed)));
::
energy_of[0] = energy0;
peak_of[0] = peak0;

var failed: bool = false;
var diverged: bool = false;
var failed_at: int = 0;

for s in range(nsteps):
    let d2: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
    for i in range(n):
        var t4: vector[float, 4];
        if i == 0:
            t4 = fdm_dirichlet(u[i], left_value);
        else:
            if i == n - 1:
                t4 = fdm_dirichlet(u[i], right_value);
            else:
                t4 = row_at(u[i], slope[i], curv[i], hist.uprev[i],
                            hist.uprev2[i], hist.sold[i], hist.solder[i],
                            hist.dt, beta, m1, c2vec[i]);
            ::
        ::
        terms[i, 0] = t4[0];
        terms[i, 1] = t4[1];
        terms[i, 2] = t4[2];
        terms[i, 3] = t4[3];
    ::
    let rep: fdm_report = fdm_step(order, grid, terms, ref u, ctl);
    if rep.status != ns_success:
        failed = true;
        failed_at = s + 1;
        break;
    ::
    let d3: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
    for i in range(n):
        var sn: vector[float, 4] = space_at(u[i], slope[i], curv[i], c2vec[i]);
        snew[i] = sn[0];
    ::
    let advanced: bool = fdm_advance(ref hist, u, snew);

    let k: int = hist.step;
    time_of[k] = hist.t;
    energy_of[k] = fdm_wave_energy(order, grid, c2vec, mass2, hist.uprev,
                                   hist.uprev2, dt, beta);
    peak = 0.;
    for i in range(n):
        levels[k, i] = u[i];
        peak = max(peak, abs(u[i]));
        error_of[k] = max(error_of[k],
                          abs(u[i] - standing(grid[i], hist.t, speed)));
    ::
    peak_of[k] = peak;

    # The guard itself, taken from the reference simulations this example is
    # ported from, where the same test is written as an L2 norm against a fixed
    # ceiling.
    if peak > peak_limit:
        diverged = true;
        break;
    ::
::
let taken: int = hist.step;

# The run in at most nine rows, evenly spaced over the steps that were taken,
# the first and the last included - so a run stopped early is tabulated over
# the part that exists.
print("Time stepping");
var header: string = "  " + fmt_right("step", 6) + fmt_right("t", 8)
                     + fmt_right("energy", 12) + fmt_right("rel. drift", 13)
                     + fmt_right("max |u|", 10);
if has_exact:
    header = header + fmt_right("max error", 12);
::
print(header);
if has_exact:
    print("  " + fmt_repeat("-", 61));
else:
    print("  " + fmt_repeat("-", 49));
::
var last_row: int = -1;
for j in range(9):
    let s: int = j * taken // 8;
    if s > last_row:
        var line: string = "  " + fmt_right(str(s), 6)
                           + fmt_right(fmt_fixed(time_of[s], 3), 8)
                           + fmt_right(energy_text(energy_of[s]), 12)
                           + fmt_right(fmt_sci((energy_of[s] - energy0)
                                               / energy0, 2), 13)
                           + fmt_right(fmt_fixed(peak_of[s], 4), 10);
        if has_exact:
            line = line + fmt_right(fmt_sci(error_of[s], 2), 12);
        ::
        print(line);
        last_row = s;
    ::
::
if failed:
    print("  the linear solve FAILED at step " + str(failed_at));
    if peak > 2. * peak0:
        print("  the solution had already grown to " + fmt_fixed(peak, 4)
              + ": instability reaching the solver,");
        print("  not a tolerance problem - check beta and the CFL number");
    else:
        print("  the usual cause is row 6: a relative tolerance below");
        print("  norm(A) * eps is unreachable. Try 1.e-10.");
    ::
else:
    if diverged:
        print("  DIVERGED at step " + str(taken) + " of " + str(nsteps)
              + ": max |u| = " + fmt_fixed(peak, 4) + " passed the limit "
              + fmt_fixed(peak_limit, 1));
        if (beta == 0.) and (cfl > 1.):
            print("  the run is unstable and was stopped: beta = 0 needs"
                  + " CFL <= 1");
        else:
            print("  the run is unstable and was stopped");
        ::
    else:
        print("  reached t = " + fmt_fixed(hist.t, 3) + " in " + str(taken)
              + " steps");
    ::
::
print("");

let finished: bool = (not failed) and (not diverged);
let energy1: float = energy_of[taken];
if finished:
    var worst: float = 0.;
    for i in range(n):
        worst = max(worst, abs(u[i] - standing(grid[i], hist.t, speed)));
    ::
    print("Solution at t = " + fmt_fixed(hist.t, 3));
    if has_exact:
        print("  " + fmt_right("x", 8) + fmt_right("computed", 14)
              + fmt_right("exact", 14) + fmt_right("error", 12));
        print("  " + fmt_repeat("-", 48));
    else:
        print("  " + fmt_right("x", 8) + fmt_right("computed", 14));
        print("  " + fmt_repeat("-", 22));
    ::
    for k in range(5):
        let i: int = k * ((n - 1) // 4);
        let want: float = standing(grid[i], hist.t, speed);
        if has_exact:
            print("  " + fmt_right(fmt_fixed(grid[i], 4), 8)
                  + fmt_right(fmt_fixed(u[i], 8), 14)
                  + fmt_right(fmt_fixed(want, 8), 14)
                  + fmt_right(fmt_sci(u[i] - want, 2), 12));
        else:
            print("  " + fmt_right(fmt_fixed(grid[i], 4), 8)
                  + fmt_right(fmt_fixed(u[i], 8), 14));
        ::
    ::
    print("  energy E(0) = " + fmt_fixed(energy0, 6) + ",  E(end) = "
          + fmt_fixed(energy1, 6) + ",  relative drift "
          + fmt_sci((energy1 - energy0) / energy0, 3));
    if has_exact:
        print("  largest |error| over the grid: " + fmt_sci(worst, 3));
    else:
        # One mode with light damping loses energy as exp(-m1 t) on average,
        # which is the physical loss the scheme should reproduce.
        print("  E(end) / E(0) = " + fmt_fixed(energy1 / energy0, 4)
              + ",  against exp(-m1 t) = "
              + fmt_fixed(exp(-m1 * hist.t), 4) + " for one mode");
        print("  no error column: with damping the standing wave is not a"
              + " solution");
    ::
::

# THE SOLUTION FILE, one row per grid point, the columns named on standard
# output because `savetxt` writes numbers only. A run that diverged has no
# solution worth keeping and writes none.
if argc() >= 2:
    if finished:
        print("");
    ::
    print("Files");
    if finished:
        if has_exact:
            var solution: matrix[float, n, 4];
            for i in range(n):
                let want: float = standing(grid[i], hist.t, speed);
                solution[i, 0] = grid[i];
                solution[i, 1] = u[i];
                solution[i, 2] = want;
                solution[i, 3] = u[i] - want;
            ::
            let written := savetxt(argv(2), solution, "whitespace", 12);
            if written == io_success:
                print("  " + fmt_left(argv(2), 53)
                      + "x, computed, exact, error");
            else:
                print("  could not write " + argv(2));
            ::
        else:
            var damped: matrix[float, n, 2];
            for i in range(n):
                damped[i, 0] = grid[i];
                damped[i, 1] = u[i];
            ::
            let written := savetxt(argv(2), damped, "whitespace", 12);
            if written == io_success:
                print("  " + fmt_left(argv(2), 53) + "x, computed");
            else:
                print("  could not write " + argv(2));
            ::
        ::
    else:
        print("  no solution file: the run did not finish");
    ::
::

# THE FIGURES, named from the prefix in the third argument, and drawn for the
# steps that exist - a run that diverged is shown up to where it was stopped.
# A dense grid is drawn with a marker on every few points, and the exact
# solution as a dashed line on a fine grid. The range is FIXED at the initial
# amplitude, so the axes do not move while the wave does, and a run that blows
# up is clipped rather than squashing every earlier frame flat. A run that
# diverged is drawn at every point instead: its growing mode is the sawtooth
# the grid can just carry, and every few points of a sawtooth look smooth.
if argc() >= 3:
    let stem: string = argv(3);
    let fine: int = 101;
    let xs: vector[float, 1] = fdm_grid(0., 1., fine);
    var stride: int = max(1, (n - 1 + 39) // 40);
    if not finished:
        stride = 1;
    ::
    let gx: vector[float, 1] = every(grid, stride);
    var computed_label: string = "computed, " + str(n) + " points";
    if stride > 1:
        computed_label = "computed (every " + ordinal(stride) + " of "
                         + str(n) + " points)";
    ::
    var marker: float = 3.5;
    if (stride == 1) and (n > 81):
        marker = 2.;
    ::
    let lo: float = -peak0;
    let hi: float = peak0;
    let pad: float = 0.06 * (hi - lo);
    var title: string = "u_tt = c2 u_xx,   beta = " + str(beta)
                        + ",   CFL = " + fmt_fixed(cfl, 2);
    if m1 != 0.:
        title = "u_tt + m1 u_t = c2 u_xx,   m1 = " + str(m1) + ",   beta = "
                + str(beta) + ",   CFL = " + fmt_fixed(cfl, 2);
    ::

    # The film: one frame for every few steps, at most about eighty, the
    # first and the last level always among them. Its exact curve is sampled a
    # little more coarsely than the figures', which keeps the page small.
    let film_fine: int = 61;
    let film_xs: vector[float, 1] = fdm_grid(0., 1., film_fine);
    let every_frame: int = max(1, (taken + 79) // 80);
    var reel: film = film_new(plot_options(
        width = 720., height = 440., title = title,
        xlabel = "x", ylabel = "u(x, t)", xmin = 0., xmax = 1.,
        ymin = lo - pad, ymax = hi + 3. * pad,
        copyright = figure_copyright, licence = figure_licence),
        film_options(interval_ms = 80));
    for s in range(taken + 1):
        if ((s % every_frame) == 0) or (s == taken):
            var frame: plot = film_plot(reel);
            var row: vector[float, n];
            for i in range(n):
                row[i] = levels[s, i];
            ::
            plot_add(ref frame, gx, every(row, stride),
                     curve_style(colour = "#3b6ea5", width = 1.5,
                                 marker = marker),
                     computed_label);
            if has_exact:
                var ys: vector[float, film_fine];
                for i in range(film_fine):
                    ys[i] = standing(film_xs[i], time_of[s], speed);
                ::
                plot_add(ref frame, film_xs, ys,
                         curve_style(colour = "#c0392b", width = 1.5,
                                     dash = "7,4"),
                         "exact");
            ::
            var label: string = "t = " + fmt_fixed(time_of[s], 3);
            if peak_of[s] > hi + pad:
                label = label + ",   max |u| = " + fmt_fixed(peak_of[s], 2)
                        + ", clipped";
            ::
            plot_epilog_text(ref frame, 0.5, hi + 1.8 * pad, label,
                             "#222222", 13.);
            let kept: bool = film_frame(ref reel, frame);
        ::
    ::
    let s1: canvas_status = film_write(reel, stem + ".film.html");

    # Six time levels. Over half a period when the run covers one - the wave's
    # full swing from +1 to -1, which a whole period would draw twice, every
    # level coinciding with a later one - and over the whole run when it is
    # shorter. They darken with time. A run that was stopped is drawn instead
    # at its LAST six levels, on a range wide enough for the largest of them,
    # which is where the growing sawtooth can be seen taking over.
    let period: float = 2. / speed;
    var span: float = time_of[taken];
    if span >= 0.5 * period - 0.5 * dt:
        span = 0.5 * period;
    ::
    var first_level: int = 0;
    var level_lo: float = lo - pad;
    var level_hi: float = hi + 6.5 * pad;
    var level_title: string = title;
    if not finished:
        first_level = max(0, taken - 5);
        var top: float = peak0;
        for s in range(first_level, taken + 1):
            top = max(top, peak_of[s]);
        ::
        level_lo = -1.1 * top;
        level_hi = 1.8 * top;
        level_title = "the last six levels before the run was stopped";
    ::
    var p: plot = plot_new(plot_options(
        width = 720., height = 440., title = level_title,
        xlabel = "x", ylabel = "u(x, t)", xmin = 0., xmax = 1.,
        ymin = level_lo, ymax = level_hi,
        copyright = figure_copyright, licence = figure_licence));
    var last_drawn: int = -1;
    for j in range(6):
        var s: int = min(taken, int(round(float(j) * span / 5. / dt)));
        if not finished:
            s = min(taken, first_level + j);
        ::
        if s > last_drawn:
            var row: vector[float, n];
            for i in range(n):
                row[i] = levels[s, i];
            ::
            plot_add(ref p, gx, every(row, stride),
                     curve_style(colour = ramp(float(j) / 5.), width = 1.3,
                                 marker = min(3., marker)),
                     "t = " + fmt_fixed(time_of[s], 3));
            if has_exact:
                var ys: vector[float, fine];
                for i in range(fine):
                    ys[i] = standing(xs[i], time_of[s], speed);
                ::
                var exact_label: string = "";
                if j == 0:
                    exact_label = "exact";
                ::
                plot_add(ref p, xs, ys,
                         curve_style(colour = "#c0392b", width = 1.5,
                                     dash = "7,4"),
                         exact_label);
            ::
            last_drawn = s;
        ::
    ::
    let s2: canvas_status = plot_write_svg(p, stem + ".levels.svg");

    # The energy over time. Undamped, the relative drift, whose SHAPE is the
    # point; damped, the energy itself beside the one-mode decay exp(-m1 t);
    # blown up, the growth of the energy and of max |u| on a decade axis, where
    # an instability is a straight line.
    let every_mark: int = max(1, (taken + 79) // 80);
    var count: int = taken // every_mark + 1;
    if (taken % every_mark) != 0:
        count = count + 1;
    ::
    var ts: vector[float, count];
    var es: vector[float, count];
    var ds: vector[float, count];
    var gs: vector[float, count];
    for k in range(count):
        let s: int = min(k * every_mark, taken);
        ts[k] = time_of[s];
        es[k] = energy_of[s];
        ds[k] = (energy_of[s] - energy0) / energy0;
        gs[k] = peak_of[s] / peak0;
    ::
    var mark_note: string = "";
    if every_mark > 1:
        mark_note = " (every " + ordinal(every_mark) + " of " + str(taken)
                    + " steps)";
    ::
    let t_end: float = time_of[taken];
    var q: plot = plot_new(plot_options(width = 720., height = 360.,
        copyright = figure_copyright, licence = figure_licence));
    if not finished:
        var e_growth: vector[float, count];
        for k in range(count):
            e_growth[k] = es[k] / energy0;
        ::
        q = plot_new(plot_options(
            width = 720., height = 360.,
            title = "growth of the unstable run",
            xlabel = "t", ylabel = "relative size", logy = true,
            xmin = 0., xmax = t_end, ymin = 0.1,
            ymax = 1000. * max(e_growth[count - 1], gs[count - 1]),
            copyright = figure_copyright, licence = figure_licence));
        var lx: vector[float, 2] = [0., t_end];
        var ly: vector[float, 2] = [peak_limit / peak0, peak_limit / peak0];
        plot_add(ref q, lx, ly,
                 curve_style(colour = "#999999", width = 1., dash = "3,3"),
                 "the stop limit, 10 max |u(0)|");
        plot_add(ref q, ts, gs,
                 curve_style(colour = "#3b6ea5", width = 1.3, marker = 3.),
                 "max |u| / max |u(0)|");
        plot_add(ref q, ts, e_growth,
                 curve_style(colour = "#2e8b57", width = 1.3, marker = 3.),
                 "energy E / E(0)");
    else:
        if has_exact:
            q = plot_new(plot_options(
                width = 720., height = 360.,
                title = "relative energy drift  (E - E(0)) / E(0)"
                        + mark_note,
                xlabel = "t", ylabel = "relative drift",
                xmin = 0., xmax = t_end, legend = false,
                copyright = figure_copyright, licence = figure_licence));
            var lx: vector[float, 2] = [0., t_end];
            var ly: vector[float, 2] = [0., 0.];
            plot_add(ref q, lx, ly,
                     curve_style(colour = "#999999", width = 1., dash = "3,3"),
                     "");
            plot_add(ref q, ts, ds,
                     curve_style(colour = "#3b6ea5", width = 1.3, marker = 3.),
                     "");
        else:
            var fs: vector[float, fine];
            var fe: vector[float, fine];
            for i in range(fine):
                fs[i] = t_end * float(i) / float(fine - 1);
                fe[i] = energy0 * exp(-m1 * fs[i]);
            ::
            q = plot_new(plot_options(
                width = 720., height = 360.,
                title = "the energy of the damped run",
                xlabel = "t", ylabel = "energy E",
                xmin = 0., xmax = t_end, ymin = 0.,
                ymax = 1.15 * energy0,
                copyright = figure_copyright, licence = figure_licence));
            plot_add(ref q, fs, fe,
                     curve_style(colour = "#999999", width = 1., dash = "3,3"),
                     "E(0) exp(-m1 t), one mode");
            plot_add(ref q, ts, es,
                     curve_style(colour = "#3b6ea5", width = 1.3, marker = 3.),
                     "computed" + mark_note);
        ::
    ::
    let s3: canvas_status = plot_write_svg(q, stem + ".energy.svg");

    if film_ok(s1) and plot_ok(s2) and plot_ok(s3):
        var film_note: string = "one frame per step";
        if every_frame > 1:
            film_note = "one frame per " + str(every_frame) + " steps";
        ::
        print("  " + fmt_left(stem + ".film.html", 53) + film_note);
        if finished:
            print("  " + fmt_left(stem + ".levels.svg", 53)
                  + "six time levels");
        else:
            print("  " + fmt_left(stem + ".levels.svg", 53)
                  + "the last six levels");
        ::
        if not finished:
            print("  " + fmt_left(stem + ".energy.svg", 53)
                  + "the growth, log scale");
        else:
            if has_exact:
                print("  " + fmt_left(stem + ".energy.svg", 53)
                      + "the energy drift");
            else:
                print("  " + fmt_left(stem + ".energy.svg", 53)
                      + "the energy decay");
            ::
        ::
        if film_dropped(reel) > 0:
            print("  the film dropped " + str(film_dropped(reel))
                  + " frames over its budget");
        ::
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 06 - the wave equation by Newmark, with its energy watched
#   ========================================================================
#
#   The problem  (ux = u', uxx = u'', ut = du/dt, utt = d2u/dt2)
#     m2 * utt + m1 * ut - c2 * uxx = 0,   0 < x < 1
#     m2         = 1                       the mass; m1, c2 are settings
#     u(0, t)    = 0                       Dirichlet
#     u(1, t)    = 0                       Dirichlet
#     u(x, 0)    = sin(pi * x)             the first standing mode
#     ut(x, 0)   = 0                       at rest
#     exact u    = sin(pi * x) * cos(pi * c * t),   c = sqrt(c2), m1 = 0
#
#   What the compiler derived
#     S           c2 * uxx                                  the space operator
#     R           m2 * (u - 2 * uold + uolder) / (dt * dt)  the Newmark row
#                 + m1 * (u - uolder) / (2 * dt)            S = S(u), new level
#                 - (beta * S + (1 - 2 * beta) * sold + beta * solder)
#     dR/du       m1 / (2 * dt) + m2 / dt^2                 couples u_i to itself
#     dR/duxx     -beta * c2                                weights the u'' stencil
#     R(exact)    0                                         the exact u, if m1 = 0
#     h^2 u''     {1, -2, 1}                                centred, offsets -1..1
#     matrix row i: dR/du [j = i] + dR/duxx w2_j / h^2
#     E = sum_i w_i [m2 v^2 + c2 (um')^2 + (beta - 1/4) dt^2 c2 (v')^2] / 2
#     v = (u - uold)/dt, um = (u + uold)/2, w = trapezoid weights
#
#   Run settings
#     no settings file - wrote fdm_run.txt with the defaults
#     scheme order   2
#     grid points    161   (h = 0.00625)
#     c2             1
#     time step dt   0.0025
#     steps          800   (to t = 2.000)
#     beta           0.25
#     damping m1     0
#     CFL c dt / h   0.400
#
#   Time stepping
#       step       t      energy   rel. drift   max |u|   max error
#     -------------------------------------------------------------
#          0   0.000    2.467060     0.00e+00    1.0000    0.00e+00
#        100   0.250    2.467170     4.45e-05    0.7071    1.18e-05
#        200   0.500    2.467284     9.06e-05    0.0000    3.33e-05
#        300   0.750    2.467172     4.52e-05    0.7071    3.54e-05
#        400   1.000    2.467058    -9.64e-07    1.0000    8.97e-09
#        500   1.250    2.467170     4.45e-05    0.7072    5.89e-05
#        600   1.500    2.467284     9.06e-05    0.0001    1.00e-04
#        700   1.750    2.467172     4.52e-05    0.7070    8.25e-05
#        800   2.000    2.467058    -9.67e-07    1.0000    1.48e-08
#     reached t = 2.000 in 800 steps
#
#   Solution at t = 2.000
#            x      computed         exact       error
#     ------------------------------------------------
#       0.0000    0.00000000    0.00000000    0.00e+00
#       0.2500    0.70710677    0.70710678   -8.56e-09
#       0.5000    0.99999999    1.00000000   -8.87e-09
#       0.7500    0.70710677    0.70710678   -8.56e-09
#       1.0000    0.00000000    0.00000000   -3.37e-18
#     energy E(0) = 2.467060,  E(end) = 2.467058,  relative drift -9.675e-07
#     largest |error| over the grid: 1.482e-08
#
# READ THE DRIFT COLUMN AS A SHAPE, NOT AS A VALUE. It rises to 9e-5 and returns
# to -1e-6, twice, and t = 2 is exactly one period of this mode. The wobble is
# not loss: the energy is computed from the same stencils as the solution, so it
# is exact only to the order of the SPATIAL discretisation and breathes over a
# period. What matters is the value at the end of each period, and it does not
# walk. Halve the grid spacing and the wobble falls by four while that value
# stays where it is. The energy figure draws exactly that breathing.
#
# WHAT A DISSIPATIVE SCHEME WOULD LOOK LIKE HERE: the same column falling
# monotonically by a fixed fraction per step, with the solution staying smooth
# and entirely plausible the whole way down. That is why the column is printed.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_newmark_default.txt results/config_001_newmark_default.solution.txt results/config_001_newmark_default
```

The settings file holds, one per row: the grid points, the squared wave speed
`c2`, the time step, the number of steps, `beta`, the damping `m1`, and the
linear solver's relative tolerance. The second argument names the solution
table, the third the prefix the film and the figures are named from. Newmark at
`dt = 0.0025` on 161 points, over one period, prints:

```text
Example 06 - the wave equation by Newmark, with its energy watched
========================================================================

The problem  (ux = u', uxx = u'', ut = du/dt, utt = d2u/dt2)
  m2 * utt + m1 * ut - c2 * uxx = 0,   0 < x < 1
  m2         = 1                       the mass; m1, c2 are settings
  u(0, t)    = 0                       Dirichlet
  u(1, t)    = 0                       Dirichlet
  u(x, 0)    = sin(pi * x)             the first standing mode
  ut(x, 0)   = 0                       at rest
  exact u    = sin(pi * x) * cos(pi * c * t),   c = sqrt(c2), m1 = 0

What the compiler derived
  S           c2 * uxx                                  the space operator
  R           m2 * (u - 2 * uold + uolder) / (dt * dt)  the Newmark row
              + m1 * (u - uolder) / (2 * dt)            S = S(u), new level
              - (beta * S + (1 - 2 * beta) * sold + beta * solder)
  dR/du       m1 / (2 * dt) + m2 / dt^2                 couples u_i to itself
  dR/duxx     -beta * c2                                weights the u'' stencil
  R(exact)    0                                         the exact u, if m1 = 0
  h^2 u''     {1, -2, 1}                                centred, offsets -1..1
  matrix row i: dR/du [j = i] + dR/duxx w2_j / h^2
  E = sum_i w_i [m2 v^2 + c2 (um')^2 + (beta - 1/4) dt^2 c2 (v')^2] / 2
  v = (u - uold)/dt, um = (u + uold)/2, w = trapezoid weights

Run settings
  read from      configs/config_001_newmark_default.txt
  scheme order   2
  grid points    161   (h = 0.00625)
  c2             1
  time step dt   0.0025
  steps          800   (to t = 2.000)
  beta           0.25
  damping m1     0
  CFL c dt / h   0.400

Time stepping
    step       t      energy   rel. drift   max |u|   max error
  -------------------------------------------------------------
       0   0.000    2.467060     0.00e+00    1.0000    0.00e+00
     100   0.250    2.467170     4.45e-05    0.7071    1.18e-05
     200   0.500    2.467284     9.06e-05    0.0000    3.33e-05
     300   0.750    2.467172     4.52e-05    0.7071    3.54e-05
     400   1.000    2.467058    -9.64e-07    1.0000    8.97e-09
     500   1.250    2.467170     4.45e-05    0.7072    5.89e-05
     600   1.500    2.467284     9.06e-05    0.0001    1.00e-04
     700   1.750    2.467172     4.52e-05    0.7070    8.25e-05
     800   2.000    2.467058    -9.67e-07    1.0000    1.48e-08
  reached t = 2.000 in 800 steps

Solution at t = 2.000
         x      computed         exact       error
  ------------------------------------------------
    0.0000    0.00000000    0.00000000    0.00e+00
    0.2500    0.70710677    0.70710678   -8.56e-09
    0.5000    0.99999999    1.00000000   -8.87e-09
    0.7500    0.70710677    0.70710678   -8.56e-09
    1.0000    0.00000000    0.00000000   -3.37e-18
  energy E(0) = 2.467060,  E(end) = 2.467058,  relative drift -9.675e-07
  largest |error| over the grid: 1.482e-08

Files
  results/config_001_newmark_default.solution.txt      x, computed, exact, error
  results/config_001_newmark_default.film.html         one frame per 10 steps
  results/config_001_newmark_default.levels.svg        six time levels
  results/config_001_newmark_default.energy.svg        the energy drift
```

Read the drift column as a shape, not as a value. It rises to 9e-5 and returns to
-1e-6, twice, and `t = 2` is exactly one period of this mode. The wobble is not
loss: the energy is computed from the same stencils as the solution, so it is
exact only to the order of the spatial discretisation and breathes over a
period. What matters is the value at the end of each period, and it does not
walk.

## Results

![The relative energy drift over one period: it breathes and returns, with no trend.](../../../../../examples/buchar/pde/06_fdm_wave_energy/results/config_001_newmark_default.energy.svg)

*Figure 1.* The relative energy drift over one period: it breathes and returns, with no trend.

![Six time levels of the standing wave over one period.](../../../../../examples/buchar/pde/06_fdm_wave_energy/results/config_001_newmark_default.levels.svg)

*Figure 2.* Six time levels of the standing wave over one period.

*Figure 3.* The run as a film, one frame per ten steps. [Open the page](../../../../../examples/buchar/pde/06_fdm_wave_energy/results/config_001_newmark_default.film.html).

## The other runs

| Run | Energy drift | Error |
| --- | --- | --- |
| Newmark, one period, `dt = 0.0025` | -9.7e-7 | 1.5e-8 |
| Newmark, `dt = 0.02` | -9.5e-6 | 5.5e-4 |
| Newmark, `dt = 0.005` | +5.0e-6 | 3.4e-5 |
| explicit, CFL 0.8 | -3.9e-6 | 6.6e-10 |
| explicit, CFL 1.28 | stopped at step 28, unstable | |
| damped, `m1 = 0.5` | -0.633 | not applicable |

The two Newmark runs at `dt = 0.02` and `dt = 0.005` differ by four in the step
and by sixteen in the error, at an end time where the exact solution crosses
zero so that the phase error shows directly. That factor is the observable proof
that the start-up value is right: a first-order start would give a factor of four,
and would look perfectly reasonable on its own.

The explicit scheme past its stability limit grows without bound, and the program
stops it once the solution passes a limit and says why:

```text
Example 06 - the wave equation by Newmark, with its energy watched
========================================================================

The problem  (ux = u', uxx = u'', ut = du/dt, utt = d2u/dt2)
  m2 * utt + m1 * ut - c2 * uxx = 0,   0 < x < 1
  m2         = 1                       the mass; m1, c2 are settings
  u(0, t)    = 0                       Dirichlet
  u(1, t)    = 0                       Dirichlet
  u(x, 0)    = sin(pi * x)             the first standing mode
  ut(x, 0)   = 0                       at rest
  exact u    = sin(pi * x) * cos(pi * c * t),   c = sqrt(c2), m1 = 0

What the compiler derived
  S           c2 * uxx                                  the space operator
  R           m2 * (u - 2 * uold + uolder) / (dt * dt)  the Newmark row
              + m1 * (u - uolder) / (2 * dt)            S = S(u), new level
              - (beta * S + (1 - 2 * beta) * sold + beta * solder)
  dR/du       m1 / (2 * dt) + m2 / dt^2                 couples u_i to itself
  dR/duxx     -beta * c2                                weights the u'' stencil
  R(exact)    0                                         the exact u, if m1 = 0
  h^2 u''     {1, -2, 1}                                centred, offsets -1..1
  matrix row i: dR/du [j = i] + dR/duxx w2_j / h^2
  E = sum_i w_i [m2 v^2 + c2 (um')^2 + (beta - 1/4) dt^2 c2 (v')^2] / 2
  v = (u - uold)/dt, um = (u + uold)/2, w = trapezoid weights

Run settings
  read from      configs/config_005_explicit_unstable.txt
  scheme order   2
  grid points    161   (h = 0.00625)
  c2             1
  time step dt   0.008
  steps          400   (to t = 3.200)
  beta           0   (explicit central differences)
  damping m1     0
  CFL c dt / h   1.280   above 1 with beta = 0: expect growth

Time stepping
    step       t      energy   rel. drift   max |u|   max error
  -------------------------------------------------------------
       0   0.000    2.466731     0.00e+00    1.0000    0.00e+00
       3   0.024    2.466707    -9.53e-06    0.9972    5.82e-08
       7   0.056    2.466712    -7.46e-06    0.9846    3.16e-07
      10   0.080    2.466719    -4.76e-06    0.9686    6.41e-07
      14   0.112    2.466731     2.63e-07    0.9387    1.25e-06
      17   0.136    2.466742     4.70e-06    0.9101    2.96e-06
      21   0.168    2.467342     2.48e-04    0.8640    7.78e-04
      24   0.192    6.529041     1.65e+00    0.8413    5.70e-02
      28   0.224  3.9720e+05     1.61e+05   17.7541    1.76e+01
  DIVERGED at step 28 of 400: max |u| = 17.7541 passed the limit 10.0
  the run is unstable and was stopped: beta = 0 needs CFL <= 1

Files
  no solution file: the run did not finish
  results/config_005_explicit_unstable.film.html       one frame per step
  results/config_005_explicit_unstable.levels.svg      the last six levels
  results/config_005_explicit_unstable.energy.svg      the growth, log scale
```

![The explicit scheme at CFL 1.28: the energy grows by orders of magnitude within a few steps, on a log scale.](../../../../../examples/buchar/pde/06_fdm_wave_energy/results/config_005_explicit_unstable.energy.svg)

*Figure 4.* The explicit scheme at CFL 1.28: the energy grows by orders of magnitude within a few steps, on a log scale.

The damped run is the control. Its drift is -0.63 because the equation is
genuinely damped, and the difference between the two kinds of loss is visible in
one column:

![The energy with damping m1 = 0.5: a physical loss, falling steadily.](../../../../../examples/buchar/pde/06_fdm_wave_energy/results/config_006_damped.energy.svg)

*Figure 5.* The energy with damping m1 = 0.5: a physical loss, falling steadily.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
