<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/6-10 - a type spelled by name keeps a loop's hoisting

**Commit:** `426fcaa8` (2026-10-13)

A `let`/`var` whose type is written by name - an alias, an enum, a record, a
dimension - inside a loop cost every `dynarray` there its `6-3` hoisting, its
`6-6` in-range accesses and its vectorization; between an array's declaration
and its loop it dropped `6-6`'s extent fact. Both are repaired by one rule in
`LoopHeaderScan`. Specification: `buchar-6-10.spec.md`.

## The mechanism

The grammar parses a type written by name as the bare `<dim_expr>` of
`<type_expr>`, so its spelling is a `DimNameASTNode` (`meter / second^2` a
`DimBinaryOpASTNode` over a `DimPowerASTNode`). `LoopHeaderScan::pre` skips a
`*TypeASTNode` whole as a type spelling, but no dimension node ends in
`TypeASTNode` and none was listed as inert, so the scan returned unstable.
`6-6`'s fact carrying in `lower_list_stmt` reads the same scan.

## The fix

`LoopHeaderScan::pre` returns `SkipChildren` for `DimNameASTNode`,
`DimBinaryOpASTNode`, `DimUnaryOpASTNode`, `DimPowerASTNode` and
`DimNumberASTNode`, beside the `*TypeASTNode` rule and for its reason.
`DimDeclASTNode` is a top-level declaration and is not added.

**The probe the specification asked for.** Only `buchar_dimensions.bgsyn`
creates a dimension node, and one reaches a statement in three positions: a
declaration's `TYPE` (the bare `<dim_expr>`, or inside `quantity[...]`, which is
already a `*TypeASTNode`), a declaration's `in` `SOURCE_UNIT`, and a `dim`
declaration. Semantics folds `SOURCE_UNIT` into a constant in
`sem.sourceUnitScales` (`hook_buchar_apply_source_unit`), and no BUCHAR
lowering source names any dimension node. None lowers to code, so the rule
covers every position, not type positions only. `node_type_is` matches by
suffix; no other AST node name ends in one of the five.

The allowlist rule in `implementation_constraints.md` - a kind added must not
be able to change any header - holds: a node that lowers to nothing cannot.

## Parity

The scan runs in the Tier-C lowering both modes call
(`impl_buchar_lower_while`, `impl_buchar_lower_for_in`), so the change reaches
both by construction; the parity suite confirms it.

## Measured

On the recording machine, an i7-10700, not the specification's i5-8350U. The
Stable tree was built from the base before the edit, so Stable against Dev is
before against after on one binary layout.

**The specification's kernel,** `for i in range(n): let x: T = a[i]; ...`,
per call, smallest of three rounds of 20 000 calls (500 at `n = 10^6`), two
runs, `local/playground/buchar/b6_10/timed.bu`:

| `T` | hoisted / vector ops, before -> after | n = 16 384, before | after | n = 10^6, before | after |
| --- | --- | ---: | ---: | ---: | ---: |
| `float` | 5 / 20 -> 5 / 20 | 2.41-2.44 us | 2.38-2.43 us | 455-478 us | 444-460 us |
| alias `real` | 0 / 0 -> 5 / 20 | 12.4-12.5 us | 2.40 us | 921-931 us | 453-469 us |
| enum `tag` | 0 / 0 -> 5 / 20 | 12.5 us | 2.39 us | 909-920 us | 446-464 us |
| record `pair` | 0 / 0 -> 5 / 20 | 12.5 us | 2.36-2.41 us | 918-922 us | 468-478 us |
| quantity `length` | 0 / 0 -> 5 / 20 | 12.3-12.5 us | 2.37-2.40 us | 940-961 us | 454-484 us |

Every named row now matches the `float` row, as the specification required.

**`interpreter`,** `n = 10^6`, smallest of three, two runs: as written
2.02-2.03 s before, 1.52 s after; `let op := code[pc];` 1.53-1.58 s; C++
1.45-1.51 s, C++ with libc++ hardening 1.53-1.62 s. The re-recorded lane is
1.01-1.08x C++ against 1.37-1.40x before; the rest of the gap is bounds
checking.

