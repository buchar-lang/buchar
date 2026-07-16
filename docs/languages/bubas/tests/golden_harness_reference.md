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

## Current Special Cases

* `t02_goto` has `compile_only` because it represents an intentional infinite
  loop.
* `t13_string_array`, `t14_string_slice`, and `t15_string_array_slice` have
  `harness.skip` in the compile tier because those features are not complete.

`t08_def_fn` is active and has an executable stdout golden. The skipped cases
still have frontend snapshots under `tests/bubas/cases`.

The current inventory is 15 frontend snapshot cases and 18 compile directories.
Of the compile directories, 14 have stdout goldens, 1 is compile-only, and 3 are
skipped.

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
