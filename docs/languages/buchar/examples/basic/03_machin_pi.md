<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Two ways to compute pi

Two methods sum the same series and stop once a term is smaller than the
accuracy asked of them. For six correct digits the classical method needs two
million terms; Machin's formula needs six. This example measures that
difference with ordinary loops rather than asserting it, and then measures it a
second way: not what an accuracy costs, but how accurate a given number of terms
is.

## What it demonstrates

- `while` loops that stop on an accuracy test.
- A function returning a tuple, unpacked into two names.
- An error budget spent across several terms, so the sum of the parts still
  meets the accuracy asked of the whole.
- A run-time setting read from a file, so one build answers the question for any
  accuracy.

## The mathematics

Both methods sum the arctangent series:

```text
arctan(x) = x - x^3/3 + x^5/5 - x^7/7 + ...

classical   pi = 4 arctan(1)
Machin      pi = 16 arctan(1/5) - 4 arctan(1/239)
```

At `x = 1` consecutive terms shrink like `1/n`, so the error of `n` terms falls
like `1/n` and a tenth of the error costs ten times the terms. Machin's formula
evaluates the same series at two small arguments, where each term is smaller than
the last by `x^2` - a factor of 25 for `arctan(1/5)` and of 57,121 for
`arctan(1/239)`. Each further term of the main series buys about 1.4 digits, the
decimal logarithm of 25.

## The program

