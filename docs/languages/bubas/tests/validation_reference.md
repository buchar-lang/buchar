# BUBAS Validation Reference

## Sources of Truth

* `tests/bubas/harness/run_parse.py`
* `tests/bubas/harness/run_compile.py`
* `tests/bubas/programs/`
* `tests/bubas/golden/`
* `tests/bubas/compile_golden/`

## Parse Harness

Run:

```powershell
python tests/bubas/harness/run_parse.py
```

Optional filters are filename fragments:

```powershell
python tests/bubas/harness/run_parse.py t01 t09
```

The parse harness runs `bubas parse --print-ast`, strips common output headers,
and compares the AST dump against `tests/bubas/golden/<program>.txt`.

## Compile Harness

Run:

```powershell
python tests/bubas/harness/run_compile.py
```

Optional filter:

```powershell
python tests/bubas/harness/run_compile.py t10
```

The compile harness compiles every non-skipped `.bas` program in both hardcoded
and dynamic mode through `bucle compile --language bubas --emit exe`.

It verifies:

* both modes compile;
* executable stdout matches between modes;
* stdout matches `tests/bubas/compile_golden/<program>.txt` when a golden exists.

Temporary outputs are written under `local/tmp/bubas_compile_harness`.

## Dynamic Mode Syntax

Dynamic compile mode passes:

```text
--syntax languages/bubas/grammar/bubas.bgsyn
```

This keeps dynamic parsing aligned with the grammar source.
