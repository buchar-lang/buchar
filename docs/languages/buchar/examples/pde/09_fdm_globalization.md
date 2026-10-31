<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Globalization: a checkerboard detector, continuation, and descent

The finite-difference library offers two strategies for a Newton iteration that
cannot be trusted, and a detector for the failure they are meant for. This
example exercises all three on a convection-dominated nonlinear model and gives
an honest account of what they were worth. The detector fires exactly as built.
Newton converges through what it detects anyway, and one strategy helps or harms
depending on a single settings row.

## What it demonstrates

- `report.oscillation`, the checkerboard detector.
- The continuation loop driven by `fdm_stabilizer` and `fdm_stabilize`, and
  `fdm_stabilized_converged`, which refuses to call a run converged until the
  stabilizing term is back to zero.
- `fm_steepest`, a single steepest-descent step standing in for a Newton step
  that is not trustworthy.
- `@select` choosing between four compiled models.
- Figures of the iterates, the convergence, the detector per step and the
  continuation coefficient, and a film of the iteration.

## What goes wrong, and why it is not a small step

The earlier Newton examples ask whether the iteration has stopped moving and
whether the equation is satisfied. Both are about the size of things. A
nonlinearity in `u'` can fail in a way neither sees: the difference operator for
`u'` is antisymmetric and so nearly blind to a sawtooth that alternates sign from
node to node, and Newton's step can come back carrying that mode with a perfectly
ordinary norm. Damping cannot help, because a shorter checkerboard is still one.

So the library reports a number about shape. `report.oscillation` is the
alternating sum of the step's own differences over their total variation: 0 on a
smooth step, exactly 1 on a pure checkerboard, and a pure ratio, so one threshold
means the same thing on every problem and at every refinement.

## The two strategies

Continuation adds a stabilizing term to the residual and drives its coefficient
`mu` back to zero. A `-mu u` term damps the grid mode and a `+mu u''` term
smooths it; both strengthen the matrix diagonal. `@d` differentiates the extra
term like any other, so the model writes it and the library only owns the
schedule: raise `mu` when a step goes checkerboard, lower it when the residual
falls, snap it to zero once it is small. At `mu > 0` the program is solving a
different equation, which is why convergence also requires `mu = 0`.

`fm_steepest` replaces the Newton step with one steepest-descent step on
`||J dx + R||^2`: downhill unconditionally, with the exact minimising length. It
cannot overshoot - and on a system conditioned like a `1/h^2` discretisation it
barely moves, so it is a safeguard rather than a method.

## The model and the program

`model_kind` in `config.bu` picks one of four models. The exponential family is
unbounded, so an overshooting step can overflow `exp(b u')` and leave a Jacobian
that is not a matrix of numbers; the rational family saturates, so the same
overshoot produces a bad iterate instead. The model shipped is the rational one
in `u'`. Changing it is a rebuild, because the compiler differentiates the
residual before there is a program.

