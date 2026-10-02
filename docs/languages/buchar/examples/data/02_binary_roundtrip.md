<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Typed binary serialization

A whole record - a string, a float, an integer, a flag and a small array - is
saved as one binary file and reloaded into a fresh record, and every field is
compared for exact equality. Every status is checked rather than thrown away.
The program then meets the two failures a reader will actually see, and measures
what binary costs against text.

## What it demonstrates

- `savebin` and `loadbin` over a `record`.
- `io_status` as a value the language requires you to use.
- `io_not_found` against `io_format`, and a destination left untouched by both.
- The types binary carries that text cannot, a `complex` among them.
- A size study of `savebin` against `savetxt`.

## The status is not an exception, and not ignorable

`savebin(path, value)` answers an `io_status`, and writing the call as a bare
statement is a compile error: a write failure cannot pass unnoticed. It is also
not a throw. Nothing unwinds, the program keeps going, and what to do about a
failed write stays where the knowledge is. Bind the status and test it, or bind
it to a name that says you meant to drop it; both appear in the program.

## What binary carries, and what it refuses

[A matrix written as text](01_text_table.md) writes numbers for something else
to read. This writes a value for this program, or another built from the same
declarations, to read back exactly. In exchange for not being readable by a
person it carries a `string`, a `bool`, a `complex`, a nested `record`, a
`list`, an `assoc` - anything whose every part is itself carried.

A borrowed view, a `ref`, a `file` handle, an `expr` and a function value are
refused: a view borrows storage it does not own, and a file handle names
something outside the program, so neither means anything in another process. An
`enum` is refused too, and a record holding one with it, so the grade this
measurement would naturally carry as an enumerator is stored as an `int`. Every
one of those refusals is a compile error naming the type, not a status at run
time.

## The program

```buchar
# One whole record saved and reloaded, field by field, with every status value
# checked rather than thrown away - and what binary costs against text.
#
# Demonstrates: `savebin` and `loadbin` over a `record`, `io_status` as a value
# the language REQUIRES you to use, the difference between `io_format` and
# `io_not_found`, the types binary carries that text cannot, and a size study
# of `savebin` against `savetxt` drawn with `io.plot.listplot`.
#
# THE STATUS IS NOT AN EXCEPTION AND IS NOT IGNORABLE. `savebin(path, value)`
# answers an `io_status`, and writing the call as a bare statement is a compile
# error - the language will not let a write failure pass unnoticed. It is also
# not a throw: nothing unwinds, the program keeps going, and what to do about a
# failed write stays where the knowledge is. Bind it with `let` and test it, or
# bind it to a name that says you meant to drop it. Both appear below.
#
# WHY BINARY AND NOT TEXT. `01_text_table` writes numbers for something else to
# read. This writes a value for THIS program, or another built from the same
# declarations, to read back exactly. In exchange for not being readable by a
# person it carries what text cannot: a `string`, a `bool`, a `complex`, a
# nested `record`, a `list`, an `assoc` - anything whose every part is itself
# carried.
#
# WHAT IS REFUSED, AND WHEN. A `view`, a `ref`, a `file` handle, an `expr` and a
# function value are refused - a view borrows storage it does not own, and a
# file handle names something outside the program, so neither means anything in
# another process. An `enum` is refused too, and a record holding one is refused
# with it, so the `quality` grade this measurement would naturally carry is
# stored as the `int` beside it instead. Every one of those refusals is a
# COMPILE error naming the type, not a status at run time, so this file cannot
# demonstrate one and stay a working example.
#
# THE NUMBERS TO CHECK. Every field compared for exact equality after the round
# trip, including 1/3 and pi, which have no finite decimal form, and a `complex`
# whose two halves must both survive. Binary carries the bits, so the comparison
# is `==` and the expected answer is `true` for all of them.
#
# THE SIZE STUDY. A vector of n samples is saved both ways for n = 0, 10, ...,
# 100, and each file's size is asked of an open handle. A straight line through
# those sizes has two numbers in it: the slope is the cost of one value, the
# intercept the cost of the file's own header.
#
# THE FILES AND THE FIGURES. With no argument the files are written in the
# working directory and removed at the end. Given a prefix - `main.exe
# results/main`, which is how `tests/examples/check_examples.py` runs it - every
# file is named from the prefix, the record, the complex value and the
# 100-sample vector in both forms are KEPT beside this program, and two figures
# are drawn: the file size against n for each format, and the 100 samples as
# saved and as reloaded from the binary file.

