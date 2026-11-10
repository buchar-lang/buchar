<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Dynamic vs Hardcoded Modes

This document describes the dynamic and hardcoded compilation paths in BUCLE.

Both paths are implementation strategies for the same compiler pipeline. For
parity-tested languages and features, they must produce equivalent semantic
facts, BIR, LLVM IR, and executable behavior.

## Source Files

* `docs/cli/compile.md`
* `src/tools/bucle/commands/compile_command.cpp`
* `src/compiler/sem/execution.cpp`
* `src/compiler/dyn-lower/execution.cpp`
* `include/bucle/compiler/sem/execution.hpp`
* `include/bucle/compiler/dyn-lower/execution.hpp`
* `CMakeLists.txt`
* `tests/harness/bucle_harness/languages/behavior.py`
* `tests/harness/bucle_harness/deep.py`

## CLI Ownership

The fused `bucle` CLI is the entry point for both modes:

```text
bucle compile --mode dynamic   --language <lang> ...
bucle compile --mode hardcoded --language <lang> ...
```

Language-specific cut CLIs such as `pascalli`, `buchar`, and `bubas` are
hardcoded-front-end tools. They must not expose a dynamic mode flag.

## Compile Pipeline

The shared compile pipeline is:

```text
source
-> AST
-> semantic analysis
-> BIR
-> LLVM IR
-> requested artifact
```

`bucle compile` can stop at BIR, LLVM IR, bitcode, object, or executable
emission through `--emit`.

## Dynamic Mode

Dynamic mode uses runtime contracts where available.

Frontend behavior:

```text
syntax grammar
-> grammar IR
-> dynamic CodeParser
-> source
-> AST
```

Semantic behavior:

```text
manifest.json -> sem.main
-> SemanticPackage
-> validation
-> execution order resolution
-> interpretSemanticPackage
-> sem::Context
```

Lowering behavior:

```text
manifest.json -> lower.main
-> LoweringPackage
-> validation
-> registered dynamic lowerer
-> bir::Module
```

`src/compiler/sem/execution.cpp` also runs any C++ bridge pre-passes declared by
the semantic package. PASCALLI declares `resolve-uses`. Bridge transfer restores
owned semantic objects before raw-pointer containers so imported unit facts
remain valid for the JSON semantic interpreter.

## Hardcoded Mode

Hardcoded mode uses compiled providers and native C++ paths.

Frontend behavior:

```text
compiled language provider
-> generated or stable lexer/parser
-> AST
```

Semantic behavior:

```text
PassManager
-> configured language passes
-> native C++ AST passes
-> sem::Context
```

Lowering behavior:

```text
registered AST -> BIR lowerer
-> lowerASTtoBIR
-> bir::Module
```

The parser and lexer sources used by the hardcoded provider are controlled by
`BUCLE_LANG_<LANG>_SOURCE`.

## Source Mode Matrix

| Mode variable | `Dev` | `Stable` | `Off` |
|---|---|---|---|
| `BUCLE_LANG_<LANG>_SOURCE` | parser/lexer from `out/generated/languages/<lang>` | parser/lexer from `languages/<lang>` | frontend skipped |
| `BUCLE_LANG_<LANG>_AST_SOURCE` | AST C++ from `out/generated/languages/<lang>/ast` | AST C++ from `languages/<lang>/ast` | not supported |
| `BUCLE_LANG_<LANG>_SEM_SOURCE` | semantic C++ from `out/generated/languages/<lang>/sem` | semantic C++ from `languages/<lang>/sem` | not supported |
| `BUCLE_LANG_<LANG>_LOWER_SOURCE` | lowering C++ from `out/generated/languages/<lang>/lowering` | lowering C++ from `languages/<lang>/lowering` | not supported |

## Intentional Implementation Differences

| Area | Dynamic path | Hardcoded path | Required result |
|---|---|---|---|
| Frontend | runtime grammar and `CodeParser` | compiled parser and lexer | same AST shape for supported grammar |
| Semantics | JSON package interpreter plus bridge passes | native C++ pass manager | same `sem::Context` facts |
| AST -> BIR lowering | dynamic lowering package through registered dynamic lowerer | registered native AST -> BIR lowerer | same BIR |
| BIR -> LLVM | shared backend | shared backend | same LLVM IR and emitted behavior |

## Mode Parity Rule

For supported cases, dynamic and hardcoded mode must produce identical
operational results and identical generated artifacts at every tested stage:

* semantic dump
* BIR
* LLVM IR
* object/executable behavior

The exact compared stages depend on the language harness:

* PASCALLI compares semantic dump, BIR, LLVM IR, and executable stdout;
* BUBAS compares compilation and executable stdout, with a compile-only marker
  for intentional non-running cases;
* BUCHAR compares compile success/diagnostics, runtime error exit/log behavior,
  and executable stdout.

BUCHAR and BUBAS do not currently maintain PASCALLI-style semantic/BIR/LLVM
goldens. The implementation contract still requires parity; the harness table
states which observations are automated today.

## Language-Specific Op Dispatch (SEP-3a)

Language-specific lowering ops (BUBAS and BUCHAR Tier C) are dispatched through a per-language
dispatcher registered via `registerLangOpcodeDispatcher(lang, fn)` in
`include/bucle/compiler/dyn-lower/interpreter.hpp`.

In the dynamic path, `LoweringInterpreter::execStep` exhausts all generic (Tier A)
op handlers first, then falls through to the registered dispatcher for the package's
language.  If the dispatcher returns `true`, the instruction is considered handled.

In the hardcoded path, `GeneratedLowerer` (emitted by `emit_lower_engine_source`)
calls language-specific op functions directly from their owning library.

Languages that use a context subclass (e.g. `bucle::langs::bubas::lowering::Context` or
`bucle::langs::buchar::lowering::Context`) must ensure:

* The dynamic lowerer constructs the subclass before invoking `LoweringInterpreter`;
  the dispatcher then performs a `static_cast` back to the subtype.
* The generated `GeneratedLowerer` is typed on the subclass (via the `{{CONTEXT_TYPE}}`
  template key in the engine frame templates) so exec methods receive the subclass directly.
