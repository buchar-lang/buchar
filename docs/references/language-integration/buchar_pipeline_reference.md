<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Buchar Pipeline Reference

BUCHAR is the primary language target of the repository. Its current BUCLE
integration includes schema-v2 factory reset, generated parser/lexer and AST
sources, generated semantic passes, generated lowering package and engine,
language-owned Tier C lowering, runtime registration, and provider wiring.

Canonical files:

* `languages/buchar/manifest.json`
* `languages/buchar/interface/src/provider_adapter.cpp`
* `languages/buchar/interface/src/buchar_control_panel.cpp`
* `languages/buchar/ast/`
* `languages/buchar/grammar/`
* `languages/buchar/sem/buchar_sem.json`
* `languages/buchar/lowering/buchar_lower.json`
* `languages/buchar/tools/`

Related references:

* [Language Manifest Reference](language_manifest_reference.md)
* [Source Mode Reference](source_mode_reference.md)
* [Provider Registry Reference](provider_registry_reference.md)
* [Pascalli Pipeline Reference](pascalli_pipeline_reference.md)

## Current Integration Shape

The Buchar schema-v2 manifest declares:

* canonical grammar, AST, semantic, and lowering inputs
* generated artifact policies for lexer, parser, AST, semantics, lowering,
  CMake, and tools
* protected handwritten sources, headers, and resources
* handwritten and generated CMake build inputs
* explicit composition entry points
* full indexed-submit mappings

BUCHAR intentionally has no formatter artifact until a canonical formatter
JSON contract is added.

## Provider Adapter

`BucharHardcodedProvider` implements the language provider interface.

Responsibilities:

* returns the `buchar` language key
* provides the Buchar lexer spec
* parses files through `BucharParser`
* sets the AST language key on parsed units
* registers Buchar AST node factories with the BUCLE AST registrar
* registers itself with `BUCLE_REGISTER_PROVIDER("buchar", ...)`

The provider adapter object must be linked into `bucle` and the `buchar` cut
CLI for provider registration to execute.

## Semantic and Lowering Wiring

`languages/buchar/interface/src/buchar_control_panel.cpp` invokes generated
semantic and lowering composition adapters, registers the hardcoded AST-to-BIR
entry point, and installs the semantic pass plan.

`buchar_sem.json` drives generated semantic package and pass C++.
`buchar_lower.json` drives generated package and hardcoded lowering-engine C++.
Its node hooks use shared and language-owned Tier-C expression and statement
operations. Query current JSON counts with
[Live Repository Inventory](../development/live_repository_inventory.md).
Tier-C operations are implemented under
`languages/buchar/lowering/src/lower_ops.cpp`, dispatched dynamically through
`dynamic_lowerer.cpp`, and wired by generated
`lowering_registry.generated.cpp`. The same adapter registers the BUCHAR LLVM
runtime materializer.

The current covered pipeline includes fixed strings, records and aggregates,
static and runtime-sized dynamic arrays, lists, sets, collection/ARC value
semantics, module composite globals/signatures/returns, physical quantities, and
mixed string/numeric concatenation. Full Symbolic VM elimination, general
slicing, and non-owning views remain outside the completed surface.

## Source Modes

Buchar participates in the same CMake source-mode system as other languages:

* `BUCLE_LANG_BUCHAR_SOURCE=Dev` selects generated parser/lexer outputs where
  configured.
* `BUCLE_LANG_BUCHAR_SOURCE=Stable` selects stable sources under
  `languages/buchar/`.
* `BUCLE_LANG_BUCHAR_SOURCE=Off` skips the hardcoded frontend target.

AST, semantic, and lowering C++ roots are selected independently through
`BUCLE_LANG_BUCHAR_AST_SOURCE`, `BUCLE_LANG_BUCHAR_SEM_SOURCE`, and
`BUCLE_LANG_BUCHAR_LOWER_SOURCE`.

The repository development preset enables Buchar in `Dev` mode. The stable
release preset enables Buchar in `Stable` mode.

## Cut CLI Role

The `buchar` cut CLI is a hardcoded language-specific entry point. It should
not expose dynamic mode selection. Dynamic pipeline work belongs in the fused
`bucle` CLI with an explicit language key:

```text
bucle compile --mode dynamic --language buchar ...
```

The runtime path is active and covered by
`python tests/harness/test.py run buchar compile --strategy parity --build dev`.

That harness validates successful stdout cases, normalized expected compile
errors, expected runtime errors, and compile-only cases in both modes. It does
not currently compare PASCALLI-style semantic, BIR, or LLVM IR goldens.

## Factory Reset

BUCHAR supports full indexed factory reset:

```text
bucle gen --language buchar
bucle submit --language buchar --what all
```

Ordinary generation omits protected interface wrappers. One-time handwritten
scaffolds remain isolated behind `bucle bootstrap --language buchar`.

## Development Guidance

When extending Buchar toward the full BUCLE pipeline:

* keep Buchar language policy under `languages/buchar/`
* move reusable compiler infrastructure into BUCLE `src/` and `include/`
* follow the existing BUCHAR semantic package, generated pass, lowering
  package, and language-init composition model
* preserve dynamic/hardcoded parity from the first working implementation
* do not complete a fix only in `out/generated/`

New Buchar semantic or lowering behavior should be designed with the same
pipeline contract used by Pascalli:

```text
source -> AST -> semantic context -> BIR -> LLVM IR/object/executable
```
