<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Taylor polynomials written by the compiler

The compiler writes out the Taylor polynomials of `exp(x)` of orders 2, 4, 6 and
8 while it compiles the program. The program then runs them against the
library's `exp` across `[-1, 1]`, and the largest gap it measures is the sum of
the terms each polynomial left out - mostly the first of them.

## What it demonstrates

- `@series[x = 0., order = n](exp(x))`, which takes the limit that defines each
  coefficient while compiling and writes out the polynomial, keeping `k!` as an
  explicit divisor so the result reads as a Taylor series.
- `@text`, which renders the derived polynomial as a string.
- A symbolic expression called at run time. A truncated series is a polynomial,
  and a polynomial applies no function to its formal, so `taylor8(t)` is an
  ordinary run-time call: the polynomial expanded at the call site.

The executable contains the polynomials and nothing else: no factorials computed
at run time, no loop accumulating terms, no series object. The order has to be
known while compiling - a run-time variable cannot decide how many terms are
written out - which is why the four orders are four declarations.

## The number to check

```text
exp(x) = 1 + x + x^2/2! + x^3/3! + ... + x^n/n! + remainder
```

The error of a truncated series is the sum of the terms left out. Past `x^8`, at
`x = 1`, that is

```text
1/9! + 1/10! + 1/11! + ... = 2.75573e-6 + 2.75573e-7 + 2.50521e-8 + ...
                           = 3.05862e-6
```

and 3.05862e-6 is the largest deviation the sweep reports. The first omitted
term alone accounts for 90% of it.

At `x = -1` the omitted terms alternate in sign and partly cancel, so the gap
there is 2.50e-6 rather than 3.06e-6. An alternating tail is bounded by its
first term; a positive one is not.

## The program

