<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/symbolic/09_resistor_networks.md","example":"examples/buchar/symbolic/09_resistor_networks"} -->
# Resistor networks solved by the compiler

Two circuits are written as they are on paper: one equation per resistor, by
Ohm's law, and one per node, by the balance of currents. The compiler solves
both. A Wheatstone bridge with every resistance left a symbol gives its
detector current as a formula, whose numerator is the bridge's balance
condition. An R-2R ladder of 26 unknowns gives 26 exact numbers, which the
executable holds as constants. Both answers are then checked at run time by
arithmetic the compiler did not derive.

## What it demonstrates

- `@solve` over a linear system written as a circuit, not as a matrix: the
  equations in any order, every unknown named once.
- A symbolic answer that states a design rule. `@part` picks the detector
  current out of the seven unknowns, `@factor` and `@coefficient` split it for
  reading, and `@simplify` folds it to an exact 0 at the balance.
- A system of 26 unknowns whose answer initialises a run-time `array`, so the
  executable solves nothing.
- The derived formula called at run time with resistances the compiler never
  saw, and compared with nodal analysis.

## The circuits

```text
          a (u)
        /       \
      r1         r2
      /           \
    b ---- r5 ---- c
      \           /
      r3         r4
        \       /
         ground
```

```text
u --1k--+--1k--+-- ... --1k--+------+
        |      |             |      |
        2k     2k            2k     2k
        |      |             |      |
      ground ground        ground ground
```

The bridge has seven unknowns: the voltages at `b` and `c`, and the current in
each resistor, `i5` flowing from `b` to `c`. The ladder has 26: nine node
voltages, eight series currents, eight shunt currents and the current in the
terminating resistor.

## The numbers to check

```text
bridge   i5 = u (r1 r4 - r2 r3) / -(r5 (r1 + r3)(r2 + r4)
                                     + r1 r2 r3 + r1 r2 r4 + r1 r3 r4 + r2 r3 r4)
         u = 10 V, r1 = 100, r2 = 200, r3 = 300, r5 = 50 Ohm:
         balance at r4 = 600 Ohm;  at r4 = 400 Ohm,  i5 = 1/310 A = 3.2258 mA
ladder   v(k) = u / 2^k, and the source sees 2 kOhm
```

The detector reads zero exactly when `r1 r4 = r2 r3`, whatever `u` and `r5`
are. That is how a bridge measures an unknown resistance with no calibrated
meter: a known resistance is varied until the detector reads zero, and the
unknown follows from the other three.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

The bridge's numerator is the balance condition, and substituting
`r4 = r2 r3 / r1` folds the current to 0 while compiling. The coefficient `a`
is `(r1 + r3)(r2 + r4)`; `@factor` works in one variable, so the program
prints it expanded.

At the balance the derived formula gives exactly 0, because its numerator is an
exact zero in floating point. Nodal analysis reaches the same current through
divisions, and their rounding leaves `1.8e-17` A. Away from the balance the two
methods agree to a few units in the last place.

The ladder is exact: every node voltage is `u / 2^k`, and the stored currents
balance at every node with nothing left over. The ladder couples every node to
its neighbours, so behind the source it is one block of 25 unknowns, which
`@solve` handles because most of its coefficients are zero. The same ladder
with every resistance a symbol is refused with an error while compiling: a
symbolic answer grows with each coupled unknown, and 25 of them exceed the work
`@solve` spends on a formula.

## Results

<!-- example-figure {"file":"results/main.ladder.svg","caption":"The R-2R ladder's nine node voltages, from the compiler's 26-unknown solution, on a logarithmic axis: each one half the one before, on the dashed line u / 2^k."} -->

<!-- example-figure {"file":"results/main.bridge.svg","caption":"The bridge's detector current as r4 sweeps from 300 to 900 Ohm: the derived formula as a curve, nodal analysis at run time as points, crossing zero at the balance r4 = r2 r3 / r1 = 600 Ohm."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
