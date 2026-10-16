<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0090.md"} -->
# B0090: a rewrite rule is malformed

`@replace` rewrites its first operand by rules, and every rule is written
as one operand of the form `pattern == replacement`.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0090_bad/main.bu","outcome":"compile-error","code":"B0090"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0090_bad/main.bu"} -->

## Why

`@replace` accepts several rules, so each operand after the first is read
as a whole rule. Here `sin(A)` and `A` are two operands, and `sin(A)`
alone names what to find but not what replaces it. Inside `@replace`, `==`
joins the two halves of a rule and is not a comparison. The same code
reports an `@replace` with no rule, a pattern that is a bare pattern
variable, and a replacement variable the pattern never binds.

## The repair

Join the pattern and its replacement with `==` into one rule:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0090_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
