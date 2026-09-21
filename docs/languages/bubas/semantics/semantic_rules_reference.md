<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Semantic Rules Reference

## Sources of Truth

* `languages/bubas/sem/bubas_sem.json`
* `languages/bubas/sem/src/passes.cpp`
* `languages/bubas/sem/src/json_hooks.cpp`
* `languages/bubas/lowering/`

## Current Rule Set

BUBAS currently has no declarative semantic pass rules:

```json
"passes": []
```

The semantic package does not define builtin types, operator typing tables,
declaration roles, builtin return tables, scope rules, declaration rules, name
binding rules, or type rules.

## Where Rules Currently Live

Current BUBAS behavior is distributed across:

* grammar rules and generated parser behavior;
* AST node definitions and fields;
* handwritten AST to BIR lowering;
* dynamic lowering op contracts;
* BIR interpreter and LLVM lowering behavior;
* regression tests and harness goldens.

For example, BASIC-like statements and expressions are currently understood by
the lowering layer rather than by a semantic pass that first records
`resolvedType` or `resolvedSymbol`.

## Future Rule Categories

If BUBAS receives a full semantic layer, expected rule groups should include:

* line label and target validation;
* variable and array declaration/use facts;
* expression type inference for numeric, string, and boolean-like values;
* procedure/function or `DEF FN` semantics if implemented above lowering;
* builtin statement/function binding;
* input/print/data/read/restore semantic checks;
* dynamic and hardcoded parity rules for all produced semantic facts.

Until those rules exist in source, do not document them as implemented behavior.
