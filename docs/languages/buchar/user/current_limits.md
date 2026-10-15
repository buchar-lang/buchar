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

## Strings and sorting

Strings compare with `==` and `!=` only; `<` between two strings is refused,
while a `char` is ordered. There is no sort builtin and no member that sorts a
collection, and no case conversion: a program sorts with its own loop and
changes case through `ord` and `chr`.

`int(s)` and `float(s)` stop the program when the string is not one number.
There is no form that reports such text as a status, so a program reading
untrusted text checks it before converting it.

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

## Native providers

The built-in numerical path is always available. Optional native direct-solver
providers are usable only when the corresponding provider library is installed
and loadable by the program.
