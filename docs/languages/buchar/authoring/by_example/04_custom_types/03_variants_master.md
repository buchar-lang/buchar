<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/04_custom_types/03_variants.md"} -->
# Variants

A `variant` holds one value that is an `int`, a `float`, a `complex` or a
`string`, and knows which, so one variable or one list can carry values of
different types.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_04_variants/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_04_variants/main.bu"} -->

## How it works

- `var reading: variant;` starts as the `int` 0, and `.typename` names the
  type it holds.
- Assigning `2.5` makes it hold a `float`.
- `reading is float` tests which type it holds, and `reading as float` reads
  the value as that type.
- `match reading:` with one `case type int n:` arm per type picks the arm for
  the type held, and binds the value to the name, `n` here, with that type.
  The arms cover all four types and each one returns, so `describe` needs
  nothing after the `match`; an `else:` arm would take the types no arm
  names.
- `list[variant]` holds a mix of types; `append` adds each in turn.

## Activity

Delete the `case type string s:` arm and its line from `describe`, and read
what the compiler says.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_04_variants_activity/main.bu"} -->

## See also

- [Enumerations](02_enums.md)
- [Working with complex numbers](../02_primitives/03_complex.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - which collections
  may hold a `variant`.
