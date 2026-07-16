# BUCHAR Validation Reference

BUCHAR validation lives under `tests/buchar/`.

## Current Inventory

`tests/buchar/sem/` contains 335 case directories. Four contain `harness.skip`,
so the harness discovers 331 active cases:

* 226 normal runtime cases with `expected.stdout.txt`;
* 96 expected compile-error cases with `expected.error.txt`;
* 4 expected runtime-error cases with `expected.runtime_error.txt`;
* 5 `compile_only` cases.

Some expected-error directories contain both the marker and its golden. These
numbers classify case directories and are not a sum of raw marker-file counts.

## Compile Parity Harness

Run:

```text
python tests/buchar/harness/run_compile.py
```

The harness discovers `tests/buchar/sem/**/main.bu`, compiles each case in both
hardcoded and dynamic mode through `bucle compile --language buchar`, runs the
executables unless the case has `compile_only`, compares hardcoded and dynamic
stdout, then compares with `expected.stdout.txt` when present.

`harness.skip` excludes a directory from discovery. A `compile_only` case must
compile in both modes but is not executed.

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

## What Parity Means Here

The harness requires hardcoded and dynamic modes to agree on:

* whether compilation succeeds;
* normalized compiler logs for expected compile errors;
* runtime exit code and combined runtime log for expected runtime errors;
* executable stdout for normal runtime cases.

Unlike the PASCALLI semantic harness, the BUCHAR harness does not currently
compare semantic dumps, BIR files, or LLVM IR files.

## Filters

The harness accepts an optional substring filter:

```text
python tests/buchar/harness/run_compile.py t64
```

## Parse and Lex Scripts

Windows scripts under `tests/buchar/scripts/windows/` exercise hardcoded and
dynamic lex/parse paths.
