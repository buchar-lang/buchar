<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Semantic Hooks Reference

## Sources of Truth

* `languages/bubas/sem/src/json_hooks.cpp`
* `languages/bubas/sem/include/bucle/langs/bubas/sem/json_hooks.hpp`

## Current Hooks

BUBAS currently registers no semantic hooks.

`register_bubas_semantic_hooks()` exists as an integration point, but its body
contains only placeholder guidance. There are no active calls to
`registerSemStateHook` for language key `bubas`.

## Practical Meaning

No BUBAS semantic behavior currently depends on `SemStateHook` callbacks. If a
semantic behavior appears hook-like, check the lowering implementation instead;
that is where most current BUBAS language-specific behavior lives.

## Adding a Hook

A future BUBAS hook should be added only when declarative semantic ops are not
sufficient. A complete change needs:

* a declared function in `json_hooks.hpp`;
* an implementation in `json_hooks.cpp`;
* a `registerSemStateHook("bubas", ...)` registrar entry;
* a pass call site from the generated or handwritten semantic pass;
* matching dynamic and hardcoded behavior;
* parity tests covering the feature that depends on the hook.
