<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A car trip in quantities the compiler tracks

A short drive - 12.5 kilometres in 15 minutes on 850 grams of fuel - is written
down as dimensioned quantities, and the program asks the compiler what it made
of them: the unit each is stored in, and the dimension of the speed and the fuel
economy it derived. Every dimension printed in the tables is one the compiler
supplied, not one typed into a string by hand. The rest of the physics examples
assume the vocabulary this one introduces.

## What it demonstrates

- `import physics.units.si_units;`, which brings in the SI base dimensions, the
  seven base units, well over a hundred named and prefixed units, and abstract
  dimension names such as `length`, `mass`, `time` and `power`.
- A `using SI:` block, which says which base dimensions the values inside it are
  measured against. The abstract dimension names exist only inside one.
- `12.5 in kilometer`, which names the unit the number is written in. The value
  is converted once and stored in the system's base unit; `in` is not a display
  setting.
- Arithmetic that builds a new dimension: `trip / duration` is a speed, and the
  annotation `length / time` is a check the result has to pass rather than what
  produced it.
- The six metadata specifiers, read back as text and numbers.

## The six specifiers

| Specifier | Type | On `trip` |
| --- | --- | --- |
| `.dim` | string | its dimension, `length` |
| `.unit` | string | the unit it is held in |
| `.baseunit` | string | the system's base unit for that dimension |
| `.basemag` | float | the number in the base unit, 12500 |
| `.mag[kilometer]` | float | the number measured in a named unit, 12.5 |
| `.view[kilometer]` | quantity | the quantity re-read in a named unit, still dimensioned |

`.basemag` drops the dimension deliberately. It is what to reach for when a
number has to leave the type system - here, to be scaled into kilometres per
hour.

Every quantity is declared inside a `using` block, a constant included. Even one
annotated `quantity[meter/second]`, which spells its units out, needs the block
to say which system those unit names belong to, and the later physics examples
declare their constants there too.

## The program

