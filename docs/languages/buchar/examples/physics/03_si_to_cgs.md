<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# One storage, read in SI and in CGS

A mass and a length are stored in SI and then read in centimetres and grams in
two different ways: one that only changes how they are presented, and one that
changes what they are. The program then reads one SI unit of eight dimensions in
CGS, and the factors that come out - a newton is 1e5 dyne, a joule 1e7 erg - are
ones nobody wrote down. Three rules for three base units imply all of them.

## What it demonstrates

- `basedim CGS = centimeter gram second;`, a second system of base dimensions,
  declared in the program so the whole mechanism is visible in one screen.
- `rules SI -> CGS:`, one rule per base unit of the target system, written in
  terms of the source system's base units. Without a rule for every one of them
  a conversion is refused rather than half-performed.
- `show CGS:` and `rebase CGS:`, and the difference between them.
- Two targets assigned from one tuple: `payload, reach = (1.5 * payload, 1.5 *
  reach);`. The parentheses are what make the right-hand side a tuple; without
  them it is a syntax error.

## `show` reads, `rebase` moves

`show CGS:` changes how a quantity is read. Inside the block the same storage is
presented in centimetres and grams, and on the way out nothing has changed.

`rebase CGS:` changes what the quantity is. Inside the block the storage is the
CGS one, arithmetic happens there, and the result is carried back when the block
ends. The program scales both quantities inside a `rebase`, and the SI values
printed afterwards have moved.

The standard library ships the same pair of systems with rules in both
directions as `physics.units.conv.cgs_si_conv`. A program that starts in CGS
imports it and writes `using CGS:` ... `rebase SI:`.

## The program

