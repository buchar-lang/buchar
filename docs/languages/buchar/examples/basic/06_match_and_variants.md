<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# One channel, four kinds of reading

A sensor reports counters, levels, status messages and phasors over one channel.
The program holds each reading in a `variant`, classifies it by its type with
one `match`, and then classifies a day of hourly status codes by their value
with another.

## What it demonstrates

- `variant`, which holds exactly one `int`, `float`, `complex` or `string` at a
  time and knows which.
- `is`, which tests the alternative, and `as`, which exposes it without
  converting it.
- `match` over type patterns, `case type float f:`, binding the value under its
  own type.
- `match` over values with several selectors per arm, `case 0, 1:`, and an
  `else` arm.

## Why the `else` is there

A type `match` over a variant has to list all four alternatives or end with
`else`, so no alternative can be forgotten. A value `match` over an open range
of numbers has no such list to complete. The day's codes include a 5 that no
`case` names, and the `else` arm is what takes it rather than letting it fall
through unclassified.

## The program

```buchar
# Classifies readings arriving from a sensor that reports three different
# kinds of thing over one channel.
#
# Demonstrates: `variant`, the `is` and `as` operators, `match` over a type
# pattern, and `match` over values with several selectors and an `else`.
#
# A `variant` holds exactly one `int`, `float`, `complex` or `string` at a
# time and knows which. `is` tests the alternative, `as` exposes it without
# converting, and a `match` over type patterns has to list all four
# alternatives or end with `else`.
#
# THE FIGURES. The value classifier is run over a day of hourly status codes -
# made-up data, 24 of them - and given a prefix as its only argument, the
# program draws them: each code at its hour, coloured by the `match` arm that
# took it, with the arm boundaries as guides, `<prefix>.codes.svg`; and how
# many hours each arm took, as bars, `<prefix>.arms.svg`.

import io.text.format;
import io.plot.canvas;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

def describe(sample: variant) -> string:
    var text: string = "";
    match sample:
        case type int n:
            text = "counter at " + str(n);
        case type float f:
            text = "level at " + str(f);
        case type string s:
            text = "status '" + s + "'";
        case type complex z:
            text = "phasor of magnitude " + str(abs(z));
    ::
    return text;
::

# A three-state classifier over the value itself, once it is known to be a
# level. `match` takes several selectors per arm, and the `else` arm covers
# everything the listed arms did not.
def severity(code: int) -> string:
    var text: string = "";
    match code:
        case 0, 1:
            text = "nominal";
        case 2, 3:
            text = "watch";
        else:
            text = "alarm";
    ::
    return text;
::

print("Example 06 - one channel, four kinds of reading, classified by match");
print(fmt_repeat("=", 72));
print("");

print("A fresh variant");
var sample: variant;
print("  a fresh variant is", sample, "of type", sample.typename);
print("");

# Each line names what was assigned, then what the type `match` made of it.
print("Matching on the type");
sample = 7;
print("  " + fmt_left("7", 18) + describe(sample));

sample = 21.5;
print("  " + fmt_left("21.5", 18) + describe(sample));
print("  " + fmt_left("", 18) + "is it a float? " + str(sample is float)
      + ",  halved: " + str((sample as float) / 2.0));

sample = "drifting";
print("  " + fmt_left(chr(34) + "drifting" + chr(34), 18) + describe(sample));

sample = complex(3.0, 4.0);
print("  " + fmt_left("complex(3.0, 4.0)", 18) + describe(sample));
print("");

print("Matching on the value");
print("  " + fmt_left("code", 6) + "severity");
print("  " + fmt_repeat("-", 14));
for code in range(5):
    print("  " + fmt_left(str(code), 6) + severity(code));
::
print("");

# A made-up day of hourly codes: quiet overnight, a drift through the
# morning, one hour of alarm at noon, and a slow recovery.
var day: array[int, 24] = [0, 0, 0, 1, 0, 0, 1, 1, 2, 2, 3, 3,
                           5, 3, 2, 2, 1, 2, 1, 1, 0, 0, 1, 0];
var hours_in: array[int, 3] = [0, 0, 0];
var first_alarm: int = -1;
for code at hour in day:
    let level: string = severity(code);
    if level == "nominal":
        hours_in[0] = hours_in[0] + 1;
    else:
        if level == "watch":
            hours_in[1] = hours_in[1] + 1;
        else:
            hours_in[2] = hours_in[2] + 1;
            if first_alarm < 0:
                first_alarm = hour;
            ::
        ::
    ::
::
var arm_names: array[string, 3] = ["nominal", "watch", "alarm"];

print("A day of hourly codes, classified by severity");
print("  " + fmt_left("arm", 10) + fmt_right("hours", 6)
      + fmt_right("share", 9));
print("  " + fmt_repeat("-", 25));
for slot in range(3):
    print("  " + fmt_left(arm_names[slot], 10)
          + fmt_right(str(hours_in[slot]), 6)
          + fmt_right(fmt_fixed(100.0 * float(hours_in[slot]) / 24.0, 1) + "%",
                      9));
::
print("  " + fmt_left("total", 10)
      + fmt_right(str(hours_in[0] + hours_in[1] + hours_in[2]), 6));
print("  the one alarm is hour " + str(first_alarm) + ", code "
      + str(day[first_alarm]) + " - no listed arm took it, so `else` did");

# The colour of each arm, used by both figures.
var arm_colour: array[string, 3] = ["#2e8b57", "#cc6600", "#c0392b"];
var arm_tint: array[string, 3] = ["#cfe6d8", "#f5dcc2", "#f2cdc9"];

# THE FIGURES, only when a prefix is given.
if argc() >= 1:
    let stem: string = argv(1);

    # Each code at its hour. One series per arm, markers only, so the colour of
    # a point is the arm that classified it; the grey line underneath joins
    # the hours in order.
    var hx: vector[float, 24];
    var hy: vector[float, 24];
    for code at hour in day:
        hx[hour] = float(hour);
        hy[hour] = float(code);
    ::
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "a day of hourly codes, coloured by the arm that took each",
        xlabel = "hour", ylabel = "code", xmin = -0.5, xmax = 23.5,
        ymin = -0.5, ymax = 7.5,
        copyright = figure_copyright, licence = figure_licence));
    var bx: vector[float, 2] = [-0.5, 23.5];
    var b1: vector[float, 2] = [1.5, 1.5];
    var b3: vector[float, 2] = [3.5, 3.5];
    plot_add(ref p, bx, b1,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "between case 0, 1 and case 2, 3");
    plot_add(ref p, bx, b3,
             curve_style(colour = "#bbbbbb", width = 1., dash = "1,3"),
             "between case 2, 3 and else");
    plot_add(ref p, hx, hy,
             curve_style(colour = "#bbbbbb", width = 1.), "");
    for slot in range(3):
        var count: int = hours_in[slot];
        var ax: vector[float, count];
        var ay: vector[float, count];
        var j: int = 0;
        for code at hour in day:
            if severity(code) == arm_names[slot]:
                ax[j] = float(hour);
                ay[j] = float(code);
                j = j + 1;
            ::
        ::
        plot_add(ref p, ax, ay,
                 curve_style(colour = arm_colour[slot], width = 0.,
                             marker = 5.),
                 arm_names[slot]);
    ::
    let s1: canvas_status = plot_write_svg(p, stem + ".codes.svg");

    # The hours per arm as bars. There is no bar-chart kind, so each bar is an
    # epilog panel in data coordinates inside ranges set here; its count is
    # written over it.
    var q: plot = plot_new(plot_options(
        width = 720., height = 340.,
        title = "hours per match arm, out of 24",
        xlabel = "arm: 0 nominal, 1 watch, 2 alarm", ylabel = "hours",
        xmin = -0.6, xmax = 2.6, ymin = 0., ymax = 18., xticks = 3,
        legend = false,
        copyright = figure_copyright, licence = figure_licence));
    for slot in range(3):
        let x: float = float(slot);
        q.epilog.append(graphic_panel(x - 0.3, 0., x + 0.3,
                                      float(hours_in[slot]),
                                      arm_tint[slot], arm_colour[slot], 1.5));
        plot_epilog_text(ref q, x, float(hours_in[slot]) + 0.8,
                         arm_names[slot] + ": " + str(hours_in[slot]),
                         arm_colour[slot], 12.);
    ::
    let s2: canvas_status = plot_write_svg(q, stem + ".arms.svg");

    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".codes.svg", 54) + "the codes by hour");
        print("  " + fmt_left(stem + ".arms.svg", 54) + "the hours per arm");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 06 - one channel, four kinds of reading, classified by match
#   ========================================================================
#
#   A fresh variant
#     a fresh variant is 0 of type int
#
#   Matching on the type
#     7                 counter at 7
#     21.5              level at 21.5
#                       is it a float? true,  halved: 10.75
#     "drifting"        status 'drifting'
#     complex(3.0, 4.0) phasor of magnitude 5
#
#   Matching on the value
#     code  severity
#     --------------
#     0     nominal
#     1     nominal
#     2     watch
#     3     watch
#     4     alarm
#
#   A day of hourly codes, classified by severity
#     arm        hours    share
#     -------------------------
#     nominal       15    62.5%
#     watch          8    33.3%
#     alarm          1     4.2%
#     total         24
#     the one alarm is hour 12, code 5 - no listed arm took it, so `else` did
#
# A variant with nothing assigned to it holds int(0). The phasor magnitude is
# the 3-4-5 triangle: abs(complex(3, 4)) is exactly 5. `as float` exposed the
# level without converting it, which is why halving it is ordinary float
# arithmetic.
#
# The day's table checks itself: 15 + 8 + 1 hours make 24, and every code the
# day contains was taken by exactly one arm. Code 5 appears in no `case`, and
# the `else` arm is what keeps it from being silently dropped - which is the
# reason a value `match` over an open range of numbers ends with one.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints and draws nothing. It prints:

```text
Example 06 - one channel, four kinds of reading, classified by match
========================================================================

