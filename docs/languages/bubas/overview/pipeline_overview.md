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
* `languages/bubas/grammar/bubas.bgsyn`
* `languages/bubas/grammar/modules/*.bgsyn`
* `languages/bubas/sem/bubas_sem.json`
* `languages/bubas/lowering/src/bir_lowerer.cpp`
* `languages/bubas/lowering/src/dynamic_lowerer.cpp`
* `languages/bubas/lowering/src/package.cpp`
* `languages/bubas/runtime/bubas_runtime.cpp`
* `tests/harness/python/test.py`
* `tests/harness/python/bubas_compile.py`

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

Lowering is the central BUBAS implementation layer. The hardcoded lowerer and
dynamic prebuilt package must remain equivalent.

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
string values, and other BASIC operations. Some helpers are represented in
`languages/bubas/runtime/bubas_runtime.cpp`; LLVM-materialized runtime bodies
live in the shared backend runtime layer.

Both dynamic and hardcoded BUBAS compile modes are validated by
`python tests/harness/python/test.py bubas compile`.
