<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Semantic Hooks Reference

## Sources of Truth

* `languages/bubas/sem/src/json_hooks.cpp`
* `languages/bubas/sem/include/bucle/langs/bubas/sem/json_hooks.hpp`

## Current Hooks

BUBAS registers no `SemStateHook` callbacks because its policy is contained in
`BubasSemanticFilterPass`.

`registerBubasSemExtensions()` registers the generated package's name policy for
language key `bubas`. The function name and signature come from
`bubas_sem.json`, matching the generated semantic registry contract.

## Practical Meaning

No BUBAS semantic behavior depends on `SemStateHook` callbacks. The dynamic
pipeline reaches language policy through the named pre-package bridge factory,
not through declarative `hook_call` steps.

## Adding a Hook

A future BUBAS hook should be added only when a declarative semantic rule needs
language-owned behavior that does not belong in the filter. A complete change
needs:

* a declared function in `json_hooks.hpp`;
* an implementation in `json_hooks.cpp`;
* a `registerSemStateHook("bubas", ...)` registrar entry;
* a declarative pass `hook_call` site;
* matching dynamic and hardcoded behavior;
* parity tests covering the feature that depends on the hook.
