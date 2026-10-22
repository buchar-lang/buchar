<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Integrals taken by the compiler and differentiated back

Four expressions are integrated in closed form while the program compiles. Each
antiderivative is then differentiated straight back, and the executable itself
compares the result with the integrand it came from. The check is the example:
nothing on this page is asserted by a comment that the program does not test.

## What it demonstrates

- `@integrate[x](...)`, indefinite, and `@integrate[x = a .. b](...)`, definite,
  including an iterated integral over a triangle.
- `@canonical` as an equivalence test.
- A self-checking program: the comparison is made at run time, on strings the
  compiler produced.
- `@table` over `@init`, which samples the antiderivatives while compiling so
  the program can hold them against a numerical integral.

## Why `@canonical` and not `@text`

Differentiating an antiderivative gives back the integrand, but not necessarily
spelled the same way. `@canonical` is the expanded normal form, so two
expressions are equal as functions exactly when their canonical texts match.
`@simplify` would not do: it returns the best-ranked of several spellings, and
two equal expressions can rank differently.

## What the integrator covers

Linearity, the power rule, `1/u`, and `exp`, `sin` and `cos` at a linear
argument, plus integration by parts for a polynomial times one of those. It is a
deliberately small and completely reliable set. Every answer is verified by
differentiation inside the compiler before it is returned, so `@integrate`
either gives a correct antiderivative or declines with an error naming what it
could not do. It never falls back to numerical quadrature and calls the result
an answer: `@integrate[x](sin(x)*cos(x))` declines even though the answer is
elementary.

No constant of integration appears: an antiderivative is returned as one
representative of its family. A definite integral's bounds must be compile-time
constants, which is why `pi/2` is written out as a literal.

## The numbers to check

```text
integral from 0 to 2 of (2x + 3) dx      = [3x + x^2]       = 10
integral from 0 to 1 of x exp(x) dx      = [exp(x)(x - 1)]  = 1
integral from 0 to pi/2 of sin(2x) dx    = [-cos(2x)/2]     = 1
integral from 0 to 1 of integral from 0 to x of (x + y) dy dx = 1/2
```

## The program

