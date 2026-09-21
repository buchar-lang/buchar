<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BIR Runtime Helpers

This document describes how runtime helpers appear around BIR.

## Source Files

* `src/compiler/lowering/bir_to_llvm.cpp`
* `src/compiler/backend/runtime/llvm_runtime.cpp`
* `src/cli/cmd/compile_engine.cpp`
* `include/bucle/compiler/bir/module.hpp`
* Pascalli BIR goldens under `tests/pascalli/cases/compile/*/expected.bir`

## Runtime Helper Forms

Runtime support can appear in two forms:

* BIR declaration stubs emitted by AST -> BIR lowering
* LLVM helper definitions materialized after BIR -> LLVM lowering

## BIR Declaration Stubs

Language lowering may insert declaration-only BIR functions for runtime calls.

Example:

```text
func write_i64(): void {
}
```

These have no basic blocks. BIR -> LLVM emits them as external declarations.

Common examples visible in current Pascalli BIR dumps include:

* `pascal_strings_init`
* `pascal_string_from_literal`
* `write_i64`
* `write_f64`
* `write_bool`
* `write_cstr`
* `write_newline`

## Heap and ARC Runtime Calls

Some BIR opcodes lower directly to runtime helper calls:

| BIR opcode | LLVM/runtime behavior |
|---|---|
| `New` | calls `malloc` with the lowered pointee type allocation size |
| `Dispose` | calls `free` |
| `ArcRetain` | calls `bucle_arc_retain` |
| `ArcRelease` | calls `bucle_arc_release` |

String-related lowering currently uses ARC helpers in the emitted BIR and
runtime materialization in the LLVM layer.

## Runtime Materialization

After BIR -> LLVM lowering, the compile engine calls:

```text
materializeBuiltinRuntime
```

This adds runtime helper definitions required by the emitted program.

## Unit Module Linkage

For unit modules, runtime helper definitions are demoted to internal linkage
unless they are exported.

This prevents duplicate runtime helper definitions when a program object links
with one or more unit object files.

The linkage rule is applied in two places:

* BIR functions are assigned linkage during BIR -> LLVM function creation.
* Runtime functions added after lowering are adjusted in the compile engine.
