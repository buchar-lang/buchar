# Pascalli Validation Reference

## Sources of Truth

* `tests/harness/python/test.py`
* `tests/harness/python/run.py`
* `tests/harness/python/update_golden.py`
* `tests/harness/python/run_sem.py`
* `tests/harness/python/sem_common.py`
* `tests/harness/python/update_golden_sem.py`
* `tests/pascalli/sem/`
* `docs/todo.md`

## Primary Harness

Pascalli has two useful test tiers:

* frontend lexer/parser snapshot tests under `tests/pascalli/cases`;
* full semantic/compile parity tests under `tests/pascalli/sem`.

Use the frontend tier for fast grammar, token, AST-shape, and parser diagnostic
checks. Use the semantic tier as the authoritative validation for implemented
language behavior.

## Frontend Harness

Run:

```powershell
python tests/harness/python/test.py pascalli frontend
```

Optional filter:

```powershell
python tests/harness/python/test.py pascalli frontend --filter <case-name-fragment>
```

The frontend harness discovers `tests/pascalli/cases/**/main.pas`, runs lex and
parse in dynamic and hardcoded modes, compares token and AST snapshots for smoke
cases, and checks stable error facts for error cases.

Update frontend goldens with:

```powershell
python tests/harness/python/test.py pascalli frontend --update --write-missing
```

## Full Pipeline Harness

Run:

```powershell
python tests/harness/python/test.py pascalli sem
```

Optional filter:

```powershell
python tests/harness/python/test.py pascalli sem --filter <case-name-fragment>
```

The harness discovers `tests/pascalli/sem/**/main.pas` except directories that
contain `harness.skip`. Obtain live totals, marker classes, and the highest test
number with [Live Repository Inventory](../../../references/development/live_repository_inventory.md),
using `$caseRoot = 'tests/pascalli/sem'` and `$mainFile = 'main.pas'`.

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
python tests/harness/python/run_sem.py
python tests/harness/python/update_golden_sem.py
```
