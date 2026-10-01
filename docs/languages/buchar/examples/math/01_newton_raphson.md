<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Newton's method, one solver for two equations

Newton's method solves `f(x) = 0` by following tangents. This example writes the
solver once and hands it the function and its derivative as values, then uses it
on two unrelated equations: Newton's own cubic from *De analysi* (1669), and
`cos(x) = x`. The error column shows the method's defining property - near the
root, each error is about the square of the one before.

## What it demonstrates

- A function type, named once: `type float_fn = def(float) -> float;`.
- A `def` name used as a value: `newton(cubic, cubic_derivative, ...)` passes the
  two functions, not their results, and a function-typed `var` can be chosen at
  run time.
- A tuple return, and a `ref` list the solver records its iterates into.
- Quadratic convergence made visible: as a table of errors and measured orders,
  and as figures.

## The method

```text
x_next = x - f(x) / f'(x)

x^3 - 2x - 5 = 0    Newton started from 2 and reached 2.09455148
cos(x) = x          the Dottie number, 0.7390851332151607
```

With `e_k = |x_k - root|`, an iteration of order `p` has `e_k+1 ~ C e_k^p`, so
three consecutive errors measure `p`:

```text
p_k = log(e_k / e_k-1) / log(e_k-1 / e_k-2)
```

Newton's method with the exact derivative has `p = 2`. A derivative that is off
by a constant factor still converges, but with `p = 1`.

## The program

```buchar
# Newton's method, driven by the function and its derivative passed in as
# values - which is what lets one solver serve two unrelated equations.
#
# Demonstrates: a function type (`def(float) -> float`), a `def` name used as a
# value and a function-typed `var` chosen at run time, a tuple return, a `ref`
# list the solver records its iterates into, and quadratic convergence made
# visible - as a table of errors and observed orders, and as figures.
#
#     x_next = x - f(x) / f'(x)
#
# The first equation is Newton's own, from *De analysi* (1669):
#
#     x^3 - 2x - 5 = 0
#
# He solved it by hand starting from 2 and reached 2.09455148, which is the
# number every later account of the method repeats. Its root to sixteen digits
# is 2.0945514815423265, and the table below shows the error against that
# value shrinking by roughly its own square at every step: 9.5e-2, 5.4e-3,
# 1.7e-5, 1.6e-10, then nothing a double can still represent.
#
# WHY THE DERIVATIVE IS A PARAMETER. Newton's method needs two functions of the
# same shape, and BUCHAR has no closures, so the solver cannot capture them - it
# is handed them. `type float_fn = def(float) -> float;` names that shape once,
# and a plain `def` name is a value of it: `newton(cubic, cubic_derivative, ...)`
# passes the two functions, not their results. The second call solves
# cos(x) = x with the same `newton` and nothing else changed.
#
# WHAT THIS FILE DOES NOT DO. It does not check that the derivative supplied is
# the derivative of the function supplied; nothing can, short of the symbolic
# machinery `examples/buchar/symbolic/` uses (`07_newton_raphson_symbolic` is
# this file with `@d` writing f'). A wrong derivative does not make the method
# fail, it makes it converge linearly instead of quadratically, which is why the
# error column is worth printing - and `config_003_wrong_slope` below makes the
# derivative wrong on purpose so the difference can be seen.
#
# THE ORDER COLUMN. With e_k = |x_k - root|, an iteration of order p has
# e_k+1 ~ C e_k^p, so three consecutive errors measure p:
#
#     p_k = log(e_k / e_k-1) / log(e_k-1 / e_k-2)
#
# Newton with the exact derivative gives p = 2; a derivative that is off by a
# constant factor gives p = 1.
#
# THE FIGURES. Given a prefix as the third argument, the program draws the
# error decrease of both equations on a decade axis; the speed of convergence
# as e_k+1 against e_k on decade axes, where a slope-2 line is quadratic and a
# slope-1 line linear; and, for each equation, the tangents themselves - each
# step runs down the supplied slope from (x_k, f(x_k)) to the axis, which is
# what the formula above says in a picture.
#
# THE CONFIGS. `configs/` holds the run-time numbers - the two starting points
# and a scale on the derivative - one per row, each with its own explanation in
# `#` lines. `tests/examples/check_examples.py` runs the built executable once
# per config, from this directory, as
#
#     main.exe configs/<name>.txt results/<name>.solution.txt results/<name>
#
# `config_001_baseline` is the compiled-in defaults and reproduces the output
# below; `config_002_far_start` starts both equations far from their roots;
# `config_003_wrong_slope` scales both derivatives by 1.5.

