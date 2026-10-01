<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# The heat equation, stepped through time

The heat equation on the unit interval is advanced in time step by step, and each
step is solved as the steady boundary-value problem the finite-difference
library already solves. The forcing is chosen so that the exact solution is
known, which makes the printed error the discretisation error and nothing else -
and lets four runs separate the error made in time from the error made in space.

## What it demonstrates

- Rothe's method - discretisation in time first - which replaces `u_t` by
  `(u^i - u^(i-1)) / dt` and leaves a two-point boundary-value problem in `x` at
  each time level.
- `fdm_theta_terms`, `fdm_history` and `fdm_advance` from `pde.fdm`: the
  weighting between time levels, the stored previous level, and the roll forward.
- A model written once in a module and differentiated by the library, with no
  Jacobian written by hand.
- The manufactured-solution check.
- A run drawn as a film, a figure of its levels, and a figure of its error over
  time.

## The problem

```text
u_t = a u_xx + f(x, t)    on 0 < x < 1,  t > 0
u(0, t) = u(1, t) = 0
u(x, 0) = sin(pi x)

exact solution   u = exp(-t) sin(pi x)
forcing          f = exp(-t) sin(pi x) (-1 + a pi^2)
```

The exact solution satisfies both boundary conditions and the initial
condition, and putting it into the equation gives the forcing. `theta` weights
the space side between the new level and the old one: 0.5 is Crank-Nicolson,
second order in `dt`; 1.0 is implicit Euler, first order and heavily damping.
Both are unconditionally stable, so neither explodes at a large step; they differ
in what the answer is worth.

## The program

The model lives in a module, `config.bu`, which the program imports. Its space
side is one line, and replacing that line and the exact solution solves a
different parabolic problem without changing `main.bu`:

```buchar
# The model, read while the program is compiled.
#
# THE PROBLEM. The heat equation on [0, 1], driven so that its answer is known:
#
#     u_t = a u_xx + f(x, t),     u(0, t) = u(1, t) = 0,   u(x, 0) = sin(pi x)
#
# f is manufactured from the exact solution
#
#     u = exp(-t) sin(pi x)
#
# which already satisfies both boundary conditions and the initial condition.
# Putting it into the equation, with u_t = -u and u_xx = -pi^2 u, gives
#
#     f = u_t - a u_xx = exp(-t) sin(pi x) (-1 + a pi^2)
#
# so the printed error is the discretisation error and nothing else - in SPACE
# from the three- or five-point stencil, and in TIME from the theta scheme.
# This example exists to separate those two, which is why the step and the grid
# are independent settings.
#
# THE SPACE SIDE IS ONE LINE, AND IT IS WRITTEN ONCE. `space` below is S in
#
#     mass u_t = S(u, u', u''),
#
# and everything else - the difference quotient in time, the weighting between
# levels, the Jacobian - is `pde.fdm`'s. Nothing here says the word "theta" and
# nothing here is differentiated by hand.
#
# TO SOLVE A DIFFERENT PARABOLIC PROBLEM, replace `space` and `exact`. A
# reaction term is `+ r*uu`, a nonlinear one is `+ r*uu*uu*uu`, and neither
# changes a line of `main.bu`: the first stays a one-step solve, the second
# starts needing the Newton loop that example 07 shows.

module config;

# 2 is the three-point window, 4 the five-point one. The stencil derived from
# this is compile-time work, so this value is too.
expr scheme_order = 2;

# The manufactured exact solution and the source it implies. The source is
# written in terms of U = u_exact(x, t) so the program can print it in the form
# it was manufactured in, rather than with the exponential and sine expanded.
expr exact(x, t)        = exp(-t) * sin(pi*x);
expr source_of(U, a)    = U * (-1. + a*pi*pi);
expr source(x, t, a)    = source_of(exact(x, t), a);

# S, the space side. `uu`, `du` and `d2u` are the placeholder names
# `pde.fdm` recognises; the rest are ordinary parameters. The operator is kept
# apart from the source only so the program can print the equation with f as a
# name.
expr operator(uu, du, d2u, a)    = a*d2u;
expr space(uu, du, d2u, x, t, a) = operator(uu, du, d2u, a) + source(x, t, a);

# The mass in front of u_t. One here; a material problem puts rho c_p here and
# nothing else changes.
expr mass = 1.;

# Both ends are held at zero, which the exact solution satisfies for every t.
expr left_value  = 0.;
expr right_value = 0.;
```

The main program assembles and solves one time level per step, exactly as the
steady examples assemble and solve once, and rolls the history forward:

