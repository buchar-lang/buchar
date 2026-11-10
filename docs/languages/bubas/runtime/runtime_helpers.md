<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Runtime Helpers

## Sources of Truth

* `src/compiler/backend/runtime/llvm_runtime.cpp`
* `languages/bubas/lowering/src/bubas_runtime.cpp`
* `languages/bubas/runtime/bubas_rt.c`, `languages/bubas/runtime/bubas_string_rt.c`
* `languages/bubas/lowering/src/context.cpp`
* `languages/bubas/lowering/src/package.cpp`
* `src/compiler/lowering/ops/lower_ops.cpp`

BUBAS runtime helpers are declared during BIR lowering and materialized inside
LLVM IR by the callback registered in
`languages/bubas/lowering/src/bubas_runtime.cpp`.
`languages/bubas/runtime/bubas_rt.c` and `bubas_string_rt.c` are BUBAS's runtime
fragments: C sources declared by `bucle_add_runtime_fragment` in
`CMakeLists.txt` and registered by that callback.

## Print and Numeric Helpers

| Helper | Purpose |
| --- | --- |
| `bubas_print_number` | Print `double` with `%g`. |
| `bubas_print_string` | Print BUBAS string data. |
| `bubas_print_newline` | Print newline. |
| `bubas_print_tab` | Print tab-like separator output. |
| `bubas_pow` | Delegate exponentiation to `pow`. |

The C runtime version tracks comma tab zones with a static column counter. The
LLVM-materialized helper currently uses a pragmatic tab-character approximation.

## String Helpers

BUBAS strings are ARC-managed runtime objects with `{ i64 len, i8* data }`
payload shape. Current LLVM-materialized helpers include:

* `bubas_string_from_cstr`
* `bubas_string_concat`
* `bubas_chr`
* `bubas_str_fn`
* `bubas_code`
* `bubas_val`
* `bubas_string_cmp`
* `bubas_string_alloc`
* `bubas_strings_init`
* `bubas_string_arc_destructor`

String allocation lazily initializes the BUBAS string ARC type descriptor.

## ARC Helpers

BUBAS string runtime uses the shared BUCLE ARC helpers:

* `bucle_arc_register_type`
* `bucle_arc_alloc`
* `bucle_arc_retain`
* `bucle_arc_release`

The backend fills ARC helper bodies after all language string helpers have had a
chance to declare their ARC dependencies.