import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

type float_fn = def(float) -> float;

def cubic(x: float) -> float:
    return x^3 - 2.0 * x - 5.0;
::

def cubic_derivative(x: float) -> float:
    return 3.0 * x^2 - 2.0;
::

def cosine_gap(x: float) -> float:
    return cos(x) - x;
::

def cosine_gap_derivative(x: float) -> float:
    return -sin(x) - 1.0;
::

# A DELIBERATELY WRONG DERIVATIVE. A top-level `var` has program lifetime, so a
# `def` may read it; that is how a run-time number reaches a function value
# without a closure. With the scale at 1 these are never used.
var slope_scale: float = 1.0;

def scaled_cubic_derivative(x: float) -> float:
    return slope_scale * cubic_derivative(x);
::

def scaled_cosine_gap_derivative(x: float) -> float:
    return slope_scale * cosine_gap_derivative(x);
::

# The root, and how many steps it took. A step limit rather than `while true`:
# a method that cannot converge should stop rather than spin, and the caller
# can tell the two apart by the count it gets back. Every iterate, the start
# included, is appended to `iterates`, so the table and the figures below read
# the run that actually happened rather than a second copy of the recurrence.
def newton(fn: float_fn, derivative: float_fn, start: float,
           tolerance: float, step_limit: int,
           ref iterates: list[float]) -> tuple[float, int]:
    var x: float = start;
    var steps: int = 0;
    iterates.append(x);

    while steps < step_limit:
        let slope: float = derivative(x);
        if slope == 0.0:
            return x, steps;
        ::

        let moved: float = x - fn(x) / slope;
        steps = steps + 1;
        iterates.append(moved);
        if abs(moved - x) < tolerance:
            return moved, steps;
        ::
        x = moved;
    ::

    return x, steps;
::

# Below this an error is rounding, and an order computed from it is noise.
let noise: float = 1.e-14;

# The observed order from three consecutive errors, or 0 when it means
# nothing: when an error is already at the rounding floor, or when the errors
# are not yet falling - a start far from the root can throw an iterate further
# away before it closes in, and an order is a statement about closing in.
def observed_order(e0: float, e1: float, e2: float) -> float:
    if (e0 <= noise) or (e1 <= noise) or (e2 <= noise):
        return 0.;
    ::
    if (e1 >= e0) or (e2 >= e1):
        return 0.;
    ::
    return ln(e2 / e1) / ln(e1 / e0);
::

# One row of the iteration table.
def table_row(fn: float_fn, iterates: list[float], k: int,
              root: float) -> void:
    let x: float = iterates[k];
    var step: string = "";
    var order: string = "";
    if k > 0:
        step = fmt_sci(abs(x - iterates[k - 1]), 2);
    ::
    if k > 1:
        let p: float = observed_order(abs(iterates[k - 2] - root),
                                      abs(iterates[k - 1] - root),
                                      abs(x - root));
        if p != 0.:
            order = fmt_fixed(p, 2);
        ::
    ::
    var line: string = "  " + fmt_right(str(k), 4)
                       + fmt_right(fmt_fixed(x, 15), 21)
                       + fmt_right(fmt_sci(abs(fn(x)), 2), 11)
                       + fmt_right(step, 11)
                       + fmt_right(fmt_sci(abs(x - root), 2), 11);
    # An empty last column is left off rather than padded, so no line of the
    # console ends in spaces.
    if order.len > 0:
        line = line + fmt_right(order, 7);
    ::
    print(line);
