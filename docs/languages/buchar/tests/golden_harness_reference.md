# BUCHAR Golden Harness Reference

Compile-test goldens live beside each test case as `expected.stdout.txt`.

## Case Layout

```text
tests/buchar/sem/tNN_name/
  main.bu
  expected.stdout.txt
  stdin.txt          optional
  compile_only       optional
  harness.skip       optional
```

`compile_only` means the test validates compile parity but does not run an
executable. `harness.skip` excludes a case from discovery.

## Updating Goldens

Use the harness `--write-golden` option only when the behavioral change is
intentional and both hardcoded and dynamic outputs already match.
