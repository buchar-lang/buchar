<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L5 complete: E5-4 (golden tests)

Six test cases under `tests/pascalli/sem/`:

- `subrange_basic` — `Digits = 0..9; d := 5; writeln(d)` → `5`
- `subrange_arith` — `Small = 0..100; a := 3; b := 4; writeln(a + b)` → `7`
- `subrange_compare` — `Range = 1..10; x := 5`; three comparisons (`<`, `=`, `>`) → `1 1 0`
- `subrange_array_bounds_unchanged` — `array [1..5] of integer`; defensive test confirming
  array bounds still parse as `ArrayTypeSpecificationASTNode`, not `SubrangeTypeASTNode` → `10 20`
- `subrange_ord` — `Level = 0..9; l := 7; writeln(ord(l))` → `7`
- `subrange_assign_bounds` — `ByteRange = 0..255`; boundary values 0 and 255 → `0 255`

Each directory contains `main.pas`, `expected.stdout.txt`, `expected.sem.txt`, `expected.bir`,
`expected.ll`. Bootstrapped via `update_golden_sem.py --write-missing tests/pascalli/sem`.

`run_sem.py` → OK (60 tests, up from 54). L5 subrange types fully shipped.

---