import io.plot.listplot;
import io.text.format;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

type measurement = record:
    station: string = "";
    reading: float = 0.0;
    samples: int = 0;
    verified: bool = false;
    grade: int = 0;
    trace: array[float, 3] = [0.0, 0.0, 0.0];
::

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

# One row of the field table: what was saved, what came back, and whether the
# two are the same value - the verdict compares values, not the printed text.
def field_row(name: string, kind: string, saved: string, reloaded: string,
              same: bool) -> void:
    print("  " + fmt_left(name, 10) + fmt_left(kind, 8) + fmt_left(saved, 21)
          + fmt_left(reloaded, 21) + str(same));
::

# A complex number at a fixed shape, both halves in scientific notation.
def complex_text(z: complex) -> string:
    var sign: string = " + ";
    if imag(z) < 0.:
        sign = " - ";
    ::
    return fmt_sci(real(z), 12) + sign + fmt_sci(abs(imag(z)), 12) + " i";
::

# Every file this program writes is named from `stem`: nothing at all without an
# argument, the prefix and a dot with one.
var stem: string = "";
if argc() >= 1:
    stem = argv(1) + ".";
::
let record_file: string = stem + "measurement.bud";
let wave_file: string = stem + "wave.bud";

var taken: measurement;
taken.station = "Jested summit";
taken.reading = 1.0 / 3.0;
taken.samples = 4096;
taken.verified = true;
taken.grade = 1;
taken.trace = [pi, sqrt(2.0), 1.0e-300];

print("Example 02 - a record saved as binary and read back field by field");
print(fmt_repeat("=", 72));
print("");

let written := savebin(record_file, taken);
if written != io_success:
    print("  could not write measurement.bud: " + status_text(written));
::

# The reload. A load writes its destination, so it takes `ref`; a save does not.
var reloaded: measurement;
let read_back := loadbin(record_file, ref reloaded);

print("The round trip  (savebin, then loadbin into a fresh measurement)");
print("  savebin measurement.bud   " + fmt_left(status_text(written), 15)
      + str(bytes_of(record_file)) + " bytes");
print("  loadbin measurement.bud   " + status_text(read_back));
print("");
print("  " + fmt_left("field", 10) + fmt_left("type", 8) + fmt_left("saved", 21)
      + fmt_left("reloaded", 21) + "same");
print("  " + fmt_repeat("-", 64));
field_row("station", "string", taken.station, reloaded.station,
          taken.station == reloaded.station);
field_row("reading", "float", fmt_sci(taken.reading, 12),
          fmt_sci(reloaded.reading, 12), taken.reading == reloaded.reading);
field_row("samples", "int", str(taken.samples), str(reloaded.samples),
          taken.samples == reloaded.samples);
field_row("verified", "bool", str(taken.verified), str(reloaded.verified),
          taken.verified == reloaded.verified);
field_row("grade", "int", str(taken.grade), str(reloaded.grade),
          taken.grade == reloaded.grade);
for k in range(3):
    field_row("trace[" + str(k) + "]", "float", fmt_sci(taken.trace[k], 12),
              fmt_sci(reloaded.trace[k], 12),
              taken.trace[k] == reloaded.trace[k]);
::

var every_field: bool = (taken.station == reloaded.station)
                    and (taken.reading == reloaded.reading)
                    and (taken.samples == reloaded.samples)
                    and (taken.verified == reloaded.verified)
                    and (taken.grade == reloaded.grade)
                    and (taken.trace[0] == reloaded.trace[0])
                    and (taken.trace[1] == reloaded.trace[1])
                    and (taken.trace[2] == reloaded.trace[2]);
print("  every field survived the round trip: " + str(every_field)
      + " - compared as values,");
print("  so the verdict does not rest on the thirteen digits printed");
print("");

# A complex value, which text cannot spell at all, through the same pair of
# calls. Both halves have to survive for the comparison to hold.
var wave: complex = complex(1.0 / 3.0, -sqrt(2.0));
let wrote_wave := savebin(wave_file, wave);
var wave_back: complex;
let read_wave := loadbin(wave_file, ref wave_back);
print("A complex value, which savetxt refuses at compile time");
print("  savebin wave.bud   " + fmt_left(status_text(wrote_wave), 15)
      + str(bytes_of(wave_file)) + " bytes");
