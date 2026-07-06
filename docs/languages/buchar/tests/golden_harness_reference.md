# BUCHAR Golden Harness Reference

Compile-test goldens live beside each test case as expected stdout, compile
error, or runtime-error files.

## Case Layout

```text
tests/buchar/sem/tNN_name/
  main.bu
  expected.stdout.txt
  expected.error.txt          optional
  expected.runtime_error.txt  optional
  stdin.txt          optional
  compile_only       optional
  expect_error       optional
  expect_runtime_error optional
  harness.skip       optional
```

`compile_only` means the test validates compile parity but does not run an
executable. `expect_error` marks a compile-error case;
`expected.error.txt` also marks a compile-error case after the golden exists.
`expect_runtime_error` marks a case that must compile and then fail at runtime;
its runtime log is compared with `expected.runtime_error.txt` when present.
`harness.skip` excludes a case from discovery.

## Updating Goldens

Use the harness `--write-golden` option only when the behavioral change is
intentional and both hardcoded and dynamic outputs already match.