```buchar
# A short drive, measured: the unit vocabulary the rest of this bundle assumes.
#
# Demonstrates: `using`, a dimensioned declaration, `in <unit>` on a literal,
# the six metadata specifiers, arithmetic that builds a new dimension out of
# the ones it was given, and `.dim` / `.baseunit` read back as text, so the
# program can print what the compiler worked out.
#
# `import physics.units.si_units;` brings in `basedim SI`, the seven base
# units, well over a hundred named and prefixed units, and twenty-five abstract
# dimension names (`length`, `mass`, `time`, `power`, ...) that read better in
# an annotation than the unit expressions they stand for.
#
# A `using <system>:` block says which set of base dimensions the values inside
# it are measured against, and it is what gives a bare number its unit. Every
# quantity is declared inside one, a constant included: the abstract dimension
# names exist only there, and even `quantity[meter/second]`, which spells its
# units out, needs the block to say which system those unit names belong to.
# The later examples in this bundle declare their physical constants the same
# way.
#
# THE SPECIFIERS ARE TEXT AND NUMBERS. `.dim`, `.unit` and `.baseunit` are
# strings and `.basemag` and `.mag[u]` are floats, so they go through
# `io.text.format` like anything else. That is what the tables below are made
# of: every dimension printed in them is one the compiler supplied, not one
# typed into a string by hand.
#
# THE FIGURE. Run with one argument, a prefix, and the program also draws
# `<prefix>.magnitudes.svg`: each quantity's number as written and as stored,
# side by side on a logarithmic axis. The gap between a pair of bars is the
# conversion `in` performed - a factor of 1000 for the trip, 60 for the
# duration, 1/1000 for the fuel - and it is the only thing `in` does.

import physics.units.si_units;
import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# One row of the first table: a quantity as written and as stored.
def stored_row(name: string, written: string, stored: string,
               dimension: string) -> void:
    print("  " + fmt_left(name, 11) + fmt_left(written, 18)
          + fmt_left(stored, 18) + dimension);
::

# One row of the "derived" table. The middle column is `.dim` of a quantity
# the compiler built from others.
def derived_row(expression: string, dimension: string, value: string) -> void:
    print("  " + fmt_left(expression, 18) + fmt_left(dimension, 22) + value);
::

# One bar of the figure, drawn as a thick epilog line in data coordinates,
# with its value printed above it. There is no bar-chart kind in
# `io.plot.listplot`; a line this wide is one.
def bar(ref p: plot, x: float, bottom: float, top: float, colour: string,
        label: string) -> void:
    plot_epilog_line(ref p, x, bottom, x, top, colour, 34.);
    plot_epilog_text(ref p, x, top * 1.9, label, "#222222", 12.);
::

print("Example 01 - a car trip, in quantities whose units the compiler tracks");
print(fmt_repeat("=", 72));
print("");

using SI:

    # `12.5 in kilometer` says what unit the NUMBER is written in. The value is
    # stored in the system's coherent base unit, so `trip` holds 12500 meter -
    # the `in` converts on the way in and is not a display setting.
    let trip: length = 12.5 in kilometer;

    # A second quantity, written in minutes and stored in seconds.
    let duration: time = 15. in minute;

    # Prefixed units are ordinary units, so a mass written in grams is stored
    # in kilograms with no arithmetic in the source.
    let fuel: mass = 850. in gram;

    print("The quantities  (`in` names the unit the number is written in)");
    stored_row("quantity", "written as", "stored as", "dimension");
    print("  " + fmt_repeat("-", 60));
    stored_row("trip", fmt_fixed(trip.mag[kilometer], 1) + " kilometer",
               fmt_fixed(trip.basemag, 0) + " " + trip.baseunit, trip.dim);
    stored_row("duration", fmt_fixed(duration.mag[minute], 0) + " minute",
               fmt_fixed(duration.basemag, 0) + " " + duration.baseunit,
               duration.dim);
    stored_row("fuel", fmt_fixed(fuel.mag[gram], 0) + " gram",
               fmt_fixed(fuel.basemag, 3) + " " + fuel.baseunit, fuel.dim);
    print("  every value is held in its SI base unit; `in` converted it once");
    print("");

    # Six specifiers read the metadata the compiler is tracking. `.mag[u]` is a
    # plain number measured in `u`; `.view[u]` is the quantity itself, re-read
    # in `u` and still carrying its dimension - which is why it prints with
    # its unit in brackets, as any quantity does.
    print("The six specifiers, on trip");
    print("  .dim                " + trip.dim);
    print("  .unit               " + trip.unit);
    print("  .baseunit           " + trip.baseunit);
    print("  .basemag            " + fmt_fixed(trip.basemag, 0));
    print("  .mag[kilometer]     " + fmt_fixed(trip.mag[kilometer], 1));
    print("  .view[kilometer]   ", trip.view[kilometer]);
    print("");

    # Dividing a length by a time produces a speed, and the compiler works out
    # its dimension rather than being told. Nothing here names `meter/second`:
    # the annotation `length / time` is a check the result has to pass, and
    # `.dim` prints what the compiler reduced it to.
    let average: length / time = trip / duration;

    # The fuel economy of the trip: mass per distance.
    let economy: mass / length = fuel / trip;

    print("What the compiler derived  (no unit is named in either expression)");
    derived_row("expression", ".dim", ".basemag");
    print("  " + fmt_repeat("-", 60));
    derived_row(@text(trip / duration), average.dim,
                fmt_fixed(average.basemag, 4));
    derived_row(@text(fuel / trip), economy.dim, fmt_sci(economy.basemag, 3));
    print("  a length over a time is a speed; a mass over a length has no"
          + " name");
    print("");

    # `.basemag` drops the dimension deliberately, which is what to reach for
    # when a number has to leave the type system - to be scaled into km/h
    # here. It is in meter per second, and 1 m/s is 3.6 km/h. The economy is
    # in kilogram per meter, so grams per kilometre is that times 1e6.
    print("Leaving the type system  (.basemag is a bare number)");
    print("  average speed   .basemag * 3.6   "
          + fmt_fixed(average.basemag * 3.6, 3) + " km/h");
    print("  fuel economy    .basemag * 1e6   "
          + fmt_fixed(economy.basemag * 1.0e6, 3) + " g/km");
    print("  12.5 km in 15 min is 50 km/h; 850 g over 12.5 km is 68 g/km");

    # THE FIGURE, named from the prefix in the first argument. Each pair of
    # bars is one quantity: the number as written on the left, the number as
    # stored on the right. The axis is logarithmic, so equal gaps are equal
    # factors, and the ranges are set explicitly because the bars are
    # annotations rather than data the plot could autoscale from.
    if argc() >= 1:
        let stem: string = argv(1);
        let bottom: float = 0.1;
        var p: plot = plot_new(plot_options(
            width = 720., height = 440.,
            title = "the number written and the number stored",
            xlabel = "quantity:  1 trip,  2 duration,  3 fuel",
            ylabel = "magnitude", logy = true,
            xmin = 0.5, xmax = 3.5, ymin = bottom, ymax = 1.e6, xticks = 3,
            copyright = figure_copyright, licence = figure_licence));
        # Two series with no visible point, for the legend alone.
        var off_x: vector[float, 1] = [-1.];
        var off_y: vector[float, 1] = [1.];
        plot_add(ref p, off_x, off_y,
                 curve_style(colour = "#2e8b57", width = 8.),
                 "as written, in the unit after `in`");
        plot_add(ref p, off_x, off_y,
                 curve_style(colour = "#3b6ea5", width = 8.),
                 "as stored, in the SI base unit");
        bar(ref p, 0.82, bottom, trip.mag[kilometer], "#2e8b57", "12.5 km");
        bar(ref p, 1.18, bottom, trip.basemag, "#3b6ea5", "12500 m");
        bar(ref p, 1.82, bottom, duration.mag[minute], "#2e8b57", "15 min");
        bar(ref p, 2.18, bottom, duration.basemag, "#3b6ea5", "900 s");
        bar(ref p, 2.82, bottom, fuel.mag[gram], "#2e8b57", "850 g");
        bar(ref p, 3.18, bottom, fuel.basemag, "#3b6ea5", "0.85 kg");
        let s1: canvas_status = plot_write_svg(p, stem + ".magnitudes.svg");

        print("");
        print("Files");
        if plot_ok(s1):
            print("  " + fmt_left(stem + ".magnitudes.svg", 54)
                  + "written and stored");
        else:
            print("  could not write the figure under " + stem);
        ::
    ::

::

# Reading the same storage in a different system of units - `show` and
# `rebase` - is 03_si_to_cgs.
#
# Output:
#
#   Example 01 - a car trip, in quantities whose units the compiler tracks
#   ========================================================================
#
#   The quantities  (`in` names the unit the number is written in)
#     quantity   written as        stored as         dimension
#     ------------------------------------------------------------
#     trip       12.5 kilometer    12500 meter       length
#     duration   15 minute         900 second        time
#     fuel       850 gram          0.850 kilogram    mass
#     every value is held in its SI base unit; `in` converted it once
#
#   The six specifiers, on trip
#     .dim                length
#     .unit               meter
#     .baseunit           meter
#     .basemag            12500
#     .mag[kilometer]     12.5
#     .view[kilometer]    12.5 [kilometer]
#
#   What the compiler derived  (no unit is named in either expression)
#     expression        .dim                  .basemag
#     ------------------------------------------------------------
#     trip / duration   meter second^-1       13.8889
#     fuel / trip       kilogram meter^-1     6.800e-05
#     a length over a time is a speed; a mass over a length has no name
#
#   Leaving the type system  (.basemag is a bare number)
#     average speed   .basemag * 3.6   50.000 km/h
#     fuel economy    .basemag * 1e6   68.000 g/km
#     12.5 km in 15 min is 50 km/h; 850 g over 12.5 km is 68 g/km
#
# The `.dim` column is the compiler's: `trip / duration` reduced to meter per
# second and `fuel / trip` to kilogram per meter, each written as base units
# with exponents because neither has a named dimension of its own. The
# annotations `length / time` and `mass / length` did not produce those; they
# are checks the reduced dimensions had to pass.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figure is named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 01 - a car trip, in quantities whose units the compiler tracks
========================================================================

The quantities  (`in` names the unit the number is written in)
  quantity   written as        stored as         dimension
  ------------------------------------------------------------
  trip       12.5 kilometer    12500 meter       length
  duration   15 minute         900 second        time
  fuel       850 gram          0.850 kilogram    mass
  every value is held in its SI base unit; `in` converted it once

The six specifiers, on trip
  .dim                length
  .unit               meter
  .baseunit           meter
  .basemag            12500
  .mag[kilometer]     12.5
  .view[kilometer]    12.5 [kilometer]

What the compiler derived  (no unit is named in either expression)
  expression        .dim                  .basemag
  ------------------------------------------------------------
  trip / duration   meter second^-1       13.8889
  fuel / trip       kilogram meter^-1     6.800e-05
  a length over a time is a speed; a mass over a length has no name

Leaving the type system  (.basemag is a bare number)
  average speed   .basemag * 3.6   50.000 km/h
  fuel economy    .basemag * 1e6   68.000 g/km
  12.5 km in 15 min is 50 km/h; 850 g over 12.5 km is 68 g/km

Files
  results/main.magnitudes.svg                           written and stored
```

The `.dim` column of the derived table is the compiler's. `trip / duration`
reduced to meter per second and `fuel / trip` to kilogram per meter, each
written as base units with exponents because neither has a named dimension of
its own.

## Results

![Each quantity's number as written and as stored, side by side on a logarithmic axis: the gap between a pair is the conversion in performed - 1000 for the trip, 60 for the duration, 1/1000 for the fuel.](../../../../../examples/buchar/physics/01_units_tour/results/main.magnitudes.svg)

*Figure 1.* Each quantity's number as written and as stored, side by side on a logarithmic axis: the gap between a pair is the conversion in performed - 1000 for the trip, 60 for the duration, 1/1000 for the fuel.

Reading the same stored value in another system of units is
[03_si_to_cgs](03_si_to_cgs.md).

The figure on this page is the example program's own result, licensed
CC-BY-4.0; the file states its terms.
