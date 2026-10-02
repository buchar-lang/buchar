<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/physics/02_dimension_safety.md","example":"examples/buchar/physics/02_dimension_safety"} -->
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

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figure is named from; without it the program
prints its tables and draws nothing. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

Nothing but the body of `mechanical` and the dimensions of its arguments decided
that a newton times a metre per second is kilogram meter^2 second^-3, a watt.
Multiplying by 20 minutes adds a second and makes it a joule:
14.4 kW times 1200 s is 17.28 MJ, or 4.8 kWh.

## Results

<!-- example-figure {"file":"results/main.power.svg","caption":"The power mechanical(f, v) at every speed from 0 to 12 m/s for both forces, read in kilowatt, with the two operating points of the text marked. Every point went through the dimension check."} -->

The figure on this page is the example program's own result, licensed
CC-BY-4.0; the file states its terms.