```buchar
# Computes pi two ways to the same accuracy and reports what each one cost.
#
# Demonstrates: `while`, a tuple return unpacked into two names, an error
# budget spent across several terms, and a run-time setting read from a file.
#
# Both methods sum the arctangent series
#
#   arctan(x) = x - x^3/3 + x^5/5 - x^7/7 + ...
#
# and stop once a term is smaller than the accuracy asked of it. The classical
# method evaluates it at x = 1, where consecutive terms shrink so slowly that
# six correct digits cost hundreds of thousands of them. Machin's formula
#
#   pi = 16 arctan(1/5) - 4 arctan(1/239)
#
# evaluates the same series at two small arguments instead, where x^2 per term
# is 1/25 and 1/57121 - and reaches the same answer in single-digit iteration
# counts. That difference is the reason Machin's formula exists, and it is
# what this program measures rather than asserts.
#
# THE TWO TABLES AND THE FIGURES measure the same difference a second way: not
# "how many terms does this accuracy cost" but "how accurate are n terms". The
# classical error falls like 1/n, so n times the error settles at 1; Machin's
# falls by a constant factor per term, so the ratio of two consecutive errors
# settles at 1/25. On a log-log plot the first is a straight line of slope -1
# and the second a cliff; on a log-linear plot the second is the straight line.
#
# THE SETTINGS FILE holds one number, the required accuracy, so one build
# answers the question for any accuracy. `configs/` ships three:
#
#     main.exe configs/<name>.txt results/<name>.solution.txt results/<name>
#
# runs one of them from this directory, writes the accuracy table into the
# second file and draws the figures under the prefix in the third. Run with no
# argument, the program uses the compiled-in accuracy, which is also what
# `config_001_baseline` holds.

import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

def arctan_to_accuracy(x: float, required_error: float) -> tuple[float, int]:
    var sum: float = 0.0;
    var k: int = 0;
    var iterations: int = 0;

    var numerator: float = x;
    var denominator: float = 2 * k + 1;
    var term: float = numerator / denominator;

    while abs(term) >= required_error:
        sum = sum + term;
        iterations = iterations + 1;

        k = k + 1;
        numerator = -numerator * x * x;
        denominator = 2 * k + 1;
        term = numerator / denominator;
    ::

    return sum, iterations;
::

# The same series, cut after exactly `count` terms rather than at an accuracy.
# This is what the tables and figures need: the error that n terms leave.
def arctan_terms(x: float, count: int) -> float:
    var sum: float = 0.0;
    var numerator: float = x;
    for k in range(count):
        sum = sum + numerator / float(2 * k + 1);
        numerator = -numerator * x * x;
    ::
    return sum;
::

# Machin's formula with n terms in each of its two series.
def machin_terms(count: int) -> float:
    return 16.0 * arctan_terms(1.0 / 5.0, count)
           - 4.0 * arctan_terms(1.0 / 239.0, count);
::

# One row of the cost table.
def cost_row(method: string, terms: string, total: int, value: float) -> void:
    print("  " + fmt_left(method, 11) + fmt_left(terms, 11)
          + fmt_right(str(total), 9) + fmt_right(fmt_fixed(value, 10), 15)
          + fmt_right(fmt_sci(abs(value - pi), 2), 11));
::

# The required accuracy: compiled in, or read from the settings file.
var settings: vector[float, 1] = [0.000001];
var source: string = "no settings file - the compiled-in default";
if argc() >= 1:
    let r := loadtxt(argv(1), ref settings);
    if r == io_success:
        source = "read from      " + argv(1);
    else:
        source = "could not read " + argv(1) + " - the compiled-in default";
        settings = [0.000001];
    ::
::
let accuracy: float = settings[0];

print("Example 03 - pi from the arctangent series, two ways");
print(fmt_repeat("=", 72));
print("");

print("The problem");
print("  arctan(x) = x - x^3/3 + x^5/5 - ...   stopped once a term is small");
print("  classical   pi = 4 arctan(1)");
print("  Machin      pi = 16 arctan(1/5) - 4 arctan(1/239)");
print("");

print("Run settings");
print("  " + source);
print("  accuracy       " + fmt_sci(accuracy, 1));
print("");

# Method 1: pi = 4 arctan(1), so arctan(1) must be right to accuracy / 4.
let (atan_1, iterations_1) := arctan_to_accuracy(1.0, accuracy / 4.0);
let pi_classical: float = 4.0 * atan_1;

# Method 2: the error budget is split between the two terms, in proportion to
# the factor each is multiplied by - 16 and 4.
let (atan_5, iterations_5) := arctan_to_accuracy(1.0 / 5.0, accuracy / 32.0);
let (atan_239, iterations_239) := arctan_to_accuracy(1.0 / 239.0, accuracy / 8.0);
let pi_machin: float = 16.0 * atan_5 - 4.0 * atan_239;

print("What the accuracy cost");
print("  " + fmt_left("method", 11) + fmt_left("terms", 11)
      + fmt_right("total", 9) + fmt_right("pi", 15) + fmt_right("error", 11));
print("  " + fmt_repeat("-", 57));
cost_row("classical", str(iterations_1), iterations_1, pi_classical);
cost_row("Machin", str(iterations_5) + " + " + str(iterations_239),
         iterations_5 + iterations_239, pi_machin);
print("  both errors are below " + fmt_sci(accuracy, 1)
      + ": the classical series stops at a term under");
print("  accuracy / 4, Machin's two at accuracy / 32 and / 8"
      + " - half of it each");
print("");

# THE ACCURACY OF n TERMS, the same comparison turned around. The classical
# error is sampled at powers of ten up to the count the accuracy needed.
print("Classical: the error of n terms falls like 1/n");
print("  " + fmt_right("n", 9) + fmt_right("|error|", 12)
      + fmt_right("n x error", 12));
print("  " + fmt_repeat("-", 33));
var n: int = 1;
while n <= iterations_1:
    let err: float = abs(4.0 * arctan_terms(1.0, n) - pi);
    print("  " + fmt_right(str(n), 9) + fmt_right(fmt_sci(err, 2), 12)
          + fmt_right(fmt_fixed(float(n) * err, 5), 12));
    n = n * 10;
::
print("  n x error settles at 1: a tenth of the error costs ten times"
      + " the terms");
print("");

print("Machin: the error of n terms per series falls 25 times per term");
print("  " + fmt_right("n", 9) + fmt_right("|error|", 12)
      + fmt_right("ratio", 12));
print("  " + fmt_repeat("-", 33));
var previous: float = abs(machin_terms(1) - pi);
print("  " + fmt_right("1", 9) + fmt_right(fmt_sci(previous, 2), 12));
for count in range(2, 10):
    let err: float = abs(machin_terms(count) - pi);
    print("  " + fmt_right(str(count), 9) + fmt_right(fmt_sci(err, 2), 12)
          + fmt_right(fmt_fixed(err / previous, 5), 12));
    previous = err;
::
print("  the ratio tends to 1/25 = 0.04, the x^2 of arctan(1/5), from below");
print("  from n = 10 on it stays at " + fmt_sci(abs(machin_terms(12) - pi), 1)
      + ", two units in the last place of pi");

# THE ACCURACY TABLE. A second argument names a file for the classical and
# Machin errors at geometrically spaced n, four per decade, up to the classical
# count - the numbers the first figure draws. `savetxt` writes numbers only,
# so the columns are named here instead: n, classical error, Machin error.
var sampled: list[int];
var j: int = 0;
var sample: int = 1;
var last_sample: int = 0;
while sample <= iterations_1:
    if sample > last_sample:
        sampled.append(sample);
        last_sample = sample;
    ::
    j = j + 1;
    sample = int(round(10.0 ^ (float(j) / 4.0)));
::
# The classical errors in one pass over the series, read off as it passes each
# sampled count - the same additions in the same order as `arctan_terms`, so
# the same values. Machin's error stops changing once its terms fall under the
# last bit of the sum, which (1/5)^25 already does, so 12 terms stand in for
# any larger n.
var classical_err: vector[float, sampled.len];
var machin_err: vector[float, sampled.len];
var partial: float = 0.0;
var sign: float = 1.0;
var next: int = 0;
for k in range(sampled[sampled.len - 1]):
    partial = partial + sign / float(2 * k + 1);
    sign = -sign;
    if k + 1 == sampled[next]:
        classical_err[next] = abs(4.0 * partial - pi);
        machin_err[next] = abs(machin_terms(min(sampled[next], 12)) - pi);
        next = next + 1;
    ::
::

if argc() >= 2:
    var table: matrix[float, sampled.len, 3];
    for i in range(sampled.len):
        table[i, 0] = float(sampled[i]);
        table[i, 1] = classical_err[i];
        table[i, 2] = machin_err[i];
    ::
    let written := savetxt(argv(2), table, "whitespace", 12);
    print("");
    print("Files");
    if written == io_success:
        print("  " + fmt_left(argv(2), 54) + "n, classical, Machin");
    else:
        print("  could not write " + argv(2));
    ::
::

# THE FIGURES, named from the prefix in the third argument.
if argc() >= 3:
    let stem: string = argv(3);

    # Accuracy against terms on decade axes. The guides: a slope -1 line a
    # decade under the classical error, which runs parallel to it, and the
    # required accuracy, which each method crosses where it stopped.
    var ns: vector[float, sampled.len];
    for i in range(sampled.len):
        ns[i] = float(sampled[i]);
    ::
    let machin_n: int = 12;
    var mx: vector[float, machin_n];
    var my: vector[float, machin_n];
    for i in range(machin_n):
        mx[i] = float(i + 1);
        my[i] = abs(machin_terms(i + 1) - pi);
    ::
    let n_max: float = ns[sampled.len - 1];
    var gx: vector[float, 2] = [1.0, n_max];
    var gy: vector[float, 2] = [0.1, 0.1 / n_max];
    var ax: vector[float, 2] = [0.5, 2.0 * n_max];
    var ay: vector[float, 2] = [accuracy, accuracy];
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "the error of n terms,  |pi_n - pi|",
        xlabel = "terms n", ylabel = "|error|", logx = true, logy = true,
        xmin = 0.5, xmax = 2.0 * n_max, ymin = 1.e-16, ymax = 10.,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, gx, gy,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "slope -1");
    plot_add(ref p, ax, ay,
             curve_style(colour = "#bbbbbb", width = 1., dash = "1,3"),
             "required accuracy " + fmt_sci(accuracy, 1));
    plot_add(ref p, ns, classical_err,
             curve_style(colour = "#3b6ea5", width = 1.3, marker = 3.5),
             "classical, 4 arctan(1)");
    plot_add(ref p, mx, my,
             curve_style(colour = "#2e8b57", width = 1.3, marker = 3.5),
             "Machin, n terms per series");
    let s1: canvas_status = plot_write_svg(p, stem + ".terms.svg");

    # Machin alone on a linear n axis, where a geometric decrease is a straight
    # line. The guide falls 25 times per term and is drawn through n = 9, where
    # the ratio is nearest its limit; the last points are the rounding floor.
    # The required accuracy is drawn again. The run's stopping rule bounds the
    # next term against half the budget each, so it stops on the safe side of
    # this line - at 1e-6, four terms per series would already have done.
    var mg: vector[float, machin_n];
    for i in range(machin_n):
        mg[i] = my[8] * 25.0 ^ float(8 - i);
    ::
    var q: plot = plot_new(plot_options(
        width = 720., height = 360.,
        title = "Machin: a geometric decrease is a straight line on a log axis",
        xlabel = "terms n in each series", ylabel = "|error|", logy = true,
        xmin = 0.5, xmax = 12.5, ymin = 1.e-16, ymax = 1.,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref q, mx, mg,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "ratio 1/25 per term");
    var qx: vector[float, 2] = [0.5, 12.5];
    plot_add(ref q, qx, ay,
             curve_style(colour = "#bbbbbb", width = 1., dash = "1,3"),
             "required accuracy " + fmt_sci(accuracy, 1));
    plot_add(ref q, mx, my,
             curve_style(colour = "#2e8b57", width = 1.3, marker = 3.5),
             "Machin");
    let s2: canvas_status = plot_write_svg(q, stem + ".machin.svg");

    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".terms.svg", 54)
              + "error against terms");
        print("  " + fmt_left(stem + ".machin.svg", 54)
              + "Machin, log-linear");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 03 - pi from the arctangent series, two ways
#   ========================================================================
#
#   The problem
#     arctan(x) = x - x^3/3 + x^5/5 - ...   stopped once a term is small
#     classical   pi = 4 arctan(1)
#     Machin      pi = 16 arctan(1/5) - 4 arctan(1/239)
#
#   Run settings
#     no settings file - the compiled-in default
#     accuracy       1.0e-06
#
#   What the accuracy cost
#     method     terms          total             pi      error
#     ---------------------------------------------------------
#     classical  2000000      2000000   3.1415921536   5.00e-07
#     Machin     5 + 1              6   3.1415925847   6.89e-08
#     both errors are below 1.0e-06: the classical series stops at a term under
#     accuracy / 4, Machin's two at accuracy / 32 and / 8 - half of it each
#
#   Classical: the error of n terms falls like 1/n
#             n     |error|   n x error
#     ---------------------------------
#             1    8.58e-01     0.85841
#            10    9.98e-02     0.99753
#           100    1.00e-02     0.99998
#          1000    1.00e-03     1.00000
#         10000    1.00e-04     1.00000
#        100000    1.00e-05     1.00000
#       1000000    1.00e-06     1.00000
#     n x error settles at 1: a tenth of the error costs ten times the terms
#
#   Machin: the error of n terms per series falls 25 times per term
#             n     |error|       ratio
#     ---------------------------------
#             1    4.17e-02
#             2    9.96e-04     0.02389
#             3    2.84e-05     0.02850
#             4    8.81e-07     0.03106
#             5    2.88e-08     0.03269
#             6    9.74e-10     0.03382
#             7    3.38e-11     0.03465
#             8    1.19e-12     0.03526
#             9    4.31e-14     0.03618
#     the ratio tends to 1/25 = 0.04, the x^2 of arctan(1/5), from below
#     from n = 10 on it stays at 8.9e-16, two units in the last place of pi
#
# Two million terms against six, for the same six digits. The classical series
# needs 1/(2k+1) < 2.5e-7, so k passes two million; Machin's two series shrink
# by 1/25 and 1/57121 per term and are done almost at once.
#
# THE TWO SMALLER TABLES SAY WHY. The classical error of n terms is 1/n almost
# exactly - the n x error column reaches 1.00000 by a thousand terms - so every
# further digit multiplies the cost by ten. Machin's error is divided by nearly
# 25 per term, a fixed 1.4 digits bought by each one, until it meets the
# rounding of a double after ten terms. The first is called sublinear and the
# second linear convergence, and the figures under `results/` draw both: a
# slope -1 line on decade axes, and a straight line on a log-linear one.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds one number, the required accuracy. The second argument
names the table to write and the third the prefix the figures are named from.
With no arguments the program uses its compiled-in accuracy, `1e-6`, and writes
no files. The baseline run prints:

```text
Example 03 - pi from the arctangent series, two ways
========================================================================

