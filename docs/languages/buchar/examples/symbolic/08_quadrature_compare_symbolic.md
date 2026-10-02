<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Quadrature errors predicted by derivatives

The error a quadrature rule will make can be predicted before it runs, from
derivatives of the integrand at the ends of the interval.
[Three quadrature rules](../math/02_quadrature_compare.md) measures two
convergence rates and explains one of them only with calculus worked out by hand
in a comment. This program has the compiler take the derivatives instead, before
any quadrature runs, and uses them as a quantitative prediction: the error each
rule will make, sign included, to four significant figures or better.

## What it demonstrates

- `@d[x:n]`, a repeated derivative.
- `@init`, folding a derivative to a constant at compile time.
- A symbolic result used as a number to test against, rather than as a printed
  expression.

## Where the prediction comes from

```text
integral from 0 to 1 of 4/(1 + x^2) dx = pi
integral from 0 to 1 of exp(x) dx      = e - 1
```

The Euler-Maclaurin formula gives each composite rule's error as a series in
`h`, the width of one interval, whose leading coefficient is a boundary
difference of a derivative:

```text
trapezoid:  T(h) - I  =  (h^2/12)  [f'(1)   - f'(0)]   + O(h^4)
Simpson:    S(h) - I  =  (h^4/180) [f'''(1) - f'''(0)] + O(h^6)
```

So the order a rule achieves is decided by whether that bracket is zero, and the
bracket is a question about the integrand that `@d` answers exactly. The program
compares signed errors, computed minus exact, so a prediction with the wrong
sign would fail in plain view.

At n = 64 the predictions are:

| Rule | Prediction |
| --- | --- |
| trapezoid, `4/(1+x^2)` | `(h^2/12)(-2)` = -4.06901e-5 |
| Simpson, `4/(1+x^2)` | the bracket is 0: no `h^4` term |
| trapezoid, `exp` | `(h^2/12)(e - 1)` = 3.49585e-5 |
| Simpson, `exp` | `(h^4/180)(e - 1)` = 5.68987e-10 |

`exp_integrand` restates `exp(x)` as an ordinary function, because a symbolic
formal cannot be passed to `exp` at run time; the `expr` serves only the
derivatives. `arctan_integrand` can call its `expr` directly, because the body
is arithmetic.

## The program

