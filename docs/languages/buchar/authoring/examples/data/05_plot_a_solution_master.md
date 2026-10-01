<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/data/05_plot_a_solution.md","example":"examples/buchar/data/05_plot_a_solution"} -->
# Plotting computed data

A damped oscillator, `u(t) = exp(-a t) cos(w t)`, is sampled by the program and
drawn with the plotting library: in a window the program chooses and in one the
library chooses, on a logarithmic axis, and as an SVG drawing, a web page, a PDF,
and a page that reloads itself while a computation runs.

## What it demonstrates

- `io.plot.listplot`: the caller fills two vectors of samples and hands them
  over.
- Plot settings as a record with defaults, constructed with `plot_options(...)`
  naming only the fields that differ, and curve settings likewise with
  `curve_style(...)`.
- An explicit plot range against autoscaling.
- A legend, and epilog graphics placed in data coordinates.
- A logarithmic axis.
- The three documents a plot can be written as, and a page that reloads itself -
  every file named from a prefix given on the command line.

## Why the caller samples

The library has no `plot(f, a, b)`, because a function value does not cross a
module boundary. The program samples the function itself and passes the samples.
That is also how a plot of a computed solution works: the solver produced the
samples, and nobody wants them computed twice.

Construct an options record - `plot_options(...)` - rather than declaring one
with `var o: plot_options;`. The declaration zeroes the storage instead of
applying the defaults, which draws the curves at zero width.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix every file is named from; without it the program
prints what it would draw and writes nothing. It prints the samples the plots
are made of, the window each plot is drawn in, and the slope of the envelope on
the logarithmic axis, which must be `-a / ln 10`:

<!-- example-console {"file":"results/main.console.txt"} -->

## Results

<!-- example-figure {"file":"results/main.damped.svg","caption":"The damped oscillator in a window named in the options, with its envelope and an epilog marker at u(0) = 1."} -->

<!-- example-figure {"file":"results/main.autoscaled.svg","caption":"The same samples with no range given: the window is the data's own, padded."} -->

<!-- example-figure {"file":"results/main.envelope_log.svg","caption":"The envelope on a logarithmic axis: a straight line of slope -a / ln 10."} -->

The first plot is also written as a web page and as a PDF, and a fourth file is
a page that reloads itself every two seconds - for watching a figure that a
running computation keeps rewriting.

<!-- example-figure {"file":"results/main.damped.pdf","caption":"The damped oscillator written as a PDF."} -->

<!-- example-figure {"file":"results/main.live.html","caption":"A page that reloads itself every two seconds."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
