<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Golden Harness Reference

## Sources of Truth

* `tests/bubas/cases/`
* `tests/bubas/cases/compile/`
* `tests/harness/test.py`
* `tests/harness/bucle_harness/languages/bubas_frontend.py`
* `tests/harness/bucle_harness/languages/bubas.py`
* `tests/harness/bucle_harness/languages/behavior.py`

## Frontend Case Layout

Frontend parser cases live under `tests/bubas/cases/frontend/smoke/<case>/`.

Each case contains:

* `main.bas`
* `expected.tokens.txt`
* `expected.ast.txt`

These tests are for lexer/parser stability and are deliberately narrower than
the compile harness.

## Compile Case Layout

Compile parity cases live under `tests/bubas/cases/compile/<case>/`.

Normal runtime cases contain:

* `main.bas`
* `expected.stdout.txt`

Special marker files:

* `compile_only` means compile both modes but do not run the executable.
* `expect_heap_balance` also compiles and runs the case under `--heaptrc` and
  requires the case to allocate at least one heap block and every block it
  allocated to be freed by exit.
* `harness.skip` excludes the case from compile validation.
* `stdin.txt` provides executable stdin when a future case needs it.

## Live Inventory and Special Cases

Run [Live Repository Inventory](../../../references/development/live_repository_inventory.md)
for both BUBAS roots. Use `$mainFile = 'main.bas'` and set `$caseRoot` to
`tests/bubas/cases` or `tests/bubas/cases/compile`. Its marker listing reports current
`harness.skip` and `compile_only` cases.

## Updating Goldens

Frontend goldens:

```powershell
python tests/harness/test.py update bubas frontend --force --build dev
```

Compile stdout goldens:

```powershell
python tests/harness/test.py update bubas compile --force --build dev
```

Only update goldens after confirming the behavior change is intentional and both
dynamic and hardcoded outputs agree.
