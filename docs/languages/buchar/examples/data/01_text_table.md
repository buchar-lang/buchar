<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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
| `matrix[float]` | resized to whatever the file holds; it starts empty, because the type states the rank and no extent, and a declared extent would only be a starting value, not a guarantee |
| `array[float, 12]` | rank one takes the file's values in reading order, whatever its line structure was |

A load that fails leaves an `array` exactly as it found it, so a program that
checks the status has not already lost the data it was holding.

## The program

```buchar
# A matrix written as text, read back, and shown to be the same matrix - then
# the three ways a destination's own type decides what a load is allowed to do,
# and how many digits a text file needs before it is the data.
#
# Demonstrates: `savetxt`, `loadtxt`, the separator and digit-count arguments,
# `io_status` as a value that must be used, `exists` and `remove`, and a study
# of the digit count drawn with `io.plot.listplot`.
#
# WHY TEXT AT ALL. `savebin` is smaller, faster and carries every type exactly;
# `02_binary_roundtrip` uses it. Text is for the other case - a file something
# else has to read, or that a person has to look at. The cost is that only
# numbers travel: a `complex` or a `string` has no text spelling here and is
# refused at compile time rather than written wrongly.
#
# THE NUMBER TO CHECK, AND WHY IT IS AN EQUALITY. A float is written at
# seventeen significant digits by default, which is exactly the number of
# decimal digits needed to distinguish any two doubles. So a value written and
# read back is the SAME double, not a close one, and the check below is `==`
# rather than a tolerance. The matrix deliberately holds values with no finite
# decimal form - 1/3, pi, 2/7 - because 1.5 would round-trip through almost any
# format and prove nothing.
#
# THE THREE DESTINATIONS. This is the part worth knowing before writing a load:
#
#   array[float, 3, 4]     extents are part of the type, so the file must match
#                          them exactly; a file of another shape is io_format
#                          and the array is left as it was
#   matrix[float]          resized to whatever the file holds - it starts
#                          empty, and a declared extent would only be a
#                          starting value, not a guarantee
#   array[float, 12]       rank 1 takes the file's values in order, whatever
#                          its line structure was
#
# A load that fails leaves an `array` exactly as it found it, so a program that
# checks the status has not already lost the data it was holding.
#
# THE DIGIT STUDY. The same matrix is written at every digit count from 1 to 17
# and read back, and each run records the largest relative error and how many
# of the twelve values came back as the same double. That is the claim about
# seventeen digits measured instead of asserted.
#
# THE FILES AND THE FIGURES. With no argument the files are written in the
# working directory and removed at the end. Given a prefix - `main.exe
# results/main`, which is how the example check runs it - every
# file is named from the prefix, the three worth reading are KEPT so they can be
# looked at beside this program, and two figures are drawn from the digit
# study: the relative error against the digit count on a decade axis, with the
# rounding bound 5 x 10^-d beside it, and the number of values reloaded exactly.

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

# The text of a file, split into its lines or its fields. This reaches past the
# row model to the bytes themselves - `04_text_rows` is about that door - so the
# table below can show what `savetxt` actually wrote rather than a reprint of
# the numbers. `fields` splits at spaces and commas as well as line ends.
def pieces_of(path: string, fields: bool) -> list[string]:
    var out: list[string] = list[string]();
    var f: file = open(path, "read");
    var bytes: dynarray[uint8, ..];
    bytes.resize(f.size);
    let took := f.readbytes(ref bytes);
    let shut := f.close();
    var piece: string = "";
    for b in bytes:
        let c: int = int(b);
        var ends: bool = (c == 10) or (c == 13);
        if fields:
            ends = ends or (c == 32) or (c == 9) or (c == 44);
        ::
        if ends:
            if piece.len > 0:
                out.append(piece);
            ::
            piece = "";
        else:
            piece = piece + chr(c);
        ::
    ::
    if piece.len > 0:
        out.append(piece);
    ::
    return out;
::

# Whether a reloaded 2 by 3 matrix is the other, value for value.
def same_as(a: matrix[float], b: matrix[float]) -> bool:
    var all_same: bool = true;
    for i in range(2):
        for j in range(3):
            all_same = all_same and (a[i, j] == b[i, j]);
        ::
    ::
    return all_same;
::

