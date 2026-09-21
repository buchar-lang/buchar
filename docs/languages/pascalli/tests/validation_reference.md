<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Validation Reference

## Sources of Truth

* `tests/harness/test.py`
* `tests/harness/bucle_harness/languages/pascalli_frontend.py`
* `tests/harness/bucle_harness/languages/pascalli.py`
* `tests/harness/bucle_harness/languages/behavior.py`
* `tests/harness/bucle_harness/deep.py`
* `tests/pascalli/cases/compile/`
* `docs/todo.md`

## Primary Harness

Pascalli has two useful test tiers:

* frontend lexer/parser snapshot tests under `tests/pascalli/cases/frontend`;
* full semantic/compile parity tests under `tests/pascalli/cases/compile`.

Use the frontend tier for fast grammar, token, AST-shape, and parser diagnostic
checks. Use the semantic tier as the authoritative validation for implemented
language behavior.

## Frontend Harness

Run:

```powershell
python tests/harness/test.py run pascalli frontend --strategy parity --build dev
```

Optional filter:

```powershell
python tests/harness/test.py run pascalli frontend --strategy parity --filter <case-name-fragment> --build dev
```

The frontend harness discovers `tests/pascalli/cases/**/main.pas`, runs lex and
parse in dynamic and hardcoded modes, compares token and AST snapshots for smoke
cases, and checks stable error facts for error cases.

Update frontend goldens with:

```powershell
python tests/harness/test.py update pascalli frontend --write-missing --build dev
```

## Full Pipeline Harness

Run:

```powershell
python tests/harness/test.py run pascalli compile --strategy parity --build dev
```

Optional filter:

```powershell
python tests/harness/test.py run pascalli compile --strategy parity --filter <case-name-fragment> --build dev
```

The harness discovers `tests/pascalli/cases/compile/**/main.pas` except directories that
contain `harness.skip`. Obtain live totals, marker classes, and the highest test
number with [Live Repository Inventory](../../../references/development/live_repository_inventory.md),
using `$caseRoot = 'tests/pascalli/cases/compile'` and `$mainFile = 'main.pas'`.

## What It Compares

For each case, the harness runs both modes:

* `bucle compile --mode dynamic --language pascalli`
* `bucle compile --mode hardcoded --language pascalli`

It compares each mode against goldens and also compares dynamic output directly
against hardcoded output for:

* semantic dump;
* BIR;
* LLVM IR;
* executable stdout.

Temporary outputs are written under `local/tmp/sem_harness`.

Each active case is expected to provide all four golden artifacts:

* `expected.sem.txt`;
* `expected.bir`;
* `expected.ll`;
* `expected.stdout.txt`.

## Tool Discovery

The harness finds `bucle.exe` in common build locations or from one of:

* `BUCLE`
* `BUCLE_EXE`
* `BUCHARDK`
* `BUCHARDK_EXE`

It also ensures `BUCHAR_LANG_PATH` includes the repository `languages` directory.

## Completion Rule

For semantic, lowering, runtime, or compile-flow changes, a Pascalli change is
not validated until dynamic and hardcoded outputs match in this harness.

## Compatibility Commands

The direct scripts remain valid compatibility entry points:

```powershell
python tests/harness/test.py run pascalli compile --strategy parity --build dev
python tests/harness/test.py update pascalli compile --force --build dev
```
