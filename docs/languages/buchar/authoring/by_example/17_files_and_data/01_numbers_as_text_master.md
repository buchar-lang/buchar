<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/17_files_and_data/01_numbers_as_text.md"} -->
# Numbers in a text file

`savetxt` writes an array of numbers to a text file and `loadtxt` reads it
back; both return an `io_status`, and the compiler insists that the program
uses it.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_17_numbers_as_text/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_17_numbers_as_text/main.bu"} -->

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

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_17_ignored_status_bad/main.bu","outcome":"compile-error"} -->

Check the status, or bind it with `let ignored := ...;` when discarding it is
what you mean.

## Activity

Declare `var wrong: array[float, 3, 4];` and print
`loadtxt("powers_table.csv", ref wrong, "csv") == io_format`. It
prints `true`: the file has four rows of three, and an `array` cannot be
resized to hold them.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_17_numbers_as_text_activity/main.bu"} -->

## See also

- [Rows of text](02_rows_of_text.md)
- [Values in binary files](03_binary_data.md)
- [Current limits](../../user/current_limits.md) - text and binary data.
- [Builtin lookup](../../reference/builtins.md) - the file functions and their
  statuses.
