<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/basic/06_match_and_variants.md","example":"examples/buchar/basic/06_match_and_variants"} -->
# One channel, four kinds of reading

A sensor reports counters, levels, status messages and phasors over one channel.
The program holds each reading in a `variant`, classifies it by its type with
one `match`, and then classifies a day of hourly status codes by their value
with another.

## What it demonstrates

- `variant`, which holds exactly one `int`, `float`, `complex` or `string` at a
  time and knows which.
- `is`, which tests the alternative, and `as`, which exposes it without
  converting it.
- `match` over type patterns, `case type float f:`, binding the value under its
  own type.
- `match` over values with several selectors per arm, `case 0, 1:`, and an
  `else` arm.

## Why the `else` is there

A type `match` over a variant has to list all four alternatives or end with
`else`, so no alternative can be forgotten. A value `match` over an open range
of numbers has no such list to complete. The day's codes include a 5 that no
`case` names, and the `else` arm is what takes it rather than letting it fall
through unclassified.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints and draws nothing. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

A variant with nothing assigned to it holds `int` 0. The phasor's magnitude is
the 3-4-5 triangle, exactly 5. `as float` exposed the level without converting
it, so halving it is ordinary floating-point arithmetic. The day's table checks
itself: 15 + 8 + 1 hours make 24, so every code was taken by exactly one arm.

## Results

The 24 hourly codes are made-up data: quiet overnight, a drift through the
morning, one hour of alarm at noon, and a slow recovery.

<!-- example-figure {"file":"results/main.codes.svg","caption":"Each hour's code coloured by the match arm that took it, with the boundaries between the arms dashed."} -->

<!-- example-figure {"file":"results/main.arms.svg","caption":"How many of the 24 hours each arm took: 15 nominal, 8 watch, 1 alarm."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
