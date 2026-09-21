<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Validation Reference

BUCHAR validation lives under `tests/buchar/`.

## Live Inventory

Run the harness-case, marker, skip, and high-water commands in
[Live Repository Inventory](../../../references/development/live_repository_inventory.md)
with `$caseRoot = 'tests/buchar/cases/compile'` and `$mainFile = 'main.bu'`.
Raw marker files may overlap; the live classifier applies harness precedence.

## Compile Parity Harness

Run:

```text
python tests/harness/test.py run buchar compile --strategy parity --build dev
```

The harness discovers `tests/buchar/cases/compile/**/main.bu`, compiles each case in both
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
python tests/harness/test.py update buchar compile --filter <case-filter> --force --build dev
```

## Expected Runtime Errors

A case containing `expect_runtime_error` is expected to compile in both modes
and then exit nonzero at runtime in both modes. The harness compares the runtime
logs across hardcoded and dynamic mode and, when present, compares the shared
log with:

```text
expected.runtime_error.txt
```

Use the `update` command with `--filter` and `--force` to refresh an expected
runtime error golden only when the runtime behavior change is intentional.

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
python tests/harness/test.py run buchar compile --strategy parity --filter t64 --build dev
```

## Parse and Lex Scripts

Windows scripts under `tests/buchar/scripts/windows/` exercise hardcoded and
dynamic lex/parse paths.
