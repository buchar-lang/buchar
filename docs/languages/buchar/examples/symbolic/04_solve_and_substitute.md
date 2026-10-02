<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A quadratic solved by the compiler, then checked

The compiler solves `x^2 + b x + c = 0` once with `b` and `c` left free. The
program specialises that answer to two concrete equations, puts each root back
into its equation, and finds residuals of exactly zero. It then runs the same
general formula at run time on coefficients the compiler never saw, and shows
that an exact formula is not an exact computation.

## What it demonstrates

- `@solve[x]` over a free unknown, with the other symbols left symbolic.
- `@substitute`, which supplies coefficients while compiling, and `@simplify`,
  which folds what is left - so the roots of a specific equation reach the
  executable as constants.
- A symbolic listing materialised into a run-time `array[float, 2]`.
- The general solution compiled into ordinary arithmetic with a square root and
  evaluated at run time.
- `@solve[x, y]` over a linear system, which returns Cramer's rule.

`@solve` handles linear and quadratic forms. A cubic is refused with a
compile-time diagnostic rather than solved.

## The numbers to check

```text
x^2 + b x + c = 0   ->   x = (-b +- sqrt(b^2 - 4c)) / 2

x^2 - 3x + 2   roots 1 and 2, exactly
x^2 -  x - 1   roots (1 +- sqrt 5)/2: 1.618033988749895 and -0.6180339887498949
```

The golden ratio is the better check, because it is irrational: an exactly
representable answer would not distinguish a correct formula from a lucky one.

## Solving is not specialising

A quadratic with a negative discriminant has complex roots, and `@solve` finds
them when it sees the coefficients: `x^2 + 2x + 5` gives `-1 - 2i` and
`-1 + 2i`. Substituting `b = 2, c = 5` into the general formula instead leaves
the square root of -16 on the real branch the formula was derived on, and
`@simplify` reports it as undefined rather than silently moving to the complex
plane. Solving a specific equation and specialising a general solution are
different operations; only the first chooses its branch with the coefficients
in hand.

## The program

