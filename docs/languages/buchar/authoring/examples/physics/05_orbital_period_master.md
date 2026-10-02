<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/physics/05_orbital_period.md","example":"examples/buchar/physics/05_orbital_period"} -->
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

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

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

<!-- example-figure {"file":"results/main.kepler.svg","caption":"The eight computed periods against their semi-major axes on decade axes, beside the line T = a^(3/2) in astronomical units and years."} -->

<!-- example-figure {"file":"results/main.deviation.svg","caption":"How far each computed period lies from the published one, with the Sun alone and with the planet's own mass added: Jupiter's gap closes, Saturn's, Uranus's and Neptune's remain."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