# Every file this program writes is named from `stem`: nothing at all without an
# argument, the prefix and a dot with one.
var stem: string = "";
if argc() >= 1:
    stem = argv(1) + ".";
::
let table_file: string = stem + "table.txt";

var original: matrix[float, 3, 4] =
    [[1.0 / 3.0, pi, 2.0 / 7.0, -0.1],
     [1.0e-300, 1.0e300, 0.0, -1.0],
     [sqrt(2.0), exp(1.0), 1.0 / 7.0, 1.0e-17]];
let names: array[string, 12] = ["1/3", "pi", "2/7", "-0.1",
                                "1e-300", "1e300", "0", "-1",
                                "sqrt(2)", "e", "1/7", "1e-17"];

print("Example 01 - a matrix written as text and read back exactly");
print(fmt_repeat("=", 72));
print("");

let written := savetxt(table_file, original);
if written != io_success:
    print("  could not write table.txt: " + status_text(written));
::

# The exact destination: same element type, same rank, same extents.
var exact: array[float, 3, 4];
let read_exact := loadtxt(table_file, ref exact);

print("The round trip  (savetxt at 17 digits, loadtxt into array[float, 3, 4])");
print("  savetxt table.txt   " + fmt_left(status_text(written), 16)
      + str(bytes_of(table_file)) + " bytes, 3 lines");
print("  loadtxt table.txt   " + status_text(read_exact));
print("  " + fmt_left("entry", 8) + fmt_left("value", 10)
      + fmt_left("text in the file", 26) + fmt_right("difference", 11)
      + fmt_right("same", 7));
print("  " + fmt_repeat("-", 62));
let text: list[string] = pieces_of(table_file, true);
var identical: int = 0;
var largest: float = 0.;
for i in range(3):
    for j in range(4):
        let same: bool = exact[i, j] == original[i, j];
        if same:
            identical = identical + 1;
        ::
        largest = max(largest, abs(exact[i, j] - original[i, j]));
        print("  " + fmt_left("[" + str(i) + "," + str(j) + "]", 8)
              + fmt_left(names[4 * i + j], 10)
              + fmt_left(text[4 * i + j], 26)
              + fmt_right(fmt_sci(exact[i, j] - original[i, j], 2), 11)
              + fmt_right(str(same), 7));
    ::
::
print("  " + str(identical) + " of 12 identical, largest difference "
      + fmt_sci(largest, 2) + ": the same doubles, not");
print("  close ones - seventeen significant digits tell any two doubles apart");
print("");

# A destination of the wrong shape. The extents of an `array` are part of its
# type, so this is refused - and the array keeps the values it already had.
var wrong: array[float, 4, 3] = [[1., 1., 1.], [1., 1., 1.],
                                 [1., 1., 1.], [1., 1., 1.]];
let read_wrong := loadtxt(table_file, ref wrong);

# A heap destination, which is resized to whatever the file holds. It states
# its rank and no extent, so it starts empty; an extent would say only what it
# starts as, not what it may become.
var grown: matrix[float];
let read_grown := loadtxt(table_file, ref grown);

# A rank-1 destination takes the values in order and forgets the line breaks.
var flattened: array[float, 12];
let read_flat := loadtxt(table_file, ref flattened);

print("The destination's type decides what a load may do");
print("  " + fmt_left("destination", 22) + fmt_left("status", 15)
      + "what happened");
print("  " + fmt_repeat("-", 66));
print("  " + fmt_left("array[float, 4, 3]", 22)
      + fmt_left(status_text(read_wrong), 15) + "refused, still all ones: "
      + str((wrong[0, 0] == 1.0) and (wrong[3, 2] == 1.0)));
print("  " + fmt_left("matrix[float]", 22)
      + fmt_left(status_text(read_grown), 15) + "resized to "
      + str(grown.dimensions(0)) + " by " + str(grown.dimensions(1))
      + ", [2,1] == e: " + str(grown[2, 1] == original[2, 1]));
print("  " + fmt_left("array[float, 12]", 22)
      + fmt_left(status_text(read_flat), 15) + "in file order, [4] == 1e-300: "
      + str(flattened[4] == original[1, 0]));
print("");

# The separator and the digit count, which are what make a file readable by
# something else. Three digits is enough to look at and not enough to reload.
var small: matrix[float, 2, 3] = [[1.0 / 3.0, 2.0 / 3.0, 1.0],
                                  [pi, exp(1.0), sqrt(2.0)]];
