<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A program and its own module

Eight measurements are summarised by a module kept in a second file beside the
program. The program uses what the module exports - a mean and a standard
deviation - and nothing else, so the module can change how it computes them
without the program noticing.

## What it demonstrates

- `module stats;` and `import stats;`, which brings the module's exported names
  in unqualified.
- `import stats as summary;`, which puts the same names behind a name of your
  choosing - the spelling to reach for when two modules export the same word.
- Exported and private declarations: every top-level name is exported except one
  beginning with an underscore.
- The standard library as modules too: `io.text.format` lays out the tables and
  `io.plot.listplot` draws the figure.

## Where a module is found

A dotted name is a path: `io.plot.listplot` is `io/plot/listplot.bu`. It is
looked for in the importing file's own directory first, then under each root
the `BUCLE_MODULE_PATH` environment variable names, then in the standard
library. A program and the modules it owns therefore travel together in one
folder.

A module's file name and its `module` name must match, so this one has to be
called `stats.bu`. Its leading underscore has that one meaning: `_sum_of` and
`_sample_count` are private, and writing `_sum_of(readings)` in `main.bu` is a
compile error rather than a name that happens to work.

## The program

The module, `stats.bu`:

```buchar
# A module of summary statistics, imported by `main.bu` beside it.
#
# A module's filename and its `module` name must match, so this file must be
# called `stats.bu`. Every top-level name is exported except one beginning with
# an underscore, which is private to the module - the underscore has that one
# meaning and is not used to mark an unused local.

module stats;

let _sample_count: int = 8;

def _sum_of(values: array[float, 8]) -> float:
    var total: float = 0.0;
    for value in values:
        total = total + value;
    ::
    return total;
::

def mean(values: array[float, 8]) -> float:
    return _sum_of(values) / float(_sample_count);
::

# The population standard deviation: the root of the mean squared deviation.
def stddev(values: array[float, 8]) -> float:
    let centre: float = mean(values);
    var total: float = 0.0;
    for value in values:
        total = total + (value - centre) * (value - centre);
    ::
    return sqrt(total / float(_sample_count));
::
```

The program that imports it:

```buchar
# Summarises a run of measurements using a module kept in a second file.
#
# Demonstrates: `import`, an aliased import, and the difference between an
# exported and a private declaration.
#
# `stats.bu` sits beside this file, and a module is looked for in the importing
# file's own directory before anywhere else - so a program and the modules it
# owns travel together. A plain `import` brings the module's exported names in
# unqualified; `import ... as` puts them behind a name of your choosing, which
# is what to reach for when two modules export the same word.
#
# THE STANDARD LIBRARY IS MODULES TOO. `io.text.format` lays out the tables and
# `io.plot.listplot` draws the figure. A dotted name is a path - `io/plot/
# listplot.bu` - looked for beside this file first, then under each `-I` root,
# then in the standard library.
#
# THE FIGURE. Given a prefix as its only argument, the program draws the
# readings with the two numbers `stats` computed for them - the mean, and a
# band one standard deviation either side of it - as `<prefix>.readings.svg`.

import stats;
import stats as summary;
import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

var readings: array[float, 8] =
    [20.5, 21.0, 20.75, 22.25, 21.5, 20.0, 23.0, 21.25];

print("Example 08 - summary statistics from a module in a second file");
print(fmt_repeat("=", 72));
print("");

var shown: string = "";
for value in readings:
    shown = shown + fmt_right(fmt_fixed(value, 2), 7);
::
print("The readings  (" + str(readings.dimensions(0)) + ")");
print(" " + shown);
print("");

# Exported directly, so the names are used as though they were declared here.
let centre: float = mean(readings);
let spread: float = stddev(readings);

print("What the module computed");
print("  " + fmt_left("mean(readings)", 26)
      + fmt_right(fmt_fixed(centre, 6), 10) + "   imported unqualified");
print("  " + fmt_left("stddev(readings)", 26)
      + fmt_right(fmt_fixed(spread, 6), 10) + "   imported unqualified");

# The same function, reached through the alias. Both spellings call one module,
# so they cannot disagree.
print("  " + fmt_left("summary.stddev(readings)", 26)
      + fmt_right(fmt_fixed(summary.stddev(readings), 6), 10)
      + "   through the alias, the same: "
      + str(summary.stddev(readings) == spread));
print("  the population standard deviation: the root of the mean squared");
print("  deviation from the mean, over all 8 readings");
print("");

# `_sum_of` and `_sample_count` are private to `stats`, so neither spelling
# reaches them and writing `_sum_of(readings)` here is a compile error rather
# than a name that happens to work.

print("Each reading against the mean");
print("  " + fmt_right("index", 5) + fmt_right("reading", 10)
      + fmt_right("deviation", 12) + fmt_right("in stddevs", 12));
print("  " + fmt_repeat("-", 39));
var above: int = 0;
var within: int = 0;
for value at index in readings:
    let deviation: float = value - centre;
    print("  " + fmt_right(str(index), 5) + fmt_right(fmt_fixed(value, 2), 10)
          + fmt_right(fmt_fixed(deviation, 5), 12)
          + fmt_right(fmt_fixed(deviation / spread, 3), 12));
    if abs(deviation) <= spread:
        within = within + 1;
    ::
