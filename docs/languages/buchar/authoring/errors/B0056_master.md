<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0056.md"} -->
# B0056: a call has the wrong number of arguments

A call passes exactly as many arguments as the function, builtin, or method
it names accepts.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0056_bad/main.bu","outcome":"compile-error","code":"B0056"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0056_bad/main.bu"} -->

## Why

`area` declares two parameters, `width` and `height`, and the call gives it
only `side`. A parameter is not filled in from a default or from the other
argument, so `height` would have no value. The same code reports a builtin
such as `sqrt` or `atan2`, a method such as `.put`, an `expr` with formals,
and a symbolic operator given too many or too few arguments; for a builtin
that accepts a range of counts, the message states the accepted forms.

## The repair

Pass one argument for each parameter:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0056_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
