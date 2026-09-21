<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Golden Harness Reference

## Sources of Truth

* `tests/harness/test.py`
* `tests/harness/bucle_harness/languages/behavior.py`
* `tests/harness/bucle_harness/deep.py`
* `tests/pascalli/cases/compile/`

## Frontend Case Layout

Frontend parser cases live under `tests/pascalli/cases/frontend/`.

Smoke cases usually contain:

* `main.pas`
* `expected.tokens.txt`
* `expected.ast.txt`

Error cases contain:

* `main.pas`
* `expect.error`
* optional `expected.diagnostics.txt`
* optional `expected.got.txt`
* optional `expected.loc.txt`

These tests are for lexer/parser stability and are deliberately narrower than
the semantic harness.

## Full Pipeline Case Layout

Each semantic harness case is a directory under `tests/pascalli/cases/compile/` containing:

* `main.pas`
* `expected.sem.txt`
* `expected.bir`
* `expected.ll`
* `expected.stdout.txt`

Optional files:

* `stdin.txt` - stdin passed to the generated executable.
* `harness.skip` - exclude the case from discovery.

Obtain live totals, marker classes, skips, and the highest test number with
[Live Repository Inventory](../../../references/development/live_repository_inventory.md),
using `$caseRoot = 'tests/pascalli/cases/compile'` and `$mainFile = 'main.pas'`.

## Golden Update

Use the update script when intentional behavior changes alter expected output:

```powershell
python tests/harness/test.py update pascalli compile --force --build dev
```

The direct `python tests/harness/test.py update pascalli compile --force --build dev` command remains a
compatibility entry point. Only update goldens after confirming the behavior
change is intentional and dynamic and hardcoded outputs agree.

## Mismatch Files

When dynamic and hardcoded outputs differ, the harness writes diagnostic files
under the case-local `_mismatch_sem` directory:

* `<tag>.dynamic.txt`
* `<tag>.hardcoded.txt`
* `<tag>.diff.txt`

The directory is removed automatically after a clean run for that case.

## Normalization

The harness normalizes line endings, strips ANSI escape codes, and removes
compiler "wrote ..." chatter from semantic stdout before comparing the semantic
dump.
