<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/11_units_and_dimensions/01_quantities.md"} -->
# Quantities and units

A physical value in BUCHAR is a quantity, whose type carries its dimension:
a distance is a `quantity[meter]`, and dividing it by a duration gives a
`quantity[meter / second]`.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_11_quantities/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_11_quantities/main.bu"} -->

## How it works

- `import physics.units.si_units;` brings in the SI system and its named
  units - `kilometer`, `minute` and `hour` among them.
- A quantity is declared inside a `using SI:` block. The block names the
  system of units its numbers are measured against, and `::` closes it.
- `12.5 in kilometer` gives the number its unit. The value is stored in the
  system's base unit, so `distance` prints as `12500 [meter]` and `duration`
  as `900 [second]`.
- `distance / duration` is a speed, and it prints in base units,
  `[meter*second^-1]`.
- `unit kilometer_per_hour = kilometer / hour;` declares a unit of your own
  from units that exist. `.mag[kilometer_per_hour]` is the plain number the
  quantity measures in that unit: 12.5 km in 15 minutes is 50 km/h.

## Activity

Add a `quantity[meter]` for the distance of a marathon, 42.195 km, and print
how many hours it takes at the same speed. Divide the distance by the speed,
and read the result with `.mag[hour]`.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_11_quantities_activity/main.bu"} -->

## See also

- [Units and dimensions](../../reference/units_and_dimensions.md) - the
  reference for the type system.
- [Dimensions are checked while compiling](02_dimensions.md)
