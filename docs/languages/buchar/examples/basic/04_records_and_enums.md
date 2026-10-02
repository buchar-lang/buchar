<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Readings as records, their quality as an enum

Four instrument readings are built as records, each carrying a label, a
temperature and a quality flag. The program averages the trustworthy ones, then
checks that average from the other side by grouping every reading under its
quality.

## What it demonstrates

- `record` with a default for every field, and the named-argument constructor:
  `measurement(label="inlet", celsius=21.5)`. Omitted fields take their
  defaults, the order of the named ones does not matter, and a misspelled field
  is an error.
- `enum`, whose enumerators are ordered by their position in the declaration, so
  `reading.flag < q_bad` compares positions.
- A `for ... where` loop that leaves a reading out by a condition rather than by
  a sentinel value standing in for "no reading".
- `ord`, which turns an enumerator into an array index, and `succ` and `pred`,
  which step along the declaration order.

## Naming

Types, fields and enumerators are lowercase `snake_case`. Every enumerator
carries a short prefix made from the initials of its enum's name - `q_good` for
`quality` - because enumerators are unqualified constants that share a scope
with everything else.

`succ` and `pred` do not check the ends of the enum, so stepping off either end
is the caller's problem. The per-quality loop stops calling `succ` at the last
enumerator for that reason.

## The program

