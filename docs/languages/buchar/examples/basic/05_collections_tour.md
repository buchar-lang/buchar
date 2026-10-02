<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A tour of the five collections

BUCHAR has five collection types, and the choice between them is a choice about
what is fixed. This program performs one meaningful operation on each - filter
an array, grow a dynamic array, serve a queue, deduplicate channels, and rename
an entry in a table - and prints what each operation did.

## What it demonstrates

| Type | What is fixed | Operation shown |
| --- | --- | --- |
| `array` | its extents, when it is declared | a filtered loop with an index |
| `dynarray` | its rank; the extent can change | `resize` |
| `list` | nothing; it grows and shrinks at either end | `append` and `pop` |
| `set` | each key is held once | `add` and `contains` |
| `assoc` | one value per key | `put`, which inserts or replaces |

- `for ... at`, which binds an index alongside the value, and `for ... where`,
  which filters. The two combine: `for value at index in readings where value >
  12.0`.
- Zero-based indices throughout.

## Order is not promised

A `set` and an `assoc` keep no order. Iterating an `assoc` binds the value and
then its key, in an unspecified order, so a program that has to print entries in
order sorts them itself - here by asking for the keys it already knows, one to
three.

No escape is decoded in a BUCHAR string: a backslash keeps a quote from ending a
literal but stays in the string, so a quote to print is named `chr(34)`.

## The program

```buchar
# One meaningful operation on each of the five collection types.
#
# Demonstrates: `array`, `dynarray`, `list`, `set` and `assoc`, plus the two
# loop forms that make them convenient - `for ... at`, which binds an index
# alongside the value, and `for ... where`, which filters.
#
# The choice between them is a choice about what is fixed. An `array` has its
# extents fixed when it is declared; a `dynarray` can be resized; a `list`
# grows and shrinks at either end; a `set` holds each key once; and an `assoc`
# owns one value per key. Indices are zero-based throughout.
#
# THE FIGURES. Given a prefix as its only argument, the program draws the two
# collections that hold numbers against their indices: the array with the
# elements its `where` filter kept, `<prefix>.filter.svg`, and the dynarray
# before and after it grew, `<prefix>.resize.svg`.

import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

print("Example 05 - one operation on each of the five collection types");
print(fmt_repeat("=", 72));
print("");

# --- array: a fixed number of elements, extents known at compile time -------

var readings: array[float, 5] = [12.0, 15.5, 9.25, 15.5, 20.0];

var shown: string = "";
for value in readings:
    shown = shown + fmt_right(fmt_fixed(value, 2), 7);
::
print("array - a fixed number of elements");
print("  " + str(readings.dimensions(0)) + " readings  " + shown);
print("  for value at index in readings where value > 12.0:");
var kept: list[int];
for value at index in readings where value > 12.0:
    print("    index " + str(index) + fmt_right(fmt_fixed(value, 2), 8));
    kept.append(index);
::
print("  12.00 itself is not kept: the filter is a strict > 12.0");
print("");

# --- dynarray: the same subscripting, but the extent can change -------------

var trace: dynarray[float, 3] = [1.0, 2.0, 3.0];
let before: int = trace.dimensions(0);
trace.resize(5);
trace[3] = 4.0;
trace[4] = 5.0;
print("dynarray - the same subscripting, an extent that can change");
print("  resize(5) grew it from " + str(before) + " to "
      + str(trace.dimensions(0)) + " elements; the last is now "
      + fmt_fixed(trace[4], 2));
print("");

# --- list: append, pop, and a length that is not part of the type -----------

var queue: list[int] = [10, 20, 30];
queue.append(40);
let served: int = queue.pop();
print("list - append, pop, and a length that is not part of the type");
print("  [10, 20, 30], append(40), then pop() served " + str(served)
      + " and " + str(queue.len) + " are left");
print("");

# --- set: each key once, in no particular order ------------------------------

var channels: set[int] = [3, 1, 3, 2];
channels.add(5);
print("set - each key once, in no particular order");
print("  [3, 1, 3, 2], then add(5): " + str(channels.len)
      + " channels, contains(3) is " + str(channels.contains(3)));
print("");

# --- assoc: one value per key, written as (key, value) pairs -----------------

# A backslash keeps a quote from ending a string literal, and stays in the
# string, since no escape is decoded; a quote to print is named `chr(34)`.
let quote: char = chr(34);
var names: assoc[int, string] = [(1, "inlet"), (2, "outlet")];
print("assoc - one value per key");
print("  " + fmt_left("put(3, " + quote + "vent" + quote + ")", 18)
      + "inserted " + fmt_left(str(names.put(3, "vent")), 7) + "a new key");
print("  " + fmt_left("put(1, " + quote + "intake" + quote + ")", 18)
      + "inserted " + fmt_left(str(names.put(1, "intake")), 7)
      + "replaced " + quote + "inlet" + quote);
print("  " + str(names.len) + " entries, and key 1 is now " + names[1]);

# Iterating an `assoc` binds the value and then its key. The order is
# unspecified, so anything that has to be ordered is sorted by the program -
# here, by asking for the keys the program already knows.
for key in range(1, 4):
    if names.contains(key):
        print("    channel " + str(key) + "   " + names[key]);
    ::
::

# THE FIGURES, only when a prefix is given. A collection's elements are drawn
# against their indices, with a marker on each because an element exists only
# at its index.
if argc() >= 1:
    let stem: string = argv(1);
    let count: int = readings.dimensions(0);
    var xs: vector[float, count];
    var ys: vector[float, count];
    for value at index in readings:
        xs[index] = float(index);
        ys[index] = value;
    ::
    # The kept elements again, at the indices the filtered loop recorded.
    var kx: vector[float, kept.len];
    var ky: vector[float, kept.len];
    for j in range(kept.len):
        kx[j] = float(kept[j]);
        ky[j] = readings[kept[j]];
    ::
    var tx: vector[float, 2] = [-0.5, 4.5];
    var ty: vector[float, 2] = [12.0, 12.0];
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "for value at index in readings where value > 12.0",
        xlabel = "index", ylabel = "readings[index]",
        xmin = -0.5, xmax = 4.5, ymin = 5., ymax = 30., xticks = 5,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, tx, ty,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "the filter, value > 12.0");
    plot_add(ref p, xs, ys,
             curve_style(colour = "#3b6ea5", width = 1.3, marker = 3.5),
             "every element");
    plot_add(ref p, kx, ky,
             curve_style(colour = "#2e8b57", width = 0., marker = 7.),
             "kept by where");
    let s1: canvas_status = plot_write_svg(p, stem + ".filter.svg");

    # The dynarray after its growth. The elements it held before `resize` and
    # the two it was given afterwards are drawn as two series.
    let grown: int = trace.dimensions(0);
    var ox: vector[float, before];
    var oy: vector[float, before];
    var nx: vector[float, grown - before];
    var ny: vector[float, grown - before];
    for i in range(grown):
        if i < before:
            ox[i] = float(i);
            oy[i] = trace[i];
        else:
            nx[i - before] = float(i);
            ny[i - before] = trace[i];
        ::
    ::
    var q: plot = plot_new(plot_options(
        width = 720., height = 320.,
        title = "trace.resize(5): three elements, then five",
        xlabel = "index", ylabel = "trace[index]",
        xmin = -0.5, xmax = 4.5, ymin = 0., ymax = 8., xticks = 5,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref q, ox, oy,
             curve_style(colour = "#3b6ea5", width = 0., marker = 5.),
             "held before resize");
    plot_add(ref q, nx, ny,
             curve_style(colour = "#cc6600", width = 0., marker = 5.),
             "assigned after resize");
    let s2: canvas_status = plot_write_svg(q, stem + ".resize.svg");

    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".filter.svg", 54)
              + "the array, filtered");
        print("  " + fmt_left(stem + ".resize.svg", 54)
              + "the dynarray, grown");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 05 - one operation on each of the five collection types
#   ========================================================================
#
#   array - a fixed number of elements
#     5 readings    12.00  15.50   9.25  15.50  20.00
#     for value at index in readings where value > 12.0:
#       index 1   15.50
#       index 3   15.50
#       index 4   20.00
#     12.00 itself is not kept: the filter is a strict > 12.0
#
#   dynarray - the same subscripting, an extent that can change
#     resize(5) grew it from 3 to 5 elements; the last is now 5.00
#
#   list - append, pop, and a length that is not part of the type
#     [10, 20, 30], append(40), then pop() served 40 and 3 are left
#
#   set - each key once, in no particular order
#     [3, 1, 3, 2], then add(5): 4 channels, contains(3) is true
#
#   assoc - one value per key
#     put(3, "vent")    inserted true   a new key
#     put(1, "intake")  inserted false  replaced "inlet"
#     3 entries, and key 1 is now intake
#       channel 1   intake
#       channel 2   outlet
#       channel 3   vent
#
# The set was written with four values and holds four channels, because the
# repeated 3 is one key and 5 was added; `put` answers true only when it
# inserted a new key, which is how the second call reports that it replaced
# "inlet" with "intake". The filtered loop kept three of the five readings and
# its index is the one the element has in the array, not a count of the kept
# ones - 1, 3 and 4, as the filter figure marks them.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints and draws nothing. It prints:

```text
Example 05 - one operation on each of the five collection types
========================================================================

