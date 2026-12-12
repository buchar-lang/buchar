<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/6-6 - bounds checks a loop proves

**Commit:** `e4648bf5` (2026-10-09)

In `for i in range(na):` over `var r: dynarray[int, na];` every `r[i]` kept
`i < extent`, and so did every access to the operands: `6-3` hoisted each
extent as a header read on loop entry, after the opaque `new_shaped` call had
run, so LLVM could not relate it to `na`. In both arms of an `if` the checked
store also kept the arms from becoming a select. Lowering now states what it
knows about an extent, and drops the check where a `range` proves the index.

## The gate

DG-6-6-A, resolved by the maintainer before implementation as (B) and (C)
together; the option analysis is in
`docs/languages/buchar/design_visions_and_plans.md`.

The evidence came from the unoptimized IR of the benchmark's `subtract` and
`add`, annotated by hand and re-run through `opt -O2`. In `subtract` four
checks survived. The creation extent alone removed `r`'s two. Giving every
hoisted extent the value read before `new_shaped` removed all four and left a
branch-free, unrolled loop, 43.3 ms to 37.1 ms on a 20 000-limb probe. The
entry's third option, an `llvm.assume` in BIR, removed the same checks as that
substitution, at the cost of a core op. In `add` the result is created with
`na + 1`, and no fact removed its checks: BUCHAR integers wrap, so lowering
cannot mark the add `nsw`, and `assume(extent >= 0)` did not help
ConstraintElimination. Only a proof in lowering covers that shape.

## Extent facts (B)

`impl_buchar_lower_stmt_sequence` lowers each statement through
`lower_list_stmt`, which keeps `Context::extentFacts` true at the next
statement:

- after a dynarray declaration with no initializer, one fact per axis: the
  compile-time extent, or the `DIMS` expression when it is pure - integer
  literals and local `int` lets under `+`, `-`, `*` - and every runtime extent
  lowered, which is exactly when `impl_dynarray_default_alloc` uses them;
- after `let n: int = a.dimensions(k)`, axis k of `a` is `n`;
- before a statement that `6-3`'s allowlist calls unstable, every fact is
  dropped, so none reaches its nested blocks;
- after any statement, the facts its nested blocks added are dropped, since
  they hold only on paths through those blocks.

When a loop hoists an array, an axis whose fact is a single let or a constant
takes that value instead of `buchar_dynarray_dimension_or`. The let is loaded
from its slot, which mem2reg turns into the value the declaration computed.

A `let` is not identifiable from its symbol: it is declared as a `Variable`
whose `declNode` is its name, like a `var` save for mutability, and so is a
loop variable. `Context::intLets` therefore records the `int` lets the lists
bound, which relies on the semantics refusing assignment to a let.

## In-range accesses (C)

`impl_buchar_lower_for_in` records a `for v in range(E)` - or `range(lo, E)`
with a literal `lo >= 0`, and a `borrow` loop variable - in
`Context::rangeLoops` while it lowers, with the number of hoist frames that
existed once its own frame was pushed. An access to a hoisted array is
addressed with no check, as `data + flat * elem_size` through BIR `gep`, when
every index is such a variable, its loop runs inside the frame that hoisted the
array, and its E bounds that axis:

- E is spelled like the extent's fact, name for name;
- E is `x.dimensions(k)` of the array itself, needing no fact;
- the fact is a constant at least E's literal;
- for rank 1, the fact is `E + c` with a literal `c >= 0`. A rank-1 extent is
  never negative, so the sum did not wrap.

The frame condition matters only for the `.dimensions` form, whose E an outer
loop may have read before its own body resized the array; `t1207` is that case.

## Measured

Chudnovsky pi at 100 000 digits, the BUCHAR lane built by the Dev compiler with
and without this change, smallest of 5 trials, interleaved over 4 rounds:
before 0.627, 0.612, 0.609, 0.608 s; after 0.515, 0.525, 0.520, 0.526 s.
Digits are identical. `run.py --build dev --trials 5`: BUCHAR 0.5013 s against
C++ 0.4084 s (1.23x); at 10 000 digits 0.01214 s against 0.01052 s. The entry
recorded 0.52 s for `subtract`, `add` and `add_into` rewritten by hand to store
once; this reaches that without the rewrite, and `add_into` is unchanged.

