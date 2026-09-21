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
-> semantic analysis context
-> BIR
-> LLVM IR
-> object / executable, or in-memory ORC execution
```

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
| semantic analysis | AST | `sem::Context` | populate scopes, symbols, types, calls, constants, and value categories |
| AST -> BIR lowering | AST plus `sem::Context` | `bir::Module` | turn source-oriented AST meaning into execution-oriented BIR |
| BIR -> LLVM | `bir::Module` | LLVM module | map BIR types, values, blocks, calls, and runtime references to LLVM IR |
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

## Generated Output Boundary

Generated development files under `out/generated/` may participate in Dev
builds, but they are not the final source of truth. Fixes discovered there must
be traced back to grammar inputs, generator code, or stable language source
files, then regenerated and submitted when appropriate.

## Validation Boundary

Use the narrowest stage command that reproduces a failure. For semantic,
lowering, and backend changes, compare dynamic and hardcoded outputs through
the parity harness instead of trusting a single compile mode.