::

# The whole run as a table. A long run keeps its first seven rows and its last
# four, and says how many it left out.
def iteration_table(fn: float_fn, iterates: list[float], root: float) -> void:
    print("  " + fmt_right("k", 4) + fmt_right("x_k", 21)
          + fmt_right("|f(x_k)|", 11) + fmt_right("step", 11)
          + fmt_right("error", 11) + fmt_right("order", 7));
    print("  " + fmt_repeat("-", 65));
    let count: int = iterates.len;
    for k in range(count):
        if (count > 14) and (k == 7):
            print("  " + fmt_right("...", 4) + "   " + str(count - 11)
                  + " rows left out");
        ::
        if (count <= 14) or (k < 7) or (k >= count - 4):
            table_row(fn, iterates, k, root);
        ::
    ::

    # The last order the run measured, named: that is the line a reader
    # checks the derivative by.
    var last: float = 0.;
    for k in range(2, count):
        let p: float = observed_order(abs(iterates[k - 2] - root),
                                      abs(iterates[k - 1] - root),
                                      abs(iterates[k] - root));
        if p != 0.:
            last = p;
        ::
    ::
    if last != 0.:
        var verdict: string = "between linear and quadratic";
        if last > 1.8:
            verdict = "quadratic, e_k+1 ~ C e_k^2";
        ::
        if last < 1.2:
            verdict = "linear, e_k+1 ~ C e_k";
        ::
        print("  last measured order " + fmt_fixed(last, 2) + ": " + verdict);
    ::
::

# The run-time settings: the two starting points and the derivative's scale.
# Without a config the compiled-in defaults below are the run.
var settings: vector[float, 3] = [2.0, 1.0, 1.0];
var settings_from: string = "compiled-in defaults (no config given)";
if argc() >= 1:
    var read: vector[float, 3];
    let r := loadtxt(argv(1), ref read);
    if (r == io_success) and (read.dimensions(0) == 3):
        settings = read;
        settings_from = argv(1);
    else:
        settings_from = "could not read " + argv(1) + " - using the defaults";
    ::
::
slope_scale = settings[2];

# The function values handed to `newton`. With the scale at 1 they are the two
# exact derivatives; otherwise the scaled ones - a choice made at run time,
# between two values of one function type.
var cubic_slope: float_fn = cubic_derivative;
var cosine_slope: float_fn = cosine_gap_derivative;
if slope_scale != 1.0:
    cubic_slope = scaled_cubic_derivative;
    cosine_slope = scaled_cosine_gap_derivative;
::

let cubic_root: float = 2.0945514815423265;
let dottie_root: float = 0.7390851332151607;
let tolerance: float = 1.e-14;
let step_limit: int = 50;

print("Example 01 - Newton's method, one solver for two equations");
print(fmt_repeat("=", 72));
print("");

print("The method");
print("  x_k+1 = x_k - f(x_k) / f'(x_k)      f and f' are passed in as values");
print("  stop when |x_k+1 - x_k| < 1e-14, or after " + str(step_limit)
      + " steps");
print("  order p_k = log(e_k / e_k-1) / log(e_k-1 / e_k-2),  "
      + "e_k = |x_k - root|");
print("");

print("Run settings");
print("  read from      " + settings_from);
print("  start, cubic   " + fmt_fixed(settings[0], 4));
print("  start, cosine  " + fmt_fixed(settings[1], 4));
if slope_scale == 1.0:
    print("  derivative     exact  (scale 1)");
else:
    print("  derivative     scaled by " + fmt_fixed(slope_scale, 2)
          + " - wrong on purpose");
::
print("");

