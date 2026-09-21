<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Semantic JSON Passes

Semantic passes are described in language-specific JSON packages.

For a language `<lang>`, the manifest entry point is:

```json
{
  "sem": {
    "main": "languages/<lang>/sem/<lang>_sem.json"
  }
}
```

For Pascalli, the semantic source of truth is:

* `languages/pascalli/sem/pascalli_sem.json`

## What the semantic JSON defines

The semantic JSON package defines:

* language identity
* semantic name policy
* builtin semantic types
* semantic tables
* declared hook names
* the ordered semantic pass list

It does not define BIR or LLVM lowering. Its job is to define how the semantic analysis context is produced over the AST.

## Shared in-memory form

The JSON package is loaded into a shared `bucle::sem::SemanticPackage`.

That package contains:

* package metadata
* traversal metadata
* pass definitions
* rule definitions
* instruction calls
* package tables and hook declarations

This shared model is used by both:

* the dynamic semantic interpreter
* the semantic C++ generator

## Pass structure

Each semantic pass defines:

* `name`
* `kind`
* `requires`
* `reads`
* `writes`
* `traversal`
* `rules`
* `postconditions`

Each rule defines:

* `match`
* `steps`
* `control`

Each step is an instruction with:

* `op`
* `args`

## Tables and hooks

The semantic JSON package separates two kinds of reusable information.

### Tables

Tables hold declarative semantic data such as:

* builtin call names
* unary operator typing rows
* binary operator typing rows

### Hooks

Hooks name handwritten semantic logic that remains outside the declarative core.

The semantic package declares the hook names, and language-specific hook implementations are registered in native C++.

This keeps the JSON contract hybrid:

* declarative where the rule is stable and table-driven
* hook-based where the logic is language-specific or richer than the current instruction vocabulary

## Execution backends

The same semantic JSON contract serves two execution backends.

### Dynamic execution

`bucle --mode dynamic`:

1. loads the manifest
2. resolves `sem.main`
3. loads the JSON into `SemanticPackage`
4. validates the package
5. resolves pass execution order
6. interprets the package over the AST

### Native generated execution

`bucle gen sem --language <lang>`:

1. loads the same semantic JSON package
2. validates it
3. emits native C++ semantic sources under `out/generated/languages/<lang>/sem`

Those generated semantic sources can then become the active hardcoded semantic implementation in `SEM Dev` mode.

## Build integration

Semantic source selection is controlled by:

* `BUCLE_LANG_<LANG>_SEM_SOURCE=Dev|Stable`

Meaning:

* `Dev` uses generated semantic C++ from `out/generated/languages/<lang>/sem`
* `Stable` uses native semantic sources under `languages/<lang>/sem`

## Promotion

Promotion into the stable semantic tree is performed by:

```text
bucle submit --language <lang> --what sem
```

## Role in the lowering contract

Semantic JSON passes sit between:

* AST construction
* AST -> BIR lowering

Their output is `bucle::sem::Context`, which is then consumed by the language-specific lowerer.

That makes the semantic JSON package part of the lowering contract: it defines the reusable semantic meaning that lowering consumes before BIR is emitted.
