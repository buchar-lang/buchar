<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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

```buchar
# How brightly a hot surface radiates, by the Stefan-Boltzmann law - checked
# against Planck's spectrum, which the law is the integral of.
#
#     j = sigma * T^4
#     M(lambda, T) = 2 pi h c^2 / lambda^5 / (exp(h c / (lambda k T)) - 1)
#
# Demonstrates: a `dim` declared by the program, a fourth power carried through
# the dimension algebra, prefixed units at both ends of the scale, a quantity
# accumulated in a loop, and a dimensionless exponent built from four
# dimensioned constants.
#
# A FOURTH POWER IS WHERE HAND-CHECKING STOPS BEING RELIABLE. The constant
# sigma is 5.670374419e-8 W/(m^2 K^4), and the only thing that makes the
# product a W/m^2 is that the kelvin^-4 in the constant meets the kelvin^4 in
# the temperature exactly. A cubed temperature, or a constant transcribed with
# K^3, leaves a stray kelvin in the result and the annotation refuses it - a
# check no amount of squinting at 5.67e-8 would perform.
#
# `dim` NAMES A DIMENSION THE LIBRARY DOES NOT. The SI standard library carries
# names for every coherent derived unit that has one, and W/m^2 has none. A
# program declares its own with `dim`, and from then on the compiler prints
# that name instead of the base units it reduces to - the difference between
# reading `[irradiance]` and reading `[kilogram*second^-3]`.
#
# A DIMENSIONED CONSTANT IS PASSED IN, NOT READ FROM THE FILE. `sigma` is a
# top-level declaration, but a `def` cannot reach one whose type is a quantity:
#
#     error: 'sigma' has a type that cannot be given program-lifetime storage
#     ... so it stays a local of the frame that declares it and cannot be read
#     here; pass it as a parameter
#
# A `float` global is readable from inside a `def`; a dimensioned one is not,
# and the compiler says what to do about it. So `radiated` takes the constant
# as its first parameter, and `exitance` takes h, c and k. That is a
# restriction rather than a preference, and it is worth knowing before writing
# a file full of physical constants.
#
# PLANCK'S LAW IS THE CHECK. Planck's constant, the speed of light and
# Boltzmann's constant are exact since the 2019 SI redefinition, and sigma
# follows from them: sigma = 2 pi^5 k^4 / (15 h^3 c^2). The program computes
# that combination and the compiler reduces its dimension - which comes out as
# sigma's own, W/(m^2 K^4), from four constants none of which carries a kelvin
# to the fourth. Then for each source it samples the spectrum on 2001
# wavelengths, finds the peak and integrates the spectrum over wavelength: the
# integral is a W/m^2 because a W/m^3 times a metre is one, and it has to land
# on sigma T^4. The exponent h c / (lambda k T) is the other thing the
# compiler checks - `exp` accepts it only because its dimensions cancel.
#
# THE FIGURES. Run with one argument, a prefix, and the program also draws
# `<prefix>.spectra.svg` - the five spectra on decade axes, each peak marked,
# with Wien's displacement law as the line the peaks lie on - and
# `<prefix>.stefan.svg`, the integral of each spectrum against sigma T^4.

import physics.units.si_units;
import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# Radiant flux per unit area. The SI has no named unit for it, so this program
# names the dimension itself.
dim irradiance = watt / meter^2;

# The Stefan-Boltzmann constant, exact since the 2019 SI redefinition fixed the
# Boltzmann and Planck constants.
let sigma: quantity[watt/meter^2/kelvin^4] = 5.670374419e-8;

# The three constants Planck's law is written in, all exact, and Wien's
# displacement constant, which is derived from them.
let h: quantity[joule*second] = 6.62607015e-34;
let c: quantity[meter/second] = 299792458.;
let k_b: quantity[joule/kelvin] = 1.380649e-23;
let wien_b: quantity[meter*kelvin] = 2.897771955e-3;

def radiated(constant: quantity[watt/meter^2/kelvin^4],
             surface: quantity[kelvin]) -> quantity[watt/meter^2]:
    return constant * surface^4;
::

# Planck's law as radiant exitance per unit wavelength: the power leaving a
# square metre of surface, per metre of wavelength. The exponent is a bare
# `:=` binding, so it carries whatever dimension its factors leave - none -
# and that is what makes it a legal argument to `exp`.
def exitance(planck: quantity[joule*second], light: quantity[meter/second],
             boltzmann: quantity[joule/kelvin], wavelength: quantity[meter],
             surface: quantity[kelvin]) -> quantity[watt/meter^3]:
    let x := planck * light / (wavelength * boltzmann * surface);
    return 2.0 * pi * planck * light^2 / wavelength^5 / (exp(x) - 1.0);
::

# One row of the "derived" table.
def derived_row(expression: string, base: string) -> void:
    print("  " + fmt_left(expression, 37) + base);
::

let names: array[string, 5] =
    ["liquid nitrogen", "room temperature", "tungsten filament",
     "the Sun's surface", "Sirius A"];

let temperatures: array[float, 5] = [77.0, 293.15, 2800.0, 5772.0, 9940.0];

# The wavelength grid of every spectrum: 2001 points, evenly spaced in
# log(lambda), from a twentieth of the Wien wavelength to two thousand times
# it. Below the first point the spectrum is 1e-35 of its peak and beyond the
# last lies under 1e-9 of the total, so the integral misses nothing the check
# could see.
let points: int = 2001;
let span_low: float = 1. / 20.;
let span_high: float = 2000.;

print("Example 07 - thermal radiation: Planck's spectrum and the T^4 law");
print(fmt_repeat("=", 72));
print("");

print("The laws");
print("  M(lambda, T) = 2 pi h c^2 / lambda^5 / (exp(h c / (lambda k T)) - 1)");
print("  j = sigma T^4 = integral of M over lambda,   lambda_max = b / T");
print("");

# What each spectrum yields, kept for the table and the figures.
var peak_um: vector[float, 5];
var peak_value: vector[float, 5];
var integral: vector[float, 5];
var law: vector[float, 5];
var curve_x: matrix[float, 5, 201];
var curve_y: matrix[float, 5, 201];

using SI:
    # The derived dimensions, bound with `:=` so nothing is annotated.
    let lam: length = 500. in nanometer;
    let sun: temperature = 5772. in kelvin;
    let exponent := h * c / (lam * k_b * sun);
    let spectral := exitance(h, c, k_b, lam, sun);
    let from_hck := 2.0 * pi^5 * k_b^4 / (15.0 * h^3 * c^2);
    print("What the compiler derived  (.baseunit, nothing annotated)");
    derived_row(@text(h * c / (lam * k_b * sun)), exponent.baseunit);
    derived_row("exitance(h, c, k_b, lam, sun)", spectral.baseunit);
    derived_row(@text(2 * pi^5 * k_b^4 / (15 * h^3 * c^2)),
                from_hck.baseunit);
    print("  the exponent has no dimension, so exp accepts it; the spectrum"
          + " is a W/m^3;");
    print("  and that combination of h, c and k is sigma's W/(m^2 K^4)");
    print("  sigma from h, c, k:  " + fmt_sci(from_hck.basemag, 9)
          + "   tabulated  " + fmt_sci(sigma.basemag, 9));
    print("");

    for s in range(5):
        let surface: temperature = temperatures[s] in kelvin;
        let centre: float = wien_b.basemag / temperatures[s];
        let ratio: float = (span_high / span_low) ^ (1. / float(points - 1));

        # The spectrum, integrated by Simpson's rule in u = log(lambda) as it
        # is sampled: M d(lambda) = M lambda du, with weights 1, 4, 2, ... 4, 1
        # times du / 3. The running total is an `irradiance` - each step adds
        # a W/m^3 times a length - and the compiler checks that it is one.
        let du: float = ln(ratio);
        var total: irradiance = 0.;
        var best: int = 0;
        var best_value: float = 0.;
        var before: float = 0.;
        var at_best: float = 0.;
        var after: float = 0.;
        var previous: float = 0.;
        for i in range(points):
            let wavelength_m: float = centre * span_low * ratio ^ float(i);
            let wavelength: length = wavelength_m in meter;
            let m: quantity[watt/meter^3] = exitance(h, c, k_b, wavelength,
                                                     surface);
            var weight: float = 2.;
            if (i == 0) or (i == points - 1):
                weight = 1.;
            else:
                if i % 2 == 1:
                    weight = 4.;
                ::
            ::
            total = total + (weight * du / 3.) * m * wavelength;
            if m.basemag > best_value:
                best = i;
                best_value = m.basemag;
                before = previous;
            ::
            if i == best + 1:
                after = m.basemag;
            ::
            if i % 10 == 0:
                curve_x[s, i // 10] = wavelength_m * 1.e6;
                curve_y[s, i // 10] = m.basemag * 1.e-6;
            ::
            previous = m.basemag;
        ::

        # The peak, refined by the parabola through the largest sample and its
        # two neighbours - in log(M) against log(lambda), where the grid is
        # even and the spectrum's top is closest to a parabola.
        let l0: float = ln(before);
        let l1: float = ln(best_value);
        let l2: float = ln(after);
        let curvature: float = l0 - 2. * l1 + l2;
        var shift: float = 0.;
        if curvature < 0.:
            shift = 0.5 * (l0 - l2) / curvature;
        ::
        let coarse: float = centre * span_low * ratio ^ (float(best) + shift);

        # The same parabola once more, through three new evaluations a
        # fiftieth of a grid step apart around that estimate. A parabola's
        # error falls as the square of its spacing, so this one lands on the
        # true maximum to rounding.
        let close: float = ratio ^ (1. / 50.);
        let below: length = (coarse / close) in meter;
        let middle: length = coarse in meter;
        let above: length = (coarse * close) in meter;
        let m0: float = exitance(h, c, k_b, below, surface).basemag;
        let m1: float = exitance(h, c, k_b, middle, surface).basemag;
        let m2: float = exitance(h, c, k_b, above, surface).basemag;
        let fine_curvature: float = ln(m0) - 2. * ln(m1) + ln(m2);
        var fine_shift: float = 0.;
        if fine_curvature < 0.:
            fine_shift = 0.5 * (ln(m0) - ln(m2)) / fine_curvature;
        ::
        let peak: float = coarse * close ^ fine_shift;
        peak_um[s] = peak * 1.e6;
        peak_value[s] = best_value * 1.e-6;
        integral[s] = total.basemag;
        law[s] = radiated(sigma, surface).basemag;
    ::

    print("The five sources  (peak and integral from 2001 samples each)");
    print("  " + fmt_left("source", 19) + fmt_right("T (K)", 7)
          + fmt_right("peak (um)", 11) + fmt_right("b/T (um)", 11)
          + fmt_right("sigma T^4", 12) + fmt_right("integral/j", 12));
    print("  " + fmt_repeat("-", 72));
    for s in range(5):
        print("  " + fmt_left(names[s], 19)
              + fmt_right(fmt_fixed(temperatures[s], 2), 7)
              + fmt_right(fmt_fixed(peak_um[s], 5), 11)
              + fmt_right(fmt_fixed(wien_b.basemag / temperatures[s] * 1.e6,
                                    5), 11)
              + fmt_right(fmt_sci(law[s], 4), 12)
              + fmt_right(fmt_fixed(integral[s] / law[s], 7), 12));
    ::
    print("  sigma T^4 in W/m^2; integral/j = 1 is the Stefan-Boltzmann law");
    print("");

    # The Sun again, with the metadata visible: the compiler is tracking a
    # dimension it was told the name of, and the units it actually reduces to.
    let solar: irradiance = radiated(sigma, sun);
    print("The Sun's surface radiates", solar);
    print("  .dim       " + solar.dim);
    print("  .baseunit  " + solar.baseunit);

    # Total luminosity: the irradiance times the area of the photosphere. An
    # area is meter^2 and irradiance is watt/meter^2, so the product is a watt
    # and the metres cancel without being told to.
    let radius: length = 6.957e8 in meter;
    let area: length^2 = 4.0 * pi * radius^2;
    let luminosity: power = solar * area;
    print("  photosphere area  " + fmt_sci(area.basemag, 4) + " ["
          + area.baseunit + "]");
    print("  luminosity        " + fmt_sci(luminosity.basemag, 4)
          + " watt = " + fmt_sci(luminosity.mag[terawatt], 4) + " terawatt");
    print("");

    # Doubling a temperature multiplies the flux by sixteen, which is the one
    # consequence of the fourth power worth showing rather than stating.
    let cool: temperature = 1000. in kelvin;
    let hot: temperature = 2000. in kelvin;
    print("Twice the temperature");
    print("  1000 K   " + fmt_fixed(radiated(sigma, cool).basemag, 1)
          + " W/m^2");
    print("  2000 K   " + fmt_fixed(radiated(sigma, hot).basemag, 1)
          + " W/m^2");
    print("  ratio    " + fmt_fixed(radiated(sigma, hot).basemag
                                    / radiated(sigma, cool).basemag, 6));
::

# THE FIGURES, named from the prefix in the first argument. The spectra are
# every tenth sample of the grids above, in micrometres and W/m^2 per
# micrometre; a sample below the plotted floor is dropped rather than drawn,
# since a decade axis has no place for it. The Wien line is lambda^-5 through
# the Sun's peak: M at the peak goes as T^5 and the peak wavelength as 1/T.
if argc() >= 1:
    let stem: string = argv(1);
    let floor_y: float = 1.e-4;
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "Planck spectra of the five sources, peaks on Wien's line",
        xlabel = "wavelength  (micrometre)",
        ylabel = "exitance  (W / m^2 per micrometre)",
        logx = true, logy = true,
        xmin = 0.05, xmax = 500., ymin = floor_y, ymax = 1.e12,
        copyright = figure_copyright, licence = figure_licence));
    let sun_peak: float = peak_um[3];
    let sun_value: float = peak_value[3];
    var wx: vector[float, 2] = [0.1, 500.];
    var wy: vector[float, 2] = [sun_value * (0.1 / sun_peak) ^ (-5.),
                                sun_value * (500. / sun_peak) ^ (-5.)];
    plot_add(ref p, wx, wy,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "Wien: lambda_max = b / T");
    for s in range(5):
        var xs: list[float];
        var ys: list[float];
        for j in range(201):
            if (curve_y[s, j] >= floor_y) and (curve_x[s, j] <= 500.):
                xs.append(curve_x[s, j]);
                ys.append(curve_y[s, j]);
            ::
        ::
        var vx: vector[float, xs.len];
        var vy: vector[float, xs.len];
        for j in range(xs.len):
            vx[j] = xs[j];
            vy[j] = ys[j];
        ::
        var colour: string = "#7d3c98";
        match s:
            case 1:
                colour = "#2e8b57";
            case 2:
                colour = "#cc6600";
            case 3:
                colour = "#3b6ea5";
            case 4:
                colour = "#17879c";
            else:
                colour = "#7d3c98";
        ::
        plot_add(ref p, vx, vy, curve_style(colour = colour, width = 1.6),
                 names[s] + ", " + fmt_fixed(temperatures[s], 0) + " K");
        plot_epilog_point(ref p, peak_um[s], peak_value[s], 4., colour);
    ::
    let s1: canvas_status = plot_write_svg(p, stem + ".spectra.svg");

    # The T^4 law: the integrals as markers, sigma T^4 dashed on a fine range
    # of temperatures. On decade axes it is a straight line of slope 4.
    var tx: vector[float, 5];
    for s in range(5):
        tx[s] = temperatures[s];
    ::
    let fine: int = 200;
    var fx: vector[float, fine];
    var fy: vector[float, fine];
    for i in range(fine):
        fx[i] = 50. * (15000. / 50.) ^ (float(i) / float(fine - 1));
        fy[i] = sigma.basemag * fx[i] ^ 4;
    ::
    var q: plot = plot_new(plot_options(
        width = 720., height = 360.,
        title = "Stefan-Boltzmann:  the integral of each spectrum is sigma T^4",
        xlabel = "temperature T  (kelvin)", ylabel = "j  (W / m^2)",
        logx = true, logy = true,
        xmin = 50., xmax = 15000., ymin = 0.1, ymax = 1.e13,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref q, fx, fy,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
             "sigma T^4, slope 4");
    plot_add(ref q, tx, integral,
             curve_style(colour = "#3b6ea5", width = 0., marker = 4.5),
             "integral of the sampled spectrum");
    let s2: canvas_status = plot_write_svg(q, stem + ".stefan.svg");

    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".spectra.svg", 54)
              + "five Planck spectra");
        print("  " + fmt_left(stem + ".stefan.svg", 54)
              + "the T^4 law, checked");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 07 - thermal radiation: Planck's spectrum and the T^4 law
#   ========================================================================
#
#   The laws
#     M(lambda, T) = 2 pi h c^2 / lambda^5 / (exp(h c / (lambda k T)) - 1)
#     j = sigma T^4 = integral of M over lambda,   lambda_max = b / T
#
#   What the compiler derived  (.baseunit, nothing annotated)
#     h * c / (lam * k_b * sun)            dimensionless
#     exitance(h, c, k_b, lam, sun)        kilogram meter^-1 second^-3
#     2 * pi^5 * k_b^4 / (15 * h^3 * c^2)  kelvin^-4 kilogram second^-3
#     the exponent has no dimension, so exp accepts it; the spectrum is a W/m^3;
#     and that combination of h, c and k is sigma's W/(m^2 K^4)
#     sigma from h, c, k:  5.670374419e-08   tabulated  5.670374419e-08
#
#   The five sources  (peak and integral from 2001 samples each)
#     source               T (K)  peak (um)   b/T (um)   sigma T^4  integral/j
#     ------------------------------------------------------------------------
#     liquid nitrogen      77.00   37.63340   37.63340  1.9933e+00   1.0000000
#     room temperature    293.15    9.88495    9.88495  4.1877e+02   1.0000000
#     tungsten filament  2800.00    1.03492    1.03492  3.4853e+06   1.0000000
#     the Sun's surface  5772.00    0.50204    0.50204  6.2939e+07   1.0000000
#     Sirius A           9940.00    0.29153    0.29153  5.5355e+08   1.0000000
#     sigma T^4 in W/m^2; integral/j = 1 is the Stefan-Boltzmann law
#
#   The Sun's surface radiates 6.29386e+07 [irradiance]
#     .dim       irradiance
#     .baseunit  kilogram second^-3
#     photosphere area  6.0821e+18 [meter^2]
#     luminosity        3.8280e+26 watt = 3.8280e+14 terawatt
#
#   Twice the temperature
#     1000 K   56703.7 W/m^2
#     2000 K   907259.9 W/m^2
#     ratio    16.000000
#
# The compiler's part is the first block. The exponent of Planck's law reduced
# to nothing, which is the only reason `exp` accepted it; the spectrum reduced
# to kilogram meter^-1 second^-3, a watt per cubic metre; and the combination
# 2 pi^5 k^4 / (15 h^3 c^2) reduced to sigma's own dimension and, evaluated,
# to sigma's own ten digits.
#
# READ THE LAST TWO COLUMNS OF THE TABLE. The peak found on each sampled
# spectrum sits at b / T to every digit printed, over a factor of 130 in
# temperature - Wien's displacement law, observed rather than assumed. And the
# integral of each spectrum over wavelength equals sigma T^4 to seven digits:
# the Stefan-Boltzmann law is Planck's law summed, and the sum is a W/m^2
# because the compiler checked every term of it.
#
# The Sun's photosphere at 5772 K radiates 6.29e7 W/m^2, and over a sphere of
# radius 696 000 km that is 3.83e26 W - the accepted solar luminosity. Sirius A
# at 9940 K is about nine times as bright per square metre as the Sun, from a
# temperature less than twice as high, which is the fourth power at work. The
# last block shows it exactly: twice the temperature, sixteen times the flux.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 07 - thermal radiation: Planck's spectrum and the T^4 law
========================================================================

The laws
  M(lambda, T) = 2 pi h c^2 / lambda^5 / (exp(h c / (lambda k T)) - 1)
  j = sigma T^4 = integral of M over lambda,   lambda_max = b / T

What the compiler derived  (.baseunit, nothing annotated)
  h * c / (lam * k_b * sun)            dimensionless
  exitance(h, c, k_b, lam, sun)        kilogram meter^-1 second^-3
  2 * pi^5 * k_b^4 / (15 * h^3 * c^2)  kelvin^-4 kilogram second^-3
  the exponent has no dimension, so exp accepts it; the spectrum is a W/m^3;
  and that combination of h, c and k is sigma's W/(m^2 K^4)
  sigma from h, c, k:  5.670374419e-08   tabulated  5.670374419e-08

The five sources  (peak and integral from 2001 samples each)
  source               T (K)  peak (um)   b/T (um)   sigma T^4  integral/j
  ------------------------------------------------------------------------
  liquid nitrogen      77.00   37.63340   37.63340  1.9933e+00   1.0000000
  room temperature    293.15    9.88495    9.88495  4.1877e+02   1.0000000
  tungsten filament  2800.00    1.03492    1.03492  3.4853e+06   1.0000000
  the Sun's surface  5772.00    0.50204    0.50204  6.2939e+07   1.0000000
  Sirius A           9940.00    0.29153    0.29153  5.5355e+08   1.0000000
  sigma T^4 in W/m^2; integral/j = 1 is the Stefan-Boltzmann law

The Sun's surface radiates 6.29386e+07 [irradiance]
  .dim       irradiance
  .baseunit  kilogram second^-3
  photosphere area  6.0821e+18 [meter^2]
  luminosity        3.8280e+26 watt = 3.8280e+14 terawatt

Twice the temperature
  1000 K   56703.7 W/m^2
  2000 K   907259.9 W/m^2
  ratio    16.000000

Files
  results/main.spectra.svg                              five Planck spectra
  results/main.stefan.svg                               the T^4 law, checked
```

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

![The Planck spectra of the five sources on decade axes, each peak marked, with Wien's displacement law as the line the peaks lie on.](../../../../../examples/buchar/physics/07_blackbody/results/main.spectra.svg)

*Figure 1.* The Planck spectra of the five sources on decade axes, each peak marked, with Wien's displacement law as the line the peaks lie on.

![The integral of each sampled spectrum against sigma T^4 on decade axes: a straight line of slope 4.](../../../../../examples/buchar/physics/07_blackbody/results/main.stefan.svg)

*Figure 2.* The integral of each sampled spectrum against sigma T^4 on decade axes: a straight line of slope 4.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
