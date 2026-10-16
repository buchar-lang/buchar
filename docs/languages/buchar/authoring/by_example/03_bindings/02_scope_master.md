<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/03_bindings/02_scope.md"} -->
# Scope

A name declared inside a block lives until the block's closing `::`, and an
inner name may never hide an outer one, so a name means one thing wherever it
is read.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_03_scope/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_03_scope/main.bu"} -->

## How it works

- `let stride` inside the first `for` is a new binding on every pass, and it
  ends at the loop's `::`.
- The second loop is a sibling of the first, not inside it, so it may declare
  `step` and `stride` again.
- `with half := ...; quarter := half / 2.:` binds names for one block only.
  The bindings are immutable, are separated by `;`, and each sees the ones
  before it.
- A `def` reads and writes the bindings at the top level of the file:
  `scaled` reads `steps` and counts its own calls in `calls`.

## What the compiler refuses

A block may not declare a name that a block around it already holds:

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_03_name_hiding_bad/main.bu","outcome":"compile-error"} -->

## Activity

Print `stride` on the line after the first loop, next to `position`, and read
what the compiler says about a name whose block has ended.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_03_scope_activity/main.bu"} -->

## See also

- [`let` and `var`](01_let_and_var.md)
- [References with `ref`](03_ref.md)
- [Diagnostics and error codes](../../user/diagnostics_and_pitfalls.md) - what
  to do when the compiler refuses a program.
