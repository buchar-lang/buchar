<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Two coupled fields by Newton's method

Two nonlinear equations, each pulling on the other's unknown, are solved
together by Newton iteration. The compiler supplies the whole Jacobian,
including the blocks that couple one field to the other, and quadratic
convergence in the printed table is the only observable proof that those
coupling blocks are exact.

## What it demonstrates

- `pde.fdm` on a system of fields, with `fdm_model_system` producing the
  residual and three blocks of partial derivatives nobody wrote.
- Several fields named by the caller: listings of the values, the first and the
  second derivatives take the place of the one-field placeholders.
- A Newton loop on the system, with every iterate of both fields drawn as
  figures and a film.
- A refinement study over three settings files.

## The problem

```text
u'' + a u v - 1 + fu(x) = 0              u(0) = u(1) = 0
v'' + b (u^2 + v^2) - 1 + fv(x) = 0      v(0) = v(1) = 0

exact u(x) = sin(pi x),   exact v(x) = x (1 - x)
```

The only difference from [the one-field Newton example](02_fdm_nonlinear_static_solver.md)
is the shape of the unknown: two values per grid point, two residuals, and
2 by 2 blocks of partial derivatives. The window, the stencil weights, the chain
rule and the sparse assembly are the same code; the one-field step is the system
step with one field.

## Where the coupling lives

The row for equation `a` at point `i` gains a column for every field `b` at every
node its window reaches:

```text
dR_a/du_b(j) = dR_a/du_b   (j the point itself)
             + dR_a/du'_b  w1_j / h
             + dR_a/du''_b w2_j / h^2
```

The off-diagonal entries of the first block are the coupling. Drop them and the
program still finds the same answer to the same accuracy - in fifteen iterations
instead of five, falling by a roughly constant factor each time instead of
squaring. That difference is the only thing in the output that separates an
exact Jacobian from a plausible one, which is why it is printed.

## The model and the program

```buchar
# The model, read while the program is compiled.
#
# THE PROBLEM. Two unknown fields on [0, 1], each with its own equation, and
# each equation depending on both fields:
#
#     u'' + a u v - 1 + fu(x) = 0
#     v'' + b (u^2 + v^2) - 1 + fv(x) = 0
#     u(0) = u(1) = v(0) = v(1) = 0
#
# fu and fv are manufactured from an exact pair that already satisfies the
# boundary conditions,
#
#     u = sin(pi x)        v = x (1 - x)
#
# so the printed error is the discretisation error and nothing else. Putting
# that pair back into the equations, with u'' = -pi^2 sin(pi x) and v'' = -2,
# gives the two sources below.
#
# NOTHING BELOW IS DIFFERENTIATED BY HAND. `fdm_model_system` takes the pair of
# residuals and produces three k by k blocks of partial derivatives, the
# OFF-DIAGONAL entries included - dR_u/dv is the `a u` that couples the two
# equations, and dR_v/du is the `2 b u`. Those are the entire content of
# "linearise the system", and they are what makes Newton converge quadratically
# rather than merely converge.
#
# TO TRY ANOTHER MODEL, replace the two operators below (and the sources, if
# the exact pair is to stay manufactured). The number of fields is set by the
# length of the listings, so a third equation is a third entry in each of them.

module config;

# 2 is the three-point window, 4 the five-point one. The stencil derived from
# this is compile-time work, so this value is too.
expr scheme_order = 2;

expr exact_u(x) = sin(pi*x);
expr exact_v(x) = x*(1. - x);

# The two sources are written in terms of U = u_exact(x) and V = v_exact(x), so
# the program can print them in the form they were manufactured in rather than
# with the sine and the quadratic expanded.
expr source_u(U, V, pa) = 1. + pi*pi*U - pa*U*V;
expr source_v(U, V, pb) = 3. - pb*(U*U + V*V);
expr src_u(x, pa) = source_u(exact_u(x), exact_v(x), pa);
expr src_v(x, pb) = source_v(exact_u(x), exact_v(x), pb);

# The unknowns, their first derivatives and their second derivatives, each as a
# listing of k entries. These take the place of the `uu`, `du` and `d2u`
# placeholder names the one-field surface uses: with several fields the caller
# names its own slots, and `@d[wrt = ...]` computes the variable rather than
# spelling it.
expr fields(u0, u1)      = {u0, u1};
expr first(q0, q1)       = {q0, q1};
expr second(s0, s1)      = {s0, s1};

# The two equations, as residuals that must vanish. Equation a is entry a. Each
# operator is kept apart from its source only so the program can print the
# equations with fu(x) and fv(x) as names.
expr operator_u(u0, u1, s0, pa) = s0 + pa*u0*u1 - 1.;
expr operator_v(u0, u1, s1, pb) = s1 + pb*(u0*u0 + u1*u1) - 1.;
expr pair(u0, u1, q0, q1, s0, s1, x, pa, pb) =
    {operator_u(u0, u1, s0, pa) + src_u(x, pa),
     operator_v(u0, u1, s1, pb) + src_v(x, pb)};

# Both ends hold both fields at this value.
expr boundary_value = 0.;
```

