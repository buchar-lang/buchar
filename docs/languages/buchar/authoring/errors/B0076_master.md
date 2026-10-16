<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0076.md"} -->
# B0076: a match mixes arm forms or repeats an arm

A `match` over a `variant` chooses its arm by alternative with `case type`
or by value, never both, and names each alternative at most once.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0076_bad/main.bu","outcome":"compile-error","code":"B0076"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0076_bad/main.bu"} -->

## Why

`case 0:` selects by value and `case type int n:` selects by alternative.
The value `0` is also an `int`, so both arms would claim it, and the
compiler refuses a `match` that uses both forms rather than decide between
them. The same code reports a `case type` arm that names an alternative an
earlier arm already names.

## The repair

Keep the `case type` arms and test the value inside the arm that binds it:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0076_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
