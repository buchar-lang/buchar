<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Lowering Contract

This document describes the current lowering contract in BUCLE as it is used by the shared compiler pipeline and by the Pascalli frontend.

## Pipeline

The current conceptual pipeline is:

```text
source text
-> AST
-> semantic analysis context
-> BIR
-> LLVM IR
-> object / executable
```

The important boundary is:

* AST stays source-oriented and language-shaped
* semantic analysis computes reusable facts over the AST
* BIR is BUCLE's Internal Representation and is the first execution-oriented IR
* LLVM IR is the backend realization layer

## AST stage

The AST stage is language-specific.

For Pascalli, the AST node classes are generated from `languages/pascalli/ast/pascalli_ast.json` and are then used by:

* AST Engine based AST construction
* semantic passes
* lowering visitors
* AST printers and tooling

The lowering contract does not require a separate semantic tree.

## Semantic stage

Semantic analysis produces a shared `bucle::sem::Context`.

That context contains AST-keyed semantic tables such as:

* `owningScope`
* `resolvedSymbol`
* `resolvedType`
* `resolvedCall`
* `valueCategory`
* `constValue`

### Two semantic execution backends

BUCLE currently supports two semantic execution backends.

#### Dynamic mode

In `bucle --mode dynamic`, semantic analysis is driven by:

* `manifest.json`
* `sem.main`
* the language semantic JSON package

The JSON package is loaded into a shared `SemanticPackage`, validated, an execution order is resolved, and the package is interpreted over the AST.

#### Hardcoded mode

In `--mode hardcoded`, semantic analysis runs native C++ semantic passes.

Those native passes may come from:

* handwritten stable semantic sources
* generated semantic C++ sources in Dev mode

Both backends produce the same `bucle::sem::Context` shape, and AST -> BIR lowering consumes that shared result.

## AST -> BIR contract

AST -> BIR lowering is language-specific, but it does not own semantic analysis.

The lowerer receives:

* the source-shaped AST
* semantic facts through `bucle::sem::Context`

The lowerer is responsible for making execution explicit in BIR:

* basic blocks
* values
* calls
* memory operations
* terminators

The lowerer should not re-derive meaning that already belongs in semantic analysis.

Examples of facts the lowerer should consume from semantics:

* identifier bindings
* builtin call classification
* resolved types
* constant facts

## BIR stage

BIR is the shared execution-oriented IR.

It is the boundary where:

* control flow becomes explicit
* values and temporaries become explicit
* memory and call behavior become explicit

BIR is shared across frontends. Language policy belongs before BIR, not inside BIR itself.

## LLVM stage

LLVM lowering consumes BIR and emits LLVM IR.

This layer is shared infrastructure. Its job is to:

* translate BIR operations to LLVM IR
* materialize the runtime layer required by the emitted program
* emit `.ll`, `.bc`, `.obj`, or `.exe`

Language-specific semantic policy should already be resolved before this point.

## Manifest-driven dynamic path

For dynamic compilation, the contract chain is:

```text
manifest.json
-> syntax contract
-> AST
-> sem.main
-> SemanticPackage
-> semantic interpretation
-> BIR
-> LLVM IR
```

The semantic JSON package is therefore part of the lowering contract: it defines how the semantic context is produced before AST -> BIR lowering begins.

## Generated native path

For native generated semantics, the contract chain is:

```text
manifest.json
-> sem.main
-> SemanticPackage
-> bucle gen sem
-> generated C++ semantic passes
-> hardcoded semantic execution
-> BIR
-> LLVM IR
```

This means the semantic JSON contract is the source of truth for both:

* dynamic semantic interpretation
* generated native semantic passes

## Current Pascalli subset

In the current Pascalli implementation, the lowering contract is already semantic-aware for:

* scope-aware declaration and name resolution
* builtin `write` / `writeln` classification
* basic scalar types
* identifier loads
* assignments
* typed scalar output

The semantic parity harness under `tests/pascalli/cases/compile` validates that dynamic and hardcoded semantic execution produce matching:

* semantic dumps
* BIR
* LLVM IR
* executable stdout
