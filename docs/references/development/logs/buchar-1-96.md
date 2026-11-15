<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-96 - newcomer friction: the guard idiom, `range` step, `string` from `char`

**Commit:** `2bc3ed89` (2026-11-15)

**Kind:** feature-implementation

**Features:** buchar:operators.unary-and-boolean, buchar:control-flow.for-with-range, buchar:data-types.character, pascalli:operators.boolean-bitwise-and-shifts

Four items from one downstream report, each of which cost its reader a compile
cycle, and the first a run-time stop on data at the edge. `i < n and s[i] == c`
now guards the index, `range` takes a step, a `char` fills a `string`, and the
keywords that read like names are documented. DG-1-96-A, -B and -C were
resolved on 2026-11-15, each to its recommended option; A is recorded in
`docs/decisions/lowering.md`, B and C in `docs/languages/buchar/decisions.md`.
The specification is beside this log as `buchar-1-96.spec.md`.

## What changed

- **U1, `and`/`or` short-circuit (DG-1-96-A).** A lowering contract's new
  `shortCircuitLogical` names a binary node, its operator field and its
  right-operand field. Both engines' expression walks - the generated engine's
  template and the dynamic interpreter - ask `ops::defer_logical_operand` and
  leave the right operand of a `bool` `and`, `or` or `nand` out of the
  post-order list, recording it in `C.deferredLogicalOperands`. The core arm,
  which already branched over two computed operands, now lowers that operand
  inside `and.rhs`/`or.rhs`, in an ARC-temporary frame drained in that block,
  so a skipped operand neither runs nor releases. An operand the walk did not
  defer keeps the old path. BUCHAR and PASCALLI set the contract key; BUBAS
  does not, and its products are byte-identical apart from the engine template.
  Integer `and`/`or` stay bitwise and evaluate both. No existing case pinned
  both-operand evaluation: with U1 alone, all three compile suites passed under
  `parity`.
- **U2, `range(start, end, step)` (DG-1-96-C).** Semantics takes a third
  argument, an integer, and refuses a zero step it can see, under a sign too
  (B0057, beside the integer-bound rule); a fourth argument is B0056, whose
  message now names the three forms. Core `impl_lower_for_range` evaluates the
  step once, before the loop; a step semantics folded chooses the test while
  compiling, and any other one is compared against 0, stops the program through
  the new reporter `bucle_arith_zero_step` when it is zero, and selects the test
  at run time. The advance ends the loop instead of wrapping past int64. The
  end is re-read on every test, as the two-argument form already re-reads it.
  The 1- and 2-argument forms emit the BIR they did. `RangeLoopScope` already
  recorded its `lo >= 0` fact for those forms alone, so a stepped loop keeps
  every index check (t1450).
- **U3, a `char` fills a `string` (DG-1-96-C).** `buchar_char_fills_string` is
  asked beside the compatibility test at every whole-value position: a
  declaration, single and grouped, an assignment, an argument, a returned
  value, list/set/assoc/array/dynarray literal and method elements, a record
  field and its default. Core's argument check admits it behind the
  language's `allowNumericWidening`, which PASCALLI does not set. Lowering
  widens through the new `impl_widen_char_to_string`, called beside the
  existing bigint and complex widenings; the result is a registered +1, moved
  or retained as any owned string. The dynarray literal's string arm now
  retains the value it stored rather than the source node's. The rule is not
  in `buchar_types_compatible` or `buchar_list_elem_compatible`, which also
  judge in-place components and whole-collection conversions: a `ref string`,
  a `string[n]` and `list[char]` to `list[string]` stay refused.
- **U4, keywords that read like names (DG-1-96-B).** Documented on the
  diagnostics page with alternatives; the grammar is unchanged.
- **Standing rules** were added to `implementation_constraints.md` (the
  position opt-in; a stepped `range` records no index fact) and to
  `engineering_constraints.md` (an expression walk leaves a short-circuit
  operand to its op).

## Coverage

- `t1448_short_circuit_and_or`: the guard over a string and an array, a
  guarded `while`, the evaluation order of `and`, `or` and `nand`, nesting on
  either side, string temporaries in skipped and taken operands, a
  declaration, an assignment and a returned value, and integer `and`/`or`
  evaluating both.
- `t1449_range_step`: steps up and down, ranges pointing away, an equal pair,
  a step past the end, literal and computed steps, the step read once, a
  descending index walk, and both ends of int64.
- `t1450_range_step_bounds_check` (the check survives a descending walk),
  `t1451_range_zero_step_runtime`, `t1452_range_step_errors`.
- `t1453_char_to_string`: every position. `t1454_char_to_string_refusals` and
  `t1455_char_to_string_ref_refusal`: `string[n]`, a collection conversion, and
  a `ref` parameter.
- PASCALLI `boolean_and_or_short_circuit`: `and`, `or`, a guarded `while`, an
  `if`, and integer operands.

The three success cases carry `expect_heap_balance`; each printed the same
lines under `bucle run` at `-O 0` and `-O 2`.

## Files changed

