<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A driven pulse leaving through open ends

A pulse is driven into a layered medium, crosses a boundary where the wave speed
doubles, and leaves through both ends of the domain. The ends are absorbing
boundaries written as ordinary residuals, and the energy budget measures how
much of the pulse actually left - against a control run with one end closed,
without which the result would prove nothing.

## What it demonstrates

- `fdm_outgoing_terms`, an absorbing boundary condition written as an ordinary
  residual.
- A layered coefficient in conservative form, `(kappa u')'`, whose derivative
  the compiler works out from the shape of `kappa`.
- An energy budget that has to rise and then fall, rather than stay flat.
- GMRES with a full restart, because one-sided boundary rows make the system
  nonsymmetric.
- A film of the run, its time levels, and its energy on a decade axis.

## The problem

```text
u_tt = (kappa(x) u')' + f(x, t)   on 0 < x < 4,  at rest at t = 0

kappa(x) = kl + (kr - kl) (0.5 + atan((x - x0) / w) / pi)
f(x, t)  = amp exp(-x / depth) exp(-((t - t0) / dur)^2)
x = 0:  u_t - c u' = 0          x = 4:  u_t + c u' = 0,   c = sqrt(kappa)
```

Only the numbers in `kappa` come from the settings file; its shape is compiled,
because `kappa'` is derived from it - the program prints the derivative the
compiler produced. In the drive, the brackets around `((t - t0) / dur)^2` are
not decoration: a unary minus binds tighter than `^`, so `-z^2` would mean
`(-z)^2`, a Gaussian turned into a blow-up.

## A boundary condition is an equation at one point

Nothing in the finite-difference library treats a boundary as a special kind of
object. `fdm_outgoing_terms` builds

```text
(3u^i - 4u^(i-1) + u^(i-2)) / (2 dt) + c u' = 0
```

from the same history the bulk rows read and the same one-sided stencil the
library produces at the endpoint, so `u'` there is accurate to the scheme's
order and the boundary is not the weak link in a second-order run. The sign of
the speed is the outward direction: `+c` at the right end, `-c` at the left.
Getting it wrong does not fail - it doubles the reflection.

## The model and the program

```buchar
# The model, read while the program is compiled.
#
# THE PROBLEM. A pulse driven into a layered medium, leaving through the ends
# rather than bouncing off them:
#
#     u_tt = (kappa(x) u_x)_x + f(x, t)      on [0, 4]
#
# with kappa stepping from `kappa_left` to `kappa_right` across a smooth
# transition, so the wave speed sqrt(kappa) changes partway along. This is the
# one-dimensional form of the layered pulse-propagation model this corpus's
# reference simulations are built around.
#
# THE CONSERVATIVE FORM MATTERS. Written out,
#
#     (kappa u_x)_x = kappa u_xx + kappa' u_x
#
# and the second term is not optional. Dropping it - writing `kappa(x) u_xx`,
# which looks like the same equation - gets the reflection at the layer
# boundary wrong, because it is exactly the term that carries the impedance
# change. Both kappa and kappa' are supplied per point, so the model below is
# the conservative one.
#
# THE TRANSITION IS SMOOTH, DELIBERATELY. kappa' has to exist for the form
# above to mean anything, so the layers are joined by an arctangent ramp of
# finite width rather than by a jump. A genuinely DISCONTINUOUS interface is a
# different mechanism - it is a matching condition in u'(x-) and u'(x+), which
# is what example 04 assembles with `fs_minus` and `fs_plus`. Combining the two
# is the natural next step and is not done here.
#
# THE DRIVE is a pulse: a Gaussian in time, decaying exponentially into the
# material from the driven face,
#
#     f = amp exp(-x/depth) exp(-((t - t0)/width)^2)
#
# which is the shape of a short absorbed-energy deposit. It is smooth in t, so
# no cutoff and no conditional is needed - a `derive` recipe cannot branch on a
# run-time value anyway.
#
# BOTH ENDS LET THE WAVE OUT, and that is the point of the example. In one
# space dimension the outgoing condition
#
#     u_t + c u' = 0   at the right,     u_t - c u' = 0   at the left
#
# is EXACT for the constant-coefficient wave equation - not an approximation,
# not an absorbing layer. The two-dimensional models this is ported from need a
# PML because no such exact local condition exists there; in one dimension the
# device is unnecessary and the honest thing is to say so.

module config;

# 2 is the three-point window, 4 the five-point one. The stencil derived from
# this is compile-time work, so this value is too.
expr scheme_order = 2;

# The domain, [0, domain_length].
expr domain_length = 4.;

# S, the space side, in conservative form. `uu`, `du` and `d2u` are the
# placeholder names `pde.fdm` recognises; `kap` and `dkap` are kappa and its
# derivative at the point, and `fsrc` the drive there and then. All three are
# functions of x and t alone, so they enter as numbers and the Jacobian is
#
#     dS/du = 0,    dS/du' = kap',    dS/du'' = kap
#
# which `fdm_model` works out rather than anyone writing it.
expr space(uu, du, d2u, kap, dkap, fsrc) = kap*d2u + dkap*du + fsrc;

# The mass in front of u_tt: density, one here.
expr mass2 = 1.;

# kappa(x): `kl` on the left, `kr` on the right, joined at `x0` by an
# arctangent ramp of width `w`. Only the program's numbers come from the
# settings file; the SHAPE is compiled, because kappa' is derived from it -
# `@d[x]` of this line is the kappa' the program uses, and nobody wrote
#
#     kappa' = (kr - kl) / (pi w (1 + ((x - x0)/w)^2))
#
# which is what the compiler prints for it.
expr kappa_of(x, kl, kr, x0, w) = kl + (kr - kl)*(0.5 + atan((x - x0)/w)/pi);

# The drive. It belongs here with the rest of the model, but it is not part of
# what gets differentiated: it depends on x and t alone, so dS/du, dS/du' and
# dS/du'' do not see it and it reaches `space` as a number, `fsrc`. It is an
# `expr` only so the program can print it and evaluate it from the one line.
#
# THE MINUS SIGN SITS OUTSIDE THE SQUARE, AND THE BRACKETS ARE NOT DECORATION.
# A unary minus binds tighter than `^` here, so `-z^2` means (-z)^2 = +z^2 - a
# Gaussian turned into a blow-up. The extra pair makes it -(z^2).
expr drive(x, t, amp, depth, t0, dur) =
    amp*exp(-x/depth)*exp(-(((t - t0)/dur)^2));
```

