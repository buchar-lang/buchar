<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# LLVM Runtime Materialization

This document describes built-in runtime helper materialization after BIR ->
LLVM lowering.

## Source Files

* `include/bucle/compiler/backend/runtime/llvm_runtime.hpp`
* `src/compiler/backend/runtime/llvm_runtime.cpp`
* `src/cli/cmd/compile_engine.cpp`

## Entry Point

```cpp
void materializeBuiltinRuntime(llvm::Module& module);
```

The compile engine calls this after `lowerBIRtoLLVM` and before final artifact
emission.

## Materialization Rule

Runtime helpers are lazy.

Each `define*BodyIfNeeded` helper checks whether the LLVM function exists and
has no body. If so, it fills in the function body. If the function is absent or
already defined, it does nothing.

This lets BIR lowering declare only the helpers a program actually uses.

## Runtime Helper Groups

| Group | Examples |
|---|---|
| console output | `write_i64`, `write_f64`, `write_bool`, `write_cstr`, `write_char_i64`, `write_newline` |
| console input | `read_line`, `read_i64`, `read_f64` |
| numeric builtins | `pascal_abs_i64`, `pascal_abs_f64`, `pascal_sqrt`, `pascal_trunc`, `pascal_round`, `pascal_ord_bool` |
| Pascal strings | `pascal_strings_init`, `pascal_string_alloc`, `pascal_string_from_literal`, `pascal_string_concat`, `pascal_string_copy`, `pascal_string_length`, `pascal_string_pos`, `pascal_string_eq`, `pascal_string_insert`, `pascal_string_delete` |
| sets | `pascal_set_fill_range` |
| ARC | `bucle_arc_register_type`, `bucle_arc_alloc`, `bucle_arc_retain`, `bucle_arc_release`, `bucle_arc_type_id`, `bucle_arc_refcount`, `bucle_arc_type_desc` |
| BUBAS output | `bubas_print_number`, `bubas_print_string`, `bubas_print_newline`, `bubas_print_tab` |
| BUBAS numeric/string | `bubas_pow`, `bubas_string_alloc`, `bubas_string_from_cstr`, `bubas_string_concat`, `bubas_chr`, `bubas_str_fn`, `bubas_code`, `bubas_val`, `bubas_string_cmp` |

## External C Runtime Dependencies

Materialized helpers may declare or call C runtime/library functions such as:

* `printf`
* `scanf`
* `malloc`
* `free`
* `memcpy`
* `memmove`
* `realloc`
* `sqrt`
* `trunc`
* `round`
* `pow`
* `snprintf`
* `atof`
* `strcmp`

Windows executable linking currently includes CRT default libraries in the LLD
COFF link path.

## String Runtime

Pascalli strings use a `PascalString` struct represented in LLVM as:

```text
{ i64 len, i64 cap, ptr data }
```

String allocation is ARC-managed. Initialization functions such as
`pascal_strings_init` register string type descriptors and are designed to be
idempotent.

## ARC Runtime

ARC helpers manage reference-counted payloads. String allocation routines call
ARC allocation, retain/release operations lower to `bucle_arc_retain` and
`bucle_arc_release`, and type descriptors support destructor callbacks.

## Unit Module Note

Runtime helper definitions are materialized after BIR function linkage has
already been assigned. For unit modules, the compile engine performs an
additional pass to demote defined non-exported runtime helpers to internal
linkage.
