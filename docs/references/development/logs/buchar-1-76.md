<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-76 - exact mixed-sign comparisons, unsigned linalg reductions, global `variant` stores

**Commit:** `c1d39e7c` (2026-10-12)

One phase for three silent wrong values found by `BUCHAR/1-63` and
`BUCHAR/1-66`. It absorbs the codes `1-74` and `1-77`, which earlier logs
cite; those codes are not reissued. Three further defects of the same family
were found while fixing these and were fixed here, at the maintainer's
instruction to fix rather than queue. The specification is
`buchar-1-76.spec.md`.

## Decisions

**DG-1-76-A** - asked and resolved by the maintainer. All six comparisons
between a `uint64` and a signed integer are exact: a negative signed operand is
below, and unequal to, every `uint64`. This revises DG-1-52-A's bitwise
equality for a mixed-sign pair only.

**DG-1-76-B** - asked and resolved by the maintainer. `minimum`, `maximum` and
`norm` of a `uint64` vector take new `_u64` kernels in the linalg fragment,
not an inline loop.

The option analysis for both is in
`docs/languages/buchar/design_visions_and_plans.md`.

## What changed

1. **Mixed-sign comparisons (was `1-76`).** Core `impl_emit_binary_op`, in
   `src/compiler/lowering/ops/lower_ops.cpp`. When one operand is read
   unsigned across 64 bits and the other is a signed integer, the result is
   the unsigned predicate, forced to the answer a negative signed operand
   gives: `or` with the negative test for `!=`, and for an ordering that holds
   when the signed side is smaller; `and not` otherwise. It needs no control
   flow, so it also holds at top level. `0 < -1` printed `true`; `2^63 < -1`
   disagreed with `min(2^63, -1) = -1`.
2. **`uint64` vector extrema (was `1-77`).** `buchar_linalg_min_u64` and
   `_max_u64` in `buchar_linalg_rt.c`, described in `buchar_abi.json` and
   registered in `buchar_runtime.cpp`. The reduction arm in BUCHAR
   `lower_ops.cpp` selects them through the new `buchar_linalg_is_u64`.
   `minimum([2^63, 2^62])` printed `2^63`.
3. **A global `variant` assigned in a function (was `1-74`).** The `variant`
   arm of the BUCHAR assignment lowering looked the global's slot up in
   `C.slots` and missed, because a global has no slot in a frame until
   `impl_materialize_global_slot` creates one. `buchar_store_variant` then
   declined, and core stored the raw scalar over the tag/payload pair. The arm
   now materializes the slot first, as the string-append arm does. `g = 1` in a
   function printed `0`, `g = 2.5` stopped with *variant holds '<invalid>'*,
   and a held string leaked two blocks.

Found while fixing these, and fixed:

4. **`norm` of an `int` vector summed integer bits as doubles.** The linalg
   arm takes its kernel suffix from the result type, which is `float` for
   every non-quantity `norm`, so `norm([3, 4])` called the `_f64` kernel and
   printed `2.47033e-323`. `norm` now chooses its suffix from its operand, and
   a `uint64` vector takes the new `buchar_linalg_norm_u64`, which converts by
   magnitude.
5. **`abs` of a `uint64` negated a value at or above 2^63.** Core's `Abs` arm
   called the signed helper; an unsigned value is now its own magnitude.
   `abs(3 * 2^62)` printed `2^62`.
6. **`abs` accepted any argument.** `hook_buchar_validate_complex_builtin`
   returned early for every non-complex `abs`, so `abs(v)` on a vector, a
   string or a `bool` failed LLVM verification (SG1). It now reports *'abs'
   requires a number or a physical quantity*, the wording `abs2` and `norm`
   already use.
7. **A bracket literal no slot claims was dropped.** A bracket literal is
   typed by the slot it fills (BUCHAR/1-10); as an operator's operand or a
   builtin's argument it kept no type, and a null type passes every
   compatibility test. `print([1, 2])`, `print(str([1]))`, `print(round([1.5]))`
   and `print(min([1], 2))` printed nothing, `let n: int = 1 + [1]` compiled,
   and `[1] == [1]` failed BIR-to-LLVM or LLVM verification. The new
   `buchar_reject_untyped_bracket_literal` reports it at the literal and types
   it `error`. It is called from `hook_buchar_operand_type_error`, for unary
   and binary operands, and from `hook_buchar_validate_call_arguments`, for a
   builtin call's arguments. Each call site skips a node a more specific hook
   has already diagnosed, so `sum([1, 2])` and `xs + [2]` keep their one
   message.

## Files changed

- `src/compiler/lowering/ops/lower_ops.cpp` - items 1 and 5 (class K).
- `languages/buchar/lowering/src/lower_ops.cpp` - items 2, 3 and 4 (class L).
- `languages/buchar/lowering/runtime/buchar_linalg_rt.c` - the three `_u64`
  kernels.
