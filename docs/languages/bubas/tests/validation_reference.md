<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Validation Reference

## Sources of Truth

* `tests/harness/test.py`
* `tests/harness/bucle_harness/languages/bubas_frontend.py`
* `tests/harness/bucle_harness/languages/bubas.py`
* `tests/harness/bucle_harness/languages/behavior.py`
* `tests/bubas/cases/`
* `tests/bubas/cases/compile/`

## Primary Harness

BUBAS has two test tiers matching the Pascalli harness model:

* frontend lexer/parser snapshot tests under `tests/bubas/cases/frontend`;
* full compile parity tests under `tests/bubas/cases/compile`.

Use the frontend tier for fast grammar, token, AST-shape, and parser stability
checks. Use the compile tier as the authoritative behavior harness for currently
implemented BUBAS features.

## Frontend Harness

Run:

```powershell
python tests/harness/test.py run bubas frontend --strategy parity --build dev
```

Optional filter:

```powershell
python tests/harness/test.py run bubas frontend --strategy parity --filter t09 --build dev
```

The frontend harness discovers `tests/bubas/cases/**/main.bas`, runs lex and
parse in dynamic and hardcoded modes, compares token snapshots, and compares AST
snapshots.

Update frontend goldens with:

```powershell
python tests/harness/test.py update bubas frontend --force --build dev
```

## Compile Harness

Run:

```powershell
python tests/harness/test.py run bubas compile --strategy parity --build dev
```

Optional filter:

```powershell
python tests/harness/test.py run bubas compile --strategy parity --filter t10 --build dev
```

The compile harness discovers `tests/bubas/cases/compile/**/main.bas` except
directories that contain `harness.skip`. Obtain live totals, marker classes,
skips, and the highest test number with
[Live Repository Inventory](../../../references/development/live_repository_inventory.md),
using `$caseRoot = 'tests/bubas/cases/compile'` and `$mainFile = 'main.bas'`.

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
python tests/harness/test.py update bubas compile --force --build dev
```

Temporary outputs are written under `local/tmp/bubas_compile_harness`.

## Compatibility Wrappers

The old commands still work, but they delegate to the unified harness:

```powershell
python tests/bubas/harness/run_parse.py
python tests/bubas/harness/update_golden.py --force
python tests/bubas/harness/run_compile.py
```
