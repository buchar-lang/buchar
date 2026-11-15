<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Numbers in a text file

`savetxt` writes an array of numbers to a text file and `loadtxt` reads it
back; both return an `io_status`, and the compiler insists that the program
uses it.

## The program

```buchar
# A table of x, x^2 and x^3, one row per line.
var table: array[float, 4, 3];
for i in range(4):
    let x: float = float(i) * 0.5;
    table[i, 0] = x;
    table[i, 1] = x * x;
    table[i, 2] = x * x * x;
::

# savetxt answers an io_status, and the program must use it.
let written: io_status = savetxt("powers_table.csv", table, "csv");
print("written:", written == io_success);

# loadtxt resizes a dynarray to whatever the file holds.
var back: dynarray[float, .., ..];
let read: io_status = loadtxt("powers_table.csv", ref back, "csv");
print("read:", read == io_success);
print("rows", back.dimensions(0), "columns", back.dimensions(1));
for i in range(back.dimensions(0)):
    print(back[i, 0], back[i, 1], back[i, 2]);
::

# A file that is not there is a status, not a crash.
var missing: dynarray[float, .., ..];
let absent: io_status = loadtxt("no_such_file.csv", ref missing);
print("missing file:", absent == io_not_found);
```

It prints:

```text
written: true
read: true
rows 4 columns 3
0 0 0
0.5 0.25 0.125
1 1 1
1.5 2.25 3.375
missing file: true
```

## How it works

- A path is relative to the folder the program runs in, so the file is written
  there.
- `savetxt("powers_table.csv", table, "csv")` writes a rank-2 array
  one line per row, with commas between the values. The separator is a
  literal `"csv"`, `"tsv"` or `"whitespace"`; without one it is whitespace.
- `loadtxt(path, ref back, "csv")` reads the file into `back`. A load writes
  its destination, so it takes `ref`.
- `back` is a `dynarray[float, .., ..]`, and a `dynarray` is resized to what the
  file holds: four rows and three columns. `dynarray[float, .., ..]` declares
  the same rank with no extents, and starts empty. An `array` keeps its
  declared extents, so the file must match them.
- Both calls answer an `io_status`. `io_success` means the call worked, and a
  file that is not there answers `io_not_found`: the program carries on and
  decides what to do.

## What the compiler refuses

A call that answers an `io_status` cannot be used as a bare statement:

```buchar
var table: array[float, 2] = [1., 2.];
savetxt("ignored.txt", table);   # error: the io_status result of this call must be used - check it, or write 'let ignored := ...;' to discard it deliberately
```

Check the status, or bind it with `let ignored := ...;` when discarding it is
what you mean.

## Activity

Declare `var wrong: array[float, 3, 4];` and print
`loadtxt("powers_table.csv", ref wrong, "csv") == io_format`. It
prints `true`: the file has four rows of three, and an `array` cannot be
resized to hold them.

## See also

- [Rows of text](02_rows_of_text.md)
- [Values in binary files](03_binary_data.md)
- [Current limits](../../user/current_limits.md) - text and binary data.
- [Builtin lookup](../../reference/builtins.md) - the file functions and their
  statuses.
