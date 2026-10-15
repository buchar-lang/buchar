<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Enumerations

An `enum` is a type whose values are a fixed list of names, ordered as they
are written, and a `match` chooses what to do for each of them.

## The program

```buchar
# An enum is a type with a fixed list of named values.
# Each value carries a prefix made from the type's initials.
type traffic_light = enum[tl_red, tl_amber, tl_green];

def name_of(light: traffic_light) -> string:
    match light:
        case tl_red:
            return "red";
        case tl_amber:
            return "amber";
        case tl_green:
            return "green";
    ::
::

def after(light: traffic_light) -> traffic_light:
    match light:
        case tl_green:
            return tl_amber;
        case tl_amber:
            return tl_red;
        case tl_red:
            return tl_green;
    ::
::

# The values are ordered as written, and ord numbers them from 0.
var light: traffic_light = tl_red;
print(light, ord(tl_green), tl_red < tl_green);
print(name_of(succ(light)), name_of(pred(tl_green)));

for step in range(4):
    print(step, name_of(light));
    light = after(light);
::
```

It prints:

```text
0 2 true
amber amber
0 red
1 green
2 amber
3 red
```

## How it works

- `type traffic_light = enum[tl_red, tl_amber, tl_green];` declares the type
  and its three values.
- The values are written without the type's name in front, so each carries a
  short prefix, `tl_`, made from the initials of `traffic_light`, as the style
  contract asks.
- `match light:` picks the `case` arm that names the value of `light`.
- `name_of` and `after` give every value a `case`, so each returns on every
  path and needs no `else:`. An `else:` arm takes every value no `case` names.
- `ord` numbers the values from 0 in the order they are written, and `print`
  shows an enum value as that number, which is why `light` prints as `0`.
- Values compare in the same order: `tl_red < tl_green` is `true`.
- `succ` and `pred` step to the next and the previous value.

## Activity

Add a value `tl_red_amber` between `tl_red` and `tl_amber`, and read what the
compiler says about `name_of` and `after`. Give it a `case` in each: `name_of`
names it, and `after` returns `tl_green` from it. Make `case tl_red:` in
`after` return `tl_red_amber`, then run the loop again.

## See also

- [Records](01_records.md)
- [Variants](03_variants.md)
- [BUCHAR style contract](../../buchar_style_contract.md) - the prefix rule
  for enum values.