```buchar
# Integrate four expressions, differentiate each answer straight back, and let
# the program say whether it got where it started. The check is the example.
#
# Demonstrates: `@integrate` indefinite and definite, `@canonical` as an
# equivalence test, a self-checking program - the comparison is made by the
# executable on strings the compiler produced, so nothing here is asserted by a
# comment - `@table` over `@init`, which samples the antiderivatives while
# compiling, and the same `expr` integrands called at run time, so the program
# can hold those samples against a numerical integral of its own.
#
# WHY `@canonical` AND NOT `@text`. Differentiating an antiderivative gives back
# the integrand, but not necessarily spelled the same way: `-cos(2x) / 2`
# differentiates to something the printer may order differently from the
# `sin(2x)` it started as. `@canonical` is the expanded normal form, so two
# expressions are equal as functions exactly when their canonical texts match.
# `@simplify` would not do: it returns the best-ranked of several spellings and
# two equal expressions can rank differently.
#
# WHAT THE INTEGRATOR ACTUALLY COVERS. Linearity, the power rule, 1/u and
# exp/sin/cos at a LINEAR argument, and integration by parts for a polynomial
# times one of those. That is a deliberately small, completely reliable set:
# every answer is verified by differentiation inside the compiler before it is
# returned, so `@integrate` either gives a correct antiderivative or declines
# with an error naming what it could not do. It never falls back to numeric
# quadrature and calls it an answer. `@integrate[x](sin(x)*cos(x))` declines,
# for instance, even though the answer is elementary - the product of two
# trigonometric functions is outside the set, and being told so is better than
# being handed a plausible wrong expression.
#
# THE NUMBERS TO CHECK. Three definite integrals whose values are exact:
#
#     integral(0,2) (2x + 3) dx         = [3x + x^2] = 6 + 4        = 10
#     integral(0,1) x exp(x) dx         = [exp(x)(x-1)] = 0 - (-1)  = 1
#     integral(0,pi/2) sin(2x) dx       = [-cos(2x)/2] = 0.5 + 0.5  = 1
#
# and one iterated, integral(0,1) integral(0,x) (x + y) dy dx = 1/2.
#
# THE FIGURES. Given a prefix (`main.exe results/main`), the program draws
# `<prefix>.antiderivatives.svg` - each antiderivative F(x) - F(0) across [0, 2]
# as the compiler gave it, against the running trapezoidal integral of the
# integrand - and `<prefix>.error.svg`, how far the trapezoid is from the
# compiler's answer along the way, on a decade axis. Without an argument it
# prints and draws nothing.

import io.plot.listplot;
import io.text.format;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# The four integrands, each written once. The compiler integrates and
# differentiates them below, and the program calls them at run time for the
# trapezoidal rule: an `expr` body may apply `exp`, `sin` and the other math
# functions to its formal, and a call expands into ordinary arithmetic.
expr f_line(x)  = 2. * x + 3.;
expr f_parts(x) = x * exp(x);
expr f_sine(x)  = sin(2. * x);
expr f_recip(x) = 1. / (3. * x + 1.);

# One row of the "derived" block: the integrand, the antiderivative, and the
# verdict of differentiating it back. The texts are what `@text` rendered while
# compiling; the comparison is made here, at run time.
def derived(integrand: string, antiderivative: string, back: string) -> bool:
    let same: bool = integrand == back;
    var verdict: string = "no";
    if same:
        verdict = "yes";
    ::
    print("  " + fmt_left(integrand, 18) + fmt_left(antiderivative, 24)
          + fmt_left(back, 18) + verdict);
    return same;
::

print("Example 05 - integrals taken by the compiler and differentiated back");
print(fmt_repeat("=", 72));
print("");

print("The problem");
print("  integrate four expressions in closed form, differentiate each"
      + " answer,");
print("  and compare the result with the integrand it came from");
print("");

print("What the compiler derived"
      + "  (@integrate[x], then @canonical(@d[x](...)))");
print("  " + fmt_left("integrand", 18) + fmt_left("antiderivative", 24)
      + fmt_left("differentiated", 18) + "same");
print("  " + fmt_repeat("-", 64));
let ok_a: bool = derived(@text(@canonical(f_line(x))),
                         @text(@integrate[x](f_line(x))),
                         @text(@canonical(@d[x](@integrate[x](f_line(x))))));
let ok_b: bool = derived(@text(@canonical(f_parts(x))),
                         @text(@integrate[x](f_parts(x))),
                         @text(@canonical(@d[x](@integrate[x](f_parts(x))))));
let ok_c: bool = derived(@text(@canonical(f_sine(x))),
                         @text(@integrate[x](f_sine(x))),
                         @text(@canonical(@d[x](@integrate[x](f_sine(x))))));
let ok_d: bool = derived(@text(@canonical(f_recip(x))),
                         @text(@integrate[x](f_recip(x))),
                         @text(@canonical(@d[x](@integrate[x](f_recip(x))))));
# All four at once, so a reader sees one verdict rather than four.
var recovered_all: bool = ok_a and ok_b and ok_c and ok_d;
print("  every integrand recovered: " + str(recovered_all));
print("");

# Definite integrals. Each is a constant in the executable; the bounds are
# written into the operator and the compiler evaluates the antiderivative at
# both ends. `pi/2` is written out as a literal because a bound must be a
# compile-time constant and `pi` is a run-time value.
var areas: vector[float, 4] = [
    @integrate[x = 0. .. 2.](f_line(x)),
    @integrate[x = 0. .. 1.](f_parts(x)),
    @integrate[x = 0. .. 1.5707963267948966](f_sine(x)),
    @integrate[y = 0. .. x, x = 0. .. 1.](x + y)];
var exact_areas: vector[float, 4] = [10., 1., 1., 0.5];
var area_names: vector[string, 4] = [
    "integral(0,2) (2x + 3) dx", "integral(0,1) x exp(x) dx",
    "integral(0,pi/2) sin(2x) dx", "int(0,1) int(0,x) (x + y) dy dx"];

print("Definite integrals, folded at compile time");
print("  " + fmt_left("", 32) + fmt_right("computed", 20)
      + fmt_right("exact", 8) + fmt_right("error", 12));
print("  " + fmt_repeat("-", 72));
var total_error: float = 0.0;
for i in range(4):
    total_error = total_error + abs(areas[i] - exact_areas[i]);
    print("  " + fmt_left(area_names[i], 32)
          + fmt_right(fmt_fixed(areas[i], 16), 20)
          + fmt_right(fmt_fixed(exact_areas[i], 1), 8)
          + fmt_right(fmt_sci(areas[i] - exact_areas[i], 2), 12));
::
print("  total error " + fmt_sci(total_error, 2)
      + " - a closed form at two points, nothing summed");
print("");

# THE SAME INTEGRALS BY QUADRATURE, for contrast. The program calls each
# integrand at 201 points of [0, 2] and sums them by the trapezoidal rule; the
# compiler samples each antiderivative at the same points with `@init`, so the
# running sum below and the compiler's F(x) - F(0) are compared point by point.
let points: int = 201;
let h: float = 0.01;
var fa: array[float, 201];
var fb: array[float, 201];
var fc: array[float, 201];
var fd: array[float, 201];
for r in range(points):
    let xr: float = h * float(r);
    fa[r] = f_line(xr);
    fb[r] = f_parts(xr);
    fc[r] = f_sine(xr);
    fd[r] = f_recip(xr);
::
var ga: array[float, 201] =
    @table[k = 0..200](@init[x = 0.01 * k](@integrate[x](f_line(x))));
var gb: array[float, 201] =
    @table[k = 0..200](@init[x = 0.01 * k](@integrate[x](f_parts(x))));
var gc: array[float, 201] =
    @table[k = 0..200](@init[x = 0.01 * k](@integrate[x](f_sine(x))));
var gd: array[float, 201] =
    @table[k = 0..200](@init[x = 0.01 * k](@integrate[x](f_recip(x))));

# Row r of `running` is the trapezoidal integral from 0 to x_r; row r of
# `closed` is F(x_r) - F(0). Column j is integrand j.
var running: matrix[float, 201, 4];
var closed: matrix[float, 201, 4];
for r in range(points):
    var f_now: vector[float, 4] = [fa[r], fb[r], fc[r], fd[r]];
    var g_now: vector[float, 4] = [ga[r] - ga[0], gb[r] - gb[0],
                                   gc[r] - gc[0], gd[r] - gd[0]];
    for j in range(4):
        closed[r, j] = g_now[j];
        if r > 0:
            var f_before: vector[float, 4] = [fa[r - 1], fb[r - 1],
                                              fc[r - 1], fd[r - 1]];
            running[r, j] = running[r - 1, j]
                            + 0.5 * h * (f_before[j] + f_now[j]);
        ::
    ::
::

var integrand_names: vector[string, 4] = ["2x + 3", "x exp(x)", "sin(2x)",
                                          "1 / (3x + 1)"];
print("The same antiderivatives against the trapezoidal rule, h = 0.01");
print("  " + fmt_left("integral(0,2) of", 18) + fmt_right("F(2) - F(0)", 20)
      + fmt_right("trapezoid", 20) + fmt_right("difference", 12));
print("  " + fmt_repeat("-", 70));
for j in range(4):
    print("  " + fmt_left(integrand_names[j], 18)
          + fmt_right(fmt_fixed(closed[points - 1, j], 14), 20)
          + fmt_right(fmt_fixed(running[points - 1, j], 14), 20)
          + fmt_right(fmt_sci(running[points - 1, j] - closed[points - 1, j],
                              2), 12));
::
print("  the trapezoid is exact for a line and off by about h^2 otherwise;");
print("  the compiler's F has no discretisation error at all");

# THE FIGURES, named from the prefix in the first argument.
if argc() >= 1:
    let stem: string = argv(1);
    var colours: vector[string, 4] = ["#3b6ea5", "#2e8b57", "#cc6600",
                                      "#7d3c98"];
    var xs: vector[float, points];
    for r in range(points):
        xs[r] = h * float(r);
    ::
    # The compiler's antiderivative is dashed, because it exists everywhere;
    # the trapezoid is drawn as markers at every tenth point it was summed at.
    # The legend names the integrand once, by its colour.
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "F(x) - F(0): @integrate dashed, the trapezoid as markers",
        xlabel = "x", ylabel = "integral from 0 to x",
        xmin = 0., xmax = 2., ymin = -0.5, ymax = 14.,
        copyright = figure_copyright, licence = figure_licence));
    let stride: int = 10;
    let marks: int = (points - 1) // stride + 1;
    for j in range(4):
        var ys: vector[float, points];
        for r in range(points):
            ys[r] = closed[r, j];
        ::
        var mx: vector[float, marks];
        var my: vector[float, marks];
        for m in range(marks):
            mx[m] = xs[m * stride];
            my[m] = running[m * stride, j];
        ::
        plot_add(ref p, xs, ys,
                 curve_style(colour = colours[j], width = 1.5, dash = "7,4"),
                 integrand_names[j]);
        plot_add(ref p, mx, my,
                 curve_style(colour = colours[j], width = 0., marker = 3.5),
                 "");
    ::
    let s1: canvas_status = plot_write_svg(p, stem + ".antiderivatives.svg");

    # The difference, on a decade axis. The line 2x + 3 is integrated exactly by
    # the trapezoid, so its curve is rounding - or exactly zero, which breaks
    # it.
    var q: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "|trapezoid - (F(x) - F(0))|,  h = 0.01",
        xlabel = "x", ylabel = "|difference|", logy = true,
        xmin = 0., xmax = 2., ymin = 1.e-17, ymax = 10.,
        copyright = figure_copyright, licence = figure_licence));
    for j in range(4):
        var es: vector[float, points];
        for r in range(points):
            es[r] = abs(running[r, j] - closed[r, j]);
        ::
        var label: string = integrand_names[j];
        if j == 0:
            label = label + "  (rounding only)";
        ::
        plot_add(ref q, xs, es, curve_style(colour = colours[j], width = 1.4),
                 label);
    ::
    let s2: canvas_status = plot_write_svg(q, stem + ".error.svg");

    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".antiderivatives.svg", 54)
              + "F against trapezoid");
        print("  " + fmt_left(stem + ".error.svg", 54)
              + "their difference");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 05 - integrals taken by the compiler and differentiated back
#   ========================================================================
#
#   The problem
#     integrate four expressions in closed form, differentiate each answer,
#     and compare the result with the integrand it came from
#
#   What the compiler derived  (@integrate[x], then @canonical(@d[x](...)))
#     integrand         antiderivative          differentiated    same
#     ----------------------------------------------------------------
#     2 * x + 3         3 * x + x^2             2 * x + 3         yes
#     exp(x) * x        exp(x) * x - exp(x)     exp(x) * x        yes
#     sin(2 * x)        -cos(2 * x) / 2         sin(2 * x)        yes
#     1 / (3 * x + 1)   ln(3 * x + 1) / 3       1 / (3 * x + 1)   yes
#     every integrand recovered: true
#
#   Definite integrals, folded at compile time
#                                                 computed   exact       error
#     ------------------------------------------------------------------------
#     integral(0,2) (2x + 3) dx        10.0000000000000000    10.0    0.00e+00
#     integral(0,1) x exp(x) dx         1.0000000000000000     1.0    0.00e+00
#     integral(0,pi/2) sin(2x) dx       1.0000000000000000     1.0    0.00e+00
#     int(0,1) int(0,x) (x + y) dy dx   0.5000000000000000     0.5    0.00e+00
#     total error 0.00e+00 - a closed form at two points, nothing summed
#
#   The same antiderivatives against the trapezoidal rule, h = 0.01
#     integral(0,2) of           F(2) - F(0)           trapezoid  difference
#     ----------------------------------------------------------------------
#     2x + 3               10.00000000000000   10.00000000000000    0.00e+00
#     x exp(x)              8.38905609893065    8.38923249152833    1.76e-04
#     sin(2x)               0.82682181043181    0.82679424952105   -2.76e-05
#     1 / (3x + 1)          0.64863671635177    0.64866120389959    2.45e-05
#     the trapezoid is exact for a line and off by about h^2 otherwise;
#     the compiler's F has no discretisation error at all
#
# The second integral is the one worth reading twice. `x exp(x)` needs
# integration by parts, and the answer `exp(x) * x - exp(x)` is what parts
# gives: u = x, dv = exp(x) dx. Differentiating it produces
# `exp(x) + exp(x) * x - exp(x)`, and the two bare `exp(x)` terms cancel only
# after expansion - which is exactly the cancellation `@canonical` performs and
# `@text` alone would not. Comparing the printed antiderivatives would have
# needed a human; comparing canonical forms did not.
#
# No constant of integration appears anywhere, by design: an antiderivative is
# returned as one representative of its family. That is harmless for the
# definite integrals, where the constant cancels between the bounds, and for
# the figures, which draw F(x) - F(0).
#
# All four definite values are exact to the last bit, total error 0, and that is
# not a coincidence of the printing: 10, 1, 1 and 0.5 are all exactly
# representable, and each was reached by evaluating a closed form at two points
# rather than by summing anything. The trapezoidal rule, given the same
# integrands at 201 points, shows what summing costs: 1.8e-4, 2.8e-5 and 2.4e-5
# at x = 2, the h^2 error a second-order rule leaves, and zero only for the line
# 2x + 3, which it integrates exactly. The error figure draws that error growing
# along [0, 2] for the three curved integrands, and the line's lying at rounding
# level some ten decades below them. Compare
# `examples/buchar/math/02_quadrature_compare`, which integrates numerically and
# has to tabulate how wrong it is.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 05 - integrals taken by the compiler and differentiated back
========================================================================

The problem
  integrate four expressions in closed form, differentiate each answer,
  and compare the result with the integrand it came from

What the compiler derived  (@integrate[x], then @canonical(@d[x](...)))
  integrand         antiderivative          differentiated    same
  ----------------------------------------------------------------
  2 * x + 3         3 * x + x^2             2 * x + 3         yes
  exp(x) * x        exp(x) * x - exp(x)     exp(x) * x        yes
  sin(2 * x)        -cos(2 * x) / 2         sin(2 * x)        yes
  1 / (3 * x + 1)   ln(3 * x + 1) / 3       1 / (3 * x + 1)   yes
  every integrand recovered: true

Definite integrals, folded at compile time
                                              computed   exact       error
  ------------------------------------------------------------------------
  integral(0,2) (2x + 3) dx        10.0000000000000000    10.0    0.00e+00
  integral(0,1) x exp(x) dx         1.0000000000000000     1.0    0.00e+00
  integral(0,pi/2) sin(2x) dx       1.0000000000000000     1.0    0.00e+00
  int(0,1) int(0,x) (x + y) dy dx   0.5000000000000000     0.5    0.00e+00
  total error 0.00e+00 - a closed form at two points, nothing summed

The same antiderivatives against the trapezoidal rule, h = 0.01
  integral(0,2) of           F(2) - F(0)           trapezoid  difference
  ----------------------------------------------------------------------
  2x + 3               10.00000000000000   10.00000000000000    0.00e+00
  x exp(x)              8.38905609893065    8.38923249152833    1.76e-04
  sin(2x)               0.82682181043181    0.82679424952105   -2.76e-05
  1 / (3x + 1)          0.64863671635177    0.64866120389959    2.45e-05
  the trapezoid is exact for a line and off by about h^2 otherwise;
  the compiler's F has no discretisation error at all

Files
  results/main.antiderivatives.svg                      F against trapezoid
  results/main.error.svg                                their difference
```

