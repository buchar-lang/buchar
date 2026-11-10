<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Compiler Pipeline Overview

The BUCLE compiler pipeline separates source-language frontend work from shared
execution representation and backend realization.

```text
source text
-> lexer
-> syntax / parser
-> AST Engine
-> AST
-> [BUCHAR] Symbolic VM: symbolic-eliminate rewrites the AST
-> semantic analysis context
-> [BUCHAR] symbolic-render writes back type-dependent results
-> BIR
-> LLVM IR, optimised by the middle end above -O 0
-> object / executable, or in-memory ORC execution
```

For a reader outside the repository, the four
[technology pages](../../technology/front_end.md) tell the same story in prose:
the front end, the semantic layer and BIR, the LLVM back end, and the JIT.

Related references:

* [Dynamic vs Hardcoded Modes](dynamic_vs_hardcoded_modes.md)
* [Source of Truth Map](source_of_truth_map.md)
* [Parity and Validation](parity_and_validation.md)
* [BIR Module Model](../bir/bir_module_model.md)
* [BIR to LLVM Overview](../llvm/bir_to_llvm_overview.md)

## Source Files

* `src/cli/cmd/compile_engine.cpp`
* `src/cli/cmd/parse_engine.cpp`
* `src/cli/cmd/lex_engine.cpp`
* `include/bucle/compiler/frontend/lang/provider.hpp`
* `include/bucle/compiler/sem/`
* `include/bucle/compiler/bir/`
* `src/compiler/dyn-lower/`
* `src/compiler/lowering/bir_to_llvm.cpp`
* `src/compiler/backend/llvm/pipeline.cpp`
* `src/compiler/backend/llvm/opt_pipeline.cpp`
* `src/compiler/backend/runtime/runtime_module.cpp`
* `languages/buchar/sem/src/symbolic_pass.cpp`
* `src/compiler/backend/llvm/jit.cpp`

## Stage Responsibilities

Frontend stages produce a source-oriented AST.

Semantic analysis produces `bucle::sem::Context`, including scope, symbol,
type, call, value-category, and constant facts.

AST -> BIR lowering consumes the AST and semantic context, then emits
`bir::Module`.

BIR -> LLVM lowering consumes BIR and emits backend artifacts.

## Stage Map

| Stage | Input | Output | Main Responsibility |
| --- | --- | --- | --- |
| lex | source text | token stream | classify terminals and delimiters using the language lexer spec |
| parse / syntax | token stream | AST construction actions | apply grammar rules and AST assembler instructions |
| AST engine | AST construction actions | AST | build language-scoped AST nodes and attach fields/children |
| Symbolic VM (BUCHAR) | AST | AST | `symbolic-eliminate` evaluates every symbolic operator at compile time and replaces it with ordinary source-shaped AST, before scopes are built; `symbolic-render` writes back the few results that need a resolved type |
| semantic analysis | AST | `sem::Context` | populate scopes, symbols, types, calls, constants, and value categories |
| AST -> BIR lowering | AST plus `sem::Context` | `bir::Module` | turn source-oriented AST meaning into execution-oriented BIR |
| BIR -> LLVM | `bir::Module` | LLVM module | map BIR types, values, blocks, calls, and runtime references to LLVM IR |
| runtime materialisation | program | one runtime module | link the runtime fragments a program uses into exactly one runtime module (P5) |
| middle end | LLVM module | LLVM module | the same `default<On>` pass pipeline for ahead-of-time emission and the JIT; none at `-O 0` |
| LLVM pipeline | LLVM module | `.ll`, `.bc`, `.obj`, `.exe`, or in-memory code | verify, emit/link, or add program and unit modules to ORC/LLJIT |

## CLI Ownership

The fused `bucle` CLI is the shared driver for dynamic and hardcoded compile
modes. Language-specific cut CLIs such as `pascalli` and `buchar` are
hardcoded entry points and should not expose dynamic compile mode.

`bucle compile` orchestrates artifact production. `bucle run` reuses the same
frontend, semantic, BIR, LLVM, runtime-materialization, and unit-compilation
path, then executes the resulting modules in memory. `bucle lex` and `bucle parse`
are narrower stage-inspection commands useful for frontend debugging.

## Mode Parity

Dynamic and hardcoded compilation modes must produce equivalent operational
results and generated artifacts. Dynamic mode interprets package descriptions
where available. Hardcoded mode uses compiled C++ implementations, including
generated C++ in development source mode.

## Where the stages come from

Every language-specific stage above is derived from the language's canonical
description under `languages/<lang>/`: the `.bg` grammar and the AST,
semantic, lowering and formatter JSON. `bucle gen` generates the C++ for each
from that description into `out/generated/`, and `bucle submit` promotes the
indexed products into `languages/<lang>/` for the Stable build. The core
stages are shared C++ under `src/compiler/`. Language runtime code is C,
compiled to bitcode as **runtime fragments** and linked into the program's one
runtime module; see *Runtime fragments and the runtime ABI* in
[Engineering Constraints](../development/engineering_constraints.md).

## Generated Output Boundary

Generated development files under `out/generated/` may participate in Dev
builds, but they are not the final source of truth. Fixes discovered there must
be traced back to grammar inputs, generator code, or stable language source
files, then regenerated and submitted when appropriate.

## Validation Boundary

Use the narrowest stage command that reproduces a failure. For semantic,
lowering, and backend changes, compare dynamic and hardcoded outputs through
the parity harness instead of trusting a single compile mode.
