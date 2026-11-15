<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/data/01_text_table.md","example":"examples/buchar/data/01_text_table"} -->
# A matrix written as text and read back exactly

A matrix is written to a text file, read back, and shown to be the same matrix -
the same doubles, not close ones. The program then shows how the type of the
destination decides what a load is allowed to do, and measures how many digits a
text file needs before it is the data rather than a picture of it.

## What it demonstrates

- `savetxt` and `loadtxt`, with the separator and digit-count arguments.
- `io_status` as a value that must be used: ignoring a status is a compile-time
  error.
- `exists` and `remove`, which answer an `io_status` like every other call.
- A study of the digit count drawn with `io.plot.listplot`.

## Why text, and what it carries

A binary file is smaller, faster and carries every type exactly;
[Typed binary serialization](02_binary_roundtrip.md) uses one. Text is for the
other case - a file something else has to read, or a person has to look at. The
cost is that only numbers travel: text tables carry numeric scalars and dense
numeric collections, and a `complex` or a `string` has no text spelling and is
refused at compile time rather than written wrongly.

A float is written at seventeen significant digits by default, which is exactly
the number of decimal digits needed to tell any two doubles apart. So the check
is `==` rather than a tolerance, and the matrix deliberately holds values with no
finite decimal form - 1/3, pi, 2/7 - because 1.5 would round-trip through almost
any format and prove nothing.

## The destination decides

| Destination | What a load does |
| --- | --- |
| `array[float, 3, 4]` | its extents are part of the type, so the file must match them; another shape is `io_format`, and the array is left as it was |
| `matrix[float, 1, 1]` | resized to whatever the file holds - the declared extents are a starting value, not a guarantee |
| `matrix[float]` | the same, starting empty: the type states the rank and no extent |
| `array[float, 12]` | rank one takes the file's values in reading order, whatever its line structure was |

A load that fails leaves an `array` exactly as it found it, so a program that
checks the status has not already lost the data it was holding.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix every file is named from. Given one, the program
keeps the three files worth reading and draws two figures; without it, it writes
its files in the working directory and removes them at the end. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

Status 8 is `io_format`: the file was read and is not a shape this destination
can hold. It is not `io_invalid`, which would mean the call was wrong. One sends
you to look at the file, the other at your code.

The rank-one load is the one that surprises people. `array[float, 12]` accepts
the 3 by 4 file and takes its twelve values in reading order, so its fifth value,
1e-300, is the start of the file's second row.

The kept files are [the 3 by 4 matrix](../../../../../examples/buchar/data/01_text_table/results/main.table.txt)
at seventeen digits, [a comma-separated table](../../../../../examples/buchar/data/01_text_table/results/main.table.csv)
at seventeen, and [the same table at three](../../../../../examples/buchar/data/01_text_table/results/main.short.csv).

## Results

The digit study writes the matrix at every digit count from 1 to 17 and reads it
back.

<!-- example-figure {"file":"results/main.digits.svg","caption":"The largest relative error of the reloaded matrix against the digit count on a decade axis, beside the rounding bound 5 x 10^-d."} -->

<!-- example-figure {"file":"results/main.exact.svg","caption":"How many of the twelve values reload as the same double at each digit count: all twelve only at seventeen."} -->

The error falls a decade per digit and stays under the rounding bound, but it is
not zero at sixteen: two of the twelve values, `sqrt(2)` and 1/7, need all
seventeen. Seventeen is the smallest count that makes the reload exact for every
double, and the last digit costs fifty-five bytes of the file's 196. At three
digits pi comes back as 3.14. Pick the digit count for whoever reads the file,
and leave it alone when the reader is a program.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
