<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Kepler's third law for the eight planets

How long does a planet take to go round the Sun? Kepler's third law answers from
the size of the orbit alone, and this program computes all eight periods and
sets them against the published ones. The inner planets agree to a thousandth of
a percent. The outer ones do not quite, and the size of the gap is a measurement
of what a two-body law leaves out.

## What it demonstrates

- A fractional power of a dimensioned quantity. `(...)^(1/2)` halves the
  exponent of every base unit in its argument, so a second^2 comes back as a
  second; the exponent is the rational one half rather than the float 0.5, and
  `sqrt` does the same.
- The law written once, as an `expr`, and used twice: evaluated through a
  dimension-checked `def`, and differentiated while compiling.
- A dimension check worth more than the answer: the return annotation of
  `orbital_period` is what proves the formula was transcribed correctly.
- `@d` and `@simplify` deriving the law's two exponents, exactly: 3/2 in the
  axis and -1/2 in the gravitational parameter.
- One dimensioned function reused for a correction by scaling the argument it is
  given, rather than by writing a second formula.
- `.baseunit` of unannotated `:=` bindings, printing the dimensions the compiler
  reduced each piece of the formula to.

## The law, and the check that matters

```text
T = 2 pi (a^3 / GM)^(1/2)
```

The program writes it once, as
`expr kepler_period(a, gm) = 2 * pi * (a^3 / gm)^(1/2);`. An `expr` carries no
annotation; its dimension is worked out under whatever it is called with.
`orbital_period` is the `def` that calls it with a length and a gravitational
parameter and declares that the result is a time.

`a^3` is a volume and `GM` is meter^3/second^2, so the quotient is a second^2 and
its square root a time. Type `a^2` instead, and the return annotation refuses it
before the program runs:

```text
error: type mismatch: cannot initialize 'second' from
'quantity[meter^(-1/2)*second]'
```

A stray half power of a metre, left over because 2 is not 3. No set of orbital
numbers makes a mistyped exponent give an answer that merely looks a little off.

The trigonometric and exponential builtins insist on a dimensionless argument,
because the sine of a length means nothing. A square root of a dimensioned
quantity means something, and it is allowed.

## The exponents, derived

The same `expr` is differentiated rather than evaluated. `axis_exponent` is the
logarithmic derivative `a / T` times `@d[a]` of `kepler_period`, and `@simplify`
reduces it to exactly `3 / 2`; `mass_exponent`, its counterpart in `gm`, reduces
to `-1 / 2`. Neither has an `a` or a `GM` left in it, which is what makes the
law a power law: a 1% longer axis gives a 1.5% longer period for every orbit,
and a 1% larger gravitational parameter a 0.5% shorter one. The first exponent
is the slope of the straight line on the figure below, which is drawn with it;
the second sizes the planet's own mass correction.

## The planet's own mass

`gm_sun` is the Sun's gravitational parameter alone, but two bodies orbit their
common centre, and the period is set by G times the sum of their masses. That
sum is `gm_sun * (1 + m/M)` - still a meter^3/second^2 - so the same
`orbital_period` computes the two-body period when handed it, and the dimension
check covers the correction too. By the exponent -1/2, the correction shortens
the period by half of m/M.

## The data

Semi-major axes are the J2000 mean orbital elements of JPL's *Keplerian Elements
for Approximate Positions of the Major Planets* (E. M. Standish); mean values are
what Kepler's law is about. Published sidereal periods are from the NASA
planetary fact sheets, and the Sun-to-planet mass ratios from the IAU 2009
system of astronomical constants, the Earth's including the Moon.

## The program

