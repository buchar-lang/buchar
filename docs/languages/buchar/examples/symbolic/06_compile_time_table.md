<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A table of binomial coefficients built by the compiler

A row of binomial coefficients is computed, checked and stored entirely by the
compiler, and the finished program uses it as if someone had typed the numbers
in. The executable contains seven integers - 1, 6, 15, 20, 15, 6, 1 - as an
initialised array: no factorials computed at run time, no loop filling the
table, no startup cost before the first use.

## What it demonstrates

- `{...}` listings and `@table`, which builds one from an index range.
- `@product` and `@sum` over an index range.
- `@length` and `@part`, which ask a listing about itself.
- `@select`, a lazy compile-time choice: only the branch it chooses is
  evaluated.
- A listing materialised into a run-time `array[int, 7]`.

## Building the row

```text
C(n, k) = n! / (k! (n - k)!)
```

`0!` to `6!` are exact integers, `@product[i = 1..k](i)`. An empty range for
`k = 0` is refused, so `@select(k == 0, 1, ...)` supplies the 1 - and because
`@select` evaluates only the branch it chooses, the empty product is never
formed at all.

The factorials are integers on purpose. The compact running product
`C(n, k) = product of (n - k + i) / i` over floats gives
`{1, 6, 15, 20, 15, 6.000000000000001, 1}` for this row: no single ratio is
exact and the errors do not all cancel. Over integers every division divides
evenly. The listing machinery does not choose between the two - the types in the
expression do.

## The checks

```text
sum over k of C(n, k)          = 2^n          64 for n = 6
C(n, k)                        = C(n, n - k)
sum over k of (-1)^k C(n, k)   = 0
(1 + x)^6                      = sum over k of C(6, k) x^k
```

The last is measured at run time: the expansion evaluated from the array against
`(1 + x)^6` computed directly. Agreement is what proves the array is the table
it claims to be rather than seven plausible numbers.

## The program

