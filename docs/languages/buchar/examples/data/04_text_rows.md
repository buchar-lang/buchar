<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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

```buchar
# Reading a text file one row at a time: first a small one with a comment header
# and a blank line in it, the way another tool would have written it, then a
# large one streamed without ever holding it in memory.
#
# Demonstrates: `textreader` and `textwriter`, what a text load tolerates in a
# file it did not write, the sticky `status` checked once after a loop, the
# `open`/`readbytes`/`writebytes` byte door, and the streamed data drawn with
# `io.plot.listplot`.
#
# WHY NOT JUST `loadtxt`. `loadtxt` reads a whole file into a destination in one
# call, and `01_text_table` uses it for exactly that. It also holds the entire
# file in memory while it works - roughly twenty bytes per value as text against
# the eight the parsed double needs - so a file that is large relative to memory
# wants the other shape: one row at a time, a running total, and nothing kept.
# The second half of this file computes the same two numbers both ways, and they
# agree.
#
# WHAT A TEXT READER TOLERATES. A file written by something else is not a file
# written by `savetxt`, and these are the differences that do not matter:
#
#   * a line beginning with `#` is skipped, wherever it is
#   * a blank line is skipped
#   * a run of spaces or tabs is one separator, so aligned columns read correctly
#   * a line may end with a newline or with a carriage return and newline
#
# and the one that does: the separator is part of the contract. A comma-separated
# file read as whitespace-separated does not half-work, it reports `io_format`,
# which the last section shows on purpose.
#
# MANUFACTURING THE FOREIGN FILE. A `#` comment line is not a row, so no writer
# emits one: `savetxt` and `textwriter` write rows, and a `textwriter` that
# wrote `# t E` as a text field would quote it into a row rather than a comment.
# So the comment header below is spelled as the eight bytes it is and written
# through `writebytes`, and the numbers underneath come from `savetxt` by way of
# `readbytes`. That is a fair picture of what the raw byte door is for: reaching
# past the row model to the bytes themselves, for the one line that is not a row.
# The same door reads the finished file back, so what is printed below is the
# file's own bytes and not a reprint of what should be in it.
#
# THE NUMBERS TO CHECK. The large file holds the pairs (k, k^2) for k = 0..1999,
# and both of the streamed statistics have closed forms:
#
#     sum of k^2 for k = 0..n-1 = (n-1) n (2n-1) / 6 = 2664667000
#     mean                      = 2664667000 / 2000  = 1332333.5
#     largest value             = 1999^2              = 3996001
#
# all three exactly representable, so the comparison is an equality and not a
# tolerance.
#
# THE FILES AND THE FIGURES. With no argument the files are written in the
# working directory and removed at the end. Given a prefix - `main.exe
# results/main`, which is how `tests/examples/check_examples.py` runs it - every
# file is named from the prefix, the foreign file is KEPT beside this program,
# and two figures are drawn: its three rows as the reader delivered them, and
# the running total of the streamed pass against the closed form for the sum of
# the first m squares, which it matches row for row.

import io.plot.listplot;
import io.text.format;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# A status as its ordinal and its name, so a table says what the number means.
def status_text(s: io_status) -> string:
    let names: array[string, 9] = ["io_success", "io_not_found",
        "io_permission", "io_exists", "io_closed", "io_invalid", "io_full",
        "io_device", "io_format"];
    return str(ord(s)) + " " + names[ord(s)];
::

# The size of a file in bytes, asked of an open handle.
def bytes_of(path: string) -> int:
    var f: file = open(path, "read");
    let size: int = f.size;
    let shut := f.close();
    return size;
::

