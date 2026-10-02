<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Force times velocity is a power

Nobody in this program says that a force times a velocity is a power. The
compiler works it out from a symbolic expression written once, and the program
prints the answer it arrived at - as base units, and then in watt, kilowatt and
horsepower. The number is in watt because the compiler decided it was.

## What it demonstrates

- `expr`, which declares a symbolic expression rather than a function. Its
  formals carry no types: each takes whatever dimension it is given at the call
  site, and the dimension of the result follows from the body.
  `expr mechanical(f, v) = f * v;` is therefore correct for any force and any
  velocity.
- The same expression called with two different sets of arguments, its
  dimension worked out again for each.
- An annotation as a check rather than a cast: `let output: power = ...` can
  confirm the dimension and cannot change it.
- `:=` bindings with no annotation at all, whose `.baseunit` is the compiler's
  own inference.
- `@text`, which renders the expression's body while compiling, so the printed
  body is the one the compiler holds.

## The check that matters

Annotate the result as an energy instead of a power:

```text
let output: energy = mechanical(thrust, speed);
```

and the program is refused before it is built:

```text
error: 'output': declared as quantity[kilogram*meter^2*second^-2]
but symbolic expression evaluates to quantity[kilogram*meter^2*second^-3]
```

A joule against a watt, differing by one power of time. This program shows the
same check from the side that passes.

## The program

