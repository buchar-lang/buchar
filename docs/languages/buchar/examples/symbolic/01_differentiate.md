<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A derivative taken by the compiler

The function `f(x) = x^2 sin(x)` is differentiated while the program is being
compiled. The derivative is then read three ways - as text, as LaTeX, and as
numbers the finished program already knows - and checked twice at run time:
against the formula written by hand, and against a finite difference whose error
the compiler's own third derivative predicts.

Every `@` operator in this program runs while the compiler is running. The
executable carries numbers only: no expression tree, no interpreter, and no
symbolic library. `f'(0.5)` costs the finished program exactly what the literal
0.6988211790767962 costs it.

## What it demonstrates

- `expr`, a symbolic expression of a formal variable.
- `@d` and `@d[x:n]`, the first and the n-th derivative.
- `@simplify`, `@text` and `@latex`, which turn the result into a simpler
  expression, a string and LaTeX.
- `@init`, which folds a symbolic expression to a constant at compile time, and
  `@table` over `@init`, which samples an expression at many points while
  compiling and hands the program an array of the values.

## Two checks

The first is the formula written out by hand as ordinary run-time code,
`2x sin(x) + x^2 cos(x)`, compared with the values `@init` folded. They agree in
every bit.

The second needs no hand-written formula at all. The central difference
`(f(x+h) - f(x-h)) / 2h` approaches `f'(x)` with an error whose leading term is
`h^2 f'''(x) / 6`. So `error / h^2` should settle on one number as `h` shrinks,
and `@d[x:3]` says in advance which: `f'''(0.5) / 6 = 0.601304`. Once `h` is so
small that rounding in `f(x+h) - f(x-h)` outweighs the truncation, the error
grows again.

A symbolic expression that applies a function such as `sin` to its formal is not
called at run time: at that point the formal is still a symbol. This program
evaluates every such expression through `@init`, the figures' samples included.

## The program

```buchar
# One derivative, computed while the program is being compiled, then read three
# ways: as text, as LaTeX, and as numbers the finished program already knows -
# and checked twice, against the formula written by hand and against a finite
# difference whose error the compiler's own third derivative predicts.
#
# Demonstrates: `expr`, `@d` and `@d[x:n]`, `@simplify`, `@text`, `@latex`,
# `@init` - the operator that folds a symbolic expression to a constant at
# compile time - and `@table` over `@init`, which samples an expression at many
# points while compiling and hands the program an array of the values.
#
#     f(x)  = x^2 sin(x)
#     f'(x) = 2x sin(x) + x^2 cos(x)
#
# THE POINT OF THE BUNDLE. Every `@` operator here runs while the compiler is
# running. Nothing below survives into the executable except the numbers: there
# is no expression tree at run time, no interpreter, and no call to a symbolic
# library. `f'(0.5)` costs the finished program exactly what the literal
# 0.6988211790767962 costs it, which is nothing.
#
# THE NUMBER TO CHECK. At x = 0.5,
#
#     2(0.5) sin(0.5) + (0.5)^2 cos(0.5)
#       = 0.4794255386042030 + 0.2193956404725932
#       = 0.6988211790767962
#
# and the folded table prints that value, computed by the compiler from the
# derivative it worked out itself. `check_derivative` below is the same formula
# written out by hand as ordinary run-time BUCHAR; the two agreeing is the
# example's own proof that `@d` did what it claims.
#
# THE SECOND CHECK, WHICH NEEDS NO HAND-WRITTEN FORMULA AT ALL. The central
# difference (f(x+h) - f(x-h)) / 2h approaches f'(x) with an error whose leading
# term is h^2 f'''(x) / 6 - Taylor's theorem, nothing more. So error / h^2
# should settle on one number as h shrinks, and `@d[x:3]` says in advance which
# number: f'''(0.5)/6 = 0.601304. The table shows the ratio arriving there, and
# then leaving it again once h is so small that rounding in f(x+h) - f(x-h)
# outweighs the truncation - the classic V of a finite difference, which the
# second figure draws.
#
# A CONSTRAINT WORTH KNOWING. A symbolic formal cannot be handed to a function
# call at run time: `expr g(x) = sin(x);` declares fine and differentiates
# fine, but `print(g(0.5))` is refused, because at the point of expansion `x`
# is still a symbol rather than a float. So a symbolic expression that applies
# `sin`, `sqrt` or any other function to its formal is evaluated the way this
# file evaluates it - at compile time, through `@init` - while one that is a
# plain polynomial evaluates at run time as well. `02_taylor_series` relies on
# exactly that: a truncated series has no calls left in it. Here even the
# samples for the figures and the finite difference are `@init` values, several
# hundred of them, laid out by `@table`.
#
# THE FIGURES. Given a prefix (`main.exe results/main`), the program draws
# `<prefix>.derivatives.svg` - f, f' and f'' across [0, 6], with the four folded
# values of f' marked - and `<prefix>.finite_difference.svg`, the error of the
# central difference against h on decade axes beside the h^2 line `@d[x:3]`
# predicts. Without an argument it prints and draws nothing.