The second integral is the one worth reading twice. `x exp(x)` needs integration
by parts, and `exp(x) * x - exp(x)` is what parts gives. Differentiating it
produces `exp(x) + exp(x) * x - exp(x)`, and the two bare `exp(x)` terms cancel
only after expansion - exactly the cancellation `@canonical` performs and
`@text` alone would not.

All four definite values are exact to the last bit, each reached by evaluating a
closed form at two points rather than by summing anything. The trapezoidal rule,
given the same integrands at 201 points, shows what summing costs: an `h^2`
error of 1.8e-4, 2.8e-5 and 2.4e-5 at `x = 2`, and zero only for the line
`2x + 3`, which it integrates exactly. Compare
[Three quadrature rules](../math/02_quadrature_compare.md), which integrates
numerically and has to tabulate how wrong it is.

## Results

![Each antiderivative F(x) - F(0) on 0 to 2 as the compiler gave it, dashed, against the running trapezoidal integral of its integrand as markers.](../../../../../examples/buchar/symbolic/05_integrate/results/main.antiderivatives.svg)

*Figure 1.* Each antiderivative F(x) - F(0) on 0 to 2 as the compiler gave it, dashed, against the running trapezoidal integral of its integrand as markers.

![How far the trapezoid is from the compiler's answer along the way, on a decade axis: growing for the three curved integrands, at rounding level for the line.](../../../../../examples/buchar/symbolic/05_integrate/results/main.error.svg)

*Figure 2.* How far the trapezoid is from the compiler's answer along the way, on a decade axis: growing for the three curved integrands, at rounding level for the line.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
