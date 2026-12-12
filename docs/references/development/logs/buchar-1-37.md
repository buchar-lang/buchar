<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-37 - runtime string slicing, `string[a..b](s)` and `s[i]`

**Commit:** `cf04f0f4` (2026-09-13)

A substring with runtime bounds, `string[a..b](s)`, returning a new owned
`string`, and a byte read, `s[i]`, returning an `int`. Before this phase `s[0]`
was silently accepted and emitted nothing. All five gates resolved as
recommended, with DG-1-37-C refined by the maintainer; the reasoning is in
`docs/languages/buchar/design_visions_and_plans.md`.

- **A:** `a..b`, closed. It reuses `TK_DOT_DOT`, so no terminal was added. The
  regenerated token header is byte-identical, and no `id=NNNN` golden moved.
- **B:** the constructor form, reusing `<slice_spec_list>` verbatim, with one
  range spec only. `string[3](s)` is refused so it cannot be read as the
  `string[3]` capacity type.
- **C:** omitted bounds are `0` and `len - 1`, as a view's are. `from` must lie
  in `0..len` and `to` in `-1..len-1`, or the program traps; within those an
  inverted range is `""`. Without those limits, "inverted is empty" plus an open
  upper bound would have made `string[100..](s)` a silent clamp.
- **D:** a fixed-capacity source is accepted and yields a heap `string`.
- **E:** `s[i]` is an rvalue on both string kinds.

**One kernel pair serves both string kinds.** `buchar_string_slice` and
`buchar_string_index` take the `(data, length)` view that
`bucle_string_view_concat` already uses, rather than a handle. Lowering fetches
the view with `bucle_string_arc_data`/`buchar_string_length` or
`bucle_fixed_string_data`/`bucle_fixed_string_length`, so the fixed-capacity
source costs one branch. The slice allocates through `buchar_string_alloc`,
whose two allocations already take the checked doors. The unchecked
`buchar_string_byte_at` stays, because `for c in s` is bounded by construction.
The slice result is noted on the statement's ARC temp frame. `t1064` holds heap
balance for a bound slice, an unbound slice in `print`, a returned slice, a
slice of a temporary, and a slice in an untaken branch.

**The phase found a silent write as well as the silent read.** Once `s[i]` was
typed, `s[0] = 65` and `s[1] += 1` still compiled and did nothing. They are now
refused in `hook_buchar_validate_assignment_target`, beside the sparse-matrix
refusal, for both string kinds (SG1).

**The specification was wrong in three places.** There were 7 `id=NNNN` goldens,
not 12. A substring producer already existed: `copy(s, from, count)` over the
core `bucle_string_view_copy`, which is 1-based, counted and clamping, and is
shared with PASCALLI. It was left unchanged, and its coexistence with the
0-based slice is recorded in the design document. Adding `'string'` to
FIRST(`<expr>`) also changed two statement predict sets in
`buchar_statements.cpp`. That is correct, and no predict golden moved.

## Files changed

- `languages/buchar/grammar/modules/buchar_expressions.bgsyn` - the
  `'string' '[' <slice_spec_list> ']' '(' <expr> ')'` primary.
- `languages/buchar/ast/buchar_ast.json` - `StringSliceASTNode {SPECS, SOURCE}`.
- `languages/buchar/fmt/buchar_fmt.json` - its print rule.
- `languages/buchar/sem/buchar_sem.json` - the `string_slice_resolve` rule.
- `languages/buchar/sem/src/json_hooks.cpp` and `json_hooks.hpp`:
  - `hook_buchar_resolve_string_slice` and its registration;
  - a String/FixedString arm in `hook_buchar_resolve_subscript_type`, rvalue;
  - the byte-assignment refusal.
- `languages/buchar/lowering/buchar_lower.json` - the Tier-C
  `buchar_lower_string_slice` entry and node hook.
- `languages/buchar/lowering/src/lower_ops.cpp` and `lower_ops.hpp`:
  - `impl_buchar_lower_string_slice`;
  - the `buchar_string_byte_view` and `buchar_string_index_i64` helpers;
  - the string arm in `buchar_lower_subscript_impl`.