```buchar
# A parabolic problem stepped through time, where each step is the steady
# problem examples 01 and 02 already solve.
#
#     u_t = a u_xx + f(x, t) on [0, 1],   u(0) = u(1) = 0
#
# Demonstrates: Rektorys' method of discretisation in time, `fdm_theta_terms`,
# `fdm_history` and `fdm_advance`, the manufactured-solution check that
# separates the error in time from the error in space, and a run drawn as a
# film, a figure of its levels and a figure of its error over time.
#
# THE ONLY DIFFERENCE FROM EXAMPLE 01 is a loop, exactly as example 02's only
# difference from example 01 was a loop. Example 01 assembles once and solves
# once. Example 02 wraps that in a Newton iteration. This one wraps it in a
# time loop instead - same assembly, same stencil, same Jacobian, one extra
# statement at the bottom to roll the history forward.
#
#     01  fill, solve                                     steady, linear
#     02  fill, solve, repeat until the step stops moving  steady, nonlinear
#     05  fill, solve, advance, repeat per time level      evolutionary, linear
#
# WHY A TIME STEP IS A BOUNDARY-VALUE PROBLEM. Rektorys' method - Rothe's
# method - replaces u_t by (u^i - u^(i-1))/dt and leaves an equation in x alone
# at each level. That equation is a two-point boundary-value problem, which is
# what `fdm_step` solves. Nothing in `pde.fdm` needed a new assembler, a new
# stencil or a new Jacobian to get here; the history is data, as fixed within a
# step as `a` or `x`, so `fdm_model` differentiates exactly what it always did.
#
# WHY ONE SOLVE PER STEP IS ENOUGH HERE. The residual is affine in the new
# level, so one Newton step lands on the answer and there is no inner loop at
# all. Example 07 adds a nonlinearity and the inner loop comes back.
#
# THETA, AND WHAT IT COSTS. `theta` weights the space side between the new
# level and the old one:
#
#     0.5   Crank-Nicolson    second order in dt
#     1.0   implicit Euler    first order in dt, and heavily damping
#
# Both are unconditionally stable, so neither will explode at a large step;
# they differ in what the answer is worth. The shipped configs run the same
# problem at both, and at two step sizes each, so the orders are readable
# straight off the four error numbers without anyone deriving anything.
#
#     row 0   grid points
#     row 1   a, the diffusivity
#     row 2   dt, the time step
#     row 3   number of steps
#     row 4   theta
#     row 5   the linear solver's relative tolerance
#
# THE CONFIG SET. `configs/` holds one settings file per thing this example is
# meant to show, each carrying its own explanation in `#` lines that `loadtxt`
# skips. `tests/examples/check_examples.py` runs the built executable once per
# config, from this directory, as
#
#     main.exe configs/<name>.txt results/<name>.solution.txt results/<name>
#
# and keeps what the program wrote and what it printed under `results/`, which
# is part of the example and is tracked. The third argument is a prefix: the
# figures are `<name>.film.html` - every time level, the initial one included -
# `<name>.levels.svg` and `<name>.error.svg`. A re-run has to reproduce all of
# them byte for byte.
#
# ROW 5 IS NOT DECORATION. `tolerance` is a RELATIVE residual, and the smallest
# one a Krylov solver can reach is about norm(A) times the machine epsilon. A
# 1/h^2 discretisation pushes norm(A) up as the grid refines, so a tolerance
# that works on a coarse grid reports `ns_iteration_limit` forever on a fine
# one - the solve does not become inaccurate, it stops claiming success. 1.e-10
# carries every config here; 1.e-12 fails at 321 points.
#
# THE NUMBERS TO CHECK, measured on 321 points over t = 0 to 0.2:
#
#     dt        theta = 1.0 (Euler)     theta = 0.5 (Crank-Nicolson)
#     0.05        1.78e-3                 9.97e-6
#     0.025       9.27e-4                 2.09e-6
#     0.0125      4.76e-4                 5.08e-6
#     0.00625     2.43e-4                 5.83e-6
#
# READ THE EULER COLUMN FIRST: it halves every time dt halves, which is what
# first order in time means, and it is measured rather than asserted.
#
# THE CRANK-NICOLSON COLUMN DOES NOT FALL, AND THAT IS THE POINT. It starts 180
# times smaller and then stops improving, because its time error has already
# dropped below the error the GRID makes - about 6e-6 at 321 points - and
# refining the step cannot fix a discretisation in x. The dip at dt = 0.025 is
# the two errors having opposite signs and partly cancelling; a reader who
# tunes a step to land on such a dip has tuned a coincidence. Refine the grid
# and the whole column drops with h^2, which is the other half of the same
# statement.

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

# The row: the theta-scheme residual and its three partial derivatives. S at
# the NEW level is passed symbolically, so `fdm_model` differentiates through
# it and the Jacobian carries the -theta dS/du'' that makes the step implicit.
# S at the old level is a number, because the old level is data.
expr row_terms(uu, du, d2u, uold, sold, dtv, th, x, t, a) =
    fdm_theta_terms(mass, uu, uold, dtv,
                    space(uu, du, d2u, x, t, a), sold, th);

# S at one point as a NUMBER, out of column 0 of the same recipe that produces
# its derivatives. This is why the model is written once: the value the history
# stores and the expression the Jacobian differentiates are the same `space`.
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