**The examples.** `physics/04_projectile` and `06_rc_circuit` compile as
written to the same `buchar_dynarray_at` count as with their loop-nested
named-type declarations rewritten to the inferred form (6 and 39).

## Decisions taken without a gate

- **The record moved to this machine.** The maintainer chose to re-record
  `interpreter` on the i7-10700 rather than defer it to the i5-8350U reference
  machine: `results/i7-10700.json` replaces `results/i5-8350u.json`.
  `generate_content.py` keeps one record per benchmark, so the old one is
  removed. The README's variant table is re-measured on the same machine; its
  *What interpreting costs* table stays the i5-8350U measurement and now says
  so.

## Files changed

- **Lowering:** `languages/buchar/lowering/src/lower_ops.cpp`.
- **Tests:** new `tests/buchar/cases/compile/t1279_dynarray_loop_named_type_hoist_bir/`,
  `t1280_dynarray_while_named_type_hoist_bir/` and
  `t1281_dynarray_named_type_extent_fact_bir/`, each `main.bu`,
  `expect_heap_balance`, `expected.stdout.txt`, `expected.sem.txt`,
  `expected.bir`, `expected.ll`.
- **Benchmark:** `benchmarks/cross_language/interpreter/results/i7-10700.json`
  (new; `i5-8350u.json` removed), its `content/` (`results.md`,
  `provenance.md`, `ratio.svg`, `seconds.svg`) and `README.md`.
- **Documentation:** `docs/languages/buchar/authoring/benchmarks/cross_language/07_interpreter_master.md`
  and the rendered `docs/languages/buchar/benchmarks/cross_language/interpreter.md`;
  `docs/references/phases/buchar-benchmark.md` (the defect's constraint
  dropped, `6-10` out of the re-record list); `docs/todo.md` (`6-10` closed);
  the specification moved to `buchar-6-10.spec.md`; this log.

## Generated files regenerated

`bucle gen` for BUCHAR, PASCALLI and BUBAS before the first Dev build. No
canonical JSON or generator changed, so nothing was submitted. Benchmark
content by `benchmarks/generate_content.py`; pages by `render_snippet_docs.py`.

## Validated

- Dev and Stable built with no warning.
- Dev, `--strategy parity`: BUCHAR compile 1374/1374. Only BUCHAR Tier-C
  lowering changed, so PASCALLI and BUBAS were not run.
- Stable, `--strategy hardcoded`: BUCHAR compile 1374/1374.
- The three new cases fail their `--deep` goldens on the pre-fix Stable tree
  and pass on Dev; their goldens were written by `test.py update --deep` under
  parity.
- Dev, `--strategy hardcoded --deep`: 1364/1374. The 10 failures are deferred
  `9-2`'s drifted goldens, the same cases it names; each fails identically on
  the pre-fix tree, with byte-identical output before and after the change.
  No existing golden changes, `t1185` and `t1208` included.
- `check_examples.py --build dev --filter buchar`: 46/46.
- `test.py idempotence --language buchar --build dev`: OK.
- `generate_content.py --check`, `render_snippet_docs.py --check`,
  `validate_agent_docs.py`, `generate_phase_index.py`, `git diff --check`:
  clean.
- `check_license_headers.py`: one finding, `docs/references/phases/buchar-6-10.md`,
  which the index still lists until the move to `buchar-6-10.spec.md` is
  staged; every new file passes.

## Remaining risk

- `interpreter` is the one benchmark recorded on the i7-10700; every other
  page reports the i5-8350U, and `method.md` still says records are made on the
  same reference machine. Cross-page comparison of absolute times is not
  meaningful until the records share a machine again.
- The specification measured the kernels on the i5-8350U at 4.9-7x; on the
  i7-10700 the defect cost 5.2x in L2 and about 2x memory-bound. The ratios
  differ by machine; the IR does not.