var cubic_iterates: list[float];
let (root, steps) := newton(cubic, cubic_slope, settings[0], tolerance,
                            step_limit, ref cubic_iterates);

print("x^3 - 2x - 5 = 0   (Newton, De analysi, 1669: he reached 2.09455148)");
iteration_table(cubic, cubic_iterates, cubic_root);
print("  newton() returned " + fmt_fixed(root, 15) + " after " + str(steps)
      + " steps");
print("  f(root) = " + fmt_sci(cubic(root), 2)
      + "   the residual left at the returned root");
print("");

# The same solver, a different equation: cos(x) = x, whose root is the only
# fixed point of the cosine and is known as the Dottie number.
var cosine_iterates: list[float];
let (dottie, dottie_steps) := newton(cosine_gap, cosine_slope, settings[1],
                                     tolerance, step_limit,
                                     ref cosine_iterates);

print("cos(x) = x   (the Dottie number, 0.7390851332151607)");
iteration_table(cosine_gap, cosine_iterates, dottie_root);
print("  newton() returned " + fmt_fixed(dottie, 15) + " after "
      + str(dottie_steps) + " steps");
print("  cos(root) - root = " + fmt_sci(cosine_gap(dottie), 2));

# THE HISTORY FILE. A second argument names a file for the two runs, one row
# per iterate: equation (1 the cubic, 2 the cosine), k, x_k, |f(x_k)|, error.
# The columns are named here rather than in the file, which carries numbers.
if argc() >= 2:
    let rows: int = cubic_iterates.len + cosine_iterates.len;
    var history: matrix[float, rows, 5];
    var r: int = 0;
    for k in range(cubic_iterates.len):
        let x: float = cubic_iterates[k];
        history[r, 0] = 1.;
        history[r, 1] = float(k);
        history[r, 2] = x;
        history[r, 3] = abs(cubic(x));
        history[r, 4] = abs(x - cubic_root);
        r = r + 1;
    ::
    for k in range(cosine_iterates.len):
        let x: float = cosine_iterates[k];
        history[r, 0] = 2.;
        history[r, 1] = float(k);
        history[r, 2] = x;
        history[r, 3] = abs(cosine_gap(x));
        history[r, 4] = abs(x - dottie_root);
        r = r + 1;
    ::
    let written := savetxt(argv(2), history, "whitespace", 17);
    print("");
    print("Files");
    if written == io_success:
        print("  " + fmt_left(argv(2), 54) + "the iteration history");
    else:
        print("  could not write " + argv(2));
    ::
::

# ------------------------------------------------------------- the figures

# The errors of one run that a decade axis can show, against the step number.
def add_errors(ref p: plot, iterates: list[float], root: float,
               colour: string, label: string) -> void:
    var kept: int = 0;
    for x in iterates:
        if abs(x - root) > 0.:
            kept = kept + 1;
        ::
    ::
    var ks: vector[float, kept];
    var es: vector[float, kept];
    var j: int = 0;
    for k in range(iterates.len):
        let err: float = abs(iterates[k] - root);
        if err > 0.:
            ks[j] = float(k);
            es[j] = err;
            j = j + 1;
        ::
    ::
    plot_add(ref p, ks, es,
             curve_style(colour = colour, width = 1.3, marker = 3.5), label);
::

# The pairs (e_k, e_k+1) of one run, both above the rounding floor.
def rate_pairs(iterates: list[float], root: float, ref before: list[float],
               ref after: list[float]) -> void:
    for k in range(iterates.len - 1):
        let e0: float = abs(iterates[k] - root);
        let e1: float = abs(iterates[k + 1] - root);
        if (e0 > noise) and (e1 > noise):
            before.append(e0);
            after.append(e1);
        ::
    ::
::

def as_vector(values: list[float]) -> vector[float, 1]:
    var v: vector[float, values.len];
    for i in range(values.len):
        v[i] = values[i];
    ::
    return v;
