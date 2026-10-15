<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Rows of text

A `textwriter` writes a file one row at a time, and a `textreader` reads it
back row by row into a record whose fields are the file's columns.

## The program

```buchar
import io.text.format;

# One row per sample: a name, a temperature and a count, in that order.
type sample = record:
    name: string = "";
    temperature: float = 0.;
    count: int = 0;
::

var log: textwriter = textwriter("metal_samples.csv", "csv");
let a1 := log.append("copper", 21.5, 3);
let a2 := log.append("zinc, alloy", 19.25, 7);    # the comma is quoted
let a3 := log.append("tin", 23., 2);
print("appended:", a1 == io_success and a2 == io_success and a3 == io_success);
print("rows written:", log.count);
print("closed:", log.close() == io_success);

# A record's fields are the file's columns, left to right.
var reader: textreader = textreader("metal_samples.csv", "csv");
var row: sample;
var total: int = 0;
while reader.next(ref row):
    print(fmt_left(row.name, 12) + fmt_right(fmt_fixed(row.temperature, 2), 7)
          + fmt_right(str(row.count), 4));
    total = total + row.count;
::
print("rows read:", reader.index, "total count:", total);
print("status:", reader.status == io_success);
let closed := reader.close();
```

It prints:

```text
appended: true
rows written: 3
closed: true
copper        21.50   3
zinc, alloy   19.25   7
tin           23.00   2
rows read: 3 total count: 12
status: true
```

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

## See also

- [Numbers in a text file](01_numbers_as_text.md)
- [Values in binary files](03_binary_data.md)
- [Formatted output](../01_hello_world/02_formatted_output.md) - `fmt_left`,
  `fmt_right` and `fmt_fixed`.
- [Builtin lookup](../../reference/builtins.md)
