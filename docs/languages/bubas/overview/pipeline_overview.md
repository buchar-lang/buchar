<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Pipeline Overview

BUBAS uses BUCLE's frontend and backend infrastructure, but its control-flow
lowering is BASIC-specific. A BUBAS program lowers into a native state-machine
dispatch loop rather than a tree of structured control-flow constructs.

```text
BUBAS source
-> BUBAS lexer/parser
-> BUBAS AST
-> minimal semantic context
-> state-machine BIR lowering
-> bir::Module
-> LLVM IR
-> object / executable
```

## Source Files

* `languages/bubas/interface/src/provider_adapter.cpp`
* `languages/bubas/interface/src/bubas_control_panel.cpp`
* `languages/bubas/grammar/bubas.bg`
* `languages/bubas/grammar/modules/*.bg`
* `languages/bubas/sem/bubas_sem.json`
* `languages/bubas/lowering/bubas_lower.json`
* `languages/bubas/lowering/src/lowering_engine.cpp`
* `languages/bubas/lowering/src/dynamic_lowerer.cpp`
* `languages/bubas/lowering/src/package.cpp`
* `languages/bubas/lowering/src/bubas_lower_ops.cpp`
* `languages/bubas/lowering/src/bubas_runtime.cpp`
* `languages/bubas/runtime/bubas_rt.c`, `languages/bubas/runtime/bubas_string_rt.c`
* `tests/harness/test.py`
* `tests/harness/bucle_harness/languages/behavior.py`

## Provider and Frontend

The BUBAS provider registers under the `bubas` language key and supplies:

* lexer spec
* parser construction
* file parsing
* language-scoped AST node registration

The manifest enables lexer, parser, AST, init, and tool generation. It marks
`sem.enabled` as `false`, while stable semantic files remain present in
`languages/bubas/sem/`.

## Semantic Stage

BUBAS uses a minimal/no-semantic-analysis model compared with Pascalli.
`bubas_sem.json` exists, but the manifest currently disables semantic
generation. Much of the current language meaning, especially type distinction
between numeric and string identifiers, is handled by AST shape and lowering
context logic rather than by a rich `sem::Context`.

## Lowering Stage

Lowering is the central BUBAS implementation layer. Dynamic interpretation and
the generated hardcoded engine must remain equivalent. Both call Tier C
implementations in `languages/bubas/lowering/src/bubas_lower_ops.cpp`.

The state-machine lowering model creates:

* program counter slot
* dispatch block
* one or more check blocks
* one line block per BASIC line
* GOSUB return stack
* FOR/NEXT loop records
* entry-block allocas for variables and arrays

See [State-Machine Dispatch](../bubas_state_machine.md).

## Runtime and Backend

BUBAS lowering calls runtime helpers for printing, power, strings, ARC-managed
string values, and other BASIC operations. They are written in C as two
runtime fragments, `languages/bubas/runtime/bubas_rt.c` and
`bubas_string_rt.c`, which `languages/bubas/lowering/src/bubas_runtime.cpp`
registers.

Both dynamic and hardcoded BUBAS compile modes are validated by
`python tests/harness/test.py run bubas compile --strategy parity --build dev`.
