<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/basic/03_machin_pi.md","example":"examples/buchar/basic/03_machin_pi"} -->
# Two ways to compute pi

Two methods sum the same series and stop once a term is smaller than the
accuracy asked of them. For six correct digits the classical method needs two
million terms; Machin's formula needs six. This example measures that
difference with ordinary loops rather than asserting it, and then measures it a
second way: not what an accuracy costs, but how accurate a given number of terms
is.

## What it demonstrates

- `while` loops that stop on an accuracy test.
- A function returning a tuple, unpacked into two names.
- An error budget spent across several terms, so the sum of the parts still
  meets the accuracy asked of the whole.
- A run-time setting read from a file, so one build answers the question for any
  accuracy.

## The mathematics

Both methods sum the arctangent series:

```text
arctan(x) = x - x^3/3 + x^5/5 - x^7/7 + ...

classical   pi = 4 arctan(1)
Machin      pi = 16 arctan(1/5) - 4 arctan(1/239)
```

At `x = 1` consecutive terms shrink like `1/n`, so the error of `n` terms falls
like `1/n` and a tenth of the error costs ten times the terms. Machin's formula
evaluates the same series at two small arguments, where each term is smaller than
the last by `x^2` - a factor of 25 for `arctan(1/5)` and of 57,121 for
`arctan(1/239)`. Each further term of the main series buys about 1.4 digits, the
decimal logarithm of 25.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds one number, the required accuracy. The second argument
names the table to write and the third the prefix the figures are named from.
With no arguments the program uses its compiled-in accuracy, `1e-6`, and writes
no files. The baseline run prints:

<!-- example-console {"file":"results/config_001_baseline.console.txt"} -->

The second table shows `n` times the classical error settling at exactly 1. The
third shows the ratio of consecutive Machin errors approaching `1/25` from
below, until the error reaches two units in the last place of a double and
stops falling.

## Results

<!-- example-figure {"file":"results/config_001_baseline.terms.svg","caption":"The error of n terms for both methods on decade axes: the classical series falls along a line of slope -1, Machin's formula falls off a cliff."} -->

<!-- example-figure {"file":"results/config_001_baseline.machin.svg","caption":"Machin's error alone against the number of terms on a logarithmic axis: a geometric decrease is a straight line, each term dividing the error by about 25."} -->

## Changing the accuracy

The two other settings files ask for three and for eight digits:

| Accuracy | Classical terms | Machin terms |
| --- | --- | --- |
| `1e-3` | 2,000 | 4 |
| `1e-6` | 2,000,000 | 6 |
| `1e-8` | 200,000,000 | 8 |

Three digits instead of six make the classical method a thousand times cheaper,
because its error is `1/n`. They save Machin's formula two terms, because each
of its terms buys a fixed number of digits. That asymmetry is the whole argument
for the formula.

<!-- example-figure {"file":"results/config_003_tight.terms.svg","caption":"The error of n terms for both methods with the required accuracy set to 1e-8."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
