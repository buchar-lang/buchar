<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Semantic Overview

This page summarizes the implemented Pascalli semantic layer. For exact behavior,
prefer the source files listed here over this reference.

## Sources of Truth

* `languages/pascalli/sem/pascalli_sem.json` - declarative semantic package.
* `languages/pascalli/sem/src/package.cpp` - C++ materialization of the package.
* `languages/pascalli/sem/src/passes.cpp` - registered AST semantic passes.
* `languages/pascalli/sem/src/module_resolution_pass.cpp` - `uses` and unit
  resolution bridge.
* `languages/pascalli/sem/src/json_hooks.cpp` - handwritten semantic hooks.
* `languages/pascalli/interface/src/pascalli_control_panel.cpp` - pass aliases
  and default pass plan.
* `include/bucle/compiler/sem/context.hpp` - shared semantic context data model.
* `docs/references/development/logs/` and `docs/todo.md` - current implementation status.

## Contract

Pascalli uses semantic contract version `1`, namespace
`bucle::langs::pascalli::sem`, and generated semantic output root
`out/generated/languages/pascalli/sem`.

Identifier policy is case-sensitive with ASCII canonicalization. The semantic
package seeds builtin types:

`error`, `void`, `integer`, `real`, `boolean`, `string`, `char`, `byte`,
`shortint`, `word`, `longword`.

## Default Pass Plan

The language control panel maps user-facing pass names to AST pass factories and
uses this default plan:

1. `resolve-uses`
2. `build-scopes`
3. `collect-decls`
4. `resolve-names`
5. `resolve-builtins`
6. `resolve-types`

`wire-uses` is registered as an alias to `PascalliResolveNamesAST`; it is not in
the default plan.

## Semantic Model

Pascalli semantics are represented as AST-adjacent facts in `sem::Context`.
There is no separate semantic tree. Passes attach scopes, symbols, types, call
bindings, constant values, value categories, and unit import metadata to AST
node pointers.

The semantic layer currently covers:

* global, routine, block, and unit scopes;
* declarations for procedures, functions, parameters, variables, constants,
  labels, type aliases, enum values, and unit exports;
* identifier binding against local scopes and imported unit scopes;
* builtin call and builtin value binding;
* scalar, array, record, enum, subrange, set, pointer, procedure, and function
  types;
* number, string, boolean, nil, address, dereference, array access, field
  access, set literal, set range, unary operator, binary operator, call, and
  assignment typing;
* call argument validation, procedure-call validation, assignment LHS validation,
  assignment type validation, and forward declaration consistency checks.

## Generated and Handmade Boundary

The semantic package is generated from `pascalli_sem.json`, but Pascalli also
contains handwritten semantic code where the declarative contract needs language
logic:

* module resolution is handwritten because it performs file I/O, cycle checks,
  provider parsing, and import-scope injection;
* set declaration typing and set binary operators are implemented through
  handwritten hooks;
* forward declaration matching is implemented in the materialized pass body.

When changing semantics, update the declarative package first if the behavior can
be represented there. Use handwritten hooks only for logic that cannot cleanly be
expressed as package ops.

Dynamic module resolution is declared by
`pascalli_sem.json extensions.bridgePasses`. The bridge runs `resolve-uses`
before interpreted package passes and preserves its imported-unit context
fields across the interpreter reset.
