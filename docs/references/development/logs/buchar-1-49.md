<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-49 - `print` refuses a value with no printed form

**Commit:** `73a514bd` (2026-10-08)

`print((3, 4))` and `print(d)` for a `dynarray` reached LLVM as an aggregate
passed to `buchar_print_i64_noeol` and stopped at *IR verification failed*. The
hole was wider than the phase entry said: a record, `array`, `vector`, `view`,
`list`, `set`, `assoc`, `sparsearray` and `ref` to any of them failed the same
way, and a function value or a `void` call compiled and printed nothing. Each is
now a source-located error at the argument:
`'print' cannot print a value of type 'tuple'`.

## The mechanism

Semantics never looked at `print`'s arguments. Core `Bk::Print` lowering in
`src/compiler/lowering/ops/lower_ops.cpp` picks a writer by the argument's kind
and gives every kind it does not recognise the integer writer, so the first
check anything made was LLVM's.

## The decision

DG-1-49, resolved as option A: refuse in semantics, define no printed form. The
reasoning is in `docs/languages/buchar/design_visions_and_plans.md`. The
phase entry estimated a printed form at classes H and L; the dispatch is core
lowering, so it would have been class K, every language's.

## The fix

`hook_buchar_validate_print_builtin` in `languages/buchar/sem/src/json_hooks.cpp`
checks each argument against an allowlist of the kinds lowering writes:
`Integer`, `Longword` (`uint8` .. `uint64`), `Real`, `Boolean`, `String`,
`FixedString`, `Char`, `Enum`, `PhysicalQuantity`, `Complex`, `TaggedUnion`;
`Error` passes silently. An argument whose own subtree already carries a
diagnostic is skipped, so `print(run_process(n))` reports the call's mistake
once.

That skip fixed the hook's place. In `resolve_types` it ran before
`hook_buchar_validate_call_arguments`, so `print(to_dense(m))` with a wrong
argument was reported twice, the `print` first. It runs in
`fixup_recursive_call_types` after that hook, where routine-call argument errors
and a recursive call's final result type both exist. It is registered with
`registerSemStateHook` for P1, and the generated `passes.cpp` carries the same
call, so both modes check alike.

## Files changed

- `languages/buchar/sem/src/json_hooks.cpp` - the hook,
  `buchar_subtree_diagnosed`, and its registration.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` - the
  declaration.
- `languages/buchar/sem/buchar_sem.json` - the hook call in
  `fixup_call_return_type`.
- `languages/buchar/sem/src/package.cpp`, `languages/buchar/sem/src/passes.cpp` -
  submitted; the only two of 66 promoted files that differ.
- `tests/buchar/cases/compile/t1180_print_aggregate_rejected/` - new,
  expected-error: 16 refused sites, including an argument after a string, a
  body calling a later function that returns a tuple, and an undefined name
  reported once.
- `tests/buchar/cases/compile/t1181_print_printable_kinds/` - new: every
  allowed kind, `ref[int]` and `ref[complex]`, an alias, and the parts of a
  tuple, record, `dynarray` and `list`.
- `tests/buchar/cases/compile/ai272_printing_aggregates/`,
  `tests/buchar/cases/compile/ai273_printing_aggregates/` - new guide cases.
- `tests/buchar/cases/compile/t930_complex_collection_kernel_errors/expected.error.txt` -
  one diagnostic added: line 12, `print(matrix_value * vector_value)`, prints a
  complex `vector`. Its other errors stopped compilation before lowering
  could fail on it; nothing else in the golden moved.
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md`,
  `docs/languages/buchar/overview/buchar_ai_guide.md` - what `print` writes,
  and the two snippets.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-49.
- `docs/todo.md` - the `1-49` entry, its gate row, class H and L memberships and
  defect-plan rows removed; a BUCHAR-1 constraint on extending the allowlist;
  `1-51` and `1-52` added.
- `docs/references/development/logs/buchar-1-49.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build;
`buchar` again after each `buchar_sem.json` change. `bucle submit --language
buchar --what all`. `docs/languages/buchar/overview/buchar_ai_guide.md` through
`render_snippet_docs.py`. `out/docs/phase_index.md`.

## Validated

- The reproduction and 20 probe programs on Dev, hardcoded: every unprintable
  kind refused at its argument, every printable one printing as before.
- `test.py update buchar compile --case <case> --write-missing --build dev` for
  `t1180`, `t1181`, `ai272`, `ai273`: goldens written through the parity gate.
- `test.py run buchar compile --strategy parity --jobs auto --build dev`: 1262
  passed, 0 failed.
- `test.py run buchar compile --strategy parity --jobs auto --build stable`:
  1262 passed, 0 failed.
- `test.py idempotence --language buchar --build dev`: 66 indexed files match
  the stable tree.
- Dev and Stable rebuilt with no warning; `validate_agent_docs.py` and
  `git diff --check` clean.

No PASCALLI or BUBAS run is owed: the change is a BUCHAR semantic hook, and
their regenerated products did not change.

## Remaining risk

- Spelling: a tuple is `'tuple'` and a function value `'function'`, the names
  other diagnostics already use, not the element types.
- An argument is skipped only for a diagnostic located inside its own subtree.
  A mistake reported elsewhere that leaves the argument an unprintable type
  still produces the second message.
- Found while probing: `1-51`, an integer literal above 2^53 passes through a
  `double` and rounds, or wraps at `INT64_MAX`; `1-52`, a `uint64` at or above
  2^63 prints and divides as signed. Both are silent, predate this phase, and
  are recorded in `todo.md`.
- `t1177` is used by two cases, `t1177_program_let_literal_constant` and
  `t1177_tuple_unpack_later_and_recursive_call`, from two phases merged in
  parallel. Left alone.