```buchar
# Kepler's third law: how long a planet takes to go round the Sun.
#
# Demonstrates: a fractional exponent on a dimensioned quantity, written once
# as an `expr`; a check that is worth more than the answer; the compiler
# differentiating that one expression to find the law's two exponents; and one
# dimensioned function reused for a correction by scaling the argument it was
# given.
#
#     T = 2 * pi * (a^3 / GM)^(1/2)
#
# ONE FORMULA, TWO USES. `kepler_period` is an `expr`: it has no annotation,
# and its dimension is worked out under whatever it is called with. The
# program both evaluates it, through `orbital_period`, and differentiates it,
# so the numbers in the table and the exponents derived from them cannot come
# from two transcriptions that disagree.
#
# `(...)^(1/2)` takes a dimensioned argument and halves the exponent of every
# base unit in it, so a second^2 comes back as a second. The exponent is the
# rational number one half, not the float 0.5, which is what lets the
# dimension be halved exactly; `sqrt(...)` says the same thing. The
# trigonometric and exponential builtins are the ones that insist on a
# dimensionless argument, because there is no meaning to the sine of a length;
# a square root has one.
#
# THE DIMENSION CHECK IS THE PROOF THE FORMULA WAS TRANSCRIBED CORRECTLY. `a^3`
# is a volume, `GM` is meter^3/second^2, so the quotient is a second^2 and its
# square root is a time. Type `a^2` instead and the return annotation of
# `orbital_period` refuses it before the program runs:
#
#     error: type mismatch: cannot initialize 'second' from
#     'quantity[meter^(-1/2)*second]'
#
# - a stray half power of a metre, left over because 2 is not 3. There is no
# set of orbital numbers for which a mistyped exponent gives an answer that
# merely looks a little off; it gives a compile error instead.
#
# THE EXPONENTS. `@d` differentiates `kepler_period` and `@simplify` reduces
# (a / T) dT/da to exactly 3/2 and (GM / T) dT/dGM to exactly -1/2. Each is a
# number with no `a` or `GM` left in it, which is what makes the law a power
# law: the period goes as a^(3/2) and as GM^(-1/2) at every size of orbit. The
# first is the slope of the straight line on the figure, which is drawn with
# it; the second says how much the planet's own mass moves the period.
#
# THE PLANET'S OWN MASS. `gm_sun` is the Sun's gravitational parameter alone,
# but two bodies orbit their common centre, and the period is set by G times
# the SUM of the masses. That sum is `gm_sun * (1 + m/M)`, still a
# meter^3/second^2, so the same `orbital_period` computes the two-body period
# when handed it - the correction needs no second formula, and the dimension
# check covers it too. By the exponent -1/2, it shortens the period by half of
# m/M.
#
# THE DATA. Semi-major axes are the J2000 mean orbital elements of JPL's
# "Keplerian Elements for Approximate Positions of the Major Planets"
# (E. M. Standish), mean values being what Kepler's law is about. Published
# sidereal periods are from the NASA planetary fact sheets, and the Sun-to-
# planet mass ratios from the IAU 2009 system of astronomical constants (the
# Earth's includes the Moon).
#
# THE FIGURES. Run with one argument, a prefix, and the program also draws
# `<prefix>.kepler.svg` - the eight periods against the eight axes on decade
# axes, where the law is a straight line of slope 3/2 - and
# `<prefix>.deviation.svg`, how far each computed period lies from the
# published one, with and without the planet's mass.

import physics.units.si_units;
import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# Kepler's third law, the one place it is written.
expr kepler_period(a, gm) = 2 * pi * (a^3 / gm)^(1/2);

# Its logarithmic derivatives: the relative change of the period per relative
# change of the axis, and of the gravitational parameter.
expr axis_exponent(a, gm) =
    @simplify(a / kepler_period(a, gm) * @d[a](kepler_period(a, gm)));
expr mass_exponent(a, gm) =
    @simplify(gm / kepler_period(a, gm) * @d[gm](kepler_period(a, gm)));

# The law with its dimensions checked: the formula must give a time.
def orbital_period(semi_major: quantity[meter],
                   gravitational_parameter: quantity[meter^3/second^2])
        -> quantity[second]:
    return kepler_period(semi_major, gravitational_parameter);
::

let names: array[string, 8] =
    ["Mercury", "Venus", "Earth", "Mars", "Jupiter", "Saturn", "Uranus",
     "Neptune"];

# Mean semi-major axes, in astronomical units (Standish, J2000).
let axes: array[float, 8] =
    [0.38709927, 0.72333566, 1.00000261, 1.52371034, 5.20288700, 9.53667594,
     19.18916464, 30.06992276];

# Published sidereal periods, in days (NASA planetary fact sheets).
let published: array[float, 8] =
    [87.969, 224.701, 365.256, 686.980, 4332.589, 10759.22, 30685.4, 60189.];

# The Sun's mass over the planet's (IAU 2009).
let mass_ratios: array[float, 8] =
    [6023600., 408523.71, 328900.56, 3098708., 1047.3486, 3497.898, 22902.98,
     19412.26];

# One row of the "derived" table.
def derived_row(expression: string, result: string, meaning: string) -> void:
    print("  " + fmt_left(expression, 28) + fmt_left(result, 20) + meaning);
::

# A deviation in percent, signed, three decimals.
def percent(value: float, reference: float) -> string:
    let d: float = 100. * (value - reference) / reference;
    var text: string = fmt_fixed(d, 3);
    if (d >= 0.) and (text != "-0.000"):
        text = "+" + text;
    ::
    return text + "%";
::

print("Example 05 - Kepler's third law: the periods of the eight planets");
print(fmt_repeat("=", 72));
print("");

var t_years: vector[float, 8];
var alone_dev: vector[float, 8];
var pair_dev: vector[float, 8];

using SI:
    # The Sun's standard gravitational parameter, G times the solar mass. It is
    # known far more precisely than either factor separately, which is why
    # tables publish the product.
    let gm_sun: quantity[meter^3/second^2] = 1.32712440018e20;

    print("The law");
    print("  T  = " + @text(kepler_period(a, GM)));
    print("  GM = " + fmt_sci(gm_sun.basemag, 11) + " m^3/s^2 (the Sun)");
    print("");

    let earth: length = axes[2] in astronomical_unit;
    let earth_period: time = orbital_period(earth, gm_sun);
    let jupiter: length = axes[4] in astronomical_unit;
    let jupiter_period: time = orbital_period(jupiter, gm_sun);

    # Each piece of the formula, bound with `:=` so nothing is annotated and
    # `.baseunit` is what the compiler reduced it to.
    let quotient := earth^3 / gm_sun;
    let root := kepler_period(earth, gm_sun);
    let kepler := earth_period^2 / earth^3;
    print("What the compiler derived  (.baseunit, nothing annotated)");
    derived_row(@text(a^3 / GM), quotient.baseunit, "a time squared");
    derived_row(@text(kepler_period(a, GM)), root.baseunit,
                "so the period is a time");
    derived_row(@text(T^2 / a^3), kepler.baseunit, "Kepler's constant");
    print("");

    # The exponents need no numbers at all: they are derived while compiling,
    # and each comes out exact.
    print("The exponents it derived  (@d, then @simplify)");
    derived_row("(a / T) dT/da", @text(axis_exponent(a, GM)),
                "1% in a is 1.5% in T");
    derived_row("(GM / T) dT/dGM", @text(mass_exponent(a, GM)),
                "1% in GM is -0.5% in T");
    print("");

    print("The planets  (period from a alone, against the published one)");
    print("  " + fmt_left("planet", 9) + fmt_right("a (AU)", 11)
          + fmt_right("T (day)", 11) + fmt_right("T (year)", 10)
          + fmt_right("published", 11) + fmt_right("Sun alone", 11)
          + fmt_right("two-body", 10));
    print("  " + fmt_repeat("-", 73));
    for k in range(8):
        let a: length = axes[k] in astronomical_unit;
        let period: time = orbital_period(a, gm_sun);
        # G (M + m) = GM (1 + m/M): the same function, a larger parameter.
        let pair: time = orbital_period(a, gm_sun
                                           * (1.0 + 1.0 / mass_ratios[k]));
        t_years[k] = period.mag[year];
        alone_dev[k] = 100. * (period.mag[day] - published[k]) / published[k];
        pair_dev[k] = 100. * (pair.mag[day] - published[k]) / published[k];
        print("  " + fmt_left(names[k], 9)
              + fmt_right(fmt_fixed(a.mag[astronomical_unit], 5), 11)
              + fmt_right(fmt_fixed(period.mag[day], 3), 11)
              + fmt_right(fmt_fixed(period.mag[year], 4), 10)
              + fmt_right(fmt_fixed(published[k], 3), 11)
              + fmt_right(percent(period.mag[day], published[k]), 11)
              + fmt_right(percent(pair.mag[day], published[k]), 10));
    ::
    print("  Mercury to Jupiter agree to 0.002% once the planet's own mass is"
          + " added;");
    print("  the outer three are off by 0.03-0.06%: the other planets' pull");
    print("");

    # Kepler's law in its original form: T^2 / a^3 is the same for every body
    # orbiting the same primary. Squaring a time and cubing a length leaves a
    # dimensioned constant, and the compiler names it for us.
    let from_earth := earth_period^2 / earth^3;
    let from_jupiter := jupiter_period^2 / jupiter^3;
    let from_theory := 4.0 * pi^2 / gm_sun;
    print("Kepler's constant T^2 / a^3  [" + from_theory.baseunit + "]");
    print("  Earth       " + fmt_sci(from_earth.basemag, 9));
    print("  Jupiter     " + fmt_sci(from_jupiter.basemag, 9));
    print("  4 pi^2 / GM " + fmt_sci(from_theory.basemag, 9)
          + "   the same, from theory");
::

# THE FIGURES, named from the prefix in the first argument. On decade axes
# T = a^(3/2) is a straight line of slope 3/2, and in astronomical units and
# years its constant is 1 to five digits, so the guide is drawn as exactly
# that line rather than fitted to the points. Its slope is `axis_exponent`,
# the one the compiler derived; any `a` and `GM` evaluate it, because none is
# left in it.
if argc() >= 1:
    let stem: string = argv(1);
    var xs: vector[float, 8];
    for k in range(8):
        xs[k] = axes[k];
    ::
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "Kepler's third law:  T = 2 pi sqrt(a^3 / GM)",
        xlabel = "semi-major axis a  (astronomical unit)",
        ylabel = "period T  (year)", logx = true, logy = true,
        xmin = 0.2, xmax = 60., ymin = 0.05, ymax = 5000.,
        copyright = figure_copyright, licence = figure_licence));
    var gx: vector[float, 2] = [0.2, 60.];
    let slope: float = axis_exponent(1., 1.);
    var gy: vector[float, 2] = [0.2 ^ slope, 60. ^ slope];
    plot_add(ref p, gx, gy,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "T = a^(3/2), slope 3/2");
    plot_add(ref p, xs, t_years,
             curve_style(colour = "#3b6ea5", width = 0., marker = 4.5),
             "computed period, eight planets");
    for k in range(8):
        plot_epilog_text(ref p, xs[k] / 1.25, t_years[k] * 1.9, names[k],
                         "#222222", 12.);
    ::
    let s1: canvas_status = plot_write_svg(p, stem + ".kepler.svg");

    var q: plot = plot_new(plot_options(
        width = 720., height = 360.,
        title = "computed period minus published period",
        xlabel = "semi-major axis a  (astronomical unit)",
        ylabel = "difference  (percent)", logx = true,
        xmin = 0.2, xmax = 60., ymin = -0.06, ymax = 0.12,
        copyright = figure_copyright, licence = figure_licence));
    var zx: vector[float, 2] = [0.2, 60.];
    var zy: vector[float, 2] = [0., 0.];
    plot_add(ref q, zx, zy,
             curve_style(colour = "#bbbbbb", width = 1., dash = "1,3"), "");
    plot_add(ref q, xs, alone_dev,
             curve_style(colour = "#3b6ea5", width = 0., marker = 4.5),
             "Sun alone, GM");
    plot_add(ref q, xs, pair_dev,
             curve_style(colour = "#2e8b57", width = 0., marker = 4.5),
             "two-body, GM (1 + m/M)");
    plot_epilog_text(ref q, axes[4], 0.063, "Jupiter", "#222222", 12.);
    plot_epilog_text(ref q, axes[5], -0.047, "Saturn", "#222222", 12.);
    let s2: canvas_status = plot_write_svg(q, stem + ".deviation.svg");

    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".kepler.svg", 54) + "T against a");
        print("  " + fmt_left(stem + ".deviation.svg", 54)
              + "against published");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 05 - Kepler's third law: the periods of the eight planets
#   ========================================================================
#
#   The law
#     T  = 2 * pi * (a^3 / GM)^(1 / 2)
#     GM = 1.32712440018e+20 m^3/s^2 (the Sun)
#
#   What the compiler derived  (.baseunit, nothing annotated)
#     a^3 / GM                    second^2            a time squared
#     2 * pi * (a^3 / GM)^(1 / 2) second              so the period is a time
#     T^2 / a^3                   meter^-3*second^2   Kepler's constant
#
#   The exponents it derived  (@d, then @simplify)
#     (a / T) dT/da               3 / 2               1% in a is 1.5% in T
#     (GM / T) dT/dGM             -1 / 2              1% in GM is -0.5% in T
#
#   The planets  (period from a alone, against the published one)
#     planet        a (AU)    T (day)  T (year)  published  Sun alone  two-body
#     -------------------------------------------------------------------------
#     Mercury      0.38710     87.969    0.2408     87.969    +0.001%   +0.001%
#     Venus        0.72334    224.703    0.6152    224.701    +0.001%   +0.001%
#     Earth        1.00000    365.258    1.0000    365.256    +0.001%   +0.000%
#     Mars         1.52371    686.993    1.8809    686.980    +0.002%   +0.002%
#     Jupiter      5.20289   4334.760   11.8679   4332.589    +0.050%   +0.002%
#     Saturn       9.53668  10757.069   29.4513  10759.220    -0.020%   -0.034%
#     Uranus      19.18916  30703.121   84.0606  30685.400    +0.058%   +0.056%
#     Neptune     30.06992  60227.786  164.8947  60189.000    +0.064%   +0.062%
#     Mercury to Jupiter agree to 0.002% once the planet's own mass is added;
#     the outer three are off by 0.03-0.06%: the other planets' pull
#
#   Kepler's constant T^2 / a^3  [meter^-3*second^2]
#     Earth       2.974733763e-19
#     Jupiter     2.974733763e-19
#     4 pi^2 / GM 2.974733763e-19   the same, from theory
#
# Earth's 365.258 days is within 0.001% of its published 365.256, and the
# year column reads 1.0000 because the standard library's `year` unit is the
# Julian year and the Earth's axis is one astronomical unit to six digits - the
# calculation arrives back at the unit it started from.
#
# READ THE TWO LAST COLUMNS TOGETHER. With the Sun alone, Jupiter's period is
# 0.050% long; with G (M + m) it is within 0.002%, like the four inner planets.
# Jupiter is a thousandth of a solar mass, and by the exponent -1/2 the
# correction is half of that, which is exactly the gap it closes. For Saturn,
# Uranus and Neptune the correction is too small to matter and a gap of a few
# hundredths of a percent remains: those orbits are pulled by the other
# planets, Saturn's most of all by Jupiter, and a two-body law has no term for
# it. So the table shows both what Kepler's law gets right and the size of
# what it leaves out.
#
# The last three lines are Kepler's constant computed two ways and then from
# theory: T^2/a^3 is the same for Earth and Jupiter, and equals 4*pi^2/GM to
# all ten digits printed, because every period came from that one formula.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 05 - Kepler's third law: the periods of the eight planets
========================================================================

The law
  T  = 2 * pi * (a^3 / GM)^(1 / 2)
  GM = 1.32712440018e+20 m^3/s^2 (the Sun)

What the compiler derived  (.baseunit, nothing annotated)
  a^3 / GM                    second^2            a time squared
  2 * pi * (a^3 / GM)^(1 / 2) second              so the period is a time
  T^2 / a^3                   meter^-3*second^2   Kepler's constant

The exponents it derived  (@d, then @simplify)
  (a / T) dT/da               3 / 2               1% in a is 1.5% in T
  (GM / T) dT/dGM             -1 / 2              1% in GM is -0.5% in T

The planets  (period from a alone, against the published one)
  planet        a (AU)    T (day)  T (year)  published  Sun alone  two-body
  -------------------------------------------------------------------------
  Mercury      0.38710     87.969    0.2408     87.969    +0.001%   +0.001%
  Venus        0.72334    224.703    0.6152    224.701    +0.001%   +0.001%
  Earth        1.00000    365.258    1.0000    365.256    +0.001%   +0.000%
  Mars         1.52371    686.993    1.8809    686.980    +0.002%   +0.002%
  Jupiter      5.20289   4334.760   11.8679   4332.589    +0.050%   +0.002%
  Saturn       9.53668  10757.069   29.4513  10759.220    -0.020%   -0.034%
  Uranus      19.18916  30703.121   84.0606  30685.400    +0.058%   +0.056%
  Neptune     30.06992  60227.786  164.8947  60189.000    +0.064%   +0.062%
  Mercury to Jupiter agree to 0.002% once the planet's own mass is added;
  the outer three are off by 0.03-0.06%: the other planets' pull

Kepler's constant T^2 / a^3  [meter^-3*second^2]
  Earth       2.974733763e-19
  Jupiter     2.974733763e-19
  4 pi^2 / GM 2.974733763e-19   the same, from theory

Files
  results/main.kepler.svg                               T against a
  results/main.deviation.svg                            against published
```