- **Core:** `include/bucle/compiler/lowering/context.hpp`,
  `include/bucle/compiler/lowering/ops/lower_ops.hpp`,
  `src/compiler/lowering/ops/lower_ops.cpp`,
  `include/bucle/compiler/dyn-lower/package.hpp`,
  `src/compiler/dyn-lower/package.cpp`, `src/compiler/dyn-lower/interpreter.cpp`,
  `src/compiler/sem/ops/sem_ops.cpp`, `src/gen/emit_lower_package.cpp`,
  `src/gen/templates/lower/engine_static_helpers.tpl` and
  `engine_class_frame_begin.tpl`, `src/compiler/backend/runtime/bucle_abi.json`,
  `fragments/bucle_arith_rt.c`, `runtime_fragment.cpp`.
- **Language:** `languages/buchar/lowering/buchar_lower.json`,
  `languages/pascalli/lowering/pascalli_lower.json`,
  `languages/buchar/sem/src/json_hooks.cpp`,
  `languages/buchar/lowering/src/lower_ops.cpp`; the submitted
  `lowering_engine.cpp` of all three languages and `package.cpp` of BUCHAR and
  PASCALLI.
- **Tests:** the nine new cases above; `tests/runtime/runtime_abi_baseline.json`
  (one row, `bucle_arith_zero_step`); moved goldens, listed under *Validated*;
  the header comment of `t1300_range_takes_one_or_two_integer_bounds`, kept to
  its three lines.
- **Documentation:** the guide master (*For with range*, *Character*, *Unary
  and boolean*, *Bitwise words and shifts*), the essentials master, the B0057
  master, the diagnostics master, `language_contract.md`,
  `implementation_constraints.md`, `engineering_constraints.md`,
  `lowering_package_reference.md`, the two decision homes, the BUCHAR and
  PASCALLI feature catalogues (evidence added to the four entries above), and
  `docs/todo.md`, which loses this phase and its three gate rows.

## Generated files regenerated

Stable was built first and `bucle gen` ran for all three languages with it,
then Dev was built. After the template and contract changes all three
languages were regenerated with the Dev `bucle`, and `bucle submit --what all`
promoted 2, 2 and 1 files for BUCHAR, PASCALLI and BUBAS; the lock files were
unchanged. `render_snippet_docs.py` rewrote the generated guide, the
essentials, `errors/B0057.md`, `user/diagnostics_and_pitfalls.md` and the
BUCHAR and PASCALLI status pages. `out/docs/phase_index.md` and
`out/docs/decision_index.md` were regenerated.

## Validated

- Dev and Stable builds: no warnings.
- With U1 alone, complete compile suites under `parity` on Dev: BUCHAR 1881,
  PASCALLI 376, BUBAS 150 passed, 0 failed.
- Final tree, complete compile suites under `parity --deep` on Dev: BUCHAR
  1867 passed and 22 failed, PASCALLI 375 and 2, BUBAS 148 and 2. Every one of
  the 26 fails identically on the baseline Stable binary, built before any
  edit, and on `ll` or `bir` alone; none is this phase's.
- Moved goldens, each examined before it was written. Pure renaming of
  private string constants and attribute groups, from the reporter's string
  in the arithmetic fragment: 26 PASCALLI `.ll`, 6 BUBAS `.ll`, BUCHAR
  `t584_static_array_return_same_file` and `t761_string_member_len`. The
  operand moved into its own block, with the renumbering that follows: PASCALLI
  `boolean_and_or`, `char_literal_where_expected_balanced`,
  `character_scalar_leaves` and `loop_temporary_stack_balanced`. The three-argument
  refusal leaving `t1300`'s error golden, and the reworded B0056.
- Frontend suites under `parity` on Dev: BUCHAR 209, PASCALLI 93, BUBAS 33
  passed.
- On Stable under `parity --deep`: the new and moved cases, BUCHAR 11,
  PASCALLI 31, BUBAS 6 passed.
- `test.py idempotence --build dev` for all three languages: passed.
- `check_runtime_fragments.py`, `check_runtime_ownership.py`,
  `check_runtime_abi.py`, `check_vocabulary_agreement.py`,
  `harvest_runtime_abi.py --check-baseline`, `check_program_target.py`:
  passed.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`,
  `decision_routes.py --check`, `check_diagnostic_codes.py`,
  `check_license_headers.py`, `check_doc_closure.py`,
  `check_shipped_commands.py`, and the backspace scan of every `.bu` file:
  clean.

## Remaining risk

- **Stale deep goldens on the baseline**, found here and not fixed: 22 BUCHAR,
  2 PASCALLI and 2 BUBAS cases fail `--deep` on `ll` or `bir` at the
  integration baseline, before this phase.
- **A widening position semantics admits must also widen in lowering.** Every
  position this phase opened is covered by `t1453`; a new position that asks
  `buchar_char_fills_string` without calling `impl_widen_char_to_string`
  passes a byte where a string pointer is read.
- **A `char` does not fill a `string[n]`, a tuple element bound by unpacking,
  or a `ref string`**; the guide states the first and last.
- **A new expression walk must call `defer_logical_operand`**, or it lowers a
  deferred operand twice; the two walks that exist both do.
- **`bucle_arith_zero_step` sits in the arithmetic fragment**, which is linked
  whole, so every program that links it carries one more small function and
  string; that is what moved the renamed `.ll` goldens.
- The specification asked for `--deep` where BIR changes; the new cases carry
  no deep goldens, and the BIR move is pinned by the four PASCALLI goldens
  above.
