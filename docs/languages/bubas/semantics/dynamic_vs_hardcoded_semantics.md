<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Dynamic vs Hardcoded Semantics

## Sources of Truth

* `languages/bubas/sem/bubas_sem.json`
* `languages/bubas/sem/src/passes.cpp`
* `languages/bubas/sem/src/json_hooks.cpp`
* `languages/bubas/interface/src/bubas_control_panel.cpp`
* `tests/harness/test.py`
* `tests/harness/bucle_harness/languages/behavior.py`

## Current State

BUBAS has a minimal semantic contract and no implemented semantic passes. The
dynamic and hardcoded semantic paths are therefore expected to be equivalent by
doing no BUBAS-specific semantic work beyond shared pipeline setup and language
policy.

The control panel exposes the same pass-name shape as richer languages, but
`register_bubas_semantic_passes()` currently registers no factories and
`bubas_sem.json` has no pass definitions.

## Parity Requirement

Any future BUBAS semantic feature must be added to both paths from the beginning:

* declarative package rules must be interpretable dynamically and materializable
  for hardcoded execution;
* handwritten AST passes must be bridged into the dynamic pipeline;
* hooks must be registered and callable in both modes;
* any new `sem::Context` field populated before dynamic interpretation must be
  preserved across the interpreter reset;
* tests must verify dynamic and hardcoded outputs match.

## Current Validation Focus

Because semantic analysis is currently sparse, BUBAS parity work is mostly
validated through compile-level harnesses. For feature work, semantic parity is
still required, but compile parity is the decisive check for current BUBAS
behavior because the meaningful outputs are BIR, LLVM IR, object/executable
artifacts, stdout, and runtime behavior.
