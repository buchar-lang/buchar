<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Dimensions are checked while compiling

The compiler works out the dimension of every expression, so a quantity can
take its type from what it is computed from, and arithmetic between
quantities of different dimensions is refused before the program runs.

## The program

```buchar
import physics.units.si_units;

unit kilojoule = kilo * joule;

using SI:
    let mass: quantity[kilogram] = 2.;
    let height: quantity[meter] = 10.;
    let g: quantity[meter / second^2] = 9.81;

    # The compiler works out the dimension of every expression.
    let energy := mass * g * height;
    print(energy);
    print(energy.dim);

    # An annotation may name the dimension; joule is the one worked out above.
    let potential: quantity[joule] = mass * g * height;
    print(potential.mag[kilojoule], "kJ");
::
```

It prints:

```text
196.2 [kilogram*meter^2*second^-2]
energy
0.1962 kJ
```

## How it works

- `let energy := mass * g * height;` declares `energy` with the type of its
  value. Mass times acceleration times length is an energy, and `.dim` names
  it: `energy`.
- `quantity[joule]` states that dimension with a unit's name. The value is
  the same, so it initialises `potential` without a conversion.
- `unit kilojoule = kilo * joule;` builds a unit from the prefix `kilo`, which
  the SI module defines, and `.mag[kilojoule]` reads the value in it.

## What the compiler refuses

Adding a length to a time has no meaning, and the program does not compile:

```buchar
import physics.units.si_units;

using SI:
    let distance: quantity[meter] = 100.;
    let duration: quantity[second] = 9.58;
    let nonsense := distance + duration;   # error: cannot add/subtract quantity[meter] and quantity[second]: dimensions must be identical
::
```

The message names both types and the line and column where they meet. No
executable is written, so a program that mixes dimensions never produces a
wrong number.

## Activity

Compute the speed `sqrt(2. * g * height)` of a body that has fallen from
`height`, and declare it with `:=`. Print its `.dim`, then try to add it to
`energy` and read what the compiler says.

## See also

- [Quantities and units](01_quantities.md)
- [Units and dimensions](../../reference/units_and_dimensions.md)
- [Diagnostics and error codes](../../user/diagnostics_and_pitfalls.md) - what
  to do when the compiler refuses a program.
