<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# An internal interface between two layers

Two layers of different conductivity meet in the middle of the domain. At the
join the flux jumps by an amount the interface itself sets, so the condition
there needs the derivative from the left and the derivative from the right at
the same node. A second field exists in the left layer only. Both are solved by
the same finite-difference library as the earlier examples, with one new idea:
each row says which window its derivatives refer to.

## What it demonstrates

- The two derivative channels of `fdm_step_system`, and a node whose equation
  reads `u'(x-)` and `u'(x+)` at once.
- `fdm_absent` for a field that does not live in a region, with the trivial
  equation `w = 0` keeping the system square.
- A boundary condition written in the one-sided expansion - a prescribed flux at
  `x = 0` - rather than assumed from the point's position.
- GMRES from the linear-solver interface, chosen for a property of the matrix.

## The windows

Every grid point has windows to choose from: the centred one it slides inside
the grid, the fully backward one that ends at it, the fully forward one that
starts at it, and the two near ones that end one point past it or start one
point before it. A row names the window each of its derivative sensitivities
refers to, and the assembler reads the named one. A bulk row names one channel;
the interface node names two. At an outer boundary the distinction vanishes - the
slid window at the first point is the fully forward one - so the same one-sided
form serves boundaries and interior interfaces alike.

The window matters away from the interface too. A bulk window that straddles the
join fits a polynomial across a kink and loses the order of accuracy the scheme
promises, so a bulk node whose centred window would cross takes the near
window on its own side instead: the one that ends on, or starts at, the
interface node. The fully one-sided window there would be as accurate for this
static problem, but it leaves the interface node out, and a wave equation
assembled with it grows without bound.

## The problem

```text
u on [0, 1], w on [0, xm] only;  each row is {u equation, w equation} = 0

bulk       {u'', w''}                                  both fields harmonic
x = 0      {kl u' - j0, w}                             flux in; w = 0
x = 1      {u - 1, w}                                  u = 1; w absent
x = xm     {kl u'(xm-) - kr u'(xm+) - c1 u - c2 w,  w - wm}
```

The exact solution is linear in each layer and kinked at `xm`.

Mixing one-sided rows into an otherwise near-symmetric discretisation makes the
system genuinely nonsymmetric. BiCGStab breaks down on it at every tolerance
rather than converging slowly, while GMRES with a restart of the full system
size solves it.

## The model and the program

```buchar
# The model, read while the program is compiled.
#
# THE PROBLEM. A two-layer stack on [0, 1] joined at x = xm, carrying two
# unknowns that do not live on the same part of it:
#
#     u   the potential, on all of [0, 1]
#     w   a state quantity, on the active layer [0, xm] only
#
# Inside either layer the conductivity is constant, so both fields obey
#
#     u'' = 0        w'' = 0
#
# and everything interesting happens at the three special points.
#
#   x = 0    a prescribed flux, written in the FORWARD expansion:
#                kl u'(x+) - j0 = 0                and w = 0
#
#   x = xm   the general internal matching condition, written in the backward
#            and forward expansions at the same node:
#                kl u'(x-) - kr u'(x+) - c1 u - c2 w = 0     and w = wm
#
#   x = 1    u = 1, and w does not exist here at all
#
# THE MIDDLE ONE IS THE POINT OF THIS EXAMPLE. A flux match needs both
# one-sided derivatives at one node, which one derivative per point, taken
# from that point's own window, cannot give. The module offers a window
# per CHANNEL, so a node can carry
#
#     F(kl, u'(x-), kr, u'(x+), u(x-), u(x+)) = 0
#
# in full generality - the c1 u and c2 w terms above are there to show that the
# condition is not restricted to a pure flux match. Conditions of this shape are
# what an interface in a ferroelectric or a flexoelectric model needs.
#
# NOTHING BELOW IS DIFFERENTIATED BY HAND. `fdm_model_interface` returns six
# results: the residual, the value block, and a first- and second-derivative
# block for each of the two windows.
#
# THE EXACT SOLUTION is piecewise linear, which both the three-point and the
# five-point stencil reproduce exactly, so the printed error is rounding alone.
# That makes this a sharp test rather than a demonstration: a one-sided weight
# or a Jacobian entry that is merely close would show up immediately.

module config;

# 2 is the three-point window, 4 the five-point one.
expr scheme_order = 4;

# The unknowns and the derivative slots, as listings. With two fields the caller
# names its own slots; `@d[wrt = ...]` computes the variable rather than
# spelling it, so this surface reserves no placeholder names of its own.
expr fields(u0, u1)     = {u0, u1};
expr first(q0, q1)      = {q0, q1};
expr second(s0, s1)     = {s0, s1};
expr first_back(m0, m1) = {m0, m1};
expr second_back(cm0, cm1) = {cm0, cm1};
expr first_fwd(p0, p1)  = {p0, p1};
expr second_fwd(cp0, cp1) = {cp0, cp1};

# Inside a layer. Both fields are harmonic, so the same two lines serve both
# layers; the conductivities enter only where the layers meet.
expr bulk(u0, u1, q0, q1, s0, s1) = {s0, s1};

# x = 0. Field 0 carries the prescribed flux in the forward expansion, field 1
# the condition w = 0 - a Dirichlet row written as the equation it is.
expr left_end(u0, u1, q0, q1, s0, s1, kl, j0) = {kl*q0 - j0, u1};

# x = 1. Field 0 is held at 1; field 1 does not exist here, and the trivial
# equation w = 0 is what keeps the system square.
expr right_end(u0, u1, q0, q1, s0, s1) = {u0 - 1., u1};

# x = xm. The general matching condition, in both one-sided expansions at once,
# and the value the state quantity takes where its layer ends.
expr interface(u0, u1, m0, m1, cm0, cm1, p0, p1, cp0, cp1,
               kl, kr, c1, c2, wm) =
    {kl*m0 - kr*p0 - c1*u0 - c2*u1, u1 - wm};
```