# The lines of a file as text, blank ones included, read through the byte door.
def lines_of(path: string) -> list[string]:
    var out: list[string] = list[string]();
    var f: file = open(path, "read");
    var bytes: dynarray[uint8, 1];
    bytes.resize(f.size);
    let took := f.readbytes(ref bytes);
    let shut := f.close();
    var line: string = "";
    for b in bytes:
        let c: int = int(b);
        if c == 10:
            out.append(line);
            line = "";
        else:
            if c != 13:
                line = line + chr(c);
            ::
        ::
    ::
    if line.len > 0:
        out.append(line);
    ::
    return out;
::

# The sum of k^2 for k = 0..m-1, the closed form the running total must equal.
def partial_sum(m: float) -> float:
    return (m - 1.) * m * (2. * m - 1.) / 6.;
::

# Every file this program writes is named from `stem`: nothing at all without an
# argument, the prefix and a dot with one.
var stem: string = "";
if argc() >= 1:
    stem = argv(1) + ".";
::
let staging_file: string = stem + "rows_only.txt";
let foreign_file: string = stem + "foreign.txt";
let series_file: string = stem + "series.csv";

print("Example 04 - a text file read one row at a time");
print(fmt_repeat("=", 72));
print("");

# --- the small foreign file --------------------------------------------------

var readings: matrix[float, 3, 2] = [[0.0, 21.4], [0.5, 23.9], [1.0, 27.6]];
let staged := savetxt(staging_file, readings, "whitespace", 4);

# Read the numbers back as raw bytes. `size` is a property of the handle, and
# resizing the buffer to exactly that means `writebytes` later writes exactly
# those bytes - it writes the whole buffer, not the count that was read.
var source: file = open(staging_file, "read");
let body_bytes: int = source.size;
var body: dynarray[uint8, 1];
body.resize(body_bytes);
let took := source.readbytes(ref body);
let shut := source.close();

# "# t  T", a newline, and a blank line - the header a logging tool would put at
# the top of its output, and something `savetxt` would never write.
var header: dynarray[uint8, 8] = [35, 32, 116, 32, 32, 84, 10, 10];

var destination: file = open(foreign_file, "write");
let wrote_header := destination.writebytes(header);
let wrote_body := destination.writebytes(body);
let finished := destination.close();

# `size` is asked before the close: every call on a closed handle answers
# io_closed and does nothing, and the property stops reporting the file too.
print("A file another tool might have written  (foreign.txt, "
      + str(body_bytes + 8) + " bytes)");
print("  header by writebytes " + status_text(wrote_header)
      + ", rows by writebytes " + status_text(wrote_body));
print("  its bytes, one line each:");
for line in lines_of(foreign_file):
    if line.len > 0:
        print("    | " + line);
    else:
        print("    |");
    ::
::
print("");

# Reading it a row at a time. The comment and the blank line never reach the
# loop; `next` answers whether there was another ROW of numbers.
var foreign: textreader = textreader(foreign_file);
var row: dynarray[float, 2];
var rows_seen: int = 0;
var got_t: vector[float, 3];
var got_temp: vector[float, 3];
print("Streaming it  (textreader; next() answers only for a row of numbers)");
print("  " + fmt_right("row", 5) + fmt_right("t", 8) + fmt_right("T", 8));
print("  " + fmt_repeat("-", 21));
while foreign.next(ref row):
    if rows_seen < 3:
        got_t[rows_seen] = row[0];
        got_temp[rows_seen] = row[1];
    ::
    rows_seen = rows_seen + 1;
    print("  " + fmt_right(str(rows_seen), 5) + fmt_right(fmt_fixed(row[0], 2), 8)
          + fmt_right(fmt_fixed(row[1], 2), 8));
::
print("  " + str(rows_seen) + " rows from a 5-line file - the comment and the "
      + "blank line were skipped");
print("  status after the loop " + status_text(foreign.status)
      + ", at end of file: " + str(foreign.eof));
let closed_foreign := foreign.close();
print("");

# --- the large file, streamed ------------------------------------------------

let count: int = 2000;

var log: textwriter = textwriter(series_file, "csv");
for k in range(count):
    let appended := log.append(k, k * k);