```buchar
# Force times velocity is a power. Nobody says so in this file; the compiler
# works it out, and the program prints the answer it arrived at.
#
# Demonstrates: `expr`, the dimension a symbolic expression carries, and
# `.baseunit` read back so the inferred dimension is printed rather than
# asserted.
#
# `expr` declares a symbolic expression rather than a function. Its formals
# carry no types: each one takes whatever dimension it is given at the call
# site, and the dimension of the result follows from the body. So `mechanical`
# below is written once and is correct for any force and any velocity.
#
# THE CHECK, SEEN FROM THE SIDE THAT RUNS. The dimension the compiler inferred
# for `mechanical(thrust, speed)` is a power, and the program prints it - as
# base units, and in watt, kilowatt and horsepower. Writing the disagreeing
# annotation instead:
#
#     let output: energy = mechanical(thrust, speed);
#
# is refused before the program is built, with
#
#     error: 'output': declared as quantity[kilogram*meter^2*second^-2]
#     but symbolic expression evaluates to quantity[kilogram*meter^2*second^-3]
#
# - a joule against a watt, differing by one power of time. That refusal is
# what `tests/buchar/cases/compile/t191_symbolic_dim_mismatch/` pins down, so
# it is proved where a golden can state exactly what the compiler must print.
# Here the same check is visible from the passing side: the number below is in
# watt because the compiler decided it was.
#
# THE FIGURE. Run with one argument, a prefix, and the program also draws
# `<prefix>.power.svg`: the same `mechanical` evaluated at every speed from 0
# to 12 m/s for both forces, read in kilowatt, with the two operating points
# of the text marked. Every point on it went through the dimension check.

import physics.units.si_units;
import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# One row of the arguments table.
def argument_row(name: string, value: string, dimension: string,
                 base: string) -> void:
    print("  " + fmt_left(name, 9) + fmt_right(value, 8) + "   "
          + fmt_left(dimension, 18) + base);
::

# One row of the "derived" table.
def derived_row(call: string, base: string, reading: string) -> void:
    print("  " + fmt_left(call, 28) + fmt_left(base, 29) + reading);
::

# One row of the results table: a power in three units.
def power_row(name: string, watts: float, kilowatts: float,
              horsepower: float) -> void:
    print("  " + fmt_left(name, 12) + fmt_right(fmt_fixed(watts, 1), 10)
          + fmt_right(fmt_fixed(kilowatts, 3), 12)
          + fmt_right(fmt_fixed(horsepower, 3), 13));
::

print("Example 02 - force times velocity is a power, and the compiler says so");
print(fmt_repeat("=", 72));
print("");

using SI:

    # A small electric launch: 2.4 kN of thrust at 6 m/s.
    let thrust: force = 2.4 in kilonewton;
    let speed: length / time = 6.0 in meter / second;

    # The same expression, reused below at a second set of arguments: a
    # different force and a different speed, and the dimension of the result
    # is worked out again from the arguments actually supplied.
    let drag: force = 900. in newton;
    let cruise: length / time = 11.0 in meter / second;

    expr mechanical(f, v) = f * v;

    # `@text` renders the expression while compiling, so the line below is
    # the body the compiler holds, not a comment that could disagree with it.
    print("The expression");
    print("  expr mechanical(f, v) = " + @text(mechanical(f, v)));
    print("  its formals carry no types; the dimension follows the arguments");
    print("");

    print("The arguments");
    argument_row("name", "value", ".dim", ".baseunit");
    print("  " + fmt_repeat("-", 62));
    argument_row("thrust", fmt_fixed(thrust.basemag, 0), thrust.dim,
                 thrust.baseunit);
    argument_row("speed", fmt_fixed(speed.basemag, 0), speed.dim,
                 speed.baseunit);
    argument_row("drag", fmt_fixed(drag.basemag, 0), drag.dim, drag.baseunit);
    argument_row("cruise", fmt_fixed(cruise.basemag, 0), cruise.dim,
                 cruise.baseunit);
    print("");

    # The annotation `power` agrees with what the body evaluates to, so it is
    # accepted. It is a check, not a cast: it cannot change the dimension, only
    # confirm it. The two `:=` bindings carry no annotation at all, so their
    # `.baseunit` is the compiler's own inference.
    let output: power = mechanical(thrust, speed);
    let against_drag: power = mechanical(drag, cruise);
    let inferred := mechanical(thrust, speed);

    # Energy, not power: multiply by a time and the compiler follows.
    let run: time = 20. in minute;
    let work_done: energy = output * run;
    let inferred_work := output * run;

    print("What the compiler derived  (.baseunit of an unannotated result)");
    derived_row("call", ".baseunit", "annotation");
    print("  " + fmt_repeat("-", 68));
    derived_row("mechanical(thrust, speed)", inferred.baseunit, output.dim);
    derived_row(@text(output * run), inferred_work.baseunit,
                work_done.dim);
    print("  one power of second apart: `energy` on the first is refused");
    print("");

    print("The results");
    print("  " + fmt_left("quantity", 12) + fmt_right("watt", 10)
          + fmt_right("kilowatt", 12) + fmt_right("horsepower", 13));
    print("  " + fmt_repeat("-", 47));
    power_row("output", output.basemag, output.mag[kilowatt],
              output.mag[horsepower]);
    power_row("drag loss", against_drag.basemag, against_drag.mag[kilowatt],
              against_drag.mag[horsepower]);
    print("  work in " + fmt_fixed(run.mag[minute], 0) + " minute:  "
          + fmt_fixed(work_done.mag[megajoule], 3) + " MJ = "
          + fmt_fixed(work_done.mag[kilowatt_hour], 3) + " kWh");
    print("  14.4 kW is 14400 / 745.7 = 19.31 hp; held 1/3 h it is 4.8 kWh");

    # THE FIGURE, named from the prefix in the first argument. Each marker is
    # one call of `mechanical` at a run-time speed, so every point is a power
    # the compiler typed; `.mag[kilowatt]` is what leaves the type system to
    # be drawn.
    if argc() >= 1:
        let stem: string = argv(1);
        let samples: int = 13;
        var vs: vector[float, samples];
        var pt: vector[float, samples];
        var pd: vector[float, samples];
        for k in range(samples):
            let v: length / time = float(k) in meter / second;
            let with_thrust: power = mechanical(thrust, v);
            let with_drag: power = mechanical(drag, v);
            vs[k] = v.basemag;
            pt[k] = with_thrust.mag[kilowatt];
            pd[k] = with_drag.mag[kilowatt];
        ::
        var p: plot = plot_new(plot_options(
            width = 720., height = 440.,
            title = "P = mechanical(f, v) = f * v, one expr at every speed",
            xlabel = "speed v  (meter / second)",
            ylabel = "power  (kilowatt)",
            xmin = 0., xmax = 12., ymin = 0., ymax = 40.,
            copyright = figure_copyright, licence = figure_licence));
        plot_add(ref p, vs, pt,
                 curve_style(colour = "#3b6ea5", width = 1.5, marker = 3.5),
                 "f = thrust, 2.4 kN");
        plot_add(ref p, vs, pd,
                 curve_style(colour = "#2e8b57", width = 1.5, marker = 3.5),
                 "f = drag, 0.9 kN");
        plot_epilog_point(ref p, speed.basemag, output.mag[kilowatt], 5.,
                          "#c0392b");
        plot_epilog_text(ref p, speed.basemag - 2.6, output.mag[kilowatt] + 2.5,
                         "output 14.4 kW at 6 m/s", "#222222", 12.);
        plot_epilog_point(ref p, cruise.basemag, against_drag.mag[kilowatt],
                          5., "#c0392b");
        plot_epilog_text(ref p, cruise.basemag - 1.2,
                         against_drag.mag[kilowatt] - 3.2,
                         "drag loss 9.9 kW at 11 m/s", "#222222", 12.);
        let s1: canvas_status = plot_write_svg(p, stem + ".power.svg");

        print("");
        print("Files");
        if plot_ok(s1):
            print("  " + fmt_left(stem + ".power.svg", 54)
                  + "power against speed");
        else:
            print("  could not write the figure under " + stem);
        ::
    ::

::

# Output:
#
#   Example 02 - force times velocity is a power, and the compiler says so
#   ========================================================================
#
#   The expression
#     expr mechanical(f, v) = f * v
#     its formals carry no types; the dimension follows the arguments
#
#   The arguments
#     name        value   .dim              .baseunit
#     --------------------------------------------------------------
#     thrust       2400   force             kilogram meter second^-2
#     speed           6   meter second^-1   meter second^-1
#     drag          900   force             kilogram meter second^-2
#     cruise         11   meter second^-1   meter second^-1
#
#   What the compiler derived  (.baseunit of an unannotated result)
#     call                        .baseunit                    annotation
#     --------------------------------------------------------------------
#     mechanical(thrust, speed)   kilogram meter^2 second^-3   power
#     output * run                kilogram meter^2 second^-2   energy
#     one power of second apart: `energy` on the first is refused
#
#   The results
#     quantity          watt    kilowatt   horsepower
#     -----------------------------------------------
#     output         14400.0      14.400       19.311
#     drag loss       9900.0       9.900       13.276
#     work in 20 minute:  17.280 MJ = 4.800 kWh
#     14.4 kW is 14400 / 745.7 = 19.31 hp; held 1/3 h it is 4.8 kWh
#
# The `.baseunit` column is the compiler's inference: the two `:=` bindings
# have no annotation, so nothing but the body of `mechanical` and the dimensions
# of its arguments decided that a newton times a metre per second is a
# kilogram meter^2 second^-3, which is a watt. Multiplying by 20 minutes adds a
# second and makes it a joule, 14.4 kW * 1200 s = 17.28 MJ.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figure is named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 02 - force times velocity is a power, and the compiler says so
========================================================================

The expression
  expr mechanical(f, v) = f * v
  its formals carry no types; the dimension follows the arguments

The arguments
  name        value   .dim              .baseunit
  --------------------------------------------------------------
  thrust       2400   force             kilogram meter second^-2
  speed           6   meter second^-1   meter second^-1
  drag          900   force             kilogram meter second^-2
  cruise         11   meter second^-1   meter second^-1

What the compiler derived  (.baseunit of an unannotated result)
  call                        .baseunit                    annotation
  --------------------------------------------------------------------
  mechanical(thrust, speed)   kilogram meter^2 second^-3   power
  output * run                kilogram meter^2 second^-2   energy
  one power of second apart: `energy` on the first is refused

The results
  quantity          watt    kilowatt   horsepower
  -----------------------------------------------
  output         14400.0      14.400       19.311
  drag loss       9900.0       9.900       13.276
  work in 20 minute:  17.280 MJ = 4.800 kWh
  14.4 kW is 14400 / 745.7 = 19.31 hp; held 1/3 h it is 4.8 kWh

Files
  results/main.power.svg                                power against speed
```

Nothing but the body of `mechanical` and the dimensions of its arguments decided
that a newton times a metre per second is kilogram meter^2 second^-3, a watt.
Multiplying by 20 minutes adds a second and makes it a joule:
14.4 kW times 1200 s is 17.28 MJ, or 4.8 kWh.

## Results

![The power mechanical(f, v) at every speed from 0 to 12 m/s for both forces, read in kilowatt, with the two operating points of the text marked. Every point went through the dimension check.](../../../../../examples/buchar/physics/02_dimension_safety/results/main.power.svg)

*Figure 1.* The power mechanical(f, v) at every speed from 0 to 12 m/s for both forces, read in kilowatt, with the two operating points of the text marked. Every point went through the dimension check.

The figure on this page is the example program's own result, licensed
CC-BY-4.0; the file states its terms.
