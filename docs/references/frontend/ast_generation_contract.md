<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# AST Generation Contract

This document describes the current AST generation contract used by `bucle gen ast`.

The AST source of truth is the language AST JSON file named by:

* `manifest.json -> ast.main`

That contract is used to generate native C++ AST classes and the typed visitor surface for the language.

## 1. Top-level AST contract

The current top-level AST JSON shape contains:

* `language`
* `cppNamespace`
* `visitorNamespace`
* `visitorName`
* `acceptHookHeader`
* `acceptHookMacro`
* `batches`

Example:

```json
{
  "language": "pascalli",
  "cppNamespace": "bucle::langs::pascalli::ast",
  "visitorNamespace": "bucle::langs::pascalli::lowering",
  "visitorName": "IPascalliVisitor",
  "acceptHookHeader": "bucle/langs/pascalli/ast/accept_hook.hpp",
  "acceptHookMacro": "PASCALLI_ACCEPT",
  "batches": []
}
```

## 2. Batch contract

Each batch contains:

* `name`
* `registerFunction`
* `nodes`

Example:

```json
{
  "name": "pascalli_values",
  "registerFunction": "registerValuesNodes",
  "nodes": []
}
```

The batch becomes one generated AST header/source pair and one generated registration function.

## 3. Node contract

Each node contains:

* `name`
* `fields`

Example:

```json
{
  "name": "IdentifierASTNode",
  "fields": [
    { "name": "identifier", "kind": "scalar", "type": "string" },
    { "name": "role", "kind": "scalar", "type": "string" }
  ]
}
```

## 4. Field contract

The current generator supports two field kinds:

* `scalar`
* `child`

### Scalar field types

The current generator supports:

* `string`
* `bool`
* `double`
* `int64`

### Child fields

Child fields represent AST subnodes and are emitted as reflected child-node storage in the generated node class.

## 5. Generated AST outputs

`bucle gen ast --language <lang>` emits the generated AST tree into:

* `out/generated/languages/<lang>/ast/include/...`
* `out/generated/languages/<lang>/ast/src/...`

The generated tree currently contains:

* generated batch headers
* generated batch sources
* `registry.hpp`
* `registry.cpp`
* `accept_hook.hpp`
* typed visitor scaffolding

## 6. Generated node obligations

For each node definition, the generator emits:

* the node class
* storage fields
* constructors
* getters
* field descriptor initialization
* typed accept-hook support through the configured accept hook macro

The generated nodes remain compatible with:

* AST Engine based AST construction
* reflective AST traversal
* semantic passes
* lowering visitors

AST assembler actions embedded in `.bgsyn` grammar files use the shared
four-register VM (`RA`, `RB`, `RC`, `RD`). Parser-rule generation must preserve
all four register values when emitting hardcoded assembler IR. In particular,
an action compiled with `Reg::RD` must be emitted as `Reg::RD`, not silently
collapsed to another register.

## 7. Generated visitor obligations

The generator also emits the typed visitor surface declared by:

* `visitorNamespace`
* `visitorName`

That generated visitor surface is the typed language-level AST visitor contract used by:

* semantic tools
* lowerers
* printers and analyzers

## 8. Build integration

The generated AST tree can be compiled directly through:

* `BUCLE_LANG_<LANG>_AST_SOURCE=Dev|Stable`

Meaning:

* `Dev` compiles the generated AST under `out/generated/languages/<lang>/ast`
* `Stable` compiles the stable AST under `languages/<lang>/ast`

## 9. Promotion

Promotion into the stable AST tree is performed by:

```text
bucle submit --language <lang> --what ast
```

The manifest submit artifact mapping determines the stable destination.
