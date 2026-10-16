<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/8-4 - rule gaps: a duplicate string key, and refusals with no code

**Commit:** `3bd62099` (2026-10-17)

A duplicate constant string key in an `assoc` literal is refused with B0006,
and the five refusals `DOCS/WEB-15` reached without a code now carry the code
of the rule they describe. No rule was added, and no message, caret or
position moved. Specification: [buchar-8-4.spec.md](buchar-8-4.spec.md).

## Gates

Chosen by the maintainer at the start of the phase; both are recorded in
`design_visions_and_plans.md`, *A refusal that no case reached*.

- **DG-8-4-A: A1**, each form joins its existing rule, and `v + [...]` joins
  B0007, at the literal, following BUCHAR/1-76's `[1] == [1]`.
- **DG-8-4-B: B1 with the vector builtins.** The five forms, plus
  `sum([1, 2])`, `norm([...])` and `dot([...], v)`, which moved from B0057 to
  B0007 because their cause is the same untyped literal.

## What changed

All in `languages/buchar/sem/src/json_hooks.cpp`.

- **B0006, string keys.** `buchar_assoc_constant_key` reads a string key's
  own literal text, or the literal initializer of the immutable `let` it
  names, through `buchar_assoc_string_literal_key`. A `string_literal` records
  no `constValue`, so neither form reached the existing string arm. The `let`
  is found by walking the scope that declares its symbol for the
  `LetValueDeclASTNode` whose `NAME` it is. Giving the `let` a String
  `constValue` was rejected: core lowering (`lower_ops.cpp`, the Constant
  arm) would materialise it in place of the binding, and every `--print-sem`
  dump of a string `let` would move. A `var` key is still left to the run-time
  check.
- **B0065.** `record type 'point' has no field 'z'` and
  `list has no member 'size'`.
- **B0067.** `wrong number of indices` in `buchar_check_bracket_indices`, the
  sibling of the record-field site already coded.
- **B0033.** `array dimension must be positive` and the three
  `... dimension must be non-negative` sites: `dynarray`, the sparse extent
  (`sparsearray`, `sparsematrix`) and the extent list (`view`).
- **B0007.** `hook_buchar_linalg_binary_op`'s non-scalar operand arm, and the
  rank-1 argument loop of the linear-algebra builtins, call
  `buchar_reject_untyped_bracket_literal` before reporting under their own
  rule.

## Cases

Seven compile-error cases, each passing parity before its golden was written:
`t1339_assoc_duplicate_string_key_error` (literal and `let`),
`t1340_record_unknown_field_error`, `t1341_list_unknown_member_error`,
`t1342_array_index_count_error`, `t1343_extent_not_positive_error` (all six
extent sites), `t1344_vector_plus_bracket_literal_error` and
`t1345_reduction_bracket_literal_error`. No existing golden held any of these
forms, so none moved.

## Documentation

Re-rendered with `render_snippet_docs.py`. The *Why* of each joined rule was
revised by hand: B0006 (string keys and `let` constants), B0007 (beside a
vector, and passed to a vector builtin), B0033 (the non-positive and negative
extents), B0065 (record field, list member), B0067 (the index count on any
collection); B0057 now says a bracket literal is B0007's. A standing rule
joined *Semantics* in `implementation_constraints.md`.

## Found, and queued

Recorded in `docs/todo.md` rather than fixed, since neither is this phase's
rule:

- `BUCHAR/1-86`: a `let` bound to an expression (`-1`, `3 - 1`) is not a
  compile-time constant, so an `array` extent refuses it with B0033 and a
  `dynarray` extent silently becomes a run-time one. The extent case uses
  literals for that reason.
- `BUCHAR/1-87`: a `sparsearray` with a negative run-time extent accepts
  `add` and fails only at finalisation.

## Validated

- Dev products regenerated for all three languages, then
  `build-llvm-mingw-release-dev` and `build-llvm-mingw-release-stable`, both
  warning-free.
- BUCHAR compile, parity, Dev: 1,767 passed, 0 failed.
- BUCHAR compile, hardcoded, Stable: 1,767 passed, 0 failed.
- BUCHAR frontend, parity, Dev: 201 passed, 0 failed.
- `check_diagnostic_codes.py`: 109 codes; `--self-test` passes.
- `validate_agent_docs.py` stops at DT5 on `buchar-8-3.md`, still `pending`
  although its commit `4c741cc4` is this branch's base; run with that one
  check stubbed, it passes. The repair is the maintainer's post-commit
  `sync_log_metadata.py` pass.

## Remaining risk

- A `let` key is found by a walk of its declaring scope, once per key that
  names an immutable symbol. A literal of thousands of such keys pays one walk
  each; integer and literal keys pay nothing.
- The sibling member messages for `set` and `assoc`, and other uncoded sites
  no case reaches, stay uncoded (DG-8-4-B).
