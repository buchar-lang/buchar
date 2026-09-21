<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Builtin Procedures and Functions

## Sources of Truth

* `languages/bubas/grammar/modules/`
* `languages/bubas/lowering/src/bubas_lower_ops.cpp`
* `languages/bubas/lowering/src/bubas_runtime.cpp`
* `languages/bubas/lowering/src/package.cpp`
* `src/compiler/lowering/ops/lower_ops.cpp`
* `src/compiler/backend/runtime/llvm_runtime.cpp`
* `docs/todo.md`

## Statement-Level Builtins

| Construct | Runtime/lowering behavior |
| --- | --- |
| `PRINT` | Emits number, string, newline, and tab helper calls. |
| `STOP` | Emits a return terminator from `main`. |
| `GOTO` | Stores target line in `pc` and dispatches. |
| `GOSUB` | Pushes return line on stack, stores target `pc`, dispatches. |
| `RETURN` | Pops stack into `pc` and dispatches. |
| `FOR` / `NEXT` | Uses precomputed loop records and runtime line dispatch. |
| `DIM` | Allocates numeric array storage and records dimensions. |
| `INPUT` | Reads a numeric or string value into the target slot. |

## Expression Builtins

| Construct | Runtime/lowering behavior |
| --- | --- |
| `^` | Calls `bubas_pow`. |
| `CHR$` | Calls `bubas_chr`. |
| `STR$` | Calls `bubas_str_fn`. |
| `CODE` | Calls `bubas_code`. |
| `VAL` | Calls `bubas_val`. |
| string `+` | Calls `bubas_string_concat`. |
| string comparisons | Call `bubas_string_cmp`, then compare result. |
| `DEF FN` and user calls | Lower to generated BIR functions and calls. |
| numeric unary functions | Lower through `lower_bubas_numeric_unary_fn`. |
| `RND` | Calls the BUBAS random-number helper. |

`INPUT`, the tested math functions, `RND`, and `DEF FN` are active compile/runtime
features when covered by active cases. Query current feature coverage and skips
with [Live Repository Inventory](../../../references/development/live_repository_inventory.md).