```buchar
# An internal interface condition, and a field that exists on only part of the
# domain.
#
# Demonstrates: the two derivative channels of `fdm_step_system`, a node whose
# equation reads u'(x-) and u'(x+) at once, `fdm_absent` for a field that does
# not live in a region, and a boundary condition written in the one-sided
# expansion rather than assumed from the point's position.
#
# THE MECHANISM IN ONE PARAGRAPH. Every point of the grid has windows to choose
# from: the centred one it slides inside the grid, the fully backward one that
# ends at it, the fully forward one that starts at it, and the two near ones
# that end one point past it or start one point before it. A row says which of
# them its derivative sensitivities refer to, one side code per channel, and
# the assembler reads the named window. A bulk row names one
# channel; the interface node names two. Nothing else changes - the stencil
# weights, the chain rule and the sparse assembly are the same code the
# one-field examples use.
#
# WHERE THE WINDOW MATTERS AWAY FROM THE INTERFACE, too. A bulk window that
# straddles the join would fit a polynomial across a kink and lose the order of
# accuracy the scheme promises. So a bulk node whose centred window would cross
# takes the near window on its own side instead, the one that ends on (or
# starts at) the interface node - two lines in the fill loop below, and the
# reason this program is as accurate at order 4 as at order 2. The fully
# one-sided window would be as accurate here, but it leaves the interface node
# out, and a time-dependent wave problem built on it grows without bound.
#
# AT AN ENDPOINT THE DISTINCTION VANISHES: the slid window at point 0 IS the
# fully forward one, and at point n-1 the fully backward one. So the general
# one-sided boundary form F(k, u'(x+), u(x+)) = 0 has always been available at
# an outer boundary. What is new here is the same form at an INTERIOR node,
# where the point has a window on either side and must say which it means.
#
# THE SOLVER IS NOT THE DEFAULT, and that is a property of the matrix. Mixing a
# one-sided row into an otherwise near-symmetric discretisation makes the system
# genuinely nonsymmetric, and BiCGStab breaks down on it at every tolerance
# rather than converging slowly. `fm_gmres` with `restart = 0` - the full system
# size - solves it exactly. A tolerance of 1.e-14 is also unreachable here,
# because it is a RELATIVE residual and the assembled matrix has entries of
# order 1/h^2.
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
# skips. The example check runs the built executable once per
# config, from this directory, as
#
#     main.exe configs/<name>.txt results/<name>.solution.txt results/<name>
#
# and keeps what the program wrote, the figures it named from the third
# argument and what it printed under `results/`, which is part of the example
# and is tracked. So every answer below is there to read without building
# anything, and a re-run has to reproduce it byte for byte.
#
#     row 0   grid points, odd so that a node lands on the interface
#     row 1   kl, the left conductivity
#     row 2   kr, the right conductivity
#     row 3   j0, the flux prescribed at x = 0
#     row 4   c1, the interface term in u
#     row 5   c2, the interface term in w
#     row 6   wm, the value w takes where its layer ends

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

expr {bulk_res(u0, u1, q0, q1, s0, s1), bulk_ju(u0, u1, q0, q1, s0, s1),
      bulk_jdu(u0, u1, q0, q1, s0, s1), bulk_jd2u(u0, u1, q0, q1, s0, s1)} =
    fdm_model_system(bulk(u0, u1, q0, q1, s0, s1),
                     fields(u0, u1), first(q0, q1), second(s0, s1));

expr {left_res(u0, u1, q0, q1, s0, s1, kl, j0),
      left_ju(u0, u1, q0, q1, s0, s1, kl, j0),
      left_jdu(u0, u1, q0, q1, s0, s1, kl, j0),
      left_jd2u(u0, u1, q0, q1, s0, s1, kl, j0)} =
    fdm_model_system(left_end(u0, u1, q0, q1, s0, s1, kl, j0),
                     fields(u0, u1), first(q0, q1), second(s0, s1));

expr {right_res(u0, u1, q0, q1, s0, s1), right_ju(u0, u1, q0, q1, s0, s1),
      right_jdu(u0, u1, q0, q1, s0, s1), right_jd2u(u0, u1, q0, q1, s0, s1)} =
    fdm_model_system(right_end(u0, u1, q0, q1, s0, s1),
                     fields(u0, u1), first(q0, q1), second(s0, s1));

expr {if_res(u0, u1, m0, m1, cm0, cm1, p0, p1, cp0, cp1, kl, kr, c1, c2, wm),
      if_ju(u0, u1, m0, m1, cm0, cm1, p0, p1, cp0, cp1, kl, kr, c1, c2, wm),
      if_jdm(u0, u1, m0, m1, cm0, cm1, p0, p1, cp0, cp1, kl, kr, c1, c2, wm),
      if_jd2m(u0, u1, m0, m1, cm0, cm1, p0, p1, cp0, cp1, kl, kr, c1, c2, wm),
      if_jdp(u0, u1, m0, m1, cm0, cm1, p0, p1, cp0, cp1, kl, kr, c1, c2, wm),
      if_jd2p(u0, u1, m0, m1, cm0, cm1, p0, p1, cp0, cp1, kl, kr, c1, c2, wm)} =
    fdm_model_interface(interface(u0, u1, m0, m1, cm0, cm1, p0, p1, cp0, cp1,
                                  kl, kr, c1, c2, wm),
                        fields(u0, u1), first_back(m0, m1),
                        second_back(cm0, cm1), first_fwd(p0, p1),
                        second_fwd(cp0, cp1));

# One line of the "derived" block: a name, what the compiler produced for it,
# and what it is for. The middle column is text the compiler rendered with
# `@text` while compiling; the program only pads it.
def derived(name: string, value: string, meaning: string) -> void:
    print("  " + fmt_left(name, 12) + fmt_left(value, 42) + meaning);
::

# THE EXACT SOLUTION, worked out here so the error below means something. u is
# linear in each layer; the flux at x = 0 fixes the left slope, u(1) = 1 fixes
# the right end, and the matching condition fixes the value at the join:
#
#     pL = j0 / kl
#     u(xm) = (kr/(1-xm) - j0 + c2 wm) / (kr/(1-xm) - c1)
#     pR = (1 - u(xm)) / (1 - xm)
#
# and w rises linearly from 0 to wm across the active layer. Past the join w
# does not exist, and the row the solver carries there says w = 0.
def exact_u(x: float, xm: float, um: float, u0: float, pl: float,
            pr: float) -> float:
    if x > xm:
        return um + pr*(x - xm);
    ::
    return u0 + pl*x;
::

def exact_w(x: float, xm: float, wm: float) -> float:
    if x > xm:
        return 0.;
    ::
    return wm*x / xm;
::

# grid points, kl, kr, j0, c1, c2, wm
var settings: vector[float, 7] = [41., 1.0, 3.0, 2.0, 0.5, 0.25, 1.2];
let run_file: string = fdm_settings_path("fdm_run.txt");
let loaded: bool = fdm_settings(run_file, ref settings);
let count: int = int(settings[0]);
let span: int = 2;
let order: int = scheme_order;
let stencil_width: int = order + 1;
let join: int = (count - 1) // 2;

let ctl: fdm_control = fdm_control(max_iterations=1, min_step=1.e-12,
                                   damping=1.0, tolerance=1.e-10,
                                   solver_iterations=20000, restart=0,
                                   method=fm_gmres);

let grid: vector[float] = fdm_grid(0., 1., count);
let join_x: float = grid[join];

print("Example 04 - an internal interface between two layers by finite"
      + " differences");
print(fmt_repeat("=", 72));
print("");

# THE PROBLEM, AS THE COMPILER READ IT. Every equation below is `@text` of an
# `expr` in `config.bu`, rendered while compiling. Each is a listing of two
# rows, the equation for u first and the one for w second. The slots print as
# `ux`, `uxm` and so on because that is what this file passes for them.
print("The problem  (ux = u', uxx = u'';  uxm, uxp = u'(xm-), u'(xm+))");
print("  u lives on [0, 1], w on [0, xm] only; each row is {u eq., w eq.} = 0");
print("  bulk       " + fmt_left(@text(bulk(u, w, ux, wx, uxx, wxx)), 24)
      + "both fields harmonic");
print("  x = 0      " + fmt_left(@text(left_end(u, w, ux, wx, uxx, wxx,
                                                kl, j0)), 24)
      + "flux in; w = 0");
print("  x = 1      " + fmt_left(@text(right_end(u, w, ux, wx, uxx, wxx)), 24)
      + "u = 1; w absent");
print("  x = xm     " + @text(interface(u, w, uxm, wxm, uxxm, wxxm,
                                        uxp, wxp, uxxp, wxxp,
                                        kl, kr, c1, c2, wm)));
print("             " + fmt_left("", 24) + "the flux jump; w = wm");
print("  exact      u linear in each layer, kinked at xm;  w = wm x / xm");
print("");

# WHAT THE COMPILER DERIVED. Each block is dR_a/dq_b for one set of slots, the
# two equations down the rows and the two fields across the columns, exactly as
# `fdm_model_system` and `fdm_model_interface` hand them to the assembler. The
# interface node is the only one with two derivative blocks: one for the
# backward window, one for the forward. The weights are the first derivatives
# of the two fully one-sided windows those blocks multiply.
print("What the compiler derived  (blocks: rows the equations, columns u, w)");
derived("bulk d/duxx", @text(bulk_jd2u(u, w, ux, wx, uxx, wxx)),
        "u'' stencil, each field");
derived("x=0 d/dux", @text(left_jdu(u, w, ux, wx, uxx, wxx, kl, j0)),
        "forward u' window");
derived("xm d/du", @text(if_ju(u, w, uxm, wxm, uxxm, wxxm, uxp, wxp,
                               uxxp, wxxp, kl, kr, c1, c2, wm)),
        "couples u and w at xm");
derived("xm d/duxm", @text(if_jdm(u, w, uxm, wxm, uxxm, wxxm, uxp, wxp,
                                  uxxp, wxxp, kl, kr, c1, c2, wm)),
        "the backward window");
derived("xm d/duxp", @text(if_jdp(u, w, uxm, wxm, uxxm, wxxm, uxp, wxp,
                                  uxxp, wxxp, kl, kr, c1, c2, wm)),
        "the forward window");
if order == 2:
    derived("h^2 u''", @text(fd_d2_3({-1., 0., 1.})), "centred, offsets -1..1");
    derived("h u'(xm-)", @text(fd_d1_3({-2., -1., 0.})),
            "fully backward, -2..0");
    derived("h u'(xm+)", @text(fd_d1_3({0., 1., 2.})),
            "fully forward, 0..2");
else:
    derived("h^2 u''", @text(fd_d2_5({-2., -1., 0., 1., 2.})),
            "centred, offsets -2..2");
    derived("h u'(xm-)", @text(fd_d1_5({-4., -3., -2., -1., 0.})),
            "fully backward, -4..0");
    derived("h u'(xm+)", @text(fd_d1_5({0., 1., 2., 3., 4.})),
            "fully forward, 0..4");
::
print("  matrix row i: d/du [j = i] + per window d/dux w1_j / h"
      + " + d/duxx w2_j / h^2");
print("");

print("Run settings");
if loaded:
    print("  read from      " + run_file);
else:
    print("  no settings file - wrote " + run_file + " with the defaults");
::
print("  scheme order   " + str(order));
print("  grid points    " + str(count) + "   (h = "
      + fmt_fixed(1. / float(count - 1), 5) + ")");
print("  interface      xm = " + str(join_x) + " at node " + str(join));
print("  kl, kr         " + str(settings[1]) + ", " + str(settings[2]));
print("  flux j0        " + str(settings[3]));
print("  c1, c2, wm     " + str(settings[4]) + ", " + str(settings[5]) + ", "
      + str(settings[6]));
var fits: string = "no";
if fdm_sided_fits(join, count, order, fs_minus)
        and fdm_sided_fits(join, count, order, fs_plus):
    fits = "yes";
::
print("  both windows   " + fits + "   (a one-sided window fits each side"
      + " of xm)");
print("  linear solver  GMRES, restart = the full system");
print("");

var state: matrix[float, count, span];
var slope_slid: matrix[float];
var curve_slid: matrix[float];
var slope_back: matrix[float];
var curve_back: matrix[float];
var slope_fwd: matrix[float];
var curve_fwd: matrix[float];
var slope_near_back: matrix[float];
var curve_near_back: matrix[float];
var slope_near_fwd: matrix[float];
var curve_near_fwd: matrix[float];
var res: matrix[float, count, span];
var ju: dynarray[float, count, span, span];
var jdu: dynarray[float, count, fdm_channels, span, span];
var jd2u: dynarray[float, count, fdm_channels, span, span];
var sides: matrix[fdm_side, count, fdm_channels];

# Five derivative passes, one per window family the problem uses. The bulk
# reads the slid pass, the two nodes beside the join the near passes, and the
# interface node the fully one-sided two.
let ok_slid: bool = fdm_derivatives_system(order, fs_slid, grid, state,
                                           ref slope_slid, ref curve_slid);
let ok_back: bool = fdm_derivatives_system(order, fs_minus, grid, state,
                                           ref slope_back, ref curve_back);
let ok_fwd: bool = fdm_derivatives_system(order, fs_plus, grid, state,
                                          ref slope_fwd, ref curve_fwd);
let ok_near_back: bool = fdm_derivatives_system(order, fs_minus_near, grid,
                                                state, ref slope_near_back,
                                                ref curve_near_back);
let ok_near_fwd: bool = fdm_derivatives_system(order, fs_plus_near, grid,
                                               state, ref slope_near_fwd,
                                               ref curve_near_fwd);
let cleared: bool = fdm_clear_system(ref res, ref ju, ref jdu, ref jd2u,
                                     ref sides);

# The fill loop. Each point is asked which equation it carries and which window
# its derivatives come from - a {predicate, equations} rule, with the window now
# part of the answer.
for i in range(count):

    # THE INTERFACE NODE. Channel A reads the backward window, channel B the
    # forward one, and the residual mentions both.
    if i == join:
        var r: vector[float, span] =
            if_res(state[i,0], state[i,1],
                   slope_back[i,0], slope_back[i,1],
                   curve_back[i,0], curve_back[i,1],
                   slope_fwd[i,0], slope_fwd[i,1],
                   curve_fwd[i,0], curve_fwd[i,1],
                   settings[1], settings[2], settings[4], settings[5],
                   settings[6]);
        var bv: matrix[float, span, span] =
            if_ju(state[i,0], state[i,1],
                  slope_back[i,0], slope_back[i,1],
                  curve_back[i,0], curve_back[i,1],
                  slope_fwd[i,0], slope_fwd[i,1],
                  curve_fwd[i,0], curve_fwd[i,1],
                  settings[1], settings[2], settings[4], settings[5],
                  settings[6]);
        var bm1: matrix[float, span, span] =
            if_jdm(state[i,0], state[i,1],
                   slope_back[i,0], slope_back[i,1],
                   curve_back[i,0], curve_back[i,1],
                   slope_fwd[i,0], slope_fwd[i,1],
                   curve_fwd[i,0], curve_fwd[i,1],
                   settings[1], settings[2], settings[4], settings[5],
                   settings[6]);
        var bm2: matrix[float, span, span] =
            if_jd2m(state[i,0], state[i,1],
                    slope_back[i,0], slope_back[i,1],
                    curve_back[i,0], curve_back[i,1],
                    slope_fwd[i,0], slope_fwd[i,1],
                    curve_fwd[i,0], curve_fwd[i,1],
                    settings[1], settings[2], settings[4], settings[5],
                    settings[6]);
        var bp1: matrix[float, span, span] =
            if_jdp(state[i,0], state[i,1],
                   slope_back[i,0], slope_back[i,1],
                   curve_back[i,0], curve_back[i,1],
                   slope_fwd[i,0], slope_fwd[i,1],
                   curve_fwd[i,0], curve_fwd[i,1],
                   settings[1], settings[2], settings[4], settings[5],
                   settings[6]);
        var bp2: matrix[float, span, span] =
            if_jd2p(state[i,0], state[i,1],
                    slope_back[i,0], slope_back[i,1],
                    curve_back[i,0], curve_back[i,1],
                    slope_fwd[i,0], slope_fwd[i,1],
                    curve_fwd[i,0], curve_fwd[i,1],
                    settings[1], settings[2], settings[4], settings[5],
                    settings[6]);
        let sp: bool = fdm_set_point(i, r, bv, ref res, ref ju);
        let ca: bool = fdm_set_channel(i, fdm_channel_a, fs_minus, bm1, bm2,
                                       ref jdu, ref jd2u, ref sides);
        let cb: bool = fdm_set_channel(i, fdm_channel_b, fs_plus, bp1, bp2,
                                       ref jdu, ref jd2u, ref sides);
    ::

    # x = 0. The prescribed flux, in the forward expansion. At point 0 the slid
    # window IS the forward one, so naming fs_plus here changes nothing - it
    # says what the equation means rather than relying on where the point sits.
    if i == 0:
        var r: vector[float, span] =
            left_res(state[i,0], state[i,1], slope_fwd[i,0], slope_fwd[i,1],
                     curve_fwd[i,0], curve_fwd[i,1], settings[1], settings[3]);
        var bv: matrix[float, span, span] =
            left_ju(state[i,0], state[i,1], slope_fwd[i,0], slope_fwd[i,1],
                    curve_fwd[i,0], curve_fwd[i,1], settings[1], settings[3]);
        var b1: matrix[float, span, span] =
            left_jdu(state[i,0], state[i,1], slope_fwd[i,0], slope_fwd[i,1],
                     curve_fwd[i,0], curve_fwd[i,1], settings[1], settings[3]);
        var b2: matrix[float, span, span] =
            left_jd2u(state[i,0], state[i,1], slope_fwd[i,0], slope_fwd[i,1],
                      curve_fwd[i,0], curve_fwd[i,1], settings[1],
                      settings[3]);
        let sp: bool = fdm_set_point(i, r, bv, ref res, ref ju);
        let ca: bool = fdm_set_channel(i, fdm_channel_a, fs_plus, b1, b2,
                                       ref jdu, ref jd2u, ref sides);
    ::

    # x = 1. u is held, and w does not exist: its row is the trivial equation
    # w = 0, written here as the second entry of the residual and written by
    # `fdm_absent` in the region below. They are the same row.
    if i == count - 1:
        var r: vector[float, span] =
            right_res(state[i,0], state[i,1], slope_slid[i,0], slope_slid[i,1],
                      curve_slid[i,0], curve_slid[i,1]);
        var bv: matrix[float, span, span] =
            right_ju(state[i,0], state[i,1], slope_slid[i,0], slope_slid[i,1],
                     curve_slid[i,0], curve_slid[i,1]);
        var b1: matrix[float, span, span] =
            right_jdu(state[i,0], state[i,1], slope_slid[i,0], slope_slid[i,1],
                      curve_slid[i,0], curve_slid[i,1]);
        var b2: matrix[float, span, span] =
            right_jd2u(state[i,0], state[i,1], slope_slid[i,0],
                       slope_slid[i,1], curve_slid[i,0], curve_slid[i,1]);
        let sp: bool = fdm_set_point(i, r, bv, ref res, ref ju);
        let ca: bool = fdm_set_channel(i, fdm_channel_a, fs_slid, b1, b2,
                                       ref jdu, ref jd2u, ref sides);
    ::

    # INSIDE A LAYER. One equation for both layers, but not always the same
    # window: a centred window that would straddle the join fits a polynomial
    # across a kink and loses the order of accuracy the scheme promises, so a
    # node close to the join takes the near window on its own side, which ends
    # on (or starts at) the interface node.
    if (i > 0) and (i < count - 1) and (i != join):
        var side: fdm_side = fs_slid;
        let start: int = fdm_window_start(i, count, stencil_width);
        if (i < join) and (i + start + stencil_width - 1 > join):
            side = fs_minus_near;
        ::
        if (i > join) and (i + start < join):
            side = fs_plus_near;
        ::
        var f0: float = slope_slid[i,0];
        var f1: float = slope_slid[i,1];
        var g0: float = curve_slid[i,0];
        var g1: float = curve_slid[i,1];
        if side == fs_minus_near:
            f0 = slope_near_back[i,0]; f1 = slope_near_back[i,1];
            g0 = curve_near_back[i,0]; g1 = curve_near_back[i,1];
        ::
        if side == fs_plus_near:
            f0 = slope_near_fwd[i,0]; f1 = slope_near_fwd[i,1];
            g0 = curve_near_fwd[i,0]; g1 = curve_near_fwd[i,1];
        ::
        var r: vector[float, span] =
            bulk_res(state[i,0], state[i,1], f0, f1, g0, g1);
        var bv: matrix[float, span, span] =
            bulk_ju(state[i,0], state[i,1], f0, f1, g0, g1);
        var b1: matrix[float, span, span] =
            bulk_jdu(state[i,0], state[i,1], f0, f1, g0, g1);
        var b2: matrix[float, span, span] =
            bulk_jd2u(state[i,0], state[i,1], f0, f1, g0, g1);
        let sp: bool = fdm_set_point(i, r, bv, ref res, ref ju);
        let ca: bool = fdm_set_channel(i, fdm_channel_a, side, b1, b2,
                                       ref jdu, ref jd2u, ref sides);

        # Past the join the state quantity does not exist. Its row becomes the
        # trivial equation w = 0, which keeps the matrix square and costs one
        # diagonal entry - and the fill loop says what it means.
        if i > join:
            let gone: bool = fdm_absent(i, 1, state[i,1], ref res, ref ju,
                                        ref jdu, ref jd2u);
        ::
    ::
::

# The problem is linear, so one step lands on the answer.
let report: fdm_report = fdm_step_system(order, grid, res, ju, jdu, jd2u,
                                         sides, ref state, ctl);

let slope_left: float = settings[3] / settings[1];
let reduced: float = settings[2] / (1. - join_x);
let join_u: float = (reduced - settings[3] + settings[5]*settings[6])
                  / (reduced - settings[4]);
let slope_right: float = (1. - join_u) / (1. - join_x);
let left_u0: float = join_u - slope_left*join_x;

var want_u: vector[float, count];
var want_w: vector[float, count];
var worst_u: float = 0.;
var worst_w: float = 0.;
for i in range(count):
    want_u[i] = exact_u(grid[i], join_x, join_u, left_u0, slope_left,
                        slope_right);
    want_w[i] = exact_w(grid[i], join_x, settings[6]);
    worst_u = max(worst_u, abs(state[i,0] - want_u[i]));
    worst_w = max(worst_w, abs(state[i,1] - want_w[i]));
::

# THE FLUX JUMP, MEASURED. The two one-sided derivatives at the join are taken
# again from the SOLVED field, through the same two windows the interface row
# was assembled from, so the computed column is what the discrete solution
# actually carries across xm - not the formula it was checked against.
var solved_slope_back: matrix[float];
var solved_curve_back: matrix[float];
var solved_slope_fwd: matrix[float];
var solved_curve_fwd: matrix[float];
let ok_back_solved: bool = fdm_derivatives_system(order, fs_minus, grid, state,
                                                  ref solved_slope_back,
                                                  ref solved_curve_back);
let ok_fwd_solved: bool = fdm_derivatives_system(order, fs_plus, grid, state,
                                                 ref solved_slope_fwd,
                                                 ref solved_curve_fwd);
let flux_in: float = settings[1]*solved_slope_back[join,0];
let flux_out: float = settings[2]*solved_slope_fwd[join,0];
let source_at: float = settings[4]*state[join,0] + settings[5]*state[join,1];
let exact_in: float = settings[1]*slope_left;
let exact_out: float = settings[2]*slope_right;
let exact_source: float = settings[4]*join_u + settings[5]*settings[6];

if report.status == ns_success:
    print("Solution  (one linear solve)");
else:
    print("Solution  (the linear solve FAILED)");
::
print("  " + fmt_right("x", 8) + fmt_right("u", 11) + fmt_right("u exact", 11)
      + fmt_right("error", 10) + fmt_right("w", 9) + fmt_right("w exact", 9)
      + fmt_right("error", 10));
print("  " + fmt_repeat("-", 68));
for sample in range(5):
    let i: int = sample * ((count - 1) // 4);
    print("  " + fmt_right(fmt_fixed(grid[i], 4), 8)
          + fmt_right(fmt_fixed(state[i,0], 6), 11)
          + fmt_right(fmt_fixed(want_u[i], 6), 11)
          + fmt_right(fmt_sci(state[i,0] - want_u[i], 1), 10)
          + fmt_right(fmt_fixed(state[i,1], 4), 9)
          + fmt_right(fmt_fixed(want_w[i], 4), 9)
          + fmt_right(fmt_sci(state[i,1] - want_w[i], 1), 10));
::
print("  largest |error| over the grid:  u " + fmt_sci(worst_u, 3)
      + ",  w " + fmt_sci(worst_w, 3));
print("");
print("  " + fmt_left("at the interface xm = " + str(join_x), 42)
      + fmt_right("computed", 14) + fmt_right("exact", 14));
print("  " + fmt_left("kl u'(xm-)   flux in from the left", 42)
      + fmt_right(fmt_fixed(flux_in, 8), 14)
      + fmt_right(fmt_fixed(exact_in, 8), 14));
print("  " + fmt_left("kr u'(xm+)   flux out to the right", 42)
      + fmt_right(fmt_fixed(flux_out, 8), 14)
      + fmt_right(fmt_fixed(exact_out, 8), 14));
print("  " + fmt_left("difference   the flux jump", 42)
      + fmt_right(fmt_fixed(flux_in - flux_out, 8), 14)
      + fmt_right(fmt_fixed(exact_in - exact_out, 8), 14));
print("  " + fmt_left("c1 u + c2 w  the interface source", 42)
      + fmt_right(fmt_fixed(source_at, 8), 14)
      + fmt_right(fmt_fixed(exact_source, 8), 14));

# THE SOLUTION FILE. A second command-line argument names a file to write both
# fields into, one row per grid point, the absent field included so the rows all
# have the same width. BUCHAR text files carry numbers only - there is no door
# from a `string` to a file - so the program cannot put a header line in it. The
# columns are named on standard output instead, which is what the checker
# captures beside the file.
if argc() >= 2:
    var solution: matrix[float, count, 5];
    for i in range(count):
        solution[i, 0] = grid[i];
        solution[i, 1] = state[i, 0];
        solution[i, 2] = want_u[i];
        solution[i, 3] = state[i, 1];
        solution[i, 4] = want_w[i];
    ::
    let written := savetxt(argv(2), solution, "whitespace", 12);
    print("");
    print("Files");
    if written == io_success:
        print("  " + fmt_left(argv(2), 50) + "x, u, u exact, w, w exact");
    else:
        print("  could not write " + argv(2));
    ::
::

# THE FIGURES, named from the prefix in the third argument. The computed fields
# are drawn with a marker at each grid point, because those are the only places
# they exist; the exact ones are dashed lines through their breakpoints, which
# is all a piecewise-linear function needs, so the kink at xm is drawn exactly.
# w is drawn on its own layer only: past the join it is not a field, and the
# zeros the solver carries there are the rows that keep the matrix square.
if argc() >= 3:
    let stem: string = argv(3);
    let active: int = join + 1;
    var gw: vector[float, active];
    var sw: vector[float, active];
    for i in range(active):
        gw[i] = grid[i];
        sw[i] = state[i,1];
    ::
    var su: vector[float, count];
    for i in range(count):
        su[i] = state[i,0];
    ::
    var xu: vector[float, 3] = [0., join_x, 1.];
    var yu: vector[float, 3] = [left_u0, join_u, 1.];
    var xw: vector[float, 2] = [0., join_x];
    var yw: vector[float, 2] = [0., settings[6]];

    # A fixed range over every value drawn, with headroom above for the label
    # of the interface line and for the legend in the top right corner - the
    # line itself must not stretch the range.
    var lo: float = 0.;
    var hi: float = 0.;
    for i in range(count):
        lo = min(lo, min(state[i,0], want_u[i]));
        hi = max(hi, max(state[i,0], want_u[i]));
        lo = min(lo, min(state[i,1], want_w[i]));
        hi = max(hi, max(state[i,1], want_w[i]));
    ::
    let pad: float = 0.06 * (hi - lo);

    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "u'' = 0,  w'' = 0,  two layers joined at xm = " + str(join_x)
                + ":  kl = " + str(settings[1]) + ",  kr = " + str(settings[2]),
        xlabel = "x", ylabel = "u(x),  w(x)", xmin = 0., xmax = 1.,
        ymin = lo - pad, ymax = hi + 8. * pad,
        copyright = figure_copyright, licence = figure_licence));
    plot_epilog_line(ref p, join_x, lo - pad, join_x, hi + 1.2 * pad,
                     "#999999", 1.);
    plot_epilog_text(ref p, join_x, hi + 2. * pad,
                     "interface xm = " + str(join_x), "#555555", 12.);
    plot_add(ref p, grid, su,
             curve_style(colour = "#3b6ea5", width = 1.5, marker = 3.5),
             "u computed, " + str(count) + " points");
    plot_add(ref p, xu, yu,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
             "u exact");
    plot_add(ref p, gw, sw,
             curve_style(colour = "#2e8b57", width = 1.5, marker = 3.5),
             "w computed, on [0, xm]");
    plot_add(ref p, xw, yw,
             curve_style(colour = "#cc6600", width = 1.5, dash = "7,4"),
             "w exact");
    let s1: canvas_status = plot_write_svg(p, stem + ".solution.svg");

    # The errors, on a scale of their own: at rounding level they would be
    # invisible on the solution's. They are drawn in units of the power of ten
    # below the largest, because a tick label carries at most six decimals and
    # would read 0 at every tick of a 1e-12 axis.
    var biggest: float = 0.;
    for i in range(count):
        biggest = max(biggest, abs(state[i,0] - want_u[i]));
        biggest = max(biggest, abs(state[i,1] - want_w[i]));
    ::
    var err_unit: float = 1.;
    if biggest > 0.:
        err_unit = 10. ^ floor(log10(biggest));
    ::
    var eu: vector[float, count];
    var ew: vector[float, active];
    var elo: float = 0.;
    var ehi: float = 0.;
    for i in range(count):
        eu[i] = (state[i,0] - want_u[i]) / err_unit;
        elo = min(elo, eu[i]);
        ehi = max(ehi, eu[i]);
    ::
    for i in range(active):
        ew[i] = (state[i,1] - want_w[i]) / err_unit;
        elo = min(elo, ew[i]);
        ehi = max(ehi, ew[i]);
    ::
    let espan: float = ehi - elo;
    var q: plot = plot_new(plot_options(
        width = 720., height = 340.,
        title = "pointwise error, computed - exact",
        xlabel = "x", ylabel = "error / " + fmt_sci(err_unit, 0),
        xmin = 0., xmax = 1.,
        ymin = elo - 0.08 * espan, ymax = ehi + 0.45 * espan,
        copyright = figure_copyright, licence = figure_licence));
    plot_epilog_line(ref q, join_x, elo - 0.08 * espan, join_x,
                     ehi + 0.45 * espan, "#999999", 1.);
    plot_add(ref q, grid, eu,
             curve_style(colour = "#3b6ea5", width = 1.2, marker = 3.),
             "u");
    plot_add(ref q, gw, ew,
             curve_style(colour = "#2e8b57", width = 1.2, marker = 3.),
             "w, on [0, xm]");
    let s2: canvas_status = plot_write_svg(q, stem + ".error.svg");

    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".solution.svg", 50)
              + "u and w against exact");
        print("  " + fmt_left(stem + ".error.svg", 50)
              + "the pointwise errors");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 04 - an internal interface between two layers by finite differences
#   ========================================================================
#
#   The problem  (ux = u', uxx = u'';  uxm, uxp = u'(xm-), u'(xm+))
#     u lives on [0, 1], w on [0, xm] only; each row is {u eq., w eq.} = 0
#     bulk       {uxx, wxx}              both fields harmonic
#     x = 0      {kl * ux - j0, w}       flux in; w = 0
#     x = 1      {u - 1, w}              u = 1; w absent
#     x = xm     {kl * uxm - kr * uxp - c1 * u - c2 * w, w - wm}
#                                        the flux jump; w = wm
#     exact      u linear in each layer, kinked at xm;  w = wm x / xm
#
#   What the compiler derived  (blocks: rows the equations, columns u, w)
#     bulk d/duxx {{1, 0}, {0, 1}}                          u'' stencil, each field
#     x=0 d/dux   {{kl, 0}, {0, 0}}                         forward u' window
#     xm d/du     {{-c1, -c2}, {0, 1}}                      couples u and w at xm
#     xm d/duxm   {{kl, 0}, {0, 0}}                         the backward window
#     xm d/duxp   {{-kr, 0}, {0, 0}}                        the forward window
#     h^2 u''     {-1 / 12, 4 / 3, -5 / 2, 4 / 3, -1 / 12}  centred, offsets -2..2
#     h u'(xm-)   {1 / 4, -4 / 3, 3, -4, 25 / 12}           fully backward, -4..0
#     h u'(xm+)   {-25 / 12, 4, -3, 4 / 3, -1 / 4}          fully forward, 0..4
#     matrix row i: d/du [j = i] + per window d/dux w1_j / h + d/duxx w2_j / h^2
#
#   Run settings
#     no settings file - wrote fdm_run.txt with the defaults
#     scheme order   4
#     grid points    41   (h = 0.02500)
#     interface      xm = 0.5 at node 20
#     kl, kr         1, 3
#     flux j0        2
#     c1, c2, wm     0.5, 0.25, 1.2
#     both windows   yes   (a one-sided window fits each side of xm)
#     linear solver  GMRES, restart = the full system
#
#   Solution  (one linear solve)
#            x          u    u exact     error        w  w exact     error
#     --------------------------------------------------------------------
#       0.0000  -0.218182  -0.218182   4.9e-14   0.0000   0.0000   0.0e+00
#       0.2500   0.281818   0.281818  -3.8e-14   0.6000   0.6000  -1.1e-14
#       0.5000   0.781818   0.781818  -1.1e-13   1.2000   1.2000   0.0e+00
#       0.7500   0.890909   0.890909  -7.3e-14   0.0000   0.0000   0.0e+00
#       1.0000   1.000000   1.000000   0.0e+00   0.0000   0.0000   0.0e+00
#     largest |error| over the grid:  u 1.114e-13,  w 1.876e-14
#
#     at the interface xm = 0.5                       computed         exact
#     kl u'(xm-)   flux in from the left            2.00000000    2.00000000
#     kr u'(xm+)   flux out to the right            1.30909091    1.30909091
#     difference   the flux jump                    0.69090909    0.69090909
#     c1 u + c2 w  the interface source             0.69090909    0.69090909
#
# READ THE FLUX TABLE. 2 goes in from the left, 1.30909 leaves to the right,
# and the difference 0.690909 is exactly c1 u(xm) + c2 wm. The computed column
# is measured from the solved field through the two one-sided windows, so the
# matching condition is seen to hold in the discrete solution itself, to the
# accuracy of the linear solve - which is what the error line reports: about
# 1e-13 against an exact solution that is piecewise linear, and so is
# reproduced exactly by the stencil. Nothing here is approximated except the
# linear solve. The endpoints are not even that: a Dirichlet row is solved
# exactly rather than by GMRES, so the error at x = 1 is 0.
#
# WHY THE ERROR IS NOT 1e-16. The solve stops at a relative residual of 1.e-10
# and the assembled matrix carries entries of order 1/h^2, so 1e-13 is the level
# that buys. Tighten `tolerance` and it falls; tighten it past the attainable
# level and GMRES reports ns_iteration_limit instead, because the residual can
# never get there.
#
# THINGS WORTH TRYING. Set `scheme_order` to 2 in config.bu: the answer is the
# same, because a piecewise-linear solution is exact for both stencils. Then, at
# order 4, delete the two lines in the fill loop that choose the near window
# beside the join, so every bulk node uses its centred window. The error jumps to
# 0.18 - a five-point window straddling the join fits a polynomial across the
# kink, and no amount of refinement repairs it. That is the whole argument for
# making the window a per-point choice.
#
# Raise c1 towards kr/(1 - xm) - here 6 - and the interface condition stops
# determining u(xm): the denominator in the exact solution above goes to zero,
# and the matrix becomes singular as it does.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds, one per row: the grid points - odd, so that a node
lands on the interface - the left and right conductivities, the flux at
`x = 0`, the two interface coefficients, and the value `w` takes where its layer
ends. The second argument names the solution table, the third the prefix the
figures are named from. With no arguments the program reads `fdm_run.txt`,
writing it with the defaults first if it is not there. The baseline run prints:

```text
Example 04 - an internal interface between two layers by finite differences
========================================================================