```buchar
# A table of binomial coefficients built entirely by the compiler, checked by
# two identities, and then used by the finished program as if someone had typed
# the numbers in.
#
# Demonstrates: `{...}` listings, `@table`, `@product`, `@sum`, `@length`,
# `@part`, `@select` as a lazy compile-time choice, and a listing materialised
# into a run-time `array`.
#
#     C(n, k) = n! / (k! (n - k)!)
#
# THE POINT. Everything between here and the run-time sections runs in the
# compiler. The executable contains the seven numbers 1, 6, 15, 20, 15, 6, 1 as
# an initialised array - no factorials are computed at run time, no loop fills
# the table, and there is no startup cost to pay before the first use. A reader
# who would otherwise write the table out by hand, or compute it once into a
# static, gets it computed and checked instead, in a form that changes when the
# order changes.
#
# THE IDENTITIES TO CHECK. Two, both exact for integers:
#
#     sum over k of C(n, k)  = 2^n        64 for n = 6
#     C(n, k) = C(n, n - k)               the row reads the same backwards
#
# and one measured at run time: the expansion
#
#     (1 + x)^6 = sum over k of C(6, k) x^k
#
# evaluated from the table and compared with `(1 + x)^6` computed directly.
# Agreement there is what proves the table is the table it claims to be, rather
# than seven plausible numbers.
#
# A NOTE ON EXACTNESS, WHICH IS WHY THE FACTORIALS ARE INTEGERS. The compact way
# to write a binomial coefficient is the running product
#
#     C(n, k) = product over i of (n - k + i) / i
#
# and over floats it gives {1, 6, 15, 20, 15, 6.000000000000001, 1} for this
# row: no single ratio is exact and the errors do not all cancel. Over integers
# the factorial route below is exact, because every division it performs divides
# evenly. The listing machinery does not choose between them - the types in the
# expression do.
#
# THE FIGURES. Given a prefix (`main.exe results/main`), the program draws
# `<prefix>.table.svg` - the row as bars, each labelled with the integer the
# array holds - `<prefix>.expansion.svg`, the polynomial built from the table
# (markers) on the direct power (dashed) across [-2, 1], and
# `<prefix>.difference.svg`, their relative difference on a decade axis, which
# is rounding everywhere and large only next to the root at x = -1. Without an
# argument it prints and draws nothing.

import io.plot.listplot;
import io.text.format;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# One line of the "derived" block: what was asked for, then the text the
# compiler rendered with `@text` while compiling.
def derived(name: string, value: string, meaning: string) -> void:
    print("  " + fmt_left(name, 16) + fmt_left(value, 28) + meaning);
::

print("Example 06 - a table of binomial coefficients built by the compiler");
print(fmt_repeat("=", 72));
print("");

print("The problem");
print("  C(6, k) = 6! / (k! (6 - k)!),  k = 0..6,  as a table the finished");
print("  program holds but never computes");
print("");

# 0! through 6!, as exact integers. `@product[i = 1..k]` would need an empty
# range for k = 0, which is refused, so `@select` supplies the 1 - and because
# `@select` evaluates only the branch it chooses, the empty product in the other
# branch is never formed at all. The row itself is 6! divided by k! (6-k)!,
# every division exact; what the listing knows about itself, and the row sum,
# are folded before the program exists.
print("What the compiler derived");
derived("0! .. 6!",
        @text(@table[k = 0..6](@select(k == 0, 1, @product[i = 1..k](i)))),
        "@product, @select");
derived("C(6, k)", @text(@table[k = 0..6](
    720 / (  @select(k == 0, 1, @product[i = 1..k](i))
           * @select(k == 6, 1, @product[i = 1..(6 - k)](i))))),
        "@table of 6!/(k!(6-k)!)");
derived("@length", @text(@length(@table[k = 0..6](
    720 / (  @select(k == 0, 1, @product[i = 1..k](i))
           * @select(k == 6, 1, @product[i = 1..(6 - k)](i)))))),
        "seven entries");
derived("@part(row, 3)", @text(@part(@table[k = 0..6](
    720 / (  @select(k == 0, 1, @product[i = 1..k](i))
           * @select(k == 6, 1, @product[i = 1..(6 - k)](i)))), 3)),
        "the middle term");
derived("@sum", @text(@sum(@table[k = 0..6](
    720 / (  @select(k == 0, 1, @product[i = 1..k](i))
           * @select(k == 6, 1, @product[i = 1..(6 - k)](i)))))),
        "and 2^6 = 64");
print("");

# The table as run-time storage. This declaration is the whole cost of the
# table in the finished program: seven integers, already known.
var binomial: array[int, 7] = @table[k = 0..6](
    720 / (  @select(k == 0, 1, @product[i = 1..k](i))
           * @select(k == 6, 1, @product[i = 1..(6 - k)](i))));

var symmetric: bool = true;
var total: int = 0;
var alternating: int = 0;
var sign: int = 1;
print("The array the program actually holds");
print("  " + fmt_right("k", 5) + fmt_right("C(6,k)", 10)
      + fmt_right("C(6,6-k)", 11));
print("  " + fmt_repeat("-", 26));
for k in range(7):
    print("  " + fmt_right(str(k), 5) + fmt_right(str(binomial[k]), 10)
          + fmt_right(str(binomial[6 - k]), 11));
    if binomial[k] != binomial[6 - k]:
        symmetric = false;
    ::
    total = total + binomial[k];
    alternating = alternating + sign * binomial[k];
    sign = -sign;
::
print("  symmetric: " + str(symmetric) + ",  row sum " + str(total)
      + " = 2^6,  alternating sum " + str(alternating));
print("");

# The expansion, evaluated from the table and checked against the direct power.
# This is the only real arithmetic in the program.
def expand_from_table(coefficients: array[int, 7], x: float) -> float:
    var total: float = 0.0;
    var power: float = 1.0;
    for k in range(7):
        total = total + float(coefficients[k]) * power;
        power = power * x;
    ::
    return total;
::

print("(1 + x)^6 from the table, against the direct power");
print("  " + fmt_right("x", 6) + fmt_right("from table", 16)
      + fmt_right("(1 + x)^6", 16) + fmt_right("difference", 12));
print("  " + fmt_repeat("-", 50));
var worst: float = 0.0;
for i in range(7):
    let x: float = -1.5 + 0.5 * float(i);
    let from_table: float = expand_from_table(binomial, x);
    let direct: float = (1.0 + x)^6;
    worst = max(worst, abs(from_table - direct));
    print("  " + fmt_right(fmt_fixed(x, 1), 6)
          + fmt_right(fmt_fixed(from_table, 6), 16)
          + fmt_right(fmt_fixed(direct, 6), 16)
          + fmt_right(fmt_sci(from_table - direct, 2), 12));
::
print("  largest difference " + fmt_sci(worst, 2)
      + " - exact at these seven dyadic points");

# The same comparison on a fine grid, where x is not dyadic and both routes
# round. The difference is measured relative to (1 + x)^6.
let fine: int = 301;
var grid: vector[float, fine];
var relative: vector[float, fine];
var widest: float = 0.0;
var widest_at: float = 0.0;
for i in range(fine):
    grid[i] = -2.0 + 3.0 * float(i) / float(fine - 1);
    let direct: float = (1.0 + grid[i])^6;
    relative[i] = 0.0;
    if direct != 0.0:
        relative[i] = abs(expand_from_table(binomial, grid[i]) - direct)
                      / direct;
    ::
    if relative[i] > widest:
        widest = relative[i];
        widest_at = grid[i];
    ::
::
print("  over " + str(fine) + " points of [-2, 1]: largest relative difference "
      + fmt_sci(widest, 1) + " at x = " + fmt_fixed(widest_at, 2));
print("  - cancellation in the sum next to the root at x = -1, not the table");

# THE FIGURES, named from the prefix in the first argument.
if argc() >= 1:
    let stem: string = argv(1);
    # No bar kind exists, so each bar is an epilog rectangle in data
    # coordinates, inside ranges set explicitly, with its value above it.
    var p: plot = plot_new(plot_options(
        width = 720., height = 360.,
        title = "C(6, k), the array the compiler built",
        xlabel = "k", ylabel = "C(6, k)", xmin = -0.7, xmax = 6.7,
        ymin = 0., ymax = 23., legend = false,
        copyright = figure_copyright, licence = figure_licence));
    for k in range(7):
        let v: float = float(binomial[k]);
        plot_epilog_rect(ref p, float(k) - 0.35, 0., float(k) + 0.35, v,
                         "#3b6ea5", 1.5);
        plot_epilog_text(ref p, float(k), v + 1., str(binomial[k]),
                         "#222222", 13.);
    ::
    let s1: canvas_status = plot_write_svg(p, stem + ".table.svg");

    # The expansion against the direct power: the power dashed on a fine grid,
    # the table's polynomial as a marker at every tenth grid point. A decade
    # axis shows both halves of the interval, the power falling to its root at
    # x = -1 and rising to 64; the root itself is a zero, which breaks both.
    var direct_curve: vector[float, fine];
    for i in range(fine):
        direct_curve[i] = (1.0 + grid[i])^6;
    ::
    let marks: int = 31;
    var mx: vector[float, marks];
    var my: vector[float, marks];
    for m in range(marks):
        mx[m] = grid[10 * m];
        my[m] = expand_from_table(binomial, mx[m]);
    ::
    var q: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "(1 + x)^6 = sum of C(6, k) x^k",
        xlabel = "x", ylabel = "y", xmin = -2., xmax = 1., logy = true,
        ymin = 1.e-13, ymax = 1.e5,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref q, grid, direct_curve,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
             "(1 + x)^6, direct");
    plot_add(ref q, mx, my,
             curve_style(colour = "#3b6ea5", width = 1.2, marker = 3.5),
             "from the table, every 10th point");
    let s2: canvas_status = plot_write_svg(q, stem + ".expansion.svg");

    # The relative difference on a decade axis. Where the two agree to the last
    # bit it is zero, and a zero has no place on a log axis, so it breaks the
    # curve there.
    var r: plot = plot_new(plot_options(
        width = 720., height = 360.,
        title = "|table - direct| / (1 + x)^6",
        xlabel = "x", ylabel = "relative difference", logy = true,
        xmin = -2., xmax = 1., ymin = 1.e-17, ymax = 1., legend = false,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref r, grid, relative,
             curve_style(colour = "#3b6ea5", width = 1.2, marker = 2.5), "");
    plot_epilog_line(ref r, -1., 1.e-17, -1., 1., "#999999", 1.);
    let s3: canvas_status = plot_write_svg(r, stem + ".difference.svg");

    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2) and plot_ok(s3):
        print("  " + fmt_left(stem + ".table.svg", 54) + "the row as bars");
        print("  " + fmt_left(stem + ".expansion.svg", 54)
              + "table against (1+x)^6");
        print("  " + fmt_left(stem + ".difference.svg", 54)
              + "relative difference");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 06 - a table of binomial coefficients built by the compiler
#   ========================================================================
#
#   The problem
#     C(6, k) = 6! / (k! (6 - k)!),  k = 0..6,  as a table the finished
#     program holds but never computes
#
#   What the compiler derived
#     0! .. 6!        {1, 1, 2, 6, 24, 120, 720}  @product, @select
#     C(6, k)         {1, 6, 15, 20, 15, 6, 1}    @table of 6!/(k!(6-k)!)
#     @length         7                           seven entries
#     @part(row, 3)   20                          the middle term
#     @sum            64                          and 2^6 = 64
#
#   The array the program actually holds
#         k    C(6,k)   C(6,6-k)
#     --------------------------
#         0         1          1
#         1         6          6
#         2        15         15
#         3        20         20
#         4        15         15
#         5         6          6
#         6         1          1
#     symmetric: true,  row sum 64 = 2^6,  alternating sum 0
#
#   (1 + x)^6 from the table, against the direct power
#          x      from table       (1 + x)^6  difference
#     --------------------------------------------------
#       -1.5        0.015625        0.015625    0.00e+00
#       -1.0        0.000000        0.000000    0.00e+00
#       -0.5        0.015625        0.015625    0.00e+00
#        0.0        1.000000        1.000000    0.00e+00
#        0.5       11.390625       11.390625    0.00e+00
#        1.0       64.000000       64.000000    0.00e+00
#        1.5      244.140625      244.140625    0.00e+00
#     largest difference 0.00e+00 - exact at these seven dyadic points
#     over 301 points of [-2, 1]: largest relative difference 4.5e-03 at x = -1.01
#     - cancellation in the sum next to the root at x = -1, not the table
#
# Every difference in the seven-point table is exactly zero, which is more than
# the table being right: it says the expansion and the direct sixth power agree
# bit for bit. They need not have. Both routes are exact there only because
# every value involved - 0.015625 = 2^-6, 11.390625, 244.140625 - is a dyadic
# rational representable in a double, so neither the seven-term sum nor the
# repeated squaring loses anything.
#
# THE FINE GRID SAYS WHAT HAPPENS OTHERWISE, and it is not the table's fault.
# Away from x = -1 the two agree to about 1e-16 relative, the last bit or two.
# Next to x = -1 the sum 1 - 6.06 + 15.3 - ... adds numbers of size 20 to reach
# (0.01)^6 = 1e-12, so the rounding of each term, about 1e-15, is a large
# fraction of the answer: 4.5e-3 at x = -1.01. The direct power has no such
# cancellation. The difference figure draws that spike; the coefficients are
# exact integers throughout. Any expanded form of a polynomial loses relative
# accuracy next to a multiple root - Horner's included - and the factored form
# is the one to evaluate there.
#
# The row sum appears twice on purpose: once as `@sum`, folded by the compiler
# into the string `64`, and once as `total`, accumulated by the program from the
# array at run time. Those are two different machines agreeing on the same
# identity, and the second is the one that would notice if the materialisation
# into `array[int, 7]` had dropped or reordered an element.
#
# The alternating sum is 0, which is `sum (-1)^k C(n,k) = 0` - the expansion
# evaluated at x = -1, which is why the value there is exactly 0. It is the
# second classical check on the row, and it costs nothing extra.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 06 - a table of binomial coefficients built by the compiler
========================================================================

The problem
  C(6, k) = 6! / (k! (6 - k)!),  k = 0..6,  as a table the finished
  program holds but never computes

What the compiler derived
  0! .. 6!        {1, 1, 2, 6, 24, 120, 720}  @product, @select
  C(6, k)         {1, 6, 15, 20, 15, 6, 1}    @table of 6!/(k!(6-k)!)
  @length         7                           seven entries
  @part(row, 3)   20                          the middle term
  @sum            64                          and 2^6 = 64

The array the program actually holds
      k    C(6,k)   C(6,6-k)
  --------------------------
      0         1          1
      1         6          6
      2        15         15
      3        20         20
      4        15         15
      5         6          6
      6         1          1
  symmetric: true,  row sum 64 = 2^6,  alternating sum 0

(1 + x)^6 from the table, against the direct power
       x      from table       (1 + x)^6  difference
  --------------------------------------------------
    -1.5        0.015625        0.015625    0.00e+00
    -1.0        0.000000        0.000000    0.00e+00
    -0.5        0.015625        0.015625    0.00e+00
     0.0        1.000000        1.000000    0.00e+00
     0.5       11.390625       11.390625    0.00e+00
     1.0       64.000000       64.000000    0.00e+00
     1.5      244.140625      244.140625    0.00e+00
  largest difference 0.00e+00 - exact at these seven dyadic points
  over 301 points of [-2, 1]: largest relative difference 4.5e-03 at x = -1.01
  - cancellation in the sum next to the root at x = -1, not the table

Files
  results/main.table.svg                                the row as bars
  results/main.expansion.svg                            table against (1+x)^6
  results/main.difference.svg                           relative difference
```