```buchar
# The same two quantities, read in SI and in CGS.
#
# Demonstrates: `basedim`, `rules`, `show`, and `rebase` - and the difference
# between the last two, which is the whole point of the file - then what three
# rules for three base units imply for every derived dimension built on them.
#
# `show CGS:` changes how a quantity is READ. Inside the block the same storage
# is presented in centimetres and grams; on the way out nothing has changed.
#
# `rebase CGS:` changes what the quantity IS. Inside the block the storage is
# the CGS one, arithmetic happens there, and the result is carried back when
# the block ends. The scaling below is done inside a `rebase`, and the SI
# values printed afterwards have moved.
#
# A conversion needs a rule for every base unit of the target system, written
# in terms of the source system's base units. This file declares CGS and its
# rules itself, so the whole mechanism is visible in one screen. The standard
# library ships the same pair as `import physics.units.conv.cgs_si_conv;`,
# which brings in both systems and both directions of rules; a program that
# starts in CGS imports that and writes `using CGS:` ... `rebase SI:`.
#
# THREE RULES, EVERY DIMENSION. Nothing below states that a newton is 1e5 dyne
# or a joule 1e7 erg. A force is kilogram meter second^-2, so reading one
# newton in CGS multiplies by 1000 for the kilogram and 100 for the metre, and
# the compiler does exactly that from the three rules. The second table reads
# one SI unit of eight dimensions inside `show CGS:` and prints what comes out.
#
# THE TWO COLUMNS OF A ROW. `.basemag` is the magnitude in the base units of
# the system the block reads in, so it moves inside `show`. The last column is
# the quantity printed as it stands, and `print` spells its unit in the CGS
# base units there. (`.baseunit` does not move with it: inside a `show` or
# `rebase` block it still names the SI base units, so the tables print the
# quantity itself rather than pairing a CGS magnitude with an SI name.)
#
# THE FIGURE. Run with one argument, a prefix, and the program also draws
# `<prefix>.factors.svg`: the second table as bars on a logarithmic axis - the
# factor from one SI unit to CGS for each dimension, 100^a * 1000^b for a
# dimension carrying meter^a kilogram^b.

import physics.units.si_units;
import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# A second system of base dimensions. `centimeter`, `gram` and `second` are its
# base units - inside `using CGS:` they are what a bare number means.
basedim CGS = centimeter gram second;

# One rule per CGS base unit, each in terms of an SI base unit. Without a rule
# for every one of them the conversion is refused rather than half-performed.
rules SI -> CGS:
    rule centimeter = 0.01  * SI.meter;
    rule gram       = 0.001 * SI.kilogram;
    rule second     = SI.second;
::

# The leading columns of a storage row. `print` then appends the quantity
# itself, after one space, so the unit it prints is the one in force where the
# row is printed.
def storage_cells(block: string, name: string, magnitude: float) -> string:
    return "  " + fmt_left(block, 22) + fmt_left(name, 9)
           + fmt_right(fmt_fixed(magnitude, 3), 10) + "  ";
::

# The leading columns of a factor row, likewise.
def factor_cells(dimension: string, unit_name: string,
                 magnitude: float) -> string:
    return "  " + fmt_left(dimension, 17) + fmt_left(unit_name, 9)
           + fmt_right(fmt_sci(magnitude, 3), 10) + "  ";
::

# One bar of the figure: a thick epilog line in data coordinates, with the
# factor above it and the dimension above that.
def bar(ref p: plot, x: float, bottom: float, top: float, value: string,
        name: string) -> void:
    plot_epilog_line(ref p, x, bottom, x, top, "#3b6ea5", 36.);
    plot_epilog_text(ref p, x, top * 2.2, value, "#222222", 12.);
    plot_epilog_text(ref p, x, top * 7.5, name, "#555555", 11.);
::

print("Example 03 - one storage, read in SI and in CGS: `show` and `rebase`");
print(fmt_repeat("=", 72));
print("");

using SI:
    var payload: mass   = 5.;
    var reach:   length = 3.;

    print("The same storage, block by block");
    print("  " + fmt_left("block", 22) + fmt_left("quantity", 9)
          + fmt_right(".basemag", 10) + "   as printed");
    print("  " + fmt_repeat("-", 62));
    print(storage_cells("using SI:", "payload", payload.basemag), payload);
    print(storage_cells("", "reach", reach.basemag), reach);

    # Read-only. The same numbers, presented in CGS.
    show CGS:
        print(storage_cells("show CGS:", "payload", payload.basemag), payload);
        print(storage_cells("", "reach", reach.basemag), reach);
    ::

    print(storage_cells("after the show block", "payload", payload.basemag),
          payload);
    print(storage_cells("", "reach", reach.basemag), reach);

    rebase CGS:
        print(storage_cells("rebase CGS:", "payload", payload.basemag),
              payload);
        print(storage_cells("", "reach", reach.basemag), reach);

        # Scale both by half again, in CGS. Two targets share one assignment,
        # and the right-hand side must be a tuple - the parentheses are what
        # make it one. Drop them and it is a syntax error, because a bare comma
        # list is not a tuple expression. Two separate assignments say the same
        # thing and need no tuple.
        payload, reach = (1.5 * payload, 1.5 * reach);

        print(storage_cells("scaled by 1.5 in CGS", "payload",
                            payload.basemag), payload);
        print(storage_cells("", "reach", reach.basemag), reach);
    ::

    # The work done inside the `rebase` block came back with it.
    print(storage_cells("back in SI, changed", "payload", payload.basemag),
          payload);
    print(storage_cells("", "reach", reach.basemag), reach);
    print("  `show` moved nothing; the scaling inside `rebase` came back out");
    print("");

    # One SI unit of each dimension, to be read in CGS below. Each is written
    # `1. in <unit>`, so its SI magnitude is 1 and whatever `.basemag` reports
    # inside `show CGS:` is the conversion factor itself.
    let one_meter:    length        = 1. in meter;
    let one_kilogram: mass          = 1. in kilogram;
    let one_second:   time          = 1. in second;
    let one_speed:    length / time = 1. in meter / second;
    let one_newton:   force         = 1. in newton;
    let one_joule:    energy        = 1. in joule;
    let one_watt:     power         = 1. in watt;
    let one_pascal:   pressure      = 1. in pascal;

    var factors: vector[float, 8];
    print("What the three rules imply  (one SI unit, read inside show CGS:)");
    print("  " + fmt_left(".dim", 17) + fmt_left("SI unit", 9)
          + fmt_right(".basemag", 10) + "   as printed");
    print("  " + fmt_repeat("-", 72));
    show CGS:
        factors[0] = one_meter.basemag;
        factors[1] = one_kilogram.basemag;
        factors[2] = one_second.basemag;
        factors[3] = one_speed.basemag;
        factors[4] = one_newton.basemag;
        factors[5] = one_joule.basemag;
        factors[6] = one_watt.basemag;
        factors[7] = one_pascal.basemag;
        print(factor_cells(one_meter.dim, "meter", factors[0]), one_meter);
        print(factor_cells(one_kilogram.dim, "kilogram", factors[1]),
              one_kilogram);
        print(factor_cells(one_second.dim, "second", factors[2]), one_second);
        print(factor_cells(one_speed.dim, "m/s", factors[3]), one_speed);
        print(factor_cells(one_newton.dim, "newton", factors[4]), one_newton);
        print(factor_cells(one_joule.dim, "joule", factors[5]), one_joule);
        print(factor_cells(one_watt.dim, "watt", factors[6]), one_watt);
        print(factor_cells(one_pascal.dim, "pascal", factors[7]), one_pascal);
    ::
    print("  1 N = 1e5 dyne, 1 J = 1e7 erg, 1 Pa = 10 barye - no rule names"
          + " them");

    # THE FIGURE, named from the prefix in the first argument: the factors as
    # bars. The heights are the `.basemag` values read in the block above, so
    # the figure shows what the compiler derived from the rules, not a table
    # copied from a handbook.
    if argc() >= 1:
        let stem: string = argv(1);
        let bottom: float = 0.1;
        var p: plot = plot_new(plot_options(
            width = 720., height = 440.,
            title = "one SI unit read in CGS: the factor the three rules imply",
            xlabel = "dimension", ylabel = "CGS magnitude of 1 SI unit",
            logy = true, legend = false,
            xmin = 0.4, xmax = 8.6, ymin = bottom, ymax = 1.e10,
            xticks = 8,
            copyright = figure_copyright, licence = figure_licence));
        bar(ref p, 1., bottom, factors[0], "100", "length");
        bar(ref p, 2., bottom, factors[1], "1000", "mass");
        bar(ref p, 3., bottom, factors[2], "1", "time");
        bar(ref p, 4., bottom, factors[3], "100", "speed");
        bar(ref p, 5., bottom, factors[4], "1e5", "force");
        bar(ref p, 6., bottom, factors[5], "1e7", "energy");
        bar(ref p, 7., bottom, factors[6], "1e7", "power");
        bar(ref p, 8., bottom, factors[7], "10", "pressure");
        let s1: canvas_status = plot_write_svg(p, stem + ".factors.svg");

        print("");
        print("Files");
        if plot_ok(s1):
            print("  " + fmt_left(stem + ".factors.svg", 54)
                  + "SI-to-CGS factors");
        else:
            print("  could not write the figure under " + stem);
        ::
    ::
::

# Output:
#
#   Example 03 - one storage, read in SI and in CGS: `show` and `rebase`
#   ========================================================================
#
#   The same storage, block by block
#     block                 quantity   .basemag   as printed
#     --------------------------------------------------------------
#     using SI:             payload       5.000   5 [kilogram]
#                           reach         3.000   3 [meter]
#     show CGS:             payload    5000.000   5000 [gram]
#                           reach       300.000   300 [centimeter]
#     after the show block  payload       5.000   5 [kilogram]
#                           reach         3.000   3 [meter]
#     rebase CGS:           payload    5000.000   5000 [gram]
#                           reach       300.000   300 [centimeter]
#     scaled by 1.5 in CGS  payload    7500.000   7500 [gram]
#                           reach       450.000   450 [centimeter]
#     back in SI, changed   payload       7.500   7.5 [kilogram]
#                           reach         4.500   4.5 [meter]
#     `show` moved nothing; the scaling inside `rebase` came back out
#
#   What the three rules imply  (one SI unit, read inside show CGS:)
#     .dim             SI unit    .basemag   as printed
#     ------------------------------------------------------------------------
#     length           meter     1.000e+02   100 [centimeter]
#     mass             kilogram  1.000e+03   1000 [gram]
#     time             second    1.000e+00   1 [second]
#     velocity         m/s       1.000e+02   100 [centimeter*second^-1]
#     force            newton    1.000e+05   100000 [centimeter*gram*second^-2]
#     energy           joule     1.000e+07   1e+07 [centimeter^2*gram*second^-2]
#     power            watt      1.000e+07   1e+07 [centimeter^2*gram*second^-3]
#     pressure         pascal    1.000e+01   10 [centimeter^-1*gram*second^-2]
#     1 N = 1e5 dyne, 1 J = 1e7 erg, 1 Pa = 10 barye - no rule names them
#
# 5 kg is 5000 g and 3 m is 300 cm. Scaling both by 1.5 inside the CGS block
# gives 7500 g and 450 cm, which is 7.5 kg and 4.5 m on the way out - so
# `rebase` moved the values and `show` did not.
#
# The second table is the rules at work on dimensions nobody wrote a rule for.
# A force is meter kilogram second^-2, so one newton reads as 100 * 1000 =
# 1e5 centimeter gram second^-2 - the dyne; an energy carries one more metre,
# so a joule is 1e7 erg; a pressure carries a metre to the minus one, so a
# pascal is 1000 / 100 = 10 barye. The time row is 1 because the third rule
# maps the second onto itself.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figure is named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 03 - one storage, read in SI and in CGS: `show` and `rebase`
========================================================================

The same storage, block by block
  block                 quantity   .basemag   as printed
  --------------------------------------------------------------
  using SI:             payload       5.000   5 [kilogram]
                        reach         3.000   3 [meter]
  show CGS:             payload    5000.000   5000 [gram]
                        reach       300.000   300 [centimeter]
  after the show block  payload       5.000   5 [kilogram]
                        reach         3.000   3 [meter]
  rebase CGS:           payload    5000.000   5000 [gram]
                        reach       300.000   300 [centimeter]
  scaled by 1.5 in CGS  payload    7500.000   7500 [gram]
                        reach       450.000   450 [centimeter]
  back in SI, changed   payload       7.500   7.5 [kilogram]
                        reach         4.500   4.5 [meter]
  `show` moved nothing; the scaling inside `rebase` came back out

What the three rules imply  (one SI unit, read inside show CGS:)
  .dim             SI unit    .basemag   as printed
  ------------------------------------------------------------------------
  length           meter     1.000e+02   100 [centimeter]
  mass             kilogram  1.000e+03   1000 [gram]
  time             second    1.000e+00   1 [second]
  velocity         m/s       1.000e+02   100 [centimeter*second^-1]
  force            newton    1.000e+05   100000 [centimeter*gram*second^-2]
  energy           joule     1.000e+07   1e+07 [centimeter^2*gram*second^-2]
  power            watt      1.000e+07   1e+07 [centimeter^2*gram*second^-3]
  pressure         pascal    1.000e+01   10 [centimeter^-1*gram*second^-2]
  1 N = 1e5 dyne, 1 J = 1e7 erg, 1 Pa = 10 barye - no rule names them

Files
  results/main.factors.svg                              SI-to-CGS factors
```