let as_csv := savetxt(stem + "table.csv", small, "csv");
let as_tsv := savetxt(stem + "table.tsv", small, "tsv");
let as_short := savetxt(stem + "short.csv", small, "csv", 3);

var from_csv: matrix[float];
let back_csv := loadtxt(stem + "table.csv", ref from_csv, "csv");
var from_tsv: matrix[float];
let back_tsv := loadtxt(stem + "table.tsv", ref from_tsv, "tsv");
var from_short: matrix[float];
let back_short := loadtxt(stem + "short.csv", ref from_short, "csv");

print("Separator and digit count  (1/3, 2/3, 1 over pi, e, sqrt(2))");
print("  table.csv   17 digits, " + str(bytes_of(stem + "table.csv"))
      + " bytes, " + status_text(as_csv) + ", reloads exactly: "
      + str(same_as(from_csv, small)));
for line in pieces_of(stem + "table.csv", false):
    print("    " + line);
::
print("  table.tsv   17 digits, " + str(bytes_of(stem + "table.tsv"))
      + " bytes, " + status_text(as_tsv) + ", reloads exactly: "
      + str(same_as(from_tsv, small)));
print("  short.csv    3 digits, " + str(bytes_of(stem + "short.csv"))
      + " bytes, " + status_text(as_short) + ", reloads exactly: "
      + str(same_as(from_short, small)));
for line in pieces_of(stem + "short.csv", false):
    print("    " + line);
::
print("  pi came back as " + fmt_fixed(from_short[1, 0], 2) + ": an error of "
      + fmt_sci(abs(from_short[1, 0] - small[1, 0]), 2)
      + ", which is exactly pi - 3.14");
print("");

# THE DIGIT STUDY. One scratch file, rewritten at each digit count.
let study_file: string = stem + "digits.txt";
var digit_of: vector[float, 17];
var rel_error: vector[float, 17];
var exact_count: vector[float, 17];
var size_of: vector[float, 17];
for d in range(1, 18):
    let w := savetxt(study_file, original, "whitespace", d);
    var back: matrix[float];
    let r := loadtxt(study_file, ref back);
    var worst: float = 0.;
    var hits: int = 0;
    if (w == io_success) and (r == io_success):
        for i in range(3):
            for j in range(4):
                if back[i, j] == original[i, j]:
                    hits = hits + 1;
                ::
                if original[i, j] != 0.:
                    worst = max(worst, abs(back[i, j] - original[i, j])
                                       / abs(original[i, j]));
                ::
            ::
        ::
    ::
    digit_of[d - 1] = float(d);
    rel_error[d - 1] = worst;
    exact_count[d - 1] = float(hits);
    size_of[d - 1] = float(bytes_of(study_file));
::

print("How many digits a reload needs  (the 3 by 4 matrix at d digits)");
print("  " + fmt_right("digits", 8) + fmt_right("bytes", 8)
      + fmt_right("largest relative error", 25) + fmt_right("exact", 10));
print("  " + fmt_repeat("-", 51));
let shown: array[int, 8] = [1, 3, 6, 9, 12, 15, 16, 17];
for d in shown:
    print("  " + fmt_right(str(d), 8)
          + fmt_right(str(int(size_of[d - 1])), 8)
          + fmt_right(fmt_sci(rel_error[d - 1], 2), 25)
          + fmt_right(str(int(exact_count[d - 1])) + " of 12", 10));
::
print("  (8 of the 17 digit counts) the error falls a decade per digit and is");
print("  zero only at 17; 0, -1, -0.1, 1e-17, 1e300 and 1e-300 reload exactly");
print("  at any d, because their decimal form is short");
print("");

# Tidying up. `remove` has no handle to latch a status on, so it answers one
# that must be used like any other.
let gone_tsv := remove(stem + "table.tsv");
let gone_study := remove(study_file);
print("Tidying up  (remove answers an io_status like every other call)");
print("  remove table.tsv    " + fmt_left(status_text(gone_tsv), 16)
      + "exists afterwards: " + str(exists(stem + "table.tsv")));
print("  remove digits.txt   " + fmt_left(status_text(gone_study), 16)
      + "exists afterwards: " + str(exists(study_file)));

