<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/basic/07_functions_and_refs.md","example":"examples/buchar/basic/07_functions_and_refs"} -->
# Parameter modes, and functions passed as values

Six samples are normalised in place, so that every one lands in `[-1, 1]`, and
then handed to one routine together with a function that says what to do with
each sample. The program shows the three ways a parameter can receive its
argument, and a function type that lets one routine serve transformations
written later.

## What it demonstrates

| Mode | Declared as | What the callee gets |
| --- | --- | --- |
| plain | `values: array[float, 6]` | an immutable borrow: it can read the argument and cannot keep it |
| `ref` | `ref values: array[float, 6]` | the caller's own storage, which it may change |
| `own` | `own label: string[24]` | an independent copy to do as it likes with |

- `ref` written at the call site as well as in the declaration:
  `scale_inplace(ref samples, 1.0 / extreme)`. A reader scanning a call sees
  which arguments it may change without opening the function.
- `own` accepting a value the declared type would not borrow: `annotate` takes a
  `string[12]` where it declares `string[24]`, because it receives a checked
  copy.
- A function type, `type float_fn = def(float) -> float;`, a `def` name passed
  as a value, and a function value bound to a name and called through it.

## Naming

A function ending in `_inplace` transforms one of its own operands; one ending
in `_into` writes a destination supplied separately. Both spell `ref` on the
argument they write. `sample_into`, which draws the figures, is the second kind,
and it takes a function as a value too, so both halves of the program meet in
it.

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

The largest magnitude is 8, so dividing by it sends -8 to exactly -1 and 3 to
0.375. The sum of squares checks the normalisation from the other side: it is
133.5 / 64 = 2.0859375 exactly, which is why seven decimals print it without
rounding. The halved total is half the plain sum, 4 / 16 = 0.25.

## Results

<!-- example-figure {"file":"results/main.normalise.svg","caption":"The six samples by index before and after scale_inplace changed them through ref: the same shape at one eighth of the scale, with -8 on the -1 guide."} -->

<!-- example-figure {"file":"results/main.functions.svg","caption":"squared and halved over -1 to 1, both sampled by one routine that takes the function as a value, with the normalised samples marked: their heights are the terms total_under added up."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