::

# Newton's picture of itself: the curve, and each step as a tangent from
# (x_k, f(x_k)) down to the axis at x_k+1, with a dotted drop from the axis to
# the curve where the next step starts. Only the first eight steps are drawn;
# after that they are shorter than a pixel.
def tangent_figure(fn: float_fn, iterates: list[float], title: string,
                   curve_label: string, path: string) -> canvas_status:
    let drawn: int = min(iterates.len - 1, 8);
    var lo: float = iterates[0];
    var hi: float = iterates[0];
    for k in range(drawn + 1):
        lo = min(lo, iterates[k]);
        hi = max(hi, iterates[k]);
    ::
    let pad: float = 0.08 * (hi - lo) + 1.e-3;
    lo = lo - pad;
    hi = hi + pad;

    let fine: int = 201;
    var xs: vector[float, fine];
    var ys: vector[float, fine];
    var y_lo: float = 0.;
    var y_hi: float = 0.;
    for i in range(fine):
        xs[i] = lo + (hi - lo) * float(i) / float(fine - 1);
        ys[i] = fn(xs[i]);
        y_lo = min(y_lo, ys[i]);
        y_hi = max(y_hi, ys[i]);
    ::
    # Headroom above the data for the legend, which sits at the top right -
    # exactly where an increasing function crosses the axis.
    let span: float = y_hi - y_lo;
    var p: plot = plot_new(plot_options(
        width = 720., height = 440., title = title,
        xlabel = "x", ylabel = "f(x)", xmin = lo, xmax = hi,
        ymin = y_lo - 0.05 * span, ymax = y_hi + 0.3 * span,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, xs, ys, curve_style(colour = "#2e8b57", width = 1.6),
             curve_label);
    var axis_x: vector[float, 2] = [lo, hi];
    var axis_y: vector[float, 2] = [0., 0.];
    plot_add(ref p, axis_x, axis_y,
             curve_style(colour = "#999999", width = 1.), "");

    for k in range(drawn):
        let x0: float = iterates[k];
        let x1: float = iterates[k + 1];
        var dx: vector[float, 2] = [x0, x0];
        var dy: vector[float, 2] = [0., fn(x0)];
        plot_add(ref p, dx, dy,
                 curve_style(colour = "#bbbbbb", width = 1., dash = "1,3"),
                 "");
        var tx: vector[float, 2] = [x0, x1];
        var ty: vector[float, 2] = [fn(x0), 0.];
        var label: string = "";
        if k == 0:
            label = "Newton steps along the supplied slope";
        ::
        plot_add(ref p, tx, ty,
                 curve_style(colour = "#3b6ea5", width = 1.4, marker = 3.5),
                 label);
    ::
    return plot_write_svg(p, path);
::

if argc() >= 3:
    let stem: string = argv(3);

    # The error decrease, on a decade axis. Asking for one tick per step on a
    # short run keeps the step axis on whole numbers.
    let longest: int = max(cubic_iterates.len, cosine_iterates.len) - 1;
    var c: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "error decrease,  e_k = |x_k - root|",
        xlabel = "step k", ylabel = "e_k", logy = true,
        xticks = max(2, min(8, longest)),
        copyright = figure_copyright, licence = figure_licence));
    add_errors(ref c, cubic_iterates, cubic_root, "#3b6ea5",
               "x^3 - 2x - 5 = 0");
    add_errors(ref c, cosine_iterates, dottie_root, "#2e8b57", "cos(x) = x");
    let s1: canvas_status = plot_write_svg(c, stem + ".convergence.svg");

    # THE SPEED OF CONVERGENCE. Each point is one step, the error after it
    # against the error before it, on decade axes. An iteration of order p
    # puts its points on a line of slope p; the two guides go through the
    # cubic's last point, where its rate is asymptotic.
    var cb: list[float];
    var ca: list[float];
    var qb: list[float];
    var qa: list[float];
    rate_pairs(cubic_iterates, cubic_root, ref cb, ref ca);
    rate_pairs(cosine_iterates, dottie_root, ref qb, ref qa);
    var x_lo: float = 1.;
    var x_hi: float = 1.;
    var y_lo: float = 1.;
    var y_hi: float = 1.;
    var seen: bool = false;
    for j in range(cb.len + qb.len):
        var b: float = 0.;
        var a: float = 0.;
        if j < cb.len:
            b = cb[j];
            a = ca[j];
        else:
            b = qb[j - cb.len];
            a = qa[j - cb.len];
        ::
        if not seen:
            x_lo = b;
            x_hi = b;
            y_lo = a;
            y_hi = a;
            seen = true;
        ::
        x_lo = min(x_lo, b);
        x_hi = max(x_hi, b);
        y_lo = min(y_lo, a);
        y_hi = max(y_hi, a);
    ::
    var o: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "speed of convergence:  e_k+1 against e_k",
        xlabel = "e_k", ylabel = "e_k+1", logx = true, logy = true,
        xmin = x_lo / 10., xmax = x_hi * 10.,
        ymin = y_lo / 10., ymax = y_hi * 1.e4,
        copyright = figure_copyright, licence = figure_licence));
    if cb.len > 0:
        let xl: float = cb[cb.len - 1];
        let yl: float = ca[cb.len - 1];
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
    plot_add(ref o, as_vector(cb), as_vector(ca),
             curve_style(colour = "#3b6ea5", width = 1.3, marker = 4.),
             "x^3 - 2x - 5 = 0");
    plot_add(ref o, as_vector(qb), as_vector(qa),
             curve_style(colour = "#2e8b57", width = 1.3, marker = 4.),
             "cos(x) = x");
    let s2: canvas_status = plot_write_svg(o, stem + ".rate.svg");

    let s3: canvas_status = tangent_figure(cubic, cubic_iterates,
        "Newton's tangents on x^3 - 2x - 5 = 0", "f(x) = x^3 - 2x - 5",
        stem + ".tangents_cubic.svg");
    let s4: canvas_status = tangent_figure(cosine_gap, cosine_iterates,
        "Newton's tangents on cos(x) - x = 0", "f(x) = cos(x) - x",
        stem + ".tangents_cosine.svg");

    if plot_ok(s1) and plot_ok(s2) and plot_ok(s3) and plot_ok(s4):
        print("  " + fmt_left(stem + ".convergence.svg", 54)
              + "the error decrease");
        print("  " + fmt_left(stem + ".rate.svg", 54)
              + "the speed of convergence");
        print("  " + fmt_left(stem + ".tangents_cubic.svg", 54)
              + "the steps, cubic");
        print("  " + fmt_left(stem + ".tangents_cosine.svg", 54)
              + "the steps, cosine");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 01 - Newton's method, one solver for two equations