if argc() >= 1:
    let base: string = argv(1);

    # The error on a decade axis. The exact reload at 17 digits has an error of
    # zero, which a log axis cannot show, so it is left out of the curve and
    # marked with a line and a note instead.
    var ds: vector[float, 16];
    var errs: vector[float, 16];
    var bound: vector[float, 16];
    for k in range(16):
        ds[k] = digit_of[k];
        errs[k] = rel_error[k];
        bound[k] = 5. * 10. ^ (-digit_of[k]);
    ::
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "a 3 by 4 matrix through savetxt and loadtxt at d digits",
        xlabel = "significant digits d", ylabel = "largest relative error",
        xmin = 0., xmax = 18., ymin = 1.e-18, ymax = 10., logy = true,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, ds, bound,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "rounding bound 5 x 10^-d");
    plot_add(ref p, ds, errs,
             curve_style(colour = "#3b6ea5", width = 1.5, marker = 3.5),
             "measured, d = 1..16");
    plot_epilog_line(ref p, 17., 1.e-18, 17., 10., "#c0392b", 1.);
    plot_epilog_text(ref p, 15.4, 1.e-17, "d = 17: error 0", "#c0392b", 12.);
    let s1: canvas_status = plot_write_svg(p, base + ".digits.svg");

    # The exact count as bars. There is no bar kind, so each bar is a thick
    # epilog line from zero to its value inside a range set explicitly.
    var q: plot = plot_new(plot_options(
        width = 720., height = 340.,
        title = "values that reload as the same double, of 12",
        xlabel = "significant digits d", ylabel = "values exact",
        xmin = 0., xmax = 18., ymin = 0., ymax = 13.5, legend = false,
        copyright = figure_copyright, licence = figure_licence));
    var all_x: vector[float, 2] = [0., 18.];
    var all_y: vector[float, 2] = [12., 12.];
    plot_add(ref q, all_x, all_y,
             curve_style(colour = "#999999", width = 1., dash = "3,3"), "");
    for k in range(17):
        var colour: string = "#3b6ea5";
        if exact_count[k] == 12.:
            colour = "#2e8b57";
        ::
        plot_epilog_line(ref q, digit_of[k], 0., digit_of[k], exact_count[k],
                         colour, 20.);
    ::
    plot_epilog_text(ref q, 2.2, 12.7, "all twelve", "#666666", 12.);
    let s2: canvas_status = plot_write_svg(q, base + ".exact.svg");

    print("");
    print("Files");
    print("  " + fmt_left(table_file, 54) + "the 3 by 4 matrix");
    print("  " + fmt_left(stem + "table.csv", 54) + "2 by 3, 17 digits");
    print("  " + fmt_left(stem + "short.csv", 54) + "2 by 3, 3 digits");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(base + ".digits.svg", 54) + "error against d");
        print("  " + fmt_left(base + ".exact.svg", 54) + "exact values per d");
    else:
        print("  could not write the figures under " + base);
    ::
else:
    # Without a prefix the files were only ever the demonstration, so they go.
    let gone_table := remove(table_file);
    let gone_csv := remove(stem + "table.csv");
    let gone_short := remove(stem + "short.csv");
::

