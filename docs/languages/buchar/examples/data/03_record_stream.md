<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A trajectory streamed one record at a time

A simulation produces a sequence of states and does not know how long the
sequence will be. Holding every step in memory to save it at the end needs the
memory and loses everything if the run stops. This program appends a trajectory
to a binary file one state at a time, across two separate runs, and reads it
back three ways: straight through, one record by its number, and from a cursor
moved without reading.

## What it demonstrates

- `binwriter` and `binreader`.
- `"append"` reopening a file, with `count` asked of the file rather than
  remembered.
- `next`, `read(index, ref)`, `seek` and `index` for sequential and random
  access.
- The sticky `status`, asked once after a loop rather than at every step.
- The records read back, drawn with `io.plot.listplot`.

## What a record may be

One `array`, `dynarray`, `vector`, `matrix`, `sparsearray` or `sparsematrix`
over a numeric element - not a `record` type, despite the name, and not a
string. The state here is a `vector[float, 3]` holding the time and the two
components of the state.

`binwriter(path, prototype)` takes a value only to fix what a record of this
file looks like. It is not appended: `count` is 0 until the first `append`.

## The model, and the numbers to check

```text
x'' = -x,   x(0) = 1,  v(0) = 0
x(t) = cos(t),   v(t) = -sin(t),   E = x^2 + v^2 = 1
```

Record k holds `cos(k dt)` and `-sin(k dt)`, so it can be checked against the
library functions at any index without replaying the run. The closed form
conserves the energy exactly, so any deviation from 1 over the records measures
only floating-point rounding.

## The program

