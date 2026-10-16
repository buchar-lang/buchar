<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/03_bindings/03_ref.md"} -->
# References with `ref`

`ref[T]` declares a second name for storage that already exists - a variable,
one element of an array, or one field of a record - so a write through the
alias changes the original.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_03_ref/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_03_ref/main.bu"} -->

## How it works

- `var hook: ref[int] = ref total;` makes `hook` another name for `total`.
  The `ref` before `total` takes the alias, and `hook *= 2` doubles `total`.
- `ref counts[1]` aliases one element of an array: `+=` and `*=` through
  `middle` change `counts[1]` and leave the other elements alone.
- `ref p.y` aliases one field of a record, so `height = 2.5` sets `p.y`.
- Reading an alias reads the storage it names: `middle + hook` is
  `counts[1] + total`.
- An alias is declared and given its target in one statement, and it names
  mutable storage: a `var`, never a `let`.

## Activity

Add `var first: ref[int] = ref counts[0];`, assign `first = 7;`, and print the
three elements of `counts` again.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_03_ref_activity/main.bu"} -->

## See also

- [Scope](02_scope.md)
- [Parameters: ref and own](../07_functions/02_ref_and_own.md) - `ref` on a
  parameter, written at the call too.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - references and views.
