# Pascalli Golden Harness Reference

## Sources of Truth

* `tests/harness/python/run_sem.py`
* `tests/harness/python/update_golden_sem.py`
* `tests/harness/python/sem_common.py`
* `tests/pascalli/sem/`

## Frontend Case Layout

Frontend parser cases live under `tests/pascalli/cases/`.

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

Each semantic harness case is a directory under `tests/pascalli/sem/` containing:

* `main.pas`
* `expected.sem.txt`
* `expected.bir`
* `expected.ll`
* `expected.stdout.txt`

Optional files:

* `stdin.txt` - stdin passed to the generated executable.
* `harness.skip` - exclude the case from discovery.

As of this documentation pass, there are 81 non-skipped Pascalli semantic cases.

## Golden Update

Use the update script when intentional behavior changes alter expected output:

```powershell
python tests/harness/python/update_golden_sem.py
```

The normal run harness skips missing goldens and tells the developer to run the
update script.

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
