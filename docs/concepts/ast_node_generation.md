<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# AST Node Generation

AST node generation turns a language AST contract into native C++ node classes and support files.

The command entry point is:

```text
bucle gen ast --language <lang>
```

## Inputs

AST generation reads:

1. `languages/<lang>/manifest.json`
2. the AST contract referenced by `ast.main`

For Pascalli, that contract is:

* `languages/pascalli/ast/pascalli_ast.json`

## Outputs

Generated AST code is written under:

* `out/generated/languages/<lang>/ast/include/...`
* `out/generated/languages/<lang>/ast/src/...`

The current generated AST tree contains:

* batch headers
* batch sources
* `registry.hpp`
* `registry.cpp`
* `accept_hook.hpp`
* typed visitor scaffolding

## What is generated

For each node definition, the generator emits:

* the AST node class
* storage fields
* constructors
* getters
* field descriptor initialization
* typed accept-hook wiring

For each batch, the generator emits:

* a registration function
* the batch header/source pair

For the language tree, the generator emits:

* typed visitor declarations
* registry support files

## Build integration

The generated AST tree is a development artifact that can be compiled directly.

AST source selection is controlled by:

* `BUCLE_LANG_<LANG>_AST_SOURCE=Dev|Stable`

Meaning:

* `Dev` uses `out/generated/languages/<lang>/ast`
* `Stable` uses `languages/<lang>/ast`

This allows the generated AST to be compiled and tested before promotion.

## Promotion

Promotion into the stable language tree is performed by:

```text
bucle submit --language <lang> --what ast
```

`submit` copies the generated AST tree into the stable AST location declared by the language manifest.

## Relation to the AST Engine

AST generation does not replace the AST Engine. It provides the node classes and reflective metadata used by:

* AST Engine based AST construction
* semantic passes
* lowering visitors
* AST inspection tools

The generated classes therefore serve as the concrete AST surface on top of the shared AST Engine infrastructure.