The problem  (ux = u', uxx = u'';  uxm, uxp = u'(xm-), u'(xm+))
  u lives on [0, 1], w on [0, xm] only; each row is {u eq., w eq.} = 0
  bulk       {uxx, wxx}              both fields harmonic
  x = 0      {kl * ux - j0, w}       flux in; w = 0
  x = 1      {u - 1, w}              u = 1; w absent
  x = xm     {kl * uxm - kr * uxp - c1 * u - c2 * w, w - wm}
                                     the flux jump; w = wm
  exact      u linear in each layer, kinked at xm;  w = wm x / xm

What the compiler derived  (blocks: rows the equations, columns u, w)
  bulk d/duxx {{1, 0}, {0, 1}}                          u'' stencil, each field
  x=0 d/dux   {{kl, 0}, {0, 0}}                         forward u' window
  xm d/du     {{-c1, -c2}, {0, 1}}                      couples u and w at xm
  xm d/duxm   {{kl, 0}, {0, 0}}                         the backward window
  xm d/duxp   {{-kr, 0}, {0, 0}}                        the forward window
  h^2 u''     {-1 / 12, 4 / 3, -5 / 2, 4 / 3, -1 / 12}  centred, offsets -2..2
  h u'(xm-)   {1 / 4, -4 / 3, 3, -4, 25 / 12}           fully backward, -4..0
  h u'(xm+)   {-25 / 12, 4, -3, 4 / 3, -1 / 4}          fully forward, 0..4
  matrix row i: d/du [j = i] + per window d/dux w1_j / h + d/duxx w2_j / h^2

Run settings
  read from      configs/config_001_baseline.txt
  scheme order   4
  grid points    41   (h = 0.02500)
  interface      xm = 0.5 at node 20
  kl, kr         1, 3
  flux j0        2
  c1, c2, wm     0.5, 0.25, 1.2
  both windows   yes   (a one-sided window fits each side of xm)
  linear solver  GMRES, restart = the full system

Solution  (one linear solve)
         x          u    u exact     error        w  w exact     error
  --------------------------------------------------------------------
    0.0000  -0.218182  -0.218182   4.9e-14   0.0000   0.0000   0.0e+00
    0.2500   0.281818   0.281818  -3.8e-14   0.6000   0.6000  -1.1e-14
    0.5000   0.781818   0.781818  -1.1e-13   1.2000   1.2000   0.0e+00
    0.7500   0.890909   0.890909  -7.3e-14   0.0000   0.0000   0.0e+00
    1.0000   1.000000   1.000000   0.0e+00   0.0000   0.0000   0.0e+00
  largest |error| over the grid:  u 1.114e-13,  w 1.876e-14

  at the interface xm = 0.5                       computed         exact
  kl u'(xm-)   flux in from the left            2.00000000    2.00000000
  kr u'(xm+)   flux out to the right            1.30909091    1.30909091
  difference   the flux jump                    0.69090909    0.69090909
  c1 u + c2 w  the interface source             0.69090909    0.69090909

Files
  results/config_001_baseline.solution.txt          x, u, u exact, w, w exact
  results/config_001_baseline.solution.svg          u and w against exact
  results/config_001_baseline.error.svg             the pointwise errors
```

Read the flux table. 2 goes in from the left, 1.30909 leaves to the right, and
the difference 0.690909 is exactly `c1 u(xm) + c2 wm`. The computed column is
measured from the solved field through the two one-sided windows, so the
matching condition holds in the discrete solution itself. The error, about
1e-13, is the linear solve's: a piecewise-linear solution is reproduced exactly
by the stencil, and the solve stops at a relative residual of 1e-10 on a matrix
with entries of order `1/h^2`.

## Results

![u across both layers, kinked at the interface, and w on the left layer only, against the exact solution.](../../../../../examples/buchar/pde/04_fdm_internal_interface/results/config_001_baseline.solution.svg)

*Figure 1.* u across both layers, kinked at the interface, and w on the left layer only, against the exact solution.

![The pointwise errors of u and w, at the linear solve's level.](../../../../../examples/buchar/pde/04_fdm_internal_interface/results/config_001_baseline.error.svg)

*Figure 2.* The pointwise errors of u and w, at the linear solve's level.

## The other runs

Equal conductivities and no interface source reduce the matching condition to
`u'(x-) = u'(x+)`, and the solution is a single straight line: the kink in the
baseline is the physics, not the discretisation.

![Matched materials and no interface source: one straight line across the join.](../../../../../examples/buchar/pde/04_fdm_internal_interface/results/config_002_matched_materials.solution.svg)

*Figure 3.* Matched materials and no interface source: one straight line across the join.

A twenty-to-one contrast drops the slope by exactly that factor across the join,
and it is still reproduced to the linear solve's level. With the conductivity
step removed and the state quantity turned up instead, the whole jump in flux
comes from `c2 w(xm)` - the term that makes the condition more than a flux
match, the one a ferroelectric or flexoelectric interface needs. Twice the grid
does not lower the error; it drifts up to 8.3e-13, because it was never the
stencil's error.

To see why the window choice matters, delete the two lines in the fill loop that
choose the near window beside the join, so every bulk node uses its centred
window. At fourth order the error jumps to 0.18: a five-point window straddling
the join fits a polynomial across the kink, and no refinement repairs it.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
