<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/17_files_and_data/03_binary_data.md"} -->
# Values in binary files

`savebin` and `loadbin` store one whole value exactly, here a record, and a
`binwriter` with a `binreader` keeps a sequence of values in one file, read in
order or by record number.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_17_binary_data/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_17_binary_data/main.bu"} -->

## How it works

- `run_settings(label="decay", step=0.5, steps=4)` constructs the record,
  naming each field it sets.
- `savebin(path, settings)` writes the whole record, its `string`, `float`
  and `int` fields together. `loadbin(path, ref loaded)` reads it back into
  `loaded`. Both answer an `io_status`.
- `binwriter("decay_states.bud", state)` opens a file of records.
  `state` is a prototype: it fixes the type of every record, a
  `vector[float, 2]`, and is not itself written.
- `out.append(state)` adds one record. `let appended := ...` discards each
  status on purpose; `out.status` keeps the first failure, so the program
  checks it once, after the loop. `out.count` is the number of records.
- `binreader(path)` needs no prototype, because the file states its record
  type. `reader.next(ref frame)` reads the records in order and answers
  `false` after the last.
- `reader.read(2, ref frame)` reads one record by its number, counting from
  0, so it is the third record again.

## Activity

Before the reader is closed, print `reader.read(4, ref frame) == io_invalid`.
The file holds records 0 to 3, so asking for record 4 is a mistake in the
program, and it prints `true`.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_17_binary_data_activity/main.bu"} -->

## See also

- [Numbers in a text file](01_numbers_as_text.md)
- [Rows of text](02_rows_of_text.md)
- [Current limits](../../user/current_limits.md) - what binary data carries.
