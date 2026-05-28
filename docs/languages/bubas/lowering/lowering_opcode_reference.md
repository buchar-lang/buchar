# BUBAS Lowering Opcode Reference

## Sources of Truth

* `languages/bubas/lowering/src/package.cpp`
* `src/compiler/dyn-lower/validator.cpp`
* `src/compiler/dyn-lower/interpreter.cpp`
* `src/gen/emit_lower_package.cpp`
* `src/compiler/lowering/ops/lower_ops.cpp`

## Opcodes Used by BUBAS

| Opcode | Purpose |
| --- | --- |
| `emit_f64_const` | Emit numeric literal as `f64`. |
| `emit_f64_unary` | Emit unary numeric `+`, `-`, and boolean-style `not`. |
| `lower_bubas_string_literal` | Build an ARC-managed BUBAS string from a literal. |
| `lower_bubas_identifier` | Load or address numeric/string variable by name and role. |
| `lower_bubas_binary_op` | Emit numeric arithmetic, comparisons, string concat, and string comparisons. |
| `lower_bubas_assign` | Store numeric or string assignment target, releasing old string values. |
| `lower_basic_print` | Emit PRINT item traversal and runtime calls. |
| `lower_basic_stop` | Emit program return terminator. |
| `lower_basic_if` | Emit line-style IF/THEN branch. |
| `lower_sm_program` | Build the line-number state-machine program. |
| `lower_sm_goto` | Store target line in `pc` and branch to dispatch. |
| `lower_sm_gosub` | Push return line and dispatch to subroutine target. |
| `lower_sm_return` | Pop return line and dispatch. |
| `lower_sm_for` | Initialize FOR variable, bounds, step, and vacuity branch. |
| `lower_sm_next` | Step variable and branch to loop body or post-loop line. |
| `lower_bubas_dim` | Allocate flat numeric array storage and record dimensions. |
| `lower_bubas_array_access` | Compute 1-based row-major array offset and load/address element. |
| `lower_bubas_string_unary_fn` | Lower `CHR$` and `STR$`. |
| `lower_bubas_string_arg_numeric_fn` | Lower `CODE` and `VAL`. |
| `lower_sequence_stmts` | Lower a sequence field as statements. |

## Canonical Opcode Sites

Every BUBAS opcode used in `package.cpp` must be legal in:

* `src/compiler/dyn-lower/validator.cpp`;
* `src/compiler/dyn-lower/interpreter.cpp`;
* `src/gen/emit_lower_package.cpp`.

The implementation belongs in `src/compiler/lowering/ops/lower_ops.cpp`.

## BUBAS-Specific Context Fields

BUBAS opcodes use these `bubas::lowering::Context` fields (SEP-3c; no longer in `LoweringContext`):

* `namedSlots`
* `strSlots`
* `arraySlots`
* `arrayDims`
* `isStr`
* `forLoops`
* `allocaBlock`
* `pcSlot`
* `gosubStk`
* `gosubSp`
* `smDispatch`
* `smNextLine`