```buchar
# A driven pulse crossing a layer boundary and leaving through the ends.
#
#     u_tt = (kappa(x) u_x)_x + f(x, t) on [0, 4]
#
# Demonstrates: `fdm_outgoing_terms` - an absorbing boundary written as an
# ordinary residual - a layered coefficient in conservative form whose
# derivative the compiler works out, the energy budget that shows how much of
# the pulse actually left, and a run drawn as a film, as time levels and as an
# energy curve.
#
# WHY A BOUNDARY CONDITION CAN MENTION u_t AT ALL. Nothing in `pde.fdm` treats
# a boundary as a special kind of object. A boundary row is an equation at one
# point, and `fdm_outgoing_terms` builds the residual
#
#     (3u^i - 4u^(i-1) + u^(i-2))/(2 dt) + c u' = 0
#
# from the same history the bulk rows read and the same one-sided stencil
# `fdm_derivatives` already produces AT the endpoint. That second fact is what
# makes the condition worth anything: u' at x = 0 comes from the fully forward
# window and is accurate to the scheme's order, not to first order, so the
# boundary is not the weak link in an otherwise second-order run. The time
# derivative is the two-level one-sided difference, second order for the same
# reason.
#
# THE SIGN OF `speed` IS THE OUTWARD DIRECTION: +c at the right, where leaving
# means increasing x, and -c at the left. Getting it wrong does not fail - it
# doubles the reflection, which is why the reflecting config is shipped beside
# the absorbing one, so the two look different on the same run.
#
# WHAT THE ENERGY MEANS HERE, AND IT IS NOT WHAT IT MEANT IN EXAMPLES 06 AND 07.
# There the energy had to stay flat. Here it MUST NOT: the drive puts energy in
# and the open ends take it out, so the curve rises while the pulse is being
# made and falls as it leaves. Flat would mean the boundary was reflecting. The
# number to read is the energy left at the end against the peak - a few percent
# with the outgoing condition, and essentially all of it with a reflecting one.
#
# A UNIFORM OFFSET IS LEFT BEHIND, AND IT IS NOT A LEAK. When the pulse has
# gone the field does not return to zero: it settles onto a constant, about
# 0.026 in the default run. That constant is a genuine solution of everything
# being solved here - u_t and u_x both vanish for it, so it satisfies the
# equation and BOTH outgoing conditions exactly, and it carries no energy,
# which is why the energy still falls to 1e-6 of its peak. Physically it is the
# net displacement the drive deposited: integrating the equation across the
# domain shows that an unbalanced source moves the mean, and open ends do not
# hold it in place. The run therefore reports the offset and the departure from
# it separately - the second is the wave that is genuinely still inside, and it
# is the one that has to be small.
#
# THE RESIDUE IS NOT ALL ERROR. Some of the pulse genuinely comes back: the
# step in kappa is an impedance change, and an impedance change reflects. With
# sqrt(kappa) going from 1 to 2 the amplitude reflection coefficient is
# (2-1)/(2+1) = 1/3, so about a ninth of the incident energy turns around at
# the layer - physics, not the boundary condition. That reflected part then
# runs back and leaves through the left end, which is why the run is given
# enough time for it to do so.
#
# BICGSTAB IS NOT AN OPTION HERE, and `pde.fdm` says why in its own comments: a
# one-sided boundary row mixed into an otherwise symmetric discretisation makes
# the system genuinely nonsymmetric, and unpreconditioned BiCGStab breaks down
# on it at every tolerance. This example names `fm_gmres` with a full restart.
# It is the same reason example 04 does.
#
# THE SETTINGS FILE AND THE CONFIG SET. The run-time numbers come from a text
# file named on the command line, or from `fdm_run.txt` when no name is given;
# a file that is not there yet is written with the defaults below, one number
# per row. `configs/` holds one settings file per thing this example is meant
# to show, each carrying its own explanation in `#` lines that `loadtxt` skips.
# `tests/examples/check_examples.py` runs the built executable once per config,
# from this directory, as
#
#     main.exe configs/<name>.txt results/<name>.solution.txt results/<name>
#
# The second argument names the solution file, x, kappa and u at the end. The
# third is a prefix, and every figure is named from it: `<name>.film.html`, one
# frame every 20 steps; `<name>.levels.svg`, u at six times; and
# `<name>.energy.svg`, the energy inside the domain against t on a decade axis.
# Both are kept under `results/` beside what the program printed, and a re-run
# has to reproduce them byte for byte.
#
#     row 0   grid points
#     row 1   kappa on the left
#     row 2   kappa on the right
#     row 3   the interface position
#     row 4   the transition width
#     row 5   dt
#     row 6   number of steps
#     row 7   beta
#     row 8   the drive amplitude
#     row 9   the drive's decay depth into the material
#     row 10  the drive's centre time
#     row 11  the drive's duration
#     row 12  right boundary: 0 outgoing, 1 reflecting
#     row 13  the linear solver's relative tolerance
#
# THE NUMBERS TO CHECK, measured by the shipped configs:
#
#     config                   energy left / peak    residual wave
#     001 outgoing, kappa 1-4   1.3e-6                2.8e-5
#     002 reflecting right      7.1e-1                2.6e-2
#     003 uniform, kappa 1      2.3e-7                6.4e-6
#     004 outgoing, kappa 1-16  3.6e-8                5.8e-6
#
# CONFIG 002 IS THE CONTROL, and without it the others prove nothing. A run
# where the energy has fallen to a millionth could be a working absorbing
# boundary, or it could be a run too short for anything to have reached the
# end. Closing one end and changing nothing else answers that: the same pulse,
# the same duration, and 71% of the energy still inside. The factor between the
# two columns is what the outgoing condition is worth.
#
# CONFIG 003 IS THE FLOOR. With kappa uniform there is nothing inside to
# reflect, so what is left - 2.3e-7 - is what the condition itself fails to
# absorb on this grid. Config 001 leaves about six times more than that, and
# the difference is the ninth of the energy that the impedance step genuinely
# turns around, not a defect in the boundary.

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

