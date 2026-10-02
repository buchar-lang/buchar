<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/physics/03_si_to_cgs.md","example":"examples/buchar/physics/03_si_to_cgs"} -->
# One storage, read in SI and in CGS

A mass and a length are stored in SI and then read in centimetres and grams in
two different ways: one that only changes how they are presented, and one that
changes what they are. The program then reads one SI unit of eight dimensions in
CGS, and the factors that come out - a newton is 1e5 dyne, a joule 1e7 erg - are
ones nobody wrote down. Three rules for three base units imply all of them.

## What it demonstrates

- `basedim CGS = centimeter gram second;`, a second system of base dimensions,
  declared in the program so the whole mechanism is visible in one screen.
- `rules SI -> CGS:`, one rule per base unit of the target system, written in
  terms of the source system's base units. Without a rule for every one of them
  a conversion is refused rather than half-performed.
- `show CGS:` and `rebase CGS:`, and the difference between them.
- Two targets assigned from one tuple: `payload, reach = (1.5 * payload, 1.5 *
  reach);`. The parentheses are what make the right-hand side a tuple; without
  them it is a syntax error.

## `show` reads, `rebase` moves

`show CGS:` changes how a quantity is read. Inside the block the same storage is
presented in centimetres and grams, and on the way out nothing has changed.

`rebase CGS:` changes what the quantity is. Inside the block the storage is the
CGS one, arithmetic happens there, and the result is carried back when the block
ends. The program scales both quantities inside a `rebase`, and the SI values
printed afterwards have moved.

The standard library ships the same pair of systems with rules in both
directions as `physics.units.conv.cgs_si_conv`. A program that starts in CGS
imports it and writes `using CGS:` ... `rebase SI:`.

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

In each row `.basemag` is the magnitude in the base units of the system the
block reads in, so it moves inside `show`; the last column is the quantity
printed as it stands, with its unit spelled in CGS base units there.
`.baseunit` does not move with it - inside a `show` or `rebase` block it still
names the SI base units - which is why the tables print the quantity itself.

5 kg is 5000 g and 3 m is 300 cm. Scaled by 1.5 inside the CGS block they become
7500 g and 450 cm, which is 7.5 kg and 4.5 m on the way out.

The second table is the rules at work on dimensions no rule names. A force is
meter kilogram second^-2, so one newton reads as 100 times 1000 = 1e5 centimeter
gram second^-2, the dyne. An energy carries one more metre, so a joule is 1e7
erg. A pressure carries a metre to the minus one, so a pascal is 1000 / 100 = 10
barye. The time row is 1 because the third rule maps the second onto itself.

## Results

<!-- example-figure {"file":"results/main.factors.svg","caption":"The factor from one SI unit to CGS for eight dimensions on a logarithmic axis, 100^a 1000^b for a dimension carrying meter^a kilogram^b; the heights are the magnitudes read inside show CGS."} -->

The figure on this page is the example program's own result, licensed
CC-BY-4.0; the file states its terms.
