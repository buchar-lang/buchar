<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Legendre polynomials from a replayed recurrence

Bonnet's recurrence is written once as a compile-time recipe and replayed four
times, producing the Legendre polynomials `P_2` to `P_5` as straight-line code.
The compiler then integrates all 36 of their pairwise products in exact rational
arithmetic and prints the result: an exactly diagonal matrix, which proves the
polynomials orthogonal.

## What it demonstrates

- `derive`, a named recipe replayed while compiling, and four binding sites over
  one recipe - each taking the recipe's own previous output as an operand.
- `@simplify` inside a recipe body.
- A listing of expressions, `{p0(x), ..., p5(x)}`, indexed by `@part`.
- A two-index `@table` of definite `@integrate`s, materialised into a run-time
  `matrix`.

## A `derive` is not a function

A `def` is compiled once and called. A `derive` is a template replayed at each
use, and every replay happens before the program exists. What reaches the
executable is four polynomials: no recursion at run time, no stack of previous
orders, no table to initialise. `P_5(x)` costs what evaluating a fifth-degree
polynomial costs.

A `derive` body admits `expr` bindings and nothing else - no `let`, no `var`, no
statement - because there is no run time in which such a thing could happen. Its
order `n` arrives as a compile-time number, so `(2n + 1)` and `(n + 1)` are
folded during the replay and never appear in the program.

## The recurrence and the checks

```text
(n + 1) P_n+1(x) = (2n + 1) x P_n(x) - n P_n-1(x),   P_0 = 1,  P_1 = x

P_n(1)  = 1
P_n(-1) = (-1)^n
integral from -1 to 1 of P_m P_n dx = 2 / (2n + 1) if m = n, 0 otherwise
```

Differentiating Rodrigues' formula would also give `P_5`. The recurrence is
three multiplications per order and numerically the right way, which is why
every implementation uses it; here it also shows a recipe consuming its own
output.

The orthogonality relation is checked twice: by the compiler, exactly, and by
composite Simpson at run time on the polynomials the recipe produced.

## The program

