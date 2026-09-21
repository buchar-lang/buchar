<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Semantic Context Usage

## Sources of Truth

* `include/bucle/compiler/sem/context.hpp`
* `languages/bubas/sem/bubas_sem.json`
* `languages/bubas/sem/src/passes.cpp`
* `languages/bubas/lowering/`

BUBAS currently has no implemented semantic passes, so it does not populate a
rich `sem::Context` for normal compilation.

## Available Contract

The semantic contract defines the language key and identifier policy:

* language key: `bubas`;
* identifiers are case-insensitive;
* canonicalization is ASCII.

No BUBAS-specific pass currently populates `owningScope`, `resolvedSymbol`,
`resolvedType`, `resolvedCall`, `constValue`, or `valueCategory`.

## Lowering Expectations

Current BUBAS lowering must be written to work without relying on populated
semantic context facts. The practical sources of information are AST node
classes, AST field values, grammar-implied structure, lowering context state, and
BIR construction helpers.

If a future BUBAS feature needs semantic context facts, introduce them
deliberately:

* define the facts in `bubas_sem.json` or a justified handwritten pass;
* register hardcoded pass factories;
* bridge the same behavior into the dynamic semantic pipeline;
* preserve context fields across dynamic interpreter resets where required;
* add parity tests that prove dynamic and hardcoded outputs match.

## Risk Area

Do not silently depend on Pascalli semantic behavior when implementing BUBAS.
BUBAS control-panel aliases resemble Pascalli's pass names, but the pass
implementation is currently absent. Treat any non-empty semantic fact in BUBAS as
feature work that must be designed and tested explicitly.