- `languages/buchar/lowering/src/dynamic_lowerer.cpp` and
  `src/gen/emit_lower_package.cpp` - the dynamic and hardcoded dispatch sites
  (LA5).
- `languages/buchar/runtime/buchar_string_rt.c` - the two kernels.
- `languages/buchar/runtime/buchar_abi.json` - their records.
- `languages/buchar/lowering/src/buchar_runtime.cpp` - the `provides` claims.
- `tests/runtime/runtime_abi_baseline.json` - the two new signatures.
- `tests/buchar/cases/compile/t1064_string_slice_runtime_bounds`,
  `t1065_string_slice_out_of_range_trap`,
  `t1066_string_index_out_of_range_trap`, `t1067_string_slice_surface_errors`,
  `t1068_string_byte_assignment_refused` - new.
- `docs/languages/buchar/overview/language_ai_guide.md` - *String slicing and
  byte indexing*.
- `docs/languages/buchar/grammar/grammar_reference.md` - the expression form.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-37-A..E.
- `docs/todo.md` - phase, gate row, and class G/H/L memberships removed; the
  class-L defects rewritten as owned by the next phase entering L.
- `docs/references/phases/buchar-1-37.md` - deleted; no successor inherits it.

## Generated files regenerated

- `bucle gen` for `buchar`, `pascalli` and `bubas` before the Dev build, and
  again after the grammar/JSON change on the rebuilt generator.
- `bucle submit --language buchar --what all`: 66 indexed records promoted,
  among them the parser rules, AST types, formatter, sem passes/package, and
  lowering engine/package/registry.
- `phase_index.md` regenerated.

## Validated

- **Builds:** Dev and Stable preset builds pass with no warnings or errors,
  Dev rebuilt after the submit.
- **BUCHAR compile, Dev parity:** 1051 passed, 0 failed. After the final `t1064`
  rewrite, `--filter t106` parity passed 10 of 10, heap balance included.
- **BUCHAR compile, Stable:** `--filter t106` hardcoded passed 10 of 10, heap
  balance included.
- **PASCALLI** compile parity: 107 passed. **BUBAS** compile parity: 18 passed.
- **Goldens:** all five cases taken through the parity-enforcing `update`.
  `t1064` prints only lengths, byte values and equalities for its multi-byte
  lines, so its golden does not depend on the console code page.
- **Shell runs:** `t1064`-`t1066` compiled with `--emit exe` and run directly.
  Exit 0 with the golden output, then 1 and 1 with the trap text.
- **Runtime checks:** `check_vocabulary_agreement.py` (472 provided symbols),
  `check_runtime_fragments.py`, and `check_runtime_abi.py` (494 described
  against the baseline) all pass. `harvest_runtime_abi.py --write-baseline`
  added the two signatures.
- **Guide snippet:** run verbatim; every trailing comment matches, including
  the `string[3](s)` refusal.
- **Formatter:** `bucle fmt` round-trips the slice program to identical output.
- **Probes:** a string byte assignment and a narrow-integer bound (`int8`,
  `uint16`) were probed directly.

## Remaining risk

- **The harvester misreads a user function as a runtime symbol.**
  `harvest_runtime_abi.py` classes any `read_`-prefixed name as a BUCLE helper,
  so `t1051`'s user function `read_sparse` appears in a fresh harvest. It was
  removed from the written baseline, so `--check-baseline` will report it until
  the heuristic is fixed. This predates the phase.
- **Case numbers** `t1064`-`t1068` were taken as the next free ones; the
  specification reserved numbering to the maintainer.
- **The class-L member-expression defects are not fixed.** `todo.md` handed
  `1-37` two pre-existing defects: an `assoc` field read failing IR
  verification, and an aliased array export subscript aborting the compiler.
  Neither is on a string path or in this phase's specification, so they remain
  open.
- **`r.s[i]` through a record field is still refused**, as before. The
  member-expression bracket path was not extended, per the specification's
  scope.
- **A slice can split a multi-byte sequence without a diagnostic.** That is the
  byte-string model, as documented, not a defect of this phase.
