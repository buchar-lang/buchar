<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Semantic Passes Reference

## Sources of Truth

* `languages/bubas/interface/src/bubas_control_panel.cpp`
* `languages/bubas/sem/bubas_sem.json`
* `languages/bubas/sem/src/semantic_filter_pass.cpp`

## Pass

| Public and factory name | C++ implementation |
| --- | --- |
| `bubas_semantic_filter` | `BubasSemanticFilterPass` |

The snake-style name is identical in the factory registry, hardcoded default
plan, and dynamic bridge declaration.

## Execution

The pass runs two stages from one `run` method:

1. preorder collection of program lines, arrays, and function contracts;
2. postorder expression inference and use validation.

It reports all independent errors found in that traversal and returns failure
when the semantic context contains errors, preventing lowering.

## Registration

`BubasSemanticFilterPass::registerFactory()` registers the AST pass factory.
The BUBAS control panel installs `bubas_semantic_filter` as the complete
hardcoded default plan. The semantic JSON lists the same name as a dynamic
pre-package bridge.

## JSON Package

`bubas_sem.json` retains `"passes": []`: BUBAS does not imitate the generic
multi-pass declaration pipeline because its scalar variables are implicit.
Generated `passes.hpp` and `passes.cpp` are therefore an empty package scaffold,
not the owner of the handwritten filter.

## Practical Rule for Development

Keep the single name synchronized across the class, factory, control panel, and
JSON bridge. If the filter is ever split, that is an architecture change: both
plans and their parity coverage must change together.