array - a fixed number of elements
  5 readings    12.00  15.50   9.25  15.50  20.00
  for value at index in readings where value > 12.0:
    index 1   15.50
    index 3   15.50
    index 4   20.00
  12.00 itself is not kept: the filter is a strict > 12.0

dynarray - the same subscripting, an extent that can change
  resize(5) grew it from 3 to 5 elements; the last is now 5.00

list - append, pop, and a length that is not part of the type
  [10, 20, 30], append(40), then pop() served 40 and 3 are left

set - each key once, in no particular order
  [3, 1, 3, 2], then add(5): 4 channels, contains(3) is true

assoc - one value per key
  put(3, "vent")    inserted true   a new key
  put(1, "intake")  inserted false  replaced "inlet"
  3 entries, and key 1 is now intake
    channel 1   intake
    channel 2   outlet
    channel 3   vent

Files
  results/main.filter.svg                               the array, filtered
  results/main.resize.svg                               the dynarray, grown
```

The set was written with four values and holds four channels: the repeated 3 is
one key, and 5 was added. `put` answers `true` only when it inserted a new key,
which is how the second call reports that it replaced `inlet` with `intake`.
The filtered loop's index is the element's position in the array, not a count of
the elements kept - 1, 3 and 4.

## Results

![The five readings against their index, with the three kept by the strict filter value > 12.0 marked; 12.00 itself is not kept.](../../../../../examples/buchar/basic/05_collections_tour/results/main.filter.svg)

*Figure 1.* The five readings against their index, with the three kept by the strict filter value > 12.0 marked; 12.00 itself is not kept.

![The dynamic array after resize(5): the three elements it held before, and the two assigned afterwards.](../../../../../examples/buchar/basic/05_collections_tour/results/main.resize.svg)

*Figure 2.* The dynamic array after resize(5): the three elements it held before, and the two assigned afterwards.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