import io.plot.listplot;
import io.text.format;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

expr f(x) = x^2. * sin(x);

# `@d[x](f)` differentiates the whole of `f` with its formals left free, which
# is why the operand is the bare name and not `f(x)`. `@simplify` then picks
# the shortest of several equivalent spellings; without it the raw derivative
# is `cos(x) * x^2 + 2 * sin(x) * x`, the same expression unfactored.
expr df(x) = @d[x](f);

# One line of the "derived" block: a name, then text the compiler rendered with
# `@text` while compiling. The program only pads it.
def derived(name: string, value: string) -> void:
    print("  " + fmt_left(name, 13) + value);
::

print("Example 01 - a derivative taken by the compiler, checked at run time");
print(fmt_repeat("=", 72));
print("");

print("The problem");
derived("f(x)", @text(f(x)));
print("  differentiate it exactly, while compiling, and check the result");
print("");

print("What the compiler derived");
derived("f'(x)", @text(df(x)));
derived("simplified", @text(@simplify(df(x))));
derived("f''(x)", @text(@simplify(@d[x:2](f))));
derived("f'''(x)", @text(@simplify(@d[x:3](f))));
# The same derivative as a LaTeX fragment, ready to paste into a paper. It is a
# string literal in the compiled program - the rendering happened at compile
# time, like everything else here.
print("  LaTeX of the simplified f':");
print("  " + @latex(@simplify(df(x))));
print("");

# The derivative worked out by hand, as ordinary run-time BUCHAR. This is the
# function the reader would have written, and the only reason it is here is to
# be compared with what the compiler derived.
def check_derivative(x: float) -> float:
    return 2.0 * x * sin(x) + x * x * cos(x);
::

# `@init` binds every free symbol and folds the result to a value. Each of
# these is a constant in the executable; the compiler evaluated the derivative
# at that point and emitted the answer.
var folded: vector[float, 4] = [@init[x = 0.0](df), @init[x = 0.5](df),
                                @init[x = 1.0](df),
                                @init[x = 3.141592653589793](df)];
var points: vector[float, 4] = [0.0, 0.5, 1.0, pi];

# The largest disagreement across the four points is the check. Both columns
# compute the same real number by different routes - one in the compiler, one
# in the finished program - so a non-zero difference would mean `@d` and the
# hand transcription disagree.
print("f'(x) folded by @init, against the formula written by hand");
print("  " + fmt_right("x", 8) + fmt_right("f'(x) by @init", 20)
      + fmt_right("2x sin x + x^2 cos x", 22) + fmt_right("difference", 12));
print("  " + fmt_repeat("-", 62));
var worst: float = 0.0;
for i in range(4):
    let by_hand: float = check_derivative(points[i]);
    worst = max(worst, abs(folded[i] - by_hand));
    print("  " + fmt_right(fmt_fixed(points[i], 4), 8)
          + fmt_right(fmt_fixed(folded[i], 15), 20)
          + fmt_right(fmt_fixed(by_hand, 15), 22)
          + fmt_right(fmt_sci(folded[i] - by_hand, 2), 12));
::
print("  largest disagreement " + fmt_sci(worst, 2)
      + " - every bit agrees, not merely six digits");
# At x = pi the derivative is 2 pi sin(pi) + pi^2 cos(pi), and sin(pi) is zero,
# so the exact answer is -pi^2. In floating point sin(pi) is 1.2e-16 rather
# than zero, but 2 pi sin(pi) is under half a unit in the last place of 9.87,
# so the folded value is the double nearest -pi^2 all the same.
print("  f'(pi) + pi^2 = " + fmt_sci(folded[3] + pi^2, 2)
      + ";  2 pi sin(pi) = " + fmt_sci(2. * pi * sin(pi), 2)
      + " is below its last bit");
