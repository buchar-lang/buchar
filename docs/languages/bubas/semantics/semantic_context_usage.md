<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Semantic Context Usage

## Sources of Truth

* `include/bucle/compiler/sem/context.hpp`
* `languages/bubas/sem/bubas_sem.json`
* `languages/bubas/sem/src/semantic_filter_pass.cpp`

## Populated Fields

The semantic filter populates:

* `languageKey` with `bubas`;
* `types` with `error`, `void`, `string`, and BUBAS-owned `number`;
* `resolvedType` for typed expressions, identifiers, statement nodes, program
  lines, and relevant type nodes;
* `errors` with source locations and diagnostic widths.

The name policy is case-insensitive ASCII. Literal integers and reals both use
the `number` type.

## Intentionally Sparse Fields

BUBAS does not populate `scopes`, `symbols`, `owningScope`, `resolvedSymbol`,
`resolvedCall`, `valueCategory`, or `constValue`. Program lines, arrays, and
functions are temporary contracts owned by the two-stage filter; implicit
scalar variables do not enter a declaration table.

## Lowering Expectations

Lowering remains source-shaped and does not require semantic symbol tables.
If a future feature needs additional reusable facts:

* add them to the handwritten filter or justify a new pass;
* preserve context fields across dynamic interpreter resets where required;
* add parity tests that prove dynamic and hardcoded outputs match.

## Risk Area

Do not infer that PASCALLI or BUCHAR scope and declaration facts exist merely
because all three languages share `sem::Context`. BUBAS deliberately shares the
pipeline contracts and naming mechanics, not a declaration model that conflicts
with BASIC's implicit variables.
