# Pascalli Validation Reference

## Sources of Truth

* `tests/harness/python/run_sem.py`
* `tests/harness/python/sem_common.py`
* `tests/harness/python/update_golden_sem.py`
* `tests/pascalli/sem/`
* `docs/to-do.md`

## Primary Harness

Run:

```powershell
python tests/harness/python/run_sem.py
```

Optional filter:

```powershell
python tests/harness/python/run_sem.py <case-name-fragment>
```

The harness discovers `tests/pascalli/sem/**/main.pas` except directories that
contain `harness.skip`.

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
