<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/CHAR-LITERAL - a one-character literal is a `char` where one is expected, and ordinal positions are checked

**Commit:** `9c9c24c0` (2026-11-07)

Every quoted literal was typed `string`. The entry named two consequences,
`c := 'q'` refused and char arithmetic accepted. Probing showed the literal
also reached every ordinal position unchecked: `Ord('a')` printed a heap
address, `for c := 'a' to 'c'` counted from a pointer's low byte, and
`case c of 'b':`, `c in ['a'..'z']` and `Ord('ab')` failed IR verification.
Nothing compared a case label, a `for` bound or a set element with the type
it had to have, so `case c of 1:` and `set of char := [1, 2]` compiled. The
three gates were resolved by the maintainer, and their reasoning is in the
PASCALLI design document.

- **DG-CHAR-LITERAL-A, the literal.** A one-character literal is a `char`
  wherever a char or an ordinal is expected, and a string elsewhere, as
  BUCHAR's DG-1-38-A rule has it. Pascal's always-a-char rule was declined,
  because it needs a char-to-string conversion at every string position.
- **DG-CHAR-LITERAL-B, arithmetic.** `+`, `-`, `*`, `div` and `mod` refuse a
  `char` and an enumeration operand. The enumeration was not in the entry; it
  leaked through the same `ordinal` typing rows.
- **DG-CHAR-LITERAL-C, scope.** Full expected-type checks in every ordinal
  position, for every kind, not only for the char literal.

## How

The change is PASCALLI semantics alone. Core lowering already emitted a string
literal typed `char` as its byte, since BUCHAR/1-38, so the literal is retyped,
never converted, and no core, lowering or runtime file changed. One helper,
`retype_char_literal`, is called from each position. `ordinals_compatible`
decides every pairing: every integer kind and subrange form one family, and a
`char`, a `boolean` and an enumeration match only themselves.

- Assignment, comparison and `in` retype in the existing assignment and
  operator hooks. The operator hook also checks a set operand's base and
  refuses char and enumeration arithmetic. The `ordinal` rows stay, because
  byte, word and subrange arithmetic need them.
- `hook_pascalli_char_literal_arguments` runs twice. In `resolve_types` it
  retypes `Succ('a')`'s argument before the call takes its argument's type.
  In `validate_contracts`, before the core argument check, every routine's
  signature is built. It never retypes for a `var` or `out` parameter.
- `hook_pascalli_set_range_bounds` and `hook_pascalli_set_literal_elements`
  run before core types a set from its first element. A bound or an element
  that fails is typed `error`, so the set built from it reports nothing
  further.
- `hook_pascalli_validate_case_labels` and `hook_pascalli_validate_for_bounds`
  are new `validate_contracts` rules. Before, no semantic rule matched either
  statement.
- A set assigns only to a set of a compatible base. A diagnostic names a set
  as `set of <base>`, because every set type is named `set`.
- `Ord`, `Succ` and `Pred` refuse a non-ordinal argument, and `Chr` a
  non-integer. The refused call is typed `error`, so `c := Succ('')` reports
  once.

`Chr` is a deviation. The entry names it as the conversion programs should use,
and `Chr('a')` printed a byte of a string's address, the same defect as
`Ord('ab')`, so it is checked in the same arm.

The first test program declared `cell: Cell`, and every read of its string
field failed IR verification. That is the case-insensitive variable that rebinds
its type, already queued as `PASCALLI/SEM-FIX-3`, and it reproduces on the
Stable compiler built before this phase. The variable was renamed.

## Files changed

- `languages/pascalli/sem/src/json_hooks.cpp`: `is_ordinal_type`,
  `ordinals_compatible`, `retype_char_literal`, `describe_type`; the
  operator, assignment and builtin-argument hooks; five new hooks and their
  registration.
- `languages/pascalli/sem/include/bucle/langs/pascalli/sem/json_hooks.hpp`:
  the five declarations.
- `languages/pascalli/sem/pascalli_sem.json`: five `hook_call` steps and the
  `validate_case_labels` and `validate_for_bounds` rules. The submitted Stable
  products are `languages/pascalli/sem/src/passes.cpp` and `package.cpp`.
- Four new PASCALLI compile cases: `char_literal_where_expected_balanced`
  (heap-balanced, with `--deep` goldens), `char_literal_mismatch_error`,
  `char_enum_arithmetic_error` and `ordinal_position_type_error`. No existing
  golden changed.
- `docs/languages/pascalli/authoring/pascalli_ai_guide_master.md` and the
  generated guide; `docs/languages/pascalli/design_visions_and_plans.md` (A,
  B, C); `docs/languages/pascalli/semantics/semantic_hooks_reference.md`;
  `docs/todo.md`.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build, then for
  PASCALLI after each JSON change.
- `bucle submit --language pascalli --what all`: of 76 indexed files, only
  `passes.cpp` and `package.cpp` changed.
- `docs/languages/pascalli/overview/pascalli_ai_guide.md` with
  `python tests/docs/render_snippet_docs.py`.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Dev and Stable builds: passed, warning-free.
- PASCALLI compile `--strategy parity`: 332 passed on Dev with `--deep` and
  332 on Stable. PASCALLI frontend: 86 passed on each. No failure. BUCHAR and
  BUBAS were not run, because no shared file changed.
- `test.py idempotence --language pascalli --build dev`: 76 indexed files
  match the Stable tree.
- `char_literal_where_expected_balanced` by hand under `bucle run --heaptrc`,
  hardcoded and dynamic, at `-O 0` and `-O 2`: the same output in all four,
  69 allocations and 69 frees.
- `python tests/docs/validate_agent_docs.py`: OK. The PASCALLI guide sits at
  the AG2 prose ceiling, so the rule is one folded bullet.

## Remaining risk

- **A named one-character constant is a `string`.** With `const Q = 'q'`,
  `c := Q` and `c = Q` are refused. Only a literal is retyped; a constant's
  folded value and its lowering would both need the rule.
- **`s := c` is refused.** Turbo Pascal and FPC assign a `char` to a string.
  DG-CHAR-LITERAL-A declined the conversion for literals; a char variable is
  a separate change.
- **A case label cannot be an identifier.** The grammar's `<cvalue>` refuses
  `Red:`, so an enumeration or a named constant cannot label a case; the label
  check covers what the grammar admits.
- **An enumeration is named `enum` in a diagnostic**, as in every existing
  PASCALLI message, because its semantic type carries no declared name.
- **`Chr` is checked although the entry did not name it.** See *How*.
