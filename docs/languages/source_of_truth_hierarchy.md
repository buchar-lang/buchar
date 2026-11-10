<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Language Source of Truth Hierarchy

This page ranks source locations for language-specific work. Use it to avoid
mistaking generated artifacts or convenience wrappers for canonical inputs.

## Current support

Determine current support from active harness cases and harness marker/discovery
logic, then confirm it in canonical grammar/JSON and handwritten source.
`implementation_status.md`, `todo.md`, and the phase logs are prose snapshots or
history; none outranks executable evidence. Do not infer support from file
presence alone.

## Grammar

Canonical:

* `languages/<language>/grammar/<language>.bg`
* `languages/<language>/grammar/modules/*.bg`

Generated parser and lexer files are outputs of the generator. If a generated
parser/lexer reveals a bug, fix the grammar or generator path and regenerate.

## AST

Canonical contract:

* `languages/<language>/ast/<language>_ast.json`

Stable AST files under `languages/<language>/ast/include` and
`languages/<language>/ast/src` are the submitted generated API used by stable
builds. Generated development outputs under `out/generated` are not the final
source of truth.

## Semantics

Pascalli:

* `languages/pascalli/sem/pascalli_sem.json`
* `languages/pascalli/sem/src/package.cpp`
* `languages/pascalli/sem/src/passes.cpp`
* `languages/pascalli/sem/src/module_resolution_pass.cpp`
* `languages/pascalli/sem/src/json_hooks.cpp`

BUBAS:

* `languages/bubas/sem/bubas_sem.json`
* `languages/bubas/sem/src/passes.cpp`
* `languages/bubas/sem/src/json_hooks.cpp`

BUBAS currently has no implemented semantic pass body. Most current BUBAS
meaning is enforced by AST shape, lowering, runtime, and tests.

BUCHAR:

* `languages/buchar/sem/buchar_sem.json`
* `languages/buchar/sem/src/package.cpp`
* `languages/buchar/sem/src/passes.cpp`
* `languages/buchar/sem/src/module_resolution_pass.cpp`
* `languages/buchar/sem/src/block_integrity_pass.cpp`
* `languages/buchar/sem/src/json_hooks.cpp`

## Lowering

Pascalli:

* `languages/pascalli/lowering/pascalli_lower.json`
* `languages/pascalli/lowering/src/package.cpp`
* `languages/pascalli/lowering/src/lowering_engine.cpp`
* `languages/pascalli/lowering/src/dynamic_lowerer.cpp`
* `languages/pascalli/lowering/src/pascalli_runtime.cpp`
* `src/compiler/lowering/ops/lower_ops.cpp`

BUBAS:

* `languages/bubas/lowering/bubas_lower.json`
* `languages/bubas/lowering/src/package.cpp`
* `languages/bubas/lowering/src/lowering_engine.cpp`
* `languages/bubas/lowering/src/dynamic_lowerer.cpp`
* `languages/bubas/lowering/src/bubas_lower_ops.cpp`
* `languages/bubas/lowering/src/bubas_runtime.cpp`

BUCHAR:

* `languages/buchar/lowering/buchar_lower.json`
* `languages/buchar/lowering/src/package.cpp`
* `languages/buchar/lowering/src/lowering_engine.cpp`
* `languages/buchar/lowering/src/dynamic_lowerer.cpp`
* `languages/buchar/lowering/src/lower_ops.cpp`
* `languages/buchar/lowering/src/buchar_runtime.cpp`

## Formatter

Pascalli:

* `languages/pascalli/fmt/pascalli_fmt.json`
* `languages/pascalli/fmt/include/`, `languages/pascalli/fmt/src/` (generated canonical)

BUBAS:

* `languages/bubas/fmt/bubas_fmt.json`
* `languages/bubas/fmt/include/`, `languages/bubas/fmt/src/` (generated canonical)

For the generator contract and opcode vocabulary, see
`docs/references/architecture/fmt_system_reference.md`.

## Runtime

Shared LLVM-materialized runtime infrastructure:

* `src/compiler/backend/runtime/llvm_runtime.cpp`

Language runtime materializers:

* `languages/pascalli/lowering/src/pascalli_runtime.cpp`
* `languages/bubas/lowering/src/bubas_runtime.cpp`
* `languages/buchar/lowering/src/buchar_runtime.cpp`

BUBAS's runtime is written in C, as runtime fragments:

* `languages/bubas/runtime/bubas_rt.c`
* `languages/bubas/runtime/bubas_string_rt.c`

## Tests

Pascalli semantic/compile parity:

* `tests/pascalli/cases/compile/`
* `tests/harness/test.py` (`run pascalli compile`)
* `tests/harness/bucle_harness/languages/pascalli.py`

BUBAS parse and compile:

* `tests/bubas/cases/frontend/smoke/` (parse case inputs and AST/token goldens)
* `tests/bubas/cases/compile/` (compile case inputs and stdout goldens)
* `tests/bubas/harness/run_parse.py`
* `tests/bubas/harness/run_compile.py`

The unified primary commands are `python tests/harness/test.py run bubas
frontend --strategy parity --build dev` and `python tests/harness/test.py run bubas compile --strategy parity --build dev`; scripts under
`tests/bubas/harness/` are compatibility wrappers.

BUBAS fmt:

* `tests/bubas/fmt/`
* `tests/bubas/fmt/run_fmt.py`

Pascalli fmt:

* `tests/pascalli/fmt/`
* `tests/pascalli/fmt/run_fmt.py`

BUCHAR compile parity:

* `tests/buchar/cases/compile/`
* `tests/harness/test.py` (`run buchar compile`)
* `tests/buchar/scripts/windows/`

Query current totals, marker classes, skips, and highest test numbers with
[Live Repository Inventory](../references/development/live_repository_inventory.md).
Language validation references define marker semantics.

## Generated Outputs

Generated development outputs under `out/generated/` can be inspected for
diagnosis. They are not final fixes. If the issue is generated-code behavior,
fix the generator or canonical language input, regenerate, and validate.
