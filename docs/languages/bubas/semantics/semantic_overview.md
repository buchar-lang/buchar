<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Semantic Overview

This page documents the current BUBAS semantic layer as implemented. BUBAS
shares the semantic package and pass infrastructure with PASCALLI and BUCHAR,
while keeping its implicit-variable policy in one language-owned filter.

## Sources of Truth

* `languages/bubas/sem/bubas_sem.json` - package and bridge contract.
* `languages/bubas/sem/src/semantic_filter_pass.cpp` - semantic policy.
* `languages/bubas/sem/src/json_hooks.cpp` - package name-policy registration.
* `languages/bubas/interface/src/bubas_control_panel.cpp` - factory and default
  hardcoded plan registration.
* `tests/bubas/cases/compile/` - accepted behavior and diagnostics.

## Current Contract

`bubas_sem.json` declares:

* language key `bubas`;
* contract version `1`;
* namespace `bucle::langs::bubas::sem`;
* generated output root `out/generated/languages/bubas/sem`;
* case-insensitive identifier policy with ASCII canonicalization;
* literal numeric type name `number` and builtin `error`, `void`, and `string`
  spellings;
* `bubas_semantic_filter` as a dynamic pre-package bridge, preserving `types`
  and `resolvedType` across package interpretation;
* no declarative pass rules.

Semantic generation is enabled. The generated package and empty declarative
pass scaffold are submitted products; the filter itself is handwritten.

## Current Meaning Boundary

The filter has two explicit stages. Collection records program line labels,
`DIM` array element/rank contracts, and `DEF FN` parameter/return contracts.
Postorder validation then checks bindings, arity, operator and builtin
signatures, statement operands, array uses, assignments, and string slices.

Its deliberate type domain is `number`, `string`, `void`, and `error`.
Suffix `$` selects string variables, arrays, parameters, and function returns;
other identifiers are numeric. Scalar variables remain implicit and do not
require declarations.

## Status Implication

The filter populates `sem::Context::types` and `resolvedType`. It intentionally
does not build scopes, symbols, calls, value categories, or constants. Lowering
remains source-shaped and does not depend on richer facts. Any expansion must
keep hardcoded and dynamic semantic output identical.
