<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/ARRAY-BOUNDS - array indices and subrange values are checked, in all three languages

**Commit:** `7a7ae236` (2026-11-05)

The entry asked whether PASCALLI's array subscripts share BUCHAR's bounds
check, and whether a constant index past a declared bound is a compile error.
Probing found the defect wider than PASCALLI's arrays: BUBAS's `DIM`
subscripts were unchecked too, `F[k] := v` past a function result's bounds
crashed at `-O 0`, `p^[i]` and a negative bound did not parse, and a subrange
was checked nowhere - `d := d + 1` stored 10 into a `0..9`, and a subrange
value parameter refused every integer argument. The maintainer took the
widest option at each of four gates, so the phase fixes all of it.

## Array bounds (DG-ARRAY-BOUNDS-A, -B, -C)

- **A, the kernel.** BUCHAR's `buchar_array_index` moved to `bucle_arith_rt`
  as `bucle_array_index(index, low, extent)`, which returns the zero-based
  offset through one unsigned comparison. BUCHAR passes `low` 0 and its
  message is unchanged; PASCALLI passes the declared low bound; BUBAS passes 1.
  The reporter is a static of the fragment and stays out of line as a cold
  call, as BUCHAR/5-37 made it. Recorded in `docs/visions.md`.
- **B, the meaning.** Each axis is checked against its own bounds. An index
  semantics knows is a located compile error outside them, read through
  `evaluateIntegerConstant`, so a literal, a named constant and a constant
  expression are all refused; lowering emits no check for such an index, nor
  for one whose subrange type lies inside the bounds. A bound is read through
  the same evaluator, so a real bound and an empty range are refused where a
  real bound used to be truncated. Recorded in the PASCALLI design document.
- **C, BUBAS.** `impl_lower_bubas_array_access` calls the kernel per axis.

The grammar gained a `<bound>` rule, a number or a negated one built as the
expression grammar builds `-n`, for array and subrange types, and a subscript
after a dereference in both statement and expression position. The
dereference keeps its own role, so the element's base is the address it
publishes.

`p^[i]` exposed a defect nothing had reached: `New(p)` sized its block with
`bir_type`, which decays an array to one pointer, so a `^array[1..3] of
integer` got 8 bytes and `p^[2]` and `p^[3]` wrote past them. The JIT reported
heap corruption; the harness's executable happened to survive it and passed.
An array or set pointee is now sized by `inline_storage_type`, and every other
pointee keeps its allocation.

## Subrange values (DG-ARRAY-BOUNDS-D)