```buchar
# Two coupled fields solved together by damped Newton iteration, where the
# compiler supplies the whole Jacobian - the coupling blocks included.
#
#     u'' + a u v - 1 + fu(x) = 0        on [0, 1], u(0) = u(1) = 0
#     v'' + b (u^2 + v^2) - 1 + fv(x) = 0           v(0) = v(1) = 0
#
# Demonstrates: `pde.fdm` on a system, `fdm_model_system` producing four
# collections nobody wrote, and a Newton loop whose quadratic convergence is the
# observable proof that the off-diagonal blocks are exact.
#
# THE ONLY DIFFERENCE FROM EXAMPLE 02 is the shape of the unknown. There, one
# value per grid point and a table of four numbers; here, k values per point,
# k residuals, and three k by k blocks of partial derivatives. The window, the
# stencil weights, the chain rule and the sparse assembly are the same code -
# `fdm_step` is `fdm_step_system` with k = 1.
#
# WHERE THE COUPLING LIVES. The row for equation a at point i gains a column for
# every field b at every node its window reaches:
#
#     dR_a/du_b(j) = dR_a/du_b  (j is the point itself)
#                  + dR_a/du'_b  w1_j/h
#                  + dR_a/du''_b w2_j/h^2
#
# The first term is the k by k block `ju`, and its off-diagonal entries are the
# coupling. Set them to zero and this program still finds the same answer - in
# fifteen iterations instead of five, dropping by a roughly constant factor each
# time instead of squaring. That difference is the only thing in the output that
# separates an exact Jacobian from a plausible one, which is why it is printed.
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
# The third argument is a prefix the figures are named from: the iterates of
# each field (`<name>.iterations_u.svg`, `<name>.iterations_v.svg`), a film of
# both fields one frame per iterate (`<name>.film.html`), the error decrease
# (`<name>.convergence.svg`) and the speed of convergence (`<name>.rate.svg`).
# The checker keeps what the program wrote and what it printed under `results/`,
# which is part of the example and is tracked. So every answer below is there to
# read without building anything, and a re-run has to reproduce it byte for
# byte.
#
#     row 0   grid points
#     row 1   the parameter a          - couples v into the u equation
#     row 2   the parameter b          - couples u into the v equation
#     row 3   damping, 0 < d <= 1      - below 1 shortens every step
#     row 4   the Newton iteration cap
#     row 5   the convergence threshold on the mean relative step
#     row 6   the residual tolerance, 0 to disable the second test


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

# The residual pair and its three blocks of partial derivatives, produced from
# the residual pair alone. Four names for four results, bound as a group.
expr {model_res(u0, u1, q0, q1, s0, s1, x, pa, pb),
      model_ju(u0, u1, q0, q1, s0, s1, x, pa, pb),
      model_jdu(u0, u1, q0, q1, s0, s1, x, pa, pb),
      model_jd2u(u0, u1, q0, q1, s0, s1, x, pa, pb)} =
    fdm_model_system(pair(u0, u1, q0, q1, s0, s1, x, pa, pb),
                     fields(u0, u1), first(q0, q1), second(s0, s1));

# One line of the "derived" block: a name, the text the compiler rendered for
# it while compiling, and what it is for.
def derived(name: string, value: string, meaning: string) -> void:
    print("  " + fmt_left(name, 12) + fmt_left(value, 42) + meaning);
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

# Every `every`-th entry of a curve, the last one always included, so a dense
# grid is drawn with markers a reader can still tell apart.
def thinned(values: vector[float, 1], every: int) -> vector[float, 1]:
    let n: int = values.dimensions(0);
    var m: int = (n - 1) // every + 1;
    if (n - 1) % every != 0:
        m = m + 1;
    ::
    var kept: vector[float, m];
    for j in range(m):
        var i: int = j * every;
        if i > n - 1:
            i = n - 1;
        ::
        kept[j] = values[i];
    ::
    return kept;
::

# grid points, a, b, damping, iteration cap, step threshold, residual tolerance
var settings: vector[float, 7] = [81., 1.5, 0.75, 1.0, 20., 1.e-12, 1.e-10];
let run_file: string = fdm_settings_path("fdm_run.txt");
let loaded: bool = fdm_settings(run_file, ref settings);

# A settings file decides the vector's own length - `loadtxt` reports success
# and shrinks it - so a file written before row 6 existed leaves the default
# standing instead of trapping on an index that is not there.
var residual_tolerance: float = 1.e-10;
if settings.dimensions(0) >= 7:
    residual_tolerance = settings[6];
::
let count: int = int(settings[0]);
let width: int = 2;
var params: vector[float, 2] = [settings[1], settings[2]];
let max_steps: int = int(settings[4]);
let order: int = scheme_order;

let ctl: fdm_control = fdm_control(max_iterations=1, min_step=settings[5],
                                   damping=settings[3], tolerance=1.e-12,
                                   solver_iterations=20000,
                                   max_residual=residual_tolerance);

print("Example 03 - two coupled fields by Newton's method on a system");
print(fmt_repeat("=", 72));
print("");

# THE PROBLEM, AS THE COMPILER READ IT. Each right-hand side is `@text` of an
# `expr` in `config.bu`, rendered while compiling.
print("The problem  (ux = u', uxx = u'', and likewise for v)");
print("  " + @text(operator_u(u, v, uxx, a)) + " + fu(x) = 0,   0 < x < 1");
print("  " + @text(operator_v(u, v, vxx, b)) + " + fv(x) = 0");
print("  fu(x)      = " + @text(source_u(U, V, a))
      + ",   U, V = exact u(x), v(x)");
print("  fv(x)      = " + @text(source_v(U, V, b)));
print("  u(0)       = " + fmt_left(@text(boundary_value), 24) + "Dirichlet");
print("  u(1)       = " + fmt_left(@text(boundary_value), 24) + "Dirichlet");
print("  v(0)       = " + fmt_left(@text(boundary_value), 24) + "Dirichlet");
print("  v(1)       = " + fmt_left(@text(boundary_value), 24) + "Dirichlet");
print("  exact u(x) = " + fmt_left(@text(exact_u(x)), 24)
      + "the manufactured pair");
print("  exact v(x) = " + @text(exact_v(x)));
print("");

# WHAT THE COMPILER DERIVED. Each block is `@d` of the residual pair over one
# listing of slots, so it prints as a 2 by 2 matrix: row a is equation a, column
# b is field b. The off-diagonal entries of dR/dU are the coupling - `a u` pulls
# v into the u equation and `2 b u` pulls u into the v equation.
print("What the compiler derived  (U = {u, v}, R = {R_u, R_v})");
derived("dR/dU", @text(@d[wrt = fields(u, v)](
                     pair(u, v, ux, vx, uxx, vxx, x, a, b))),
        "off-diagonal: the coupling");
derived("dR/dUx", @text(@d[wrt = first(ux, vx)](
                      pair(u, v, ux, vx, uxx, vxx, x, a, b))),
        "no u' or v' in the model");
derived("dR/dUxx", @text(@d[wrt = second(uxx, vxx)](
                       pair(u, v, ux, vx, uxx, vxx, x, a, b))),
        "weights both u'' stencils");
derived("R(exact)", @text(@simplify(pair(exact_u(x), exact_v(x),
                                         @d[x](exact_u(x)), @d[x](exact_v(x)),
                                         @d[x:2](exact_u(x)),
                                         @d[x:2](exact_v(x)), x, a, b))),
        "fu, fv do manufacture u, v");
if order == 2:
    derived("h^2 u''", @text(fd_d2_3({-1., 0., 1.})), "centred, offsets -1..1");
else:
    derived("h^2 u''", @text(fd_d2_5({-2., -1., 0., 1., 2.})),
            "centred, offsets -2..2");
::
print("  Newton step:  J dU = -R,  2x2 block J_ij = dR/dU [j = i]"
      + " + dR/dUxx w2_j / h^2");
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
print("  fields         " + str(width) + "   (u and v, unknowns node-major)");
print("  parameters     a = " + str(params[0]) + ",  b = " + str(params[1]));
print("  damping        " + str(ctl.damping)
      + "   (1 is the full Newton step)");
print("  iteration cap  " + str(max_steps));
print("");

let grid: vector[float, 1] = fdm_grid(0., 1., count);

# The unknown is k values per point, and so are its two derivatives. The model
# is four collections: one residual per field, and three k by k blocks.
var state: matrix[float, count, width];
var slope: matrix[float, 1, 1];
var curvature: matrix[float, 1, 1];
var res: matrix[float, count, width];
var ju: dynarray[float, count, width, width];
var jdu: dynarray[float, count, fdm_channels, width, width];
var jd2u: dynarray[float, count, fdm_channels, width, width];
var sides: matrix[fdm_side, count, fdm_channels];

var exact_u_at: vector[float, count];
var exact_v_at: vector[float, count];
for i in range(count):
    exact_u_at[i] = sin(pi*grid[i]);
    exact_v_at[i] = grid[i]*(1. - grid[i]);
::

# EVERY ITERATE IS KEPT, one matrix per field. Row k is the field after k steps,
# row 0 the starting guess, so the figures can draw the iteration and the
# convergence study can measure each iterate against the last one once the loop
# is over. The error of an iterate is the larger of its two fields' errors.
var iterates_u: matrix[float, max_steps + 1, count];
var iterates_v: matrix[float, max_steps + 1, count];
var step_of: vector[float, max_steps + 1];
var residual_of: vector[float, max_steps + 1];
var error_of: vector[float, max_steps + 1];
for i in range(count):
    error_of[0] = max(error_of[0], max(abs(state[i,0] - exact_u_at[i]),
                                       abs(state[i,1] - exact_v_at[i])));
::

# Newton's method. Four statements: derivatives over the grid, clear the model,
# evaluate it point by point, take one step.
var taken: int = 0;
var converged: bool = false;
var failed: bool = false;
for iteration in range(max_steps):
    let ok: bool = fdm_derivatives_system(order, fs_slid, grid, state,
                                          ref slope, ref curvature);
    let cleared: bool = fdm_clear_system(ref res, ref ju, ref jdu, ref jd2u,
                                         ref sides);
    for i in range(count):
        var r: vector[float, width] =
            model_res(state[i,0], state[i,1], slope[i,0], slope[i,1],
                      curvature[i,0], curvature[i,1], grid[i],
                      params[0], params[1]);
        var block_u: matrix[float, width, width] =
            model_ju(state[i,0], state[i,1], slope[i,0], slope[i,1],
                     curvature[i,0], curvature[i,1], grid[i],
                     params[0], params[1]);
        var block_d1: matrix[float, width, width] =
            model_jdu(state[i,0], state[i,1], slope[i,0], slope[i,1],
                      curvature[i,0], curvature[i,1], grid[i],
                      params[0], params[1]);
        var block_d2: matrix[float, width, width] =
            model_jd2u(state[i,0], state[i,1], slope[i,0], slope[i,1],
                       curvature[i,0], curvature[i,1], grid[i],
                       params[0], params[1]);
        let set_point: bool = fdm_set_point(i, r, block_u, ref res, ref ju);
        let set_side: bool = fdm_set_channel(i, fdm_channel_a, fs_slid,
                                             block_d1, block_d2,
                                             ref jdu, ref jd2u, ref sides);
        # Both endpoints hold both fields at zero. A boundary condition is an
        # equation at one point, so it simply overwrites the row the bulk model
        # has just written there.
        if (i == 0) or (i == count - 1):
            for f in range(width):
                let fixed: bool = fdm_dirichlet_at(i, f, state[i, f],
                                                   boundary_value, ref res,
                                                   ref ju, ref jdu, ref jd2u);
            ::
        ::
    ::
    let report: fdm_report = fdm_step_system(order, grid, res, ju, jdu, jd2u,
                                             sides, ref state, ctl);
    if report.status != ns_success:
        failed = true;
        break;
    ::
    taken = iteration + 1;
    step_of[taken] = report.step_norm;
    residual_of[taken] = report.residual_rms;
    for i in range(count):
        iterates_u[taken, i] = state[i, 0];
        iterates_v[taken, i] = state[i, 1];
        error_of[taken] = max(error_of[taken],
                              max(abs(state[i,0] - exact_u_at[i]),
                                  abs(state[i,1] - exact_v_at[i])));
    ::
    # Both questions, as the coupled demos ask them: has the iteration stopped
    # moving, AND is the equation satisfied where it stopped. `residual_rms` is
    # over both fields, so this is the pair's answer and not u's alone.
    if fdm_step_converged(report, ctl):
        converged = true;
        break;
    ::
::

# THE SPEED OF CONVERGENCE. d_k = max |U_k - U_N| over both fields is the
# distance of iterate k from the last one, and if d_{k+1} ~ C d_k^p then
#
#     p_k = ln(d_{k+1} / d_k) / ln(d_k / d_{k-1})
#
# is the observed order: 2 for Newton with an exact Jacobian near the answer, 1
# for an iteration that only gains a constant factor per step - which is what
# dropping the coupling blocks would give. It is measured only while d is above
# rounding, since a ratio of two rounding errors is noise.
var distance: vector[float, max_steps + 1];
var rate: vector[float, max_steps + 1];
var rate_valid: vector[bool, max_steps + 1];
for k in range(taken + 1):
    for i in range(count):
        distance[k] = max(distance[k],
                          max(abs(iterates_u[k, i] - state[i, 0]),
                              abs(iterates_v[k, i] - state[i, 1])));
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
print("  residual and errors are over both fields; p_k is measured from");
print("  d_k = max |U_k - U_N|, and p -> 2 is quadratic");
print("");

var worst_u: float = 0.;
var worst_v: float = 0.;
for i in range(count):
    worst_u = max(worst_u, abs(state[i,0] - exact_u_at[i]));
    worst_v = max(worst_v, abs(state[i,1] - exact_v_at[i]));
::
print("Solution");
print("  " + fmt_right("x", 8) + fmt_right("u", 13)
      + fmt_right("exact u", 13) + fmt_right("v", 13)
      + fmt_right("exact v", 13));
print("  " + fmt_repeat("-", 60));
for sample in range(5):
    let i: int = sample * ((count - 1) // 4);
    print("  " + fmt_right(fmt_fixed(grid[i], 4), 8)
          + fmt_right(fmt_fixed(state[i,0], 8), 13)
          + fmt_right(fmt_fixed(exact_u_at[i], 8), 13)
          + fmt_right(fmt_fixed(state[i,1], 8), 13)
          + fmt_right(fmt_fixed(exact_v_at[i], 8), 13));
::
print("  largest |error| in u: " + fmt_sci(worst_u, 3));
print("  largest |error| in v: " + fmt_sci(worst_v, 3));

# THE SOLUTION FILE. A second command-line argument names a file to write both
# fields into, one row per grid point. `savetxt` writes one value type for
# the whole array, so the numeric block stays numeric and carries no header of
# its own; the columns are named on standard output instead, which is what the
# checker captures beside the file. A header row is available through a
# `textwriter`, whose columns may be text, at the cost of writing the block a
# row at a time.
if argc() >= 2:
    var solution: matrix[float, count, 5];
    for i in range(count):
        solution[i, 0] = grid[i];
        solution[i, 1] = state[i, 0];
        solution[i, 2] = sin(pi*grid[i]);
        solution[i, 3] = state[i, 1];
        solution[i, 4] = grid[i]*(1. - grid[i]);
    ::
    let written := savetxt(argv(2), solution, "whitespace", 12);
    print("");
    print("Files");
    if written == io_success:
        print("  " + fmt_left(argv(2), 54) + "x, u, exact u, v, exact v");
    else:
        print("  could not write " + argv(2));
    ::
::

# THE FIGURES, named from the prefix in the third argument. Iterates are drawn
# with markers at the grid points and the exact fields as dashed lines on a fine
# grid; a grid denser than 81 points is marked at every few points only, so the
# markers stay apart. The fixed y range of the film is taken over EVERY iterate
# of both fields, so the axes do not move while the iteration does.
if argc() >= 3:
    let stem: string = argv(3);
    let fine: int = 101;
    let xs: vector[float, 1] = fdm_grid(0., 1., fine);
    var ys_u: vector[float, fine];
    var ys_v: vector[float, fine];
    for i in range(fine):
        ys_u[i] = sin(pi*xs[i]);
        ys_v[i] = xs[i]*(1. - xs[i]);
    ::
    var every: int = 1;
    var marked: string = "";
    if count > 81:
        every = (count - 1 + 59) // 60;
        var nth: string = str(every) + "th";
        if every == 2:
            nth = "2nd";
        ::
        if every == 3:
            nth = "3rd";
        ::
        marked = "every " + nth + " of " + str(count) + " points";
    ::
    let gx: vector[float, 1] = thinned(grid, every);
    let params_text: string = "a = " + str(params[0]) + ",  b = "
                              + str(params[1]);

    # The iterates of each field in a figure of its own: up to seven, spaced
    # geometrically so a long damped run shows its approach and its end rather
    # than forty curves.
    var s_iter: vector[bool, 2];
    for field in range(2):
        var lo: float = 0.;
        var hi: float = 0.;
        for k in range(taken + 1):
            for i in range(count):
                var w: float = iterates_u[k, i];
                if field == 1:
                    w = iterates_v[k, i];
                ::
                lo = min(lo, w);
                hi = max(hi, w);
            ::
        ::
        var name: string = "u";
        var exact_colour: string = "#c0392b";
        if field == 1:
            name = "v";
            exact_colour = "#cc6600";
        ::
        let pad: float = 0.06 * (hi - lo);
        var xlabel: string = "x";
        if every > 1:
            xlabel = "x   (markers at " + marked + ")";
        ::
        var p: plot = plot_new(plot_options(
            width = 720., height = 440.,
            title = name + ": the Newton iterates,   " + params_text,
            xlabel = xlabel, ylabel = name + "(x)", xmin = 0., xmax = 1.,
            ymin = lo - pad, ymax = hi + pad,
            copyright = figure_copyright, licence = figure_licence));
        var last_drawn: int = 0;
        for j in range(7):
            var k: int = int(round(float(taken) ^ (float(j) / 6.)));
            if k > last_drawn:
                var row: vector[float, count];
                for i in range(count):
                    row[i] = iterates_u[k, i];
                    if field == 1:
                        row[i] = iterates_v[k, i];
                    ::
                ::
                var t: float = 1.;
                if taken > 1:
                    t = float(k - 1) / float(taken - 1);
                ::
                plot_add(ref p, gx, thinned(row, every),
                         curve_style(colour = ramp(t), width = 1.3,
                                     marker = 3.),
                         "iterate " + str(k));
                last_drawn = k;
            ::
        ::
        if field == 0:
            plot_add(ref p, xs, ys_u,
                     curve_style(colour = exact_colour, width = 1.5,
                                 dash = "7,4"),
                     "exact u");
        else:
            plot_add(ref p, xs, ys_v,
                     curve_style(colour = exact_colour, width = 1.5,
                                 dash = "7,4"),
                     "exact v");
        ::
        let written: canvas_status = plot_write_svg(p, stem + ".iterations_"
                                                    + name + ".svg");
        s_iter[field] = plot_ok(written);
    ::

    # The film: one frame per iterate, the starting guess included, both fields
    # in every frame.
    var film_lo: float = 0.;
    var film_hi: float = 1.;
    for k in range(taken + 1):
        for i in range(count):
            film_lo = min(film_lo, min(iterates_u[k, i], iterates_v[k, i]));
            film_hi = max(film_hi, max(iterates_u[k, i], iterates_v[k, i]));
        ::
    ::
    let film_pad: float = 0.06 * (film_hi - film_lo);
    var note: string = "";
    if every > 1:
        note = "  (" + marked + ")";
    ::
    var reel: film = film_new(plot_options(
        width = 720., height = 440.,
        title = "the coupled pair u, v per iterate,   " + params_text,
        xlabel = "x", ylabel = "u(x), v(x)", xmin = 0., xmax = 1.,
        ymin = film_lo - film_pad, ymax = film_hi + 3. * film_pad,
        copyright = figure_copyright, licence = figure_licence),
        film_options(interval_ms = 400));
    for k in range(taken + 1):
        var frame: plot = film_plot(reel);
        var row_u: vector[float, count];
        var row_v: vector[float, count];
        for i in range(count):
            row_u[i] = iterates_u[k, i];
            row_v[i] = iterates_v[k, i];
        ::
        plot_add(ref frame, gx, thinned(row_u, every),
                 curve_style(colour = "#3b6ea5", width = 1.5, marker = 3.5),
                 "computed u" + note);
        plot_add(ref frame, gx, thinned(row_v, every),
                 curve_style(colour = "#2e8b57", width = 1.5, marker = 3.5),
                 "computed v" + note);
        plot_add(ref frame, xs, ys_u,
                 curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
                 "exact u");
        plot_add(ref frame, xs, ys_v,
                 curve_style(colour = "#cc6600", width = 1.5, dash = "7,4"),
                 "exact v");
        var label: string = "starting guess";
        if k > 0:
            label = "iteration " + str(k) + ",  step "
                    + fmt_sci(step_of[k], 2);
        ::
        # Epilog text is centred on its point, which here is above the curves
        # in the headroom the film's range leaves for it.
        plot_epilog_text(ref frame, 0.5, film_hi + 1.8 * film_pad, label,
                         "#222222", 13.);
        let kept: bool = film_frame(ref reel, frame);
    ::
    let s2: canvas_status = film_write(reel, stem + ".film.html");

    # The error decrease, on a decade axis. The distance to the last iterate is
    # what Newton's rate is about; the error against the exact pair stops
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
        title = "convergence of the Newton iteration, both fields",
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
             "max |U_k - U_N|");
    plot_add(ref c, ks, ev,
             curve_style(colour = "#cc6600", width = 1.3, marker = 3.),
             "max |U_k - exact|");
    let s3: canvas_status = plot_write_svg(c, stem + ".convergence.svg");

    # THE SPEED OF CONVERGENCE, as a picture. Each point is one step, plotted as
    # the distance after it against the distance before it, on decade axes. An
    # iteration of order p puts its points on a line of slope p, so a Newton run
    # climbs a slope-2 line and one with the coupling dropped would lie along a
    # slope-1 line - the two guides drawn through the last point, where the rate
    # is asymptotic.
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
    # clipped to it rather than stretching it - and four decades higher, so the
    # first step, the largest, stays clear of the legend in the top corner.
    var o: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "speed of convergence:  d_k+1 against d_k,"
                + "  d_k = max |U_k - U_N|",
        xlabel = "d_k", ylabel = "d_k+1", logx = true, logy = true,
        xmin = x_lo / 10., xmax = x_hi * 10.,
        ymin = y_lo / 10., ymax = y_hi * 1.e4,
        copyright = figure_copyright, licence = figure_licence));
    if before.len > 0:
        let xl: float = bx[before.len - 1];
        let yl: float = ay[before.len - 1];
        let x0: float = x_lo / 10.;
        let x1: float = x_hi * 10.;
        var gx2: vector[float, 2] = [x0, x1];
        var g1: vector[float, 2] = [yl * x0 / xl, yl * x1 / xl];
        var g2: vector[float, 2] = [yl * (x0 / xl) ^ 2, yl * (x1 / xl) ^ 2];
        plot_add(ref o, gx2, g2,
                 curve_style(colour = "#999999", width = 1., dash = "3,3"),
                 "slope 2, quadratic");
        plot_add(ref o, gx2, g1,
                 curve_style(colour = "#bbbbbb", width = 1., dash = "1,3"),
                 "slope 1, linear");
    ::
    plot_add(ref o, bx, ay,
             curve_style(colour = "#3b6ea5", width = 1.3, marker = 4.),
             "Newton steps");
    let s4: canvas_status = plot_write_svg(o, stem + ".rate.svg");

    if s_iter[0] and s_iter[1] and film_ok(s2) and plot_ok(s3)
            and plot_ok(s4):
        print("  " + fmt_left(stem + ".iterations_u.svg", 54)
              + "the u iterates against exact");
        print("  " + fmt_left(stem + ".iterations_v.svg", 54)
              + "the v iterates against exact");
        print("  " + fmt_left(stem + ".film.html", 54)
              + "u and v, one frame per iterate");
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
#   Example 03 - two coupled fields by Newton's method on a system
#   ========================================================================
#
#   The problem  (ux = u', uxx = u'', and likewise for v)
#     uxx + a * u * v - 1 + fu(x) = 0,   0 < x < 1
#     vxx + b * (u * u + v * v) - 1 + fv(x) = 0
#     fu(x)      = 1 + pi * pi * U - a * U * V,   U, V = exact u(x), v(x)
#     fv(x)      = 3 - b * (U * U + V * V)
#     u(0)       = 0                       Dirichlet
#     u(1)       = 0                       Dirichlet
#     v(0)       = 0                       Dirichlet
#     v(1)       = 0                       Dirichlet
#     exact u(x) = sin(pi * x)             the manufactured pair
#     exact v(x) = x * (1 - x)
#
#   What the compiler derived  (U = {u, v}, R = {R_u, R_v})
#     dR/dU       {{a * v, a * u}, {2 * b * u, 2 * b * v}}  off-diagonal: the coupling
#     dR/dUx      {{0, 0}, {0, 0}}                          no u' or v' in the model
#     dR/dUxx     {{1, 0}, {0, 1}}                          weights both u'' stencils
#     R(exact)    {0, 0}                                    fu, fv do manufacture u, v
#     h^2 u''     {1, -2, 1}                                centred, offsets -1..1
#     Newton step:  J dU = -R,  2x2 block J_ij = dR/dU [j = i] + dR/dUxx w2_j / h^2
#
#   Run settings
#     no settings file - wrote fdm_run.txt with the defaults
#     scheme order   2
#     grid points    81   (h = 0.01250)
#     fields         2   (u and v, unknowns node-major)
#     parameters     a = 1.5,  b = 0.75
#     damping        1   (1 is the full Newton step)
#     iteration cap  20
#
#   Newton iteration
#        k  mean rel. step   residual rms    max error   order p
#     ----------------------------------------------------------
#        1       9.753e-01      4.875e+00     7.02e-02      1.91
#        2       1.369e-01      3.336e-01     4.27e-04      1.93
#        3       9.382e-04      2.381e-03     1.35e-04
#        4       5.513e-08      1.461e-07     1.35e-04
#        5       7.711e-17      3.457e-13     1.35e-04
#     converged in 5 iterations
#     residual and errors are over both fields; p_k is measured from
#     d_k = max |U_k - U_N|, and p -> 2 is quadratic
#
#   Solution
#            x            u      exact u            v      exact v
#     ------------------------------------------------------------
#       0.0000   0.00000000   0.00000000   0.00000000   0.00000000
#       0.2500   0.70720238   0.70710678   0.18751251   0.18750000
#       0.5000   1.00013547   1.00000000   0.25001845   0.25000000
#       0.7500   0.70720238   0.70710678   0.18751251   0.18750000
#       1.0000   0.00000000   0.00000000   0.00000000   0.00000000
#     largest |error| in u: 1.355e-04
#     largest |error| in v: 1.845e-05
#
# READ THE STEP AND ORDER COLUMNS. 0.98, then 1.4e-1, then 9.4e-4, then 5.5e-8,
# then 7.7e-17: each step norm is roughly the square of the one before, and the
# last is rounding, so p_k sits near 2. That is quadratic convergence, and with
# a COUPLED system it says something the one-field examples cannot: the
# off-diagonal blocks are right. A Jacobian carrying only its diagonal - dR_u/du
# and dR_v/dv, with dR_u/dv and dR_v/du dropped - reaches the same answer to the
# same accuracy in fifteen iterations, falling by a roughly constant factor each
# time instead of by its own square. Nothing else in the printed output would
# distinguish the two; the "derived" block prints the dR/dU whose off-diagonal
# entries make the difference.
#
# THE ERRORS are the discretisation error of the three-point scheme, since the
# manufactured sources make the exact pair solve the continuous problem. With
# h = 1/80, h^2 is 1.6e-4 and the u error is 1.4e-4; v is a quadratic, which the
# three-point second difference reproduces exactly, so its error is smaller by
# an order and comes from its coupling to u rather than from its own stencil.
#
# THINGS WORTH CHANGING IN THE SETTINGS FILE. Raise a to 20 and the two
# equations pull on each other much harder, so the first steps grow before they
# shrink; drop damping to 0.3 and it converges again, more slowly. Set the grid
# to 161 and both errors fall by four, which is the second order the scheme
# promises.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds, one per row: the grid points, the coupling parameters
`a` and `b`, the damping, the iteration cap, the threshold on the mean relative
step, and the residual tolerance. The second argument names the solution table,
the third the prefix the figures and the film are named from. With no arguments
the program reads `fdm_run.txt`, writing it with the defaults first if it is not
there. The baseline run prints:

```text
Example 03 - two coupled fields by Newton's method on a system
========================================================================

