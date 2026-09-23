<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Runtime Helpers

## Sources of Truth

* `src/compiler/backend/runtime/llvm_runtime.cpp`
* `languages/pascalli/runtime/pascalli_string_rt.c`
* `languages/pascalli/runtime/pascalli_abi.json`
* `languages/pascalli/lowering/src/context.cpp`
* `languages/pascalli/lowering/pascalli_lower.json`
* `src/compiler/lowering/ops/lower_ops.cpp`

Pascalli runtime helpers are declared during BIR lowering and body-filled during
LLVM backend materialization by `materializeBuiltinRuntime`.

## I/O Helpers

Lowering may declare:

| Helper | Purpose |
| --- | --- |
| `write_i64` | Print integer-like values with `%lld`. |
| `write_f64` | Print real values with `%g`. |
| `write_bool` | Print `true` or `false`. |
| `write_cstr` | Print Pascal string payload data. |
| `write_char_i64` | Print integer as a character. |
| `write_newline` | Print newline. |
| `read_i64` | Read integer through `scanf`. |
| `read_f64` | Read real through `scanf`. |
| `read_line` | Read a line into a static buffer. |

`languages/pascalli/lowering/src/context.cpp` declares these functions for the
legacy hardcoded visitor path. The shared lowering ops declare equivalent helpers
for dynamic and generated hardcoded lowering.

## Numeric Builtin Helpers

The backend materializes Pascal numeric builtin helpers on demand:

* `pascal_abs_i64`
* `pascal_abs_f64`
* `pascal_sqrt`
* `pascal_trunc`
* `pascal_round`
* `pascal_ord_bool`

Some helpers delegate to C math functions such as `sqrt`, `trunc`, and `round`.

## String Helpers

Pascalli strings use a `PascalString` runtime struct with length, capacity, and
data pointer fields. The backend materializes helpers such as:

* `pascal_string_alloc`
* `pascal_string_ensure`
* `pascal_string_free`
* `pascal_string_from_literal`
* `pascal_string_concat`
* `pascal_string_copy_heap`
* `pascal_string_copy`
* `pascal_strings_init`
* `pascal_string_arc_destructor`
* `pascal_string_length`
* `pascal_string_pos`
* `pascal_string_eq`
* `pascal_string_insert`
* `pascal_string_delete`

String allocation is ARC-backed and lazily initializes the Pascal string type
descriptor. A null heap-string handle is the canonical default empty value:
read, compare, copy, concatenate, and output helpers treat it as a zero-length
string without allocating. Mutating helpers use `pascal_string_ensure` to
materialize writable empty storage only when needed.

## Set Helpers

The runtime contains set support helpers such as `pascal_set_fill_range`. Set
literal and set operation lowering should be checked against shared lowering ops
and semantic set typing before changing backend runtime behavior.

## ARC Helpers

Pascalli strings use the shared BUCLE ARC runtime when string functions are
declared. `materializeBuiltinRuntime` fills ARC helpers after language string
helpers so all declarations are visible:

* `bucle_arc_register_type`
* `bucle_arc_alloc`
* `bucle_arc_retain`
* `bucle_arc_release`
* `bucle_arc_type_id`
* `bucle_arc_refcount`
* `bucle_arc_type_desc`
