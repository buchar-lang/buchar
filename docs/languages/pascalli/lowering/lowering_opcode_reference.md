<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Lowering Opcode Reference

## Sources of Truth

* `languages/pascalli/lowering/pascalli_lower.json`
* `src/compiler/dyn-lower/validator.cpp`
* `src/compiler/dyn-lower/interpreter.cpp`
* `src/gen/emit_lower_package.cpp`
* `src/compiler/lowering/ops/lower_ops.cpp`

## Opcodes Used by Pascalli

### Expression Opcodes

| Opcode | Purpose |
| --- | --- |
| `emit_const_cstr` | Emit a C string pointer constant from a scalar field. |
| `emit_const_i1` | Emit a boolean `i1` constant from a scalar field. |
| `emit_number_const` | Emit integer or real numeric constant using semantic type. |
| `load_symbol_value` | Load identifier value or produce an address for assignment roles. |
| `emit_unary_op` | Emit unary `+`, `-`, or `not`. |
| `emit_binary_op` | Emit arithmetic, comparison, boolean, integer, and set-aware binary behavior. |
| `emit_call` | Emit a value-returning routine or builtin call. |
| `lower_array_access` | Compute array element address or load value. |
| `lower_field_access` | Compute record field address or load value. |
| `lower_deref` | Dereference a pointer expression. |
| `lower_address_of` | Emit address-of for a variable expression. |
| `lower_nil` | Emit a nil/null pointer value. |
| `lower_set_literal` | Emit set literal representation. |

### Statement Opcodes

| Opcode | Purpose |
| --- | --- |
| `alloca_decl_idents` | Allocate storage for declared identifiers. |
| `lower_sequence_stmts` | Lower a sequence field as ordered statements. |
| `lower_assign` | Lower assignment by evaluating RHS and storing into LHS address. |
| `lower_call_stmt` | Lower procedure calls and read/write builtins. |
| `lower_if` | Lower `if`/`else` conditional control flow. |
| `lower_while` | Lower `while` loop. |
| `lower_repeat` | Lower `repeat`/`until` loop. |
| `lower_for` | Lower `for` loop with step direction. |
| `lower_loop_ctrl` | Lower `break` and `continue`. |
| `lower_case` | Lower Pascal `case` dispatch. |
| `emit_goto` | Emit branch to a named label block. |
| `lower_label_entry` | Create/enter a label block and lower attached statement. |
| `lower_program` | Create `main`, lower declarations and main body, emit terminator. |
| `lower_unit` | Lower unit implementation, initialization, and finalization artifacts. |
| `lower_routine_decl` | Create/lower procedure or function BIR function. |
| `lower_new_stmt` | Allocate pointer target storage. |
| `lower_dispose_stmt` | Dispose pointer target storage. |

## Adding an Opcode

Every new lowering opcode must be added to all three dynamic/hardcoded package
definition sites at the same time:

* `src/compiler/dyn-lower/validator.cpp`
* `src/compiler/dyn-lower/interpreter.cpp`
* `src/gen/emit_lower_package.cpp`

The operation implementation belongs in `src/compiler/lowering/ops/lower_ops.cpp`
and its declaration in `lower_ops.hpp`. Then update
`languages/pascalli/lowering/pascalli_lower.json`, regenerate, and validate
dynamic/hardcoded parity.
