<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Implementation Status

Pascalli is implemented end-to-end across grammar, AST, semantic passes,
lowering, runtime helper usage, and validation. It is not described as
"finished" here because `docs/todo.md` still tracks optional and infrastructure
follow-up work.

## Status Sources

* `docs/references/development/logs/`
* `docs/todo.md`
* `languages/pascalli/`
* `tests/pascalli/`
* `tests/harness/test.py`

## Completed Areas

| Area | Status | Evidence |
| --- | --- | --- |
| Grammar and generated parser/lexer | implemented | `languages/pascalli/grammar/`, `languages/pascalli/parser/`, `languages/pascalli/lexer/` |
| AST contract and registration | implemented | `languages/pascalli/ast/pascalli_ast.json`, `languages/pascalli/ast/src/registry.cpp` |
| Semantic package and generated passes | implemented | `languages/pascalli/sem/pascalli_sem.json`, `languages/pascalli/sem/src/passes.cpp` |
| Semantic bridge/unit pass | implemented | `languages/pascalli/sem/src/module_resolution_pass.cpp`, L9/L9b entries in the phase logs |
| Dynamic semantic parity | implemented for covered cases | unified `--strategy parity --deep`, L9b entry in the phase logs |
| AST-to-BIR lowering package | implemented | `languages/pascalli/lowering/pascalli_lower.json`, `languages/pascalli/lowering/src/package.cpp` |
| Hardcoded lowerer | implemented | `languages/pascalli/lowering/src/lowering_engine.cpp`, `languages/pascalli/interface/src/lowering_entrypoint.cpp` |
| Runtime helper use | implemented for current features | `src/compiler/backend/runtime/llvm_runtime.cpp`, `languages/pascalli/lowering/` |
| Fixed-capacity strings | implemented | `string[N]` grammar/semantics, shared fixed-string runtime, and `tests/pascalli/cases/compile/fixed_string_*` |
| Default heap strings | implemented | null-as-empty runtime contract and scalar, record, array, and unit-global compile cases |
| Units and linkage | implemented | L9b entry in the phase logs, `tests/pascalli/cases/compile/uses_*` |
| Source formatter | implemented | FMT-1/FMT-2/FMT-4 in the phase logs, `languages/pascalli/fmt/`, `tests/pascalli/fmt/` |

## Feature Completion Highlights

the phase logs record Pascalli completion phases through:

* L2 record types
* L3 pointer types
* L4 enumeration, char, and ordinal integer subtypes
* L5 subrange types
* L9 and L9b units, `uses`, interface/implementation, initialization/finalization,
  multi-file EXE compilation, and dynamic/hardcoded parity
* fixed-capacity `string[N]` values, conversions, routine ABI, aggregates,
  units, builtins, I/O, and checked overflow behavior

The semantic harness currently contains broad feature coverage under
`tests/pascalli/cases/compile/`, including arrays, records, pointers, enums, sets,
strings, subranges, units, procedures, functions, parameters, loops, branches,
and I/O cases. Query live totals, skips, and the highest test number with
[Live Repository Inventory](../../../references/development/live_repository_inventory.md).

## Remaining or Future Work

| Topic | Status | Source |
| --- | --- | --- |
| nested procedures and static links | optional, last | `docs/todo.md` L8 |
| runtime ownership model | infrastructure decision pending | `docs/todo.md` B1 |
| promotion of reusable Pascalli helpers | BUCHAR-preparation task | `docs/todo.md` BUCHAR preparation |

## Validation Expectation

For any semantic, lowering, BIR, LLVM, or runtime change that could affect
Pascalli, run the focused case first, then:

```text
python tests/harness/test.py run pascalli compile --strategy parity --build dev
```

The harness compares dynamic and hardcoded semantic dumps, BIR, LLVM IR, and
executable stdout for every active case. The direct
`python tests/harness/test.py run pascalli compile --strategy parity --build dev` command remains available as a
compatibility entry point.
