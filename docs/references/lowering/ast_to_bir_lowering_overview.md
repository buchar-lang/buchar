<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# AST to BIR Lowering Overview

AST -> BIR lowering consumes the source-shaped AST plus semantic facts and
emits `bucle::bir::Module`.

```text
AST + sem::Context
-> language-aware lowering
-> bir::Module
```

## Source Files

* `include/bucle/compiler/dyn-lower/execution.hpp`
* `src/compiler/dyn-lower/execution.cpp`
* `include/bucle/compiler/lowering/ast_to_bir.hpp`
* `src/compiler/lowering/ast_to_bir.cpp`
* `include/bucle/compiler/lowering/context.hpp`
* `include/bucle/compiler/lowering/ops/lower_ops.hpp`
* `src/compiler/lowering/ops/lower_ops.cpp`
* `languages/pascalli/lowering/pascalli_lower.json`
* `languages/pascalli/interface/src/lowering_entrypoint.cpp`
* `languages/pascalli/interface/src/pascalli_control_panel.cpp`

## Role

Lowering is where language-shaped AST plus semantic side tables become
execution-oriented BIR:

* functions
* basic blocks
* temporaries
* memory slots
* calls
* branches
* runtime helper declarations

Semantic policy should already be resolved before this stage.

## Lowering Context

Shared Tier A and Tier B lowering uses:

```cpp
bucle::lower::LoweringContext
```

It contains:

* target BIR module
* BIR builder
* optional semantic context
* per-node value and address maps
* symbol storage slots
* current BIR function
* loop stack
* symbol-to-function map
* label blocks
* traversal callbacks for dynamic/generated recursive lowering

Language-specific state belongs in a subclass under the language tree. BUBAS
uses `bucle::langs::bubas::lowering::Context` for named slots, arrays, strings,
loop records, and state-machine registers.

## Execution Front Door

The compile engine calls:

```text
runLoweringPipeline(root, options, birModule, err)
```

`LoweringExecutionOptions` selects:

* language key
* dynamic or hardcoded mode
* lowering contract path
* semantic context pointer
* whether null semantics are allowed

## Dynamic Path

Dynamic lowering requires:

* registered `DynamicLowerFn`
* semantic context, unless `allowNullSem` is true
* prebuilt lowering package or JSON lowering contract path

Flow:

```text
runLoweringPipeline
-> registered DynamicLowerFn
-> LoweringContext
-> LoweringInterpreter
-> LoweringPackage nodeHooks
-> shared impl_* lowering ops
-> optional language Tier C dispatcher
-> bir::Module
```

Pascalli registers its dynamic lowerer in:

```text
languages/pascalli/lowering/src/dynamic_lowerer.cpp
```

## Hardcoded Path

Hardcoded lowering requires a registered AST -> BIR lowerer:

```text
registerAstToBirLowerer(languageKey, fn)
```

Flow:

```text
runLoweringPipeline
-> lowerASTtoBIR
-> registered language entrypoint
-> generated_lower_entry
-> GeneratedLowerer
-> shared impl_* lowering ops or emitted language Tier C calls
-> bir::Module
```

Pascalli registers the hardcoded entrypoint in:

```text
languages/pascalli/interface/src/pascalli_control_panel.cpp
```

## Shared Opcode Layer

The dynamic interpreter and generated lowerer both call functions under:

```cpp
namespace bucle::lower::ops
```

This shared operation layer is the main parity mechanism for Tier A and Tier B
ops. Tier C ops remain parity-safe by calling the same language-owned
implementation from the dynamic dispatcher and generated hardcoded engine.

See
[`Semantic and Lowering Wiring`](../architecture/semantic_and_lowering_wiring.md)
for the PASCALLI and BUBAS maps.

## BIR Output

The output is a mutable `bir::Module` passed into the lowering pipeline.

After lowering, the compile engine can:

* verify BIR
* print BIR
* run BIR passes
* emit textual BIR
* lower BIR to LLVM