# The exact solution as a NUMBER, out of column 0 of the same recipe - the
# closed form in `config.bu` is the only one, and the error below is measured
# against it rather than against a copy typed in here.
expr exact_terms(x, t) = fdm_model(exact(x, t));

def exact_at(xv: float, tv: float) -> float:
    var r: vector[float, 4] = exact_terms(xv, tv);
    return r[0];
::

# One line of the "derived" block: a name, the text the compiler rendered for
# it while compiling, and what it is for.
def derived(name: string, value: string, meaning: string) -> void:
    print("  " + fmt_left(name, 12) + fmt_left(value, 36) + meaning);
::

# A colour between a light and a dark blue, so successive time levels darken
# towards the last one and the eye reads the order without a legend.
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

# grid points, a, dt, steps, theta, solver tolerance
var settings: vector[float, 6] = [41., 1.0, 0.002, 100., 0.5, 1.e-10];
let run_file: string = fdm_settings_path("fdm_run.txt");
let loaded: bool = fdm_settings(run_file, ref settings);
let n: int = int(settings[0]);
let diffusivity: float = settings[1];
let dt: float = settings[2];
let nsteps: int = int(settings[3]);
let theta: float = settings[4];
let solver_tolerance: float = settings[5];
let order: int = scheme_order;

# One exact solve per step: the cap is 1 and the mean-relative test never fires.
let ctl: fdm_control = fdm_control(max_iterations=1, min_step=1.e-12,
                                   damping=1.0, tolerance=solver_tolerance,
                                   solver_iterations=5000, restart=0,
                                   method=fm_gmres);

print("Example 05 - the heat equation stepped through time by Rothe's method");
print(fmt_repeat("=", 72));
print("");

# THE PROBLEM, AS THE COMPILER READ IT. Each right-hand side is `@text` of an
# `expr` in `config.bu`, rendered while compiling.
print("The problem  (ut = u_t, ux = u', uxx = u'')");
print("  m ut = " + @text(operator(u, ux, uxx, a))
      + " + f(x, t),   0 < x < 1,  t > 0,   m = " + @text(mass));
print("  f(x, t)       = " + @text(source_of(U, a)) + ",   U = exact u(x, t)");
print("  u(0, t)       = " + fmt_left(@text(left_value), 24) + "Dirichlet");
print("  u(1, t)       = " + fmt_left(@text(right_value), 24) + "Dirichlet");
print("  u(x, 0)       = " + fmt_left(@text(@simplify(exact(x, 0.))), 24)
      + "the initial level");
print("  exact u(x, t) = " + fmt_left(@text(exact(x, t)), 24)
      + "the manufactured solution");
print("");

# WHAT THE COMPILER DERIVED. The row a time step solves is the theta-scheme
# residual, rendered here with S and Sold standing for the space side at the
# new and the old level. Its partial derivatives are taken with S expanded,
# since the new level is what the step solves for: 1/dt on the diagonal is the
# time quotient, and -theta a is what makes the step implicit. R(exact) checks
# the CONTINUOUS equation, u_t - S = 0, at the manufactured solution.
print("What the compiler derived");
derived("S", @text(operator(u, ux, uxx, a) + f), "the space side, m ut = S");
# The row is too wide for the middle column, so it takes the line to itself.
print("  " + fmt_left("R", 12)
      + @text(fdm_theta_residual(m, u, uold, dt, S, Sold, theta)));
print("  " + fmt_left("", 12)
      + "the theta row;  S, Sold = S at the new, the old level");
derived("dR/du", @text(@d[u](fdm_theta_residual(mass, u, uold, dt,
                                    space(u, ux, uxx, x, t, a), Sold, theta))),
        "the time quotient");
derived("dR/dux", @text(@d[ux](fdm_theta_residual(mass, u, uold, dt,
                                    space(u, ux, uxx, x, t, a), Sold, theta))),
        "weights the u' stencil");
derived("dR/duxx", @text(@d[uxx](fdm_theta_residual(mass, u, uold, dt,
                                    space(u, ux, uxx, x, t, a), Sold, theta))),
        "weights the u'' stencil");
derived("R(exact)", @text(@simplify(mass*@d[t](exact(x, t))
                                    - space(exact(x, t), @d[x](exact(x, t)),
                                            @d[x:2](exact(x, t)), x, t, a))),
        "f(x, t) does manufacture u");
if order == 2:
    derived("h^2 u''", @text(fd_d2_3({-1., 0., 1.})), "centred, offsets -1..1");
else:
    derived("h^2 u''", @text(fd_d2_5({-2., -1., 0., 1., 2.})),
            "centred, offsets -2..2");
::
print("  matrix row i: dR/du [j = i] + dR/duxx w2_j / h^2, one solve per step");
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
print("  diffusivity a  " + str(diffusivity));
print("  time step dt   " + str(dt));
print("  steps          " + str(nsteps) + "   (t = 0 to "
      + fmt_fixed(dt * float(nsteps), 4) + ")");
