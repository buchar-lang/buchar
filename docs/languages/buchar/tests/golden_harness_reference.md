<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Golden Harness Reference

Compile-test goldens live beside each test case as expected stdout, compile
error, or runtime-error files.

## Case Layout

```text
tests/buchar/cases/compile/tNN_name/
  main.bu
  expected.stdout.txt
  expected.error.txt          optional
  expected.runtime_error.txt  optional
  stdin.txt          optional
  compile_only       optional
  expect_error       optional
  expect_runtime_error optional
  expect_heap_balance  optional
  harness.skip       optional
```

`compile_only` means the test validates compile parity but does not run an
executable. `expect_error` marks a compile-error case;
`expected.error.txt` also marks a compile-error case after the golden exists.
`expect_runtime_error` marks a case that must compile and then fail at runtime;
its runtime log is compared with `expected.runtime_error.txt` when present.
`expect_heap_balance` additionally compiles and runs the case under
`--heaptrc` and requires it to allocate at least one heap block and to free
every block it allocated; it has no golden file, because balance is a property
of the program while a leak backtrace is a property of the machine. `harness.skip` excludes a case from
discovery.

## Live Inventory

Run the harness-case, marker, skip, and high-water commands in
[Live Repository Inventory](../../../references/development/live_repository_inventory.md)
with `$caseRoot = 'tests/buchar/cases/compile'` and `$mainFile = 'main.bu'`.

Raw marker counts overlap. In particular, `expect_error` and
`expected.error.txt` may both be present in the same directory. The harness also
treats an existing `expected.error.txt` as sufficient to classify a compile
error case, while runtime-error classification requires
`expect_runtime_error`.

## Updating Goldens

Use the harness `update` command with `--force` only when the behavioral change
is intentional and both hardcoded and dynamic outputs already match.

Use a case filter when updating:

```text
python tests/harness/test.py update buchar compile --filter <case-filter> --force --build dev
```