The row sum appears twice on purpose: once as `@sum`, folded by the compiler,
and once accumulated by the program from the array at run time. Two different
machines agree on one identity, and the second would notice if the array had
dropped or reordered an element.

Every difference in the seven-point table is exactly zero. Both routes are exact
there because every value involved - `0.015625 = 2^-6`, 11.390625, 244.140625 -
is a dyadic rational a double represents exactly.

The fine grid shows what happens otherwise, and it is not the table's fault. Away
from `x = -1` the two agree to the last bit or two. Next to `x = -1` the sum adds
terms of size 20 to reach `(0.01)^6 = 1e-12`, so the rounding of each term is a
large fraction of the answer: 4.5e-3 relative at `x = -1.01`. Any expanded form
of a polynomial loses relative accuracy next to a multiple root, and the
factored form is the one to evaluate there.

## Results

![The row C(6, k) as bars, each labelled with the integer the array holds.](../../../../../examples/buchar/symbolic/06_compile_time_table/results/main.table.svg)

*Figure 1.* The row C(6, k) as bars, each labelled with the integer the array holds.

![The polynomial built from the table as markers on the direct power (1 + x)^6, dashed, across -2 to 1 on a decade axis.](../../../../../examples/buchar/symbolic/06_compile_time_table/results/main.expansion.svg)

*Figure 2.* The polynomial built from the table as markers on the direct power (1 + x)^6, dashed, across -2 to 1 on a decade axis.

![Their relative difference on a decade axis: rounding everywhere, and large only next to the root at x = -1.](../../../../../examples/buchar/symbolic/06_compile_time_table/results/main.difference.svg)

*Figure 3.* Their relative difference on a decade axis: rounding everywhere, and large only next to the root at x = -1.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