var scheme_name: string = "";
if theta == 0.5:
    scheme_name = "   (Crank-Nicolson)";
::
if theta == 1.:
    scheme_name = "   (implicit Euler)";
::
print("  theta          " + str(theta) + scheme_name);
print("  solver tol.    " + str(solver_tolerance));
print("");

let grid: vector[float, 1] = fdm_grid(0., 1., n);
var u: vector[float, n];
var slope: vector[float, n];
var curv: vector[float, n];
var snew: vector[float, n];
var terms: matrix[float, n, 4];

# EVERY TIME LEVEL IS KEPT. Row s is u at t = s dt, row 0 the initial level, so
# the figures can draw the whole run once the loop is over.
var levels: matrix[float, nsteps + 1, n];
var time_of: vector[float, nsteps + 1];
var error_of: vector[float, nsteps + 1];

# The initial level, and the space side evaluated on it. A parabolic scheme
# reads one level back, so the older pair is primed with the same values and
# the theta recipe never looks at it.
for i in range(n):
    u[i] = exact_at(grid[i], 0.);
    levels[0, i] = u[i];
::
let d0: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
for i in range(n):
    var s0: vector[float, 4] =
        space_at(u[i], slope[i], curv[i], grid[i], 0., diffusivity);
    snew[i] = s0[0];
::
var hist: fdm_history = fdm_history_make(n, dt, 0.);
let primed: bool = fdm_history_prime(ref hist, u, snew, u, snew);

# Rothe's method. Per level: evaluate the row over the grid, solve once, store
# S at the new level for the next step, advance the clock.
var taken: int = 0;
var failed: bool = false;
for s in range(nsteps):
    let tnew: float = hist.t + hist.dt;
    let d1: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
    for i in range(n):
        var t4: vector[float, 4];
        if i == 0:
            t4 = fdm_dirichlet(u[i], left_value);
        else:
            if i == n - 1:
                t4 = fdm_dirichlet(u[i], right_value);
            else:
                t4 = row_at(u[i], slope[i], curv[i], hist.uprev[i],
                            hist.sold[i], hist.dt, theta, grid[i], tnew,
                            diffusivity);
            ::
        ::
        terms[i, 0] = t4[0];
        terms[i, 1] = t4[1];
        terms[i, 2] = t4[2];
        terms[i, 3] = t4[3];
    ::
    let report: fdm_report = fdm_step(order, grid, terms, ref u, ctl);
    if report.status != ns_success:
        failed = true;
        break;
    ::
    # The space side at the level just accepted, cached for the next step. It
    # is evaluated once here rather than once per step that reads it.
    let d2: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
    for i in range(n):
        var sn: vector[float, 4] =
            space_at(u[i], slope[i], curv[i], grid[i], tnew, diffusivity);
        snew[i] = sn[0];
    ::
    let advanced: bool = fdm_advance(ref hist, u, snew);
    taken = s + 1;
    time_of[taken] = hist.t;
    for i in range(n):
        levels[taken, i] = u[i];
        error_of[taken] = max(error_of[taken],
                              abs(u[i] - exact_at(grid[i], hist.t)));
    ::
::

# The time-stepping table: at most ten evenly spaced levels, the last always.
let stride: int = (taken + 8) // 9;
print("Time stepping");
print("  " + fmt_right("step", 6) + fmt_right("t", 10)
      + fmt_right("max error", 13));
print("  " + fmt_repeat("-", 29));
for s in range(taken + 1):
    if (s % max(stride, 1) == 0) or (s == taken):
        print("  " + fmt_right(str(s), 6)
              + fmt_right(fmt_fixed(time_of[s], 4), 10)
              + fmt_right(fmt_sci(error_of[s], 2), 13));
    ::
::
if failed:
    print("  the linear solve FAILED at step " + str(taken + 1) + " of "
          + str(nsteps));
    print("    the usual cause is row 5: a relative tolerance below");
    print("    norm(A) * eps is unreachable, and 1/h^2 raises norm(A)");
    print("    as the grid refines. Try 1.e-10.");
else:
    print("  reached t = " + fmt_fixed(hist.t, 4) + " in " + str(taken)
          + " steps, one linear solve each");
::
print("");

# A RUN THAT STOPPED EARLY HAS NO ERROR WORTH PRINTING. u is still whatever the
# last successful step left, and at step 1 that is the initial condition - whose
# error against the exact solution AT t = 0 is zero. Printing it would report a
# perfect run for a solve that never happened, which is the one failure mode a
# manufactured-solution example must not have.
var worst: float = 0.;
for i in range(n):
    worst = max(worst, abs(u[i] - exact_at(grid[i], hist.t)));
::
if failed:
    print("Solution  (the last good level, t = " + fmt_fixed(hist.t, 4) + ")");
else:
    print("Solution  (t = " + fmt_fixed(hist.t, 4) + ")");
