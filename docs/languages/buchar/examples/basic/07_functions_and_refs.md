<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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

```buchar
# Normalises a vector of samples in place, then applies several different
# transformations to it by passing functions as values.
#
# Demonstrates: the three parameter modes, and a function type.
#
# A plain parameter is an immutable borrow: the callee can read it and cannot
# keep it. `ref` aliases the caller's own storage, and is written at the call
# site as well as the declaration - so a reader scanning the call can see which
# arguments a line may change, without opening the function. `own` gives the
# callee an independent copy to do as it likes with, which is what lets it take
# a literal or a fixed string of a different capacity.
#
# THE FIGURES. Given a prefix as its only argument, the program draws what the
# two halves of it did: the samples before and after `scale_inplace` changed
# them through `ref`, `<prefix>.normalise.svg`; and each function that was
# passed as a value, sampled over [-1, 1] by one routine that takes the
# function as a parameter, with the normalised samples marked on it,
# `<prefix>.functions.svg`. The marked heights on each curve are the terms
# `total_under` added up.

import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# `_into` writes a destination supplied separately; `_inplace` transforms one
# of its own operands. Both spell `ref` on the argument they write.
def scale_inplace(ref values: array[float, 6], factor: float) -> void:
    for index in range(values.dimensions(0)):
        values[index] = values[index] * factor;
    ::
::

def largest_magnitude(values: array[float, 6]) -> float:
    var best: float = 0.0;
    for value in values:
        if abs(value) > best:
            best = abs(value);
        ::
    ::
    return best;
::

# `own` takes a checked copy, so the caller's string is untouched and a value
# of a different capacity - or a literal - is accepted.
def annotate(own label: string[24], count: int) -> string[24]:
    label = label + " (" + str(count) + ")";
    return label;
::

# The six samples on one line, four decimals each.
def row_of(values: array[float, 6]) -> string:
    var text: string = "";
    for value in values:
        text = text + fmt_right(fmt_fixed(value, 4), 9);
    ::
    return text;
::

print("Example 07 - parameter modes, and functions passed as values");
print(fmt_repeat("=", 72));
print("");

var samples: array[float, 6] = [3.0, -8.0, 1.5, 6.0, -2.5, 4.0];
# An array is a value, so this is a copy the scaling below does not touch.
let original: array[float, 6] = samples;

# Normalise by the largest magnitude, so every sample lands in [-1, 1].
let extreme: float = largest_magnitude(samples);
scale_inplace(ref samples, 1.0 / extreme);

print("Normalising in place through ref");
print("  " + fmt_left("before", 11) + row_of(original));
print("  " + fmt_left("after", 11) + row_of(samples));
print("  largest_magnitude borrowed the samples and found "
      + fmt_fixed(extreme, 0) + ";");
print("  scale_inplace(ref samples, 1 / " + fmt_fixed(extreme, 0)
      + ") changed the caller's own array");
print("");

var title: string[12] = "samples";
print("A copy through own");
print("  annotate(title, 6)   " + annotate(title, 6));
print("  title afterwards     " + title
      + "   - the callee changed only its copy");
print("");

# --- functions as values ----------------------------------------------------

type float_fn = def(float) -> float;

def squared(x: float) -> float:
    return x * x;
::

def halved(x: float) -> float:
    return x / 2.0;
::

# The function is a parameter like any other, so one routine covers every
# transformation anyone writes later.
def total_under(values: array[float, 6], f: float_fn) -> float:
    var total: float = 0.0;
    for value in values:
        total = total + f(value);
    ::
    return total;
::

let sum_of_squares: float = total_under(samples, squared);
print("Functions as values");
print("  total_under(samples, squared)   " + fmt_fixed(sum_of_squares, 7));
print("  total_under(samples, halved)    "
      + fmt_fixed(total_under(samples, halved), 7));

# A function value can also be bound to a name and called through it.
let chosen: float_fn = squared;
print("  chosen = squared, chosen(0.5)   " + fmt_fixed(chosen(0.5), 7));

# THE FIGURES, only when a prefix is given.
#
# The same routine samples every curve: it takes the function as a value and
# writes the samples through `ref`, so both lessons of this file meet in it.
def sample_into(f: float_fn, xs: vector[float, 1],
                ref ys: vector[float, 1]) -> void:
    for i in range(xs.dimensions(0)):
        ys[i] = f(xs[i]);
    ::
::

if argc() >= 1:
    let stem: string = argv(1);

    # The samples by index, before and after: the shape is unchanged and the
    # scale is 1/8, which puts the -8 on the -1 guide.
    var ix: vector[float, 6];
    var before: vector[float, 6];
    var after: vector[float, 6];
    for i in range(6):
        ix[i] = float(i);
        before[i] = original[i];
        after[i] = samples[i];
    ::
    var gx: vector[float, 2] = [-0.5, 5.5];
    var gp: vector[float, 2] = [1.0, 1.0];
    var gm: vector[float, 2] = [-1.0, -1.0];
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "scale_inplace(ref samples, 1 / " + fmt_fixed(extreme, 0)
                + "): the caller's array, changed",
        xlabel = "index", ylabel = "sample", xmin = -0.5, xmax = 5.5,
        ymin = -9., ymax = 9., xticks = 6,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, gx, gp,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "the range [-1, 1]");
    plot_add(ref p, gx, gm,
             curve_style(colour = "#999999", width = 1., dash = "3,3"), "");
    plot_add(ref p, ix, before,
             curve_style(colour = "#bbbbbb", width = 1.3, marker = 3.5),
             "before");
    plot_add(ref p, ix, after,
             curve_style(colour = "#3b6ea5", width = 1.3, marker = 3.5),
             "after");
    let s1: canvas_status = plot_write_svg(p, stem + ".normalise.svg");

    # Each function over [-1, 1], finely sampled; the normalised samples are
    # marked on it at (x, f(x)).
    let fine: int = 201;
    var xs: vector[float, fine];
    for i in range(fine):
        xs[i] = -1.0 + 2.0 * float(i) / float(fine - 1);
    ::
    var sq: vector[float, fine];
    var hv: vector[float, fine];
    sample_into(squared, xs, ref sq);
    sample_into(halved, xs, ref hv);
    var sx: vector[float, 6];
    for i in range(6):
        sx[i] = samples[i];
    ::
    var msq: vector[float, 6];
    var mhv: vector[float, 6];
    sample_into(squared, sx, ref msq);
    sample_into(halved, sx, ref mhv);
    var q: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "two functions passed as values, and the samples given to them",
        xlabel = "x", ylabel = "f(x)", xmin = -1.05, xmax = 1.05,
        ymin = -0.6, ymax = 1.7,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref q, xs, sq,
             curve_style(colour = "#3b6ea5", width = 1.5), "squared(x)");
    plot_add(ref q, xs, hv,
             curve_style(colour = "#2e8b57", width = 1.5), "halved(x)");
    plot_add(ref q, sx, msq,
             curve_style(colour = "#3b6ea5", width = 0., marker = 4.5),
             "squared, total " + fmt_fixed(sum_of_squares, 4));
    plot_add(ref q, sx, mhv,
             curve_style(colour = "#2e8b57", width = 0., marker = 4.5),
             "halved, total " + fmt_fixed(total_under(samples, halved), 4));
    let s2: canvas_status = plot_write_svg(q, stem + ".functions.svg");

    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".normalise.svg", 54)
              + "the samples, changed");
        print("  " + fmt_left(stem + ".functions.svg", 54)
              + "each function passed");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 07 - parameter modes, and functions passed as values
#   ========================================================================
#
#   Normalising in place through ref
#     before        3.0000  -8.0000   1.5000   6.0000  -2.5000   4.0000
#     after         0.3750  -1.0000   0.1875   0.7500  -0.3125   0.5000
#     largest_magnitude borrowed the samples and found 8;
#     scale_inplace(ref samples, 1 / 8) changed the caller's own array
#
#   A copy through own
#     annotate(title, 6)   samples (6)
#     title afterwards     samples   - the callee changed only its copy
#
#   Functions as values
#     total_under(samples, squared)   2.0859375
#     total_under(samples, halved)    0.2500000
#     chosen = squared, chosen(0.5)   0.2500000
#
# The largest magnitude among the samples is 8, so dividing by it sends -8 to
# exactly -1 and 3 to 0.375. `annotate` was handed a `string[12]` where it
# declares `own label: string[24]`, and the copy is what makes that accepted -
# and what leaves the caller's `title` unchanged.
#
# The sum of squares checks the normalisation from the other side: it is
# (9 + 64 + 2.25 + 36 + 6.25 + 16) / 64 = 133.5 / 64 = 2.0859375 exactly,
# which is also why seven decimals print it without rounding. The halved total
# is half the plain sum, (3 - 8 + 1.5 + 6 - 2.5 + 4) / 8 / 2 = 4 / 16 = 0.25.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints and draws nothing. It prints:

```text
Example 07 - parameter modes, and functions passed as values
========================================================================

