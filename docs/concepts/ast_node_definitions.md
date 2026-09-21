<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# AST Node Definitions

AST node definitions are described in language-specific JSON contracts.

For a language `<lang>`, the manifest entry point is:

```json
{
  "ast": {
    "main": "languages/<lang>/ast/<lang>_ast.json"
  }
}
```

The AST JSON file is the source of truth for the generated node surface.

## Top-level structure

An AST definition file contains:

* the language name
* the C++ namespace for generated AST classes
* the typed visitor namespace and visitor interface name
* the accept-hook header and macro
* a list of batches

Example shape:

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

## Batches

A batch groups related node classes into one generated header/source pair.

A batch defines:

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

## Node definitions

Each node definition declares:

* the node class name
* the ordered list of fields

Example:

```json
{
  "name": "BinaryOperatorASTNode",
  "fields": [
    { "name": "oper", "kind": "scalar", "type": "string" },
    { "name": "LHS",  "kind": "child" },
    { "name": "RHS",  "kind": "child" }
  ]
}
```

## Field kinds

The current AST contract uses two field kinds:

* `scalar`
* `child`

### Scalar fields

Scalar fields become reflected scalar storage in the generated AST class.

The currently supported scalar types are:

* `string`
* `bool`
* `double`
* `int64`

### Child fields

Child fields represent AST subnodes.

They become:

* owned child pointers in the generated node class
* reflected child fields in the AST descriptor table
* traversable AST structure for semantic passes and lowerers

## Visitor identity

The AST JSON contract also defines the typed visitor surface that belongs to the language tree.

These fields provide that identity:

* `visitorNamespace`
* `visitorName`
* `acceptHookHeader`
* `acceptHookMacro`

That keeps the generated AST node classes aligned with:

* typed visitors
* lowerers
* printers
* semantic tools

## Current role in BUCLE

The AST JSON contract is the source that drives:

* generated AST node classes
* generated AST registration
* generated accept-hook support files
* generated typed visitor declarations

The generated AST classes remain source-oriented. They define syntax-shaped program structure, not semantic meaning and not BIR behavior.
