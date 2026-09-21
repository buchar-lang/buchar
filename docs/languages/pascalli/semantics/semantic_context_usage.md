<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Semantic Context Usage

## Sources of Truth

* `include/bucle/compiler/sem/context.hpp`
* `languages/pascalli/sem/src/passes.cpp`
* `languages/pascalli/sem/src/module_resolution_pass.cpp`
* `languages/pascalli/sem/src/json_hooks.cpp`

Pascalli semantics live in the shared `bucle::sem::Context`. Passes do not
mutate AST node structure to store semantic meaning; they attach facts keyed by
`BaseASTNode*`.

## Context Fields

| Field | Pascalli usage |
| --- | --- |
| `languageKey` | Set to `pascalli` by semantic passes. |
| `identifiersCaseSensitive` | Loaded from the semantic package; Pascalli is case-sensitive. |
| `errors` | Semantic diagnostics for unresolved units, bad calls, bad assignments, invalid types, etc. |
| `sourceFilePath` | Input to module resolution for locating `uses` units. |
| `unitScopes` | Unit export scopes injected by `PascalliModuleResolutionAST`. |
| `unitFilePaths` | Absolute unit file paths discovered during DFS unit resolution. |
| `unitInitNames` | Unit initialization order for lowering. |
| `unitFinalNames` | Reverse finalization order for lowering. |
| `unitInitSet` | Units that define initialization sections. |
| `unitFinalSet` | Units that define finalization sections. |
| `scopes` | Owned global, routine, block, and unit scopes. |
| `symbols` | Owned user, builtin-adjacent, and imported symbols. |
| `types` | Owned builtin, compound, routine, pointer, set, enum, and error types. |
| `globalScope` | First created global scope. |
| `owningScope` | AST node to lexical scope mapping. |
| `resolvedSymbol` | Identifier/declaration node to resolved symbol mapping. |
| `resolvedType` | AST node to resolved type mapping. |
| `constValue` | Compile-time literal or propagated constant facts. |
| `resolvedCall` | Builtin and routine call binding information. |
| `valueCategory` | LValue/RValue classification for expressions and declarations. |

## Pointer Ownership Rule

`sem::Context` owns scopes, symbols, and types through vectors of
`std::unique_ptr`. Other context fields store raw pointers to those owned
objects. When preserving or transferring context data, owned containers must be
restored before raw-pointer containers.

This matters for dynamic semantics because the semantic interpreter resets the
context when interpreting a package. Any new context fields populated before that
reset must be explicitly preserved and restored in the shared interpreter path.

## Lowering Consumers

Pascalli lowering depends on semantic facts for:

* declaration and identifier types;
* mutability and value category checks;
* routine and builtin call bindings;
* constant values;
* unit init/finalization metadata;
* imported unit symbol visibility.

If a new Pascalli lowering rule needs semantic data, first decide whether the
fact belongs in `sem::Context` and ensure both hardcoded and dynamic semantic
pipelines populate it identically.