Normalising in place through ref
  before        3.0000  -8.0000   1.5000   6.0000  -2.5000   4.0000
  after         0.3750  -1.0000   0.1875   0.7500  -0.3125   0.5000
  largest_magnitude borrowed the samples and found 8;
  scale_inplace(ref samples, 1 / 8) changed the caller's own array

A copy through own
  annotate(title, 6)   samples (6)
  title afterwards     samples   - the callee changed only its copy

Functions as values
  total_under(samples, squared)   2.0859375
  total_under(samples, halved)    0.2500000
  chosen = squared, chosen(0.5)   0.2500000

Files
  results/main.normalise.svg                            the samples, changed
  results/main.functions.svg                            each function passed
```

The largest magnitude is 8, so dividing by it sends -8 to exactly -1 and 3 to
0.375. The sum of squares checks the normalisation from the other side: it is
133.5 / 64 = 2.0859375 exactly, which is why seven decimals print it without
rounding. The halved total is half the plain sum, 4 / 16 = 0.25.

## Results

![The six samples by index before and after scale_inplace changed them through ref: the same shape at one eighth of the scale, with -8 on the -1 guide.](../../../../../examples/buchar/basic/07_functions_and_refs/results/main.normalise.svg)

*Figure 1.* The six samples by index before and after scale_inplace changed them through ref: the same shape at one eighth of the scale, with -8 on the -1 guide.

![squared and halved over -1 to 1, both sampled by one routine that takes the function as a value, with the normalised samples marked: their heights are the terms total_under added up.](../../../../../examples/buchar/basic/07_functions_and_refs/results/main.functions.svg)

*Figure 2.* squared and halved over -1 to 1, both sampled by one routine that takes the function as a value, with the normalised samples marked: their heights are the terms total_under added up.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
