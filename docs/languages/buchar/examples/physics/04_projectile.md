<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# How far does a projectile fly?

A ball is thrown on level ground, with no air resistance. How far does it land,
how high does it climb, and how long does it stay in the air, for launch angles
from 15 to 85 degrees? The physics is a first-year exercise. What this example
shows is a compiler that checks the physical dimension of every formula, so a
slip in a transcribed formula is a compile error rather than a plausible wrong
number.

## What it demonstrates

- Functions whose parameters and results carry dimensions, written with
  `quantity[...]`: `quantity[meter/second]` is a speed in whatever unit system
  the caller works in.
- An angle as a plain `float` in radians. `sin` refuses a dimensioned argument,
  and a radian is a ratio of two lengths with no dimension to track.
- Quantities read at run time from a settings file and given their units where
  they are read: `settings[0] in meter / second`.
- One build that throws on the Moon as readily as on Earth, because gravity is a
  parameter of every function rather than a constant.

## The model

```text
range    R = v^2 sin(2 theta) / g
apex     H = v^2 sin(theta)^2 / (2 g)
flight   T = 2 v sin(theta) / g
```

## The check that matters

The range grows with the square of the launch speed. Drop the square - write
`speed * sin(2.0 * theta) / gravity` - and the function no longer returns a
length, so the compiler refuses it at that line:

```text
error: type mismatch: cannot initialize 'meter' from 'quantity[second]'
```

A speed divided by an acceleration is a time. The program prints both
reductions, `v^2 / g` and `v / g`, with no annotation on either, so the two
dimensions the compiler told apart appear in its own output.

## The program

```buchar
# How far a projectile lands, over a range of launch angles.
#
# Demonstrates: top-level `def`s with dimensioned parameters, `quantity[...]`
# as a type, why an angle is a plain `float`, and run-time quantities read
# from a settings file and given their units with `in`.
#
#     range = v^2 * sin(2 * theta) / g
#     apex  = v^2 * sin(theta)^2 / (2 * g)
#     time  = 2 * v * sin(theta) / g
#
# A `def` cannot be declared inside a `using` block, so a dimensioned function
# is written at the top level of the file - which also means it cannot name a
# dimension through the abstract names `length` or `time`, since those exist
# only inside a system scope. It spells its dimensions with `quantity[...]`
# instead, built from the same unit names: `quantity[meter/second]` is a speed
# whatever system the caller is working in.
#
# THE SQUARE IS CHECKED. Drop it - write `speed * sin(...) / gravity` - and the
# body no longer returns a length:
#
#     error: type mismatch: cannot initialize 'meter' from 'quantity[second]'
#
# because a speed divided by an acceleration is a time. The mistake is caught
# at the line that makes it, not by a number that looks plausible and is wrong.
# The program prints both reductions, `v^2 / g` and `v / g`, so the two
# dimensions the compiler told apart are on the page.
#
# AN ANGLE IS DIMENSIONLESS. `sin` refuses a dimensioned argument outright, so
# `theta` is a `float` in radians. Degrees are converted where they are written
# rather than carried, which is the honest reading: a radian is a ratio of two
# lengths and has no dimension to track.
#
# THE SETTINGS, AND WHY GRAVITY IS ONE. The launch speed and the gravity are
# read at run time, from a text file named as the first argument, and are given
# their units where they are read: `settings[0] in meter / second`. So a single
# build throws on the Moon as readily as on Earth, which is the reason `gravity`
# is a parameter of every function rather than a constant read from the file.
#
#     row 0   launch speed, meter / second
#     row 1   gravity, meter / second^2
#
# THE CONFIG SET. `configs/` holds one settings file per run worth seeing, each
# explaining itself in `#` lines that `loadtxt` skips.
# `tests/examples/check_examples.py` runs the built executable once per config,
# from this directory, as
#
#     main.exe configs/<name>.txt results/<name>.solution.txt results/<name>
#
# and keeps what it printed and wrote under `results/`. `config_001_baseline`
# holds the defaults, so its console is the `# Output:` block below apart from
# the settings line and the `Files` section. The solution file is the table
# at every 5 degrees: angle, range, apex height and time of flight.
#
# THE FIGURES, named from the prefix in the third argument:
# `<prefix>.trajectories.svg` draws the flight path at five angles, and
# `<prefix>.range.svg` the range against the angle - the dimension-checked
# values as markers against the closed form in plain floats, dashed, with the
# 45-degree maximum marked.