A fresh variant
  a fresh variant is 0 of type int

Matching on the type
  7                 counter at 7
  21.5              level at 21.5
                    is it a float? true,  halved: 10.75
  "drifting"        status 'drifting'
  complex(3.0, 4.0) phasor of magnitude 5

Matching on the value
  code  severity
  --------------
  0     nominal
  1     nominal
  2     watch
  3     watch
  4     alarm

A day of hourly codes, classified by severity
  arm        hours    share
  -------------------------
  nominal       15    62.5%
  watch          8    33.3%
  alarm          1     4.2%
  total         24
  the one alarm is hour 12, code 5 - no listed arm took it, so `else` did

Files
  results/main.codes.svg                                the codes by hour
  results/main.arms.svg                                 the hours per arm
```

A variant with nothing assigned to it holds `int` 0. The phasor's magnitude is
the 3-4-5 triangle, exactly 5. `as float` exposed the level without converting
it, so halving it is ordinary floating-point arithmetic. The day's table checks
itself: 15 + 8 + 1 hours make 24, so every code was taken by exactly one arm.

## Results

The 24 hourly codes are made-up data: quiet overnight, a drift through the
morning, one hour of alarm at noon, and a slow recovery.

![Each hour's code coloured by the match arm that took it, with the boundaries between the arms dashed.](../../../../../examples/buchar/basic/06_match_and_variants/results/main.codes.svg)

*Figure 1.* Each hour's code coloured by the match arm that took it, with the boundaries between the arms dashed.

![How many of the 24 hours each arm took: 15 nominal, 8 watch, 1 alarm.](../../../../../examples/buchar/basic/06_match_and_variants/results/main.arms.svg)

*Figure 2.* How many of the 24 hours each arm took: 15 nominal, 8 watch, 1 alarm.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