print("");

# THE FINITE DIFFERENCE. `f` applies `sin` to its formal, so the program cannot
# call it; the compiler evaluates it instead, at x = 0.5 + 2^-j and 0.5 - 2^-j
# for j = 1 .. 30, and `@table` lays the sixty values out as two arrays. The
# prediction is the compiler's too: f'''(0.5)/6, folded from `@d[x:3]`.
let steps: int = 30;
var above: array[float, 30] = @table[j = 1..30](@init[x = 0.5 + 2.^(-j)](f));
var below: array[float, 30] = @table[j = 1..30](@init[x = 0.5 - 2.^(-j)](f));
let exact_slope: float = folded[1];
let predicted: float = @init[x = 0.5](@d[x:3](f)) / 6.;

var hs: vector[float, steps];
var errors: vector[float, steps];
for j in range(steps):
    hs[j] = 2. ^ (-float(j + 1));
    errors[j] = (above[j] - below[j]) / (2. * hs[j]) - exact_slope;
::

print("Against a central difference at x = 0.5");
print("  " + fmt_right("h", 10) + fmt_right("(f(x+h) - f(x-h))/2h", 23)
      + fmt_right("error", 12) + fmt_right("error / h^2", 14));
print("  " + fmt_repeat("-", 59));
var shown: vector[int, 10] = [1, 3, 5, 7, 9, 11, 13, 19, 23, 27];
for r in range(10):
    let j: int = shown[r] - 1;
    # Past h = 2^-17 the ratio no longer measures anything: the error there is
    # rounding, which does not scale with h^2, so the column says so.
    var ratio: string = "rounding";
    if j < 17:
        ratio = fmt_fixed(errors[j] / (hs[j] * hs[j]), 4);
    ::
    if r == 7:
        print("  " + fmt_right("...", 10));
    ::
    print("  " + fmt_right("2^-" + str(j + 1), 10)
          + fmt_right(fmt_fixed(exact_slope + errors[j], 16), 23)
          + fmt_right(fmt_sci(errors[j], 2), 12) + fmt_right(ratio, 14));
::
print("  predicted by @d[x:3]:  f'''(0.5) / 6 = " + fmt_fixed(predicted, 6));
print("  error / h^2 settles on it; below h = 2^-17 rounding in");
print("  f(x+h) - f(x-h) outweighs the truncation and the error grows again");

# THE FIGURES, named from the prefix in the first argument. The curves are
# sampled by the compiler as well - 201 `@init` values each - because f and its
# derivatives apply `sin` and `cos` to their formal.
if argc() >= 1:
    let stem: string = argv(1);
    let fine: int = 201;
    var fs: array[float, 201] = @table[k = 0..200](@init[x = 0.03 * k](f));
    var d1s: array[float, 201] = @table[k = 0..200](@init[x = 0.03 * k](df));
    var d2s: array[float, 201] =
        @table[k = 0..200](@init[x = 0.03 * k](@d[x:2](f)));
    var xs: vector[float, fine];
    var y0: vector[float, fine];
    var y1: vector[float, fine];
    var y2: vector[float, fine];
    for k in range(fine):
        xs[k] = 0.03 * float(k);
        y0[k] = fs[k];
        y1[k] = d1s[k];
        y2[k] = d2s[k];
    ::
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "f(x) = x^2 sin(x) and the derivatives @d took",
        xlabel = "x", ylabel = "value", xmin = 0., xmax = 6.,
        ymin = -30., ymax = 60.,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, xs, y0, curve_style(colour = "#3b6ea5", width = 1.8), "f");
    plot_add(ref p, xs, y1, curve_style(colour = "#2e8b57", width = 1.5),
             "f' = @d[x](f)");
    plot_add(ref p, xs, y2, curve_style(colour = "#cc6600", width = 1.5),
             "f'' = @d[x:2](f)");
    plot_add(ref p, points, folded,
             curve_style(colour = "#7d3c98", width = 0., marker = 4.5),
             "f' folded by @init");
    let s1: canvas_status = plot_write_svg(p, stem + ".derivatives.svg");

    # The error on decade axes. Its sign flips at small h, where it is rounding
    # rather than truncation, so its magnitude is what is drawn. The predicted
    # h^2 f'''/6 line is the compiler's; the slope -1 guide is the rounding
    # error of a difference quotient, about 1e-16 |f| / h.
    var mags: vector[float, steps];
    var lead: vector[float, steps];
    for j in range(steps):
        mags[j] = abs(errors[j]);
        lead[j] = abs(predicted) * hs[j] * hs[j];
    ::
    let f_mid: float = @init[x = 0.5](f);
    var gx: vector[float, 2] = [hs[steps - 1], hs[0]];
    var gr: vector[float, 2] = [1.1e-16 * f_mid / gx[0],
                                1.1e-16 * f_mid / gx[1]];
    var q: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "central difference at x = 0.5:  |error| against h",
        xlabel = "h", ylabel = "|error|", logx = true, logy = true,
        ymin = 1.e-14, ymax = 1.,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref q, hs, lead,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
             "h^2 f'''(0.5)/6, predicted by @d[x:3]");
    plot_add(ref q, gx, gr,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "slope -1, rounding ~ 1e-16 f / h");
    plot_add(ref q, hs, mags,
             curve_style(colour = "#3b6ea5", width = 1.3, marker = 3.5),
             "measured, h = 2^-1 .. 2^-30");
    let s2: canvas_status = plot_write_svg(q, stem + ".finite_difference.svg");

    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".derivatives.svg", 54)
              + "f, f' and f'' on [0, 6]");
        print("  " + fmt_left(stem + ".finite_difference.svg", 54)
              + "error against h");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 01 - a derivative taken by the compiler, checked at run time