import physics.units.si_units;
import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

def flight_range(speed: quantity[meter/second],
                 theta: float,
                 gravity: quantity[meter/second^2]) -> quantity[meter]:
    return speed^2 * sin(2.0 * theta) / gravity;
::

# The top of the arc: all the vertical speed spent against gravity.
def apex_height(speed: quantity[meter/second],
                theta: float,
                gravity: quantity[meter/second^2]) -> quantity[meter]:
    return (speed * sin(theta))^2 / (2.0 * gravity);
::

# Up and down again: twice the time the vertical speed takes to reach zero.
def flight_time(speed: quantity[meter/second],
                theta: float,
                gravity: quantity[meter/second^2]) -> quantity[second]:
    return 2.0 * speed * sin(theta) / gravity;
::

def radians(degrees: float) -> float:
    return degrees * pi / 180.0;
::

# One row of the "derived" table.
def derived_row(expression: string, base: string, meaning: string) -> void:
    print("  " + fmt_left(expression, 26) + fmt_left(base, 10) + meaning);
::

# The run-time settings: the compiled-in defaults, replaced by a settings file
# when one is named.
var settings: vector[float, 2] = [20., 9.80665];
var loaded: bool = false;
if argc() >= 1:
    let r := loadtxt(argv(1), ref settings);
    loaded = r == io_success;
::

print("Example 04 - how far a projectile flies, over a range of launch angles");
print(fmt_repeat("=", 72));
print("");

