<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Semantic Passes Reference

## Sources of Truth

* `languages/bubas/interface/src/bubas_control_panel.cpp`
* `languages/bubas/sem/bubas_sem.json`
* `languages/bubas/sem/src/passes.cpp`

## Control Panel Aliases

The BUBAS control panel currently registers these aliases:

| Public name | Factory name |
| --- | --- |
| `build-scopes` | `BubasBuildScopesAST` |
| `collect-decls` | `BubasCollectDeclsAST` |
| `resolve-builtins` | `BubasResolveBuiltinsAST` |
| `resolve-names` | `BubasResolveNamesAST` |
| `resolve-types` | `BubasResolveTypesAST` |
| `resolve-uses` | `BubasModuleResolutionAST` |
| `wire-uses` | `BubasResolveNamesAST` |

The default plan mirrors the generic semantic sequence:

`resolve-uses -> build-scopes -> collect-decls -> resolve-names -> resolve-builtins -> resolve-types`

## Implemented Registrar

`languages/bubas/sem/src/passes.cpp` currently registers no pass factories:

* `register_bubas_semantic_passes()` is present;
* the body is intentionally empty;
* the source comment states that semantic pass stubs are to be filled during the
  BUBAS semantic analysis phase.

This means the aliases in the control panel are forward-looking wiring. They do
not currently correspond to registered BUBAS semantic AST pass implementations.

## JSON Package

`bubas_sem.json` has `"passes": []`. There are no declarative semantic pass
rules to interpret or materialize at this time.

## Practical Rule for Development

When investigating BUBAS behavior, start with grammar, AST, lowering, runtime,
and tests. Use semantic pass files only to confirm that no semantic analysis has
been added yet. If a task introduces real semantic passes, update this reference
and ensure the control-panel aliases, generated package, hardcoded pass
registration, and dynamic interpreter path all agree.
