<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Records

A `record` is a type of your own that groups named fields, each with an
optional default, and its name doubles as a constructor that takes the fields
by name.

## The program

```buchar
# A record groups named fields, and each field may have a default.
type point = record:
    x: float = 0.;
    y: float = 0.;
::

type particle = record:
    name: string = "unnamed";
    position: point = point();
    mass: float = 1.;
::

# The constructor takes fields by name; an omitted field keeps its default.
let origin: point = point();
let target: point = point(x = 3., y = 4.);
print(origin.x, origin.y, target.x, target.y);

def distance(a: point, b: point) -> float:
    return sqrt((a.x - b.x) ^ 2 + (a.y - b.y) ^ 2);
::
print(distance(origin, target));

# A record may hold another record; fields chain with dots.
var probe: particle = particle(name = "probe", mass = 2.5);
probe.position.y = 7.;
print(probe.name, probe.mass, probe.position.x, probe.position.y);

# A ref parameter lets a def change the caller's record.
def move_by(ref p: point, dx: float, dy: float) -> void:
    p.x += dx;
    p.y += dy;
::
var walker: point = point(x = 1.);
move_by(ref walker, 0.5, 2.);

# Assignment copies the whole record.
var shadow: point = walker;
shadow.x = 100.;
print(walker.x, walker.y, shadow.x);
```

It prints:

```text
0 0 3 4
5
probe 2.5 0 7
1.5 2 100
```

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

## See also

- [Enumerations](02_enums.md)
- [References with `ref`](../03_bindings/03_ref.md)
- [BUCHAR style contract](../../buchar_style_contract.md) - naming types and
  fields.
