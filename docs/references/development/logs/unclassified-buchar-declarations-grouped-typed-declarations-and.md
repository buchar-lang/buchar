<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR declarations: grouped typed declarations and tuple let unpack

**Commit:** `31bc52b` (`BUCHAR/DECL: Grouped typed declarations and tuple let unpack.`)

Implemented grouped typed declarations for `var` and `let`, plus immutable tuple
unpack declaration and typed tuple unpack declaration forms. The implementation
extends BUCHAR grammar, AST, semantic hooks, validation, and lowering so grouped
declarations allocate and initialize one slot per declared name while preserving
explicit mutability.

**Accepted forms:** `var a, b: T = va, vb;`, `let a, b: T = va, vb;`,
`let (a, b) := tuple_value;`, `var (a, b): tuple[T1, T2] = tuple_value;`,
and `let (a, b): tuple[T1, T2] = tuple_value;`.

**Validation:** release/stable build passed. New BUCHAR parity tests
`t64_grouped_var_typed` through `t68_tuple_let_typed_decl` passed in both
hardcoded and dynamic modes.

---
