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

## Expected Compile Errors

A case containing `expect_error` is expected to fail compilation in both modes.
The harness captures the compiler console output from both hardcoded and dynamic
mode, requires the logs to match, and compares the shared log with:

```text
expected.error.txt
```

`expected.error.txt` also marks a case as expected-failing, so the marker can be
omitted after the golden exists.

To write or refresh an expected-error golden:

```text
python tests/buchar/harness/run_compile.py --write-golden <case-filter>
```

## Expected Runtime Errors

A case containing `expect_runtime_error` is expected to compile in both modes
and then exit nonzero at runtime in both modes. The harness compares the runtime
logs across hardcoded and dynamic mode and, when present, compares the shared
log with:

```text
expected.runtime_error.txt
```

Use `--write-golden` with a case filter to write or refresh an expected runtime
error golden only when the runtime behavior change is intentional.

## Filters

The harness accepts an optional substring filter:

```text
python tests/buchar/harness/run_compile.py t64
```

## Parse and Lex Scripts

Windows scripts under `tests/buchar/scripts/windows/` exercise hardcoded and
dynamic lex/parse paths.
