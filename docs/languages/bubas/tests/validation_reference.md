# BUBAS Validation Reference

## Sources of Truth

* `tests/harness/python/test.py`
* `tests/harness/python/run_bubas_frontend.py`
* `tests/harness/python/run_bubas_compile.py`
* `tests/harness/python/bubas_frontend.py`
* `tests/harness/python/bubas_compile.py`
* `tests/bubas/cases/`
* `tests/bubas/compile/`

## Primary Harness

BUBAS has two test tiers matching the Pascalli harness model:

* frontend lexer/parser snapshot tests under `tests/bubas/cases`;
* full compile parity tests under `tests/bubas/compile`.

Use the frontend tier for fast grammar, token, AST-shape, and parser stability
checks. Use the compile tier as the authoritative behavior harness for currently
implemented BUBAS features.

## Frontend Harness

Run:

```powershell
python tests/harness/python/test.py bubas frontend
```

Optional filter:

```powershell
python tests/harness/python/test.py bubas frontend --filter t09
```

The frontend harness discovers `tests/bubas/cases/**/main.bas`, runs lex and
parse in dynamic and hardcoded modes, compares token snapshots, and compares AST
snapshots.

Update frontend goldens with:

```powershell
python tests/harness/python/test.py bubas frontend --update --force
```

## Compile Harness

Run:

```powershell
python tests/harness/python/test.py bubas compile
```

Optional filter:

```powershell
python tests/harness/python/test.py bubas compile --filter t10
```

The compile harness discovers `tests/bubas/compile/**/main.bas` except
directories that contain `harness.skip`. Obtain live totals, marker classes,
skips, and the highest test number with
[Live Repository Inventory](../../../references/development/live_repository_inventory.md),
using `$caseRoot = 'tests/bubas/compile'` and `$mainFile = 'main.bas'`.

For every active case, it compiles both modes:

* `bucle compile --mode dynamic --language bubas --emit exe`
* `bucle compile --mode hardcoded --language bubas --emit exe`

It verifies:

* both modes compile;
* executable stdout matches between modes;
* stdout matches `expected.stdout.txt` for normal runtime cases.

Cases containing `compile_only` require successful compilation in both modes but
do not run the executable. This is used for intentional infinite-loop programs.
Use the live skip/compile-only listing command instead of recording case names
here.

Update compile stdout goldens with:

```powershell
python tests/harness/python/test.py bubas compile --update
```

Temporary outputs are written under `local/tmp/bubas_compile_harness`.

## Compatibility Wrappers

The old commands still work, but they delegate to the unified harness:

```powershell
python tests/bubas/harness/run_parse.py
python tests/bubas/harness/update_golden.py --force
python tests/bubas/harness/run_compile.py
```