# A bulk row: the Newmark residual, with S at the new level passed symbolically
# so the Jacobian carries kappa and kappa'.
expr row_terms(uu, du, d2u, uold, uolder, sold, solder, dtv, bt,
               kap, dkap, fsrc) =
    fdm_newmark_terms(mass2, 0., uu, uold, uolder, dtv,
                      space(uu, du, d2u, kap, dkap, fsrc), sold, solder, bt);

# An outgoing boundary row. It reads the same two stored levels.
expr out_terms(uu, du, uold, uolder, dtv, speedv) =
    fdm_outgoing_terms(speedv, uu, uold, uolder, dtv, du);

# S at one point as a NUMBER, out of column 0 of the same recipe.
expr space_terms(uu, du, d2u, kap, dkap, fsrc) =
    fdm_model(space(uu, du, d2u, kap, dkap, fsrc));

# kappa and kappa' at a point, out of ONE recipe. `fdm_model` differentiates
# by the placeholder `uu`, so putting x in that slot makes column 0 kappa(x)
# and column 1 dkappa/dx - the derivative `@d` works out, not a formula typed
# in beside it. The drive is read out of column 0 the same way; going through
# `fdm_model` is simply how a transcendental `expr` becomes a number here.
expr kappa_terms(uu, ka, kb, xc, xw) = fdm_model(kappa_of(uu, ka, kb, xc, xw));
expr drive_terms(uu, tt, fa, fd, ft, fw) =
    fdm_model(drive(uu, tt, fa, fd, ft, fw));

def row_at(uu: float, du: float, d2u: float, uold: float, uolder: float,
           sold: float, solder: float, dtv: float, bt: float, kap: float,
           dkap: float, fsrc: float) -> vector[float, 1]:
    var r: vector[float, 4] = row_terms(uu, du, d2u, uold, uolder, sold,
                                        solder, dtv, bt, kap, dkap, fsrc);
    return r;
::

def out_at(uu: float, du: float, uold: float, uolder: float, dtv: float,
           speedv: float) -> vector[float, 1]:
    var r: vector[float, 4] = out_terms(uu, du, uold, uolder, dtv, speedv);
    return r;
::

def space_at(uu: float, du: float, d2u: float, kap: float, dkap: float,
             fsrc: float) -> vector[float, 1]:
    var r: vector[float, 4] = space_terms(uu, du, d2u, kap, dkap, fsrc);
    return r;
::

def kappa_at(x: float, ka: float, kb: float, xc: float,
             xw: float) -> vector[float, 1]:
    var r: vector[float, 4] = kappa_terms(x, ka, kb, xc, xw);
    return r;
::

def drive_at(x: float, tt: float, fa: float, fd: float, ft: float,
             fw: float) -> float:
    var r: vector[float, 4] = drive_terms(x, tt, fa, fd, ft, fw);
    return r[0];
::

# One line of the "derived" block: a name, the text the compiler rendered for
# it while compiling, and what it is for.
def derived(name: string, value: string, meaning: string) -> void:
    print("  " + fmt_left(name, 12) + fmt_left(value, 44) + meaning);
::

# A colour between a light and a dark blue, so later time levels are darker
# and the eye reads the order without a legend.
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

var settings: vector[float, 14] =
    [401., 1.0, 4.0, 1.5, 0.1, 0.0025, 2000., 0.25,
     1.0, 0.3, 0.5, 0.15, 0., 1.e-10];
let run_file: string = fdm_settings_path("fdm_run.txt");
let loaded: bool = fdm_settings(run_file, ref settings);
let n: int = int(settings[0]);
let kappa_left: float = settings[1];
let kappa_right: float = settings[2];
let interface_x: float = settings[3];
let transition: float = settings[4];
let dt: float = settings[5];
let nsteps: int = int(settings[6]);
let beta: float = settings[7];
let amplitude: float = settings[8];
let depth: float = settings[9];
let pulse_time: float = settings[10];
let pulse_width: float = settings[11];
let reflecting: bool = settings[12] > 0.5;
let solver_tolerance: float = settings[13];
let order: int = scheme_order;

let ctl: fdm_control = fdm_control(max_iterations=1, min_step=1.e-12,
                                   damping=1.0, tolerance=solver_tolerance,
                                   solver_iterations=5000, restart=0,
                                   method=fm_gmres);

let grid: vector[float, 1] = fdm_grid(0., domain_length, n);
let h: float = grid[1] - grid[0];

# kappa and kappa' at every point, both from `kappa_of` in `config.bu`.
var kappa: vector[float, n];
var dkappa: vector[float, n];
for i in range(n):
    let k2: vector[float, 1] = kappa_at(grid[i], kappa_left, kappa_right,
                                        interface_x, transition);
    kappa[i] = k2[0];
    dkappa[i] = k2[1];
::
let speed_left: float = sqrt(kappa[0]);
let speed_right: float = sqrt(kappa[n - 1]);

print("Example 08 - a driven pulse leaving a layered medium through open ends");
print(fmt_repeat("=", 72));
print("");

# THE PROBLEM, AS THE COMPILER READ IT. The right-hand sides are `@text` of the
# `expr`s in `config.bu`. The boundary lines are the continuous conditions;
# the rows that discretise them are printed in the next block.
print("The problem  (ux = u', uxx = u'', ut = u_t, utt = u_tt)");
print("  utt = (kappa u')' + f = " + @text(space(u, ux, uxx, kap, dkap, f))
      + ",   0 < x < " + str(domain_length));
print("  kappa(x)   = " + @text(kappa_of(x, kl, kr, x0, w)));
print("  f(x, t)    = " + @text(drive(x, t, amp, depth, t0, dur)));
print("  x = 0      " + fmt_left("ut - c ux = 0", 24)
      + "outgoing, c = sqrt(kappa)");
print("  x = " + str(domain_length) + "      " + fmt_left("ut + c ux = 0", 24)
      + "outgoing (or ux = 0, closed)");