- `languages/buchar/lowering/src/buchar_runtime.cpp` - their fragment
  registration.
- `languages/buchar/runtime/buchar_abi.json` - their descriptions.
- `tests/runtime/runtime_abi_baseline.json` - re-harvested; the diff is
  exactly the three new symbols.
- `languages/buchar/sem/src/json_hooks.cpp` - items 6 and 7 (class H, which has
  no active member).
- New cases: `t1258_uint64_mixed_sign_comparison`,
  `t1259_uint64_vector_reductions` (including a strided column `view`) and
  `t1260_global_variant_function_store` are heap-balanced stdout cases.
  `t1261_abs_argument_rejected` (3 diagnostics) and
  `t1262_untyped_bracket_literal_rejected` (7 diagnostics) are compile-error
  cases.
- `tests/buchar/cases/compile/ai277_unsigned_integers` gains a mixed-sign
  comparison line and its golden gains `true false`.
- `docs/languages/buchar/language_contract.md` - §6 the unclaimed bracket
  literal, §7 the exact mixed-sign comparison.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-76-A and
  DG-1-76-B; DG-1-52-A points to the revision.
- `docs/languages/buchar/implementation_constraints.md` - a linalg kernel's
  suffix follows its operand, and a global's slot is materialized before a
  language arm looks it up.
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md` and the
  generated `overview/buchar_ai_guide.md` - the mixed-sign sentence and
  snippet.
- `docs/todo.md` - `1-76` removed with its class K and L memberships and its
  gate row.
- `docs/references/phases/buchar-1-76.md` moved to
  `docs/references/development/logs/buchar-1-76.spec.md`, marked closed.
- `docs/references/development/logs/buchar-1-76.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build. No
canonical grammar or JSON changed, so nothing was submitted. The generated
`buchar_rt_abi.h` came from the Dev and Stable builds.
`python tests/runtime/harvest_runtime_abi.py --write-baseline`.
`python tests/docs/render_snippet_docs.py`. `out/docs/phase_index.md`.

## Validated

- Before the fix, Dev: `1-66/order.bu` printed `true false false -1 ...` and
  `true false false`; `1-66/reduce.bu` printed the extrema swapped;
  `1-63/vg_int_only.bu` printed `0`, `vg_float.bu` stopped with the
  `<invalid>` runtime error, `vg_var.bu` printed `0`, and
  `var_reassign_fn.bu` printed a denormal and leaked 2 blocks under
  `--heaptrc`. `print([1, 2])` printed nothing on Stable too.
- After it, every reproduction prints the expected value, heap-balanced, and
  every probe under `local/playground/buchar/1-76/` reports its positioned
  diagnostic.
- Dev and Stable rebuilt without warnings.
- After all seven fixes, before the new cases: Dev, `--strategy hardcoded`,
  BUCHAR compile 1350 passed, 0 failed. No existing golden moved.
- New and changed cases passed their parity-gated golden update.
- Dev, `--strategy parity --jobs auto`: BUCHAR compile 1355 passed, 0 failed;
  BUCHAR frontend 201 passed; PASCALLI compile 271 and frontend 79 passed;
  BUBAS compile 145 and frontend 30 passed. No failures.
- Stable, `--strategy parity`: `t1258` to `t1262` passed.
- `t1258` to `t1260` match their goldens at `-O 0`, `-O 1` and `-O 3`, and
  `t1259` under `--lto` as an executable.
- `check_runtime_fragments.py` holds. `check_runtime_abi.py`: 553 described
  symbols agree with the 549-symbol baseline.
- `validate_agent_docs.py` reports one error: phase log metadata is stale in
  2 places. They are `buchar-1-70.md` and `buchar-1-71.md`, which still read
  `pending` at `HEAD` although `940852d5` and `b8f85bb0` carry them.
  `sync_log_metadata.py` is the maintainer's post-commit step, so this phase
  left them. `git diff --check` is clean.

## Remaining risk

- **Other unsigned-sensitive sites were not audited.** A `case` range over a
  `uint64` subject, `sorted` or a list sort of `uint64` elements, and set
  membership may still compare signed. They were not probed.
- **The linalg operators still refuse a `uint64` element** (*'uint64' is not
  int, float, or a dimensioned quantity*), while the reductions accept one.
  That is a refusal, not a wrong value, and was left as found.
- **The bracket-literal rule judges direct operands and arguments only.** A
  literal nested inside an unclaimed expression of some other kind, such as a
  member call's receiver, is reached only when it is also an operand or a
  builtin argument.
- **`len` of a `list`** reports *string builtin requires a string argument*.
  That is pre-existing, outside this phase's family, and was left as found.
