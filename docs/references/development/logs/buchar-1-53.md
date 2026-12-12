<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-53 - a plain parameter is immutable, and so is every receiver

**Commit:** `80a16d97` (2026-10-09)

`def bump(x: dynarray[int, 1]) -> void: x[0] = 99; x.resize(5); ::` changed the
caller's array, `l.append(4)` on a plain `list[int]` parameter grew the
caller's list, and `n = 3` on a plain `int` compiled - against a contract,
guide and examples master that all call such a parameter an immutable,
non-escaping borrow. Each is now a source-located semantic error that names the
fix: `assignment to immutable parameter 'n'; a parameter without 'ref' or 'own'
is an immutable borrow - declare it 'ref' to change the caller's value or 'own'
to work on a local copy`.

## The mechanism

Two holes, one shape. The parameter hook marked a plain parameter immutable
only when it was a static array; a fixed string had its own assignment check
(FS-7); every other type stayed mutable. Separately, no rule read a mutating
method's receiver at all: `let l: list[int] = ...; l.append(4);` and `.update`
on a `let` sparse matrix compiled. The only method checks were the two that
guard a collection while it is being iterated.

## The decision

DG-1-53-A, both parts resolved as recommended: refuse rather than change the
contract, and apply the receiver rule to every immutable binding rather than
to parameters alone. The reasoning is in
`docs/languages/buchar/design_visions_and_plans.md`.

## The fix

All in `languages/buchar/sem/src/json_hooks.cpp`; no JSON, generator or
lowering change, so both modes take it from the same hooks.

- The parameter hook marks every `borrow`-mode parameter `isMutable = false`.
  The existing gates then refuse an assignment, an element or field write, a
  `ref` argument and a `for ref` over it.
- `hook_buchar_validate_assignment_type` reports a plain parameter with one
  message, direct or through access, replacing the FS-7 branch; the
  static-array element message stays for a `let` array.
- `buchar_check_mutating_receiver`, called from
  `hook_buchar_resolve_member_expr_type` once the object type is known, refuses
  a mutating method whose storage root is immutable and not a reference. The
  per-kind list is `buchar_is_mutating_method`. It skips imported symbols
  (`1-54`) and a member the borrowed-iteration checks already refused
  (`buchar_already_diagnosed_at`), which `t961` would otherwise report twice.
- The `ref`-target refusal names a parameter as one instead of claiming it was
  declared with `let`.

Lowering reads `isMutable` only for folding a constant from its declaration,
which a parameter never has, and for module globals, so code generation is
unchanged; `t705`'s IR still truncates the i64 boundary into its `i8` slot.

## Files changed

- `languages/buchar/sem/src/json_hooks.cpp` - as above.
- `tests/buchar/cases/compile/t1188_plain_param_mutation_error/` - new,
  expected-error: a write of each form through a plain parameter of each type.
- `tests/buchar/cases/compile/t1189_immutable_receiver_method_error/` - new,
  expected-error: a mutating method on `let` `dynarray`, `list`, `set`,
  `assoc` and `sparsematrix`, and on a plain loop variable.
- `tests/buchar/cases/compile/t1190_parameter_mode_mutation/` - new, positive:
  `ref` and `own` mutation, and a plain parameter read and handed on.
- `tests/buchar/cases/compile/ai274_parameter_modes_ref_and_own/` - new guide
  snippet, compile-error.
- `t228`, `t405` `expected.error.txt` - the parameter wording, message line
  only.
- `t705` - the parameter becomes `own`, keeping the narrow-slot write.
- `t623`, `t873`, `ai081` - the updated sparse matrix becomes `var`.
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md` and the rendered
  `overview/buchar_ai_guide.md` - the new snippet and the `ai081` change.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-53-A.
- `docs/todo.md` - `1-53` removed, `1-54` recorded, the wave plan's references
  rewritten as the DG-6-3-A constraint.

## Validated

- Dev and Stable built; generated products regenerated for all three languages
  before the first Dev build.
- `test.py run buchar compile --strategy parity`: 1272/1272 on Dev and on
  Stable.
- `test.py run buchar frontend --strategy parity`: 201/201 on Dev and on
  Stable.
- The 64 tracked example and benchmark programs and the 23 standard library
  modules compile with no new refusal.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`, `git diff
  --check`: clean.

## Remaining risk

- `1-54`: an imported value carries no `let`/`var`, so the receiver rule skips
  imports, and `s.items.append(3)` still changes a module's `let` through an
  alias. Its gate is the importer-write policy.
- "Non-escaping" is not separately checked. Probed: assigning a plain `list`
  parameter to a global copies it, so no alias escapes.
- `t1188`-`t1190` take the live high-water numbers, which the `1-50` spec also
  names as its placeholder start.
- Wave 2's `1-51` has not landed and also edits `json_hooks.cpp` (class H).
