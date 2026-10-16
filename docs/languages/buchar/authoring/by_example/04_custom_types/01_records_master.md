<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/04_custom_types/01_records.md"} -->
# Records

A `record` is a type of your own that groups named fields, each with an
optional default, and its name doubles as a constructor that takes the fields
by name.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_04_records/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_04_records/main.bu"} -->

## How it works

- `type point = record: ... ::` declares a record type with two `float`
  fields, both defaulting to `0.`.
- `point()` builds a record from the defaults alone, and
  `point(x = 3., y = 4.)` sets fields by name. A field left out keeps its
  default, as `point(x = 1.)` shows.
- A field may itself be a record: `particle` holds a `point`, and
  `probe.position.y` reaches through both.
- A record is passed to a `def` like any other value; `distance` reads the
  fields of two of them.
- `move_by(ref walker, 0.5, 2.)` passes the record by `ref`, so the `def` can
  change the caller's fields.
- `var shadow: point = walker;` copies the whole record. Changing
  `shadow.x` leaves `walker.x` as it was.

## Activity

Give `point` a third field `z` with a default of `0.`, set `z = 12.` in
`target`, and add the `z` term to `distance`.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_04_records_activity/main.bu"} -->

## See also

- [Enumerations](02_enums.md)
- [References with `ref`](../03_bindings/03_ref.md)
- [BUCHAR style contract](../../buchar_style_contract.md) - naming types and
  fields.