```buchar
# The model, read while the program is compiled.
#
# THREE HARD MODELS, one of which is hard in a way the others are not:
#
#     C   a u'' + fGen(u,  b) - 1 + f(x) = 0
#     D   a u'' + fGen(u', b) - 1 + f(x) = 0
#     E   the same two with the rational fGen below
#
# with fGen either `exp(b t) - 1` or `t^3/(b^2 + t^2) + b/4`. Every one of them
# has the same exact solution u = x/2 - x^2/2, because f is manufactured from
# it, so the printed error is the discretisation error and nothing else.
#
# WHAT MAKES D DIFFERENT. Its nonlinearity is in u', and a first-derivative
# term is not diffusive: it couples a point to its neighbours antisymmetrically,
# so the grid's highest mode - the sawtooth that alternates sign from node to
# node - is nearly invisible to it. Newton's step then comes back carrying that
# mode, the iterate turns into a checkerboard, and no amount of damping removes
# it, because shortening a checkerboard leaves a checkerboard. C and E are
# merely stiff; D fails in a shape.
#
# WHICH MODEL IS COMPILE-TIME, AND WHY IT HAS TO BE. `model_kind` picks one, and
# it is an `expr` constant rather than a settings row because the choice is
# STRUCTURAL: the compiler differentiates the residual it is given, so the model
# must be known before there is a Jacobian at all. @select resolves against a
# literal here and only the chosen arm survives into the program.
#
# That is also why the three are not blended with run-time weights. Writing
# `w1*exp(b*du) + w2*rational(uu)` and zeroing one weight would evaluate BOTH,
# and `exp(b*du)` overflows to infinity for a large b - whereupon 0 * inf is
# NaN, not zero. A weight does not switch a term off. @select does.

module config;

expr scheme_order = 2;

# THE FOUR MODELS, as two fGen families crossed with two placements:
#
#     1 = C   exp(b t) - 1            in u
#     2 = D   exp(b t) - 1            in u'
#     3 = E   t^3/(b^2 + t^2) + b/4   in u
#     4 = E'  t^3/(b^2 + t^2) + b/4   in u'
#
# THE FAMILIES DIFFER IN ONE PROPERTY THAT DECIDES HOW THEY FAIL, and it is
# worth knowing before choosing one. The exponential is UNBOUNDED: a Newton step
# that overshoots lands on an iterate whose u' is large, `exp(b u')` overflows,
# and the next Jacobian is not a matrix of numbers at all. The rational one
# SATURATES - t^3/(b^2 + t^2) grows like t - so the same overshoot produces a
# bad iterate rather than an arithmetic one, and the iteration survives to fail
# in the interesting way instead.
expr model_kind = 4;

expr fgen_exp(t, b) = exp(b*t) - 1.;
# `t*t*t`, not `t^3`: the power prints more briefly but rounds differently, and
# that is enough to move config_003's final error from 1.9e-9 to 5.5e-10.
expr fgen_rat(t, b) = t*t*t/(b*b + t*t) + b/4.;

expr nonlinearity(uu, du, b) =
    @select(model_kind == 1, fgen_exp(uu, b),
    @select(model_kind == 2, fgen_exp(du, b),
    @select(model_kind == 3, fgen_rat(uu, b),
                             fgen_rat(du, b))));

expr exact(x)    = 0.5*x - 0.5*x*x;
expr exact_d1(x) = 0.5 - x;

# u'' of the exact solution is -1, so the manufactured source is what is left
# when the exact solution is substituted into the residual below. It is written
# in terms of U = u_exact(x) and Ux = U' so the program can print it in the form
# it was manufactured in, rather than with the quadratic expanded.
expr source_of(U, Ux, a, b) = a + 1. - nonlinearity(U, Ux, b);
expr source(x, a, b) = source_of(exact(x), exact_d1(x), a, b);

# The model's own operator, kept apart from the source and from the stabilizing
# terms only so the program can print each of them as a name.
expr operator(uu, du, d2u, a, b) = a*d2u + nonlinearity(uu, du, b) - 1.;

# THE STABILIZED RESIDUAL. `mv` and `mc` are the continuation coefficient mu,
# routed to one term or the other by the settings file, and both are zero in an
# unstabilized run - so this is the plain model then, not a special case of
# something else.
#
# THE SIGNS ARE NOT A CONVENTION, they are what makes the terms stabilizing.
# A stabilizing term must STRENGTHEN the matrix diagonal, and this residual is
# written as `a u'' + ...` with a > 0, whose diagonal contribution is -2a/h^2 -
# negative. So the viscous term adds to it as `+mc*d2u` and the zeroth-order
# term as `-mv*uu`. Written in the other common convention, `-a u'' - ... = 0`,
# both signs flip and the same two terms read `+mu u` and `-mu u''`. Either
# spelling is right for its own residual and neither is right for the other's,
# and taking the wrong one does not fail: it weakens the diagonal, the
# checkerboard gets worse, and the schedule raises mu against itself.
expr equation(uu, du, d2u, x, a, b, mv, mc) =
    operator(uu, du, d2u, a, b) + source(x, a, b) - mv*uu + mc*d2u;

expr left_value  = 0.;
expr right_value = 0.;
```

```buchar
# The two globalization strategies `pde.fdm` offers, and an honest account of
# what they were worth on these models.
#
#     a u'' + fGen(u or u', b) - 1 + f(x) = 0 on [0, 1],   u(0) = u(1) = 0
#
# Demonstrates: the checkerboard detector `report.oscillation`, the continuation
# loop `fdm_stabilizer` / `fdm_stabilize` drives, and `fm_steepest` - a single
# steepest-descent step standing in for a Newton step that is not trustworthy.
#
# WHAT GOES WRONG, AND WHY IT IS NOT A SMALL STEP. Examples 01 and 02 ask two
# questions at the bottom of the loop: has the iteration stopped moving, and is
# the equation satisfied. Both are about the SIZE of things. Model D below fails
# in a way neither can see. Its nonlinearity is in u', whose difference operator
# is antisymmetric and therefore nearly blind to the sawtooth that alternates
# sign from node to node, so Newton's step comes back carrying that mode. The
# step has a perfectly ordinary norm. The iterate it produces is a checkerboard,
# and damping cannot help, because a shorter checkerboard is still one.
#
# So the module reports a third number about each step, and it is about SHAPE:
#
#     report.oscillation   0 on a smooth step, exactly 1 on a pure checkerboard
#
# It is the alternating sum of the step's own differences over their total
# variation, so it is a pure ratio - the same threshold means the same thing on
# every problem and at every refinement, which a bare alternating sum could not
# offer. It costs one subtraction per unknown, inside the pass that was already
# applying the update.
#
# STRATEGY ONE, AS OFFERED: SOLVE AN EASIER EQUATION AND WALK IT BACK. Add a stabilizing
# term to the residual - `-mu u` damps the grid mode, `+mu u''` smooths it, both
# strengthen the matrix diagonal that the u' term leaves weak - and then drive
# mu to zero. `@d` differentiates the extra term like any other, so `config.bu`
# writes it and nothing in the module knows it is there. What the module owns is
# the schedule: raise mu when a step goes checkerboard, lower it when the
# residual falls, and snap it to exactly zero once it is small.
#
# THAT LAST WORD IS THE POINT. At mu > 0 the program is solving a DIFFERENT
# equation, and every convergence test would happily pass on a perfect answer to
# it - `residual_rms` included, because the residual being measured is the
# stabilized one. `fdm_stabilized_converged` is `fdm_step_converged` plus the
# one condition that closes that hole: mu is back to zero.
#
# STRATEGY TWO, AS OFFERED: TAKE A STEP THAT CANNOT BE WRONG. `fm_steepest` replaces the
# Newton step with one steepest-descent step on ||J dx + R||^2, whose direction
# is downhill unconditionally and whose length is the exact minimiser along it.
# It cannot overshoot, and it cannot break down the way an unpreconditioned
# Krylov method handed an indefinite Jacobian can.
#
# It also barely moves - one descent step on a system with the condition number
# of a 1/h^2 discretisation is tiny - so it is a safeguard rather than a method.
# This program offers it as a leading phase: the first steps a settings row
# asks for are descent steps, and Newton takes over after them.
#
# WHY THE LINEAR SOLVER IS NAMED. The Jacobian of a model with a u' term carries
# an antisymmetric part, which is the property an interface row gives example
# 04's matrix, and unpreconditioned BiCGStab breaks down on such a system rather
# than converging slowly. `fm_gmres` with `restart = 0` asks for a subspace the
# size of the whole system, which makes it a direct method up to rounding.
#
# WHAT THIS EXAMPLE MEASURED, AND WHAT IT DID NOT. Read this before drawing a
# conclusion from the configs, because the honest result is not the expected
# one.
#
# The detector is real and it fires: on model D in the convection-dominated
# regime, `report.oscillation` reaches EXACTLY 1 - a pure grid-frequency
# sawtooth, the mode it was built to see. That is measured, in `config_002`.
#
# What did not happen is the failure that mode is supposed to cause. Newton
# converged through it anyway, to 1.e-10 in eleven to thirteen steps, from a zero
# start and from a deliberately sawtooth start alike. Neither strategy was
# needed to reach the answer.
#
# BOTH DIRECTIONS ARE IN THE CORPUS, because the term is not free. Armed against
# a run that was already working, stabilization made it WORSE - `config_004`
# stalls at the cap three orders of magnitude off where `config_001` lands.
# Armed where the steps really were checkerboards, it left a measurably BETTER
# answer - `config_005` reaches 2.0e-13 against `config_002`'s 1.0e-10, for two
# extra iterations. One settings row separates those two runs, and which side of
# it a problem falls on is not something this module can decide for a caller.
#
# Where Newton did fail on this family, it failed ARITHMETICALLY rather than
# structurally. Model D's `exp(b u')` overflows once a step overshoots, and the
# next Jacobian is not a matrix of numbers at all. No strategy that still
# evaluates the model can rescue that; damping, which example 02 teaches, is
# what controls it. Model D is a `model_kind` edit and a rebuild away, and that
# is the failure to expect from it - which is also why the model shipped here is
# E', whose nonlinearity saturates.
#
# So what these configs demonstrate is that the mechanisms behave exactly as
# specified, and that this model family does not need them. A reader wanting
# the failure they are for should expect to have to build a problem that
# exhibits it; this corpus does not yet contain one.
#
# THE SETTINGS FILE. As in examples 01 to 08: one number per row, named on the
# command line, seeded with the defaults below when it is not there. The
# checker runs the executable once per config, from this directory, as
#
#     main.exe configs/<name>.txt results/<name>.solution.txt results/<name>
#
# the third argument being the prefix every figure is named from: the iterates,
# a film of them, the error decrease, the speed of convergence, the detector
# per step, and - when a schedule is armed - the mu it drove.
#
#     row 0   grid points
#     row 1   the parameter a
#     row 2   the parameter b            - larger is more nonlinear
#     row 3   damping, 0 < d <= 1
#     row 4   the Newton iteration cap
#     row 5   the convergence threshold on the mean relative step
#     row 6   the residual tolerance, 0 to disable that test
#     row 7   stabilization: 0 none, 1 the -mu u term, 2 the +mu u'' term,
#             3 both
#     row 8   the leading steepest-descent phase, in steps, 0 for none
#     row 9   the linear solver's tolerance
#     row 10  the starting iterate's sawtooth amplitude, 0 for u = 0
#
# ROW 9 IS NOT A DETAIL HERE. The Krylov methods stop when the norm of the
# linear residual falls below it, and that norm starts at the norm of the
# right-hand side - which on a far-away iterate of this model is in the
# thousands. Asking for 1.e-10 then asks for thirteen orders of reduction on a
# matrix whose condition number already spends most of them, and every method
# reports `iteration limit` forever instead of converging. Measured: at b = 9
# this program stops on its second step at 1.e-10 and runs to convergence at
# 1.e-6, with nothing else changed.
#
# THE MODEL ITSELF IS NOT IN HERE. `model_kind` in `config.bu` picks C, D or E,
# and changing it is a rebuild, because the compiler has to differentiate the
# residual before there is a program at all.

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

expr model_terms(uu, du, d2u, x, a, b, mv, mc) =
    fdm_model(equation(uu, du, d2u, x, a, b, mv, mc));

def interior(uu: float, du: float, d2u: float, x: float, a: float, b: float,
             mv: float, mc: float) -> vector[float, 1]:
    var t: vector[float, 4] = model_terms(uu, du, d2u, x, a, b, mv, mc);
    return t;
::

# Which way a step failed, since a run that stops is the thing this example is
# about and "it failed" is not enough to act on.
def status_name(code: numerical_status) -> string:
    if code == ns_iteration_limit:
        return "iteration limit";
    ::
    if code == ns_breakdown:
        return "breakdown";
    ::
    if code == ns_invalid_input:
        return "invalid input";
    ::
    if code == ns_singular:
        return "singular";
    ::
    if code == ns_not_positive_definite:
        return "not positive definite";
    ::
    return "success";
::

# The manufactured solution as a number, from the same `expr` the source term is
# built out of, so there is no second copy of it to drift.
def exact_value(x: float) -> float:
    let v: float = exact(x);
    return v;
::

# One line of the "derived" block: a name, the text the compiler rendered for
# it while compiling, and what it is for. A rendering too long for its column
# keeps the line to itself and puts the meaning under it.
def derived(name: string, value: string, meaning: string) -> void:
    if len(value) < 36:
        print("  " + fmt_left(name, 12) + fmt_left(value, 36) + meaning);
    else:
        print("  " + fmt_left(name, 12) + value);
        print("  " + fmt_repeat(" ", 48) + meaning);
    ::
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

# mu as the table prints it: a bare 0 when the schedule is off or has snapped
# back, so the column reads as "nothing added" rather than as a tiny number.
def mu_text(mu: float) -> string:
    if mu == 0.:
        return "0";
    ::
    return fmt_sci(mu, 2);
::

# grid, a, b, damping, cap, step threshold, residual tolerance, stabilization,
# descent phase, linear tolerance, starting sawtooth amplitude
var settings: vector[float, 11] =
    [161., 0.001, 0.05, 1.0, 200., 1.e-12, 0., 0., 0., 1.e-8, 0.];
let run_file: string = fdm_settings_path("fdm_run.txt");
let loaded: bool = fdm_settings(run_file, ref settings);

# A settings file decides its own length, so a file written before a row existed
# leaves that row's default standing rather than trapping on an index.
var stabilization: int = 2;
var descent_phase: int = 0;
if settings.dimensions(0) >= 8:
    stabilization = int(settings[7]);
::
if settings.dimensions(0) >= 9:
    descent_phase = int(settings[8]);
::
var linear_tolerance: float = 1.e-6;
if settings.dimensions(0) >= 10:
    linear_tolerance = settings[9];
::
var start_amplitude: float = 0.;
if settings.dimensions(0) >= 11:
    start_amplitude = settings[10];
::

let n: int = int(settings[0]);
let pa: float = settings[1];
let pb: float = settings[2];
let max_steps: int = int(settings[4]);
let order: int = scheme_order;

var ctl: fdm_control = fdm_control(max_iterations=1, min_step=settings[5],
                                   damping=settings[3],
                                   tolerance=linear_tolerance,
                                   solver_iterations=5000, restart=0,
                                   method=fm_gmres,
                                   max_residual=settings[6]);

# A stabilizer MUST come from its constructor. A bare `var` zeroes the record
# instead of applying the field defaults, and a zeroed schedule runs, reports
# nothing wrong, and does nothing at all.
var stab: fdm_stabilizer = fdm_stabilizer();

let kind: int = model_kind;
var model_name: string = "E', the rational fGen in u'";
if kind == 1:
    model_name = "C, the exponential fGen in u";
::
if kind == 2:
    model_name = "D, the exponential fGen in u'";
::
if kind == 3:
    model_name = "E, the rational fGen in u";
::
var stab_name: string = "none";
if stabilization == 1:
    stab_name = "the -mu u term";
::
if stabilization == 2:
    stab_name = "the +mu u'' term";
::
if stabilization == 3:
    stab_name = "both terms";
::

print("Example 09 - globalizing Newton: a checkerboard detector and mu");
print(fmt_repeat("=", 72));
print("");

# THE PROBLEM, AS THE COMPILER READ IT. Each right-hand side is `@text` of an
# `expr` in `config.bu`, rendered while compiling - with `model_kind` already
# resolved, so the nonlinearity printed is the one that was differentiated.
print("The problem  (ux = u', uxx = u'')");
print("  " + @text(operator(u, ux, uxx, a, b)) + " + f(x) = 0");
print("  model      = " + str(kind) + ":  " + model_name);
print("  f(x)       = " + @text(source_of(U, Ux, a, b)));
print("  Ux         = " + fmt_left(@text(exact_d1(x)), 24)
      + "the exact slope u'(x)");
print("  u(0)       = " + fmt_left(@text(left_value), 24) + "Dirichlet");
print("  u(1)       = " + fmt_left(@text(right_value), 24) + "Dirichlet");
print("  exact u(x) = " + fmt_left(@text(exact(x)), 24)
      + "the manufactured solution");
print("");

# WHAT THE COMPILER DERIVED. The residual the solver assembles is the model plus
# the two stabilizing terms, whose coefficients are zero unless a schedule is
# armed. `dR/dux` is the part that depends on u' nonlinearly - the part whose
# antisymmetric stencil is blind to the sawtooth - and `dR/du` and `dR/duxx`
# are exactly what the two stabilizing terms add to the diagonal.
print("What the compiler derived");
print("  " + fmt_left("R", 12) + @text(operator(u, ux, uxx, a, b))
      + " + f(x)");
derived("", "- " + @text(mv*u) + " + " + @text(mc*uxx),
        "stabilizing, mu if armed");
derived("dR/du", @text(@d[u](equation(u, ux, uxx, x, a, b, mv, mc))),
        "the -mu u term alone");
derived("dR/dux", @text(@d[ux](equation(u, ux, uxx, x, a, b, mv, mc))),
        "u' part: the checkerboard");
derived("dR/duxx", @text(@d[uxx](equation(u, ux, uxx, x, a, b, mv, mc))),
        "a, plus the +mu u'' term");
derived("R(exact)", @text(@simplify(equation(exact(x), @d[x](exact(x)),
                                             @d[x:2](exact(x)), x, a, b,
                                             0., 0.))),
        "at mu = 0: f makes u exact");
if order == 2:
    derived("h u'", @text(fd_d1_3({-1., 0., 1.})), "centred, offsets -1..1");
    derived("h^2 u''", @text(fd_d2_3({-1., 0., 1.})), "centred, offsets -1..1");
else:
    derived("h u'", @text(fd_d1_5({-2., -1., 0., 1., 2.})),
            "centred, offsets -2..2");
    derived("h^2 u''", @text(fd_d2_5({-2., -1., 0., 1., 2.})),
            "centred, offsets -2..2");
::
print("  J du = -R,  J_ij = dR/du [j = i] + dR/dux w1_j / h + dR/duxx w2_j / h^2");
print("");

print("Run settings");
if loaded:
    print("  " + fmt_left("read from", 15) + run_file);
else:
    print("  no settings file - wrote " + run_file + " with the defaults");
::
print("  " + fmt_left("scheme order", 15) + str(order));
print("  " + fmt_left("grid points", 15) + str(n) + "   (h = "
      + fmt_fixed(1. / float(n - 1), 5) + ")");
print("  " + fmt_left("parameters", 15) + "a = " + str(pa) + ",  b = "
      + str(pb));
print("  " + fmt_left("damping", 15) + str(ctl.damping)
      + "   (1 is the full Newton step)");
print("  " + fmt_left("iteration cap", 15) + str(max_steps));
print("  " + fmt_left("stabilization", 15) + str(stabilization) + "   ("
      + stab_name + ")");
if descent_phase > 0:
    print("  " + fmt_left("descent phase", 15) + str(descent_phase)
          + " steepest-descent steps before Newton");
else:
    print("  " + fmt_left("descent phase", 15) + "none");
::
print("  " + fmt_left("linear solver", 15) + "GMRES, full subspace, tol "
      + str(linear_tolerance));
if start_amplitude == 0.:
    print("  " + fmt_left("start", 15) + "u = 0");
else:
    print("  " + fmt_left("start", 15) + "a sawtooth of amplitude "
          + str(start_amplitude));
::
print("");

let grid: vector[float, 1] = fdm_grid(0., 1., n);
var u: vector[float, n];
# A deliberately poor starting iterate: a sawtooth of the given amplitude, which
# is the grid's own highest mode and therefore the worst place to start.
var flip: float = 1.;
for i in range(n):
    if (i > 0) and (i < n - 1):
        u[i] = flip * start_amplitude;
    ::
    flip = -flip;
::
var slope: vector[float, n];
var curvature: vector[float, n];
var terms: matrix[float, n, 4];

var exact_u: vector[float, n];
for i in range(n):
    exact_u[i] = exact_value(grid[i]);
::

# EVERY ITERATE IS KEPT, with the three numbers this example is about: the
# step's shape, the mu the schedule settled on after it, and whether it was a
# descent step. Row k is u after k steps, row 0 the starting guess.
var iterates: matrix[float, max_steps + 1, n];
var step_of: vector[float, max_steps + 1];
var residual_of: vector[float, max_steps + 1];
var error_of: vector[float, max_steps + 1];
var osc_of: vector[float, max_steps + 1];
var mu_of: vector[float, max_steps + 1];
var descent_of: vector[bool, max_steps + 1];
for i in range(n):
    iterates[0, i] = u[i];
    error_of[0] = max(error_of[0], abs(u[i] - exact_u[i]));
::

var taken: int = 0;
var converged: bool = false;
var failed: bool = false;
var descents: int = 0;
var peak_mu: float = 0.;
var peak_osc: float = 0.;
var failure_name: string = "success";

for iteration in range(max_steps):
    # The coefficient the schedule settled on last time, routed to whichever
    # term this run asked for. Both are zero when stabilization is off, so the
    # residual assembled below is then the plain model and not a special case.
    var mv: float = 0.;
    var mc: float = 0.;
    if (stabilization == 1) or (stabilization == 3):
        mv = stab.mu;
    ::
    if (stabilization == 2) or (stabilization == 3):
        mc = stab.mu;
    ::

    let ok: bool = fdm_derivatives(order, grid, u, ref slope, ref curvature);
    for i in range(n):
        var t: vector[float, 4];
        if i == 0:
            t = fdm_dirichlet(u[i], left_value);
        else:
            if i == n - 1:
                t = fdm_dirichlet(u[i], right_value);
            else:
                t = interior(u[i], slope[i], curvature[i], grid[i], pa, pb,
                             mv, mc);
            ::
        ::
        terms[i, 0] = t[0];
        terms[i, 1] = t[1];
        terms[i, 2] = t[2];
        terms[i, 3] = t[3];
    ::

    # The leading descent phase: while it lasts, every step is a steepest
    # descent step rather than a Newton step.
    var descent: bool = false;
    if iteration < descent_phase:
        ctl.method = fm_steepest;
        descents = descents + 1;
        descent = true;
    else:
        ctl.method = fm_gmres;
    ::

    let report: fdm_report = fdm_step(order, grid, terms, ref u, ctl);
    if report.status != ns_success:
        failed = true;
        failure_name = status_name(report.status);
        break;
    ::
    # ADVANCE THE SCHEDULE ONLY WHEN IT IS DRIVING SOMETHING. With
    # stabilization off, mu reaches no residual, so raising it would hold
    # `fdm_stabilized_converged` open on a run that has already landed -
    # measured, on this very model at b = 4, which reached an error of
    # 2.4e-16 and was then refused for 181 more iterations. An untouched
    # stabilizer keeps mu at zero, where the two convergence tests agree.
    var mu: float = 0.;
    if stabilization != 0:
        mu = fdm_stabilize(ref stab, report);
    ::
    peak_mu = max(peak_mu, mu);
    peak_osc = max(peak_osc, report.oscillation);
    taken = iteration + 1;
    step_of[taken] = report.step_norm;
    residual_of[taken] = report.residual_rms;
    osc_of[taken] = report.oscillation;
    mu_of[taken] = mu;
    descent_of[taken] = descent;
    for i in range(n):
        iterates[taken, i] = u[i];
        error_of[taken] = max(error_of[taken], abs(u[i] - exact_u[i]));
    ::
    # Both size questions, and the one that says the stabilized equation has
    # been walked all the way back to the one that was asked.
    if fdm_stabilized_converged(report, ctl, stab):
        converged = true;
        break;
    ::
::

# THE SPEED OF CONVERGENCE, as in example 02: d_k = max |u_k - u_N| is the
# distance of iterate k from the last one, and
#
#     p_k = ln(d_{k+1} / d_k) / ln(d_k / d_{k-1})
#
# is the observed order - 2 for Newton near the answer, 1 for an iteration
# that only gains a constant factor per step, and nothing at all for a run
# that cycles, which is what `config_004` does once mu starts to see-saw.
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

# The iteration table. A long run keeps its first eight rows and its last three.
# `osc.` is the step's shape and `mu` the coefficient the schedule chose after
# it; a `*` after k marks a steepest-descent step.
print("Newton iteration");
print("  " + fmt_right("k", 4) + " " + fmt_right("mean rel. step", 15)
      + fmt_right("residual rms", 14) + fmt_right("max error", 11)
      + fmt_right("osc.", 7) + fmt_right("mu", 10) + fmt_right("order p", 9));
print("  " + fmt_repeat("-", 71));
for k in range(1, taken + 1):
    if (k <= 8) or (k > taken - 3):
        var mark: string = " ";
        if descent_of[k]:
            mark = "*";
        ::
        var line: string = "  " + fmt_right(str(k), 4) + mark
                           + fmt_right(fmt_sci(step_of[k], 3), 15)
                           + fmt_right(fmt_sci(residual_of[k], 3), 14)
                           + fmt_right(fmt_sci(error_of[k], 2), 11)
                           + fmt_right(fmt_fixed(osc_of[k], 3), 7)
                           + fmt_right(mu_text(mu_of[k]), 10);
        if rate_valid[k]:
            line = line + fmt_right(fmt_fixed(rate[k], 2), 9);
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
    print("  the linear solve failed after " + str(taken) + " iterations: "
          + failure_name);
else:
    if converged:
        print("  converged in " + str(taken) + " iterations");
    else:
        print("  stopped at the iteration cap after " + str(taken)
              + " iterations");
    ::
::
if descents > 0:
    print("  * a steepest-descent step, " + str(descents) + " of them");
::
print("  osc. is 0 on a smooth step and 1 on a pure checkerboard; worst "
      + fmt_fixed(peak_osc, 3));
if stabilization != 0:
    print("  mu rises when osc. > " + fmt_fixed(stab.oscillation_limit, 1)
          + " and the residual did not fall; peak " + mu_text(peak_mu));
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
# output because `savetxt` writes numbers only. The file names come from the
# command line and can outgrow the usual 50-column name field, so the field is
# widened to the longest of them and the descriptions stay in one column.
var files_width: int = 50;
if argc() >= 2:
    files_width = max(files_width, len(argv(2)) + 2);
::
if argc() >= 3:
    files_width = max(files_width, len(argv(3) + ".globalization.svg") + 2);
::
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
        print("  " + fmt_left(argv(2), files_width)
              + "x, computed, exact, error");
    else:
        print("  could not write " + argv(2));
    ::
::

# THE FIGURES, named from the prefix in the third argument, as in example 02:
# the iterates, a film of them, the error decrease and the speed of
# convergence - and then the two this example adds, the checkerboard detector
# per step and, when a schedule is armed, the mu it drove.
if argc() >= 3:
    let stem: string = argv(3);
    let fine: int = 101;
    let xs: vector[float, 1] = fdm_grid(0., 1., fine);
    var ys: vector[float, fine];
    for i in range(fine):
        ys[i] = exact_value(xs[i]);
    ::
    # The grid has 161 points, too many to mark them all legibly, so each
    # iterate is drawn as a line through every point - a checkerboard exists
    # only at full resolution - with a marker on every k-th, the ends included.
    # k is ODD: every 4th point of a sawtooth has the same sign, and markers on
    # them would draw a flat line through a checkerboard.
    var every: int = 1;
    while (every < n - 1) and (((n - 1) // every > 60)
            or ((n - 1) % every != 0)):
        every = every + 2;
    ::
    let marks: int = (n - 1) // every + 1;
    var mx: vector[float, marks];
    for j in range(marks):
        mx[j] = grid[j * every];
    ::
    var marked: string = "every point";
    if every > 1:
        marked = "every " + str(every) + "th of " + str(n) + " points";
    ::
    let xlabel: string = "x   (markers on " + marked + ")";

    var lo: float = 0.;
    var hi: float = 0.125;
    for k in range(taken + 1):
        for i in range(n):
            lo = min(lo, iterates[k, i]);
            hi = max(hi, iterates[k, i]);
        ::
    ::
    let pad: float = 0.06 * (hi - lo);
    let title: string = "a u'' + fGen(u', b) - 1 + f(x) = 0,   a = "
                        + str(pa) + ",  b = " + str(pb);

    # The iterates in one figure: up to seven, spaced geometrically so a long
    # run shows its approach and its end rather than two hundred curves.
    var p: plot = plot_new(plot_options(
        width = 720., height = 440., title = title,
        xlabel = xlabel, ylabel = "u(x)", xmin = 0., xmax = 1.,
        ymin = lo - pad, ymax = hi + pad,
        copyright = figure_copyright, licence = figure_licence));
    var last_drawn: int = 0;
    for j in range(7):
        var k: int = int(round(float(taken) ^ (float(j) / 6.)));
        if k > last_drawn:
            var row: vector[float, n];
            var my: vector[float, marks];
            for i in range(n):
                row[i] = iterates[k, i];
            ::
            for m in range(marks):
                my[m] = iterates[k, m * every];
            ::
            var t: float = 1.;
            if taken > 1:
                t = float(k - 1) / float(taken - 1);
            ::
            plot_add(ref p, grid, row,
                     curve_style(colour = ramp(t), width = 1.3),
                     "iterate " + str(k));
            plot_add(ref p, mx, my,
                     curve_style(colour = ramp(t), width = 0., marker = 3.),
                     "");
            last_drawn = k;
        ::
    ::
    plot_add(ref p, xs, ys,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
             "exact");
    let s1: canvas_status = plot_write_svg(p, stem + ".iterations.svg");

    # The film: one frame per iterate, the starting guess included, so a
    # sawtooth start is the first thing on screen. A run longer than forty
    # iterations keeps its first seven frames and its last ten and every few
    # in between, and the label names the iteration, so a skipped one shows.
    var stride: int = 1;
    if taken + 1 > 40:
        while (taken + 1) // stride > 24:
            stride = stride + 1;
        ::
    ::
    var reel: film = film_new(plot_options(
        width = 720., height = 440., title = title,
        xlabel = xlabel, ylabel = "u(x)", xmin = 0., xmax = 1.,
        ymin = lo - pad, ymax = hi + 3. * pad,
        copyright = figure_copyright, licence = figure_licence),
        film_options(interval_ms = 400));
    for k in range(taken + 1):
        if (k <= 6) or (k % stride == 0) or (k >= taken - 9):
            var frame: plot = film_plot(reel);
            var row: vector[float, n];
            var my: vector[float, marks];
            for i in range(n):
                row[i] = iterates[k, i];
            ::
            for m in range(marks):
                my[m] = iterates[k, m * every];
            ::
            plot_add(ref frame, grid, row,
                     curve_style(colour = "#3b6ea5", width = 1.5), "iterate");
            plot_add(ref frame, mx, my,
                     curve_style(colour = "#3b6ea5", width = 0., marker = 3.5),
                     "");
            plot_add(ref frame, xs, ys,
                     curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
                     "exact");
            var label: string = "starting guess";
            if k > 0:
                label = "iteration " + str(k) + ",  osc. "
                        + fmt_fixed(osc_of[k], 3) + ",  mu "
                        + mu_text(mu_of[k]);
                if descent_of[k]:
                    label = label + ",  descent step";
                ::
            ::
            # Epilog text is centred on its point, which here is above the
            # curves in the headroom the film's range leaves for it.
            plot_epilog_text(ref frame, 0.5, hi + 1.8 * pad, label,
                             "#222222", 13.);
            let kept: bool = film_frame(ref reel, frame);
        ::
    ::
    let s2: canvas_status = film_write(reel, stem + ".film.html");

    # The error decrease, on a decade axis, as in example 02.
    var ks: vector[float, taken];
    var sv: vector[float, taken];
    var rv: vector[float, taken];
    var ev: vector[float, taken];
    var dv: vector[float, taken];
    var ov: vector[float, taken];
    var uv: vector[float, taken];
    for k in range(taken):
        ks[k] = float(k + 1);
        sv[k] = step_of[k + 1];
        rv[k] = residual_of[k + 1];
        ev[k] = error_of[k + 1];
        dv[k] = distance[k + 1];
        ov[k] = osc_of[k + 1];
        uv[k] = mu_of[k + 1];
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

    # THE SPEED OF CONVERGENCE, as a picture, exactly as in example 02: the
    # distance after each step against the distance before it, on decade axes,
    # with slope-2 and slope-1 guides through the last point.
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
    var o: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "speed of convergence:  d_k+1 against d_k,  d_k = max |u_k - u_N|",
        xlabel = "d_k", ylabel = "d_k+1", logx = true, logy = true,
        xmin = x_lo / 10., xmax = x_hi * 10.,
        ymin = y_lo / 10., ymax = y_hi * 100.,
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

    # THE CHECKERBOARD DETECTOR, per step, on its own 0..1 scale: 0 is a smooth
    # step and 1 a pure sawtooth. The dashed line is the level above which the
    # mu schedule counts a step as a checkerboard, and a leading descent phase
    # is fenced off by a vertical line so its steps read as a different method.
    let kmax: float = float(taken) + 0.5;
    var w: plot = plot_new(plot_options(
        width = 720., height = 340.,
        title = "checkerboard detector:  report.oscillation of each step",
        xlabel = "iteration k", ylabel = "oscillation",
        xmin = 0.5, xmax = kmax, ymin = 0., ymax = 1.4,
        copyright = figure_copyright, licence = figure_licence));
    var lx: vector[float, 2] = [0.5, kmax];
    var ly: vector[float, 2] = [stab.oscillation_limit, stab.oscillation_limit];
    plot_add(ref w, lx, ly,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "mu raise threshold");
    plot_add(ref w, ks, ov,
             curve_style(colour = "#7d3c98", width = 1.3, marker = 3.),
             "oscillation");
    if descents > 0:
        let edge: float = float(descents) + 0.5;
        plot_epilog_line(ref w, edge, 0., edge, 1.4, "#999999", 1.);
        plot_epilog_text(ref w, 0.5 * (0.5 + edge), 1.25,
                         "steepest descent", "#555555", 12.);
    ::
    let s5: canvas_status = plot_write_svg(w, stem + ".oscillation.svg");

    # THE STABILIZATION SCHEDULE, when one is armed: mu after each step on a
    # decade axis, where one raise or one lowering is one fixed ratio. A gap is
    # a step at which mu was exactly zero - off, or snapped back, which happens
    # below `mu_min`; that level is drawn when the schedule came near it.
    var s6: canvas_status = s5;
    let scheduled: bool = (stabilization != 0) and (peak_mu > 0.);
    var mu_lo: float = peak_mu;
    for k in range(taken):
        if uv[k] > 0.:
            mu_lo = min(mu_lo, uv[k]);
        ::
    ::
    let near_floor: bool = stab.mu_min >= mu_lo / 100.;
    var mu_floor: float = mu_lo / 4.;
    if near_floor:
        mu_floor = min(mu_floor, stab.mu_min / 10.);
    ::
    if scheduled:
        var m: plot = plot_new(plot_options(
            width = 720., height = 340.,
            title = "stabilization schedule:  mu after each step",
            xlabel = "iteration k", ylabel = "mu", logy = true,
            xmin = 0.5, xmax = kmax,
            ymin = mu_floor, ymax = peak_mu * 10.,
            copyright = figure_copyright, licence = figure_licence));
        if near_floor:
            var my2: vector[float, 2] = [stab.mu_min, stab.mu_min];
            plot_add(ref m, lx, my2,
                     curve_style(colour = "#999999", width = 1., dash = "3,3"),
                     "mu_min: below it mu snaps to 0");
        ::
        plot_add(ref m, ks, uv,
                 curve_style(colour = "#3b6ea5", width = 1.3, marker = 3.),
                 "mu, routed to " + stab_name);
        s6 = plot_write_svg(m, stem + ".globalization.svg");
    ::

    if plot_ok(s1) and film_ok(s2) and plot_ok(s3) and plot_ok(s4)
            and plot_ok(s5) and plot_ok(s6) and (film_dropped(reel) == 0):
        print("  " + fmt_left(stem + ".iterations.svg", files_width)
              + "the iterates against exact");
        print("  " + fmt_left(stem + ".film.html", files_width)
              + "one frame per iterate");
        print("  " + fmt_left(stem + ".convergence.svg", files_width)
              + "the error decrease");
        print("  " + fmt_left(stem + ".rate.svg", files_width)
              + "the speed of convergence");
        print("  " + fmt_left(stem + ".oscillation.svg", files_width)
              + "the checkerboard detector");
        if scheduled:
            print("  " + fmt_left(stem + ".globalization.svg", files_width)
                  + "the mu schedule");
        ::
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 09 - globalizing Newton: a checkerboard detector and mu
#   ========================================================================
#
#   The problem  (ux = u', uxx = u'')
#     a * uxx + ux * ux * ux / (b * b + ux * ux) + b / 4 - 1 + f(x) = 0
#     model      = 4:  E', the rational fGen in u'
#     f(x)       = a + 1 - (Ux * Ux * Ux / (b * b + Ux * Ux) + b / 4)
#     Ux         = 0.5 - x                 the exact slope u'(x)
#     u(0)       = 0                       Dirichlet
#     u(1)       = 0                       Dirichlet
#     exact u(x) = 0.5 * x - 0.5 * x * x   the manufactured solution
#
#   What the compiler derived
#     R           a * uxx + ux * ux * ux / (b * b + ux * ux) + b / 4 - 1 + f(x)
#                 - mv * u + mc * uxx                 stabilizing, mu if armed
#     dR/du       -mv                                 the -mu u term alone
#     dR/dux      -2 * ux^4 / (b^2 + ux^2)^2 + 3 * ux^2 / (b^2 + ux^2)
#                                                     u' part: the checkerboard
#     dR/duxx     a + mc                              a, plus the +mu u'' term
#     R(exact)    0                                   at mu = 0: f makes u exact
#     h u'        {-1 / 2, 0, 1 / 2}                  centred, offsets -1..1
#     h^2 u''     {1, -2, 1}                          centred, offsets -1..1
#     J du = -R,  J_ij = dR/du [j = i] + dR/dux w1_j / h + dR/duxx w2_j / h^2
#
#   Run settings
#     no settings file - wrote fdm_run.txt with the defaults
#     scheme order   2
#     grid points    161   (h = 0.00625)
#     parameters     a = 0.001,  b = 0.05
#     damping        1   (1 is the full Newton step)
#     iteration cap  200
#     stabilization  0   (none)
#     descent phase  none
#     linear solver  GMRES, full subspace, tol 1e-08
#     start          u = 0
#
#   Newton iteration
#        k  mean rel. step  residual rms  max error   osc.        mu  order p
#     -----------------------------------------------------------------------
#        1       9.876e-01     2.779e-01   7.70e+00  0.000         0
#        2       7.983e+01     3.512e+01   5.81e-03  0.000         0
#        3       6.662e-02     1.282e-02   6.88e-03  0.484         0
#        4       6.385e-02     1.540e-02   2.29e-03  0.704         0     0.60
#        5       1.060e-02     1.651e-03   1.18e-03  0.691         0     1.41
#        6       6.042e-03     4.589e-04   4.66e-04  0.681         0     2.09
#        7       4.199e-03     3.000e-04   6.61e-05  0.794         0     0.76
#        8       3.785e-04     3.444e-04   1.49e-05  0.794         0     2.69
#        9       1.177e-04     3.681e-05   2.69e-07  0.929         0
#       10       2.171e-06     7.226e-07   1.01e-10  0.710         0
#       11       0.000e+00     4.271e-10   1.01e-10  0.000         0
#     converged in 11 iterations
#     osc. is 0 on a smooth step and 1 on a pure checkerboard; worst 0.929
#     order p_k is measured from d_k = max |u_k - u_N|; p -> 2 is quadratic
#
#   Solution
#            x      computed         exact       error
#     ------------------------------------------------
#       0.0000    0.00000000    0.00000000    0.00e+00
#       0.2500    0.09375000    0.09375000    6.62e-11
#       0.5000    0.12500000    0.12500000    6.42e-11
#       0.7500    0.09375000    0.09375000    4.16e-17
#       1.0000    0.00000000    0.00000000    0.00e+00
#     largest |error| over the grid: 1.007e-10
#
# READ THE OSCILLATION COLUMN. It climbs to 0.93 in the middle of the run - the
# Newton step really is carrying most of the grid's highest mode - and the run
# converges through it to 1.0e-10 regardless. That column is the whole reason
# this example exists, and what it says here is that a checkerboard STEP and a
# stalled ITERATION are two different things.
#
# THE SECOND ROW IS NOT A TYPO. A mean relative step of 79.8 is what an early
# Newton step from a zero iterate does to a convection-dominated model: it
# overshoots enormously, and the iteration walks back from there. On model D
# that same overshoot puts `exp(b u')` past the largest double and the next
# Jacobian stops being numbers, which is the failure `fm_steepest` and the
# stabilizing term cannot help with and damping can.
#
# WHY CONFIG_004 NEVER FINISHES. Read its `osc.` and `mu` columns together.
# From about step 11 on every step oscillates near 0.626, above the 0.5 the
# schedule treats as a checkerboard, and the residual alternates between
# falling and not: so mu is lowered one step and raised the next, between
# 6.25e-4 and 1.56e-4 for two hundred iterations, and never gets below `mu_min`
# to snap to zero. The oscillation and globalization figures show the two
# halves of that cycle.
#
# WHAT TO CHANGE. `configs/` holds the five runs this example is read through:
# the sawtooth start that drives the detector to exactly 1, the descent phase
# that costs fifty iterations and buys nothing, and the two stabilization runs
# that land on opposite sides of whether the term was worth arming. Changing the
# MODEL is a `config.bu` edit and a rebuild, because the compiler differentiates
# the residual before there is a program.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds eleven rows: the grid points, the parameters `a` and
`b`, the damping, the iteration cap, the step threshold, the residual tolerance,
the stabilization (0 none, 1 the `-mu u` term, 2 the `+mu u''` term, 3 both), the
number of leading steepest-descent steps, the linear solver's tolerance, and the
amplitude of a sawtooth starting iterate. The second argument names the solution
table, the third the prefix the figures and film are named from. Plain Newton
with no strategy armed prints:

```text
Example 09 - globalizing Newton: a checkerboard detector and mu
========================================================================

The problem  (ux = u', uxx = u'')
  a * uxx + ux * ux * ux / (b * b + ux * ux) + b / 4 - 1 + f(x) = 0
  model      = 4:  E', the rational fGen in u'
  f(x)       = a + 1 - (Ux * Ux * Ux / (b * b + Ux * Ux) + b / 4)
  Ux         = 0.5 - x                 the exact slope u'(x)
  u(0)       = 0                       Dirichlet
  u(1)       = 0                       Dirichlet
  exact u(x) = 0.5 * x - 0.5 * x * x   the manufactured solution

What the compiler derived
  R           a * uxx + ux * ux * ux / (b * b + ux * ux) + b / 4 - 1 + f(x)
              - mv * u + mc * uxx                 stabilizing, mu if armed
  dR/du       -mv                                 the -mu u term alone
  dR/dux      -2 * ux^4 / (b^2 + ux^2)^2 + 3 * ux^2 / (b^2 + ux^2)
                                                  u' part: the checkerboard
  dR/duxx     a + mc                              a, plus the +mu u'' term
  R(exact)    0                                   at mu = 0: f makes u exact
  h u'        {-1 / 2, 0, 1 / 2}                  centred, offsets -1..1
  h^2 u''     {1, -2, 1}                          centred, offsets -1..1
  J du = -R,  J_ij = dR/du [j = i] + dR/dux w1_j / h + dR/duxx w2_j / h^2

Run settings
  read from      configs/config_001_baseline.txt
  scheme order   2
  grid points    161   (h = 0.00625)
  parameters     a = 0.001,  b = 0.05
  damping        1   (1 is the full Newton step)
  iteration cap  200
  stabilization  0   (none)
  descent phase  none
  linear solver  GMRES, full subspace, tol 1e-08
  start          u = 0

Newton iteration
     k  mean rel. step  residual rms  max error   osc.        mu  order p
  -----------------------------------------------------------------------
     1       9.876e-01     2.779e-01   7.70e+00  0.000         0
     2       7.983e+01     3.512e+01   5.81e-03  0.000         0
     3       6.662e-02     1.282e-02   6.88e-03  0.484         0
     4       6.385e-02     1.540e-02   2.29e-03  0.704         0     0.60
     5       1.060e-02     1.651e-03   1.18e-03  0.691         0     1.41
     6       6.042e-03     4.589e-04   4.66e-04  0.681         0     2.09
     7       4.199e-03     3.000e-04   6.61e-05  0.794         0     0.76
     8       3.785e-04     3.444e-04   1.49e-05  0.794         0     2.69
     9       1.177e-04     3.681e-05   2.69e-07  0.929         0
    10       2.171e-06     7.226e-07   1.01e-10  0.710         0
    11       0.000e+00     4.272e-10   1.01e-10  0.000         0
  converged in 11 iterations
  osc. is 0 on a smooth step and 1 on a pure checkerboard; worst 0.929
  order p_k is measured from d_k = max |u_k - u_N|; p -> 2 is quadratic

Solution
         x      computed         exact       error
  ------------------------------------------------
    0.0000    0.00000000    0.00000000    0.00e+00
    0.2500    0.09375000    0.09375000    6.62e-11
    0.5000    0.12500000    0.12500000    6.42e-11
    0.7500    0.09375000    0.09375000   -1.39e-17
    1.0000    0.00000000    0.00000000    0.00e+00
  largest |error| over the grid: 1.008e-10

Files
  results/config_001_baseline.solution.txt          x, computed, exact, error
  results/config_001_baseline.iterations.svg        the iterates against exact
  results/config_001_baseline.film.html             one frame per iterate
  results/config_001_baseline.convergence.svg       the error decrease
  results/config_001_baseline.rate.svg              the speed of convergence
  results/config_001_baseline.oscillation.svg       the checkerboard detector
```

Read the oscillation column. It climbs to 0.93 in the middle of the run - the
Newton step really is carrying most of the grid's highest mode - and the run
converges through it to 1.0e-10 regardless. A checkerboard step and a stalled
iteration are two different things. The mean relative step of 79.8 in the second
row is what an early step from a zero iterate does to a convection-dominated
model: it overshoots enormously, and the iteration walks back.

The linear solver's tolerance matters here. It is relative to a right-hand side
that, far from the answer, is in the thousands; asking 1e-10 of it then asks for
more reduction than the matrix's conditioning allows, and the solver reports an
iteration limit forever.

## Results

![The checkerboard detector for each Newton step of the baseline run, peaking at 0.93.](../../../../../examples/buchar/pde/09_fdm_globalization/results/config_001_baseline.oscillation.svg)

*Figure 1.* The checkerboard detector for each Newton step of the baseline run, peaking at 0.93.

![The step, the residual and the error against the iteration on a decade axis.](../../../../../examples/buchar/pde/09_fdm_globalization/results/config_001_baseline.convergence.svg)

*Figure 2.* The step, the residual and the error against the iteration on a decade axis.

*Figure 3.* The iteration as a film, one frame per iterate. [Open the page](../../../../../examples/buchar/pde/09_fdm_globalization/results/config_001_baseline.film.html).

## What the strategies were worth

| Run | Iterations | Worst oscillation | Final error |
| --- | --- | --- | --- |
| plain Newton from zero | 11 | 0.929 | 1.0e-10 |
| from a sawtooth of amplitude 2 | 11 | 1.000 | 1.0e-10 |
| fifty leading descent steps | 59 | 0.916 | 4.7e-11 |
| stabilized, from zero | 200, the cap | 0.704 | 1.0e-3 |
| stabilized, from the sawtooth | 13 | 1.000 | 2.0e-13 |

Started from the grid's own highest mode, the detector reads exactly 1 - a pure
checkerboard, the mode it was built to see - and Newton converges through it in
the same eleven steps.

![From a sawtooth start the detector reaches exactly 1, and the run still converges in eleven steps.](../../../../../examples/buchar/pde/09_fdm_globalization/results/config_002_checkerboard_steps.oscillation.svg)

*Figure 4.* From a sawtooth start the detector reaches exactly 1, and the run still converges in eleven steps.

Fifty descent steps are each safe and each move the iterate by about a part in
ten thousand; they cost fifty iterations and leave Newton the same work.

The continuation term cuts both ways. Armed against a run that was already
working, it raises `mu` on a step whose residual did not fall and never earns it
back: from about step 11 every step oscillates near 0.63, above the threshold, so
`mu` is lowered one step and raised the next for two hundred iterations and never
snaps to zero.

![The continuation coefficient mu in the stabilized run from zero: lowered and raised in alternation, never reaching zero.](../../../../../examples/buchar/pde/09_fdm_globalization/results/config_004_stabilized_unneeded.globalization.svg)

*Figure 5.* The continuation coefficient mu in the stabilized run from zero: lowered and raised in alternation, never reaching zero.

Armed where the steps really are checkerboards, the same term costs two extra
iterations and leaves an answer three orders of magnitude better, walking `mu`
back to zero on the way. One settings row separates those two runs, and which
side a problem falls on is not something the library can decide for its caller.

![The continuation coefficient from the sawtooth start: driven up while the steps are checkerboards, then back to exactly zero.](../../../../../examples/buchar/pde/09_fdm_globalization/results/config_005_stabilized_from_sawtooth.globalization.svg)

*Figure 6.* The continuation coefficient from the sawtooth start: driven up while the steps are checkerboards, then back to exactly zero.

These runs show that the mechanisms behave exactly as specified, and that this
model family does not need them. Where Newton did fail on the exponential models,
it failed arithmetically, by overflow - which no strategy that still evaluates
the model can rescue, and which damping controls.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