#   ========================================================================
#
#   The problem
#     f(x)         x^2 * sin(x)
#     differentiate it exactly, while compiling, and check the result
#
#   What the compiler derived
#     f'(x)        cos(x) * x^2 + 2 * sin(x) * x
#     simplified   (cos(x) * x + 2 * sin(x)) * x
#     f''(x)       (-sin(x) * x + 4 * cos(x)) * x + 2 * sin(x)
#     f'''(x)      (-cos(x) * x - 6 * sin(x)) * x + 6 * cos(x)
#     LaTeX of the simplified f':
#     \left(\cos\left(x\right) \cdot x + 2 \cdot \sin\left(x\right)\right) \cdot x
#
#   f'(x) folded by @init, against the formula written by hand
#            x      f'(x) by @init  2x sin x + x^2 cos x  difference
#     --------------------------------------------------------------
#       0.0000   0.000000000000000     0.000000000000000    0.00e+00
#       0.5000   0.698821179076796     0.698821179076796    0.00e+00
#       1.0000   2.223244275483933     2.223244275483933    0.00e+00
#       3.1416  -9.869604401089358    -9.869604401089358    0.00e+00
#     largest disagreement 0.00e+00 - every bit agrees, not merely six digits
#     f'(pi) + pi^2 = 0.00e+00;  2 pi sin(pi) = 7.69e-16 is below its last bit
#
#   Against a central difference at x = 0.5
#              h   (f(x+h) - f(x-h))/2h       error   error / h^2
#     -----------------------------------------------------------
#           2^-1     0.8414709848078965    1.43e-01        0.5706
#           2^-3     0.7081861913585705    9.37e-03        0.5994
#           2^-5     0.6994082711826803    5.87e-04        0.6012
#           2^-7     0.6988578792877416    3.67e-05        0.6013
#           2^-9     0.6988234728671472    2.29e-06        0.6013
#          2^-11     0.6988213224388033    1.43e-07        0.6013
#          2^-13     0.6988211880369022    8.96e-09        0.6013
#            ...
#          2^-19     0.6988211790776404    8.44e-13      rounding
#          2^-23     0.6988211791031063    2.63e-11      rounding
#          2^-27     0.6988211795687675    4.92e-10      rounding
#     predicted by @d[x:3]:  f'''(0.5) / 6 = 0.601304
#     error / h^2 settles on it; below h = 2^-17 rounding in
#     f(x+h) - f(x-h) outweighs the truncation and the error grows again
#
# The disagreement is exactly zero, not merely small. Both columns evaluate
# 2x sin(x) + x^2 cos(x) in double precision and reach the same bits, because
# `@simplify` rearranged the expression but did not reassociate it into a
# different rounding: `(cos(x) * x + 2 * sin(x)) * x` and the hand-written
# `2x sin(x) + x^2 cos(x)` happen to agree here. That is worth checking rather
# than assuming - a simplifier is free to produce a form that rounds
# differently, and this one is ranked for accuracy by default. The columns
# print fifteen decimals, and the difference is taken on the full doubles, so
# the zeros mean every bit agreed.
#
# READ THE LAST COLUMN OF THE SECOND TABLE. Down to h = 2^-13 the error falls by
# four each time h halves, and error / h^2 settles on 0.6013 - the value
# f'''(0.5)/6 that `@d[x:3]` gave before any difference was taken. So the
# compiler's third derivative predicted the finite difference's error to four
# digits, which is a check on `@d` that shares nothing with the hand-written
# formula: it uses only values of f. Past h = 2^-17 the error stops following
# h^2 and starts to grow, because f(x+h) - f(x-h) loses digits to cancellation
# faster than truncation shrinks; the finite-difference figure shows the two
# regimes meeting near h = 2e-6. A derivative taken symbolically has neither
# error, which is the case for taking it that way.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 01 - a derivative taken by the compiler, checked at run time
========================================================================