#   ========================================================================
#
#   The method
#     x_k+1 = x_k - f(x_k) / f'(x_k)      f and f' are passed in as values
#     stop when |x_k+1 - x_k| < 1e-14, or after 50 steps
#     order p_k = log(e_k / e_k-1) / log(e_k-1 / e_k-2),  e_k = |x_k - root|
#
#   Run settings
#     read from      compiled-in defaults (no config given)
#     start, cubic   2.0000
#     start, cosine  1.0000
#     derivative     exact  (scale 1)
#
#   x^3 - 2x - 5 = 0   (Newton, De analysi, 1669: he reached 2.09455148)
#        k                  x_k   |f(x_k)|       step      error  order
#     -----------------------------------------------------------------
#        0    2.000000000000000   1.00e+00              9.46e-02
#        1    2.100000000000000   6.10e-02   1.00e-01   5.45e-03
#        2    2.094568121104185   1.86e-04   5.43e-03   1.66e-05   2.03
#        3    2.094551481698199   1.74e-09   1.66e-05   1.56e-10   2.00
#        4    2.094551481542327   8.88e-16   1.56e-10   0.00e+00
#        5    2.094551481542327   8.88e-16   0.00e+00   0.00e+00
#     last measured order 2.00: quadratic, e_k+1 ~ C e_k^2
#     newton() returned 2.094551481542327 after 5 steps
#     f(root) = -8.88e-16   the residual left at the returned root
#
#   cos(x) = x   (the Dottie number, 0.7390851332151607)
#        k                  x_k   |f(x_k)|       step      error  order
#     -----------------------------------------------------------------
#        0    1.000000000000000   4.60e-01              2.61e-01
#        1    0.750363867840244   1.89e-02   2.50e-01   1.13e-02
#        2    0.739112890911362   4.65e-05   1.13e-02   2.78e-05   1.91
#        3    0.739085133385284   2.85e-10   2.78e-05   1.70e-10   2.00
#        4    0.739085133215161   0.00e+00   1.70e-10   0.00e+00
#        5    0.739085133215161   0.00e+00   0.00e+00   0.00e+00
#     last measured order 2.00: quadratic, e_k+1 ~ C e_k^2
#     newton() returned 0.739085133215161 after 5 steps
#     cos(root) - root = 0.00e+00
#
# READ THE ORDER COLUMN. Square each error and compare it with the next:
# 9.46e-2 squared is 8.9e-3 against 5.45e-3, 5.45e-3 squared is 3.0e-5
# against 1.66e-5 - the ratio settles, which is what p = 2 says. That is
# quadratic convergence seen from outside, and it is why step 4 lands on the
# root exactly: there were no digits left to correct. Step 5 is the stopping
# test at work - it needs one step that moves by less than 1e-14 to know.
#
# `f(root)` is -8.9e-16 - one unit in the last place of a double near 2.09,
# so the root is correct to every bit the format has, and the error column's
# 0.00e+00 is the double nearest the true root, not an approximation of it.
#
# THE CONFIGS. From a far start (`config_002_far_start`) the order column
# climbs from 1.2 to 2 over ten steps: Newton's quadratic rate belongs to the
# neighbourhood of the root, and the figure of e_k+1 against e_k shows the
# points bending onto the slope-2 line only at the end. With both derivatives
# scaled by 1.5 (`config_003_wrong_slope`) the method still finds the same
# roots, in about thirty steps, at order 1.00 - the points lie on the slope-1
# line, and the tangent figure shows every step falling short of the root.
# Nothing else in the output would reveal that the derivative was wrong.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds the two starting points and a scale on the derivative,
1 meaning the exact derivative. The second argument names the iteration history
to write and the third the prefix the figures are named from. The baseline run
prints:

