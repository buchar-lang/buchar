<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Three quadrature rules and the order each achieves

Three integration rules are applied to two smooth integrands, and the order of
convergence of each is measured from its errors rather than quoted. On one
integrand the measurement agrees with the textbook. On the other, two
fourth-order rules converge at sixth order, and the reason is a derivative that
happens to vanish.

## What it demonstrates

- An integrand passed as a `def(float) -> float` value, so one table compares
  rules rather than programs.
- A `void` reporting function reused across integrands.
- Vector literals as a table of constants: the five-point Gauss nodes and
  weights.
- An order of convergence measured from the errors, printed per refinement and
  drawn on log-log axes against slope guides.

## The integrals and the rules

```text
integral from 0 to 1 of 4 / (1 + x^2) dx = 4 arctan(1) = pi
integral from 0 to 1 of exp(x) dx        = e - 1
```

| Rule | Over n subintervals of width h = 1/n | Error |
| --- | --- | --- |
| trapezoid | a straight line across each subinterval | O(h^2) |
| Simpson | a parabola across each pair of subintervals | O(h^4) |
| Gauss-2 | two points per pair, placed where a straight-line fit's error cancels | O(h^4) |

Each row of the table doubles n and so halves h, and a rule of order p divides
its error by 2^p. The `p` column is that exponent measured:
`p = log2(error at n/2 / error at n)`.

The first integral is the pi of [Two ways to compute pi](../basic/03_machin_pi.md),
reached the other way. That program sums the arctangent series and needs two
million terms at x = 1; this one integrates the series' own derivative and is
finished in tens of points. A series converges at the rate its terms shrink, a
quadrature rule at the rate its error term does, and for a smooth integrand that
is far faster.

## The order is a floor, not a promise

Both fourth-order rules have an `h^4` error term proportional to
`f'''(1) - f'''(0)`. For `f = 4/(1+x^2)` that difference is exactly zero:

```text
f'''(x) = 96x/(1+x^2)^3 - 192x^3/(1+x^2)^4
f'''(0) = 0,   f'''(1) = 96/8 - 192/16 = 12 - 12 = 0
```

So the leading term is absent, and the `h^6` term leads. Nothing in the program
knows this; it falls out of the measurement, which is why `exp` is there too:
it has no such cancellation and reports the textbook orders.
[Generated quadrature formulas](../symbolic/08_quadrature_compare_symbolic.md)
has the compiler take that third derivative instead.

Both integrands are analytic on `[0, 1]`, so every rule converges at its full
order. None of these orders survives a kink in the integrand.

## The program

