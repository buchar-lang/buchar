# BUCHAR Validation Reference

BUCHAR validation lives under `tests/buchar/`.

## Compile Parity Harness

Run:

```text
python tests/buchar/harness/run_compile.py
```

The harness discovers `tests/buchar/sem/**/main.bu`, compiles each case in both
hardcoded and dynamic mode through `bucle compile --language buchar`, runs the
executables unless the case has `compile_only`, compares hardcoded and dynamic
stdout, then compares with `expected.stdout.txt` when present.

## Filters

The harness accepts an optional substring filter:

```text
python tests/buchar/harness/run_compile.py t64
```

## Parse and Lex Scripts

Windows scripts under `tests/buchar/scripts/windows/` exercise hardcoded and
dynamic lex/parse paths.