```buchar
# Solve a quadratic once, symbolically, then specialise the answer to real
# coefficients and check the roots by putting them back into the equation.
#
# Demonstrates: `@solve` over a free unknown, `@substitute`, a symbolic listing
# materialised into a run-time `array`, the general solution evaluated at run
# time for coefficients the compiler never saw, and `@solve` over a linear
# system, which returns Cramer's rule.
#
#     x^2 + b x + c = 0   ->   x = (-b +- sqrt(b^2 - 4c)) / 2
#
# WHAT IS COMPUTED WHEN. `@solve` runs in the compiler. For the two equations
# with numeric coefficients the executable never solves anything: it holds the
# roots as constants, because `@substitute` supplied the coefficients while
# compiling and `@simplify` folded what was left. The general solution is also
# compiled into the program, as ordinary arithmetic with a square root, and the
# last table runs it for coefficients that only exist at run time.
#
# THE NUMBERS TO CHECK.
#
#     x^2 - 3x + 2   roots 1 and 2, exactly - it factors as (x-1)(x-2)
#     x^2 -  x - 1   roots (1 +- sqrt 5)/2, the golden ratio and its conjugate:
#                    1.618033988749895 and -0.6180339887498949
#
# The golden ratio is the better check of the two, because it is irrational: an
# exactly representable answer would not distinguish a correct formula from a
# lucky one. Its defining property, phi^2 = phi + 1, is checked below and holds
# to the last bit.
#
# WHERE THE COMPLEX BRANCH IS, AND WHY IT IS NOT REACHED BY SUBSTITUTION. A
# quadratic with a negative discriminant has complex roots, and `@solve` finds
# them - `x^2 + 2x + 5` gives `{-1 - 2*I, -1 + 2*I}` below. But that happens only
# when `@solve` sees the coefficients. Substituting b = 2, c = 5 into the GENERAL
# formula instead leaves `sqrt(-4 * 5 + 2^2)`, a square root of -16 on the real
# branch the formula was derived on, and `@simplify` reports it as undefined
# rather than silently moving to the complex plane. So the two spellings are not
# interchangeable: solving a specific equation and specialising a general
# solution are different operations, and only the first one chooses its branch
# with the coefficients in hand.
#
# AN EXACT FORMULA IS NOT AN EXACT COMPUTATION. The last table runs the general
# solution on x^2 - x + c for c = 1e-2 down to 1e-14. The small root is then
# (1 - sqrt(1 - 4c))/2, a difference of two nearly equal numbers, and putting
# it back into the equation shows it losing digits as c shrinks - one decade of
# relative residual per decade of c. The same root from Vieta's c / x_large has
# no such subtraction and keeps its residual at rounding level. The symbolic
# answer is right; which of its algebraically equal forms to evaluate is a
# numerical decision it does not make for you.
#
# THE FIGURES. Given a prefix (`main.exe results/main`), the program draws
# `<prefix>.roots.svg` - the three quadratics with the real roots the compiler
# found marked where they cross zero, and the one with complex roots floating
# clear of the axis - and `<prefix>.residual.svg`, the relative residual of the
# small root against c on decade axes, formula against Vieta. Without an
# argument it prints and draws nothing.

import io.plot.listplot;
import io.text.format;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# The general solution, with b and c left free. `@solve[x]` names the unknown
# while it is still a symbol; everything else in the expression stays symbolic.
expr quadratic(b, c) = @solve[x](x^2. + b * x + c);

# Two specialisations of that one formula. Each is a listing of two elements, so
# it materialises into a two-element array - and the elements are constants the
# compiler worked out, not a calculation the program performs.
var factorable: array[float, 2] =
    @simplify(@substitute[b = -3., c = 2.](quadratic(b, c)));
var golden: array[float, 2] =
    @simplify(@substitute[b = -1., c = -1.](quadratic(b, c)));

# The general solution at run time. Its body applies `sqrt` to a compound
# argument, not to a bare formal, so it compiles into ordinary arithmetic and
# takes coefficients the compiler never saw.
def roots_of(b: float, c: float) -> array[float, 2]:
    var r: array[float, 2] = quadratic(b, c);
    return r;
::

# The check. Putting a root back into the polynomial should give zero, and a
# polynomial applies no function to its argument, so this much does run at run
# time. Anything bigger than a few units in the last place would mean the
# symbolic formula and the arithmetic disagree.
def residual(x: float, b: float, c: float) -> float:
    return x * x + b * x + c;
::

# One line of the "derived" block: what was solved, then text the compiler
# rendered with `@text` while compiling.
def derived(name: string, value: string) -> void:
    print("  " + fmt_left(name, 17) + value);
::

print("Example 04 - a quadratic solved by the compiler, then checked");
print(fmt_repeat("=", 72));
print("");

print("The problem");
print("  x^2 + b x + c = 0, solved for x with b and c left free");
print("");

print("What the compiler derived");
print("  @solve[x]:");
print("    " + @text(quadratic(b, c)));
derived("b = -3,  c = 2",
        @text(@simplify(@substitute[b = -3., c = 2.](quadratic(b, c)))));
derived("b = -1,  c = -1",
        @text(@simplify(@substitute[b = -1., c = -1.](quadratic(b, c)))));
# The complex branch, reached by handing `@solve` the coefficients directly.
# These stay symbolic: they are printed, not stored, because the substitution
# route above cannot produce them and a real array cannot hold them.
derived("x^2 + 1", @text(@solve[x](x^2. + 1.)));
derived("x^2 + 2x + 5", @text(@solve[x](x^2. + 2. * x + 5.)));
print("  the last two solved with the coefficients in hand:"
      + " the complex branch");
# A linear system rather than a quadratic. Two unknowns, two equations, and the
# answer `@solve` returns for free coefficients is Cramer's rule written out -
# the determinant in every denominator.
print("  a x + b y = p,  c x + d y = q:");
print("    " + @text(@solve[x, y](a * x + b * y - p, c * x + d * y - q)));
print("");

print("Putting each root back into its own equation");
print("  " + fmt_left("equation", 16) + fmt_right("root", 22)
      + fmt_right("x^2 + b x + c", 16));
print("  " + fmt_repeat("-", 54));
var coefficient_b: vector[float, 4] = [-3., -3., -1., -1.];
var coefficient_c: vector[float, 4] = [2., 2., -1., -1.];
var root: vector[float, 4] = [factorable[0], factorable[1],
                              golden[0], golden[1]];
var names: vector[string, 4] = ["x^2 - 3x + 2", "", "x^2 - x - 1", ""];
var worst: float = 0.0;
for i in range(4):
    let r: float = residual(root[i], coefficient_b[i], coefficient_c[i]);
    worst = max(worst, abs(r));
    print("  " + fmt_left(names[i], 16) + fmt_right(fmt_fixed(root[i], 16), 22)
          + fmt_right(fmt_sci(r, 2), 16));
::
print("  largest residual " + fmt_sci(worst, 2) + " - every root is exact");

# The golden ratio's defining identity, which is what makes it worth using here.
let phi: float = golden[1];
print("  phi = " + fmt_fixed(phi, 15) + ",  phi^2 - phi - 1 = "
      + fmt_sci(phi * phi - phi - 1.0, 2));
print("");

var solved: array[float, 2] = @solve[x, y](x + y == 3., x - y == 1.);
print("A numeric linear system,  x + y = 3,  x - y = 1");
print("  x = " + fmt_fixed(solved[0], 4) + ",  y = " + fmt_fixed(solved[1], 4)
      + ";  x + y - 3 = " + fmt_sci(solved[0] + solved[1] - 3.0, 2)
      + ",  x - y - 1 = " + fmt_sci(solved[0] - solved[1] - 1.0, 2));
print("");

# The general formula at run time, on x^2 - x + c with a shrinking c. The small
# root is r[0]; its partner from Vieta, x_small x_large = c, needs no
# subtraction. Each residual is divided by c, the size of the terms it is made
# of, so the column reads as a relative error.
print("The general solution at run time,  x^2 - x + c,  the small root");
print("  " + fmt_right("c", 8) + fmt_right("formula", 21)
      + fmt_right("residual/c", 12) + fmt_right("Vieta c/x_large", 21)
      + fmt_right("residual/c", 12));
print("  " + fmt_repeat("-", 74));
for k in range(7):
    let c: float = 10. ^ (-float(2 * k + 2));
    let r: array[float, 2] = roots_of(-1., c);
    let vieta: float = c / r[1];
    print("  " + fmt_right(fmt_sci(c, 0), 8) + fmt_right(fmt_sci(r[0], 12), 21)
          + fmt_right(fmt_sci(residual(r[0], -1., c) / c, 1), 12)
          + fmt_right(fmt_sci(vieta, 12), 21)
          + fmt_right(fmt_sci(residual(vieta, -1., c) / c, 1), 12));
::
print("  the formula subtracts two numbers near 1/2 and loses a digit per");
print("  decade of c; Vieta's form of the same root does not");

# THE FIGURES, named from the prefix in the first argument.
if argc() >= 1:
    let stem: string = argv(1);
    let fine: int = 201;
    var xs: vector[float, fine];
    var y1: vector[float, fine];
    var y2: vector[float, fine];
    var y3: vector[float, fine];
    for i in range(fine):
        xs[i] = -3.5 + 7.0 * float(i) / float(fine - 1);
        y1[i] = residual(xs[i], -3., 2.);
        y2[i] = residual(xs[i], -1., -1.);
        y3[i] = residual(xs[i], 2., 5.);
    ::
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "three quadratics and the roots @solve found",
        xlabel = "x", ylabel = "x^2 + b x + c", xmin = -3.5, xmax = 3.5,
        ymin = -2., ymax = 12., legend = false,
        copyright = figure_copyright, licence = figure_licence));
    plot_epilog_line(ref p, -3.5, 0., 3.5, 0., "#999999", 1.);
    plot_add(ref p, xs, y1, curve_style(colour = "#3b6ea5", width = 1.6),
             "x^2 - 3x + 2");
    plot_add(ref p, xs, y2, curve_style(colour = "#2e8b57", width = 1.6),
             "x^2 - x - 1");
    plot_add(ref p, xs, y3, curve_style(colour = "#cc6600", width = 1.6),
             "x^2 + 2x + 5");
    # Each curve is named beside itself, where a legend would cover two of
    # them. The roots are the compiler's constants, drawn where the curves
    # cross zero and labelled with the value the array holds.
    plot_epilog_text(ref p, 2.95, 0.55, "x^2 - 3x + 2", "#3b6ea5", 12.);
    plot_epilog_text(ref p, 2.5, 5.6, "x^2 - x - 1", "#2e8b57", 12.);
    plot_epilog_text(ref p, -0.2, 10.4, "x^2 + 2x + 5", "#cc6600", 12.);
    plot_epilog_text(ref p, -0.98, 3.25, "no real root:", "#cc6600", 12.);
    plot_epilog_text(ref p, -0.9, 2.55, "-1 +- 2i", "#cc6600", 12.);
    var shift: vector[float, 2] = [-0.1, -0.07];
    for i in range(2):
        plot_epilog_point(ref p, factorable[i], 0., 5., "#3b6ea5");
        plot_epilog_text(ref p, factorable[i] + 0.05 * float(i), -0.8,
                         fmt_fixed(factorable[i], 0), "#3b6ea5", 12.);
        plot_epilog_point(ref p, golden[i], 0., 5., "#2e8b57");
        plot_epilog_text(ref p, golden[i] + shift[i], -0.8,
                         fmt_fixed(golden[i], 3), "#2e8b57", 12.);
    ::
    let s1: canvas_status = plot_write_svg(p, stem + ".roots.svg");

    # The relative residual of the small root, c from 1e-1 to 1e-15. A residual
    # that comes out exactly zero has no place on a decade axis, so it breaks
    # the curve rather than being drawn.
    let count: int = 57;
    var cs: vector[float, count];
    var by_formula: vector[float, count];
    var by_vieta: vector[float, count];
    for k in range(count):
        cs[k] = 10. ^ (-1. - float(k) / 4.);
        let r: array[float, 2] = roots_of(-1., cs[k]);
        by_formula[k] = abs(residual(r[0], -1., cs[k])) / cs[k];
        by_vieta[k] = abs(residual(cs[k] / r[1], -1., cs[k])) / cs[k];
    ::
    var gx: vector[float, 2] = [1.e-15, 1.e-1];
    var gy: vector[float, 2] = [1.1e-16 / 1.e-15, 1.1e-16 / 1.e-1];
    var q: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "x^2 - x + c:  relative residual of the small root",
        xlabel = "c", ylabel = "|x^2 - x + c| / c",
        logx = true, logy = true, ymin = 1.e-18, ymax = 10.,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref q, gx, gy,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "slope -1, eps / c");
    plot_add(ref q, cs, by_formula,
             curve_style(colour = "#3b6ea5", width = 1.3, marker = 3.),
             "(1 - sqrt(1 - 4c)) / 2, the formula");
    plot_add(ref q, cs, by_vieta,
             curve_style(colour = "#2e8b57", width = 1.3, marker = 3.),
             "c / x_large, Vieta  (not drawn where exactly 0)");
    let s2: canvas_status = plot_write_svg(q, stem + ".residual.svg");

    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".roots.svg", 54)
              + "the roots on the curves");
        print("  " + fmt_left(stem + ".residual.svg", 54)
              + "residual against c");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 04 - a quadratic solved by the compiler, then checked
#   ========================================================================
#
#   The problem
#     x^2 + b x + c = 0, solved for x with b and c left free
#
#   What the compiler derived
#     @solve[x]:
#       {(-sqrt(-4 * c + b^2) - b) / 2, (sqrt(-4 * c + b^2) - b) / 2}
#     b = -3,  c = 2   {1, 2}
#     b = -1,  c = -1  {-0.6180339887498949, 1.618033988749895}
#     x^2 + 1          {-I, I}
#     x^2 + 2x + 5     {-1 - 2 * I, -1 + 2 * I}
#     the last two solved with the coefficients in hand: the complex branch
#     a x + b y = p,  c x + d y = q:
#       {(-b * q + d * p) / (-b * c + a * d), (-c * p + a * q) / (-b * c + a * d)}
#
#   Putting each root back into its own equation
#     equation                          root   x^2 + b x + c
#     ------------------------------------------------------
#     x^2 - 3x + 2        1.0000000000000000        0.00e+00
#                         2.0000000000000000        0.00e+00
#     x^2 - x - 1        -0.6180339887498949        0.00e+00
#                         1.6180339887498950        0.00e+00
#     largest residual 0.00e+00 - every root is exact
#     phi = 1.618033988749895,  phi^2 - phi - 1 = 0.00e+00
#
#   A numeric linear system,  x + y = 3,  x - y = 1
#     x = 2.0000,  y = 1.0000;  x + y - 3 = 0.00e+00,  x - y - 1 = 0.00e+00
#
#   The general solution at run time,  x^2 - x + c,  the small root
#            c              formula  residual/c      Vieta c/x_large  residual/c
#     --------------------------------------------------------------------------
#        1e-02   1.010205144336e-02    -2.1e-15   1.010205144336e-02     0.0e+00
#        1e-04   1.000100020005e-04     5.6e-14   1.000100020005e-04     0.0e+00
#        1e-06   1.000001000007e-06    -4.6e-12   1.000001000002e-06     0.0e+00
#        1e-08   1.000000010576e-08    -5.8e-10   1.000000010000e-08    -1.7e-16
#        1e-10   1.000000082740e-10    -8.3e-08   1.000000000100e-10     0.0e+00
#        1e-12   1.000033389431e-12    -3.3e-05   1.000000000001e-12     0.0e+00
#        1e-14   9.992007221626e-15     8.0e-04   1.000000000000e-14     0.0e+00
#     the formula subtracts two numbers near 1/2 and loses a digit per
#     decade of c; Vieta's form of the same root does not
#
# All four residuals are exactly zero, and so is phi^2 - phi - 1. That is
# stronger than it looks for the golden ratio, whose root is irrational and
# whose stored value is therefore wrong by about 1e-16: the identity still
# closes exactly because the same rounded phi appears on both sides, so the
# error cancels. A formula that had lost a digit would not have that property,
# which is why the residual is worth printing rather than trusting.
#
# The general solution is printed as `(-sqrt(-4 * c + b^2) - b) / 2` rather
# than the textbook `(-b - sqrt(b^2 - 4c)) / 2`. They are the same expression;
# term order inside a sum is canonical rather than as-written. Negative branch
# first, which is the documented order and the reason `factorable[0]` is 1 and
# not 2.
#
# The linear system's answer is Cramer's rule and nothing else: both roots carry
# the determinant `a*d - b*c` as their denominator, spelled `-b * c + a * d` by
# the same canonical ordering. `@solve` derived it from the two equations; it is
# not a special case the compiler recognises.
#
# THE LAST TABLE IS ABOUT FLOATING POINT, NOT ALGEBRA. At c = 1e-14 the formula
# gives the small root with three correct digits, 9.992e-15 against 1.000e-14,
# and its residual says so without being told the answer: 8e-4 of c. The
# formula is exact; but sqrt(1 - 4c) is a double near 1, good to about 1e-16
# absolute, and subtracting it from 1 leaves 2c = 2e-14 carrying that same
# absolute error - three digits' worth. Vieta's c / x_large divides
# instead of subtracting and is correct to the last bit all the way down. The
# residual figure draws both across fourteen decades of c: the formula climbing
# along the slope -1 line eps / c, Vieta flat at rounding and mostly exactly 0.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 04 - a quadratic solved by the compiler, then checked
========================================================================

The problem
  x^2 + b x + c = 0, solved for x with b and c left free

What the compiler derived
  @solve[x]:
    {(-sqrt(-4 * c + b^2) - b) / 2, (sqrt(-4 * c + b^2) - b) / 2}
  b = -3,  c = 2   {1, 2}
  b = -1,  c = -1  {-0.6180339887498949, 1.618033988749895}
  x^2 + 1          {-I, I}
  x^2 + 2x + 5     {-1 - 2 * I, -1 + 2 * I}
  the last two solved with the coefficients in hand: the complex branch
  a x + b y = p,  c x + d y = q:
    {(-b * q + d * p) / (-b * c + a * d), (-c * p + a * q) / (-b * c + a * d)}

Putting each root back into its own equation
  equation                          root   x^2 + b x + c
  ------------------------------------------------------
  x^2 - 3x + 2        1.0000000000000000        0.00e+00
                      2.0000000000000000        0.00e+00
  x^2 - x - 1        -0.6180339887498949        0.00e+00
                      1.6180339887498950        0.00e+00
  largest residual 0.00e+00 - every root is exact
  phi = 1.618033988749895,  phi^2 - phi - 1 = 0.00e+00

A numeric linear system,  x + y = 3,  x - y = 1
  x = 2.0000,  y = 1.0000;  x + y - 3 = 0.00e+00,  x - y - 1 = 0.00e+00

The general solution at run time,  x^2 - x + c,  the small root
         c              formula  residual/c      Vieta c/x_large  residual/c
  --------------------------------------------------------------------------
     1e-02   1.010205144336e-02    -2.1e-15   1.010205144336e-02     0.0e+00
     1e-04   1.000100020005e-04     5.6e-14   1.000100020005e-04     0.0e+00
     1e-06   1.000001000007e-06    -4.6e-12   1.000001000002e-06     0.0e+00
     1e-08   1.000000010576e-08    -5.8e-10   1.000000010000e-08    -1.7e-16
     1e-10   1.000000082740e-10    -8.3e-08   1.000000000100e-10     0.0e+00
     1e-12   1.000033389431e-12    -3.3e-05   1.000000000001e-12     0.0e+00
     1e-14   9.992007221626e-15     8.0e-04   1.000000000000e-14     0.0e+00
  the formula subtracts two numbers near 1/2 and loses a digit per
  decade of c; Vieta's form of the same root does not

Files
  results/main.roots.svg                                the roots on the curves
  results/main.residual.svg                             residual against c
```

