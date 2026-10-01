<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/physics/04_projectile.md","example":"examples/buchar/physics/04_projectile"} -->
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

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The three arguments are the settings file, the table to write, and the prefix
the figures are named from. With no arguments the program uses its compiled-in
defaults - 20 m/s under standard gravity - and writes no files. The baseline run
prints:

<!-- example-console {"file":"results/config_001_baseline.console.txt"} -->

The longest throw is at 45 degrees, where `sin(2 theta)` is 1 and the range is
exactly `v^2 / g` = 40.79 m. Nothing in the loop knows that; it falls out of the
numbers, with a difference of exactly zero. The range is symmetric about 45
degrees and the apex height is not: a steep throw climbs higher and stays up
longer to land in the same place.

## Results

<!-- example-figure {"file":"results/config_001_baseline.trajectories.svg","caption":"Flight paths at 20 m/s under standard gravity, launched at 15, 30, 45, 60 and 75 degrees."} -->

<!-- example-figure {"file":"results/config_001_baseline.range.svg","caption":"Range against launch angle: the dimension-checked flight_range every 5 degrees as markers, the closed form in plain floating point dashed, and the maximum v^2/g at 45 degrees."} -->

## Two more runs

On the Moon, gravity is 1.62 m/s^2, about a sixth of Earth's. Every range, apex
height and time of flight grows by 9.80665 / 1.62 = 6.05, because all three go
as `1/g`. The same build runs it: gravity is read, not compiled in.

<!-- example-figure {"file":"results/config_002_moon.trajectories.svg","caption":"The same throws on the Moon, g = 1.62 m/s^2."} -->

At twice the launch speed on Earth, range and apex height grow four-fold, to
163.2 m at 45 degrees, while the time of flight only doubles. That factor of four
is the square in `v^2 / g` - the one the compiler does not let a transcription
drop.

<!-- example-figure {"file":"results/config_003_double_speed.range.svg","caption":"Range against launch angle at 40 m/s: four times the baseline range at every angle."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