```buchar
# `math/02_quadrature_compare` measures two convergence rates and cannot explain
# one of them. This file derives both with `@d` before the quadrature runs, and
# predicts the error to four significant figures or better.
#
# Demonstrates: `@d[x:n]` for a repeated derivative, `@init` folding a
# derivative to a constant at compile time, and a symbolic result used as a
# quantitative prediction rather than as a printed expression.
#
#     integral from 0 to 1 of 4/(1 + x^2) dx = pi
#     integral from 0 to 1 of exp(x) dx      = e - 1
#
# THE PUZZLE `math/02` LEAVES OPEN. Simpson's rule is fourth-order, so halving h
# should divide its error by 16. It does for exp. For 4/(1+x^2) the error falls
# by 64 - a sixth-order rate from a fourth-order rule. That file states the
# reason in its header and works the third derivative out BY HAND:
#
#     f'''(x) = 96x/(1+x^2)^3 - 192x^3/(1+x^2)^4
#     f'''(0) = 0,  f'''(1) = 96/8 - 192/16 = 12 - 12 = 0
#
# Three lines of calculus in a comment, which no one checks and nothing keeps
# true. Here the compiler does it, and the expression printed below is that
# same one - `@d[x:3]` reaches it from `4/(1+x^2)` with nothing else supplied.
#
# WHERE THE RULE COMES FROM. The Euler-Maclaurin formula gives each composite
# rule's error as a series in h whose leading coefficient is a BOUNDARY
# difference of a derivative:
#
#     trapezoid:  T(h) - I  =  (h^2/12)  [f'(1)   - f'(0)]   + O(h^4)
#     Simpson:    S(h) - I  =  (h^4/180) [f'''(1) - f'''(0)] + O(h^6)
#
# with h the width of one interval. The signs matter as much as the sizes: the
# program compares signed errors, computed minus exact, so a prediction with
# the wrong sign would fail in plain view rather than hide inside an `abs`.
#
# So the order a rule ACHIEVES is decided by whether that bracket is zero, and
# the bracket is a question about the integrand that `@d` can answer exactly.
# Both brackets are computed below at compile time; the program that runs holds
# four constants.
#
# THE PREDICTIONS, AND THEY ARE NOT QUALITATIVE. At n = 64, h = 1/64:
#
#     arctan trapezoid   (h^2/12)(-2)        = -4.06901e-5
#     arctan Simpson     bracket is 0        -> the h^4 term is absent
#     exp    trapezoid   (h^2/12)(e-1)       =  3.49585e-5
#     exp    Simpson     (h^4/180)(e-1)      =  5.68987e-10
#
# and the measured errors agree with all three non-zero predictions to four or
# more significant figures, sign included. That is the check: a symbolic
# derivative taken before any quadrature ran said what the quadrature would get
# wrong, and it was right.
#
# THE FIGURES. Given a prefix (`main.exe results/main`), the program draws
# `<prefix>.error.svg` - the four errors against n on decade axes, each
# measured value a marker, each predicted leading term a dashed line in the
# same colour, and a slope -6 guide for the rate no leading term predicts - and
# `<prefix>.prediction.svg`, how far each measurement is from its prediction,
# relative, which falls as h^2 because the gap is the NEXT term of the series.
# Without an argument it prints and draws nothing.

import io.plot.listplot;
import io.text.format;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

type float_fn = def(float) -> float;

# The two integrands, stated symbolically so `@d` can read them.
expr g_arctan(x) = 4. / (1. + x^2.);
expr g_exp(x)    = exp(x);

# The same two as function values for the quadrature. `arctan_integrand` calls
# the `expr` directly, because its body is arithmetic and expands into the call
# site. `exp_integrand` cannot - a symbolic formal may not be passed to `exp` -
# so it restates the body, and the `expr` above serves only the derivatives.
def arctan_integrand(x: float) -> float:
    return g_arctan(x);
::

def exp_integrand(x: float) -> float:
    return exp(x);
::

# Composite trapezoid and Simpson, unchanged from `math/02` so the measurements
# are comparable row for row.
def trapezoid(fn: float_fn, lo: float, hi: float, intervals: int) -> float:
    let h: float = (hi - lo) / float(intervals);
    var total: float = 0.5 * (fn(lo) + fn(hi));
    for i in range(intervals - 1):
        total = total + fn(lo + float(i + 1) * h);
    ::
    return h * total;
::

def simpson(fn: float_fn, lo: float, hi: float, intervals: int) -> float:
    let h: float = (hi - lo) / float(intervals);
    var total: float = fn(lo) + fn(hi);
    for i in range(intervals - 1):
        let x: float = lo + float(i + 1) * h;
        if (i + 1) % 2 == 1:
            total = total + 4.0 * fn(x);
        else:
            total = total + 2.0 * fn(x);
        ::
    ::
    return h * total / 3.0;
::

# One line of the "derived" block: which integrand and derivative, then the
# text the compiler rendered with `@text` while compiling.
def derived(name: string, order: string, value: string) -> void:
    print("  " + fmt_left(name, 12) + fmt_left(order, 7) + value);
::

print("Example 08 - quadrature errors predicted by derivatives @d took");
print(fmt_repeat("=", 72));
print("");

print("The problem");
print("  integral(0,1) 4/(1 + x^2) dx = pi,"
      + "   integral(0,1) exp(x) dx = e - 1,");
print("  by the composite trapezoid and Simpson rules; predict each error");
print("");

print("What the compiler derived");
derived("4/(1+x^2)", "f'   =", @text(@d[x](g_arctan)));
derived("", "f''' =", @text(@d[x:3](g_arctan)));
derived("exp(x)", "f'   =", @text(@d[x](g_exp)));
derived("", "f''' =", @text(@d[x:3](g_exp)));
print("");

# The four boundary differences, each folded to a constant while compiling.
# Nothing below computes a derivative at run time.
let arctan_d1: float = @init[x = 1.](@d[x](g_arctan))
                     - @init[x = 0.](@d[x](g_arctan));
let arctan_d3: float = @init[x = 1.](@d[x:3](g_arctan))
                     - @init[x = 0.](@d[x:3](g_arctan));
let exp_d1: float = @init[x = 1.](@d[x](g_exp))
                  - @init[x = 0.](@d[x](g_exp));
let exp_d3: float = @init[x = 1.](@d[x:3](g_exp))
                  - @init[x = 0.](@d[x:3](g_exp));

print("The boundary differences that decide the order  (folded by @init)");
print("  " + fmt_left("", 12) + fmt_right("f'(1) - f'(0)", 16)
      + fmt_right("f'''(1) - f'''(0)", 20));
print("  " + fmt_repeat("-", 48));
print("  " + fmt_left("4/(1+x^2)", 12) + fmt_right(fmt_fixed(arctan_d1, 6), 16)
      + fmt_right(fmt_fixed(arctan_d3, 6), 20));
print("  " + fmt_left("exp(x)", 12) + fmt_right(fmt_fixed(exp_d1, 6), 16)
      + fmt_right(fmt_fixed(exp_d3, 6), 20) + "   both e - 1");
print("  Euler-Maclaurin:  T - I =  (h^2/12)  [f'(1) - f'(0)]     + O(h^4)");
print("                    S - I =  (h^4/180) [f'''(1) - f'''(0)] + O(h^6)");
print("  a zero bracket removes its term: Simpson on 4/(1+x^2) goes to h^6");
print("");

# Now measure, having predicted. Errors are signed, computed - exact, so the
# prediction is checked in sign as well as in size.
let exact_arctan: float = pi;
let exact_exp: float = exp(1.0) - 1.0;
let levels: int = 10;
var ns: vector[float, levels];
var errors: matrix[float, levels, 4];
for k in range(levels):
    let n: int = 2 * (2 ^ k);
    ns[k] = float(n);
    errors[k, 0] = trapezoid(arctan_integrand, 0.0, 1.0, n) - exact_arctan;
    errors[k, 1] = simpson(arctan_integrand, 0.0, 1.0, n) - exact_arctan;
    errors[k, 2] = trapezoid(exp_integrand, 0.0, 1.0, n) - exact_exp;
    errors[k, 3] = simpson(exp_integrand, 0.0, 1.0, n) - exact_exp;
::

# The leading Euler-Maclaurin term for each rule, built from the folded
# constants: coefficient times h^order.
var coefficient: vector[float, 4] = [arctan_d1 / 12.0, arctan_d3 / 180.0,
                                     exp_d1 / 12.0, exp_d3 / 180.0];
var order: vector[float, 4] = [2., 4., 2., 4.];
var predicted_ratio: vector[string, 4] = ["4", "64", "4", "16"];

print("Measured error, computed - exact");
print("  " + fmt_right("n", 6) + fmt_right("trap 4/(1+x^2)", 17)
      + fmt_right("Simp 4/(1+x^2)", 17) + fmt_right("trap exp", 15)
      + fmt_right("Simp exp", 15));
print("  " + fmt_repeat("-", 70));
for k in range(3, 6):
    print("  " + fmt_right(str(int(ns[k])), 6)
          + fmt_right(fmt_sci(errors[k, 0], 4), 17)
          + fmt_right(fmt_sci(errors[k, 1], 4), 17)
          + fmt_right(fmt_sci(errors[k, 2], 4), 15)
          + fmt_right(fmt_sci(errors[k, 3], 4), 15));
::
var ratio_line: string = "  " + fmt_left("32 -> 64", 6);
var predicted_line: string = "  " + fmt_left("theory", 6);
for j in range(4):
    var w: int = 17;
    if j >= 2:
        w = 15;
    ::
    ratio_line = ratio_line
                 + fmt_right(fmt_fixed(errors[4, j] / errors[5, j], 4), w);
    predicted_line = predicted_line + fmt_right(predicted_ratio[j], w);
::
print(ratio_line);
print(predicted_line);
print("");

print("The leading term as a number, n = 64, against the measured error");
print("  " + fmt_left("rule", 22) + fmt_right("predicted", 14)
      + fmt_right("measured", 14) + fmt_right("relative gap", 14));
print("  " + fmt_repeat("-", 64));
var rule_names: vector[string, 4] = ["trapezoid 4/(1+x^2)", "Simpson 4/(1+x^2)",
                                     "trapezoid exp(x)", "Simpson exp(x)"];
var show_order: vector[int, 4] = [0, 2, 3, 1];
for s in range(4):
    let j: int = show_order[s];
    let predicted: float = coefficient[j] * (1.0 / 64.0) ^ order[j];
    var gap: string = "no h^4 term";
    if predicted != 0.0:
        gap = fmt_sci(abs(errors[5, j] - predicted) / abs(errors[5, j]), 1);
    ::
    print("  " + fmt_left(rule_names[j], 22)
          + fmt_right(fmt_sci(predicted, 4), 14)
          + fmt_right(fmt_sci(errors[5, j], 4), 14) + fmt_right(gap, 14));
::
print("  the gap is the next term of the series, h^2 smaller - h^4 for the");
print("  trapezoid on 4/(1+x^2), whose next term has the zero f''' bracket");

# THE FIGURES, named from the prefix in the first argument.
if argc() >= 1:
    let stem: string = argv(1);
    var colours: vector[string, 4] = ["#3b6ea5", "#2e8b57", "#cc6600",
                                      "#7d3c98"];
    # The errors on decade axes. Their magnitude is drawn; Simpson on
    # 4/(1+x^2) reaches rounding by n = 256, where the error is a few units in
    # the last place of pi and no longer follows any power of h. A measured
    # error with a prediction is a bare marker, so the dashed prediction can be
    # seen running through it; the one without a prediction keeps its line.
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "|computed - exact| against n:  measured markers, dashed"
                + " predictions",
        xlabel = "intervals n", ylabel = "|error|", logx = true, logy = true,
        xmin = 1.5, xmax = 1400., ymin = 1.e-17, ymax = 10.,
        copyright = figure_copyright, licence = figure_licence));
    for j in range(4):
        var ms: vector[float, levels];
        var ps: vector[float, levels];
        for k in range(levels):
            ms[k] = abs(errors[k, j]);
            ps[k] = abs(coefficient[j]) * (1.0 / ns[k]) ^ order[j];
        ::
        var line_width: float = 0.;
        if coefficient[j] == 0.0:
            line_width = 1.3;
        ::
        plot_add(ref p, ns, ms,
                 curve_style(colour = colours[j], width = line_width,
                             marker = 3.5),
                 rule_names[j]);
        if coefficient[j] != 0.0:
            plot_add(ref p, ns, ps,
                     curve_style(colour = colours[j], width = 1.2,
                                 dash = "7,4"),
                     "");
        ::
    ::
    # The rate no leading term predicts: slope -6, through Simpson's measured
    # error on 4/(1+x^2) at n = 8.
    var gx: vector[float, 2] = [4., 256.];
    var gy: vector[float, 2] = [abs(errors[2, 1]) * 16.,
                                abs(errors[2, 1]) * (8. / 256.) ^ 6];
    plot_add(ref p, gx, gy,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "slope -6, the h^6 term");
    let s1: canvas_status = plot_write_svg(p, stem + ".error.svg");

    # How far each measurement is from its prediction, relative. The gap is the
    # next term of the Euler-Maclaurin series, h^2 below the leading one, so it
    # falls along a slope -2 line - until rounding in the measured error takes
    # over, which for Simpson on exp happens first. The trapezoid on 4/(1+x^2)
    # falls along slope -4 instead: its next term carries the f''' bracket,
    # which is the zero that also removed Simpson's leading term. The axis
    # stops at n = 512; past it every gap is rounding.
    var q: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "|measured - predicted| / |measured|",
        xlabel = "intervals n", ylabel = "relative gap",
        logx = true, logy = true, xmin = 1.5, xmax = 700.,
        ymin = 1.e-12, ymax = 1.e3,
        copyright = figure_copyright, licence = figure_licence));
    for j in range(4):
        if coefficient[j] != 0.0:
            var gs: vector[float, levels];
            for k in range(levels):
                let pr: float = coefficient[j] * (1.0 / ns[k]) ^ order[j];
                gs[k] = abs(errors[k, j] - pr) / abs(errors[k, j]);
            ::
            plot_add(ref q, ns, gs,
                     curve_style(colour = colours[j], width = 1.3,
                                 marker = 3.5),
                     rule_names[j]);
        ::
    ::
    var hx: vector[float, 2] = [2., 1024.];
    var hy: vector[float, 2] = [1., (2. / 1024.) ^ 2];
    plot_add(ref q, hx, hy,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "slope -2, the next term h^2 smaller");
    var fx: vector[float, 2] = [2., 256.];
    var fy: vector[float, 2] = [1.e-2, 1.e-2 * (2. / 256.) ^ 4];
    plot_add(ref q, fx, fy,
             curve_style(colour = "#bbbbbb", width = 1., dash = "1,3"),
             "slope -4, when that term vanishes too");
    let s2: canvas_status = plot_write_svg(q, stem + ".prediction.svg");

    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".error.svg", 54)
              + "error against n");
        print("  " + fmt_left(stem + ".prediction.svg", 54)
              + "prediction gap");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 08 - quadrature errors predicted by derivatives @d took
#   ========================================================================
#
#   The problem
#     integral(0,1) 4/(1 + x^2) dx = pi,   integral(0,1) exp(x) dx = e - 1,
#     by the composite trapezoid and Simpson rules; predict each error
#
#   What the compiler derived
#     4/(1+x^2)   f'   = -8 * x / (x^2 + 1)^2
#                 f''' = -192 * x^3 / (x^2 + 1)^4 + 96 * x / (x^2 + 1)^3
#     exp(x)      f'   = exp(x)
#                 f''' = exp(x)
#
#   The boundary differences that decide the order  (folded by @init)
#                    f'(1) - f'(0)   f'''(1) - f'''(0)
#     ------------------------------------------------
#     4/(1+x^2)          -2.000000            0.000000
#     exp(x)              1.718282            1.718282   both e - 1
#     Euler-Maclaurin:  T - I =  (h^2/12)  [f'(1) - f'(0)]     + O(h^4)
#                       S - I =  (h^4/180) [f'''(1) - f'''(0)] + O(h^6)
#     a zero bracket removes its term: Simpson on 4/(1+x^2) goes to h^6
#
#   Measured error, computed - exact
#          n   trap 4/(1+x^2)   Simp 4/(1+x^2)       trap exp       Simp exp
#     ----------------------------------------------------------------------
#         16      -6.5104e-04      -2.3650e-09     5.5930e-04     1.4559e-07
#         32      -1.6276e-04      -3.6957e-11     1.3983e-04     9.1027e-09
#         64      -4.0690e-05      -5.7776e-13     3.4958e-05     5.6897e-10
#     32 -> 64           4.0000          63.9662         4.0000        15.9986
#     theory                4               64              4             16
#
#   The leading term as a number, n = 64, against the measured error
#     rule                       predicted      measured  relative gap
#     ----------------------------------------------------------------
#     trapezoid 4/(1+x^2)      -4.0690e-05   -4.0690e-05       6.8e-10
#     trapezoid exp(x)          3.4959e-05    3.4958e-05       4.1e-06
#     Simpson exp(x)            5.6899e-10    5.6897e-10       2.9e-05
#     Simpson 4/(1+x^2)         0.0000e+00   -5.7776e-13   no h^4 term
#     the gap is the next term of the series, h^2 smaller - h^4 for the
#     trapezoid on 4/(1+x^2), whose next term has the zero f''' bracket
#
# THE LAST TWO BLOCKS ARE THE POINT. The ratios confirm the orders - 4, 64, 4,
# 16, exactly as the brackets predicted - but a ratio only tells you the slope.
# The last block compares the leading Euler-Maclaurin term, computed from a
# symbolic derivative before any quadrature ran, with the error the quadrature
# actually made, sign and all: -4.0690e-05 against -4.0690e-05, 3.4959e-05
# against 3.4958e-05, 5.6899e-10 against 5.6897e-10. They agree to 7e-10, 4e-06
# and 3e-05 relative. The residual is the NEXT term of the series, which is
# smaller by h^2, so the agreement improves as n grows and is not a coincidence
# of these rows; the prediction figure draws it improving along the slope -2
# line until the measured error reaches rounding.
#
# The fourth row is the one `math/02` could not explain. Its bracket,
# f'''(1) - f'''(0), is 0 - not small, exactly 0, because
# `-192x^3/(x^2+1)^4 + 96x/(x^2+1)^3` is 0 at x = 0 by the leading factor of x
# and 0 at x = 1 because 96/8 and 192/16 are both 12. So Simpson's h^4 term is
# absent for this integrand and the h^6 term leads, which is the 64 in the
# ratio row and the 5.78e-13 rather than something near 1e-9 in the error
# table; the error figure shows that curve alone falling along slope -6. The
# same zero reaches the trapezoid too: its second term is (h^4/720) times the
# same bracket, so the trapezoid on 4/(1+x^2) matches its prediction to h^4
# rather than h^2, the steepest line in the prediction figure. The compiler
# reached that by differentiating three times and substituting; nobody checked
# the algebra by hand, and nobody has to when the integrand changes.
#
# WHAT THIS BUYS OVER `math/02`. That file measures and reports. This one
# predicts, then measures, and the prediction is a function of the integrand
# alone - change `g_arctan` to any other smooth expression and the boundary
# differences, the predicted orders and the predicted error all follow it
# without a line of this file being edited. The hand-derived f''' in `math/02`'s
# header would have to be redone, and would silently become a lie if it were
# not.
#
# The derivatives cost the executable nothing. `arctan_d1`, `arctan_d3`,
# `exp_d1` and `exp_d3` are four constants: `@init` folded each one while
# compiling, so the program holds -2, 0, 1.71828... and 1.71828... and never
# differentiates anything.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 08 - quadrature errors predicted by derivatives @d took
========================================================================

The problem
  integral(0,1) 4/(1 + x^2) dx = pi,   integral(0,1) exp(x) dx = e - 1,
  by the composite trapezoid and Simpson rules; predict each error

What the compiler derived
  4/(1+x^2)   f'   = -8 * x / (x^2 + 1)^2
              f''' = -192 * x^3 / (x^2 + 1)^4 + 96 * x / (x^2 + 1)^3
  exp(x)      f'   = exp(x)
              f''' = exp(x)

The boundary differences that decide the order  (folded by @init)
                 f'(1) - f'(0)   f'''(1) - f'''(0)
  ------------------------------------------------
  4/(1+x^2)          -2.000000            0.000000
  exp(x)              1.718282            1.718282   both e - 1
  Euler-Maclaurin:  T - I =  (h^2/12)  [f'(1) - f'(0)]     + O(h^4)
                    S - I =  (h^4/180) [f'''(1) - f'''(0)] + O(h^6)
  a zero bracket removes its term: Simpson on 4/(1+x^2) goes to h^6

Measured error, computed - exact
       n   trap 4/(1+x^2)   Simp 4/(1+x^2)       trap exp       Simp exp
  ----------------------------------------------------------------------
      16      -6.5104e-04      -2.3650e-09     5.5930e-04     1.4559e-07
      32      -1.6276e-04      -3.6957e-11     1.3983e-04     9.1027e-09
      64      -4.0690e-05      -5.7776e-13     3.4958e-05     5.6897e-10
  32 -> 64           4.0000          63.9662         4.0000        15.9986
  theory                4               64              4             16

The leading term as a number, n = 64, against the measured error
  rule                       predicted      measured  relative gap
  ----------------------------------------------------------------
  trapezoid 4/(1+x^2)      -4.0690e-05   -4.0690e-05       6.8e-10
  trapezoid exp(x)          3.4959e-05    3.4958e-05       4.1e-06
  Simpson exp(x)            5.6899e-10    5.6897e-10       2.9e-05
  Simpson 4/(1+x^2)         0.0000e+00   -5.7776e-13   no h^4 term
  the gap is the next term of the series, h^2 smaller - h^4 for the
  trapezoid on 4/(1+x^2), whose next term has the zero f''' bracket

Files
  results/main.error.svg                                error against n
  results/main.prediction.svg                           prediction gap
```

