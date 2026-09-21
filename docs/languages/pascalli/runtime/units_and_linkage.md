<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Units and Linkage

## Sources of Truth

* `languages/pascalli/sem/src/module_resolution_pass.cpp`
* `include/bucle/compiler/sem/context.hpp`
* `languages/pascalli/lowering/pascalli_lower.json`
* `src/compiler/backend/runtime/llvm_runtime.cpp`
* `docs/todo.md`

## Unit Resolution

`PascalliModuleResolutionAST` resolves `uses` clauses before normal semantic
passes. It parses unit files through the Pascalli provider, recursively resolves
transitive uses, detects cycles, and injects exported declarations into unit
scopes.

It records:

* `unitScopes`
* `unitFilePaths`
* `unitInitNames`
* `unitFinalNames`
* `unitInitSet`
* `unitFinalSet`

## Lowering and Compile Flow

`lower_program` and `lower_unit` consume unit metadata to emit initialization and
finalization calls. EXE compilation discovers unit files from `sem.unitFilePaths`
and compiles each unit through the hardcoded provider pipeline.

## Linkage Rule

Unit modules can define runtime helpers that are also defined by the program
module. In unit modules, runtime helper definitions that are not exported must
use internal linkage while declaration-only stubs remain external. This prevents
duplicate symbol collisions when unit object files are linked with the program
object.

## Current Limitation

Nested procedures and static links are still planned as optional Pascalli L8 work
in `docs/todo.md`. Unit linkage should not be redesigned to compensate for that
future feature before the static-link model is actually implemented.