The problem
  arctan(x) = x - x^3/3 + x^5/5 - ...   stopped once a term is small
  classical   pi = 4 arctan(1)
  Machin      pi = 16 arctan(1/5) - 4 arctan(1/239)

Run settings
  read from      configs/config_001_baseline.txt
  accuracy       1.0e-06

What the accuracy cost
  method     terms          total             pi      error
  ---------------------------------------------------------
  classical  2000000      2000000   3.1415921536   5.00e-07
  Machin     5 + 1              6   3.1415925847   6.89e-08
  both errors are below 1.0e-06: the classical series stops at a term under
  accuracy / 4, Machin's two at accuracy / 32 and / 8 - half of it each

Classical: the error of n terms falls like 1/n
          n     |error|   n x error
  ---------------------------------
          1    8.58e-01     0.85841
         10    9.98e-02     0.99753
        100    1.00e-02     0.99998
       1000    1.00e-03     1.00000
      10000    1.00e-04     1.00000
     100000    1.00e-05     1.00000
    1000000    1.00e-06     1.00000
  n x error settles at 1: a tenth of the error costs ten times the terms

Machin: the error of n terms per series falls 25 times per term
          n     |error|       ratio
  ---------------------------------
          1    4.17e-02
          2    9.96e-04     0.02389
          3    2.84e-05     0.02850
          4    8.81e-07     0.03106
          5    2.88e-08     0.03269
          6    9.74e-10     0.03382
          7    3.38e-11     0.03465
          8    1.19e-12     0.03526
          9    4.31e-14     0.03618
  the ratio tends to 1/25 = 0.04, the x^2 of arctan(1/5), from below
  from n = 10 on it stays at 8.9e-16, two units in the last place of pi