Earth's 365.258 days is within 0.001% of its published 365.256, and its year
column reads 1.0000: the standard library's `year` is the Julian year, and the
Earth's axis is one astronomical unit to six digits.

Read the last two columns together. With the Sun alone, Jupiter's period is
0.050% long; with `G (M + m)` it is within 0.002%, like the four inner planets.
Jupiter is a thousandth of a solar mass, and the period goes as the total to
the power -1/2, the exponent derived above, so the correction is half a
thousandth - exactly the gap it closes. For Saturn, Uranus and Neptune the correction is too small to
matter and a few hundredths of a percent remain. Those orbits are pulled by the
other planets, Saturn's most of all by Jupiter, and a two-body law has no term
for it.

The last three lines compute Kepler's constant `T^2 / a^3` for Earth, for
Jupiter, and from theory as `4 pi^2 / GM`. They agree to every digit printed,
because every period came from the one formula.

## Results

![The eight computed periods against their semi-major axes on decade axes, beside the line T = a^(3/2) in astronomical units and years.](../../../../../examples/buchar/physics/05_orbital_period/results/main.kepler.svg)

*Figure 1.* The eight computed periods against their semi-major axes on decade axes, beside the line T = a^(3/2) in astronomical units and years.

![How far each computed period lies from the published one, with the Sun alone and with the planet's own mass added: Jupiter's gap closes, Saturn's, Uranus's and Neptune's remain.](../../../../../examples/buchar/physics/05_orbital_period/results/main.deviation.svg)

*Figure 2.* How far each computed period lies from the published one, with the Sun alone and with the planet's own mass added: Jupiter's gap closes, Saturn's, Uranus's and Neptune's remain.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
