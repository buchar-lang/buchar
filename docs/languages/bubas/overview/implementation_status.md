<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Implementation Status

BUBAS is implemented through parser, AST, provider, a two-stage semantic safety
filter, state-machine lowering with all core statement types, runtime helper
usage, source formatting, parse harness, and compile parity harness. The active
harness and `docs/todo.md` determine remaining work.

## Status Sources

* `docs/references/development/logs/`
* `docs/todo.md`
* `languages/bubas/`
* `tests/bubas/`
* `tests/harness/test.py`
* `tests/bubas/harness/run_parse.py`
* `tests/bubas/harness/run_compile.py`
* `tests/bubas/fmt/run_fmt.py`

## Completed Areas

| Area | Status | Evidence |
| --- | --- | --- |
| grammar and AST | implemented | BUBAS-1/2/3 in the phase logs, `languages/bubas/grammar/`, `languages/bubas/ast/bubas_ast.json` |
| generated frontend and tool wiring | implemented | BUBAS-4 in the phase logs, `languages/bubas/tools/bubas/` |
| parser harness | implemented | BUBAS-5 in the phase logs, unified BUBAS frontend suite |
| semantic safety filter | implemented | BUBAS/SEM-1 in the phase logs, `languages/bubas/sem/src/semantic_filter_pass.cpp` |
| dynamic lowering bootstrap | implemented | BUBAS-6 BIR-infra in the phase logs |
| simple statements | implemented | BUBAS-6 BIR-1 in the phase logs |
| `IF THEN` | implemented | BUBAS-6 BIR-2 in the phase logs |
| state-machine `GOTO` / `GOSUB` / `RETURN` | implemented | BUBAS-6 BIR-3 in the phase logs, `docs/languages/bubas/bubas_state_machine.md` |
| `FOR` / `NEXT` | implemented | BUBAS-6 BIR-4 in the phase logs |
| numeric arrays | implemented | BUBAS BIR-5 in the phase logs |
| ARC-managed string variables/functions | implemented for covered cases | BUBAS BIR-6 in the phase logs |
| `DEF FN` / user-defined functions | implemented | BUBAS BIR-7 in the phase logs |
| `INPUT`, math library, `RND`, error guards | implemented | BUBAS BIR-8 in the phase logs |
| source formatter | implemented | FMT-1/FMT-3/FMT-4 in the phase logs, `languages/bubas/fmt/`, `tests/bubas/fmt/` |

## Live Test Coverage

Query frontend and compile totals, marker classes, skipped/compile-only cases,
and highest test numbers with
[Live Repository Inventory](../../../references/development/live_repository_inventory.md).
Use `$mainFile = 'main.bas'` and the roots `tests/bubas/cases` and
`tests/bubas/cases/compile`. Enumerate formatter cases directly with:

```powershell
Get-ChildItem -LiteralPath tests/bubas/fmt -Directory |
  Select-Object -ExpandProperty Name
```

## Remaining Work

| Topic | Status | Source |
| --- | --- | --- |
| string arrays and slices | inspect live skipped tests | `tests/bubas/cases/compile/**/harness.skip` |

## Validation Expectation

After BUBAS parser changes:

```text
python tests/harness/test.py run bubas frontend --strategy parity --build dev
```

After BUBAS lowering or runtime changes:

```text
python tests/harness/test.py run bubas compile --strategy parity --build dev
```

After BUBAS formatter changes:

```text
python tests/bubas/fmt/run_fmt.py
```

The compile harness compares dynamic and hardcoded modes and checks stdout
against per-case goldens. The scripts under `tests/bubas/harness/` remain
compatibility wrappers around the unified harness.
