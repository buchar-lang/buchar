<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/physics/06_rc_circuit.md","example":"examples/buchar/physics/06_rc_circuit"} -->
# Charging a capacitor through a resistor

A capacitor charges through a resistor from a fixed supply, and the program
samples the voltage and the current over five time constants. The circuit is a
textbook one; what the example shows is the dimension algebra of it done by the
compiler - an ohm times a farad is a second - and an exponent that is accepted
because its dimensions cancel.

## What it demonstrates

- Dimensioned quantities computed inside a loop.
- `exp` of `elapsed / tau`: a time over a time, dimensionless, and therefore a
  legal argument as it stands, with no cast.
- A unit the program declares for itself, `unit milliampere = milli * ampere;`,
  which is an ordinary unit from then on.
- Circuit values read at run time from a settings file and given their units
  where they are read: `settings[0] in kilohm`.
- Samples taken at fixed fractions of the time constant rather than at fixed
  seconds, so every run's table reads 0 to 5 time constants whatever R and C are.

## The model, and the checks that matter

```text
V(t) = V0 (1 - exp(-t / RC))
I(t) = (V0 - V(t)) / R
```

An ohm is a volt per ampere and a farad a coulomb per volt, so their product
reduces to a second. `let tau: time = load * store;` checks that reduction.
Divide instead of multiplying, and the annotation refuses the result:

```text
error: type mismatch: cannot initialize 'time' from
'quantity[ampere^-4*kilogram^2*meter^4*second^-7]'
```

An exponent has to be dimensionless. The requirement is on the dimension, not on
the spelling of the type: `elapsed / tau` is still a quantity, one whose
dimensions have cancelled. Pass `elapsed` itself and the call is refused:

```text
error: argument to 'exp' must be dimensionless; quantity [quantity[second]]
is not allowed
```

An exponent with a unit attached means the formula lost its time constant
somewhere, and that is the mistake worth catching.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds R in kilohm, C in microfarad and the supply in volt. The
second argument names the table to write - time, voltage, current and fraction
charged every tenth of a time constant - and the third the prefix the figures
are named from. With no arguments the program uses its compiled-in defaults and
writes no files. The baseline run, 10 kilohm and 100 microfarad on 5 V, prints:

<!-- example-console {"file":"results/config_001_baseline.console.txt"} -->

10 kilohm times 100 microfarad is exactly 1 second, so the `t/tau` and seconds
columns read the same. After one time constant the capacitor is at
1 - 1/e = 63.2% of the supply, after three at 95.0%, after five at 99.3%. The
current falls by the same factor as the voltage gap, from V0 / R = 0.5 mA,
because it is that gap divided by R.

## Results

<!-- example-figure {"file":"results/config_001_baseline.charging.svg","caption":"V(t) for the baseline circuit: the table's samples, computed in quantity arithmetic, as markers against the exact curve in plain floating point, dashed, with the time constants marked."} -->

<!-- example-figure {"file":"results/config_001_baseline.gap.svg","caption":"What is left to charge, (V0 - V) / V0, on a decade axis: a straight line falling one factor of e per time constant."} -->

## Two more circuits

A 22 microfarad capacitor makes the time constant 0.22 s. Every time in the
table shrinks by that factor and nothing else moves: the voltage and percentage
columns depend on `t/tau` alone, which is why the samples are taken at fractions
of it.

47 kilohm and 100 microfarad on a 12 V supply give a time constant of 4.7 s. The
voltages scale by 12/5 and the starting current is 12 V / 47 kilohm = 0.255 mA,
while the fraction charged after each time constant is the same as in every
other run:

<!-- example-figure {"file":"results/config_003_slow_12v.charging.svg","caption":"V(t) for 47 kilohm and 100 microfarad on 12 V: tau = 4.7 s."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