The problem
  f(x)         x^2 * sin(x)
  differentiate it exactly, while compiling, and check the result

What the compiler derived
  f'(x)        cos(x) * x^2 + 2 * sin(x) * x
  simplified   (cos(x) * x + 2 * sin(x)) * x
  f''(x)       (-sin(x) * x + 4 * cos(x)) * x + 2 * sin(x)
  f'''(x)      (-cos(x) * x - 6 * sin(x)) * x + 6 * cos(x)
  LaTeX of the simplified f':
  \left(\cos\left(x\right) \cdot x + 2 \cdot \sin\left(x\right)\right) \cdot x

f'(x) folded by @init, against the formula written by hand
         x      f'(x) by @init  2x sin x + x^2 cos x  difference
  --------------------------------------------------------------
    0.0000   0.000000000000000     0.000000000000000    0.00e+00
    0.5000   0.698821179076796     0.698821179076796    0.00e+00
    1.0000   2.223244275483933     2.223244275483933    0.00e+00
    3.1416  -9.869604401089358    -9.869604401089358    0.00e+00
  largest disagreement 0.00e+00 - every bit agrees, not merely six digits
  f'(pi) + pi^2 = 0.00e+00;  2 pi sin(pi) = 7.69e-16 is below its last bit

Against a central difference at x = 0.5
           h   (f(x+h) - f(x-h))/2h       error   error / h^2
  -----------------------------------------------------------
        2^-1     0.8414709848078965    1.43e-01        0.5706
        2^-3     0.7081861913585705    9.37e-03        0.5994
        2^-5     0.6994082711826803    5.87e-04        0.6012
        2^-7     0.6988578792877416    3.67e-05        0.6013
        2^-9     0.6988234728671472    2.29e-06        0.6013
       2^-11     0.6988213224388033    1.43e-07        0.6013
       2^-13     0.6988211880369022    8.96e-09        0.6013
         ...
       2^-19     0.6988211790776404    8.44e-13      rounding
       2^-23     0.6988211791031063    2.63e-11      rounding
       2^-27     0.6988211795687675    4.92e-10      rounding
  predicted by @d[x:3]:  f'''(0.5) / 6 = 0.601304
  error / h^2 settles on it; below h = 2^-17 rounding in
  f(x+h) - f(x-h) outweighs the truncation and the error grows again

Files
  results/main.derivatives.svg                          f, f' and f'' on [0, 6]
  results/main.finite_difference.svg                    error against h
```

## Results

![f, f' and f'' on the interval from 0 to 6, with the four values of f' folded by @init marked.](../../../../../examples/buchar/symbolic/01_differentiate/results/main.derivatives.svg)

*Figure 1.* f, f' and f'' on the interval from 0 to 6, with the four values of f' folded by @init marked.

![The error of the central difference at x = 0.5 against h on decade axes, beside the h^2 line the compiled third derivative predicts; below about h = 2^-17 rounding takes over.](../../../../../examples/buchar/symbolic/01_differentiate/results/main.finite_difference.svg)

*Figure 2.* The error of the central difference at x = 0.5 against h on decade axes, beside the h^2 line the compiled third derivative predicts; below about h = 2^-17 rounding takes over.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
