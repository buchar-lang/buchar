<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0017.md"} -->
# B0017: dense and sparse storage are combined directly

An operator between two collections requires both to use the same storage:
a `sparsematrix` combines with a `sparsematrix`, and a dense `matrix` with a
dense `matrix`.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0017_bad/main.bu","outcome":"compile-error","code":"B0017"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0017_bad/main.bu"} -->

## Why

`stiffness` is a `sparsematrix`, which stores only its nonzero entries, and
`shift` is a dense `matrix`, which stores every entry. Adding them would
mean expanding the sparse operand or compressing the dense one, a cost the
compiler does not choose for you. The one mixed form accepted is a sparse
matrix times a dense vector, whose result is a dense vector.

## The repair

Assemble the shift in a `sparsearray` and finalise it as a `sparsematrix`
too, so that both operands of `+` are sparse:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0017_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
