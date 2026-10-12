<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Current BUCHAR limits

This page answers whether a program can be expressed by the compiler available
today. It states observable limits, not a schedule.

## Views and slicing

`view[T, ...](collection)` selects fixed indices and `..` axes and produces a
borrowed strided view. Rank-one views work as vector operands and destinations.
BUCHAR does not provide general Python-style bracket slices, arbitrary
start/stop/step triplets, or a view that outlives its source. String range
slices create a new string rather than a borrowed view.

## Symbolic solving

`@solve` handles the supported one-variable linear and quadratic forms. It
declines cubic, non-invertible, and unsupported multivariate systems with a
positioned compile-time diagnostic. Symbolic expressions are compile-time
objects; no symbolic engine is linked into the executable.

Structural arguments such as series order, table bounds, replacement binders,
and finite-difference stencil choices must be known while compiling. A runtime
variable cannot decide the size or shape of generated source.

## Functions and modules

Functions may be passed as values inside a program. A function type is not a
portable value across a module boundary, so a public module interface should
export named functions or a task-specific procedure rather than return or
store a function value.

## Finite differences

The supplied finite-difference library covers one or several coupled fields,
one-sided boundaries, and internal interfaces in one spatial dimension. It is
not a general multidimensional mesh framework. Its structural model is fixed
while compiling; numerical controls and coefficients may remain runtime data.

## Text and binary data

Text tables carry numeric scalars and dense numeric collections. Binary `.bud`
data carries the supported recursive value schema, but not borrowed views or
live resource handles. File operations return status values; ignoring a status
is a compile-time error.

## Physical units

Dimension checking does not yet cover every path. `min` and `max` accept
arguments of different dimensions and give the result the first argument's
dimension: `max(a, t)` of 2 meters and 3 seconds prints `3 [meter]`.

Unit and dimension names are global, and the last import wins. A program that
imports the `physics.units.conv.grav_fps_si_conv` bridge, directly or through
another module, sees GravFPS's `kilogram`, `gram`, `minute`, `hour`, `day`,
`length`, `mass`, `time`, `force` and the other shared names even inside
`using SI:`. With that bridge imported, a compound `in` unit is not converted:
`let k: force * time = 10. in newton * second;` in `using SI:` stores 10 pound-force
seconds. A simple `in newton` is refused instead.

`rebase` and `show` convert correctly when a file has one top-level `using`
block. With two, one in the first block converts nothing, and one in the second
also converts the first block's quantities, so a quantity it does not show can
refuse the program with `cannot fully convert`. Inside a `def`, a `rebase` or
`show` in a later `using` block takes the earlier blocks' quantities the same
way.

## Native providers

The built-in numerical path is always available. Optional native direct-solver
providers are usable only when the corresponding provider library is installed
and loadable by the program.
