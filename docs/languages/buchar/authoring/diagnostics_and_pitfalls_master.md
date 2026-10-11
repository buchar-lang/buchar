<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../user/diagnostics_and_pitfalls.md"} -->
# Diagnostics and pitfalls

BUCHAR reports syntax, type, shape, mutability, and dimension failures at their
source before LLVM emission. Each rejected program below is followed by a
separate program that compiles.

## Dimensions must agree

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_dimension_bad/main.bu","outcome":"compile-error"} -->

The repair is to perform an operation whose dimensions make physical sense:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_dimension_good/main.bu","outcome":"compile-pass"} -->

## Collection extents are part of the operation

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_extent_bad/main.bu","outcome":"compile-error"} -->

Use equal extents, or explicitly construct the shape the operation requires:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_extent_good/main.bu","outcome":"compile-pass"} -->

## `or` joins conditions, not values

A comparison binds more tightly than `or`, so the right operand here is the
integer `2`, not a second comparison:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_precedence_bad/main.bu","outcome":"compile-error"} -->

Write each condition in full:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_precedence_good/main.bu","outcome":"compile-pass"} -->

## A symbolic expression with formals must be called

A bare reference leaves its formals free, so it cannot stand in an ordinary
value position:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_expr_formal_bad/main.bu","outcome":"compile-error"} -->

Apply it with one argument for each formal:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_expr_formal_good/main.bu","outcome":"compile-pass"} -->

## Structural values must be known while compiling

A runtime variable cannot decide the length of generated source:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_structural_bad/main.bu","outcome":"compile-error"} -->

A literal makes the generated extent explicit at the replay site:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_structural_good/main.bu","outcome":"compile-pass"} -->

## Mutation requires `var`

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_immutable_bad/main.bu","outcome":"compile-error"} -->

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_immutable_good/main.bu","outcome":"compile-pass"} -->

## Cross-call mutation requires `ref` twice

The parameter and the call site both state that the callee may write storage:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_ref_bad/main.bu","outcome":"compile-error"} -->

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_ref_good/main.bu","outcome":"compile-pass"} -->

## When a message surprises you

Read the first source-located error first; later errors may be consequences.
Then reduce the expression while preserving its type, shape, and dimension.
The [language guide](../overview/buchar_ai_guide.md) is the syntax authority,
and [current limits](current_limits.md) separates a refused spelling from an
unsupported capability.
