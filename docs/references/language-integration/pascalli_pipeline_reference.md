<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Pipeline Reference

Pascalli is the current proving ground for the full BUCLE language pipeline:
grammar-driven frontend generation, AST registration, semantic passes, dynamic
semantic packages, AST-to-BIR lowering, and BIR-to-LLVM compilation.

Canonical files:

* `languages/pascalli/manifest.json`
* `languages/pascalli/interface/src/provider_adapter.cpp`
* `languages/pascalli/interface/src/pascalli_control_panel.cpp`
* `languages/pascalli/sem/`
* `languages/pascalli/lowering/`
* `languages/pascalli/ast/`

Related references:

* [Language Manifest Reference](language_manifest_reference.md)
* [Semantic Pipeline Overview](../semantics/semantic_pipeline_overview.md)
* [AST-to-BIR Lowering Overview](../lowering/ast_to_bir_lowering_overview.md)
* [BIR-to-LLVM Overview](../llvm/bir_to_llvm_overview.md)

## Manifest Coverage

The Pascalli manifest contains the main integration sections:

* grammar
* AST
* semantic package and generated semantic outputs
* lowering package and generated lowering outputs
* language init/scaffold metadata
* cut CLI tool metadata
* submit mappings

This makes Pascalli the best reference language for end-to-end BUCLE pipeline
work.

## Provider Adapter

`PascalliHardcodedProvider` implements the frontend provider interface.

Responsibilities:

* returns the `pascalli` language key
* provides the cached lexer spec
* parses files through `PascalliParser`
* sets the AST language key on parsed units
* registers Pascalli AST node factories with the BUCLE AST registrar
* registers itself with `BUCLE_REGISTER_PROVIDER("pascalli", ...)`

The provider adapter supplies the AST entry point used by both hardcoded and
dynamic compile modes.

## Language Control Panel

`pascalli_control_panel.cpp` is the main Pascalli initialization point.

It registers:

* basic AST passes
* semantic pass aliases
* generated and handwritten semantic passes
* the default semantic pass plan
* the Pascalli AST-to-BIR lowerer

The initialization function is registered with:

```cpp
BUCLE_REGISTER_LANGUAGE_INIT("pascalli", register_pascalli_language)
```

`initLanguage("pascalli")` runs this setup once per process.

## Semantic Pipeline

Pascalli semantic analysis uses the shared BUCLE semantic machinery:

* C++ AST passes populate `sem::Context`.
* Generated or handwritten semantic passes contribute hardcoded behavior.
* Dynamic mode may bridge selected C++ AST passes before interpreting the
  semantic package.
* The package interpreter produces the same `sem::Context` facts expected by
  later lowering.

Known pass names and aliases include:

* `resolve-uses`
* `build-scopes`
* `collect-decls`
* `resolve-names`
* `resolve-builtins`
* `resolve-types`
* `wire-uses`

The default pass plan registered by Pascalli orders these passes so semantic
facts are available before lowering.

## Lowering Pipeline

Pascalli registers a hardcoded AST-to-BIR lowerer through
`registerAstToBirLowerer("pascalli", ...)`.

The language lowering tree contains:

* hardcoded lowering entry points
* dynamic lowering package material
* generated lowering package code
* language-specific lowering context and hooks

Dynamic and hardcoded lowering must produce equivalent BIR modules. When a new
lowering operation is added for Pascalli, update all canonical lowering opcode
sites together and regenerate generated outputs.

See [Lowering Instruction Vocabulary](../lowering/lowering_instruction_vocabulary.md).

## Backend Pipeline

After Pascalli lowers AST plus semantic facts into BIR, the shared backend path
handles:

* BIR verification and printing
* BIR-to-LLVM lowering
* runtime helper materialization
* LLVM verification
* optional `.ll`, `.bc`, `.obj`, `.exe`, or `.dll` emission

Language-specific policy should be resolved before BIR. LLVM lowering should
only realize the BIR meaning.

## Validation Expectations

Pascalli changes should be validated with the narrowest relevant path first,
then with parity harnesses when semantic or lowering behavior changes.

For semantic and lowering work, the important invariant is:

```text
dynamic Pascalli output == hardcoded Pascalli output
```

This includes semantic dumps, BIR dumps, LLVM IR, and runtime output for the
affected test cases.
