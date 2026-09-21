<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Builtin Procedures and Functions

## Sources of Truth

* `languages/pascalli/sem/pascalli_sem.json`
* `languages/pascalli/lowering/pascalli_lower.json`
* `src/compiler/lowering/ops/lower_ops.cpp`
* `src/compiler/backend/runtime/llvm_runtime.cpp`

## Builtin Binding

Pascalli builtin names are bound by the semantic `builtins` and `valueBuiltins`
tables. User symbols take precedence; builtin binding only applies when no user
symbol has already resolved the callee.

## Procedures

| Builtin | Current lowering/runtime role |
| --- | --- |
| `write` | Emits typed write helper calls without newline. |
| `writeln` | Emits typed write helper calls and then `write_newline`. |
| `read` | Reads into variable arguments using type-specific read helpers. |
| `readln` | Same read behavior; line-draining is handled by helper behavior. |
| `insert` | String mutation helper, backed by Pascal string runtime. |
| `delete` | String mutation helper, backed by Pascal string runtime. |

## Value and Function Builtins

| Builtin | Semantic return rule |
| --- | --- |
| `inputln` | `string` |
| `abs` | argument 0 type |
| `sqr` | argument 0 type |
| `trunc` | `integer` |
| `round` | `integer` |
| `sqrt` | `real` |
| `pred` | argument 0 type |
| `succ` | argument 0 type |
| `ord` | `integer` |
| `chr` | `char` |
| `length` | `integer` |
| `concat` | `string` |
| `copy` | `string` |
| `pos` | `integer` |

## Type Dispatch

Output dispatch is type-driven. Integer-like and subrange values use integer
printing, real values use real printing, booleans use boolean printing, strings
use Pascal string printing, and chars use `write_char_i64`.

If a builtin's behavior is wrong, check the semantic binding and return type
first, then the lowering op, then backend runtime materialization.