```buchar
# Builds a few instrument readings and summarises the trustworthy ones.
#
# Demonstrates: `record` with field defaults, the named-argument constructor,
# `enum`, and the `ord` / `pred` / `succ` operations on an enumerator.
#
# Two spelling conventions the source culture requires are visible here. Types,
# fields and enumerators are lowercase snake_case, and every enumerator carries
# a short prefix made from the initial letters of its enum's name - `q_good`
# for `quality` - because enumerators are unqualified constants that share a
# scope with everything else.
#
# THE FIGURE. Given a prefix as its only argument, the program draws the
# readings as bars, one per record, tinted by the quality enumerator each one
# carries, with the average of the trustworthy ones across them:
# `<prefix>.readings.svg`. The average line misses the vent's bar by seventy
# degrees, which is what leaving a bad reading out of it is for.

import io.text.format;
import io.plot.canvas;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

type quality = enum[q_good, q_suspect, q_bad];

type measurement = record:
    label: string = "unnamed";
    celsius: float = 0.0;
    flag: quality = q_good;
::

# Fields with a default may be omitted; the ones given are named, so the order
# they are written in does not matter and a misspelled field is an error.
let inlet: measurement = measurement(label="inlet", celsius=21.5);
let outlet: measurement = measurement(label="outlet", celsius=48.25, flag=q_suspect);
let vent: measurement = measurement(label="vent", celsius=-40.0, flag=q_bad);
let spare: measurement = measurement(label="spare", celsius=19.0);

var readings: array[measurement, 4] = [inlet, outlet, vent, spare];

def name_of(flag: quality) -> string:
    var text: string = "bad";
    if flag == q_good:
        text = "good";
    ::
    if flag == q_suspect:
        text = "suspect";
    ::
    return text;
::

# One row of the readings table.
def reading_row(reading: measurement) -> void:
    print("  " + fmt_left(reading.label, 10)
          + fmt_right(fmt_fixed(reading.celsius, 2), 8) + "   "
          + fmt_left(name_of(reading.flag), 10)
          + fmt_right(str(ord(reading.flag)), 3));
::

print("Example 04 - instrument readings as records, their quality as an enum");
print(fmt_repeat("=", 72));
print("");

# Every field has a default, so a constructor may give none at all.
let blank: measurement = measurement();
print("A default measurement");
print("  label " + blank.label + ", celsius " + fmt_fixed(blank.celsius, 2)
      + ", quality " + name_of(blank.flag));
print("  every field has a default, so measurement() may name none of them");
print("");

print("The readings");
print("  " + fmt_left("reading", 10) + fmt_right("celsius", 8) + "   "
      + fmt_left("quality", 10) + fmt_right("ord", 3));
print("  " + fmt_repeat("-", 34));
for reading in readings:
    reading_row(reading);
::
print("");

# An enum is ordered by the position of its enumerators, so comparing two of
# them compares those positions. Arithmetic needs `ord` first.
var total: float = 0.0;
var counted: int = 0;
var terms: string = "";
for reading in readings where reading.flag < q_bad:
    total = total + reading.celsius;
    counted = counted + 1;
    if counted > 1:
        terms = terms + " + ";
    ::
    terms = terms + fmt_fixed(reading.celsius, 2);
::
let average: float = total / float(counted);

print("Averaged where flag < q_bad");
print("  " + str(counted) + " readings that are not " + name_of(q_bad) + ": "
      + fmt_fixed(average, 4) + " C");
print("  (" + terms + ") / " + str(counted)
      + " - the vent is left out by `where`");
print("");

# `ord` turns an enumerator into an index, so a small array can hold one slot
# per quality - the enum's declaration order is the table's row order.
var per_count: array[int, 3] = [0, 0, 0];
var per_total: array[float, 3] = [0.0, 0.0, 0.0];
for reading in readings:
    let slot: int = ord(reading.flag);
    per_count[slot] = per_count[slot] + 1;
    per_total[slot] = per_total[slot] + reading.celsius;
::

print("Per quality, indexed by ord");
print("  " + fmt_left("quality", 10) + fmt_right("ord", 3)
      + fmt_right("count", 8) + fmt_right("mean celsius", 15));
print("  " + fmt_repeat("-", 36));
var kind: quality = q_good;
for slot in range(3):
    print("  " + fmt_left(name_of(kind), 10) + fmt_right(str(slot), 3)
          + fmt_right(str(per_count[slot]), 8)
          + fmt_right(fmt_fixed(per_total[slot] / float(per_count[slot]), 2),
                      15));
    if slot < 2:
        kind = succ(kind);
    ::
::
print("");

# `pred` and `succ` step along the declaration order and do not check the
# bounds of the enum, so stepping off either end is the caller's problem - the
# loop above stops calling `succ` at the last enumerator for that reason.
print("Stepping along the declaration order");
print("  succ(q_good) is q_suspect   " + str(succ(q_good) == q_suspect));
print("  pred(q_bad)  is q_suspect   " + str(pred(q_bad) == q_suspect));

# The colour of a quality, and a pale tint of it for a bar's interior.
def colour_of(flag: quality) -> string:
    var colour: string = "#c0392b";
    if flag == q_good:
        colour = "#2e8b57";
    ::
    if flag == q_suspect:
        colour = "#cc6600";
    ::
    return colour;
::

def tint_of(flag: quality) -> string:
    var colour: string = "#f2cdc9";
    if flag == q_good:
        colour = "#cfe6d8";
    ::
    if flag == q_suspect:
        colour = "#f5dcc2";
    ::
    return colour;
::

# THE FIGURE, only when a prefix is given. There is no bar-chart kind, so each
# bar is an epilog panel in data coordinates - filled with its quality's tint,
# outlined in its colour - inside a plot whose ranges are set here. Epilog
# graphics are drawn in the order they are added, so the average line, added
# last, lies over the bars.
if argc() >= 1:
    let stem: string = argv(1);
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "readings by record, tinted by quality",
        xlabel = "index in readings", ylabel = "celsius",
        xmin = -0.6, xmax = 3.6, ymin = -55., ymax = 65., xticks = 4,
        legend = false,
        copyright = figure_copyright, licence = figure_licence));
    plot_epilog_line(ref p, -0.6, 0., 3.6, 0., "#333333", 1.);
    for reading at index in readings:
        let x: float = float(index);
        p.epilog.append(graphic_panel(x - 0.3, 0., x + 0.3, reading.celsius,
                                      tint_of(reading.flag),
                                      colour_of(reading.flag), 1.5));
        # The label sits outside the bar's end: above a positive bar, below a
        # negative one.
        var y: float = reading.celsius + 4.;
        if reading.celsius < 0.:
            y = reading.celsius - 7.;
        ::
        plot_epilog_text(ref p, x, y,
                         reading.label + ", " + name_of(reading.flag),
                         colour_of(reading.flag), 12.);
    ::
    p.epilog.append(graphic_dashed(-0.6, average, 3.6, average,
                                   "#3b6ea5", 1.5, "7,4"));
    plot_epilog_text(ref p, 2.5, average + 4.,
                     "average of the " + str(counted) + " not bad: "
                     + fmt_fixed(average, 2), "#3b6ea5", 12.);
    let s1: canvas_status = plot_write_svg(p, stem + ".readings.svg");

    print("");
    print("Files");
    if plot_ok(s1):
        print("  " + fmt_left(stem + ".readings.svg", 54)
              + "the readings as bars");
    else:
        print("  could not write the figure under " + stem);
    ::
::

# Output:
#
#   Example 04 - instrument readings as records, their quality as an enum
#   ========================================================================
#
#   A default measurement
#     label unnamed, celsius 0.00, quality good
#     every field has a default, so measurement() may name none of them
#
#   The readings
#     reading    celsius   quality   ord
#     ----------------------------------
#     inlet        21.50   good        0
#     outlet       48.25   suspect     1
#     vent        -40.00   bad         2
#     spare        19.00   good        0
#
#   Averaged where flag < q_bad
#     3 readings that are not bad: 29.5833 C
#     (21.50 + 48.25 + 19.00) / 3 - the vent is left out by `where`
#
#   Per quality, indexed by ord
#     quality   ord   count   mean celsius
#     ------------------------------------
#     good        0       2          20.25
#     suspect     1       1          48.25
#     bad         2       1         -40.00
#
#   Stepping along the declaration order
#     succ(q_good) is q_suspect   true
#     pred(q_bad)  is q_suspect   true
#
# The average is (21.5 + 48.25 + 19) / 3; the vent reading is left out by the
# `where` clause rather than by a sentinel value standing in for "no reading".
# The per-quality table checks it from the other side: two good readings at
# 20.25 and one suspect at 48.25 average to the same 29.58.
#
# `ord` did two jobs. It printed each enumerator's position, and it turned one
# into an array index, so the table's three rows are the enum's three
# enumerators in declaration order - `succ` walked the loop from `q_good` to
# `q_bad`, and was not called past the last one.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figure is named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 04 - instrument readings as records, their quality as an enum
========================================================================

A default measurement
  label unnamed, celsius 0.00, quality good
  every field has a default, so measurement() may name none of them

The readings
  reading    celsius   quality   ord
  ----------------------------------
  inlet        21.50   good        0
  outlet       48.25   suspect     1
  vent        -40.00   bad         2
  spare        19.00   good        0

Averaged where flag < q_bad
  3 readings that are not bad: 29.5833 C
  (21.50 + 48.25 + 19.00) / 3 - the vent is left out by `where`

Per quality, indexed by ord
  quality   ord   count   mean celsius
  ------------------------------------
  good        0       2          20.25
  suspect     1       1          48.25
  bad         2       1         -40.00

Stepping along the declaration order
  succ(q_good) is q_suspect   true
  pred(q_bad)  is q_suspect   true

Files
  results/main.readings.svg                             the readings as bars
```

The average is (21.5 + 48.25 + 19) / 3 = 29.58. The per-quality table reaches
it independently: two good readings averaging 20.25 and one suspect at 48.25
give the same 29.58. Its three rows are the enum's three enumerators in
declaration order, because `ord` was the index.

## Results

There is no bar-chart kind in the plotting library, so each bar is an epilog
panel placed in data coordinates.

![The four readings as bars tinted by their quality, with the average of the three that are not bad dashed across them; it misses the vent's bar by about seventy degrees.](../../../../../examples/buchar/basic/04_records_and_enums/results/main.readings.svg)

*Figure 1.* The four readings as bars tinted by their quality, with the average of the three that are not bad dashed across them; it misses the vent's bar by about seventy degrees.

The figure on this page is the example program's own result, licensed
CC-BY-4.0; the file states its terms.
