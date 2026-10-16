<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0109.md"} -->
# B0109: a symbolic expression's body rejects these arguments

An `expr` body is checked under the types of the arguments each call gives
it, so a call is refused when its arguments break a rule of the body.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0109_bad/main.bu","outcome":"compile-error","code":"B0109"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0109_bad/main.bu"} -->

## Why

`decay` passes its formal to `exp`, and `exp` takes only a dimensionless
argument. The body is not wrong in itself: `decay` accepts a plain number
or a ratio of like quantities. The call `decay(t)` supplies a time, so the
compiler reports the call that gave the body an argument it cannot take.
The same code reports a call whose body uses an operation, such as a
comparison, that has no type rule for its arguments.

## The repair

Pass a dimensionless ratio, the time measured in units of `tau`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0109_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
