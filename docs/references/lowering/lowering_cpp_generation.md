<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Lowering C++ Generation

This document describes how lowering JSON packages are emitted as native C++
lowering code.

## Source Files

* `src/tools/bucle/commands/gen_command.cpp`
* `include/bucle/gen/emit_lower_package.hpp`
* `src/gen/emit_lower_package.cpp`
* `src/gen/templates/lower/engine_class_frame_end.tpl`
* `languages/pascalli/lowering/src/package.cpp`
* `languages/pascalli/lowering/src/lowering_engine.cpp`
* `languages/pascalli/lowering/include/bucle/langs/pascalli/lowering/package.hpp`
* `languages/pascalli/lowering/include/bucle/langs/pascalli/lowering/lowering_engine.hpp`

## Generation Flow

```text
bucle gen lower --language <lang>
-> load lowering JSON
-> validate LoweringPackage
-> emit package.hpp/package.cpp
-> emit lowering_engine.hpp/lowering_engine.cpp
```

Generated output is normally written under:

```text
out/generated/languages/<lang>/lowering
```

## Generated Package

The generated package C++ materializes a `LoweringPackage` and exposes:

```cpp
const ::bucle::lower::LoweringPackage& get_<lang>_lowering_package();
```

It also registers the package with:

```text
registerPrebuiltLoweringPackage
```

This lets dynamic lowering use the compiled package instead of loading JSON
from disk when the generated package is linked.

## Generated Engine

The generated engine emits a `GeneratedLowerer` class.

It mirrors the interpreter structure:

* post-order expression traversal
* statement dispatch
* AST type-name matching
* traversal callbacks stored on `LoweringContext`
* one `exec_<NodeType>` method per node hook

Each generated `exec_` method calls shared lowering opcode implementations for
Tier A and Tier B ops:

```text
::bucle::lower::ops::impl_*
```

For Tier C ops, `emit_lower_package.cpp` has a language supplement that emits a
direct call into the language-owned op library. BUBAS uses:

```text
::bucle::langs::bubas::lowering::ops::impl_*
```

The generated BUBAS engine is typed on
`::bucle::langs::bubas::lowering::Context`.

## Entry Point

Generated engines expose:

```cpp
void generated_lower_entry(
    const ast::BaseASTNode& root,
    bir::Module& mod,
    const sem::Context* sem);
```

Language interface code wraps this as the registered AST -> BIR entrypoint.

For Pascalli:

```text
languages/pascalli/interface/src/lowering_entrypoint.cpp
```

## Parity Requirement

Generated lowering must remain behaviorally equivalent to dynamic lowering.

When adding or changing a Tier A shared lowering opcode, update all relevant
sites together:

* `src/compiler/dyn-lower/validator.cpp`
* `src/compiler/dyn-lower/interpreter.cpp`
* `src/gen/emit_lower_package.cpp`
* `include/bucle/compiler/lowering/ops/lower_ops.hpp`
* `src/compiler/lowering/ops/lower_ops.cpp`
* language lowering JSON

An opcode missing from the emitter produces generated C++ without the intended
operation.

For Tier C ops, update the language op implementation, dynamic validator
allowlist, dynamic dispatcher, language JSON mapping, and the language emitter
supplement together.
