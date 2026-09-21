<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli lowering — Phase 6: real-type arithmetic and boolean semantics (commit c0b9aac)

* `BinaryOperatorASTNode::visit`: reads `resolved_type` of the node (`fp`) and of the LHS (`fpCmp`).
  * Arithmetic ops (`+`, `-`, `*`, `/`): emit `add_f64`/`sub_f64`/`mul_f64`/`fdiv_f64` when `fp`, integer otherwise.
  * Pascal `/` always produces a real result; `div` is always integer truncating division.
  * Relational ops (`=`, `<>`, `<`, `<=`, `>`, `>=`): emit `fcmp_f64` when operands are Real, `icmp_i64` otherwise.
* `UnaryOperatorASTNode::visit`:
  * `-` on Real: `sub_f64(0.0, v)`.
  * `not` on Boolean: `xor_i64(v, const_i1(true))`. Note: `xor_i64` tags the BIR instruction as i64 but the LLVM lowering derives the actual i1 result type from operand types. BIR type tags are for display/introspection only. Consistent with `icmp_i64` producing i1 results.
  * `-` on Integer / `not` on Integer: unchanged.
* Added 2 new sem harness test cases: `real_arithmetic`, `boolean_not`.