```buchar
# A trajectory written one state at a time across two separate runs, then read
# back three ways: straight through, one record by its number, and from a cursor
# moved without reading.
#
# Demonstrates: `binwriter` and `binreader`, `"append"` reopening a file,
# `count`, `next`, `read(index, ref)`, `seek`, `index`, the sticky `status`
# that is asked once after a loop rather than at every step, and the records
# read back drawn with `io.plot.listplot`.
#
# WHAT THIS IS FOR. `savebin` writes one whole value; a simulation produces a
# sequence of them and does not know how long the sequence will be. Holding
# every step in memory to save it at the end needs the memory and loses
# everything if the run stops. `binwriter` appends one record at a time, so the
# file grows as the run does and a run that is killed leaves a file holding
# every complete record it had written.
#
# WHAT A RECORD MAY BE. One `array`, `dynarray`, `vector`, `matrix`,
# `sparsearray` or `sparsematrix` over a numeric element - not a `record` type,
# despite the name, and not a string. The state below is a
# `vector[float, 3]` holding the time and the two components of the state.
#
# THE PROTOTYPE IS NOT WRITTEN. `binwriter(path, prototype)` takes a value only
# to fix what a record of this file looks like. It is not appended: `count` is 0
# until the first `append`, which is worth knowing before you wonder where the
# extra record came from.
#
# THE PHYSICS, AND THE NUMBERS TO CHECK. Simple harmonic motion, x'' = -x, whose
# exact solution from x(0) = 1, v(0) = 0 is
#
#     x(t) = cos(t)      v(t) = -sin(t)
#
# so record k holds cos(k dt) and -sin(k dt) and can be checked against the
# library `cos` and `sin` at any index without replaying the run. The energy
#
#     E = x^2 + v^2 = 1
#
# is conserved exactly by the closed form, so the largest deviation from 1 over
# all 100 records measures only floating-point rounding - and it comes out at a
# few units in the last place, which is what says the file holds what was
# written rather than something near it.
#
# THE FILE AND THE FIGURES. With no argument the file is written in the working
# directory and removed at the end. Given a prefix - `main.exe results/main`,
# which is how `tests/examples/check_examples.py` runs it - the file is named
# from the prefix and KEPT beside this program, and two figures are drawn from
# the records as they were read back: x and v over the record index against the
# closed form, with the record where the second run began and the record read
# directly both marked; and the energy deviation of every record, in units of
# 2^-52, which is where rounding lives.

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

# One labelled line of a section: a name in a column, then what it says.
def item(name: string, value: string) -> void:
    print("  " + fmt_left(name, 32) + value);
::

# The file is named from `stem`: nothing at all without an argument, the prefix
# and a dot with one.
var stem: string = "";
if argc() >= 1:
    stem = argv(1) + ".";
::
let stream_file: string = stem + "trajectory.bud";

let steps_per_run: int = 50;
let dt: float = 0.05;

var state: vector[float, 3] = [0.0, 1.0, 0.0];

print("Example 03 - a trajectory streamed to a file one record at a time");
print(fmt_repeat("=", 72));
print("");
print("The model  (x'' = -x from x(0) = 1, v(0) = 0, one record per step)");
print("  record k = [t, x, v] at t = k dt, dt = " + fmt_fixed(dt, 2)
      + ";  exact x = cos(t), v = -sin(t)");
print("  energy x^2 + v^2 = 1 exactly, so any deviation from 1 is rounding");
print("");

# THE FIRST RUN. "write" is the default and truncates, so this starts the file.
var out: binwriter = binwriter(stream_file, state);
print("Writing, in two runs");
item("binwriter(), before appending", "count " + str(out.count)
     + " - the prototype is not a record");

for k in range(steps_per_run):
    let t: float = float(k) * dt;
    state[0] = t;
    state[1] = cos(t);
    state[2] = -sin(t);
    let appended := out.append(state);
::
if out.status != io_success:
    print("  the first run's output is incomplete: " + status_text(out.status));
::
let first_count: int = out.count;
let first_status: io_status = out.status;
let closed_first := out.close();
item("first run, 50 appends", "count " + str(first_count) + ", status "
     + status_text(first_status) + ", close " + str(ord(closed_first)));
let first_size: int = bytes_of(stream_file);

# THE SECOND RUN. "append" reopens and continues. It does not create: a path
# that is not there answers io_not_found rather than starting a new file, which
# is what makes it safe to use for continuing a run that may not have happened.
var more: binwriter = binwriter(stream_file, state, "append");
item("reopened in append mode", "count " + str(more.count)
     + " - asked of the file, not remembered");

for k in range(steps_per_run):
    let t: float = float(k + steps_per_run) * dt;
    state[0] = t;
    state[1] = cos(t);
    state[2] = -sin(t);
    let appended := more.append(state);
::
let second_count: int = more.count;
let second_status: io_status = more.status;
let closed_second := more.close();
item("second run, 50 appends", "count " + str(second_count) + ", status "
     + status_text(second_status) + ", close " + str(ord(closed_second)));
# Two sizes measured 50 records apart give the cost of one record, and what is
# left over is the file's own header.
let final_size: int = bytes_of(stream_file);
let per_record: int = (final_size - first_size) // steps_per_run;
item("file size", str(final_size) + " bytes = "
     + str(first_size - steps_per_run * per_record) + " + "
     + str(second_count) + " x " + str(per_record) + " (24 of them data)");
print("");

# READING IT BACK. A reader needs no prototype - the file carries its own record
# type - and `count` is known before a single record is read, so the storage
# the figures need can be sized before the loop.
var reader: binreader = binreader(stream_file);
let total: int = reader.count;
var t_read: vector[float, total];
var x_read: vector[float, total];
var v_read: vector[float, total];
var ulps: vector[float, total];

# Straight through. `next` answers whether there was another record, so the loop
# ends by itself and nothing has to be counted in advance.
var frame: vector[float, 3];
var seen: int = 0;
var worst_energy: float = 0.;
var worst_position: float = 0.;
var worst_velocity: float = 0.;
let ulp: float = 2. ^ (-52.);
while reader.next(ref frame):
    let energy: float = frame[1] * frame[1] + frame[2] * frame[2];
    worst_energy = max(worst_energy, abs(energy - 1.0));
    worst_position = max(worst_position, abs(frame[1] - cos(frame[0])));
    worst_velocity = max(worst_velocity, abs(frame[2] + sin(frame[0])));
    if seen < total:
        t_read[seen] = frame[0];
        x_read[seen] = frame[1];
        v_read[seen] = frame[2];
        ulps[seen] = (energy - 1.0) / ulp;
    ::
    seen = seen + 1;
::

print("Reading straight through  (binreader, then next() until it says false)");
print("  " + fmt_right("record", 8) + fmt_right("t", 8) + fmt_right("x", 15)
      + fmt_right("v", 15) + fmt_right("x^2+v^2-1", 13));
print("  " + fmt_repeat("-", 59));
for k in range(total):
    if (k < 3) or (k >= total - 3):
        print("  " + fmt_right(str(k), 8) + fmt_right(fmt_fixed(t_read[k], 2), 8)
              + fmt_right(fmt_fixed(x_read[k], 10), 15)
              + fmt_right(fmt_fixed(v_read[k], 10), 15)
              + fmt_right(fmt_sci(ulps[k] * ulp, 2), 13));
    ::
    if k == 3:
        print("  " + fmt_right("...", 8));
    ::
::
print("  (the first three and the last three of " + str(total) + " records)");
item("records read", str(seen) + " of " + str(total)
     + ", then status " + status_text(reader.status));
item("largest |x - cos(t)|", fmt_sci(worst_position, 2)
     + " - the file holds the bits written");
item("largest |v + sin(t)|", fmt_sci(worst_velocity, 2));
item("largest |x^2 + v^2 - 1|", fmt_sci(worst_energy, 2)
     + " - 2^-52, one unit in the last place");
print("");

# ONE RECORD BY ITS NUMBER. This is what the format buys over a text log: record
# 73 is reached directly, without reading the 73 before it.
let wanted: int = 73;
let got := reader.read(wanted, ref frame);
let expected_time: float = float(wanted) * dt;
print("One record by its number  (read(73) reaches it without reading 0..72)");
item("read(73, ref frame)", status_text(got) + ", t = "
     + fmt_fixed(frame[0], 2) + " = 73 x 0.05");
item("x from the file, and cos(t)", fmt_right(fmt_fixed(frame[1], 12), 15)
     + fmt_right(fmt_fixed(cos(expected_time), 12), 17));
item("v from the file, and -sin(t)", fmt_right(fmt_fixed(frame[2], 12), 15)
     + fmt_right(fmt_fixed(-sin(expected_time), 12), 17));
item("agreement", fmt_sci(abs(frame[1] - cos(expected_time))
                          + abs(frame[2] + sin(expected_time)), 2));
item("the cursor afterwards", "record " + str(reader.index)
     + ", just after the one read");
print("");

# SEEK moves the cursor without reading, so the next `next` starts there.
let sought := reader.seek(0);
let another: bool = reader.next(ref frame);
print("Moving the cursor, and asking past the end");
item("seek(0), then next()", status_text(sought) + ", another record: "
     + str(another) + ", t = " + fmt_fixed(frame[0], 2));

# PAST THE END is io_invalid, not io_format: the file is intact and the code
# asked for a record that was never there.
let past := reader.read(reader.count, ref frame);
item("read(" + str(reader.count) + ") of " + str(reader.count) + " records",
     status_text(past) + " - a code error, not a file one");
let closed_reader := reader.close();
item("close the reader", status_text(closed_reader));

if argc() >= 1:
    let base: string = argv(1);

    # The closed form on a fine grid of the same record index, so the dashed
    # curves pass through the markers where the file agrees with them.
    let fine: int = 200;
    var kf: vector[float, fine];
    var xf: vector[float, fine];
    var vf: vector[float, fine];
    for i in range(fine):
        kf[i] = float(total - 1) * float(i) / float(fine - 1);
        xf[i] = cos(kf[i] * dt);
        vf[i] = -sin(kf[i] * dt);
    ::
    var ks: vector[float, total];
    for k in range(total):
        ks[k] = float(k);
    ::
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "x'' = -x, the records as read back from trajectory.bud",
        xlabel = "record k  (t = 0.05 k)", ylabel = "x, v",
        xmin = 0., xmax = 100., ymin = -1.25, ymax = 1.9,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, ks, x_read,
             curve_style(colour = "#3b6ea5", width = 1.2, marker = 3.),
             "x, from the file");
    plot_add(ref p, ks, v_read,
             curve_style(colour = "#2e8b57", width = 1.2, marker = 3.),
             "v, from the file");
    plot_add(ref p, kf, xf,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
             "cos(t), -sin(t)");
    plot_add(ref p, kf, vf,
             curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"), "");
    plot_epilog_line(ref p, 49.5, -1.25, 49.5, 1.2, "#999999", 1.);
    plot_epilog_text(ref p, 25., 1.3, "first run", "#666666", 12.);
    plot_epilog_text(ref p, 62., 1.3, "second run, appended", "#666666", 12.);
    plot_epilog_point(ref p, 73., x_read[73], 6., "#cc6600");
    plot_epilog_text(ref p, 73., x_read[73] - 0.26, "read(73)", "#cc6600",
                     12.);
    let s1: canvas_status = plot_write_svg(p, base + ".fields.svg");

    var q: plot = plot_new(plot_options(
        width = 720., height = 320.,
        title = "energy deviation of every record",
        xlabel = "record k", ylabel = "(x^2 + v^2 - 1) / 2^-52",
        xmin = 0., xmax = 100., ymin = -2.5, ymax = 2.5, legend = false,
        copyright = figure_copyright, licence = figure_licence));
    plot_epilog_line(ref q, 0., 0., 100., 0., "#999999", 1.);
    plot_add(ref q, ks, ulps,
             curve_style(colour = "#3b6ea5", width = 0., marker = 3.), "");
    let s2: canvas_status = plot_write_svg(q, base + ".energy.svg");

    print("");
    print("Files");
    print("  " + fmt_left(stream_file, 54) + str(total) + " records");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(base + ".fields.svg", 54) + "x, v against k");
        print("  " + fmt_left(base + ".energy.svg", 54) + "energy, in ulps");
    else:
        print("  could not write the figures under " + base);
    ::
else:
    let removed := remove(stream_file);
    item("remove trajectory.bud", status_text(removed));
::

# Output:
#
#   Example 03 - a trajectory streamed to a file one record at a time
#   ========================================================================
#
#   The model  (x'' = -x from x(0) = 1, v(0) = 0, one record per step)
#     record k = [t, x, v] at t = k dt, dt = 0.05;  exact x = cos(t), v = -sin(t)
#     energy x^2 + v^2 = 1 exactly, so any deviation from 1 is rounding
#
#   Writing, in two runs
#     binwriter(), before appending   count 0 - the prototype is not a record
#     first run, 50 appends           count 50, status 0 io_success, close 0
#     reopened in append mode         count 50 - asked of the file, not remembered
#     second run, 50 appends          count 100, status 0 io_success, close 0
#     file size                       6083 bytes = 83 + 100 x 60 (24 of them data)
#
#   Reading straight through  (binreader, then next() until it says false)
#       record       t              x              v    x^2+v^2-1
#     -----------------------------------------------------------
#            0    0.00   1.0000000000   0.0000000000     0.00e+00
#            1    0.05   0.9987502604  -0.0499791693     0.00e+00
#            2    0.10   0.9950041653  -0.0998334166     0.00e+00
#          ...
#           97    4.85   0.1371771121   0.9905465360     2.22e-16
#           98    4.90   0.1865123694   0.9824526126     0.00e+00
#           99    4.95   0.2353814430   0.9719030694     0.00e+00
#     (the first three and the last three of 100 records)
#     records read                    100 of 100, then status 0 io_success
#     largest |x - cos(t)|            0.00e+00 - the file holds the bits written
#     largest |v + sin(t)|            0.00e+00
#     largest |x^2 + v^2 - 1|         2.22e-16 - 2^-52, one unit in the last place
#
#   One record by its number  (read(73) reaches it without reading 0..72)
#     read(73, ref frame)             0 io_success, t = 3.65 = 73 x 0.05
#     x from the file, and cos(t)     -0.873520897684  -0.873520897684
#     v from the file, and -sin(t)     0.486786648656   0.486786648656
#     agreement                       0.00e+00
#     the cursor afterwards           record 74, just after the one read
#
#   Moving the cursor, and asking past the end
#     seek(0), then next()            0 io_success, another record: true, t = 0.00
#     read(100) of 100 records        5 io_invalid - a code error, not a file one
#     close the reader                0 io_success
#     remove trajectory.bud           0 io_success
#
# The two counts are the point of the first half. `count` is 0 after
# `binwriter()` because the prototype is not a record, and it is 50 when the file
# is reopened in append mode - the second run learned how much was there by
# asking the file, not by being told.
#
# `largest |x - cos(t)|` is exactly 0 over all 100 records. That is the round trip
# being lossless rather than the physics being right: each record stores the
# double that `cos(t)` returned, and comparing it with `cos(t)` computed again
# gives the same bits. A text log at six digits would have shown 1e-7 here. One
# at seventeen would have shown 0 as well, and for a record this small it would
# not even have been larger: each binary record is 60 bytes, 24 of data and 36
# of framing, and three values at seventeen digits are about as long. What the
# binary stream buys here is not size but the next section - record 73 by its
# number.
#
# `largest |x^2 + v^2 - 1|` is 2.22e-16, which is 2^-52, one unit in the last
# place of a double just above 1. sin^2 + cos^2 is not exactly 1 in floating
# point for every argument, and this is the whole of the discrepancy - there is
# no drift, because nothing was integrated. The energy figure shows it record by
# record: every deviation is 0, +1 or -1/2 in units of 2^-52, the -1/2 because
# the doubles just below 1 are twice as close together as those just above. An
# actual time-stepping scheme would show this number growing with the step
# count, and that is what makes it worth printing.
#
# Record 73 is at t = 3.65 = 73 x 0.05, reached without reading the 73 records
# before it, and the cursor is left at 74 - `read` positions after what it read,
# so a random access can be followed by sequential ones. `seek` moves the cursor
# without reading, which is the cheaper of the two when the record is not wanted.
#
# Status 5 is `io_invalid`, and the distinction from `io_format` matters here as
# much as in `02`: asking for record 100 of 100 is an off-by-one in the code, and
# the file is exactly as good as it was before the call.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the file and the figures are named from. Given one,
the program keeps the trajectory file beside itself; without it, it writes the
file in the working directory and removes it at the end. It prints:

```text
Example 03 - a trajectory streamed to a file one record at a time
========================================================================