::
for value in readings where value > centre:
    above = above + 1;
::
print("  above the mean: " + str(above) + " of " + str(readings.dimensions(0))
      + ";  within one stddev of it: " + str(within) + " of "
      + str(readings.dimensions(0)));

# THE FIGURE, only when a prefix is given. The readings carry markers, because
# a reading exists only at its index; the mean is drawn as a reference line
# and the band as two guides one standard deviation either side of it.
if argc() >= 1:
    let stem: string = argv(1);
    let count: int = readings.dimensions(0);
    var xs: vector[float, count];
    var ys: vector[float, count];
    for value at index in readings:
        xs[index] = float(index);
        ys[index] = value;
    ::
    var gx: vector[float, 2] = [-0.5, float(count) - 0.5];
    var gm: vector[float, 2] = [centre, centre];
    var gu: vector[float, 2] = [centre + spread, centre + spread];
    var gl: vector[float, 2] = [centre - spread, centre - spread];
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "the readings, with the mean and stddev from module stats",
        xlabel = "index", ylabel = "reading",
        xmin = -0.5, xmax = float(count) - 0.5, ymin = 19.5, ymax = 24.5,
        xticks = 8,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, gx, gu,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "mean +- one stddev, " + fmt_fixed(spread, 4));
    plot_add(ref p, gx, gl,
             curve_style(colour = "#999999", width = 1., dash = "3,3"), "");
    plot_add(ref p, gx, gm,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
             "mean " + fmt_fixed(centre, 5));
    plot_add(ref p, xs, ys,
             curve_style(colour = "#3b6ea5", width = 1.3, marker = 4.),
             "readings");
    let s1: canvas_status = plot_write_svg(p, stem + ".readings.svg");

    print("");
    print("Files");
    if plot_ok(s1):
        print("  " + fmt_left(stem + ".readings.svg", 54)
              + "readings, mean, band");
    else:
        print("  could not write the figure under " + stem);
    ::
::

# Output:
#
#   Example 08 - summary statistics from a module in a second file
#   ========================================================================
#
#   The readings  (8)
#      20.50  21.00  20.75  22.25  21.50  20.00  23.00  21.25
#
#   What the module computed
#     mean(readings)             21.281250   imported unqualified
#     stddev(readings)            0.905172   imported unqualified
#     summary.stddev(readings)    0.905172   through the alias, the same: true
#     the population standard deviation: the root of the mean squared
#     deviation from the mean, over all 8 readings
#
#   Each reading against the mean
#     index   reading   deviation  in stddevs
#     ---------------------------------------
#         0     20.50    -0.78125      -0.863
#         1     21.00    -0.28125      -0.311
#         2     20.75    -0.53125      -0.587
#         3     22.25     0.96875       1.070
#         4     21.50     0.21875       0.242
#         5     20.00    -1.28125      -1.415
#         6     23.00     1.71875       1.899
#         7     21.25    -0.03125      -0.035
#     above the mean: 3 of 8;  within one stddev of it: 5 of 8
#
# The eight readings sum to 170.25, so the mean is 21.28125 and the population
# standard deviation is sqrt(6.554687 / 8) = 0.905172. The deviation column
# sums to zero, which is what a mean is, and three readings lie above it.
#
# `_sum_of` and `_sample_count` did the counting inside `stats` and are
# private to it: this file uses what the module exports and nothing else, so
# `stats` can change how it sums without this file noticing.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figure is named from; without it the program
prints and draws nothing. It prints:

```text
Example 08 - summary statistics from a module in a second file
========================================================================

The readings  (8)
   20.50  21.00  20.75  22.25  21.50  20.00  23.00  21.25

What the module computed
  mean(readings)             21.281250   imported unqualified
  stddev(readings)            0.905172   imported unqualified
  summary.stddev(readings)    0.905172   through the alias, the same: true
  the population standard deviation: the root of the mean squared
  deviation from the mean, over all 8 readings

Each reading against the mean
  index   reading   deviation  in stddevs
  ---------------------------------------
      0     20.50    -0.78125      -0.863
      1     21.00    -0.28125      -0.311
      2     20.75    -0.53125      -0.587
      3     22.25     0.96875       1.070
      4     21.50     0.21875       0.242
      5     20.00    -1.28125      -1.415
      6     23.00     1.71875       1.899
      7     21.25    -0.03125      -0.035
  above the mean: 3 of 8;  within one stddev of it: 5 of 8

Files
  results/main.readings.svg                             readings, mean, band
```

The eight readings sum to 170.25, so the mean is 21.28125, and the population
standard deviation - over all eight readings, not seven - is
`sqrt(6.554687 / 8)` = 0.905172. The deviation column sums to zero, which is
what a mean is. Both spellings of `stddev` call one module, so they cannot
disagree.

## Results

![The eight readings by index, with the mean the module computed and a band one standard deviation either side of it; five readings lie inside the band.](../../../../../examples/buchar/basic/08_modules/results/main.readings.svg)

*Figure 1.* The eight readings by index, with the mean the module computed and a band one standard deviation either side of it; five readings lie inside the band.

The figure on this page is the example program's own result, licensed
CC-BY-4.0; the file states its terms.
