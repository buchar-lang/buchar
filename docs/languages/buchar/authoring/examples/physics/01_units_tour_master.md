<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/physics/01_units_tour.md","example":"examples/buchar/physics/01_units_tour"} -->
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

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figure is named from; without it the program
prints its tables and draws nothing. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

The `.dim` column of the derived table is the compiler's. `trip / duration`
reduced to meter per second and `fuel / trip` to kilogram per meter, each
written as base units with exponents because neither has a named dimension of
its own.

## Results

<!-- example-figure {"file":"results/main.magnitudes.svg","caption":"Each quantity's number as written and as stored, side by side on a logarithmic axis: the gap between a pair is the conversion in performed - 1000 for the trip, 60 for the duration, 1/1000 for the fuel."} -->

Reading the same stored value in another system of units is
[03_si_to_cgs](03_si_to_cgs.md).

The figure on this page is the example program's own result, licensed
CC-BY-4.0; the file states its terms.