The model  (x'' = -x from x(0) = 1, v(0) = 0, one record per step)
  record k = [t, x, v] at t = k dt, dt = 0.05;  exact x = cos(t), v = -sin(t)
  energy x^2 + v^2 = 1 exactly, so any deviation from 1 is rounding

Writing, in two runs
  binwriter(), before appending   count 0 - the prototype is not a record
  first run, 50 appends           count 50, status 0 io_success, close 0
  reopened in append mode         count 50 - asked of the file, not remembered
  second run, 50 appends          count 100, status 0 io_success, close 0
  file size                       6083 bytes = 83 + 100 x 60 (24 of them data)

Reading straight through  (binreader, then next() until it says false)
    record       t              x              v    x^2+v^2-1
  -----------------------------------------------------------
         0    0.00   1.0000000000   0.0000000000     0.00e+00
         1    0.05   0.9987502604  -0.0499791693     0.00e+00
         2    0.10   0.9950041653  -0.0998334166     0.00e+00
       ...
        97    4.85   0.1371771121   0.9905465360     2.22e-16
        98    4.90   0.1865123694   0.9824526126     0.00e+00
        99    4.95   0.2353814430   0.9719030694     0.00e+00
  (the first three and the last three of 100 records)
  records read                    100 of 100, then status 0 io_success
  largest |x - cos(t)|            0.00e+00 - the file holds the bits written
  largest |v + sin(t)|            0.00e+00
  largest |x^2 + v^2 - 1|         2.22e-16 - 2^-52, one unit in the last place

