<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/17_files_and_data/02_rows_of_text.md"} -->
# Rows of text

A `textwriter` writes a file one row at a time, and a `textreader` reads it
back row by row into a record whose fields are the file's columns.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_17_rows_of_text/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_17_rows_of_text/main.bu"} -->

## How it works

- `textwriter("metal_samples.csv", "csv")` creates the file, or
  empties one that is there, and returns a handle.
- `log.append(...)` writes one row, one value per column. A column may be an
  integer, a `float`, a `char` or a string, and the first row fixes how many
  columns the file has. Each `append` answers an `io_status`.
- Under `"csv"`, a field holding a comma is written in double quotes, so
  `zinc, alloy` comes back as one field.
- `log.count` is the number of rows written, and `log.close()` answers whether
  the data arrived.
- `type sample = record:` lists the columns, left to right, as fields with
  defaults. `reader.next(ref row)` fills `row` from the next line and answers
  `true` while there was one, so the `while` loop ends by itself.
- `reader.index` is the number of rows read. `reader.status` holds the first
  failure, if any, so the program asks once, after the loop.

## Activity

Swap the order of `name` and `temperature` in the record, and add
`reader.status == io_format` to the last `print`. The first line no longer
fits the record, no row is read, and the status says why: `status: false
true`.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_17_rows_of_text_activity/main.bu"} -->

## See also

- [Numbers in a text file](01_numbers_as_text.md)
- [Values in binary files](03_binary_data.md)
- [Formatted output](../01_hello_world/02_formatted_output.md) - `fmt_left`,
  `fmt_right` and `fmt_fixed`.
- [Builtin lookup](../../reference/builtins.md)
