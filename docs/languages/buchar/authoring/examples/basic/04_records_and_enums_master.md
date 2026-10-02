<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/basic/04_records_and_enums.md","example":"examples/buchar/basic/04_records_and_enums"} -->
# Readings as records, their quality as an enum

Four instrument readings are built as records, each carrying a label, a
temperature and a quality flag. The program averages the trustworthy ones, then
checks that average from the other side by grouping every reading under its
quality.

## What it demonstrates

- `record` with a default for every field, and the named-argument constructor:
  `measurement(label="inlet", celsius=21.5)`. Omitted fields take their
  defaults, the order of the named ones does not matter, and a misspelled field
  is an error.
- `enum`, whose enumerators are ordered by their position in the declaration, so
  `reading.flag < q_bad` compares positions.
- A `for ... where` loop that leaves a reading out by a condition rather than by
  a sentinel value standing in for "no reading".
- `ord`, which turns an enumerator into an array index, and `succ` and `pred`,
  which step along the declaration order.

## Naming

Types, fields and enumerators are lowercase `snake_case`. Every enumerator
carries a short prefix made from the initials of its enum's name - `q_good` for
`quality` - because enumerators are unqualified constants that share a scope
with everything else.

`succ` and `pred` do not check the ends of the enum, so stepping off either end
is the caller's problem. The per-quality loop stops calling `succ` at the last
enumerator for that reason.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figure is named from; without it the program
prints its tables and draws nothing. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

The average is (21.5 + 48.25 + 19) / 3 = 29.58. The per-quality table reaches
it independently: two good readings averaging 20.25 and one suspect at 48.25
give the same 29.58. Its three rows are the enum's three enumerators in
declaration order, because `ord` was the index.

## Results

There is no bar-chart kind in the plotting library, so each bar is an epilog
panel placed in data coordinates.

<!-- example-figure {"file":"results/main.readings.svg","caption":"The four readings as bars tinted by their quality, with the average of the three that are not bad dashed across them; it misses the vent's bar by about seventy degrees."} -->

The figure on this page is the example program's own result, licensed
CC-BY-4.0; the file states its terms.
