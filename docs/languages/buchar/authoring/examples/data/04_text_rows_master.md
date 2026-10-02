<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/data/04_text_rows.md","example":"examples/buchar/data/04_text_rows"} -->
# A text file read one row at a time

Two text files are read one row at a time. The first is small, with a comment
header and a blank line in it, the way another tool would have written it. The
second holds 2000 rows and is streamed without ever being held in memory, and
its statistics are compared with the same file loaded whole and with their
closed forms.

## What it demonstrates

- `textreader` and `textwriter`.
- What a text reader tolerates in a file it did not write.
- The sticky `status`, checked once after a loop.
- The `open`, `readbytes` and `writebytes` byte door, reaching past the row model
  to the bytes themselves.
- The streamed data drawn with `io.plot.listplot`.

## Why not just `loadtxt`

`loadtxt` reads a whole file into a destination in one call, and
[A matrix written as text](01_text_table.md) uses it for exactly that. It also
holds the entire file in memory while it works, so a file that is large relative
to memory wants the other shape: one row at a time, a running total, and nothing
kept.

## What a text reader tolerates

- A line beginning with `#` is skipped, wherever it is.
- A blank line is skipped.
- A run of spaces or tabs is one separator, so aligned columns read correctly.
- A line may end with a newline or with a carriage return and newline.

The separator, though, is part of the contract. A comma-separated file read as
whitespace-separated does not half-work; it reports `io_format`.

No writer emits a comment line - `savetxt` and `textwriter` write rows - so the
program writes the comment header as the bytes it is through `writebytes`. That
is what the byte door is for: the one line that is not a row.

## The numbers to check

The large file holds the pairs `(k, k^2)` for `k = 0..1999`:

```text
sum of k^2 for k = 0..n-1 = (n-1) n (2n-1) / 6 = 2664667000
mean                                             = 1332333.5
largest                   = 1999^2               = 3996001
```

All three are exactly representable, so the comparison is an equality.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix every file is named from. Given one, the program keeps
[the foreign file](../../../../../examples/buchar/data/04_text_rows/results/main.foreign.txt)
beside itself and draws two figures; without it, it writes its files in the
working directory and removes them at the end. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

Three rows from a five-line file is the tolerance working: the `#` line and the
blank line never reach the loop. Nothing had to be configured for that, which is
why a file another tool wrote can usually just be read.

The two passes agree on both statistics while holding very different amounts:
the streaming loop one two-element row, `loadtxt` a 2000-by-2 matrix. At this
size the matrix is 32 kilobytes and nobody cares. At a hundred million rows the
streaming loop is unchanged and the other does not run.

The last section is the mistake this interface is most likely to produce. A
comma-separated file read as whitespace-separated yields no rows and latches
`io_format`, because `0,0` is not a number. A reader that trusted `next`'s
`false` without asking `status` would conclude the file was empty.

## Results

<!-- example-figure {"file":"results/main.readings.svg","caption":"The three rows of the foreign file as the reader delivered them."} -->

<!-- example-figure {"file":"results/main.stream.svg","caption":"The running total of the streamed pass against the closed form for the sum of the first m squares, which it matches row for row."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