In the optimized `subtract` no check is left. `add` keeps one, `r[na] = carry`
after its loop. Still checked in `pi.bu`: `add_into`'s `r[offset + i]` and
`schoolbook`'s `r[i + j]`, which no extent fact proves.

## Files changed

- `languages/buchar/lowering/include/bucle/langs/buchar/lowering/context.hpp` -
  `ExtentFact`, `HoistedDynArray::known`, `extentFacts`, `intLets`,
  `RangeLoop`, `rangeLoops`.
- `languages/buchar/lowering/src/lower_ops.cpp` - `lower_list_stmt`; the fact
  recording, pure-extent matching and in-range proof; the hoist's extent
  substitution; `RangeLoopScope`; the unchecked subscript arm.
- `tests/buchar/cases/compile/t1204_dynarray_loop_extent_facts/` - new,
  heap-balanced: `n + 1` over `range(n)`, rank 2 at its exact bounds,
  `range(a.dimensions(0))`, a constant extent over a shorter range,
  `range(1, m)`, a compound extent, `string` and record elements, a fact
  surviving a stable `while` and `if`.
- `tests/buchar/cases/compile/t1205_dynarray_extent_fact_resized/`,
  `t1206_dynarray_extent_fact_user_call/`,
  `t1207_dynarray_outer_range_index_checked/` - new, runtime errors: a
  `.resize` and a user call each invalidate a fact, and an outer loop's index
  stays checked inside an inner frame. With the invalidation and the frame
  condition disabled, all three read past their arrays and print
  `unreachable`.
- `tests/buchar/cases/compile/t1208_dynarray_loop_extent_facts_bir/` - new,
  with a deep BIR golden only: `scale` hoists no extent and addresses `a[i]` and
  `r[i]` by `gep`, keeping `at1` for `b[i]`; `scale_after_call` keeps every
  check. The `sem` and `ll` goldens `test.py update --deep` wrote were deleted,
  as `9-2` records those drifting with unrelated changes.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-6-6-A.
- `docs/todo.md` - the `6-6` entry, its gate row, wave row and class-L
  membership removed; `6-7` added in class R; the allowlist constraint added
  to the BUCHAR-6 domain; `9-2` re-measured.
- `docs/references/development/logs/buchar-6-6.md` - this log.

## Generated files regenerated

`bucle gen` for all three languages before the first Dev build. Nothing was
submitted: the phase changes no lowering JSON and no generated product.
`out/docs/phase_index.md`.

## Validated

- Dev and Stable built clean, with no warnings.
- BUCHAR compile parity: 1290/1290 on Dev and 1290/1290 on Stable.
- With `--deep` on Dev, 1277/1290. The 13 failures fail identically on the
  Stable tree built before this phase - their BIR, `ll` and semantic output is
  byte-identical between the two - and are recorded under `9-2`. `t1208`
  passes on Dev and fails on that older Stable.
- `t1182`-`t1184` and `t1204`-`t1208`, deep parity on both presets after the
  last edit.
- BUCHAR frontend 201/201, parity, Dev.
- `test.py idempotence --language buchar --build dev`: 66 indexed files match.
- Benchmark digits equal to the reference at 10 000 and 100 000.
- `validate_agent_docs.py` and `git diff --check`: clean.
- Not run: the PASCALLI and BUBAS suites and the runtime ABI checkers. The
  phase changes BUCHAR lowering source alone, which neither sibling compiles,
  and no runtime symbol.

## Remaining risk

- Every dropped check is only as sound as `6-3`'s allowlist, which now also
  bounds how far a fact travels. `t1205`-`t1207` read past their arrays if the
  invalidation or the frame rule breaks.
- A plain parameter is immutable since `1-53` but is not admitted as an extent
  name, because DG-6-6-A named lets; `def f(n: int)` creating `dynarray[int, n]`
  keeps its checks.
- The `E + c` rule is held to rank 1 because a rank-2 creation accepts two
  negative extents; that is `6-7`.
- A `while` loop gets (B) but never (C): it has no `range` variable.
