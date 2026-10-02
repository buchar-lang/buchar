<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/data/03_record_stream.md","example":"examples/buchar/data/03_record_stream"} -->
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

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the file and the figures are named from. Given one,
the program keeps the trajectory file beside itself; without it, it writes the
file in the working directory and removes it at the end. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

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

<!-- example-figure {"file":"results/main.fields.svg","caption":"x and v over the record index as read back, against the closed form, with the record where the second run began and the record read directly marked."} -->

<!-- example-figure {"file":"results/main.energy.svg","caption":"The energy deviation of every record in units of 2^-52: 0, +1 or -1/2 everywhere, and no drift, because nothing was integrated."} -->

`sin^2 + cos^2` is not exactly 1 in floating point for every argument, and that
is the whole of the discrepancy. The -1/2 appears because the doubles just below
1 are twice as close together as those just above. A time-stepping scheme would
show this number growing with the step count, which is what makes it worth
printing.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
