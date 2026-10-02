<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/physics/08_beam_deflection.md","example":"examples/buchar/physics/08_beam_deflection"} -->
# How far a cantilever sags

A bar is fixed in a wall and loaded at its free end. How far does the tip sag,
and what shape does the bar bend into? Four different dimensions meet in the
answer, and the compiler checks that they reduce to a length. One mistake it
cannot catch is shown too, because the mistakes a compiler catches are not the
only ones there are.

## What it demonstrates

- Four dimensions in one expression: a force in newton, a length cubed, an
  elastic modulus in pascal - newton per square metre - and a second moment of
  area in meter^4.
- `quantity[meter^4]`, a unit expression with no name of its own. A quantity
  does not need a named unit to exist; the dimension algebra carries it.
- The beam's load, span, section and material read at run time from a settings
  file and given their units where they are read: `settings[2] in millimeter`.
- The dimension-checked deflection plotted against the same formula in plain
  floating point.

## The model, and the check that matters

```text
tip        delta = F L^3 / (3 E I)
along it   w(x)  = F x^2 (3 L - x) / (6 E I)
section    I     = b h^3 / 12,   h the depth, in the direction of bending
```

Multiplied and divided as written, the newtons cancel and meter^3 /
(meter^-2 meter^4) leaves one metre. No single exponent can be wrong without
the result ceasing to be a length. Write `span^2` for `span^3` and the metres
cancel away entirely:

```text
error: type mismatch: cannot initialize 'meter' from 'dimensionless'
```

The program computes that wrong expression with nothing annotated and prints
its dimension beside the right one, so the metre and the nothing the compiler
told apart are both in its output.

## The trap the compiler cannot see

For a rectangle the second moment is `b h^3 / 12`, and the cube is on the depth
- the dimension in the direction the beam bends. Turn the bar on its side and
the same steel sags further by `(h / b)^2`. The dimensions are identical either
way, so nothing is refused. The program computes both orientations.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds the load in newton, the span in metres, the breadth and
depth in millimetres and the modulus in gigapascal. The second argument names
the table to write - the bent shape at 31 stations, upright and on its side -
and the third the prefix the figures are named from. With no arguments the
program uses its compiled-in defaults and writes no files. The baseline, a
40 by 60 mm steel bar projecting 1.5 m with 800 N on its end, prints:

<!-- example-console {"file":"results/config_001_baseline.console.txt"} -->

The upright bar's second moment is 0.04 times 0.06^3 / 12 = 7.2e-7 m^4, and its
tip sags 6.25 mm. On its side the second moment is 3.2e-7 m^4 and the sag
14.06 mm: a ratio of `(60/40)^2` = 2.25. The derived rows are the dimension
argument done by the compiler, `E I` being a newton metre squared, the flexural
rigidity.

`w / delta` depends on `x / L` alone - 5/16 at half the span, for any load,
section or material - so the bent beam has one shape and the settings only
scale it. Half the tip deflection is reached at about 0.65 L: most of the sag is
made near the wall, where the bending moment is largest.

## Results

<!-- example-figure {"file":"results/config_001_baseline.deflection.svg","caption":"The bent beam upright and on its side: the dimension-checked deflection at 13 stations as markers against the closed form in plain floating point, dashed, with each tip deflection marked."} -->

<!-- example-figure {"file":"results/config_001_baseline.span.svg","caption":"The tip deflection against the span on decade axes: the L^3 law is a line of slope 3."} -->

## Two more beams

The same bar in aluminium, with a modulus of 69 GPa, sags 200 / 69 = 2.90 times
as far everywhere, while the shape along the beam is untouched.

The steel bar at twice the span, 3 m, sags eight times as far, 50 mm - the cube
the compiler would not let a transcription drop:

<!-- example-figure {"file":"results/config_003_long_span.deflection.svg","caption":"The steel bar at a 3 m span: the tip sags 50 mm upright."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