```buchar
# Three quadrature rules on two integrands, and the order each one actually
# achieves - which is not always the order it is guaranteed.
#
# Demonstrates: an integrand passed as a `def(float) -> float` value, so one
# table compares rules rather than programs; a `void` reporting function reused
# across integrands; vector literals as a table of constants; and an order of
# convergence measured from the errors, printed per refinement and drawn on
# log-log axes against slope guides.
#
#     integral from 0 to 1 of 4 / (1 + x^2) dx = 4 arctan(1) = pi
#     integral from 0 to 1 of exp(x) dx        = e - 1
#
# The first is the same pi as `basic/03_machin_pi`, reached the other way. That
# program sums the arctangent series and needs two million terms at x = 1; this
# one integrates the series' own derivative and is finished in tens of points.
# The two files together are the argument for quadrature: a series converges at
# the rate its terms shrink, and a quadrature rule at the rate its error term
# does, which for a smooth integrand is far faster.
#
# THE THREE RULES, over n subintervals of width h = 1/n:
#
#   trapezoid   a straight line across each subinterval; error O(h^2)
#   Simpson     a parabola across each PAIR of subintervals; error O(h^4)
#   Gauss-2     two points per pair of subintervals, placed where the error
#               of a straight-line fit cancels; error O(h^4)
#
# A Gauss rule with m points integrates every polynomial of degree 2m-1
# exactly, against m-1 for a rule on equally spaced points. The last lines of
# output are what that is worth: five chosen points beat sixty-five equally
# spaced ones by three orders of magnitude.
#
# THE ORDER COLUMN. Each row doubles n, so it halves h, and a rule of order p
# divides its error by 2^p. The column p after each error is that exponent,
# measured: p = log2(error at n/2 / error at n).
#
# THE ORDER IS A FLOOR, NOT A PROMISE. Halving h should divide the trapezoid
# error by 4 and the other two by 16 - p = 2, 4, 4. It does for exp, and it
# does not for 4/(1+x^2), where both fourth-order rules improve by 64 instead,
# p = 6 - a sixth-order rate from a fourth-order rule. Both rules' h^4 error
# term is proportional to
#
#     f'''(1) - f'''(0)
#
# and for f = 4/(1+x^2) that difference is exactly zero:
#
#     f'''(x) = 96x/(1+x^2)^3 - 192x^3/(1+x^2)^4
#     f'''(0) = 0,   f'''(1) = 96/8 - 192/16 = 12 - 12 = 0
#
# so the leading term is absent and the h^6 term is left to lead. Nothing in
# the program knows this; it falls out of the measurement, which is why the
# second integrand is here - exp has no such cancellation and reports the
# textbook 4 and 16. (`symbolic/08_quadrature_compare_symbolic` has the
# compiler take that third derivative instead of this comment.)
#
# THE INTEGRANDS ARE SMOOTH AND THAT MATTERS. Both are analytic on [0, 1], so
# every rule converges at its full order. None of these orders survives a kink;
# a rule chosen for a smooth function and applied to a rough one reports an
# answer with no digits in it.
#
# THE FIGURES. Run with one argument, a prefix, the program draws one figure
# per integrand: the error of each rule against the number of function
# evaluations it spent, from n = 2 to n = 1024, on log-log axes. A rule of
# order p is a line of slope -p there, and dashed guides of slope -2, -4 and
# -6 are drawn through the data at n = 16 so the eye can tell 4 from 6. The
# 5-point Gauss rule is the single point at five evaluations. The curves flatten
# near 1e-15, where the error has reached the rounding of the sum itself and
# no rule can go further. `tests/examples/check_examples.py` runs this as
# `main.exe results/main` from this directory and keeps the console beside the
# figures under `results/`.

import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

type float_fn = def(float) -> float;

def arctan_integrand(x: float) -> float:
    return 4.0 / (1.0 + x^2);
::

def exp_integrand(x: float) -> float:
    return exp(x);
::

# Composite trapezoid: the two ends count once, every interior node twice.
def trapezoid(fn: float_fn, lo: float, hi: float, intervals: int) -> float:
    let h: float = (hi - lo) / float(intervals);
    var total: float = 0.5 * (fn(lo) + fn(hi));
    for i in range(intervals - 1):
        total = total + fn(lo + float(i + 1) * h);
    ::
    return h * total;
::

# Composite Simpson: interior nodes alternate weight 4 and 2, which is the
# parabola through each consecutive triple written as one sum. `intervals`
# must be even, since the parabolas are fitted in pairs.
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

# Composite two-point Gauss-Legendre: two nodes per panel, at the panel centre
# plus and minus half a width times 1/sqrt(3), equally weighted. Those
# positions are not a choice - they are where a two-point rule integrates every
# cubic exactly, and no other pair does.
def gauss2(fn: float_fn, lo: float, hi: float, panels: int) -> float:
    let offset: float = 0.5773502691896257;
    let h: float = (hi - lo) / float(panels);
    let half: float = 0.5 * h;
    var total: float = 0.0;
    for i in range(panels):
        let centre: float = lo + (float(i) + 0.5) * h;
        total = total + fn(centre - half * offset) + fn(centre + half * offset);
    ::
    return half * total;
::

# One five-point Gauss-Legendre rule over the whole interval, from the standard
# table on [-1, 1] mapped onto [lo, hi]. Exact for every polynomial up to
# degree nine.
def gauss5(fn: float_fn, lo: float, hi: float) -> float:
    var nodes: vector[float, 5] = [-0.9061798459386640, -0.5384693101056831,
                                   0.0,
                                   0.5384693101056831, 0.9061798459386640];
    var weights: vector[float, 5] = [0.2369268850561891, 0.4786286704993665,
                                     0.5688888888888889,
                                     0.4786286704993665, 0.2369268850561891];
    let centre: float = 0.5 * (lo + hi);
    let half: float = 0.5 * (hi - lo);
    var total: float = 0.0;
    for i in range(5):
        total = total + weights[i] * fn(centre + half * nodes[i]);
    ::
    return half * total;
::

# The three errors at n subintervals: n for the two equally spaced rules, n/2
# panels for Gauss-2, so each spends about the same number of function
# evaluations - n + 1 for the first two, n for the third.
def rule_errors(fn: float_fn, exact: float, n: int) -> vector[float, 3]:
    var errors: vector[float, 3];
    errors[0] = abs(trapezoid(fn, 0.0, 1.0, n) - exact);
    errors[1] = abs(simpson(fn, 0.0, 1.0, n) - exact);
    errors[2] = abs(gauss2(fn, 0.0, 1.0, n // 2) - exact);
    return errors;
::

# The measured order between two errors a halving of h apart.
def order_of(coarse: float, fine: float) -> float:
    return log2(coarse / fine);
::

# The error table for one integrand, n = 4 to 64. Each error is followed by
# the order it shows against the row above, and the line under the table
# names the three orders at the finest step and what they mean.
def error_table(fn: float_fn, exact: float, note: string) -> void:
    print("  " + fmt_right("n", 6)
          + fmt_right("trapezoid", 14) + fmt_right("p", 6)
          + fmt_right("Simpson", 14) + fmt_right("p", 6)
          + fmt_right("Gauss-2", 14) + fmt_right("p", 6));
    print("  " + fmt_repeat("-", 66));
    var previous: vector[float, 3];
    var orders: vector[float, 3];
    var intervals: int = 4;
    for row in range(5):
        let errors: vector[float, 3] = rule_errors(fn, exact, intervals);
        var line: string = "  " + fmt_right(str(intervals), 6);
        for r in range(3):
            line = line + fmt_right(fmt_sci(errors[r], 2), 14);
            if row > 0:
                orders[r] = order_of(previous[r], errors[r]);
                line = line + fmt_right(fmt_fixed(orders[r], 2), 6);
            else:
                if r < 2:
                    line = line + fmt_repeat(" ", 6);
                ::
            ::
        ::
        print(line);
        previous = errors;
        intervals = intervals * 2;
    ::
    print("  orders at n = 64: " + fmt_fixed(orders[0], 2) + ", "
          + fmt_fixed(orders[1], 2) + ", " + fmt_fixed(orders[2], 2)
          + " - " + note);
::

# One line of the rule list: name, what it fits, its order, what it costs.
def rule_line(name: string, fit: string, order: string, cost: string) -> void:
    print("  " + fmt_left(name, 12) + fmt_left(fit, 38) + fmt_left(order, 9)
          + cost);
::

print("Example 02 - three quadrature rules, and the order each one achieves");
print(fmt_repeat("=", 72));
print("");

print("The rules, over n subintervals of width h = 1/n");
rule_line("trapezoid", "a straight line on each subinterval", "O(h^2)",
          "n + 1 points");
rule_line("Simpson", "a parabola on each pair", "O(h^4)", "n + 1 points");
rule_line("Gauss-2", "two placed points on each pair", "O(h^4)", "n points");
print("  p = log2(error at n/2 / error at n): halving h divides the error "
      + "by 2^p");
print("");

print("4/(1+x^2) on [0, 1] = pi = 3.141592653589793");
error_table(arctan_integrand, pi, "6, not 4: f'''(1) - f'''(0) = 0 here");
print("");

let exp_exact: float = e - 1.0;
print("exp(x) on [0, 1] = e - 1 = 1.718281828459045");
error_table(exp_integrand, exp_exact, "the textbook 2, 4, 4");
print("");

# What a node is worth when it is placed rather than counted.
let g5: float = gauss5(arctan_integrand, 0.0, 1.0);
let t64: float = trapezoid(arctan_integrand, 0.0, 1.0, 64);
print("Placed points against counted ones, 4/(1+x^2)");
print("  " + fmt_left("rule", 24) + fmt_right("value", 19)
      + fmt_right("error", 11) + fmt_right("evaluations", 13));
print("  " + fmt_repeat("-", 67));
print("  " + fmt_left("5-point Gauss", 24) + fmt_right(fmt_fixed(g5, 15), 19)
      + fmt_right(fmt_sci(abs(g5 - pi), 2), 11) + fmt_right("5", 13));
print("  " + fmt_left("64-interval trapezoid", 24)
      + fmt_right(fmt_fixed(t64, 15), 19)
      + fmt_right(fmt_sci(abs(t64 - pi), 2), 11) + fmt_right("65", 13));
print("  a thirteenth of the evaluations, three orders of magnitude less "
      + "error");

# ------------------------------------------------------------- the figures

# One integrand's figure: each rule's error against the evaluations it spent,
# n = 2 to 1024, with the guides and the one 5-point Gauss value.
def order_figure(fn: float_fn, exact: float, title: string,
                 path: string) -> canvas_status:
    let rows: int = 10;
    var evals: matrix[float, rows, 3];
    var errors: matrix[float, rows, 3];
    var intervals: int = 2;
    for row in range(rows):
        let e3: vector[float, 3] = rule_errors(fn, exact, intervals);
        for r in range(3):
            errors[row, r] = e3[r];
        ::
        evals[row, 0] = float(intervals + 1);
        evals[row, 1] = float(intervals + 1);
        evals[row, 2] = float(intervals);
        intervals = intervals * 2;
    ::

    # The range is fixed, with headroom above the data for the legend.
    var p: plot = plot_new(plot_options(
        width = 720., height = 440., title = title,
        xlabel = "function evaluations", ylabel = "|error|",
        logx = true, logy = true, xmin = 1.5, xmax = 3000.,
        ymin = 1.e-17, ymax = 1.e4, yticks = 11,
        copyright = figure_copyright, licence = figure_licence));

    # The guides, through the data at n = 16 (row 3): slope -2 through the
    # trapezoid, slopes -4 and -6 through Simpson.
    let x_trap: float = evals[3, 0];
    let y_trap: float = errors[3, 0];
    let x_simp: float = evals[3, 1];
    let y_simp: float = errors[3, 1];
    var gx: vector[float, 2] = [1.5, 3000.];
    var g2: vector[float, 2] = [y_trap * (x_trap / 1.5) ^ 2,
                                y_trap * (x_trap / 3000.) ^ 2];
    var g4: vector[float, 2] = [y_simp * (x_simp / 1.5) ^ 4,
                                y_simp * (x_simp / 3000.) ^ 4];
    var g6: vector[float, 2] = [y_simp * (x_simp / 1.5) ^ 6,
                                y_simp * (x_simp / 3000.) ^ 6];
    plot_add(ref p, gx, g2,
             curve_style(colour = "#bbbbbb", width = 1., dash = "1,3"),
             "slope -2");
    plot_add(ref p, gx, g4,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "slope -4");
    plot_add(ref p, gx, g6,
             curve_style(colour = "#666666", width = 1., dash = "7,4"),
             "slope -6");

    var colours: list[string] = ["#3b6ea5", "#2e8b57", "#cc6600"];
    var names: list[string] = ["trapezoid", "Simpson", "Gauss-2"];
    for r in range(3):
        # A zero error has no place on a decade axis, so it is left out.
        var kept: int = 0;
        for row in range(rows):
            if errors[row, r] > 0.:
                kept = kept + 1;
            ::
        ::
        var xs: vector[float, kept];
        var ys: vector[float, kept];
        var j: int = 0;
        for row in range(rows):
            if errors[row, r] > 0.:
                xs[j] = evals[row, r];
                ys[j] = errors[row, r];
                j = j + 1;
            ::
        ::
        plot_add(ref p, xs, ys,
                 curve_style(colour = colours[r], width = 1.4, marker = 3.5),
                 names[r]);
    ::

    var gauss_x: vector[float, 1] = [5.];
    var gauss_y: vector[float, 1] = [abs(gauss5(fn, 0.0, 1.0) - exact)];
    plot_add(ref p, gauss_x, gauss_y,
             curve_style(colour = "#7d3c98", width = 1.4, marker = 5.),
             "5-point Gauss");
    return plot_write_svg(p, path);
::

if argc() >= 1:
    let stem: string = argv(1);
    let s1: canvas_status = order_figure(arctan_integrand, pi,
        "error against cost,  4/(1+x^2) on [0, 1]", stem + ".arctan.svg");
    let s2: canvas_status = order_figure(exp_integrand, exp_exact,
        "error against cost,  exp(x) on [0, 1]", stem + ".exp.svg");
    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".arctan.svg", 54) + "orders, 4/(1+x^2)");
        print("  " + fmt_left(stem + ".exp.svg", 54) + "orders, exp(x)");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 02 - three quadrature rules, and the order each one achieves
#   ========================================================================
#
#   The rules, over n subintervals of width h = 1/n
#     trapezoid   a straight line on each subinterval   O(h^2)   n + 1 points
#     Simpson     a parabola on each pair               O(h^4)   n + 1 points
#     Gauss-2     two placed points on each pair        O(h^4)   n points
#     p = log2(error at n/2 / error at n): halving h divides the error by 2^p
#
#   4/(1+x^2) on [0, 1] = pi = 3.141592653589793
#          n     trapezoid     p       Simpson     p       Gauss-2     p
#     ------------------------------------------------------------------
#          4      1.04e-02            2.40e-05            1.72e-05
#          8      2.60e-03  2.00      1.51e-07  7.31      1.07e-07  7.33
#         16      6.51e-04  2.00      2.36e-09  6.00      1.68e-09  6.00
#         32      1.63e-04  2.00      3.70e-11  6.00      2.63e-11  6.00
#         64      4.07e-05  2.00      5.78e-13  6.00      4.11e-13  6.00
#     orders at n = 64: 2.00, 6.00, 6.00 - 6, not 4: f'''(1) - f'''(0) = 0 here
#
#   exp(x) on [0, 1] = e - 1 = 1.718281828459045
#          n     trapezoid     p       Simpson     p       Gauss-2     p
#     ------------------------------------------------------------------
#          4      8.94e-03            3.70e-05            2.47e-05
#          8      2.24e-03  2.00      2.33e-06  3.99      1.55e-06  3.99
#         16      5.59e-04  2.00      1.46e-07  4.00      9.71e-08  4.00
#         32      1.40e-04  2.00      9.10e-09  4.00      6.07e-09  4.00
#         64      3.50e-05  2.00      5.69e-10  4.00      3.79e-10  4.00
#     orders at n = 64: 2.00, 4.00, 4.00 - the textbook 2, 4, 4
#
#   Placed points against counted ones, 4/(1+x^2)
#     rule                                  value      error  evaluations
#     -------------------------------------------------------------------
#     5-point Gauss             3.141592639884753   1.37e-08            5
#     64-interval trapezoid     3.141551963485654   4.07e-05           65
#     a thirteenth of the evaluations, three orders of magnitude less error
#
# READ THE p COLUMNS DOWN. The trapezoid rule reads 2.00 on both integrands:
# every halving of h divides its error by 4. Simpson and Gauss-2 read 4.00 on
# exp - a factor of 16 - and 6.00 on 4/(1+x^2), a factor of 64. The 7.3 in the
# first arctangent row is the terms beyond h^6 still competing at n = 8; one
# row later only h^6 is left. That is the whole lesson of the header, measured.
#
# READ A ROW ACROSS and the comparison is between rules at equal cost: at n = 64
# the trapezoid rule has spent 65 evaluations to reach 4e-5, Simpson 65 to
# reach 6e-13, and Gauss-2 64 to reach 4e-13. The two fourth-order rules share
# an order and differ by a constant of about 1.4 in favour of Gauss.
#
# The last block is the same comparison at the other end of the scale. Five
# Gauss points reach 1.4e-8 where sixty-five equally spaced points reach 4.1e-5
# - three orders of magnitude for a thirteenth of the work, on an integrand
# smooth enough for the high-degree exactness to be worth anything.
#
# THE FIGURES say it with slopes. On `main.arctan.svg` the Simpson and Gauss-2
# points run along the slope -6 guide until about 1e-15, where they meet the
# rounding floor and stop falling; on `main.exp.svg` they run along slope -4,
# and the trapezoid points lie on slope -2 in both.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 02 - three quadrature rules, and the order each one achieves
========================================================================

The rules, over n subintervals of width h = 1/n
  trapezoid   a straight line on each subinterval   O(h^2)   n + 1 points
  Simpson     a parabola on each pair               O(h^4)   n + 1 points
  Gauss-2     two placed points on each pair        O(h^4)   n points
  p = log2(error at n/2 / error at n): halving h divides the error by 2^p

4/(1+x^2) on [0, 1] = pi = 3.141592653589793
       n     trapezoid     p       Simpson     p       Gauss-2     p
  ------------------------------------------------------------------
       4      1.04e-02            2.40e-05            1.72e-05
       8      2.60e-03  2.00      1.51e-07  7.31      1.07e-07  7.33
      16      6.51e-04  2.00      2.36e-09  6.00      1.68e-09  6.00
      32      1.63e-04  2.00      3.70e-11  6.00      2.63e-11  6.00
      64      4.07e-05  2.00      5.78e-13  6.00      4.11e-13  6.00
  orders at n = 64: 2.00, 6.00, 6.00 - 6, not 4: f'''(1) - f'''(0) = 0 here

exp(x) on [0, 1] = e - 1 = 1.718281828459045
       n     trapezoid     p       Simpson     p       Gauss-2     p
  ------------------------------------------------------------------
       4      8.94e-03            3.70e-05            2.47e-05
       8      2.24e-03  2.00      2.33e-06  3.99      1.55e-06  3.99
      16      5.59e-04  2.00      1.46e-07  4.00      9.71e-08  4.00
      32      1.40e-04  2.00      9.10e-09  4.00      6.07e-09  4.00
      64      3.50e-05  2.00      5.69e-10  4.00      3.79e-10  4.00
  orders at n = 64: 2.00, 4.00, 4.00 - the textbook 2, 4, 4

Placed points against counted ones, 4/(1+x^2)
  rule                                  value      error  evaluations
  -------------------------------------------------------------------
  5-point Gauss             3.141592639884753   1.37e-08            5
  64-interval trapezoid     3.141551963485654   4.07e-05           65
  a thirteenth of the evaluations, three orders of magnitude less error

Files
  results/main.arctan.svg                               orders, 4/(1+x^2)
  results/main.exp.svg                                  orders, exp(x)
```

