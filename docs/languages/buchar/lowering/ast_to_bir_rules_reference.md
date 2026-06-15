# BUCHAR AST to BIR Rules Reference

Node-to-op mapping is controlled by `languages/buchar/lowering/buchar_lower.json`.

| AST Node Group | Lowering Behavior |
| --- | --- |
| literals | generic constant emission or BUCHAR string literal runtime helper |
| identifiers | generic symbol value/address loading |
| unary/binary ops | generic expression emission with BUCHAR string helpers |
| calls | generic call emission with BUCHAR builtin function map |
| program and sequences | BUCHAR Tier C program/sequence ops |
| value declarations | BUCHAR Tier C declaration ops |
| grouped declarations | `buchar_lower_grouped_value_decl` |
| functions and returns | BUCHAR Tier C function/return ops |
| assignments and control flow | generic assignment, if, while, for, case, loop-control ops where possible |
| tuples | BUCHAR Tier C tuple literal and tuple unpack ops |
| subscripts | `buchar_lower_subscript` |
| records and type aliases | record construction/member behavior through BUCHAR hooks; type-only declarations lower to no-op |
| unit scopes | `buchar_lower_using`, `buchar_lower_rebase`, and `buchar_lower_show` |
| draft collection/symbolic nodes | BUCHAR no-op ops until feature completion |

Lowering depends on semantic facts such as resolved symbol, resolved type, value
category, and builtin call classification.