::
let log_rows: int = log.count;
let log_status: io_status = log.status;
let closed_log := log.close();

# The streaming pass. One row of storage, however long the file is - and a
# running total kept every hundredth row, which is what the figure draws.
var stream: textreader = textreader(series_file, "csv");
var one_row: dynarray[float, 2];
var running_total: float = 0.0;
var running_max: float = 0.0;
var streamed: int = 0;
var every_row_matches: bool = true;
let stride: int = 100;
var rows_at: vector[float, count // stride];
var total_at: vector[float, count // stride];
while stream.next(ref one_row):
    running_total = running_total + one_row[1];
    running_max = max(running_max, one_row[1]);
    streamed = streamed + 1;
    every_row_matches = every_row_matches
                        and (running_total == partial_sum(float(streamed)));
    if streamed % stride == 0:
        rows_at[streamed // stride - 1] = float(streamed);
        total_at[streamed // stride - 1] = running_total;
    ::
::
let stream_status: io_status = stream.status;
let stream_rows: int = stream.index;
let stream_eof: bool = stream.eof;
let closed_stream := stream.close();

let exact_sum: float = partial_sum(float(count));
let exact_max: float = float(count - 1)^2;

print("A large file, streamed  (series.csv: k, k^2 for k = 0..1999)");
print("  textwriter wrote " + str(log_rows) + " rows, "
      + str(bytes_of(series_file)) + " bytes, status " + status_text(log_status));
print("  textreader read " + str(stream_rows) + " rows, status "
      + status_text(stream_status) + ", at end: " + str(stream_eof));
print("  " + fmt_left("quantity", 12) + fmt_right("streamed", 16)
      + fmt_right("exact", 16) + fmt_right("equal", 8));
print("  " + fmt_repeat("-", 52));
print("  " + fmt_left("sum", 12) + fmt_right(fmt_fixed(running_total, 0), 16)
      + fmt_right(fmt_fixed(exact_sum, 0), 16)
      + fmt_right(str(running_total == exact_sum), 8));
print("  " + fmt_left("mean", 12)
      + fmt_right(fmt_fixed(running_total / float(count), 1), 16)
      + fmt_right("1332333.5", 16)
      + fmt_right(str(running_total / float(count) == 1332333.5), 8));
print("  " + fmt_left("largest", 12) + fmt_right(fmt_fixed(running_max, 0), 16)
      + fmt_right(fmt_fixed(exact_max, 0), 16)
      + fmt_right(str(running_max == exact_max), 8));
print("  running total equal to (m-1) m (2m-1) / 6 after every row m: "
      + str(every_row_matches));
print("");

# The same two numbers with the whole file in memory, which is what the
# streaming pass is avoiding. At 2000 rows it costs nothing; the point is that
# the answers are identical, so streaming is not an approximation.
var whole: matrix[float, 1, 1];
let loaded := loadtxt(series_file, ref whole, "csv");
var bulk_total: float = 0.0;
var bulk_max: float = 0.0;
for i in range(whole.dimensions(0)):
    bulk_total = bulk_total + whole[i, 1];
    bulk_max = max(bulk_max, whole[i, 1]);
::
print("The same file loaded whole  (loadtxt into matrix[float, 1, 1])");
print("  " + status_text(loaded) + ", shape " + str(whole.dimensions(0))
      + " by " + str(whole.dimensions(1)) + ": "
      + str(8 * whole.dimensions(0) * whole.dimensions(1))
      + " bytes of doubles held, where the");
print("  stream held one row of 16; sum the same as streamed: "
      + str(bulk_total == running_total) + ", largest: "
      + str(bulk_max == running_max));
print("");

# --- the separator is part of the contract -----------------------------------

# The same file, read as if its columns were separated by whitespace. "0,0" is
# not a number, so this is io_format: the file is intact and the reader was told
# the wrong thing about it.
var wrong_separator: textreader = textreader(series_file);
var attempted: dynarray[float, 2];
let any_rows: bool = wrong_separator.next(ref attempted);
print("The separator is part of the contract  (series.csv read as whitespace)");
print("  a row was produced: " + str(any_rows) + ", status "
      + status_text(wrong_separator.status) + " - not an empty file");
let closed_wrong := wrong_separator.close();

let gone_staging := remove(staging_file);
let gone_series := remove(series_file);

if argc() >= 1:
    let base: string = argv(1);

    # The three rows as the reader delivered them.
    var p: plot = plot_new(plot_options(
        width = 720., height = 320.,
        title = "foreign.txt, the rows textreader delivered",
        xlabel = "t", ylabel = "T", xmin = -0.1, xmax = 1.1,
        ymin = 20., ymax = 31.,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, got_t, got_temp,
             curve_style(colour = "#3b6ea5", width = 1.5, marker = 4.),
             "3 rows of 5 lines");
    let s1: canvas_status = plot_write_svg(p, base + ".readings.svg");

    # The running total in units of 1e9, every hundredth row, against the
    # closed form sampled finely.
    let fine: int = 200;
    var mf: vector[float, fine];
    var sf: vector[float, fine];
    for i in range(fine):
        mf[i] = float(count) * float(i) / float(fine - 1);
        sf[i] = partial_sum(mf[i]) / 1.e9;
    ::
    var scaled: vector[float, count // stride];
    for j in range(count // stride):
        scaled[j] = total_at[j] / 1.e9;
    ::
    var q: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "series.csv streamed: running total of the second column",
        xlabel = "rows read m", ylabel = "running total / 1e9",
        xmin = 0., xmax = 2000., ymin = 0., ymax = 3.2,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref q, rows_at, scaled,
             curve_style(colour = "#3b6ea5", width = 1.2, marker = 3.5),
             "streamed, every 100th row");
    plot_add(ref q, mf, sf,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
             "(m-1) m (2m-1) / 6");
    let s2: canvas_status = plot_write_svg(q, base + ".stream.svg");

    print("");
    print("Files");
    print("  " + fmt_left(foreign_file, 54) + "comment, blank, rows");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(base + ".readings.svg", 54) + "the rows read");
        print("  " + fmt_left(base + ".stream.svg", 54) + "the running total");
    else:
        print("  could not write the figures under " + base);
    ::
else:
    let gone_foreign := remove(foreign_file);
::

# Output:
#
#   Example 04 - a text file read one row at a time
#   ========================================================================
#
#   A file another tool might have written  (foreign.txt, 31 bytes)
#     header by writebytes 0 io_success, rows by writebytes 0 io_success
#     its bytes, one line each:
#       | # t  T
#       |
#       | 0 21.4
#       | 0.5 23.9
#       | 1 27.6
#
#   Streaming it  (textreader; next() answers only for a row of numbers)
#       row       t       T
#     ---------------------
#         1    0.00   21.40
#         2    0.50   23.90
#         3    1.00   27.60
#     3 rows from a 5-line file - the comment and the blank line were skipped
#     status after the loop 0 io_success, at end of file: true
#
#   A large file, streamed  (series.csv: k, k^2 for k = 0..1999)
#     textwriter wrote 2000 rows, 23427 bytes, status 0 io_success
#     textreader read 2000 rows, status 0 io_success, at end: true
#     quantity            streamed           exact   equal
#     ----------------------------------------------------
#     sum               2664667000      2664667000    true
#     mean               1332333.5       1332333.5    true
#     largest              3996001         3996001    true
#     running total equal to (m-1) m (2m-1) / 6 after every row m: true
#
#   The same file loaded whole  (loadtxt into matrix[float, 1, 1])
#     0 io_success, shape 2000 by 2: 32000 bytes of doubles held, where the
#     stream held one row of 16; sum the same as streamed: true, largest: true
#
#   The separator is part of the contract  (series.csv read as whitespace)
#     a row was produced: false, status 8 io_format - not an empty file
#
# Three rows found in a five-line file is the tolerance working: the `#` line and
# the blank line never reach the loop, and `next` answers only for a row of
# numbers. Nothing had to be configured for that - it is what a text load does,
# and it is why a file another tool wrote can usually just be read. The lines
# under "its bytes" are the file read back through the byte door, so the comment
# and the blank line are shown as they are on disk, not as they were meant to be.
#
# The streamed sum equals the closed form exactly, and so does the mean, at
# 1332333.5, and so does the running total after every one of the 2000 rows - a
# check made at full width, not on the printed digits. Sum-of-squares to 2000
# stays well inside a double's exact integer range, so an inexact answer here
# would have meant a parsing fault rather than rounding.
#
# The two passes agree on both statistics while using very different amounts of
# memory: the streaming loop holds one two-element row, and `loadtxt` produced a
# 2000-by-2 matrix. At this size the matrix is 32 kilobytes and nobody cares. At
# a hundred million rows the streaming loop is unchanged and the other one does
# not run, and that is the entire reason `textreader` exists beside `loadtxt`.
#
# The last section is the mistake this interface is most likely to produce. A
# comma-separated file read as whitespace-separated yields no rows and latches
# `io_format`, because `0,0` is not a number - it does not silently return one
# column, or the first field, or zero. A reader that had trusted `next`'s `false`
# without asking `status` would have concluded the file was empty.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix every file is named from. Given one, the program keeps
[the foreign file](../../../../../examples/buchar/data/04_text_rows/results/main.foreign.txt)
beside itself and draws two figures; without it, it writes its files in the
working directory and removes them at the end. It prints:

```text
Example 04 - a text file read one row at a time
========================================================================

A file another tool might have written  (foreign.txt, 31 bytes)
  header by writebytes 0 io_success, rows by writebytes 0 io_success
  its bytes, one line each:
    | # t  T
    |
    | 0 21.4
    | 0.5 23.9
    | 1 27.6

Streaming it  (textreader; next() answers only for a row of numbers)
    row       t       T
  ---------------------
      1    0.00   21.40
      2    0.50   23.90
      3    1.00   27.60
  3 rows from a 5-line file - the comment and the blank line were skipped
  status after the loop 0 io_success, at end of file: true

A large file, streamed  (series.csv: k, k^2 for k = 0..1999)
  textwriter wrote 2000 rows, 23427 bytes, status 0 io_success
  textreader read 2000 rows, status 0 io_success, at end: true
  quantity            streamed           exact   equal
  ----------------------------------------------------
  sum               2664667000      2664667000    true
  mean               1332333.5       1332333.5    true
  largest              3996001         3996001    true
  running total equal to (m-1) m (2m-1) / 6 after every row m: true

The same file loaded whole  (loadtxt into matrix[float, 1, 1])
  0 io_success, shape 2000 by 2: 32000 bytes of doubles held, where the
  stream held one row of 16; sum the same as streamed: true, largest: true

The separator is part of the contract  (series.csv read as whitespace)
  a row was produced: false, status 8 io_format - not an empty file

Files
  results/main.foreign.txt                              comment, blank, rows
  results/main.readings.svg                             the rows read
  results/main.stream.svg                               the running total
```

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

![The three rows of the foreign file as the reader delivered them.](../../../../../examples/buchar/data/04_text_rows/results/main.readings.svg)

*Figure 1.* The three rows of the foreign file as the reader delivered them.

![The running total of the streamed pass against the closed form for the sum of the first m squares, which it matches row for row.](../../../../../examples/buchar/data/04_text_rows/results/main.stream.svg)

*Figure 2.* The running total of the streamed pass against the closed form for the sum of the first m squares, which it matches row for row.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
