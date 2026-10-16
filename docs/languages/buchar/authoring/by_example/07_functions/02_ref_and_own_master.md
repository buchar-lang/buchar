<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/07_functions/02_ref_and_own.md"} -->
# Parameters: ref and own

A plain parameter is read-only; `ref` lets a function change the caller's
variable, and `own` gives the function a copy of its own to change.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_07_ref_and_own/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_07_ref_and_own/main.bu"} -->

## How it works

- `ref values: list[float]` makes `values` another name for the caller's
  list, and `for ref v in values:` makes `v` another name for each of its
  elements in turn, so `v *= factor` changes `readings` itself.
- `ref` is written at the call too, `scale_all(ref readings, 2.)`, so the
  call site shows which arguments may change.
- `exchange(ref x, ref y)` writes both of its arguments: `x` and `y` trade
  their values.
- `own text: string` hands `shout` a copy of the argument. The function
  changes the copy with `+=` and `insert`, and `word` still holds `hello`.
- `insert(">> ", ref text, 1)` puts its first argument before position 1 of
  `text`: the positions `insert` uses count from 1. `insert` changes the string
  it is given, so that argument takes `ref` like any other that may change.

## What the compiler refuses

A parameter with neither `ref` nor `own` cannot be changed, and the program
does not compile:

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_07_immutable_parameter_bad/main.bu","outcome":"compile-error"} -->

The message names both ways out: `ref` to change the caller's value, `own` to
work on a copy.

## Activity

Remove both `ref` markers from the call `exchange(ref x, ref y)`, keep them in
the definition, and read what the compiler says about each argument.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_07_ref_and_own_activity/main.bu"} -->

## See also

- [Defining functions](01_defining_functions.md)
- [BUCHAR style contract](../../buchar_style_contract.md) - why a mutating
  call writes `ref`.
- [Diagnostics and error codes](../../user/diagnostics_and_pitfalls.md)