In each row `.basemag` is the magnitude in the base units of the system the
block reads in, so it moves inside `show`; the last column is the quantity
printed as it stands, with its unit spelled in CGS base units there.
`.baseunit` does not move with it - inside a `show` or `rebase` block it still
names the SI base units - which is why the tables print the quantity itself.

5 kg is 5000 g and 3 m is 300 cm. Scaled by 1.5 inside the CGS block they become
7500 g and 450 cm, which is 7.5 kg and 4.5 m on the way out.

The second table is the rules at work on dimensions no rule names. A force is
meter kilogram second^-2, so one newton reads as 100 times 1000 = 1e5 centimeter
gram second^-2, the dyne. An energy carries one more metre, so a joule is 1e7
erg. A pressure carries a metre to the minus one, so a pascal is 1000 / 100 = 10
barye. The time row is 1 because the third rule maps the second onto itself.

## Results

![The factor from one SI unit to CGS for eight dimensions on a logarithmic axis, 100^a 1000^b for a dimension carrying meter^a kilogram^b; the heights are the magnitudes read inside show CGS.](../../../../../examples/buchar/physics/03_si_to_cgs/results/main.factors.svg)

*Figure 1.* The factor from one SI unit to CGS for eight dimensions on a logarithmic axis, 100^a 1000^b for a dimension carrying meter^a kilogram^b; the heights are the magnitudes read inside show CGS.

The figure on this page is the example program's own result, licensed
CC-BY-4.0; the file states its terms.