print("  t = 0      " + fmt_left("u = 0,  ut = 0", 24) + "at rest");
print("");

# WHAT THE COMPILER DERIVED. kappa' is `@d[x]` of the kappa line above, and
# the three partial derivatives of S are what the conservative form puts into
# the matrix. The two boundary rows are `fdm_outgoing_residual` from `pde.fdm`,
# rendered with the outward speed each end is given: -c at x = 0, +c at the
# right. u1 and u2 are u one and two steps back. The bulk Newmark row prints
# as `1 * (...) + 0 * (...)` - the mass and the zero damping left unsimplified
# - so it is written out by hand in the last line instead.
print("What the compiler derived");
# kappa' is the one result too long for the value column, so it has its own
# line.
print("  dkap = @d[x] kappa = " + @text(@d[x](kappa_of(x, kl, kr, x0, w))));
derived("dS/dux", @text(@d[ux](space(u, ux, uxx, kap, dkap, f))),
        "the flux term's kappa'");
derived("dS/duxx", @text(@d[uxx](space(u, ux, uxx, kap, dkap, f))),
        "weights the u'' stencil");
derived("R(x = 0)", @text(fdm_outgoing_residual(-c, u, u1, u2, dt, ux)),
        "outgoing row, left");
derived("R(x = " + str(domain_length) + ")",
        @text(fdm_outgoing_residual(c, u, u1, u2, dt, ux)),
        "outgoing row, right");
derived("dR/du", @text(@d[u](fdm_outgoing_residual(c, u, u1, u2, dt, ux))),
        "both ends");
derived("dR/dux", @text(@d[ux](fdm_outgoing_residual(-c, u, u1, u2, dt, ux)))
        + " left,  " + @text(@d[ux](fdm_outgoing_residual(c, u, u1, u2, dt,
                                                            ux))) + " right",
        "weights the end u' stencil");
if order == 2:
    derived("h^2 u''", @text(fd_d2_3({-1., 0., 1.})), "centred, offsets -1..1");
    derived("h u'(0)", @text(fd_d1_3({0., 1., 2.})), "one-sided, offsets 0..2");
else:
    derived("h^2 u''", @text(fd_d2_5({-2., -1., 0., 1., 2.})),
            "centred, offsets -2..2");
    derived("h u'(0)", @text(fd_d1_5({0., 1., 2., 3., 4.})),
            "one-sided, offsets 0..4");
::
print("  bulk row:  (u - 2 u1 + u2)/dt^2"
      + " - (beta S + (1 - 2 beta) S1 + beta S2)");
print("  matrix row i: dR/du [j = i] + dR/dux w1_j / h + dR/duxx w2_j / h^2");
print("");

print("Run settings");
if loaded:
    print("  read from      " + run_file);
else:
    print("  no settings file - wrote " + run_file + " with the defaults");
::
print("  scheme order   " + str(order));
print("  grid points    " + str(n) + "   (h = " + fmt_fixed(h, 5) + ")");
print("  kappa          " + str(kappa_left) + " to " + str(kappa_right)
      + " at x0 = " + str(interface_x) + ",  w = " + str(transition));
print("  wave speed     " + fmt_fixed(speed_left, 4) + " at x = 0,  "
      + fmt_fixed(speed_right, 4) + " at x = " + str(domain_length));
print("  time step      dt = " + str(dt) + ",  " + str(nsteps)
      + " steps,  beta = " + str(beta));
print("  CFL (right)    " + fmt_fixed(speed_right * dt / h, 4));
print("  drive          amp = " + str(amplitude) + ",  depth = " + str(depth)
      + ",  t0 = " + str(pulse_time) + ",  dur = " + str(pulse_width));
if reflecting:
    print("  right end      closed, ux = 0 (reflecting)");
else:
    print("  right end      outgoing");
::
print("  linear solver  GMRES, full restart, tolerance "
      + fmt_sci(solver_tolerance, 0));
print("");

var u: vector[float, n];
var slope: vector[float, n];
var curv: vector[float, n];
var snew: vector[float, n];
var v0: vector[float, n];
var older: vector[float, n];
var space_older: vector[float, n];
var terms: matrix[float, n, 4];

# The medium starts at rest, so S on the first level is the drive alone.
for i in range(n):
    u[i] = 0.;
    v0[i] = 0.;
::
let d0: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
for i in range(n):
    let f0: float = drive_at(grid[i], 0., amplitude, depth, pulse_time,
                             pulse_width);
    var s0: vector[float, 4] =
        space_at(u[i], slope[i], curv[i], kappa[i], dkappa[i], f0);
    snew[i] = s0[0];
::
let started: bool = fdm_start_older(u, v0, snew, mass2, 0., dt, ref older);
let d1: bool = fdm_derivatives(order, grid, older, ref slope, ref curv);
for i in range(n):
    let fm: float = drive_at(grid[i], -dt, amplitude, depth, pulse_time,
                             pulse_width);
    var sm: vector[float, 4] =
        space_at(older[i], slope[i], curv[i], kappa[i], dkappa[i], fm);
    space_older[i] = sm[0];
::

var hist: fdm_history = fdm_history_make(n, dt, 0.);
let primed: bool = fdm_history_prime(ref hist, u, snew, older, space_older);