Files
  results/config_001_baseline.solution.txt              n, classical, Machin
  results/config_001_baseline.terms.svg                 error against terms
  results/config_001_baseline.machin.svg                Machin, log-linear
```

The second table shows `n` times the classical error settling at exactly 1. The
third shows the ratio of consecutive Machin errors approaching `1/25` from
below, until the error reaches two units in the last place of a double and
stops falling.

## Results

![The error of n terms for both methods on decade axes: the classical series falls along a line of slope -1, Machin's formula falls off a cliff.](../../../../../examples/buchar/basic/03_machin_pi/results/config_001_baseline.terms.svg)

*Figure 1.* The error of n terms for both methods on decade axes: the classical series falls along a line of slope -1, Machin's formula falls off a cliff.

![Machin's error alone against the number of terms on a logarithmic axis: a geometric decrease is a straight line, each term dividing the error by about 25.](../../../../../examples/buchar/basic/03_machin_pi/results/config_001_baseline.machin.svg)

*Figure 2.* Machin's error alone against the number of terms on a logarithmic axis: a geometric decrease is a straight line, each term dividing the error by about 25.

## Changing the accuracy

The two other settings files ask for three and for eight digits:

| Accuracy | Classical terms | Machin terms |
| --- | --- | --- |
| `1e-3` | 2,000 | 4 |
| `1e-6` | 2,000,000 | 6 |
| `1e-8` | 200,000,000 | 8 |

Three digits instead of six make the classical method a thousand times cheaper,
because its error is `1/n`. They save Machin's formula two terms, because each
of its terms buys a fixed number of digits. That asymmetry is the whole argument
for the formula.

![The error of n terms for both methods with the required accuracy set to 1e-8.](../../../../../examples/buchar/basic/03_machin_pi/results/config_003_tight.terms.svg)

*Figure 3.* The error of n terms for both methods with the required accuracy set to 1e-8.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