using SI:
    # Standard gravity, exact by definition since 1901.
    let standard_gravity: quantity[meter/second^2] = 9.80665;

    let muzzle: length / time = settings[0] in meter / second;
    let gravity: quantity[meter/second^2] = settings[1] in meter / second^2;

    print("The model  (level ground, no air)");
    print("  range    R = v^2 sin(2 theta) / g");
    print("  apex     H = v^2 sin(theta)^2 / (2 g)");
    print("  flight   T = 2 v sin(theta) / g");
    print("");

    print("Run settings");
    if loaded:
        print("  read from        " + argv(1));
    else:
        if argc() >= 1:
            print("  could not read " + argv(1) + " - using the defaults");
        else:
            print("  no settings file - using the compiled-in defaults");
        ::
    ::
    print("  launch speed v   " + fmt_fixed(muzzle.basemag, 3) + " ["
          + muzzle.baseunit + "]");
    print("  gravity g        " + fmt_fixed(gravity.basemag, 5) + " ["
          + gravity.baseunit + "]   (standard gravity "
          + fmt_fixed(standard_gravity.basemag, 5) + ")");
    print("");

    # The two reductions the header's compile error is about, computed with no
    # annotation so `.baseunit` is the compiler's own answer.
    let best := muzzle^2 / gravity;
    let dropped := muzzle / gravity;
    print("What the compiler derived  (.baseunit, nothing annotated)");
    derived_row(@text(muzzle^2 / gravity), best.baseunit,
                "a length: the range at 45 degrees");
    derived_row(@text(muzzle / gravity), dropped.baseunit,
                "a time: why the square is needed");
    print("");

    print("Range, apex and time of flight");
    print("  " + fmt_right("angle (deg)", 11) + fmt_right("range (m)", 13)
          + fmt_right("apex (m)", 12) + fmt_right("flight (s)", 13));
    print("  " + fmt_repeat("-", 49));
    var longest: float = 0.;
    var longest_at: float = 0.;
    for step in range(8):
        let degrees: float = 15.0 + 10.0 * float(step);
        let theta: float = radians(degrees);
        let reach: length = flight_range(muzzle, theta, gravity);
        let high: length = apex_height(muzzle, theta, gravity);
        let aloft: time = flight_time(muzzle, theta, gravity);
        print("  " + fmt_right(fmt_fixed(degrees, 0), 11)
              + fmt_right(fmt_fixed(reach.mag[meter], 4), 13)
              + fmt_right(fmt_fixed(high.mag[meter], 4), 12)
              + fmt_right(fmt_fixed(aloft.mag[second], 4), 13));
        if reach.basemag > longest:
            longest = reach.basemag;
            longest_at = degrees;
        ::
    ::

    # The maximum is at 45 degrees, where sin(2*theta) is 1 and the range is
    # exactly v^2/g. Nothing in the loop knows that; it falls out of the
    # numbers.
    print("  longest at " + fmt_fixed(longest_at, 0) + " degrees; v^2/g = "
          + fmt_fixed(best.basemag, 4) + " m, difference "
          + fmt_sci(longest - best.basemag, 2));
    print("  35 and 55 degrees land together: sin(2 theta) is symmetric"
          + " about 45");

    # THE SOLUTION FILE: the same four columns at every 5 degrees, so the
    # symmetry and the maximum can be read from the numbers.
    let rows: int = 19;
    if argc() >= 2:
        var table: matrix[float, rows, 4];
        for k in range(rows):
            let degrees: float = 5.0 * float(k);
            let theta: float = radians(degrees);
            let reach: length = flight_range(muzzle, theta, gravity);
            let high: length = apex_height(muzzle, theta, gravity);
            let aloft: time = flight_time(muzzle, theta, gravity);
            table[k, 0] = degrees;
            table[k, 1] = reach.basemag;
            table[k, 2] = high.basemag;
            table[k, 3] = aloft.basemag;
        ::
        let written := savetxt(argv(2), table, "whitespace", 12);
        print("");
        print("Files");
        if written == io_success:
            print("  " + fmt_left(argv(2), 54) + "angle, range, apex, time");
        else:
            print("  could not write " + argv(2));
        ::
    ::

    # THE FIGURES. A trajectory is sampled in time: 200 instants from launch
    # to landing, each position a length the compiler checked -
    # x = v cos(theta) t and y = v sin(theta) t - g t^2 / 2.
    if argc() >= 3:
        let stem: string = argv(3);
        let fine: int = 200;
        var t: plot = plot_new(plot_options(
            width = 720., height = 440.,
            title = "flight paths at v = " + fmt_fixed(muzzle.basemag, 1)
                    + " m/s,  g = " + fmt_fixed(gravity.basemag, 3)
                    + " m/s^2",
            xlabel = "distance  (meter)", ylabel = "height  (meter)",
            xmin = 0., xmax = 1.08 * best.basemag, ymin = 0.,
            ymax = 0.62 * best.basemag,
            copyright = figure_copyright, licence = figure_licence));
        for j in range(5):
            let degrees: float = 15. + 15. * float(j);
            let theta: float = radians(degrees);
            let aloft: time = flight_time(muzzle, theta, gravity);
            var xs: vector[float, fine];
            var ys: vector[float, fine];
            for i in range(fine):
                let moment: time = aloft * (float(i) / float(fine - 1));
                let across: length = muzzle * cos(theta) * moment;
                let up: length = muzzle * sin(theta) * moment
                                 - 0.5 * gravity * moment^2;
                xs[i] = across.basemag;
                ys[i] = max(up.basemag, 0.);
            ::
            var colour: string = "#2e8b57";
            var width: float = 1.5;
            match j:
                case 1:
                    colour = "#cc6600";
                case 2:
                    colour = "#3b6ea5";
                    width = 2.4;
                case 3:
                    colour = "#7d3c98";
                case 4:
                    colour = "#17879c";
                else:
                    colour = "#2e8b57";
            ::
            plot_add(ref t, xs, ys, curve_style(colour = colour, width = width),
                     fmt_fixed(degrees, 0) + " degrees");
        ::
        let s1: canvas_status = plot_write_svg(t, stem + ".trajectories.svg");

        # Range against angle: markers every 5 degrees from the dimensioned
        # `flight_range`, and the closed form in bare floats on a fine grid.
        var angles: vector[float, rows];
        var ranges: vector[float, rows];
        for k in range(rows):
            angles[k] = 5.0 * float(k);
            let reach: length = flight_range(muzzle, radians(angles[k]),
                                             gravity);
            ranges[k] = reach.basemag;
        ::
        let dense: int = 181;
        var da: vector[float, dense];
        var dr: vector[float, dense];
        let v: float = muzzle.basemag;
        let g: float = gravity.basemag;
        for k in range(dense):
            da[k] = 0.5 * float(k);
            dr[k] = v * v * sin(2. * radians(da[k])) / g;
        ::
        let top: float = best.basemag;
        var r: plot = plot_new(plot_options(
            width = 720., height = 440.,
            title = "range against launch angle,  maximum v^2/g at 45 degrees",
            xlabel = "launch angle  (degree)", ylabel = "range  (meter)",
            xmin = 0., xmax = 90., ymin = 0., ymax = 1.25 * top,
            xticks = 9,
            copyright = figure_copyright, licence = figure_licence));
        var gx: vector[float, 2] = [45., 45.];
        var gy: vector[float, 2] = [0., 1.25 * top];
        plot_add(ref r, gx, gy,
                 curve_style(colour = "#999999", width = 1., dash = "3,3"),
                 "");
        var hx: vector[float, 2] = [0., 90.];
        var hy: vector[float, 2] = [top, top];
        plot_add(ref r, hx, hy,
                 curve_style(colour = "#bbbbbb", width = 1., dash = "1,3"),
                 "v^2 / g");
        plot_add(ref r, angles, ranges,
                 curve_style(colour = "#3b6ea5", width = 1.5, marker = 3.5),
                 "flight_range, every 5 degrees");
        plot_add(ref r, da, dr,
                 curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
                 "closed form, float arithmetic");
        plot_epilog_point(ref r, 45., top, 6., "#c0392b");
        plot_epilog_text(ref r, 45., 1.07 * top,
                         "45 degrees:  " + fmt_fixed(top, 2) + " m",
                         "#222222", 12.);
        let s2: canvas_status = plot_write_svg(r, stem + ".range.svg");

        if plot_ok(s1) and plot_ok(s2):
            print("  " + fmt_left(stem + ".trajectories.svg", 54)
                  + "five flight paths");
            print("  " + fmt_left(stem + ".range.svg", 54)
                  + "range against angle");
        else:
            print("  could not write the figures under " + stem);
        ::
    ::