# EVERY FILM FRAME IS KEPT: u at every `frame_every`-th step, row 0 the start,
# so the figures can be drawn after the run with one fixed range. The energy is
# kept at every step.
let frame_every: int = max(1, nsteps // 100);
let nframes: int = nsteps // frame_every + 1;
var frames: matrix[float, nframes, n];
var energy_of: vector[float, nsteps + 1];
var peak_u_of: vector[float, nsteps + 1];

var energy_peak: float = 0.;
var t_peak: float = 0.;
let report_every: int = max(1, nsteps // 10);
var failed: bool = false;
var taken: int = 0;

print("Time stepping  (Newmark, one linear solve per step)");
print("  " + fmt_right("step", 6) + fmt_right("t", 9) + fmt_right("energy", 13)
      + fmt_right("max |u|", 12));
print("  " + fmt_repeat("-", 40));

for s in range(nsteps):
    let tnew: float = hist.t + hist.dt;
    let d2: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
    for i in range(n):
        var t4: vector[float, 4];
        if i == 0:
            # Leaving to the left is the -x direction, so the speed is -c.
            t4 = out_at(u[i], slope[i], hist.uprev[i], hist.uprev2[i],
                        hist.dt, -speed_left);
        else:
            if i == n - 1:
                if reflecting:
                    t4 = fdm_neumann(slope[i], 0.);
                else:
                    t4 = out_at(u[i], slope[i], hist.uprev[i],
                                hist.uprev2[i], hist.dt, speed_right);
                ::
            else:
                let fsrc: float = drive_at(grid[i], tnew, amplitude, depth,
                                           pulse_time, pulse_width);
                t4 = row_at(u[i], slope[i], curv[i], hist.uprev[i],
                            hist.uprev2[i], hist.sold[i], hist.solder[i],
                            hist.dt, beta, kappa[i], dkappa[i], fsrc);
            ::
        ::
        terms[i, 0] = t4[0];
        terms[i, 1] = t4[1];
        terms[i, 2] = t4[2];
        terms[i, 3] = t4[3];
    ::
    let rep: fdm_report = fdm_step(order, grid, terms, ref u, ctl);
    if rep.status != ns_success:
        print("  the linear solve failed at step " + str(s + 1));
        print("    with a one-sided boundary row the system is nonsymmetric;");
        print("    fm_gmres with a full restart or fm_lsqr is required, and");
        print("    row 13 must stay above norm(A) * eps.");
        failed = true;
        break;
    ::
    let d3: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
    for i in range(n):
        let fsrc: float = drive_at(grid[i], tnew, amplitude, depth,
                                   pulse_time, pulse_width);
        var sn: vector[float, 4] =
            space_at(u[i], slope[i], curv[i], kappa[i], dkappa[i], fsrc);
        snew[i] = sn[0];
    ::
    let advanced: bool = fdm_advance(ref hist, u, snew);
    taken = s + 1;

    let energy_now: float = fdm_wave_energy(order, grid, kappa, mass2,
                              hist.uprev, hist.uprev2, dt, beta);
    energy_of[taken] = energy_now;
    for i in range(n):
        peak_u_of[taken] = max(peak_u_of[taken], abs(u[i]));
    ::
    if (taken % frame_every) == 0:
        for i in range(n):
            frames[taken // frame_every, i] = u[i];
        ::
    ::
    if energy_now > energy_peak:
        energy_peak = energy_now;
        t_peak = hist.t;
    ::
    if (taken % report_every) == 0:
        print("  " + fmt_right(str(taken), 6)
              + fmt_right(fmt_fixed(hist.t, 3), 9)
              + fmt_right(fmt_sci(energy_now, 3), 13)
              + fmt_right(fmt_sci(peak_u_of[taken], 3), 12));
    ::
::
if failed:
    print("  the run stopped after " + str(hist.step) + " of " + str(nsteps)
          + " steps");
else:
    print("  reached t = " + fmt_fixed(hist.t, 3) + " in " + str(hist.step)
          + " steps");
::
print("");

if not failed:
    let energy_end: float = fdm_wave_energy(order, grid, kappa, mass2,
                              hist.uprev, hist.uprev2, dt, beta);
    var mean_u: float = 0.;
    for i in range(n):
        mean_u = mean_u + u[i];
    ::
    mean_u = mean_u / float(n);
    var ripple: float = 0.;
    for i in range(n):
        ripple = max(ripple, abs(u[i] - mean_u));
    ::
    print("Solution  (at t = " + fmt_fixed(hist.t, 3) + ")");
    print("  " + fmt_right("x", 8) + fmt_right("kappa", 12)
          + fmt_right("u", 14));
    print("  " + fmt_repeat("-", 34));
    for k in range(5):
        let i: int = k * ((n - 1) // 4);
        print("  " + fmt_right(fmt_fixed(grid[i], 4), 8)
              + fmt_right(fmt_fixed(kappa[i], 6), 12)
              + fmt_right(fmt_fixed(u[i], 8), 14));
    ::
    print("  peak energy               " + fmt_sci(energy_peak, 3)
          + "   at t = " + fmt_fixed(t_peak, 4));
    print("  energy at the end         " + fmt_sci(energy_end, 3));
    print("  fraction still inside     "
          + fmt_sci(energy_end / energy_peak, 3));
    print("  uniform offset left       " + fmt_sci(mean_u, 3));
    print("  wave left on top of it    " + fmt_sci(ripple, 3));

    if argc() >= 2:
        var solution: matrix[float, n, 3];
        for i in range(n):
            solution[i, 0] = grid[i];
            solution[i, 1] = kappa[i];
            solution[i, 2] = u[i];
        ::
        let written := savetxt(argv(2), solution, "whitespace", 12);
        print("");
        print("Files");
        if written == io_success:
            print("  " + fmt_left(argv(2), 54) + "x, kappa, u at the end");
        else:
            print("  could not write " + argv(2));
        ::
    ::

    # THE FIGURES, named from the prefix in the third argument. The grid has
    # 401 points, so a curve is drawn through every 8th of them with a marker
    # on each - which also keeps the film, 101 frames of it, a few hundred
    # kilobytes. The film's range is taken over EVERY stored frame, so the axes
    # stand still while the pulse moves. A grey vertical line marks x0, where
    # kappa changes, unless the medium is uniform and there is no layer.
    if argc() >= 3:
        let stem: string = argv(3);
        let layered: bool = kappa_left != kappa_right;
        var lo: float = 0.;
        var hi: float = 0.;
        for k in range(nframes):
            for i in range(n):
                lo = min(lo, frames[k, i]);
                hi = max(hi, frames[k, i]);
            ::
        ::
        let pad: float = 0.06 * (hi - lo);
        var title: string = "utt = (kappa u')' + f,   kappa = "
                            + str(kappa_left) + " everywhere";
        if layered:
            title = "utt = (kappa u')' + f,   kappa " + str(kappa_left)
                    + " to " + str(kappa_right) + " at x0 = "
                    + str(interface_x);
        ::

        # The subset of the grid the figures draw, end points included.
        let stride: int = max(1, (n - 1) // 50);
        let nf: int = (n - 2) // stride + 2;
        var xf: vector[float, nf];
        for j in range(nf):
            xf[j] = grid[min(j * stride, n - 1)];
        ::
        let subset: string = "every " + str(stride) + "th of " + str(n)
                             + " points";

        # The film: one frame every `frame_every` steps, the start included.
        var reel: film = film_new(plot_options(
            width = 720., height = 440., title = title,
            xlabel = "x", ylabel = "u(x, t)", xmin = 0., xmax = domain_length,
            ymin = lo - pad, ymax = hi + 3. * pad,
            copyright = figure_copyright, licence = figure_licence),
            film_options(interval_ms = 80));
        for k in range(nframes):
            var frame: plot = film_plot(reel);
            var row: vector[float, nf];
            for j in range(nf):
                row[j] = frames[k, min(j * stride, n - 1)];
            ::
            if layered:
                plot_epilog_line(ref frame, interface_x, lo - pad,
                                 interface_x, hi + pad, "#bbbbbb", 1.);
            ::
            plot_add(ref frame, xf, row,
                     curve_style(colour = "#3b6ea5", width = 1.5,
                                 marker = 3.),
                     "u, " + subset);
            plot_epilog_text(ref frame, 0.5 * domain_length, hi + 1.8 * pad,
                             "t = " + fmt_fixed(float(k * frame_every) * dt,
                                                3),
                             "#222222", 13.);
            let kept: bool = film_frame(ref reel, frame);
        ::
        let s1: canvas_status = film_write(reel, stem + ".film.html");

        # Six time levels in one figure, darkening with time: the first six
        # rows of the table. The range is theirs, with headroom above the
        # curves for the six-row legend.
        var level_frame: vector[int, 6];
        var llo: float = 0.;
        var lhi: float = 0.;
        for k in range(6):
            level_frame[k] = min(nframes - 1, int(round(float((k + 1)
                                 * report_every) / float(frame_every))));
            for i in range(n):
                llo = min(llo, frames[level_frame[k], i]);
                lhi = max(lhi, frames[level_frame[k], i]);
            ::
        ::
        let lpad: float = 0.06 * (lhi - llo);
        var p: plot = plot_new(plot_options(
            width = 720., height = 440., title = title,
            xlabel = "x", ylabel = "u(x, t)", xmin = 0., xmax = domain_length,
            ymin = llo - lpad, ymax = lhi + 11. * lpad,
            copyright = figure_copyright, licence = figure_licence));
        if layered:
            plot_epilog_line(ref p, interface_x, llo - lpad, interface_x,
                             lhi + lpad, "#bbbbbb", 1.);
        ::
        for k in range(6):
            let fi: int = level_frame[k];
            var row: vector[float, nf];
            for j in range(nf):
                row[j] = frames[fi, min(j * stride, n - 1)];
            ::
            plot_add(ref p, xf, row,
                     curve_style(colour = ramp(float(k) / 5.), width = 1.3,
                                 marker = 3.),
                     "t = " + fmt_fixed(float(fi * frame_every) * dt, 2));
        ::
        plot_epilog_text(ref p, 0.25 * domain_length, lhi + 9. * lpad,
                         "markers at " + subset, "#666666", 12.);
        let s2: canvas_status = plot_write_svg(p, stem + ".levels.svg");

        # The energy inside the domain, on a decade axis: it rises while the
        # drive is on, and falls as the pulse leaves. t = 0 has none, and a
        # zero has no place on a log axis, so the curve starts one frame in.
        # The range runs in whole decades, from below the smallest energy
        # drawn to one decade above the peak, which leaves the legend room.
        var te: vector[float, nframes];
        var ev: vector[float, nframes];
        var emin: float = energy_peak;
        for k in range(nframes):
            te[k] = float(k * frame_every) * dt;
            ev[k] = energy_of[k * frame_every];
            if ev[k] > 0.:
                emin = min(emin, ev[k]);
            ::
        ::
        let decade: float = ln(10.);
        var q: plot = plot_new(plot_options(
            width = 720., height = 360.,
            title = "energy still inside [0, " + str(domain_length) + "]",
            xlabel = "t", ylabel = "energy", xmin = 0.,
            xmax = float(nsteps) * dt,
            ymin = 10. ^ floor(ln(emin) / decade),
            ymax = 10. ^ (ceil(ln(energy_peak) / decade) + 1.), logy = true,
            copyright = figure_copyright, licence = figure_licence));
        plot_add(ref q, te, ev,
                 curve_style(colour = "#3b6ea5", width = 1.3, marker = 3.),
                 "energy, every " + str(frame_every) + "th of "
                 + str(nsteps) + " steps");
        let s3: canvas_status = plot_write_svg(q, stem + ".energy.svg");

        if film_ok(s1) and plot_ok(s2) and plot_ok(s3)
                and (film_dropped(reel) == 0):
            print("  " + fmt_left(stem + ".film.html", 54)
                  + "one frame every " + str(frame_every) + " steps");
            print("  " + fmt_left(stem + ".levels.svg", 54)
                  + "u at six times");
            print("  " + fmt_left(stem + ".energy.svg", 54)
                  + "the energy against t");
        else:
            print("  could not write the figures under " + stem);
        ::
    ::
::

# Output:
#
#   Example 08 - a driven pulse leaving a layered medium through open ends
#   ========================================================================
#
#   The problem  (ux = u', uxx = u'', ut = u_t, utt = u_tt)
#     utt = (kappa u')' + f = kap * uxx + dkap * ux + f,   0 < x < 4
#     kappa(x)   = kl + (kr - kl) * (0.5 + atan((x - x0) / w) / pi)
#     f(x, t)    = amp * exp(-x / depth) * exp(-((t - t0) / dur)^2)
#     x = 0      ut - c ux = 0           outgoing, c = sqrt(kappa)
#     x = 4      ut + c ux = 0           outgoing (or ux = 0, closed)
#     t = 0      u = 0,  ut = 0          at rest
#
#   What the compiler derived
#     dkap = @d[x] kappa = (-kl + kr) / (((-x0 + x)^2 / w^2 + 1) * pi * w)
#     dS/dux      dkap                                        the flux term's kappa'
#     dS/duxx     kap                                         weights the u'' stencil
#     R(x = 0)    (3 * u - 4 * u1 + u2) / (2 * dt) + -c * ux  outgoing row, left
#     R(x = 4)    (3 * u - 4 * u1 + u2) / (2 * dt) + c * ux   outgoing row, right
#     dR/du       3 / (2 * dt)                                both ends
#     dR/dux      -c left,  c right                           weights the end u' stencil
#     h^2 u''     {1, -2, 1}                                  centred, offsets -1..1
#     h u'(0)     {-3 / 2, 2, -1 / 2}                         one-sided, offsets 0..2
#     bulk row:  (u - 2 u1 + u2)/dt^2 - (beta S + (1 - 2 beta) S1 + beta S2)
#     matrix row i: dR/du [j = i] + dR/dux w1_j / h + dR/duxx w2_j / h^2
#
#   Run settings
#     no settings file - wrote fdm_run.txt with the defaults
#     scheme order   2
#     grid points    401   (h = 0.01000)
#     kappa          1 to 4 at x0 = 1.5,  w = 0.1
#     wave speed     1.0313 at x = 0,  1.9904 at x = 4
#     time step      dt = 0.0025,  2000 steps,  beta = 0.25
#     CFL (right)    0.4976
#     drive          amp = 1,  depth = 0.3,  t0 = 0.5,  dur = 0.15
#     right end      outgoing
#     linear solver  GMRES, full restart, tolerance 1e-10
#
#   Time stepping  (Newmark, one linear solve per step)
#       step        t       energy     max |u|
#     ----------------------------------------
#        200    0.500    9.005e-04   6.762e-03
#        400    1.000    1.933e-03   3.573e-02
#        600    1.500    1.844e-03   3.751e-02
#        800    2.000    1.842e-03   3.740e-02
#       1000    2.500    1.803e-03   3.575e-02
#       1200    3.000    8.113e-04   3.086e-02
#       1400    3.500    4.424e-07   2.675e-02
#       1600    4.000    4.828e-08   2.655e-02
#       1800    4.500    1.280e-08   2.646e-02
#       2000    5.000    3.211e-09   2.642e-02
#     reached t = 5.000 in 2000 steps
#
#   Solution  (at t = 5.000)
#            x       kappa             u
#     ----------------------------------
#       0.0000    1.063568    0.02639003
#       1.0000    1.188499    0.02638147
#       2.0000    3.811501    0.02638247
#       3.0000    3.936432    0.02639052
#       4.0000    3.961823    0.02641578
#     peak energy               2.443e-03   at t = 0.6800
#     energy at the end         3.211e-09
#     fraction still inside     1.315e-06
#     uniform offset left       2.639e-02
#     wave left on top of it    2.786e-05
#
# FOLLOW THE ENERGY COLUMN AS A STORY. It rises to 2.4e-3 while the drive is on,
# peaking at t = 0.68 just after the pulse centre at t = 0.5; sits nearly flat
# from t = 1 to t = 2.5 while the pulse crosses the domain; then falls off a
# cliff between t = 3 and t = 3.5 as the front reaches the right end and leaves.
# The last three rows are the small reflection from the layer coming back and
# going out through the left. Nothing tuned that timing: the pulse travels at
# sqrt(kappa), which is 1 and then 2, and the arithmetic is the reader's to
# check against the table. `energy.svg` draws the same story on a decade axis,
# where the cliff is more than three decades high and the slow tail after it
# is the reflected part leaving.
#
# THE PULSE IS IN u_t, SO u ITSELF DRAWS A STEP. The drive is a pulse in time,
# which makes the wave a pulse of VELOCITY; the displacement it leaves behind is
# a front moving right with a plateau behind it, and that is what the film and
# `levels.svg` show. Past x0, where the speed doubles, the front is stretched
# to about twice its length.
#
# THE u COLUMN IS ALMOST CONSTANT AT THE END, AND THAT IS NOT A LEAK. u settles
# onto 0.0264 everywhere, and a constant has no u_t and no u_x, so it satisfies
# the equation and both outgoing conditions exactly while carrying no energy -
# which is why the energy reads 3e-9 while u reads 2.6e-2. It is the net
# displacement the drive deposited, and open ends do not hold it in place. The
# two reported numbers separate it from the wave genuinely still inside, which
# is 2.8e-5.
#
# RUN CONFIG 002 NEXT. It closes the right end and changes nothing else, and 71%
# of the energy is still inside at t = 5. That factor of half a million is what
# the outgoing condition is worth. Without that control the run above would be
# equally consistent with a pulse that never reached the boundary at all.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_outgoing_both_ends.txt results/config_001_outgoing_both_ends.solution.txt results/config_001_outgoing_both_ends
```

The settings file holds fourteen rows: the grid points; `kappa` on the left and
on the right, the interface position and the transition width; the time step,
the number of steps and `beta`; the drive's amplitude, decay depth, centre time
and duration; the right boundary, 0 outgoing or 1 reflecting; and the linear
solver's tolerance. The second argument names the solution table, the third the
prefix the film and figures are named from. The baseline, `kappa` from 1 to 4
with both ends open, prints:

```text
Example 08 - a driven pulse leaving a layered medium through open ends
========================================================================

The problem  (ux = u', uxx = u'', ut = u_t, utt = u_tt)
  utt = (kappa u')' + f = kap * uxx + dkap * ux + f,   0 < x < 4
  kappa(x)   = kl + (kr - kl) * (0.5 + atan((x - x0) / w) / pi)
  f(x, t)    = amp * exp(-x / depth) * exp(-((t - t0) / dur)^2)
  x = 0      ut - c ux = 0           outgoing, c = sqrt(kappa)
  x = 4      ut + c ux = 0           outgoing (or ux = 0, closed)
  t = 0      u = 0,  ut = 0          at rest

What the compiler derived
  dkap = @d[x] kappa = (-kl + kr) / (((-x0 + x)^2 / w^2 + 1) * pi * w)
  dS/dux      dkap                                        the flux term's kappa'
  dS/duxx     kap                                         weights the u'' stencil
  R(x = 0)    (3 * u - 4 * u1 + u2) / (2 * dt) + -c * ux  outgoing row, left
  R(x = 4)    (3 * u - 4 * u1 + u2) / (2 * dt) + c * ux   outgoing row, right
  dR/du       3 / (2 * dt)                                both ends
  dR/dux      -c left,  c right                           weights the end u' stencil
  h^2 u''     {1, -2, 1}                                  centred, offsets -1..1
  h u'(0)     {-3 / 2, 2, -1 / 2}                         one-sided, offsets 0..2
  bulk row:  (u - 2 u1 + u2)/dt^2 - (beta S + (1 - 2 beta) S1 + beta S2)
  matrix row i: dR/du [j = i] + dR/dux w1_j / h + dR/duxx w2_j / h^2

Run settings
  read from      configs/config_001_outgoing_both_ends.txt
  scheme order   2
  grid points    401   (h = 0.01000)
  kappa          1 to 4 at x0 = 1.5,  w = 0.1
  wave speed     1.0313 at x = 0,  1.9904 at x = 4
  time step      dt = 0.0025,  2000 steps,  beta = 0.25
  CFL (right)    0.4976
  drive          amp = 1,  depth = 0.3,  t0 = 0.5,  dur = 0.15
  right end      outgoing
  linear solver  GMRES, full restart, tolerance 1e-10

Time stepping  (Newmark, one linear solve per step)
    step        t       energy     max |u|
  ----------------------------------------
     200    0.500    9.005e-04   6.762e-03
     400    1.000    1.933e-03   3.573e-02
     600    1.500    1.844e-03   3.751e-02
     800    2.000    1.842e-03   3.740e-02
    1000    2.500    1.803e-03   3.575e-02
    1200    3.000    8.113e-04   3.086e-02
    1400    3.500    4.424e-07   2.675e-02
    1600    4.000    4.828e-08   2.655e-02
    1800    4.500    1.280e-08   2.646e-02
    2000    5.000    3.211e-09   2.642e-02
  reached t = 5.000 in 2000 steps

Solution  (at t = 5.000)
         x       kappa             u
  ----------------------------------
    0.0000    1.063568    0.02639003
    1.0000    1.188499    0.02638147
    2.0000    3.811501    0.02638247
    3.0000    3.936432    0.02639052
    4.0000    3.961823    0.02641578
  peak energy               2.443e-03   at t = 0.6800
  energy at the end         3.211e-09
  fraction still inside     1.315e-06
  uniform offset left       2.639e-02
  wave left on top of it    2.786e-05

Files
  results/config_001_outgoing_both_ends.solution.txt    x, kappa, u at the end
  results/config_001_outgoing_both_ends.film.html       one frame every 20 steps
  results/config_001_outgoing_both_ends.levels.svg      u at six times
  results/config_001_outgoing_both_ends.energy.svg      the energy against t
```

Follow the energy column as a story. It rises while the drive is on, peaking at
`t = 0.68`; sits nearly flat while the pulse crosses the domain; then falls off a
cliff between `t = 3` and `t = 3.5` as the front reaches the right end and
leaves. The last rows are the small reflection from the layer coming back and
leaving through the left. The pulse travels at `sqrt(kappa)`, 1 and then 2, and
the timing is the reader's to check against the table.

`u` settles onto 0.0264 everywhere at the end, and that is not a leak. A constant
has no `u_t` and no `u'`, so it satisfies the equation and both outgoing
conditions exactly while carrying no energy. It is the net displacement the
drive deposited, which open ends do not hold in place. The program reports it
separately from the wave genuinely still inside, 2.8e-5.

## Results

![The energy inside the domain against time on a decade axis: up while the drive is on, a cliff more than three decades high as the front leaves, and a slow tail as the reflected part goes out through the left.](../../../../../examples/buchar/pde/08_fdm_absorbing_layers/results/config_001_outgoing_both_ends.energy.svg)

*Figure 1.* The energy inside the domain against time on a decade axis: up while the drive is on, a cliff more than three decades high as the front leaves, and a slow tail as the reflected part goes out through the left.

![u at six times: the drive is a pulse in velocity, so the displacement is a front with a plateau behind it, stretched to twice its length past the layer where the speed doubles.](../../../../../examples/buchar/pde/08_fdm_absorbing_layers/results/config_001_outgoing_both_ends.levels.svg)

*Figure 2.* u at six times: the drive is a pulse in velocity, so the displacement is a front with a plateau behind it, stretched to twice its length past the layer where the speed doubles.

*Figure 3.* The run as a film, one frame every 20 steps. [Open the page](../../../../../examples/buchar/pde/08_fdm_absorbing_layers/results/config_001_outgoing_both_ends.film.html).

## The control and the floor

| Run | Energy left / peak | Wave left inside |
| --- | --- | --- |
| outgoing, `kappa` 1 to 4 | 1.3e-6 | 2.8e-5 |
| right end reflecting | 7.1e-1 | 2.6e-2 |
| uniform, `kappa` 1 | 2.3e-7 | 6.4e-6 |
| outgoing, `kappa` 1 to 16 | 3.6e-8 | 5.8e-6 |

Closing the right end is the control. A run whose energy has fallen to a
millionth could be a working absorbing boundary, or a run too short for anything
to reach the end. The same pulse over the same time with one end closed keeps 71%
of its energy inside; that factor of half a million is what the outgoing
condition is worth.

![The same run with the right end closed: most of the energy is still inside at the end.](../../../../../examples/buchar/pde/08_fdm_absorbing_layers/results/config_002_reflecting_right_end.energy.svg)

*Figure 4.* The same run with the right end closed: most of the energy is still inside at the end.

The uniform medium is the floor. With nothing inside to reflect, the 2.3e-7 left
is what the condition itself fails to absorb on this grid. The baseline leaves
about six times more, and the difference is physics: the step in `kappa` is an
impedance change, with an amplitude reflection coefficient of (2 - 1)/(2 + 1) =
1/3, so about a ninth of the incident energy turns around at the layer and
leaves later through the left end.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