```text
Example 01 - Newton's method, one solver for two equations
========================================================================

The method
  x_k+1 = x_k - f(x_k) / f'(x_k)      f and f' are passed in as values
  stop when |x_k+1 - x_k| < 1e-14, or after 50 steps
  order p_k = log(e_k / e_k-1) / log(e_k-1 / e_k-2),  e_k = |x_k - root|

Run settings
  read from      configs/config_001_baseline.txt
  start, cubic   2.0000
  start, cosine  1.0000
  derivative     exact  (scale 1)

x^3 - 2x - 5 = 0   (Newton, De analysi, 1669: he reached 2.09455148)
     k                  x_k   |f(x_k)|       step      error  order
  -----------------------------------------------------------------
     0    2.000000000000000   1.00e+00              9.46e-02
     1    2.100000000000000   6.10e-02   1.00e-01   5.45e-03
     2    2.094568121104185   1.86e-04   5.43e-03   1.66e-05   2.03
     3    2.094551481698199   1.74e-09   1.66e-05   1.56e-10   2.00
     4    2.094551481542327   8.88e-16   1.56e-10   0.00e+00
     5    2.094551481542327   8.88e-16   0.00e+00   0.00e+00
  last measured order 2.00: quadratic, e_k+1 ~ C e_k^2
  newton() returned 2.094551481542327 after 5 steps
  f(root) = -8.88e-16   the residual left at the returned root

cos(x) = x   (the Dottie number, 0.7390851332151607)
     k                  x_k   |f(x_k)|       step      error  order
  -----------------------------------------------------------------
     0    1.000000000000000   4.60e-01              2.61e-01
     1    0.750363867840244   1.89e-02   2.50e-01   1.13e-02
     2    0.739112890911362   4.65e-05   1.13e-02   2.78e-05   1.91
     3    0.739085133385284   2.85e-10   2.78e-05   1.70e-10   2.00
     4    0.739085133215161   0.00e+00   1.70e-10   0.00e+00
     5    0.739085133215161   0.00e+00   0.00e+00   0.00e+00
  last measured order 2.00: quadratic, e_k+1 ~ C e_k^2
  newton() returned 0.739085133215161 after 5 steps
  cos(root) - root = 0.00e+00

Files
  results/config_001_baseline.solution.txt              the iteration history
  results/config_001_baseline.convergence.svg           the error decrease
  results/config_001_baseline.rate.svg                  the speed of convergence
  results/config_001_baseline.tangents_cubic.svg        the steps, cubic
  results/config_001_baseline.tangents_cosine.svg       the steps, cosine
```