The ratios confirm the orders - 4, 64, 4, 16 - but a ratio only gives a slope.
The last block compares the leading term, computed from a symbolic derivative,
with the error the quadrature actually made: they agree to 7e-10, 4e-6 and
3e-5 relative. The gap is the next term of the series, smaller by `h^2`, so the
agreement improves as n grows.

The fourth row is the one the measuring program could not explain. Its bracket
is exactly zero: `f'''` has a leading factor of `x`, and at `x = 1` its two terms
are 96/8 and 192/16, both 12. So Simpson's `h^4` term is absent for this
integrand and the `h^6` term leads - the 64 in the ratio row. The same zero
reaches the trapezoid's second term, which is `(h^4/720)` times the same bracket,
so the trapezoid on `4/(1+x^2)` matches its prediction to `h^4` rather than
`h^2`.

Change `g_arctan` to any other smooth expression and the boundary differences,
the predicted orders and the predicted errors all follow it without another line
being edited. The derivatives cost the executable nothing: `@init` folded each
to a constant, so the program holds -2, 0, 1.71828... and 1.71828... and never
differentiates anything.

## Results

![The four signed errors against n on decade axes, each measurement a marker and each predicted leading term a dashed line in the same colour, with a slope -6 guide for the rate no leading term predicts.](../../../../../examples/buchar/symbolic/08_quadrature_compare_symbolic/results/main.error.svg)

*Figure 1.* The four signed errors against n on decade axes, each measurement a marker and each predicted leading term a dashed line in the same colour, with a slope -6 guide for the rate no leading term predicts.

![How far each measurement is from its prediction, relative: falling as h^2 because the gap is the next term of the series, and as h^4 for the trapezoid on 4/(1+x^2).](../../../../../examples/buchar/symbolic/08_quadrature_compare_symbolic/results/main.prediction.svg)

*Figure 2.* How far each measurement is from its prediction, relative: falling as h^2 because the gap is the next term of the series, and as h^4 for the trapezoid on 4/(1+x^2).

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
