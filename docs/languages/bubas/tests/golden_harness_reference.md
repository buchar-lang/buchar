# BUBAS Golden Harness Reference

## Sources of Truth

* `tests/bubas/cases/`
* `tests/bubas/compile/`
* `tests/harness/python/bubas_frontend.py`
* `tests/harness/python/bubas_compile.py`
* `tests/harness/python/test.py`

## Frontend Case Layout

Frontend parser cases live under `tests/bubas/cases/smoke/<case>/`.

Each case contains:

* `main.bas`
* `expected.tokens.txt`
* `expected.ast.txt`

These tests are for lexer/parser stability and are deliberately narrower than
the compile harness.

## Compile Case Layout

Compile parity cases live under `tests/bubas/compile/<case>/`.

Normal runtime cases contain:

* `main.bas`
* `expected.stdout.txt`

Special marker files:

* `compile_only` means compile both modes but do not run the executable.
* `harness.skip` excludes the case from compile validation.
* `stdin.txt` provides executable stdin when a future case needs it.

## Live Inventory and Special Cases

Run [Live Repository Inventory](../../../references/development/live_repository_inventory.md)
for both BUBAS roots. Use `$mainFile = 'main.bas'` and set `$caseRoot` to
`tests/bubas/cases` or `tests/bubas/compile`. Its marker listing reports current
`harness.skip` and `compile_only` cases.

## Updating Goldens

Frontend goldens:

```powershell
python tests/harness/python/test.py bubas frontend --update --force
```

Compile stdout goldens:

```powershell
python tests/harness/python/test.py bubas compile --update
```

Only update goldens after confirming the behavior change is intentional and both
dynamic and hardcoded outputs agree.