print("  loadbin wave.bud   " + status_text(read_wave));
print("  saved     " + complex_text(wave));
print("  reloaded  " + complex_text(wave_back) + "   identical: "
      + str(wave == wave_back));
print("");

# The two failures a reader will actually meet.
var missing: measurement;
let absent := loadbin(stem + "not_here.bud", ref missing);

# The same bytes read into a destination they do not describe. The file is
# intact and it is the DESTINATION that does not fit, so this is io_format.
var mismatched: array[float, 8];
let wrong_shape := loadbin(record_file, ref mismatched);

print("The two failures a reader will actually meet");
print("  " + fmt_left("load", 38) + fmt_left("status", 16) + "destination");
print("  " + fmt_repeat("-", 69));
print("  " + fmt_left("not_here.bud into a measurement", 38)
      + fmt_left(status_text(absent), 16) + "untouched: "
      + str(missing.samples == 0));
print("  " + fmt_left("measurement.bud into array[float, 8]", 38)
      + fmt_left(status_text(wrong_shape), 16) + "untouched: "
      + str(mismatched[0] == 0.0));
print("");

# THE SIZE STUDY. The samples are a decaying oscillation, so no value has a
# short decimal form and the text file pays its full seventeen digits.
let largest_n: int = 100;
var sample: vector[float, largest_n];
for k in range(largest_n):
    sample[k] = exp(-0.03 * float(k)) * cos(0.4 * float(k)) / 3.0;
::
let bin_file: string = stem + "samples.bud";
let txt_file: string = stem + "samples.txt";
var n_of: vector[float, 11];
var bin_size: vector[float, 11];
var txt_size: vector[float, 11];
for j in range(11):
    let n: int = 10 * j;
    var part: vector[float, n];
    for k in range(n):
        part[k] = sample[k];
    ::
    let wb := savebin(bin_file, part);
    let wt := savetxt(txt_file, part);
    n_of[j] = float(n);
    bin_size[j] = float(bytes_of(bin_file));
    txt_size[j] = float(bytes_of(txt_file));
::

# The last pass wrote all 100 samples; read the binary file back and compare.
var sample_back: vector[float, 1];
let read_sample := loadbin(bin_file, ref sample_back);
var sample_diff: float = 0.;
for k in range(largest_n):
    sample_diff = max(sample_diff, abs(sample_back[k] - sample[k]));
::

print("What binary costs against text  (n samples, savebin and savetxt)");
print("  " + fmt_right("n", 6) + fmt_right("binary bytes", 16)
      + fmt_right("text bytes", 14));
print("  " + fmt_repeat("-", 36));
let shown: array[int, 5] = [0, 1, 2, 5, 10];
for j in shown:
    print("  " + fmt_right(str(int(n_of[j])), 6)
          + fmt_right(str(int(bin_size[j])), 16)
          + fmt_right(str(int(txt_size[j])), 14));
::
print("  binary: " + fmt_fixed((bin_size[10] - bin_size[0]) / 100., 2)
      + " bytes per value over a header of " + str(int(bin_size[0]))
      + "; text: " + fmt_fixed((txt_size[10] - txt_size[0]) / 100., 2)
      + " per value");
print("  100 samples reloaded from samples.bud: " + status_text(read_sample)
      + ", largest");
print("  difference " + fmt_sci(sample_diff, 2)
      + " - eight bytes a value is the double itself");
print("");

# Deliberately discarding a status, which is the other legal thing to do with
# one. The name says it was a choice.
let ignored := remove(stem + "not_here.bud");

