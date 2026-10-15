<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Values in binary files

`savebin` and `loadbin` store one whole value exactly, here a record, and a
`binwriter` with a `binreader` keeps a sequence of values in one file, read in
order or by record number.

## The program

```buchar
# savebin writes one whole value, here a record, exactly as it is held.
type run_settings = record:
    label: string = "";
    step: float = 0.;
    steps: int = 0;
::

let settings: run_settings = run_settings(label="decay", step=0.5, steps=4);
print("saved:", savebin("run_settings.bud", settings) == io_success);

var loaded: run_settings;
print("loaded:", loadbin("run_settings.bud", ref loaded) == io_success);
print(loaded.label, loaded.step, loaded.steps);

# A binwriter appends one record at a time; the prototype fixes their type.
var state: vector[float, 2] = [0., 1.];
var out: binwriter = binwriter("decay_states.bud", state);
for i in range(loaded.steps):
    state[0] = state[0] + loaded.step;
    state[1] = state[1] * 0.5;
    let appended := out.append(state);
::
print("records written:", out.count, "status ok:", out.status == io_success);
let closed := out.close();

# A binreader reads them in order, or any one by its number.
var reader: binreader = binreader("decay_states.bud");
var frame: vector[float, 2];
while reader.next(ref frame):
    print(frame[0], frame[1]);
::
print("record 2 read:", reader.read(2, ref frame) == io_success);
print(frame[0], frame[1]);
let done := reader.close();
```

It prints:

```text
saved: true
loaded: true
decay 0.5 4
records written: 4 status ok: true
0.5 0.5
1 0.25
1.5 0.125
2 0.0625
record 2 read: true
1.5 0.125
```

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

## See also

- [Numbers in a text file](01_numbers_as_text.md)
- [Rows of text](02_rows_of_text.md)
- [Current limits](../../user/current_limits.md) - what binary data carries.
