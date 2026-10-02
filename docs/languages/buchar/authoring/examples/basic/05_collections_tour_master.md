<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/basic/05_collections_tour.md","example":"examples/buchar/basic/05_collections_tour"} -->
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

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints and draws nothing. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

The set was written with four values and holds four channels: the repeated 3 is
one key, and 5 was added. `put` answers `true` only when it inserted a new key,
which is how the second call reports that it replaced `inlet` with `intake`.
The filtered loop's index is the element's position in the array, not a count of
the elements kept - 1, 3 and 4.

## Results

<!-- example-figure {"file":"results/main.filter.svg","caption":"The five readings against their index, with the three kept by the strict filter value > 12.0 marked; 12.00 itself is not kept."} -->

<!-- example-figure {"file":"results/main.resize.svg","caption":"The dynamic array after resize(5): the three elements it held before, and the two assigned afterwards."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