if argc() >= 1:
    let base: string = argv(1);

    # The file size against n. Both are straight lines; the markers are the
    # eleven measured files.
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "file size of n samples, savebin against savetxt",
        xlabel = "samples n", ylabel = "bytes",
        xmin = 0., xmax = 100., ymin = 0., ymax = 2500.,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, n_of, txt_size,
             curve_style(colour = "#cc6600", width = 1.5, marker = 3.5),
             "savetxt, 17 digits");
    plot_add(ref p, n_of, bin_size,
             curve_style(colour = "#3b6ea5", width = 1.5, marker = 3.5),
             "savebin");
    let s1: canvas_status = plot_write_svg(p, base + ".size.svg");

    # The samples as saved, a line, and as reloaded, a marker at each one.
    var ks: vector[float, largest_n];
    for k in range(largest_n):
        ks[k] = float(k);
    ::
    var q: plot = plot_new(plot_options(
        width = 720., height = 340.,
        title = "the 100 samples, saved and reloaded from samples.bud",
        xlabel = "sample k", ylabel = "value",
        xmin = 0., xmax = 100.,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref q, ks, sample,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
             "saved");
    plot_add(ref q, ks, sample_back,
             curve_style(colour = "#3b6ea5", width = 0., marker = 3.),
             "reloaded");
    let s2: canvas_status = plot_write_svg(q, base + ".samples.svg");

    print("Files");
    print("  " + fmt_left(record_file, 54) + "the measurement");
    print("  " + fmt_left(wave_file, 54) + "the complex value");
    print("  " + fmt_left(bin_file, 54) + "100 samples, binary");
    print("  " + fmt_left(txt_file, 54) + "100 samples, text");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(base + ".size.svg", 54) + "bytes against n");
        print("  " + fmt_left(base + ".samples.svg", 54) + "saved, reloaded");
    else:
        print("  could not write the figures under " + base);
    ::
else:
    let gone_record := remove(record_file);
    let gone_wave := remove(wave_file);
    let gone_bin := remove(bin_file);
    let gone_txt := remove(txt_file);
    print("Tidying up: removed " + status_text(gone_record)
          + ", measurement.bud still there: " + str(exists(record_file)));
::

# Output:
#
#   Example 02 - a record saved as binary and read back field by field
#   ========================================================================
#
#   The round trip  (savebin, then loadbin into a fresh measurement)
#     savebin measurement.bud   0 io_success   264 bytes
#     loadbin measurement.bud   0 io_success
#
#     field     type    saved                reloaded             same
#     ----------------------------------------------------------------
#     station   string  Jested summit        Jested summit        true
#     reading   float   3.333333333333e-01   3.333333333333e-01   true
#     samples   int     4096                 4096                 true
#     verified  bool    true                 true                 true
#     grade     int     1                    1                    true
#     trace[0]  float   3.141592653590e+00   3.141592653590e+00   true
#     trace[1]  float   1.414213562373e+00   1.414213562373e+00   true
#     trace[2]  float   1.000000000000e-300  1.000000000000e-300  true
#     every field survived the round trip: true - compared as values,
#     so the verdict does not rest on the thirteen digits printed
#
#   A complex value, which savetxt refuses at compile time
#     savebin wave.bud   0 io_success   117 bytes
#     loadbin wave.bud   0 io_success
#     saved     3.333333333333e-01 - 1.414213562373e+00 i
#     reloaded  3.333333333333e-01 - 1.414213562373e+00 i   identical: true
#
#   The two failures a reader will actually meet
#     load                                  status          destination
#     ---------------------------------------------------------------------
#     not_here.bud into a measurement       1 io_not_found  untouched: true
#     measurement.bud into array[float, 8]  8 io_format     untouched: true
#
#   What binary costs against text  (n samples, savebin and savetxt)
#          n    binary bytes    text bytes
#     ------------------------------------
#          0             119             0
#         10             199           208
#         20             279           413
#         50             519          1050
#        100             919          2134
#     binary: 8.00 bytes per value over a header of 119; text: 21.34 per value
#     100 samples reloaded from samples.bud: 0 io_success, largest
#     difference 0.00e+00 - eight bytes a value is the double itself
#
#   Tidying up: removed 0 io_success, measurement.bud still there: false
#
# "every field survived the round trip: true" is an exact comparison across six
# field types at once - a heap `string`, a `float` with no finite decimal form,
# an `int`, a `bool`, and all three values of an `array[float, 3]` holding pi,
# sqrt(2) and 1e-300. The printed columns agree to thirteen digits, which is the
# table, not the data; the verdict compares the values themselves.
#
# The two failures are worth telling apart, and the statuses say which is which.
# `io_not_found`: there is no file, so there is nothing to diagnose and the
# destination was never touched. `io_format`: the file was read, it is intact,
# and it does not describe an `array[float, 8]` - the record it holds has a
# string in it. In both cases the program carried on and the destination kept
# what it had, which is the whole reason these are statuses and not exceptions.
#
# The complex value is the clearest argument for binary over text. `savetxt`
# refuses a `complex` at compile time, because there is no agreed text spelling
# for one that another tool would read back the same way. `savebin` carries both
# halves as the bits they are, and the identity holds.
#
# The size study puts numbers on "smaller". A binary file is a fixed header of
# 119 bytes and then exactly eight bytes a value - the double itself, which is
# why the reloaded samples differ by 0.00e+00. The text file has no header and
# pays about 21 bytes a value at seventeen digits, so it is the smaller one only
# below about nine values; at 100 samples it is 2.3 times the size, and the
# ratio tends to 21 / 8, about 2.7, as n grows.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix every file is named from. Given one, the program
keeps the record, the complex value and a 100-sample vector in both formats
beside itself and draws two figures; without it, it writes its files in the
working directory and removes them at the end. It prints:

```text
Example 02 - a record saved as binary and read back field by field
========================================================================

The round trip  (savebin, then loadbin into a fresh measurement)
  savebin measurement.bud   0 io_success   264 bytes
  loadbin measurement.bud   0 io_success

  field     type    saved                reloaded             same
  ----------------------------------------------------------------
  station   string  Jested summit        Jested summit        true
  reading   float   3.333333333333e-01   3.333333333333e-01   true
  samples   int     4096                 4096                 true
  verified  bool    true                 true                 true
  grade     int     1                    1                    true
  trace[0]  float   3.141592653590e+00   3.141592653590e+00   true
  trace[1]  float   1.414213562373e+00   1.414213562373e+00   true
  trace[2]  float   1.000000000000e-300  1.000000000000e-300  true
  every field survived the round trip: true - compared as values,
  so the verdict does not rest on the thirteen digits printed

A complex value, which savetxt refuses at compile time
  savebin wave.bud   0 io_success   117 bytes
  loadbin wave.bud   0 io_success
  saved     3.333333333333e-01 - 1.414213562373e+00 i
  reloaded  3.333333333333e-01 - 1.414213562373e+00 i   identical: true

The two failures a reader will actually meet
  load                                  status          destination
  ---------------------------------------------------------------------
  not_here.bud into a measurement       1 io_not_found  untouched: true
  measurement.bud into array[float, 8]  8 io_format     untouched: true

What binary costs against text  (n samples, savebin and savetxt)
       n    binary bytes    text bytes
  ------------------------------------
       0             119             0
      10             199           208
      20             279           413
      50             519          1050
     100             919          2134
  binary: 8.00 bytes per value over a header of 119; text: 21.34 per value
  100 samples reloaded from samples.bud: 0 io_success, largest
  difference 0.00e+00 - eight bytes a value is the double itself

Files
  results/main.measurement.bud                          the measurement
  results/main.wave.bud                                 the complex value
  results/main.samples.bud                              100 samples, binary
  results/main.samples.txt                              100 samples, text
  results/main.size.svg                                 bytes against n
  results/main.samples.svg                              saved, reloaded
```

The two failures are worth telling apart. `io_not_found`: there is no file, so
there is nothing to diagnose and the destination was never touched.
`io_format`: the file was read, it is intact, and it does not describe an
`array[float, 8]` - the record it holds has a string in it. In both cases the
program carried on and the destination kept what it had.

The complex value is the clearest argument for binary. `savetxt` refuses a
`complex` at compile time, because there is no agreed text spelling another tool
would read back the same way; `savebin` carries both halves as the bits they
are.

## Results

![The file size against the number of samples for savebin and savetxt: binary is a 119-byte header and eight bytes a value, text about 21 bytes a value with no header.](../../../../../examples/buchar/data/02_binary_roundtrip/results/main.size.svg)

*Figure 1.* The file size against the number of samples for savebin and savetxt: binary is a 119-byte header and eight bytes a value, text about 21 bytes a value with no header.

![The 100 samples as saved and as reloaded from the binary file, identical.](../../../../../examples/buchar/data/02_binary_roundtrip/results/main.samples.svg)

*Figure 2.* The 100 samples as saved and as reloaded from the binary file, identical.

A binary file is a fixed header and then exactly eight bytes a value - the double
itself, which is why the reloaded samples differ by nothing. The text file pays
about 21 bytes a value at seventeen digits, so it is the smaller one only below
about nine values; at 100 samples it is 2.3 times the size, and the ratio tends
to 21/8 as n grows.

The kept files are binary `.bud` data, and a
[text copy of the samples](../../../../../examples/buchar/data/02_binary_roundtrip/results/main.samples.txt)
sits beside them for comparison.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