::
print("  " + fmt_right("x", 8) + fmt_right("computed", 14)
      + fmt_right("exact", 14) + fmt_right("error", 12));
print("  " + fmt_repeat("-", 48));
for k in range(5):
    let i: int = k * ((n - 1) // 4);
    let want: float = exact_at(grid[i], hist.t);
    print("  " + fmt_right(fmt_fixed(grid[i], 4), 8)
          + fmt_right(fmt_fixed(u[i], 8), 14)
          + fmt_right(fmt_fixed(want, 8), 14)
          + fmt_right(fmt_sci(u[i] - want, 2), 12));
::
if failed:
    print("  largest |error|: not reported, no step was taken");
else:
    print("  largest |error| over the grid at t = " + fmt_fixed(hist.t, 4)
          + ": " + fmt_sci(worst, 3));
::

# THE SOLUTION FILE, one row per grid point at the last level reached, the
# columns named on standard output because `savetxt` writes numbers only.
if argc() >= 2:
    var solution: matrix[float, n, 4];
    for i in range(n):
        let want: float = exact_at(grid[i], hist.t);
        solution[i, 0] = grid[i];
        solution[i, 1] = u[i];
        solution[i, 2] = want;
        solution[i, 3] = u[i] - want;
    ::
    let written := savetxt(argv(2), solution, "whitespace", 12);
    print("");
    print("Files");
    if written == io_success:
        print("  " + fmt_left(argv(2), 53) + "x, computed, exact, error");
    else:
        print("  could not write " + argv(2));
    ::
::

# THE FIGURES, named from the prefix in the third argument. A computed level is
# drawn with markers on every k-th grid point - 321 markers would be a smear -
# and the exact level as a dashed line on a fine grid. The ranges are fixed and
# cover every level, so the film's axes do not move while the solution decays.
if argc() >= 3:
    let stem: string = argv(3);
    let fine: int = 101;
    let xs: vector[float, 1] = fdm_grid(0., 1., fine);

    # The marked subset: every k-th point, at most about forty, both ends kept.
    let every: int = (n - 2) // 40 + 1;
    var picked: list[int];
    for i in range(n):
        if (i % every == 0) or (i == n - 1):
            picked.append(i);
        ::
    ::
    let m: int = picked.len;
    var gx: vector[float, m];
    for j in range(m):
        gx[j] = grid[picked[j]];
    ::
    var computed_label: string = "computed, " + str(n) + " points";
    if every > 1:
        computed_label = "computed (every " + str(every) + "th of " + str(n)
                         + " points)";
    ::

    let lo: float = 0.;
    var hi: float = 1.;
    for s in range(taken + 1):
        for i in range(n):
            hi = max(hi, levels[s, i]);
        ::
    ::
    let pad: float = 0.06 * (hi - lo);
    var title: string = "u_t = a u_xx + f(x, t),   theta = " + str(theta)
                        + ",  dt = " + str(dt);
    if failed:
        title = title + "   (solve failed at step " + str(taken + 1) + ")";
    ::

    # The film: one frame per time level, the initial one included, and at
    # most about a hundred of them.
    let frame_every: int = (taken + 99) // 100;
    var reel: film = film_new(plot_options(
        width = 720., height = 440., title = title,
        xlabel = "x", ylabel = "u(x, t)", xmin = 0., xmax = 1.,
        ymin = lo - pad, ymax = hi + 3. * pad,
        copyright = figure_copyright, licence = figure_licence),
        film_options(interval_ms = 400));
    for s in range(taken + 1):
        if (s % max(frame_every, 1) == 0) or (s == taken):
            var frame: plot = film_plot(reel);
            var row: vector[float, m];
            for j in range(m):
                row[j] = levels[s, picked[j]];
            ::
            var ys: vector[float, fine];
            for i in range(fine):
                ys[i] = exact_at(xs[i], time_of[s]);
            ::
            plot_add(ref frame, gx, row,
                     curve_style(colour = "#3b6ea5", width = 1.5,
                                 marker = 3.5),
                     computed_label);
            plot_add(ref frame, xs, ys,
                     curve_style(colour = "#c0392b", width = 1.5,
                                 dash = "7,4"),
                     "exact");
            var label: string = "initial level,  t = 0";
            if s > 0:
                label = "step " + str(s) + ",  t = "
                        + fmt_fixed(time_of[s], 4);
            ::
            # Epilog text is centred on its point, which here is above the
            # curves in the headroom the film's range leaves for it.
            plot_epilog_text(ref frame, 0.5, hi + 1.8 * pad, label,
                             "#222222", 13.);
            let kept: bool = film_frame(ref reel, frame);
        ::
    ::
    let s1: canvas_status = film_write(reel, stem + ".film.html");

    # The levels in one figure: all of them when there are at most seven, else
    # six spread evenly over the run. Each has its exact level dashed beside it.
    var p: plot = plot_new(plot_options(
        width = 720., height = 440., title = title,
        xlabel = "x", ylabel = "u(x, t)", xmin = 0., xmax = 1.,
        ymin = lo - pad, ymax = hi + pad,
        copyright = figure_copyright, licence = figure_licence));
    var count: int = taken + 1;
    if count > 7:
        count = 6;
    ::
    var last_drawn: int = -1;
    for j in range(count):
        var s: int = j;
        if taken + 1 > 7:
            s = int(round(float(j * taken) / float(count - 1)));
        ::
        if s > last_drawn:
            var row: vector[float, m];
            for k in range(m):
                row[k] = levels[s, picked[k]];
            ::
            var ys: vector[float, fine];
            for i in range(fine):
                ys[i] = exact_at(xs[i], time_of[s]);
            ::
            var shade: float = 1.;
            if count > 1:
                shade = float(j) / float(count - 1);
            ::
            plot_add(ref p, gx, row,
                     curve_style(colour = ramp(shade), width = 1.3,
                                 marker = 3.),
                     "t = " + fmt_fixed(time_of[s], 4));
            var exact_label: string = "";
            if j == 0:
                exact_label = "exact";
            ::
            plot_add(ref p, xs, ys,
                     curve_style(colour = "#c0392b", width = 1.5,
                                 dash = "7,4"),
                     exact_label);
            last_drawn = s;
        ::
    ::
    let s2: canvas_status = plot_write_svg(p, stem + ".levels.svg");

    # The error over time, on a decade axis. The initial level is exact, so the
    # curve starts at the first step; a run that took none has no error to draw.
    var s3_ok: bool = true;
    if taken > 0:
        var ts: vector[float, taken];
        var es: vector[float, taken];
        for s in range(taken):
            ts[s] = time_of[s + 1];
            es[s] = error_of[s + 1];
        ::
        # The y range is widened to whole decades so the axis carries ticks.
        var e_lo: float = es[0];
        var e_hi: float = es[0];
        for s in range(taken):
            e_lo = min(e_lo, es[s]);
            e_hi = max(e_hi, es[s]);
        ::
        var q: plot = plot_new(plot_options(
            width = 720., height = 340.,
            title = "largest |computed - exact| over the grid",
            xlabel = "t", ylabel = "max error", xmin = 0.,
            xmax = time_of[taken], logy = true, legend = false,
            ymin = 10. ^ floor(log10(e_lo)), ymax = 10. ^ ceil(log10(e_hi)),
            copyright = figure_copyright, licence = figure_licence));
        plot_add(ref q, ts, es,
                 curve_style(colour = "#3b6ea5", width = 1.3, marker = 3.),
                 "");
        let s3: canvas_status = plot_write_svg(q, stem + ".error.svg");
        s3_ok = plot_ok(s3);
    ::

    if film_ok(s1) and plot_ok(s2) and s3_ok and (film_dropped(reel) == 0):
        if taken > 0:
            print("  " + fmt_left(stem + ".film.html", 53)
                  + "one frame per level");
            print("  " + fmt_left(stem + ".levels.svg", 53)
                  + "levels against exact");
            print("  " + fmt_left(stem + ".error.svg", 53)
                  + "the error over time");
        else:
            print("  " + fmt_left(stem + ".film.html", 53)
                  + "the initial level only");
            print("  " + fmt_left(stem + ".levels.svg", 53)
                  + "the initial level only");
            print("  no error figure: no step was taken");
        ::
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 05 - the heat equation stepped through time by Rothe's method
#   ========================================================================
#
#   The problem  (ut = u_t, ux = u', uxx = u'')
#     m ut = a * uxx + f(x, t),   0 < x < 1,  t > 0,   m = 1
#     f(x, t)       = U * (-1 + a * pi * pi),   U = exact u(x, t)
#     u(0, t)       = 0                       Dirichlet
#     u(1, t)       = 0                       Dirichlet
#     u(x, 0)       = sin(pi * x)             the initial level
#     exact u(x, t) = exp(-t) * sin(pi * x)   the manufactured solution
#
#   What the compiler derived
#     S           a * uxx + f                         the space side, m ut = S
#     R           m * (u - uold) / dt - (theta * S + (1 - theta) * Sold)
#                 the theta row;  S, Sold = S at the new, the old level
#     dR/du       1 / dt                              the time quotient
#     dR/dux      0                                   weights the u' stencil
#     dR/duxx     -a * theta                          weights the u'' stencil
#     R(exact)    0                                   f(x, t) does manufacture u
#     h^2 u''     {1, -2, 1}                          centred, offsets -1..1
#     matrix row i: dR/du [j = i] + dR/duxx w2_j / h^2, one solve per step
#
#   Run settings
#     no settings file - wrote fdm_run.txt with the defaults
#     scheme order   2
#     grid points    41   (h = 0.02500)
#     diffusivity a  1
#     time step dt   0.002
#     steps          100   (t = 0 to 0.2000)
#     theta          0.5   (Crank-Nicolson)
#     solver tol.    1e-10
#
#   Time stepping
#       step         t    max error
#     -----------------------------
#          0    0.0000     0.00e+00
#         12    0.0240     1.07e-04
#         24    0.0480     1.89e-04
#         36    0.0720     2.51e-04
#         48    0.0960     2.98e-04
#         60    0.1200     3.32e-04
#         72    0.1440     3.57e-04
#         84    0.1680     3.75e-04
#         96    0.1920     3.86e-04
#        100    0.2000     3.89e-04
#     reached t = 0.2000 in 100 steps, one linear solve each
#
#   Solution  (t = 0.2000)
#            x      computed         exact       error
#     ------------------------------------------------
#       0.0000    0.00000000    0.00000000    0.00e+00
#       0.2500    0.57920506    0.57893007    2.75e-04
#       0.5000    0.81911965    0.81873075    3.89e-04
#       0.7500    0.57920506    0.57893007    2.75e-04
#       1.0000    0.00000000    0.00000000   -4.93e-18
#     largest |error| over the grid at t = 0.2000: 3.889e-04
#
# THE DEFAULT RUN IS SPACE-LIMITED, deliberately, because that is the state a
# reader will most often be in without knowing it. 41 points is a coarse grid,
# and 3.9e-4 is what its h^2 costs; refining dt from 0.004 to 0.001 moves that
# number only in the fifth digit. The shipped configs put the grid at 321 points
# so that the time error is the one being measured, and only then does theta
# make a visible difference.
#
# THINGS WORTH CHANGING. Set theta to 1 and the error grows by a factor of four
# hundred at the same step - implicit Euler is first order, and a decaying
# solution is the case it handles worst. Set it to 0 for the explicit scheme and
# the run survives at dt = 0.002 on 41 points but not on 321, where the
# parabolic limit dt <= h^2/(2a) is about 5e-6. Nothing here enforces that
# limit, because the scheme is assembled from the same weights either way.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_crank_nicolson.txt results/config_001_crank_nicolson.solution.txt results/config_001_crank_nicolson
```

The settings file holds the grid points, the diffusivity, the time step, the
number of steps, `theta`, and the linear solver's relative tolerance. The second
argument names the solution table to write and the third the prefix the figures
are named from. Crank-Nicolson at `dt = 0.05` on 321 points prints:

```text
Example 05 - the heat equation stepped through time by Rothe's method
========================================================================

The problem  (ut = u_t, ux = u', uxx = u'')
  m ut = a * uxx + f(x, t),   0 < x < 1,  t > 0,   m = 1
  f(x, t)       = U * (-1 + a * pi * pi),   U = exact u(x, t)
  u(0, t)       = 0                       Dirichlet
  u(1, t)       = 0                       Dirichlet
  u(x, 0)       = sin(pi * x)             the initial level
  exact u(x, t) = exp(-t) * sin(pi * x)   the manufactured solution

What the compiler derived
  S           a * uxx + f                         the space side, m ut = S
  R           m * (u - uold) / dt - (theta * S + (1 - theta) * Sold)
              the theta row;  S, Sold = S at the new, the old level
  dR/du       1 / dt                              the time quotient
  dR/dux      0                                   weights the u' stencil
  dR/duxx     -a * theta                          weights the u'' stencil
  R(exact)    0                                   f(x, t) does manufacture u
  h^2 u''     {1, -2, 1}                          centred, offsets -1..1
  matrix row i: dR/du [j = i] + dR/duxx w2_j / h^2, one solve per step

Run settings
  read from      configs/config_001_crank_nicolson.txt
  scheme order   2
  grid points    321   (h = 0.00313)
  diffusivity a  1
  time step dt   0.05
  steps          4   (t = 0 to 0.2000)
  theta          0.5   (Crank-Nicolson)
  solver tol.    1e-10

Time stepping
    step         t    max error
  -----------------------------
       0    0.0000     0.00e+00
       1    0.0500     5.05e-06
       2    0.1000     7.85e-06
       3    0.1500     9.31e-06
       4    0.2000     9.97e-06
  reached t = 0.2000 in 4 steps, one linear solve each

Solution  (t = 0.2000)
         x      computed         exact       error
  ------------------------------------------------
    0.0000    0.00000000    0.00000000    0.00e+00
    0.2500    0.57892302    0.57893007   -7.05e-06
    0.5000    0.81872078    0.81873075   -9.97e-06
    0.7500    0.57892302    0.57893007   -7.05e-06
    1.0000    0.00000000    0.00000000    1.83e-18
  largest |error| over the grid at t = 0.2000: 9.970e-06

Files
  results/config_001_crank_nicolson.solution.txt       x, computed, exact, error
  results/config_001_crank_nicolson.film.html          one frame per level
  results/config_001_crank_nicolson.levels.svg         levels against exact
  results/config_001_crank_nicolson.error.svg          the error over time
```

## Results

![Computed levels at t = 0, 0.05, 0.1, 0.15 and 0.2 against the exact solution, Crank-Nicolson with dt = 0.05.](../../../../../examples/buchar/pde/05_fdm_parabolic_evolution/results/config_001_crank_nicolson.levels.svg)

*Figure 1.* Computed levels at t = 0, 0.05, 0.1, 0.15 and 0.2 against the exact solution, Crank-Nicolson with dt = 0.05.

![The largest error over the grid at each time level.](../../../../../examples/buchar/pde/05_fdm_parabolic_evolution/results/config_001_crank_nicolson.error.svg)

*Figure 2.* The largest error over the grid at each time level.

*Figure 3.* The whole run as a film, one frame per time level. [Open the page](../../../../../examples/buchar/pde/05_fdm_parabolic_evolution/results/config_001_crank_nicolson.film.html).

## The error in time and the error in space

Four runs on the same 321-point grid, at two time steps for each scheme, give the
largest error at `t = 0.2`:

| `dt` | Implicit Euler | Crank-Nicolson |
| --- | --- | --- |
| 0.05 | 1.78e-3 | 9.97e-6 |
| 0.0125 | 4.76e-4 | 5.08e-6 |

The implicit Euler error falls by about four when the step is quartered, which
is what first order in time means, measured rather than asserted. The
Crank-Nicolson error starts 180 times smaller and then hardly improves: its time
error has already dropped below the error the grid makes, about 6e-6 at 321
points, and refining the step cannot fix a discretisation in `x`. Refine the grid
and that floor drops with `h^2`.

![The largest error over time for implicit Euler at dt = 0.05: two orders of magnitude above Crank-Nicolson at the same step.](../../../../../examples/buchar/pde/05_fdm_parabolic_evolution/results/config_003_implicit_euler.error.svg)

*Figure 4.* The largest error over time for implicit Euler at dt = 0.05: two orders of magnitude above Crank-Nicolson at the same step.

## A tolerance the solver cannot reach

The tolerance is a relative residual, and the smallest one an iterative solver
can reach is about the norm of the matrix times the machine epsilon. A `1/h^2`
discretisation raises that norm as the grid refines, so a tolerance that works on
a coarse grid becomes unreachable on a fine one: the solve does not become
inaccurate, it stops claiming success. The fifth settings file asks for `1e-12`
on 321 points, and the program stops at the first step and says why:

```text
Example 05 - the heat equation stepped through time by Rothe's method
========================================================================

The problem  (ut = u_t, ux = u', uxx = u'')
  m ut = a * uxx + f(x, t),   0 < x < 1,  t > 0,   m = 1
  f(x, t)       = U * (-1 + a * pi * pi),   U = exact u(x, t)
  u(0, t)       = 0                       Dirichlet
  u(1, t)       = 0                       Dirichlet
  u(x, 0)       = sin(pi * x)             the initial level
  exact u(x, t) = exp(-t) * sin(pi * x)   the manufactured solution

What the compiler derived
  S           a * uxx + f                         the space side, m ut = S
  R           m * (u - uold) / dt - (theta * S + (1 - theta) * Sold)
              the theta row;  S, Sold = S at the new, the old level
  dR/du       1 / dt                              the time quotient
  dR/dux      0                                   weights the u' stencil
  dR/duxx     -a * theta                          weights the u'' stencil
  R(exact)    0                                   f(x, t) does manufacture u
  h^2 u''     {1, -2, 1}                          centred, offsets -1..1
  matrix row i: dR/du [j = i] + dR/duxx w2_j / h^2, one solve per step

Run settings
  read from      configs/config_005_tolerance_too_tight.txt
  scheme order   2
  grid points    321   (h = 0.00313)
  diffusivity a  1
  time step dt   0.05
  steps          4   (t = 0 to 0.2000)
  theta          0.5   (Crank-Nicolson)
  solver tol.    1e-12

Time stepping
    step         t    max error
  -----------------------------
       0    0.0000     0.00e+00
  the linear solve FAILED at step 1 of 4
    the usual cause is row 5: a relative tolerance below
    norm(A) * eps is unreachable, and 1/h^2 raises norm(A)
    as the grid refines. Try 1.e-10.

Solution  (the last good level, t = 0.0000)
         x      computed         exact       error
  ------------------------------------------------
    0.0000    0.00000000    0.00000000    0.00e+00
    0.2500    0.70710678    0.70710678    0.00e+00
    0.5000    1.00000000    1.00000000    0.00e+00
    0.7500    0.70710678    0.70710678    0.00e+00
    1.0000    0.00000000    0.00000000    0.00e+00
  largest |error|: not reported, no step was taken

Files
  results/config_005_tolerance_too_tight.solution.txt  x, computed, exact, error
  results/config_005_tolerance_too_tight.film.html     the initial level only
  results/config_005_tolerance_too_tight.levels.svg    the initial level only
  no error figure: no step was taken
```

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