The problem  (ux = u', uxx = u'', and likewise for v)
  uxx + a * u * v - 1 + fu(x) = 0,   0 < x < 1
  vxx + b * (u * u + v * v) - 1 + fv(x) = 0
  fu(x)      = 1 + pi * pi * U - a * U * V,   U, V = exact u(x), v(x)
  fv(x)      = 3 - b * (U * U + V * V)
  u(0)       = 0                       Dirichlet
  u(1)       = 0                       Dirichlet
  v(0)       = 0                       Dirichlet
  v(1)       = 0                       Dirichlet
  exact u(x) = sin(pi * x)             the manufactured pair
  exact v(x) = x * (1 - x)

What the compiler derived  (U = {u, v}, R = {R_u, R_v})
  dR/dU       {{a * v, a * u}, {2 * b * u, 2 * b * v}}  off-diagonal: the coupling
  dR/dUx      {{0, 0}, {0, 0}}                          no u' or v' in the model
  dR/dUxx     {{1, 0}, {0, 1}}                          weights both u'' stencils
  R(exact)    {0, 0}                                    fu, fv do manufacture u, v
  h^2 u''     {1, -2, 1}                                centred, offsets -1..1
  Newton step:  J dU = -R,  2x2 block J_ij = dR/dU [j = i] + dR/dUxx w2_j / h^2

Run settings
  read from      configs/config_001_baseline.txt
  scheme order   2
  grid points    81   (h = 0.01250)
  fields         2   (u and v, unknowns node-major)
  parameters     a = 1.5,  b = 0.75
  damping        1   (1 is the full Newton step)
  iteration cap  20

Newton iteration
     k  mean rel. step   residual rms    max error   order p
  ----------------------------------------------------------
     1       9.753e-01      4.875e+00     7.02e-02      1.91
     2       1.369e-01      3.336e-01     4.27e-04      1.93
     3       9.382e-04      2.381e-03     1.35e-04
     4       5.513e-08      1.461e-07     1.35e-04
     5       7.711e-17      3.457e-13     1.35e-04
  converged in 5 iterations
  residual and errors are over both fields; p_k is measured from
  d_k = max |U_k - U_N|, and p -> 2 is quadratic

Solution
         x            u      exact u            v      exact v
  ------------------------------------------------------------
    0.0000   0.00000000   0.00000000   0.00000000   0.00000000
    0.2500   0.70720238   0.70710678   0.18751251   0.18750000
    0.5000   1.00013547   1.00000000   0.25001845   0.25000000
    0.7500   0.70720238   0.70710678   0.18751251   0.18750000
    1.0000   0.00000000   0.00000000   0.00000000   0.00000000
  largest |error| in u: 1.355e-04
  largest |error| in v: 1.845e-05

Files
  results/config_001_baseline.solution.txt              x, u, exact u, v, exact v
  results/config_001_baseline.iterations_u.svg          the u iterates against exact
  results/config_001_baseline.iterations_v.svg          the v iterates against exact
  results/config_001_baseline.film.html                 u and v, one frame per iterate
  results/config_001_baseline.convergence.svg           the error decrease
  results/config_001_baseline.rate.svg                  the speed of convergence
```

Read the step and order columns: 0.98, 1.4e-1, 9.4e-4, 5.5e-8, 7.7e-17. Each
step norm is roughly the square of the one before, so `p` sits near 2. With a
coupled system that says something the one-field examples cannot: the
off-diagonal blocks in `dR/dU` are right.

The errors are the discretisation error of the three-point scheme. With
`h = 1/80`, `h^2` is 1.6e-4 and the error in `u` is 1.4e-4. `v` is a quadratic,
which the three-point second difference reproduces exactly, so its error is an
order smaller and comes from its coupling to `u` rather than from its own
stencil.

## Results

![The iterates of u against sin(pi x), baseline run.](../../../../../examples/buchar/pde/03_fdm_coupled_fields/results/config_001_baseline.iterations_u.svg)

*Figure 1.* The iterates of u against sin(pi x), baseline run.

![The iterates of v against x (1 - x).](../../../../../examples/buchar/pde/03_fdm_coupled_fields/results/config_001_baseline.iterations_v.svg)

*Figure 2.* The iterates of v against x (1 - x).

![Each distance to the converged answer against the one before on decade axes: quadratic convergence on a coupled system.](../../../../../examples/buchar/pde/03_fdm_coupled_fields/results/config_001_baseline.rate.svg)

*Figure 3.* Each distance to the converged answer against the one before on decade axes: quadratic convergence on a coupled system.

*Figure 4.* Both fields as a film, one frame per iterate. [Open the page](../../../../../examples/buchar/pde/03_fdm_coupled_fields/results/config_001_baseline.film.html).

## Refinement and strong coupling

Three runs on 41, 81 and 161 points are a refinement study:

| Grid points | Largest error in u | Largest error in v |
| --- | --- | --- |
| 41 | 5.42e-4 | 7.39e-5 |
| 81 | 1.36e-4 | 1.85e-5 |
| 161 | 3.39e-5 | 4.61e-6 |

Both errors fall by four each time the spacing halves, the second order the
scheme promises.

With `a = 20` the `u` equation is pulled thirteen times harder by `v`. Newton
still converges, in seven steps, and the last three norms still fall by roughly
their own square. An approximate coupling term would degrade here first, and
nothing else in the output would say so.

![The error decrease with a = 20: seven steps, quadratic at the end.](../../../../../examples/buchar/pde/03_fdm_coupled_fields/results/config_004_strong_coupling.convergence.svg)

*Figure 5.* The error decrease with a = 20: seven steps, quadratic at the end.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