Both equations converge in five steps. The cubic's errors run 9.5e-2, 5.4e-3,
1.7e-5, 1.6e-10, then nothing a double can still represent, and the order column
reads 2.

## Results

![The error of both equations against the step, on a decade axis.](../../../../../examples/buchar/math/01_newton_raphson/results/config_001_baseline.convergence.svg)

*Figure 1.* The error of both equations against the step, on a decade axis.

![Each error against the one before, on decade axes: points along a slope-2 line are quadratic convergence.](../../../../../examples/buchar/math/01_newton_raphson/results/config_001_baseline.rate.svg)

*Figure 2.* Each error against the one before, on decade axes: points along a slope-2 line are quadratic convergence.

![Newton's steps on x^3 - 2x - 5 = 0 from x = 2: each step runs down the tangent from (x_k, f(x_k)) to the axis.](../../../../../examples/buchar/math/01_newton_raphson/results/config_001_baseline.tangents_cubic.svg)

*Figure 3.* Newton's steps on x^3 - 2x - 5 = 0 from x = 2: each step runs down the tangent from (x_k, f(x_k)) to the axis.

## When convergence is not quadratic

Quadratic convergence is a promise about the neighbourhood of the root, not about
the whole iteration. Started from 10, the cubic first creeps in - far away `x^3`
dominates, and Newton's method on `x^3` only divides `x` by 3/2 per step - and
turns quadratic only in its last few steps, ten in all. `cos(x) = x` started from
3 is thrown back and forth across the root before it closes in, in seven steps.

![The error of both equations started far from their roots: a slow approach, then the quadratic plunge.](../../../../../examples/buchar/math/01_newton_raphson/results/config_002_far_start.convergence.svg)

*Figure 4.* The error of both equations started far from their roots: a slow approach, then the quadratic plunge.

The third settings file multiplies both derivatives by 1.5 - the kind of mistake
a hand-written derivative makes. The method still converges to the same roots,
but each step now leaves a third of the error behind, so the order column reads 1
and the solver needs 28 and 29 steps instead of five. Nothing but the error column
reveals the mistake.

![Each error against the one before with a derivative wrong by a factor of 1.5: the points lie on a slope-1 line, linear convergence.](../../../../../examples/buchar/math/01_newton_raphson/results/config_003_wrong_slope.rate.svg)

*Figure 5.* Each error against the one before with a derivative wrong by a factor of 1.5: the points lie on a slope-1 line, linear convergence.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