::

# Output:
#
#   Example 04 - how far a projectile flies, over a range of launch angles
#   ========================================================================
#
#   The model  (level ground, no air)
#     range    R = v^2 sin(2 theta) / g
#     apex     H = v^2 sin(theta)^2 / (2 g)
#     flight   T = 2 v sin(theta) / g
#
#   Run settings
#     no settings file - using the compiled-in defaults
#     launch speed v   20.000 [meter second^-1]
#     gravity g        9.80665 [meter second^-2]   (standard gravity 9.80665)
#
#   What the compiler derived  (.baseunit, nothing annotated)
#     muzzle^2 / gravity        meter     a length: the range at 45 degrees
#     muzzle / gravity          second    a time: why the square is needed
#
#   Range, apex and time of flight
#     angle (deg)    range (m)    apex (m)   flight (s)
#     -------------------------------------------------
#              15      20.3943      1.3662       1.0557
#              25      31.2459      3.6426       1.7238
#              35      38.3288      6.7095       2.3395
#              45      40.7886     10.1972       2.8842
#              55      38.3288     13.6848       3.3412
#              65      31.2459     16.7518       3.6967
#              75      20.3943     19.0282       3.9399
#              85       7.0829     20.2394       4.0633
#     longest at 45 degrees; v^2/g = 40.7886 m, difference 0.00e+00
#     35 and 55 degrees land together: sin(2 theta) is symmetric about 45
#
# The maximum is at 45 degrees, where sin(2*theta) is 1: at 20 m/s it is
# 400 / 9.80665 = 40.79 m, and the loop finds it with a difference of exactly
# zero because nothing but that one factor changes with the angle. The range
# column is symmetric about 45 degrees and the apex column is not - a steep
# throw climbs higher and stays up longer to land in the same place.
#
# The two derived rows are the header's compile error seen from the side that
# compiles: the same two quantities reduce to a metre when the speed is squared
# and to a second when it is not, so only one of them can be returned where
# `quantity[meter]` is declared.
#
# THE CONFIGS. `config_002_moon` keeps the speed and sets g = 1.62 m/s^2, about
# a sixth of Earth's, and every length in the table grows six-fold while the
# flight times grow by the same factor - both go as 1/g.
# `config_003_double_speed` doubles v on Earth: the ranges and heights grow
# four-fold, because they go as v^2, while the flight times only double. That
# factor of four is the square the compiler checked.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The three arguments are the settings file, the table to write, and the prefix
the figures are named from. With no arguments the program uses its compiled-in
defaults - 20 m/s under standard gravity - and writes no files. The baseline run
prints:

```text
Example 04 - how far a projectile flies, over a range of launch angles
========================================================================

The model  (level ground, no air)
  range    R = v^2 sin(2 theta) / g
  apex     H = v^2 sin(theta)^2 / (2 g)
  flight   T = 2 v sin(theta) / g

Run settings
  read from        configs/config_001_baseline.txt
  launch speed v   20.000 [meter second^-1]
  gravity g        9.80665 [meter second^-2]   (standard gravity 9.80665)

What the compiler derived  (.baseunit, nothing annotated)
  muzzle^2 / gravity        meter     a length: the range at 45 degrees
  muzzle / gravity          second    a time: why the square is needed

Range, apex and time of flight
  angle (deg)    range (m)    apex (m)   flight (s)
  -------------------------------------------------
           15      20.3943      1.3662       1.0557
           25      31.2459      3.6426       1.7238
           35      38.3288      6.7095       2.3395
           45      40.7886     10.1972       2.8842
           55      38.3288     13.6848       3.3412
           65      31.2459     16.7518       3.6967
           75      20.3943     19.0282       3.9399
           85       7.0829     20.2394       4.0633
  longest at 45 degrees; v^2/g = 40.7886 m, difference 0.00e+00
  35 and 55 degrees land together: sin(2 theta) is symmetric about 45

Files
  results/config_001_baseline.solution.txt              angle, range, apex, time
  results/config_001_baseline.trajectories.svg          five flight paths
  results/config_001_baseline.range.svg                 range against angle
```

The longest throw is at 45 degrees, where `sin(2 theta)` is 1 and the range is
exactly `v^2 / g` = 40.79 m. Nothing in the loop knows that; it falls out of the
numbers, with a difference of exactly zero. The range is symmetric about 45
degrees and the apex height is not: a steep throw climbs higher and stays up
longer to land in the same place.

## Results

![Flight paths at 20 m/s under standard gravity, launched at 15, 30, 45, 60 and 75 degrees.](../../../../../examples/buchar/physics/04_projectile/results/config_001_baseline.trajectories.svg)

*Figure 1.* Flight paths at 20 m/s under standard gravity, launched at 15, 30, 45, 60 and 75 degrees.

![Range against launch angle: the dimension-checked flight_range every 5 degrees as markers, the closed form in plain floating point dashed, and the maximum v^2/g at 45 degrees.](../../../../../examples/buchar/physics/04_projectile/results/config_001_baseline.range.svg)

*Figure 2.* Range against launch angle: the dimension-checked flight_range every 5 degrees as markers, the closed form in plain floating point dashed, and the maximum v^2/g at 45 degrees.

## Two more runs

On the Moon, gravity is 1.62 m/s^2, about a sixth of Earth's. Every range, apex
height and time of flight grows by 9.80665 / 1.62 = 6.05, because all three go
as `1/g`. The same build runs it: gravity is read, not compiled in.

![The same throws on the Moon, g = 1.62 m/s^2.](../../../../../examples/buchar/physics/04_projectile/results/config_002_moon.trajectories.svg)

*Figure 3.* The same throws on the Moon, g = 1.62 m/s^2.

At twice the launch speed on Earth, range and apex height grow four-fold, to
163.2 m at 45 degrees, while the time of flight only doubles. That factor of four
is the square in `v^2 / g` - the one the compiler does not let a transcription
drop.

![Range against launch angle at 40 m/s: four times the baseline range at every angle.](../../../../../examples/buchar/physics/04_projectile/results/config_003_double_speed.range.svg)

*Figure 4.* Range against launch angle at 40 m/s: four times the baseline range at every angle.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
