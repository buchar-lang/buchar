<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/data/02_binary_roundtrip.md","example":"examples/buchar/data/02_binary_roundtrip"} -->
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

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix every file is named from. Given one, the program
keeps the record, the complex value and a 100-sample vector in both formats
beside itself and draws two figures; without it, it writes its files in the
working directory and removes them at the end. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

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

<!-- example-figure {"file":"results/main.size.svg","caption":"The file size against the number of samples for savebin and savetxt: binary is a 119-byte header and eight bytes a value, text about 21 bytes a value with no header."} -->

<!-- example-figure {"file":"results/main.samples.svg","caption":"The 100 samples as saved and as reloaded from the binary file, identical."} -->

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