```buchar
# Taylor polynomials built by the compiler, then run against the real `exp`
# across [-1, 1] to see how far apart they get.
#
# Demonstrates: `@series`, `@text`, and a symbolic expression that DOES evaluate
# at run time - because a truncated series is a polynomial, and a polynomial
# applies no function to its formal.
#
#     exp(x) = 1 + x + x^2/2! + x^3/3! + ... + x^n/n! + remainder
#
# WHAT THE COMPILER DOES AND WHAT THE PROGRAM DOES. `@series` runs while
# compiling: it takes the limit that defines each coefficient and writes out the
# polynomial. The executable contains that polynomial and nothing else - no
# factorials computed at run time, no loop accumulating terms, no series object.
# What it does contain is a `def`-free expression expanded at each call site,
# which is why `taylor8(t)` below is a run-time call at all.
#
# THE NUMBER TO CHECK. The error of a truncated Taylor series is the sum of the
# terms left out. Dropping everything past x^8 leaves, at x = 1,
#
#     1/9! + 1/10! + 1/11! + ... = 2.75573e-6 + 2.75573e-7 + 2.50521e-8 + ...
#                                = 3.05862e-6
#
# and 3.05862e-6 is what the sweep reports as its largest deviation, reached at
# the right-hand end. The first omitted term alone, 1/9! = 2.75573e-6, already
# accounts for 90% of it: that is what "the remainder is dominated by the first
# term dropped" means, measured rather than asserted. The table does the same
# for orders 2, 4 and 6, and the ratio column shows the first term's share
# growing with the order.
#
# WHY THE ERROR IS WORST AT +1 AND NOT AT -1. At x = -1 the omitted terms
# alternate in sign and cancel each other:
#
#     -1/9! + 1/10! - 1/11! + ... = -2.50526e-6
#
# so the gap there is 2.50e-6 rather than 3.06e-6. An alternating tail is
# bounded by its first term; a positive one is not. The program prints both ends
# so the asymmetry is visible.
#
# THE FIGURES. Given a prefix (`main.exe results/main`), the program draws
# `<prefix>.polynomials.svg` - the four polynomials against `exp` on [-3, 3],
# where they visibly peel away from it - and `<prefix>.error.svg`, the error of
# each across [-1, 1] on a decade axis. Without an argument it prints and draws
# nothing.

import io.plot.listplot;
import io.text.format;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# Four truncations of the same function, so the cost of each order is visible.
# `@series[x = 0., order = n]` expands about zero and keeps every term through
# x^n; `k!` stays an explicit divisor rather than being folded to a decimal,
# which is why the printed form is readable as a Taylor series.
expr taylor2(x) = @series[x = 0., order = 2](exp(x));
expr taylor4(x) = @series[x = 0., order = 4](exp(x));
expr taylor6(x) = @series[x = 0., order = 6](exp(x));
expr taylor8(x) = @series[x = 0., order = 8](exp(x));

# The polynomial of a chosen order, as a run-time function. Each branch is the
# compiler's polynomial expanded in place; nothing here sums a series.
def taylor(order: int, t: float) -> float:
    if order == 2:
        return taylor2(t);
    ::
    if order == 4:
        return taylor4(t);
    ::
    if order == 6:
        return taylor6(t);
    ::
    return taylor8(t);
::

# One derived polynomial, broken before a `+` so it fits the console. The text
# is what `@text` rendered while compiling; the program only folds it.
def show_series(name: string, text: string) -> void:
    let room: int = 64;
    var lead: string = "  " + fmt_left(name, 8);
    var rest: string = text;
    while rest.len > room:
        var cut: int = room;
        while (cut > 0) and (string[cut..cut + 2](rest) != " + "):
            cut = cut - 1;
        ::
        print(lead + string[0..cut - 1](rest));
        rest = string[cut + 1..](rest);
        lead = "  " + fmt_left("", 10);
    ::
    print(lead + rest);
::

print("Example 02 - Taylor polynomials of exp(x), written by the compiler");
print(fmt_repeat("=", 72));
print("");

print("The problem");
print("  approximate exp(x) on [-1, 1] by its Taylor polynomial about x = 0");
print("");

print("What the compiler derived  (@series[x = 0., order = n](exp(x)))");
show_series("T2(x) =", @text(taylor2(x)));
show_series("T4(x) =", @text(taylor4(x)));
show_series("T6(x) =", @text(taylor6(x)));
show_series("T8(x) =", @text(taylor8(x)));
print("");

# The sweep. 201 points across [-1, 1], each one comparing a polynomial the
# compiler wrote with the run-time `exp` from the maths library.
let samples: int = 201;
var orders: vector[int, 4] = [2, 4, 6, 8];

print("Largest deviation from exp over " + str(samples)
      + " points in [-1, 1]");
print("  " + fmt_right("order", 6) + fmt_right("max |T_n - exp|", 18)
      + fmt_right("at x", 8) + fmt_right("1/(n+1)!", 12)
      + fmt_right("ratio", 10));
print("  " + fmt_repeat("-", 54));
for m in range(4):
    let order: int = orders[m];
    var worst: float = 0.0;
    var worst_at: float = 0.0;
    for i in range(samples):
        let t: float = -1.0 + 2.0 * float(i) / float(samples - 1);
        let gap: float = abs(taylor(order, t) - exp(t));
        if gap > worst:
            worst = gap;
            worst_at = t;
        ::
    ::
    # The first term the series threw away, 1/(n+1)!, to compare with the
    # measured error.
    var factorial: float = 1.0;
    for k in range(order + 1):
        factorial = factorial * float(k + 1);
    ::
    print("  " + fmt_right(str(order), 6) + fmt_right(fmt_sci(worst, 3), 18)
          + fmt_right(fmt_fixed(worst_at, 2), 8)
          + fmt_right(fmt_sci(1.0 / factorial, 3), 12)
          + fmt_right(fmt_fixed(worst * factorial, 4), 10));
::
print("  ratio = error / first dropped term; the whole tail over its first"
      + " term");
print("  is 1 + 1/(n+2) + 1/((n+2)(n+3)) + ..., so it falls towards 1");
print("");

# The two ends, printed separately, because their tails behave differently.
print("The ends of the interval, order 8");
print("  " + fmt_right("x", 6) + fmt_right("T8(x)", 22)
      + fmt_right("exp(x)", 22) + fmt_right("gap", 12));
print("  " + fmt_repeat("-", 62));
var ends: vector[float, 3] = [-1.0, 0.0, 1.0];
for j in range(3):
    let t: float = ends[j];
    print("  " + fmt_right(fmt_fixed(t, 2), 6)
          + fmt_right(fmt_fixed(taylor8(t), 16), 22)
          + fmt_right(fmt_fixed(exp(t), 16), 22)
          + fmt_right(fmt_sci(taylor8(t) - exp(t), 2), 12));
::
print("  at -1 the dropped terms alternate and partly cancel; at +1 they add");
print("  at 0 every term past the constant vanishes, so the gap is exactly 0");

# THE FIGURES, named from the prefix in the first argument. The polynomials are
# ordinary run-time calls, so they are sampled here like any function.
if argc() >= 1:
    let stem: string = argv(1);
    var colours: vector[string, 4] = ["#3b6ea5", "#2e8b57", "#cc6600",
                                      "#7d3c98"];
    let fine: int = 241;
    var xs: vector[float, fine];
    var ys: vector[float, fine];
    for i in range(fine):
        xs[i] = -3.5 + 6.0 * float(i) / float(fine - 1);
        ys[i] = exp(xs[i]);
    ::
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "exp(x) and its Taylor polynomials about 0",
        xlabel = "x", ylabel = "y", xmin = -3.5, xmax = 2.5,
        ymin = -2., ymax = 20.,
        copyright = figure_copyright, licence = figure_licence));
    for m in range(4):
        var ts: vector[float, fine];
        for i in range(fine):
            ts[i] = taylor(orders[m], xs[i]);
        ::
        plot_add(ref p, xs, ts, curve_style(colour = colours[m], width = 1.5),
                 "T" + str(orders[m]));
    ::
    plot_add(ref p, xs, ys,
             curve_style(colour = "#c0392b", width = 1.8, dash = "7,4"),
             "exp");
    # The interval the sweep measures, marked so the figure and the table
    # talk about the same x.
    plot_epilog_line(ref p, -1., -2., -1., 20., "#999999", 1.);
    plot_epilog_line(ref p, 1., -2., 1., 20., "#999999", 1.);
    plot_epilog_text(ref p, 0., 18., "measured on [-1, 1]", "#555555", 12.);
    let s1: canvas_status = plot_write_svg(p, stem + ".polynomials.svg");

    # The error on a decade axis. Near x = 0 the polynomials agree with `exp`
    # to the last bit or within a few units of rounding, and neither a zero nor
    # rounding noise says anything about the series, so an error below 1e-15 is
    # left out and the curve breaks there. Each curve is named beside itself
    # rather than in a legend, which would sit on the curves at the right.
    let pts: int = 401;
    var ex: vector[float, pts];
    for i in range(pts):
        ex[i] = -1.0 + 2.0 * float(i) / float(pts - 1);
    ::
    var q: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "|T_n(x) - exp(x)| on [-1, 1]",
        xlabel = "x", ylabel = "|error|   (below 1e-15 not drawn)",
        logy = true, xmin = -1., xmax = 1., ymin = 1.e-16, ymax = 1.,
        legend = false,
        copyright = figure_copyright, licence = figure_licence));
    for m in range(4):
        var gs: vector[float, pts];
        for i in range(pts):
            gs[i] = abs(taylor(orders[m], ex[i]) - exp(ex[i]));
            if gs[i] < 1.e-15:
                gs[i] = 0.;
            ::
        ::
        plot_add(ref q, ex, gs, curve_style(colour = colours[m], width = 1.4),
                 "order " + str(orders[m]));
        # The label sits a little below its curve at x = -0.6, sample 80.
        plot_epilog_text(ref q, -0.6, gs[80] / 30., "order " + str(orders[m]),
                         colours[m], 12.);
    ::
    let s2: canvas_status = plot_write_svg(q, stem + ".error.svg");

    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".polynomials.svg", 54)
              + "T2 .. T8 against exp");
        print("  " + fmt_left(stem + ".error.svg", 54)
              + "the error of each order");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 02 - Taylor polynomials of exp(x), written by the compiler
#   ========================================================================
#
#   The problem
#     approximate exp(x) on [-1, 1] by its Taylor polynomial about x = 0
#
#   What the compiler derived  (@series[x = 0., order = n](exp(x)))
#     T2(x) = 1 + x + x^2 / 2
#     T4(x) = 1 + x + x^2 / 2 + x^3 / 6 + x^4 / 24
#     T6(x) = 1 + x + x^2 / 2 + x^3 / 6 + x^4 / 24 + x^5 / 120 + x^6 / 720
#     T8(x) = 1 + x + x^2 / 2 + x^3 / 6 + x^4 / 24 + x^5 / 120 + x^6 / 720
#               + x^7 / 5040 + x^8 / 40320
#
#   Largest deviation from exp over 201 points in [-1, 1]
#      order   max |T_n - exp|    at x    1/(n+1)!     ratio
#     ------------------------------------------------------
#          2         2.183e-01    1.00   1.667e-01    1.3097
#          4         9.948e-03    1.00   8.333e-03    1.1938
#          6         2.263e-04    1.00   1.984e-04    1.1404
#          8         3.059e-06    1.00   2.756e-06    1.1099
#     ratio = error / first dropped term; the whole tail over its first term
#     is 1 + 1/(n+2) + 1/((n+2)(n+3)) + ..., so it falls towards 1
#
#   The ends of the interval, order 8
#          x                 T8(x)                exp(x)         gap
#     --------------------------------------------------------------
#      -1.00    0.3678819444444445    0.3678794411714424    2.50e-06
#       0.00    1.0000000000000000    1.0000000000000000    0.00e+00
#       1.00    2.7182787698412700    2.7182818284590452   -3.06e-06
#     at -1 the dropped terms alternate and partly cancel; at +1 they add
#     at 0 every term past the constant vanishes, so the gap is exactly 0
#
# Each two orders buy one and a half to two more digits: 0.218, 0.00995,
# 2.26e-4, 3.06e-6 - order 8 is 3250 times better than order 4. That is what a
# factorial denominator does, and it is why nobody computes `exp` this way past
# a small range: the polynomials figure shows all four peeling away from `exp`
# once |x| passes 2, and the same series at x = 10 would need about thirty
# terms.
#
# The ratio column is the check worth keeping. The measured error at x = 1
# divided by the first omitted term is the whole tail over its first term,
#
#     (1/9! + 1/10! + 1/11! + ...) / (1/9!) = 1 + 1/10 + 1/110 + ... = 1.10991
#
# for order 8, so the first omitted term accounts for 90.1% of the error and
# the rest of the series for the remaining 9.9%; at order 2 the share is only
# 76%, which is the 1.3097. A reader who wants a different accuracy can read the
# order off that relation rather than guessing at it.
#
# The error figure shows the same thing along x: every curve climbs away from
# x = 0, the faster the higher the order, because the error there is about
# |x|^(n+1)/(n+1)!; and every curve ends higher on the right than on the left -
# the alternating tail at x < 0 is the smaller one.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 02 - Taylor polynomials of exp(x), written by the compiler
========================================================================

The problem
  approximate exp(x) on [-1, 1] by its Taylor polynomial about x = 0

What the compiler derived  (@series[x = 0., order = n](exp(x)))
  T2(x) = 1 + x + x^2 / 2
  T4(x) = 1 + x + x^2 / 2 + x^3 / 6 + x^4 / 24
  T6(x) = 1 + x + x^2 / 2 + x^3 / 6 + x^4 / 24 + x^5 / 120 + x^6 / 720
  T8(x) = 1 + x + x^2 / 2 + x^3 / 6 + x^4 / 24 + x^5 / 120 + x^6 / 720
            + x^7 / 5040 + x^8 / 40320

Largest deviation from exp over 201 points in [-1, 1]
   order   max |T_n - exp|    at x    1/(n+1)!     ratio
  ------------------------------------------------------
       2         2.183e-01    1.00   1.667e-01    1.3097
       4         9.948e-03    1.00   8.333e-03    1.1938
       6         2.263e-04    1.00   1.984e-04    1.1404
       8         3.059e-06    1.00   2.756e-06    1.1099
  ratio = error / first dropped term; the whole tail over its first term
  is 1 + 1/(n+2) + 1/((n+2)(n+3)) + ..., so it falls towards 1

The ends of the interval, order 8
       x                 T8(x)                exp(x)         gap
  --------------------------------------------------------------
   -1.00    0.3678819444444445    0.3678794411714424    2.50e-06
    0.00    1.0000000000000000    1.0000000000000000    0.00e+00
    1.00    2.7182787698412700    2.7182818284590452   -3.06e-06
  at -1 the dropped terms alternate and partly cancel; at +1 they add
  at 0 every term past the constant vanishes, so the gap is exactly 0

Files
  results/main.polynomials.svg                          T2 .. T8 against exp
  results/main.error.svg                                the error of each order
```