```buchar
# Bonnet's recurrence, written once as a compile-time recipe and replayed four
# times to produce the Legendre polynomials P_2 through P_5 as straight-line
# code - then integrated by the compiler to prove them orthogonal, exactly.
#
# Demonstrates: `derive` - a named recipe replayed while compiling - several
# binding sites over one recipe, `@simplify` inside a recipe body, a listing of
# expressions indexed by `@part`, and a two-index `@table` of definite
# `@integrate`s materialised into a run-time `matrix`.
#
#     (n + 1) P_{n+1}(x) = (2n + 1) x P_n(x) - n P_{n-1}(x)
#
# starting from P_0 = 1 and P_1 = x.
#
# WHAT A `derive` IS, AND WHY IT IS NOT A FUNCTION. A `def` is compiled once and
# called; a `derive` is a template replayed at each use, and every replay happens
# before the program exists. `Bonnet` below is replayed four times with different
# operands, and what reaches the executable is four polynomials in expanded form.
# There is no recursion at run time, no stack of previous orders, and no table
# to initialise - `P_5(x)` costs what evaluating a fifth-degree polynomial costs.
#
# WHY THE RECURRENCE AT ALL. Differentiating Rodrigues' formula five times would
# also give P_5, and is what a symbolic system does if you ask for it directly.
# The recurrence is numerically the right way and is three multiplications per
# order, which is why every implementation uses it. Here the reason is simpler
# still: it makes the point that a recipe can take its own previous output as an
# operand, which is what "replayed at several binding sites" means.
#
# THE NUMBERS TO CHECK. Two classical identities, both exact:
#
#     P_n(1)  = 1        for every n
#     P_n(-1) = (-1)^n
#
# and the orthogonality relation
#
#     integral(-1,1) P_m(x) P_n(x) dx = 2 / (2n + 1)  if m = n,  0 otherwise
#
# checked twice. The compiler integrates all 36 products of P_0 .. P_5 in exact
# rational arithmetic and prints the Gram matrix - 2, 2/3, 2/5, ... down the
# diagonal and nothing else. The program then repeats it with composite Simpson
# on the polynomials the recipe produced, so agreement is evidence about the
# polynomials rather than about the quadrature.
#
# THE FIGURES. Given a prefix (`main.exe results/main`), the program draws
# `<prefix>.polynomials.svg` - P_0 .. P_5 on [-1, 1], the two given ones in grey
# and the four the recipe derived in colour - and `<prefix>.quadrature.svg`,
# Simpson's error in the normalisation integral against the panel count on
# decade axes, falling as panels^-4 until it meets rounding. Without an
# argument it prints and draws nothing.

import io.plot.listplot;
import io.text.format;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# The recipe. `n` arrives as a compile-time number, so `(2n + 1)` and `(n + 1)`
# are folded during the replay and never appear in the program. A `derive` body
# admits `expr` bindings and nothing else - no `let`, no `var`, no statement -
# because there is no run time in which such a thing could happen.
derive Bonnet(previous, current, x, n) -> (next):
    expr next = @simplify(((2. * n + 1.) * x * current - n * previous)
                          / (n + 1.));
::

# The two the recurrence starts from, written out.
expr p0(x) = 1.;
expr p1(x) = x;

# Four binding sites over the one recipe. Each supplies the two polynomials
# below it and the order it is stepping from; each is replayed independently.
expr p2(x) = Bonnet(p0(x), p1(x), x, 1.);
expr p3(x) = Bonnet(p1(x), p2(x), x, 2.);
expr p4(x) = Bonnet(p2(x), p3(x), x, 3.);
expr p5(x) = Bonnet(p3(x), p4(x), x, 4.);

# The six as one listing, so `@part(family(x), n)` can pick P_n by number, and
# the Gram matrix of every product integrated over [-1, 1]. Both are compile-
# time objects; `gram` holds no symbol at all once the integrals are taken.
expr family(x) = {p0(x), p1(x), p2(x), p3(x), p4(x), p5(x)};
expr gram = @table[m = 0..5, n = 0..5](
    @integrate[x = -1. .. 1.](@part(family(x), m) * @part(family(x), n)));

# P_n by number, at run time. Every branch is a polynomial the recipe produced,
# expanded in place.
def legendre(order: int, x: float) -> float:
    if order == 0:
        return p0(x);
    ::
    if order == 1:
        return p1(x);
    ::
    if order == 2:
        return p2(x);
    ::
    if order == 3:
        return p3(x);
    ::
    if order == 4:
        return p4(x);
    ::
    return p5(x);
::

# Composite Simpson of P_m P_n over [-1, 1]. Simpson is exact for cubics, so a
# tenth-degree integrand needs the panels; 400 of them puts the quadrature
# error far below the digits printed, which is what makes this a test of the
# polynomials.
def simpson_of_product(m: int, n: int, panels: int) -> float:
    let h: float = 2.0 / float(panels);
    var total: float = 0.0;
    for i in range(panels + 1):
        let x: float = -1.0 + float(i) * h;
        var weight: float = 2.0;
        if (i == 0) or (i == panels):
            weight = 1.0;
        ::
        if (i > 0) and (i < panels) and ((i % 2) == 1):
            weight = 4.0;
        ::
        total = total + weight * legendre(m, x) * legendre(n, x);
    ::
    return total * h / 3.0;
::

print("Example 03 - Legendre polynomials from a recurrence the compiler"
      + " replays");
print(fmt_repeat("=", 72));
print("");

print("The problem");
print("  (n + 1) P_n+1(x) = (2n + 1) x P_n(x) - n P_n-1(x),"
      + "   P_0 = 1,  P_1 = x");
print("  replayed four times while compiling, by the `derive` recipe Bonnet");
print("");

print("What the compiler derived");
print("  P_2(x) = " + @text(p2(x)));
print("  P_3(x) = " + @text(p3(x)));
print("  P_4(x) = " + @text(p4(x)));
print("  P_5(x) = " + @text(p5(x)));
print("");

print("What the compiler integrated:  integral(-1,1) P_m P_n dx, m, n = 0..5");
print("  m = 0   " + @text(@part(gram, 0)));
print("  m = 1   " + @text(@part(gram, 1)));
print("  m = 2   " + @text(@part(gram, 2)));
print("  m = 3   " + @text(@part(gram, 3)));
print("  m = 4   " + @text(@part(gram, 4)));
print("  m = 5   " + @text(@part(gram, 5)));
print("  2/(2n+1) on the diagonal, exact zeros off it: orthogonal, exactly");
print("");

# The endpoint identities, evaluated by the program.
print("Endpoint values, which are exact");
print("  " + fmt_right("n", 4) + fmt_right("P_n(1)", 12)
      + fmt_right("P_n(-1)", 12) + fmt_right("(-1)^n", 10));
print("  " + fmt_repeat("-", 38));
var endpoint_misses: int = 0;
for n in range(6):
    var sign: float = 1.0;
    if n % 2 == 1:
        sign = -1.0;
    ::
    if (legendre(n, 1.0) != 1.0) or (legendre(n, -1.0) != sign):
        endpoint_misses = endpoint_misses + 1;
    ::
    print("  " + fmt_right(str(n), 4)
          + fmt_right(fmt_fixed(legendre(n, 1.0), 4), 12)
          + fmt_right(fmt_fixed(legendre(n, -1.0), 4), 12)
          + fmt_right(fmt_fixed(sign, 0), 10));
::
print("  values that are not exactly 1 or (-1)^n: " + str(endpoint_misses));
print("");

# The Gram matrix again, now in the program: the compiler's exact matrix,
# materialised as doubles, against Simpson on the polynomials themselves. The
# table is written out rather than named `gram`: a formal-free `expr` holding a
# listing prints and indexes fine, but is refused as the initialiser of a
# `matrix`, while the same `@table` in place is accepted.
var exact: matrix[float, 6, 6] = @table[m = 0..5, n = 0..5](
    @integrate[x = -1. .. 1.](@part(family(x), m) * @part(family(x), n)));
var off_simpson: float = 0.0;
var off_exact: float = 0.0;
print("The same integrals by Simpson's rule at run time, 400 panels");
print("  " + fmt_right("n", 4) + fmt_right("Simpson", 22)
      + fmt_right("compiler, 2/(2n+1)", 22) + fmt_right("error", 12));
print("  " + fmt_repeat("-", 60));
for m in range(6):
    for n in range(6):
        if m != n:
            off_simpson = max(off_simpson, abs(simpson_of_product(m, n, 400)));
            off_exact = max(off_exact, abs(exact[m, n]));
        ::
    ::
    let computed: float = simpson_of_product(m, m, 400);
    print("  " + fmt_right(str(m), 4) + fmt_right(fmt_fixed(computed, 16), 22)
          + fmt_right(fmt_fixed(exact[m, m], 16), 22)
          + fmt_right(fmt_sci(computed - exact[m, m], 2), 12));
::
print("  largest |integral P_m P_n|, m != n:  Simpson "
      + fmt_sci(off_simpson, 2)
      + ",  compiler " + fmt_sci(off_exact, 2));
print("  the error grows with n because Simpson's does: P_5^2 has degree 10");

# THE FIGURES, named from the prefix in the first argument.
if argc() >= 1:
    let stem: string = argv(1);
    let fine: int = 201;
    var xs: vector[float, fine];
    for i in range(fine):
        xs[i] = -1.0 + 2.0 * float(i) / float(fine - 1);
    ::
    # P_0 and P_1 are what the recurrence was given, so they are drawn as
    # guides; the four it derived carry the colours.
    var colours: vector[string, 6] = ["#999999", "#bbbbbb", "#3b6ea5",
                                      "#2e8b57", "#cc6600", "#7d3c98"];
    var dashes: vector[string, 6] = ["3,3", "1,3", "", "", "", ""];
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "Legendre polynomials from Bonnet's recurrence",
        xlabel = "x", ylabel = "P_n(x)", xmin = -1., xmax = 1.,
        ymin = -1.1, ymax = 2.3,
        copyright = figure_copyright, licence = figure_licence));
    for n in range(6):
        var ys: vector[float, fine];
        for i in range(fine):
            ys[i] = legendre(n, xs[i]);
        ::
        var label: string = "P_" + str(n) + ", derived";
        if n < 2:
            label = "P_" + str(n) + ", given";
        ::
        plot_add(ref p, xs, ys,
                 curve_style(colour = colours[n], width = 1.6,
                             dash = dashes[n]),
                 label);
    ::
    let s1: canvas_status = plot_write_svg(p, stem + ".polynomials.svg");

    # Simpson's error in the normalisation, panel count doubling from 2 to
    # 32768. An integrand of degree 2n <= 3 is integrated exactly, and a zero
    # has no place on a decade axis, so P_0 and P_1 are not drawn.
    let levels: int = 15;
    var panels: vector[float, levels];
    for k in range(levels):
        panels[k] = 2. ^ float(k + 1);
    ::
    var q: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "Simpson's error in integral(-1,1) P_n^2 dx",
        xlabel = "panels", ylabel = "|Simpson - 2/(2n+1)|",
        logx = true, logy = true, ymin = 1.e-17, ymax = 10.,
        copyright = figure_copyright, licence = figure_licence));
    for n in range(4):
        var es: vector[float, levels];
        for k in range(levels):
            es[k] = abs(simpson_of_product(n + 2, n + 2, int(panels[k]))
                        - exact[n + 2, n + 2]);
        ::
        plot_add(ref q, panels, es,
                 curve_style(colour = colours[n + 2], width = 1.3,
                             marker = 3.5),
                 "P_" + str(n + 2) + "^2, degree " + str(2 * (n + 2)));
    ::
    var gx: vector[float, 2] = [8., 32768.];
    var gy: vector[float, 2] = [1.e-3, 1.e-3 * (8. / 32768.) ^ 4];
    plot_add(ref q, gx, gy,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "slope -4, Simpson's order");
    let s2: canvas_status = plot_write_svg(q, stem + ".quadrature.svg");

    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".polynomials.svg", 54)
              + "P_0 .. P_5 on [-1, 1]");
        print("  " + fmt_left(stem + ".quadrature.svg", 54)
              + "Simpson's error");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 03 - Legendre polynomials from a recurrence the compiler replays
#   ========================================================================
#
#   The problem
#     (n + 1) P_n+1(x) = (2n + 1) x P_n(x) - n P_n-1(x),   P_0 = 1,  P_1 = x
#     replayed four times while compiling, by the `derive` recipe Bonnet
#
#   What the compiler derived
#     P_2(x) = 3 * x * x / 2 - 1 / 2
#     P_3(x) = (5 * x * x / 2 - 3 / 2) * x
#     P_4(x) = (35 * x * x / 8 - 15 / 4) * x * x + 3 / 8
#     P_5(x) = ((63 * x * x / 8 - 35 / 4) * x * x + 15 / 8) * x
#
#   What the compiler integrated:  integral(-1,1) P_m P_n dx, m, n = 0..5
#     m = 0   {2, 0, 0, 0, 0, 0}
#     m = 1   {0, 2 / 3, 0, 0, 0, 0}
#     m = 2   {0, 0, 2 / 5, 0, 0, 0}
#     m = 3   {0, 0, 0, 2 / 7, 0, 0}
#     m = 4   {0, 0, 0, 0, 2 / 9, 0}
#     m = 5   {0, 0, 0, 0, 0, 2 / 11}
#     2/(2n+1) on the diagonal, exact zeros off it: orthogonal, exactly
#
#   Endpoint values, which are exact
#        n      P_n(1)     P_n(-1)    (-1)^n
#     --------------------------------------
#        0      1.0000      1.0000         1
#        1      1.0000     -1.0000        -1
#        2      1.0000      1.0000         1
#        3      1.0000     -1.0000        -1
#        4      1.0000      1.0000         1
#        5      1.0000     -1.0000        -1
#     values that are not exactly 1 or (-1)^n: 0
#
#   The same integrals by Simpson's rule at run time, 400 panels
#        n               Simpson    compiler, 2/(2n+1)       error
#     ------------------------------------------------------------
#        0    2.0000000000000000    2.0000000000000000    0.00e+00
#        1    0.6666666666666669    0.6666666666666666    2.22e-16
#        2    0.4000000003750002    0.4000000000000000    3.75e-10
#        3    0.2857142896725262    0.2857142857142857    3.96e-09
#        4    0.2222222424283855    0.2222222222222222    2.02e-08
#        5    0.1818182532553190    0.1818181818181818    7.14e-08
#     largest |integral P_m P_n|, m != n:  Simpson 2.08e-08,  compiler 0.00e+00
#     the error grows with n because Simpson's does: P_5^2 has degree 10
#
# Read the four polynomials against the textbook forms:
#
#     P_2 = (3x^2 - 1)/2
#     P_3 = (5x^3 - 3x)/2
#     P_4 = (35x^4 - 30x^2 + 3)/8
#     P_5 = (63x^5 - 70x^3 + 15x)/8
#
# and every coefficient agrees, as an exact fraction: the replay divides by
# n + 1 in rational arithmetic, so 35/8 stays 35/8 until the program rounds it
# to a double - where it happens to be exact anyway, as are all twelve
# coefficients here, which is why the endpoint values hold to the last bit.
#
# `@simplify` returned each one in nested-multiplication form - `(5 * x * x / 2
# - 3 / 2) * x` rather than `5 * x^3 / 2 - 3 * x / 2` - which is Horner's
# scheme, reached because it ranks well on both of the simplifier's criteria at
# once: it is shorter and it is the form that evaluates a polynomial most
# accurately. Nothing asked for it.
#
# The Gram matrix is the strongest check in the file and costs the program
# nothing: 36 definite integrals, each the antiderivative of a polynomial
# evaluated at +1 and -1 in exact arithmetic, so the zeros are zeros and the
# diagonal is 2/(2n+1) as a fraction. Simpson's rule, repeating it at run time,
# reaches the same matrix only to 7e-8, and the error grows with the order -
# that is the QUADRATURE, not the polynomials. Simpson's error scales with the
# fourth derivative of the integrand, and P_5^2 is a tenth-degree polynomial
# whose fourth derivative is far larger than P_2^2's; the quadrature figure
# shows every curve falling at slope -4 until rounding stops it near 1e-15.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 03 - Legendre polynomials from a recurrence the compiler replays
========================================================================

The problem
  (n + 1) P_n+1(x) = (2n + 1) x P_n(x) - n P_n-1(x),   P_0 = 1,  P_1 = x
  replayed four times while compiling, by the `derive` recipe Bonnet

What the compiler derived
  P_2(x) = 3 * x * x / 2 - 1 / 2
  P_3(x) = (5 * x * x / 2 - 3 / 2) * x
  P_4(x) = (35 * x * x / 8 - 15 / 4) * x * x + 3 / 8
  P_5(x) = ((63 * x * x / 8 - 35 / 4) * x * x + 15 / 8) * x

What the compiler integrated:  integral(-1,1) P_m P_n dx, m, n = 0..5
  m = 0   {2, 0, 0, 0, 0, 0}
  m = 1   {0, 2 / 3, 0, 0, 0, 0}
  m = 2   {0, 0, 2 / 5, 0, 0, 0}
  m = 3   {0, 0, 0, 2 / 7, 0, 0}
  m = 4   {0, 0, 0, 0, 2 / 9, 0}
  m = 5   {0, 0, 0, 0, 0, 2 / 11}
  2/(2n+1) on the diagonal, exact zeros off it: orthogonal, exactly

Endpoint values, which are exact
     n      P_n(1)     P_n(-1)    (-1)^n
  --------------------------------------
     0      1.0000      1.0000         1
     1      1.0000     -1.0000        -1
     2      1.0000      1.0000         1
     3      1.0000     -1.0000        -1
     4      1.0000      1.0000         1
     5      1.0000     -1.0000        -1
  values that are not exactly 1 or (-1)^n: 0

The same integrals by Simpson's rule at run time, 400 panels
     n               Simpson    compiler, 2/(2n+1)       error
  ------------------------------------------------------------
     0    2.0000000000000000    2.0000000000000000    0.00e+00
     1    0.6666666666666669    0.6666666666666666    2.22e-16
     2    0.4000000003750002    0.4000000000000000    3.75e-10
     3    0.2857142896725262    0.2857142857142857    3.96e-09
     4    0.2222222424283855    0.2222222222222222    2.02e-08
     5    0.1818182532553190    0.1818181818181818    7.14e-08
  largest |integral P_m P_n|, m != n:  Simpson 2.08e-08,  compiler 0.00e+00
  the error grows with n because Simpson's does: P_5^2 has degree 10

Files
  results/main.polynomials.svg                          P_0 .. P_5 on [-1, 1]
  results/main.quadrature.svg                           Simpson's error
```

Against the textbook forms - `P_4 = (35x^4 - 30x^2 + 3)/8`, `P_5 = (63x^5 -
70x^3 + 15x)/8` - every coefficient agrees as an exact fraction: the replay
divides by `n + 1` in rational arithmetic, so 35/8 stays 35/8 until the program
rounds it to a double. All twelve coefficients happen to be exact doubles, which
is why the endpoint values hold to the last bit.

`@simplify` returned each polynomial in nested-multiplication form,
`(5 * x * x / 2 - 3 / 2) * x` rather than `5 * x^3 / 2 - 3 * x / 2`. That is
Horner's scheme, reached because it is both the shorter form and the one that
evaluates a polynomial most accurately. Nothing asked for it.

The Gram matrix is the strongest check and costs the program nothing: 36
antiderivatives evaluated at +1 and -1 in exact arithmetic, so the zeros are
zeros. Simpson's rule reaches the same matrix only to 7e-8, and its error grows
with the order. That is the quadrature, not the polynomials: Simpson's error
scales with the integrand's fourth derivative, and `P_5^2` has degree ten.

A formal-free `expr` holding a listing prints and indexes, but is refused as the
initialiser of a `matrix`; the same `@table` written in place is accepted, which
is why the program spells it out twice.

## Results

![P_0 to P_5 on -1 to 1: the two the recurrence was given in grey, the four it derived in colour.](../../../../../examples/buchar/symbolic/03_legendre_recurrence/results/main.polynomials.svg)

*Figure 1.* P_0 to P_5 on -1 to 1: the two the recurrence was given in grey, the four it derived in colour.

![Simpson's error in the integral of P_n^2 against the panel count on decade axes, falling at slope -4 until rounding stops it near 1e-15.](../../../../../examples/buchar/symbolic/03_legendre_recurrence/results/main.quadrature.svg)

*Figure 2.* Simpson's error in the integral of P_n^2 against the panel count on decade axes, falling at slope -4 until rounding stops it near 1e-15.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
