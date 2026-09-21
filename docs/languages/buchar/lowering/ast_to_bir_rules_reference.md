<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR AST to BIR Rules Reference

Node-to-op mapping is controlled by `languages/buchar/lowering/buchar_lower.json`.

| AST Node Group | Lowering Behavior |
| --- | --- |
| literals | generic constant emission or BUCHAR string literal runtime helper |
| identifiers | `buchar_lower_identifier` for BUCHAR symbol, assignment-target, input, and unit-display behavior |
| unary and binary ops | generic unary emission plus `buchar_lower_binary_op` for BUCHAR-specific binary behavior |
| calls | `buchar_lower_call` for BUCHAR builtin dispatch, string helpers, record construction, and related call behavior |
| program and sequences | BUCHAR Tier C program/sequence ops |
| value declarations | BUCHAR Tier C declaration ops |
| grouped declarations | `buchar_lower_grouped_value_decl` |
| functions and returns | BUCHAR Tier C function/return ops |
| assignments and control flow | generic assignment, if, while, for, case, loop-control ops where possible |
| tuples | BUCHAR Tier C tuple literal and tuple unpack ops |
| subscripts | `buchar_lower_subscript` |
| records and type aliases | record construction/member behavior through BUCHAR hooks; type-only declarations lower to no-op |
| dynamic arrays and lists | constructor/literal allocation, indexing, mutation, value copy, ARC cleanup, aggregate elements, and current module paths through BUCHAR Tier C collection ops |
| sets | construction, add/remove/contains/rehash, supported key hashing/equality, value copy, and aggregate/container paths through `buchar_lower_set_construct` and related member/call ops |
| unit scopes | `buchar_lower_using`, `buchar_lower_rebase`, and `buchar_lower_show` |
| type-only and symbolic nodes | explicit no-op only where the node is semantic-only or awaits Symbolic VM elimination |

Lowering depends on semantic facts such as resolved symbol, resolved type, value
category, and builtin call classification.