Each two orders buy one and a half to two more digits: 0.218, 0.00995, 2.26e-4,
3.06e-6. That is what a factorial denominator does.

The ratio column is the check worth keeping. The measured error at `x = 1`
divided by the first omitted term is the whole tail over its first term,
`1 + 1/10 + 1/110 + ... = 1.10991` for order 8. At order 2 the first omitted
term carries only 76% of the error, which is the 1.3097. A reader who wants a
different accuracy can read the order off that relation rather than guess.

## Results

![The four Taylor polynomials against exp on -3.5 to 2.5, peeling away from it once |x| passes 2; the interval the sweep measures is marked.](../../../../../examples/buchar/symbolic/02_taylor_series/results/main.polynomials.svg)

*Figure 1.* The four Taylor polynomials against exp on -3.5 to 2.5, peeling away from it once |x| passes 2; the interval the sweep measures is marked.

![The error of each polynomial across -1 to 1 on a decade axis: every curve climbs away from x = 0 and ends higher on the right, where the omitted terms add rather than alternate.](../../../../../examples/buchar/symbolic/02_taylor_series/results/main.error.svg)

*Figure 2.* The error of each polynomial across -1 to 1 on a decade axis: every curve climbs away from x = 0 and ends higher on the right, where the omitted terms add rather than alternate.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
