<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Dynamic vs Hardcoded Semantics

## Sources of Truth

* `languages/bubas/sem/bubas_sem.json`
* `languages/bubas/sem/src/semantic_filter_pass.cpp`
* `languages/bubas/sem/src/json_hooks.cpp`
* `languages/bubas/interface/src/bubas_control_panel.cpp`
* `tests/harness/test.py`
* `tests/harness/bucle_harness/languages/behavior.py`

## Current State

BUBAS has one handwritten pass, `bubas_semantic_filter`, in both paths.

* Hardcoded compilation obtains it from the registered factory through the
  language's default AST pass plan.
* Dynamic compilation runs the same factory as a pre-package bridge before
  interpreting the generated semantic package.
* The bridge preserves `types` and `resolvedType` across the interpreter reset.

The package has no declarative passes, so both paths execute the same BUBAS
policy implementation rather than parallel rewrites of it.

## Parity Requirement

Any future BUBAS semantic feature must preserve this equivalence:

* keep the bridge and default plan names identical;
* preserve every new pre-package `sem::Context` field across interpreter reset;
* register hooks and factories before either pipeline runs;
* compare diagnostics and deep semantic output under parity.

## Current Validation Focus

The compile parity harness compares diagnostics and, for deep cases, semantic
tables, BIR, LLVM IR, and executable behavior. A type or binding error must stop
in semantics; verifier and linker failures are not acceptable substitutes.