`bucle_range_check(value, low, high)` sits beside the index kernel. Core
lowering calls it wherever a value enters a subrange slot - the scalar store
every assignment, element, field, dereference and function result reaches, a
value argument at the caller, `Read`, and a `for` control variable at the top
of the body - unless the source's own subrange lies inside the target's or its
value is known and inside. A constant outside the range is a located compile
error at an assignment (PASCALLI's assignment hook, which also serves a
function result) and at a value argument (core's argument check). The
argument check now admits a subrange and an integer passed to each other by
value, as they already assigned.

The `for` check sits in the body rather than at loop entry because the loop's
bound is evaluated in its header on every iteration; checking the final value
again at entry would evaluate it twice. Recorded in the design document.

## Files changed

- `src/compiler/backend/runtime/fragments/bucle_arith_rt.c`,
  `src/compiler/backend/runtime/bucle_abi.json`,
  `src/compiler/backend/runtime/runtime_fragment.cpp`: the two kernels, their
  ABI rows and the fragment's `provides`.
- `languages/buchar/runtime/buchar_rt.c`, `buchar_abi.json`,
  `languages/buchar/lowering/src/buchar_runtime.cpp`, `lower_ops.cpp`: BUCHAR's
  copy removed and its one call moved to BUCLE's.
- `src/compiler/lowering/ops/lower_ops.cpp`: the checked subscript in
  `impl_lower_array_access`, `checked_subrange_value` at the scalar store, the
  value argument, `Read` and `impl_lower_for`, and the array pointee's size in
  `impl_lower_new_stmt`.
- `src/compiler/sem/ops/sem_ops.cpp`: `read_declared_bounds` for array and
  subrange types, the constant index check, the subrange admission and the
  constant argument check.
- `languages/pascalli/sem/src/json_hooks.cpp`: the constant subrange
  assignment check.
- `languages/bubas/lowering/src/bubas_lower_ops.cpp`: the checked `DIM`
  subscript.
- `languages/pascalli/grammar/modules/pascalli_types.bg`,
  `pascalli_arithmetics.bg`, `pascalli_statements.bg`: `<bound>`,
  `<deref_subscript_continuation>` and `<after_deref_statement_forking>`; with
  the submitted Stable parser under `languages/pascalli/parser/`.
- `tests/runtime/runtime_abi_baseline.json`: two `bucle_*` rows added and two
  `buchar_*` rows removed.
- New PASCALLI compile cases: `array_index_past_bound_runtime_error`,
  `array_inner_axis_past_bound_runtime_error`,
  `array_index_below_negative_bound_runtime_error`,
  `array_function_result_index_runtime_error`, `subrange_assign_runtime_error`,
  `subrange_argument_runtime_error`, `subrange_function_result_runtime_error`,
  `subrange_read_runtime_error`, `subrange_narrower_runtime_error`,
  `subrange_for_control_runtime_error`; four located compile errors
  (`array_index_constant_out_of_range_error`, `array_bound_declaration_error`,
  `subrange_bound_declaration_error`, `subrange_constant_out_of_range_error`);
  two heap-balanced in-range cases (`array_index_checked_targets_balanced`,
  `subrange_checked_stores_balanced`); and the guide's
  `ai056_array_index_out_of_range`, `ai057_array_index_constant_error` and
  `ai058_subrange_value_out_of_range`. `ai021`, `ai022` and `ai034` gained
  lines.
- New PASCALLI frontend cases `negative_bounds_declaration` and
  `pointer_array_subscript`; new BUBAS cases
  `t125_array_index_past_dim_runtime_error` and
  `t126_array_second_axis_past_dim_runtime_error`.
- Existing goldens, each moved set predicted before it was written and
  audited after: see *Validated*.
- `docs/languages/pascalli/authoring/pascalli_ai_guide_master.md` and the
  generated guide; `docs/languages/pascalli/design_visions_and_plans.md` (B,
  D); `docs/visions.md` (A, C); `docs/todo.md`.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build, and again
  after the grammar change with the Dev generator.
- `bucle submit --language pascalli --what all`, which moved only the
  generated parser.
- `docs/languages/pascalli/overview/pascalli_ai_guide.md` with
  `python tests/docs/render_snippet_docs.py`.
- `tests/runtime/runtime_abi_baseline.json` with
  `python tests/runtime/harvest_runtime_abi.py --write-baseline`.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- All three languages were generated before the first Dev build, and every
  defect above reproduced on the Stable compiler before it was rebuilt.
- Dev and Stable builds after the change: passed, warning-free.
- `test.py idempotence --build dev` for PASCALLI, BUCHAR and BUBAS: OK.
- Complete `--strategy parity --deep --build dev`: PASCALLI compile 313
  passed; PASCALLI frontend 85; BUBAS frontend 32; BUBAS compile 149; BUCHAR
  frontend 203; BUCHAR compile 1789 passed and 24 failed, exactly the 24
  stale cases of `BUCLE/LIBM-FOLD`, each on `expected.ll` alone.
- `--build stable`: PASCALLI compile 313 and BUBAS compile 149 passed.
- `check_runtime_fragments.py`, `check_vocabulary_agreement.py`,
  `check_runtime_abi.py`, `check_runtime_ownership.py` and
  `bucle run --check-runtime-fragments`: all hold.
- Every moved golden was predicted, backed up and audited per instruction
  kind. PASCALLI: four array cases gained one `bucle_array_index` call per
  variable subscript, `read_every_target_balanced` one `bucle_range_check`,
  and three division cases only renumbered private constants of the arith
  fragment; two parse-error goldens name the new rule and list `'-'`. BUBAS:
  each `sub.i64 idx, 1` in four array cases became one kernel call. BUCHAR:
  five cases renamed `buchar_array_index` and gained `low` 0, and `t1177`
  renumbered `buchar_rt.c`'s private constants, which lost the two strings of
  the removed reporter.
- Under `--deep`, 30 BUBAS and 28 BUCHAR cases already failed on
  `expected.ll` alone with the unchanged Stable compiler. BUBAS's 26 not moved
  by this phase were refreshed at the maintainer's direction, after a per-
  function audit showed only `bucle_libm_pow`, its tables and intrinsic
  declarations added. BUCHAR's were audited the same way and left as they
  were: see *Remaining risk*.
- Each new PASCALLI case by hand under the JIT, hardcoded and dynamic, at
  `-O 0` and `-O 2`, the two balanced ones under `--heaptrc`: 76 runs, every
  one reproducing its golden and balanced. The two BUBAS cases likewise.
- `python tests/docs/validate_agent_docs.py`: OK.

## Remaining risk

- **24 BUCHAR LLVM goldens are stale, and two show a lost optimisation.**
  They fail under `--deep` on the baseline compiler as well. The drift is
  BUCLE/RUNTIME-15-LIBM's libm linked into each module, but in `t583` (libm
  purity CSE) three `sin(0.7)` and three `cos(0.7)` calls are no longer folded
  or merged, and `t1171`/`t1172` no longer fold a constant power; accepting
  those goldens would bless the regression. Recorded as `BUCLE/LIBM-FOLD`.
- **A `for` bound is evaluated on every iteration.** `for i := 1 to n` with
  `n` decremented in the body runs 5 times from 10, where Pascal evaluates the
  bound once and runs 10. It is why the subrange check sits in the body.
  Recorded as `PASCALLI/FOR-BOUND`.
- **The harness cannot see an undersized allocation.** `New` of a
  `^array` overran its block for as long as `p^[i]` was testable, and the
  heap-balanced executable passed; only the JIT trapped.
- **A constant `string` index is not refused at compile time.** `s[0]` is out
  of range for every string, but the first position is lowering's
  `stringIndexBase`, which semantics does not know; it traps at run time.
- **The phase is not PASCALLI-only.** It changes core semantics, lowering,
  the arith fragment, BUCHAR's runtime and BUBAS's lowering; the code was kept
  as the branch named it.