All four residuals are exactly zero, and so is `phi^2 - phi - 1`. For the golden
ratio that is stronger than it looks: the stored value is wrong by about 1e-16,
but the same rounded `phi` appears on both sides of the identity, so the error
cancels.

The general solution prints as `(-sqrt(-4 * c + b^2) - b) / 2`, the textbook
form with its terms in canonical order. The negative branch comes first, which
is why the first element of the array is 1 and not 2. The linear system's answer
carries the determinant `a d - b c` in both denominators: Cramer's rule, derived
from the two equations rather than recognised as a special case.

The last table is about floating point, not algebra. At `c = 1e-14` the formula
gives the small root with three correct digits, and its residual says so without
being told the answer. `sqrt(1 - 4c)` is a double near 1, good to about 1e-16
absolute, and subtracting it from 1 leaves `2c` carrying that same absolute
error. Vieta's `c / x_large` divides instead of subtracting and is correct to
the last bit all the way down. The symbolic answer is right; which of its
algebraically equal forms to evaluate is a numerical decision it does not make
for you.

## Results

![Three quadratics with the real roots the compiler found marked where they cross zero, and x^2 + 2x + 5 floating clear of the axis with its complex roots -1 +- 2i.](../../../../../examples/buchar/symbolic/04_solve_and_substitute/results/main.roots.svg)

*Figure 1.* Three quadratics with the real roots the compiler found marked where they cross zero, and x^2 + 2x + 5 floating clear of the axis with its complex roots -1 +- 2i.

![The relative residual of the small root of x^2 - x + c against c on decade axes: the formula climbs along the slope -1 line eps / c, Vieta's form stays at rounding.](../../../../../examples/buchar/symbolic/04_solve_and_substitute/results/main.residual.svg)

*Figure 2.* The relative residual of the small root of x^2 - x + c against c on decade axes: the formula climbs along the slope -1 line eps / c, Vieta's form stays at rounding.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