# Output:
#
#   Example 01 - a matrix written as text and read back exactly
#   ========================================================================
#
#   The round trip  (savetxt at 17 digits, loadtxt into array[float, 3, 4])
#     savetxt table.txt   0 io_success    196 bytes, 3 lines
#     loadtxt table.txt   0 io_success
#     entry   value     text in the file           difference   same
#     --------------------------------------------------------------
#     [0,0]   1/3       0.33333333333333331          0.00e+00   true
#     [0,1]   pi        3.1415926535897931           0.00e+00   true
#     [0,2]   2/7       0.2857142857142857           0.00e+00   true
#     [0,3]   -0.1      -0.10000000000000001         0.00e+00   true
#     [1,0]   1e-300    1e-300                       0.00e+00   true
#     [1,1]   1e300     1.0000000000000001e+300      0.00e+00   true
#     [1,2]   0         0                            0.00e+00   true
#     [1,3]   -1        -1                           0.00e+00   true
#     [2,0]   sqrt(2)   1.4142135623730951           0.00e+00   true
#     [2,1]   e         2.7182818284590451           0.00e+00   true
#     [2,2]   1/7       0.14285714285714285          0.00e+00   true
#     [2,3]   1e-17     1.0000000000000001e-17       0.00e+00   true
#     12 of 12 identical, largest difference 0.00e+00: the same doubles, not
#     close ones - seventeen significant digits tell any two doubles apart
#
#   The destination's type decides what a load may do
#     destination           status         what happened
#     ------------------------------------------------------------------
#     array[float, 4, 3]    8 io_format    refused, still all ones: true
#     matrix[float]         0 io_success   resized to 3 by 4, [2,1] == e: true
#     array[float, 12]      0 io_success   in file order, [4] == 1e-300: true
#
#   Separator and digit count  (1/3, 2/3, 1 over pi, e, sqrt(2))
#     table.csv   17 digits, 99 bytes, 0 io_success, reloads exactly: true
#       0.33333333333333331,0.66666666666666663,1
#       3.1415926535897931,2.7182818284590451,1.4142135623730951
#     table.tsv   17 digits, 99 bytes, 0 io_success, reloads exactly: true
#     short.csv    3 digits, 29 bytes, 0 io_success, reloads exactly: false
#       0.333,0.667,1
#       3.14,2.72,1.41
#     pi came back as 3.14: an error of 1.59e-03, which is exactly pi - 3.14
#
#   How many digits a reload needs  (the 3 by 4 matrix at d digits)
#       digits   bytes   largest relative error     exact
#     ---------------------------------------------------
#            1      48                 3.00e-01   6 of 12
#            3      63                 2.98e-03   6 of 12
#            6      81                 2.52e-06   6 of 12
#            9      99                 1.68e-09   6 of 12
#           12     117                 2.19e-12   6 of 12
#           15     134                 3.45e-15   6 of 12
#           16     141                 3.89e-16  10 of 12
#           17     196                 0.00e+00  12 of 12
#     (8 of the 17 digit counts) the error falls a decade per digit and is
#     zero only at 17; 0, -1, -0.1, 1e-17, 1e300 and 1e-300 reload exactly
#     at any d, because their decimal form is short
#
#   Tidying up  (remove answers an io_status like every other call)
#     remove table.tsv    0 io_success    exists afterwards: false
#     remove digits.txt   0 io_success    exists afterwards: false
#
# "12 of 12 identical, largest difference 0.00e+00" is the line to read. It is an
# exact comparison over values chosen to have no short decimal form, including
# 1e-300 and 1e300 at the two ends of the exponent range and 1e-17 down where the
# last digit is all that is left. The middle column is the file itself, read back
# as bytes: `-0.10000000000000001` is what -0.1 looks like at seventeen digits,
# because the double nearest to -0.1 is not -0.1.
#
# The digit study says why the default is seventeen. The relative error falls a
# decade per digit and stays under the rounding bound 5 x 10^-d, but it is still
# not zero at sixteen: two of the twelve values - here sqrt(2) and 1/7 need
# all seventeen - reload as a neighbouring double. Seventeen is the smallest
# count that makes the reload exact for every double, and a format writing
# sixteen fails it for some values. The same study shows the price: the last
# digit costs fifty-five bytes of the file's 196.
#
# The 3-digit file loses 1.59e-03 on pi, which is exactly pi - 3.14. That is the
# trade in the open: a file at 3 digits is readable by a person and is no longer
# the data. Pick the digit count for whoever reads the file, and leave it alone
# when the reader is a program.
#
# Status 8 is `io_format` - the file was read and is not a shape this destination
# can hold. It is not `io_invalid`, which would mean the CALL was wrong. The
# distinction is worth learning once: io_format sends you to look at the file,
# io_invalid sends you to look at your code.
#
# The rank-1 load is the one that surprises people. `array[float, 12]` accepts the
# 3 by 4 file and takes its twelve values in reading order, because a rank-1
# destination has no opinion about lines. `[4] == 1e-300` is that rule in one
# number: the fifth value in the file is the start of the second row.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix every file is named from. Given one, the program
keeps the three files worth reading and draws two figures; without it, it writes
its files in the working directory and removes them at the end. It prints:

```text
Example 01 - a matrix written as text and read back exactly
========================================================================

The round trip  (savetxt at 17 digits, loadtxt into array[float, 3, 4])
  savetxt table.txt   0 io_success    196 bytes, 3 lines
  loadtxt table.txt   0 io_success
  entry   value     text in the file           difference   same
  --------------------------------------------------------------
  [0,0]   1/3       0.33333333333333331          0.00e+00   true
  [0,1]   pi        3.1415926535897931           0.00e+00   true
  [0,2]   2/7       0.2857142857142857           0.00e+00   true
  [0,3]   -0.1      -0.10000000000000001         0.00e+00   true
  [1,0]   1e-300    1e-300                       0.00e+00   true
  [1,1]   1e300     1.0000000000000001e+300      0.00e+00   true
  [1,2]   0         0                            0.00e+00   true
  [1,3]   -1        -1                           0.00e+00   true
  [2,0]   sqrt(2)   1.4142135623730951           0.00e+00   true
  [2,1]   e         2.7182818284590451           0.00e+00   true
  [2,2]   1/7       0.14285714285714285          0.00e+00   true
  [2,3]   1e-17     1.0000000000000001e-17       0.00e+00   true
  12 of 12 identical, largest difference 0.00e+00: the same doubles, not
  close ones - seventeen significant digits tell any two doubles apart

The destination's type decides what a load may do
  destination           status         what happened
  ------------------------------------------------------------------
  array[float, 4, 3]    8 io_format    refused, still all ones: true
  matrix[float]         0 io_success   resized to 3 by 4, [2,1] == e: true
  array[float, 12]      0 io_success   in file order, [4] == 1e-300: true

Separator and digit count  (1/3, 2/3, 1 over pi, e, sqrt(2))
  table.csv   17 digits, 99 bytes, 0 io_success, reloads exactly: true
    0.33333333333333331,0.66666666666666663,1
    3.1415926535897931,2.7182818284590451,1.4142135623730951
  table.tsv   17 digits, 99 bytes, 0 io_success, reloads exactly: true
  short.csv    3 digits, 29 bytes, 0 io_success, reloads exactly: false
    0.333,0.667,1
    3.14,2.72,1.41
  pi came back as 3.14: an error of 1.59e-03, which is exactly pi - 3.14

How many digits a reload needs  (the 3 by 4 matrix at d digits)
    digits   bytes   largest relative error     exact
  ---------------------------------------------------
         1      48                 3.00e-01   6 of 12
         3      63                 2.98e-03   6 of 12
         6      81                 2.52e-06   6 of 12
         9      99                 1.68e-09   6 of 12
        12     117                 2.19e-12   6 of 12
        15     134                 3.45e-15   6 of 12
        16     141                 3.89e-16  10 of 12
        17     196                 0.00e+00  12 of 12
  (8 of the 17 digit counts) the error falls a decade per digit and is
  zero only at 17; 0, -1, -0.1, 1e-17, 1e300 and 1e-300 reload exactly
  at any d, because their decimal form is short

Tidying up  (remove answers an io_status like every other call)
  remove table.tsv    0 io_success    exists afterwards: false
  remove digits.txt   0 io_success    exists afterwards: false

Files
  results/main.table.txt                                the 3 by 4 matrix
  results/main.table.csv                                2 by 3, 17 digits
  results/main.short.csv                                2 by 3, 3 digits
  results/main.digits.svg                               error against d
  results/main.exact.svg                                exact values per d
```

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

![The largest relative error of the reloaded matrix against the digit count on a decade axis, beside the rounding bound 5 x 10^-d.](../../../../../examples/buchar/data/01_text_table/results/main.digits.svg)

*Figure 1.* The largest relative error of the reloaded matrix against the digit count on a decade axis, beside the rounding bound 5 x 10^-d.

![How many of the twelve values reload as the same double at each digit count: all twelve only at seventeen.](../../../../../examples/buchar/data/01_text_table/results/main.exact.svg)

*Figure 2.* How many of the twelve values reload as the same double at each digit count: all twelve only at seventeen.

The error falls a decade per digit and stays under the rounding bound, but it is
not zero at sixteen: two of the twelve values, `sqrt(2)` and 1/7, need all
seventeen. Seventeen is the smallest count that makes the reload exact for every
double, and the last digit costs fifty-five bytes of the file's 196. At three
digits pi comes back as 3.14. Pick the digit count for whoever reads the file,
and leave it alone when the reader is a program.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
