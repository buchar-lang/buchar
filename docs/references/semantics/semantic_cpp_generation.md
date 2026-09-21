<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Semantic C++ Generation

This document describes how semantic JSON packages are emitted as native C++
semantic passes.

## Source Files

* `src/tools/bucle/commands/gen_command.cpp`
* `include/bucle/gen/emit_sem_passes.hpp`
* `src/gen/emit_sem_passes.cpp`
* `languages/pascalli/sem/src/package.cpp`
* `languages/pascalli/sem/src/passes.cpp`
* `languages/pascalli/sem/include/bucle/langs/pascalli/sem/package.hpp`
* `languages/pascalli/sem/include/bucle/langs/pascalli/sem/passes.hpp`

## Generation Flow

```text
bucle gen sem --language <lang>
-> load semantic JSON
-> validate SemanticPackage
-> emit package.hpp/package.cpp
-> emit passes.hpp/passes.cpp
```

Generated files are written under the package `generatedOutRoot`, commonly:

```text
out/generated/languages/<lang>/sem
```

Stable language trees may contain submitted generated semantic code under:

```text
languages/<lang>/sem
```

## Generated Package

Generated package code materializes a `SemanticPackage` in C++ and exposes a
getter such as:

```cpp
const ::bucle::sem::SemanticPackage& get_pascalli_semantic_package();
```

This preserves the same package model used by the dynamic interpreter.

## Generated Passes

Generated pass code emits native AST pass classes and rule dispatch logic.

For each matched rule, generated C++ builds:

```cpp
::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
```

Then it calls the shared semantic opcode implementations:

```text
impl_sem_create_scope
impl_sem_declare_symbol
impl_sem_bind_identifier
impl_sem_apply_binary_operator_typing
...
```

This means dynamic interpretation and generated C++ execution share the same
semantic mutation logic.

## Hook Generation

The generator emits calls for `hook_call` opcodes through the language-keyed
state hook registry:

```text
registerSemStateHook(language, hookName, fn)
```

Language hook scaffolding is created by init wiring templates.

## Source Mode

Semantic source selection is controlled by:

```text
BUCLE_LANG_<LANG>_SEM_SOURCE=Dev|Stable
```

`Dev` uses generated semantic C++ from `out/generated/languages/<lang>/sem`.

`Stable` uses semantic C++ from `languages/<lang>/sem`.

## Parity Requirement

Generated semantic passes must call the same `impl_sem_*` operations as the
dynamic interpreter. A behavioral change in an opcode belongs in the shared
semantic opcode implementation when both paths should observe it.
