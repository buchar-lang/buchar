<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/04_custom_types/02_enums.md"} -->
# Enumerations

An `enum` is a type whose values are a fixed list of names, ordered as they
are written, and a `match` chooses what to do for each of them.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_04_enums/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_04_enums/main.bu"} -->

## How it works

- `type traffic_light = enum[tl_red, tl_amber, tl_green];` declares the type
  and its three values.
- The values are written without the type's name in front, so each carries a
  short prefix, `tl_`, made from the initials of `traffic_light`, as the style
  contract asks.
- `match light:` with `case tl_red:` and `case tl_amber:` picks an arm by
  value, and `else:` takes every value no `case` names.
- `ord` numbers the values from 0 in the order they are written, and `print`
  shows an enum value as that number, which is why `light` prints as `0`.
- Values compare in the same order: `tl_red < tl_green` is `true`.
- `succ` and `pred` step to the next and the previous value.

## Activity

Add a value `tl_red_amber` between `tl_red` and `tl_amber`. Give it a `case`
in `name_of`, and a `case tl_red:` in `after` that returns it, then run the
loop again.

## See also

- [Records](01_records.md)
- [Variants](03_variants.md)
- [BUCHAR style contract](../../buchar_style_contract.md) - the prefix rule
  for enum values.
