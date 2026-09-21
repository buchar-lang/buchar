<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Lowering Instruction Vocabulary

This document describes the current AST -> BIR lowering opcode vocabulary.

Lowering opcodes are defined by four cooperating sites:

* dynamic legality in `src/compiler/dyn-lower/validator.cpp`
* dynamic dispatch in `src/compiler/dyn-lower/interpreter.cpp`
* generated C++ dispatch in `src/gen/emit_lower_package.cpp`
* shared behavior in `include/bucle/compiler/lowering/ops/lower_ops.hpp` and
  `src/compiler/lowering/ops/lower_ops.cpp`

## Package Shape

Lowering JSON maps AST node types to node hooks:

```json
{
  "language": "pascalli",
  "contractVersion": 1,
  "cppNamespace": "bucle::langs::pascalli::lowering",
  "generatedOutRoot": "out/generated/languages/pascalli/lowering",
  "hooks": {},
  "nodeHooks": {
    "NumberASTNode": {
      "mode": "expr",
      "steps": [
        {
          "op": "emit_number_const",
          "args": { "valueField": "value" }
        }
      ]
    }
  }
}
```

Supported node hook modes:

* `expr`
* `stmt`

## Expression Mode

Expression hooks run after child expression subtrees have been lowered.

The interpreter collects expression subtrees in post-order and dispatches
`expr` hooks for matching nodes.

Expression opcodes usually write:

```text
LoweringContext::val[node]
```

or, for lvalue expressions:

```text
LoweringContext::addr[node]
```

## Statement Mode

Statement hooks run when a statement node is explicitly dispatched.

Statement opcodes are responsible for lowering child expressions and child
statements in the correct order, usually through the callbacks stored in
`LoweringContext`.

## Current Expression Opcodes

| Opcode | Purpose |
|---|---|
| `emit_const_cstr` | emit Pascal-style string literal input as a C string pointer value |
| `emit_const_i1` | emit boolean constant |
| `emit_number_const` | emit integer or real numeric constant using semantic type/constant information |
| `load_symbol_value` | load identifier value or address using resolved semantic symbol and role |
| `emit_unary_op` | lower unary operator |
| `emit_binary_op` | lower binary operator |
| `emit_call` | lower function-call expression |
| `lower_array_access` | lower array element access |
| `lower_field_access` | lower record field access |
| `lower_deref` | lower pointer dereference |
| `lower_address_of` | lower address-of expression |
| `lower_nil` | lower nil pointer literal |
| `lower_set_literal` | lower set literal |
| `emit_raw_cstr` | emit raw C string pointer for languages using plain `char*` strings |
| `emit_f64_const` | emit f64 constant for languages without semantic typing |
| `emit_f64_unary` | lower f64 unary operation |
| `emit_f64_binary` | lower f64 binary/logical/relational operation |
| `load_f64_var` | load or address name-based f64 variable |
| `lower_bubas_array_access` | lower BUBAS array element access |
| `lower_bubas_string_literal` | lower BUBAS string literal |
| `lower_bubas_identifier` | lower BUBAS identifier, including string variables |
| `lower_bubas_binary_op` | lower BUBAS binary op, including string concat/compare |
| `lower_bubas_string_unary_fn` | lower BUBAS string-returning unary function |
| `lower_bubas_string_arg_numeric_fn` | lower BUBAS numeric function taking string argument |

## Current Statement Opcodes

| Opcode | Purpose |
|---|---|
| `lower_assign` | lower typed assignment |
| `lower_sequence_stmts` | lower a statement sequence |
| `lower_call_stmt` | lower procedure call, including builtin read/write dispatch |
| `alloca_decl_idents` | allocate storage for declaration identifiers |
| `lower_if` | lower if/else statement |
| `lower_while` | lower while loop |
| `lower_repeat` | lower repeat-until loop |
| `lower_for` | lower Pascal for loop |
| `lower_loop_ctrl` | lower break/continue-like loop control |
| `lower_case` | lower case statement |
| `emit_goto` | emit goto branch |
| `lower_label_entry` | lower label entry point |
| `lower_program` | lower program root |
| `lower_unit` | lower unit root |
| `lower_routine_decl` | lower procedure/function declaration |
| `lower_new_stmt` | lower heap allocation statement |
| `lower_dispose_stmt` | lower heap dispose statement |
| `lower_sm_for` | lower state-machine FOR statement |
| `lower_sm_next` | lower state-machine NEXT statement |
| `lower_sm_program` | lower BASIC-style state-machine program |
| `lower_sm_goto` | lower state-machine GOTO |
| `lower_sm_gosub` | lower state-machine GOSUB |
| `lower_sm_return` | lower state-machine RETURN |
| `lower_basic_if` | lower BASIC IF/THEN |
| `lower_f64_assign` | lower f64 assignment |
| `lower_basic_stop` | lower BASIC STOP |
| `lower_basic_print` | lower BASIC PRINT |
| `lower_basic_program` | lower BASIC program block |
| `lower_bubas_dim` | lower BUBAS DIM allocation |
| `lower_bubas_assign` | lower BUBAS assignment |

## Common Args

Most args are field-name strings that identify AST child or scalar fields:

```json
{
  "lhsField": "LHS",
  "rhsField": "RHS",
  "roleField": "role"
}
```

Some opcodes accept maps for runtime dispatch:

```json
{
  "writeFns": {
    "integer": "write_i64",
    "real": "write_f64"
  },
  "newlineFn": "write_newline"
}
```

The dynamic interpreter extracts these values at runtime. The generated emitter
bakes the same values into generated C++ calls.

## Shared Implementation Contract

Every opcode ultimately calls one shared implementation:

```text
bucle::lower::ops::impl_*
```

The implementation receives:

* `LoweringContext&`
* current AST node
* opcode-specific field names and literal values

## Unsupported Current Hook Step

`invoke_hook` is not part of the current expression or statement opcode sets.

Although some validation code still references `invoke_hook`, packages using it
as a step are rejected as unsupported. Current lowering packages should use
supported declarative opcodes.

## Adding an Opcode

Add every new opcode to all required sites:

| Site | Required change |
|---|---|
| `validator.cpp` | add opcode to the correct mode set |
| `interpreter.cpp` | extract JSON args and call shared impl |
| `emit_lower_package.cpp` | emit generated C++ call |
| `lower_ops.hpp` | declare shared impl |
| `lower_ops.cpp` | implement shared behavior |
| `<lang>_lower.json` | map node hook to opcode |

Then regenerate, rebuild, and run dynamic/hardcoded parity validation.