Read the `p` columns down. The trapezoid rule reads 2.00 on both integrands.
Simpson and Gauss-2 read 4.00 on `exp` - a factor of 16 per halving - and 6.00
on `4/(1+x^2)`, a factor of 64. The 7.3 in the first arctangent row is the terms
beyond `h^6` still competing at n = 8; one row later only `h^6` is left.

Read a row across and the comparison is between rules at equal cost. At n = 64
the trapezoid rule has spent 65 evaluations to reach 4e-5, Simpson 65 to reach
6e-13, and Gauss-2 64 to reach 4e-13. The last block compares at the other end
of the scale: a Gauss rule with m points integrates every polynomial of degree
2m - 1 exactly, and five placed points beat sixty-five equally spaced ones by
three orders of magnitude.

## Results

![The error of each rule against the function evaluations it spent, 4/(1+x^2) on decade axes: Simpson and Gauss-2 run along the slope -6 guide until the rounding floor near 1e-15; the 5-point Gauss rule is the single point at five evaluations.](../../../../../examples/buchar/math/02_quadrature_compare/results/main.arctan.svg)

*Figure 1.* The error of each rule against the function evaluations it spent, 4/(1+x^2) on decade axes: Simpson and Gauss-2 run along the slope -6 guide until the rounding floor near 1e-15; the 5-point Gauss rule is the single point at five evaluations.

![The same for exp(x): the fourth-order rules run along slope -4, the trapezoid along slope -2.](../../../../../examples/buchar/math/02_quadrature_compare/results/main.exp.svg)

*Figure 2.* The same for exp(x): the fourth-order rules run along slope -4, the trapezoid along slope -2.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
