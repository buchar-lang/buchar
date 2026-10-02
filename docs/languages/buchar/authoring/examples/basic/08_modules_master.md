<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/basic/08_modules.md","example":"examples/buchar/basic/08_modules"} -->
# A program and its own module

Eight measurements are summarised by a module kept in a second file beside the
program. The program uses what the module exports - a mean and a standard
deviation - and nothing else, so the module can change how it computes them
without the program noticing.

## What it demonstrates

- `module stats;` and `import stats;`, which brings the module's exported names
  in unqualified.
- `import stats as summary;`, which puts the same names behind a name of your
  choosing - the spelling to reach for when two modules export the same word.
- Exported and private declarations: every top-level name is exported except one
  beginning with an underscore.
- The standard library as modules too: `io.text.format` lays out the tables and
  `io.plot.listplot` draws the figure.

## Where a module is found

A dotted name is a path: `io.plot.listplot` is `io/plot/listplot.bu`. It is
looked for in the importing file's own directory first, then under each root
the `BUCLE_MODULE_PATH` environment variable names, then in the standard
library. A program and the modules it owns therefore travel together in one
folder.

A module's file name and its `module` name must match, so this one has to be
called `stats.bu`. Its leading underscore has that one meaning: `_sum_of` and
`_sample_count` are private, and writing `_sum_of(readings)` in `main.bu` is a
compile error rather than a name that happens to work.

## The program

The module, `stats.bu`:

<!-- example-source {"file":"stats.bu"} -->

The program that imports it:

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figure is named from; without it the program
prints and draws nothing. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

The eight readings sum to 170.25, so the mean is 21.28125, and the population
standard deviation - over all eight readings, not seven - is
`sqrt(6.554687 / 8)` = 0.905172. The deviation column sums to zero, which is
what a mean is. Both spellings of `stddev` call one module, so they cannot
disagree.

## Results

<!-- example-figure {"file":"results/main.readings.svg","caption":"The eight readings by index, with the mean the module computed and a band one standard deviation either side of it; five readings lie inside the band."} -->

The figure on this page is the example program's own result, licensed
CC-BY-4.0; the file states its terms.
