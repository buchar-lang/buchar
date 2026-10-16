<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0103.md"} -->
# B0103: `@dimcheck` cannot prove that operands share a dimension

`@dimcheck` checks a `derive` recipe where it is written, giving each
formal a dimension of its own. Every sum and difference in the body must
add like dimensions under the relations its brackets state.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0103_bad/main.bu","outcome":"compile-error","code":"B0103"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0103_bad/main.bu"} -->

## Why

The only stated relation is `x0 = v*t`, so `x0` and `v * t` share a
dimension. The body adds `x0` to `v * t^2`, which carries one more factor
of `t`: under that relation, the reported `dim(v) / dim(x0)` is
`1 / dim(t)`. Either the body or a relation is wrong. The same code
reports two listings with different numbers of elements.

## The repair

The body was wrong: a constant velocity moves `v * t` in time `t`.

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0103_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