One record by its number  (read(73) reaches it without reading 0..72)
  read(73, ref frame)             0 io_success, t = 3.65 = 73 x 0.05
  x from the file, and cos(t)     -0.873520897684  -0.873520897684
  v from the file, and -sin(t)     0.486786648656   0.486786648656
  agreement                       0.00e+00
  the cursor afterwards           record 74, just after the one read

Moving the cursor, and asking past the end
  seek(0), then next()            0 io_success, another record: true, t = 0.00
  read(100) of 100 records        5 io_invalid - a code error, not a file one
  close the reader                0 io_success

Files
  results/main.trajectory.bud                           100 records
  results/main.fields.svg                               x, v against k
  results/main.energy.svg                               energy, in ulps
```

`count` is 0 after `binwriter()` because the prototype is not a record, and 50
when the file is reopened in append mode: the second run learned how much was
there by asking the file.

`largest |x - cos(t)|` is exactly 0 over all 100 records. That is the round trip
being lossless: each record stores the double `cos(t)` returned, and computing
it again gives the same bits. Each binary record is 60 bytes, 24 of data and 36
of framing, so for a record this small a text log at seventeen digits would be
no larger. What the binary stream buys is the next section - record 73 by its
number, reached without reading the 73 before it. `read` leaves the cursor just
after what it read, so a random access can be followed by sequential ones.

Status 5 is `io_invalid`. Asking for record 100 of 100 is an off-by-one in the
code, and the file is exactly as good as it was before the call.

## Results

![x and v over the record index as read back, against the closed form, with the record where the second run began and the record read directly marked.](../../../../../examples/buchar/data/03_record_stream/results/main.fields.svg)

*Figure 1.* x and v over the record index as read back, against the closed form, with the record where the second run began and the record read directly marked.

![The energy deviation of every record in units of 2^-52: 0, +1 or -1/2 everywhere, and no drift, because nothing was integrated.](../../../../../examples/buchar/data/03_record_stream/results/main.energy.svg)

*Figure 2.* The energy deviation of every record in units of 2^-52: 0, +1 or -1/2 everywhere, and no drift, because nothing was integrated.

`sin^2 + cos^2` is not exactly 1 in floating point for every argument, and that
is the whole of the discrepancy. The -1/2 appears because the doubles just below
1 are twice as close together as those just above. A time-stepping scheme would
show this number growing with the step count, which is what makes it worth
printing.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
