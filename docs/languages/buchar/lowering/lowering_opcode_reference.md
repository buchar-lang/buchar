<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Lowering Opcode Reference

BUCHAR declares language-specific Tier C opcodes in
`languages/buchar/lowering/buchar_lower.json`.

| Opcode | Kind | Purpose |
| --- | --- | --- |
| `buchar_lower_program` | stmt | lower the program root |
| `buchar_lower_value_decl` | stmt | lower one `let` or `var` value declaration |
| `buchar_lower_grouped_value_decl` | stmt | lower grouped typed declarations |
| `buchar_lower_def_fn` | stmt | lower a function declaration |
| `buchar_lower_return` | stmt | lower return statement |
| `buchar_lower_stmt_sequence` | stmt | lower statement chains |
| `buchar_lower_seq_item_decl` | stmt | lower declaration chains |
| `buchar_lower_tuple_literal` | expr | lower tuple literal |
| `buchar_lower_list_construct` | expr | lower list constructors and list/collection literals |
| `buchar_lower_set_construct` | expr | lower set constructors and set literals |
| `buchar_lower_tuple_unpack` | stmt | lower tuple unpack assignment/declaration |
| `buchar_lower_aug_assign` | stmt | lower augmented assignment |
| `buchar_lower_binary_op` | expr | lower BUCHAR-specific binary behavior such as record equality |
| `buchar_lower_subscript` | expr | lower subscript expression |
| `buchar_lower_member_expr` | expr | lower member access and BUCHAR quantity dot specifiers |
| `buchar_lower_call` | expr | lower calls that need BUCHAR-specific dispatch such as record construction |
| `buchar_lower_identifier` | expr | lower identifiers that need BUCHAR-specific symbol and unit-display handling |
| `buchar_lower_using` | stmt | lower using scope wrapper |
| `buchar_lower_rebase` | stmt | lower rebase scope wrapper |
| `buchar_lower_show` | stmt | lower display-only unit-system scope wrapper |
| `buchar_lower_noop` | stmt/expr | explicit no-op for parsed or semantic-only nodes |

Query current Tier-C entries, unique names, and node-hook counts with
[Live Repository Inventory](../../../references/development/live_repository_inventory.md).
The table documents purposes; `buchar_lower.json` owns membership.

Adding a new BUCHAR Tier C opcode requires updating the JSON opcode list,
handwritten dispatcher/ops, generated hardcoded emission, regeneration, submit,
and parity validation.
