<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Lowering Hooks Reference

BUCHAR lowering is mostly JSON node hooks plus handwritten Tier C op functions.
The JSON hook table in `buchar_lower.json` is canonical for node-to-op mapping.

## Handwritten Boundary

Permanent handwritten files include:

* `languages/buchar/lowering/src/lower_ops.cpp`
* `languages/buchar/lowering/include/bucle/langs/buchar/lowering/lower_ops.hpp`
* `languages/buchar/lowering/src/lower_hooks.cpp`
* `languages/buchar/lowering/src/dynamic_lowerer.cpp`
* `languages/buchar/lowering/src/context.cpp`
* `languages/buchar/lowering/src/buchar_runtime.cpp`

Generated files such as `lowering_engine.cpp` and `package.cpp` must be
regenerated from `buchar_lower.json`.

## Extension Registration

`lowering_registry.generated.cpp` registers the BUCHAR dynamic lowerer, opcode
dispatcher, Tier C opcode names, and runtime registrar. Do not add BUCHAR opcode
logic to generic core lowering unless it is genuinely language-agnostic.
