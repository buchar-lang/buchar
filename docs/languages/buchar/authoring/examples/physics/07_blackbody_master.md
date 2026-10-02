<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/physics/07_blackbody.md","example":"examples/buchar/physics/07_blackbody"} -->
# Thermal radiation and the fourth-power law

How brightly does a hot surface radiate? The Stefan-Boltzmann law says `sigma
T^4`, and the program checks it against Planck's spectrum, which the law is the
integral of. For five sources from liquid nitrogen to the star Sirius it samples
the spectrum, finds its peak and integrates it, and the integral lands on
`sigma T^4` to seven digits. The compiler checks the dimension of every term of
that sum.

## What it demonstrates

- `dim irradiance = watt / meter^2;`, a dimension the program names itself. The
  SI has no named unit for W/m^2, and from the declaration on the compiler
  prints `[irradiance]` rather than `[kilogram*second^-3]`.
- A fourth power carried through the dimension algebra.
- Prefixed units at both ends of the scale, from nanometres to terawatts.
- A dimensioned quantity accumulated in a loop: the integral's running total is
  an `irradiance`, and each step adds a W/m^3 times a length.
- A dimensionless exponent built from four dimensioned constants,
  `h c / (lambda k T)`, which `exp` accepts only because its dimensions cancel.

## The laws

```text
j = sigma T^4
M(lambda, T) = 2 pi h c^2 / lambda^5 / (exp(h c / (lambda k T)) - 1)
sigma = 2 pi^5 k^4 / (15 h^3 c^2)
lambda_max = b / T
```

## Where hand-checking stops

The constant `sigma` is 5.670374419e-8 W/(m^2 K^4), and the only thing that makes
the product a W/m^2 is that the kelvin^-4 in the constant meets the kelvin^4 in
the temperature exactly. A cubed temperature, or a constant transcribed with
K^3, leaves a stray kelvin in the result and the annotation refuses it - a check
no amount of squinting at 5.67e-8 would perform.

Planck's constant, the speed of light and Boltzmann's constant have exact values
in the SI, and `sigma` follows from them. The program computes that combination,
and the compiler reduces its dimension to `sigma`'s own - from four constants
none of which carries a kelvin to the fourth.

## Constants are passed in

`sigma` is a top-level declaration, but a function cannot read a top-level
constant whose type is a dimensioned quantity:

```text
error: 'sigma' has a type that cannot be given program-lifetime storage
... so it stays a local of the frame that declares it and cannot be read
here; pass it as a parameter
```

A `float` constant is readable from inside a function; a dimensioned one is
not, and the compiler says what to do about it. So `radiated` takes the constant
as its first parameter, and `exitance` takes `h`, `c` and `k`. It is worth
knowing before writing a file full of physical constants.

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

Each spectrum is sampled on 2001 wavelengths evenly spaced in `log(lambda)`,
integrated by Simpson's rule, and its peak refined by a parabola through the
largest samples. Read the last two columns of the table. The peak sits at
`b / T` to every digit printed over a factor of 130 in temperature - Wien's
displacement law, observed rather than assumed. And the integral of each
spectrum equals `sigma T^4` to seven digits.

The Sun's photosphere at 5772 K radiates 6.29e7 W/m^2, and over a sphere of
radius 696,000 km that is 3.83e26 W, the accepted solar luminosity. Sirius A at
9940 K is about nine times as bright per square metre as the Sun from a
temperature less than twice as high. Twice the temperature, sixteen times the
flux.

## Results

<!-- example-figure {"file":"results/main.spectra.svg","caption":"The Planck spectra of the five sources on decade axes, each peak marked, with Wien's displacement law as the line the peaks lie on."} -->

<!-- example-figure {"file":"results/main.stefan.svg","caption":"The integral of each sampled spectrum against sigma T^4 on decade axes: a straight line of slope 4."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
