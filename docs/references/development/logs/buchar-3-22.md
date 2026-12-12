<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-22 - a group binding in a `derive` body destructures another recipe

**Commit:** `16496a7d` (2026-10-29)

A `derive` body may now bind another recipe's outputs in one item:
`expr {pm(v), vv(v), Hp(v, p)} = Legendre(L, v, p);` binds three locals that
later body items read. The grammar always admitted this form, and its comment
on `<derive_body>` said the targets would go into the replay's substitution
environment. Semantics refused it with *"a group binding inside a 'derive' body
is not supported"*, once per binding site that replayed the body. Gate
`DG-3-22-A` was resolved as (A), implementing the form. The options are recorded
in `docs/languages/buchar/design_visions_and_plans.md`.

The repeated message was one case of a general fault, which was folded into this
phase: any diagnostic located inside a `derive` body was recorded once per
replay, at the same line and column. A body with
`expr H = Legendre(L, v);`, where `Legendre` takes three arguments, reported
B0056 once for each of its two binding sites.

## What changed

Class H only. No grammar, canonical JSON, generator input, lowering or runtime
changed.

- `languages/buchar/sem/src/symbolic_pass.cpp`:
  - `bindBodyGroup` handles a group item in `runDeriveOutputs`. It resolves the
    right-hand side in the recipe's frame and refuses anything but a `derive`
    call, with the message the top-level expansion uses. It checks the target
    count against the callee's header under B0078 before replaying. It then
    evaluates the arguments against the frame, so they see earlier bindings, and
    replays the callee through `runDeriveOutputs`. The frame's `inlining` stack
    reports a cycle through body groups as B0092. Each output enters `subst`
    and the exported set exactly as a single binding does. An `undefined` output
    stays one term and is reported under B0107 only where a binding site
    materialises it.
  - `VM::error` drops a diagnostic identical in file, unit, line, column, code
    and message to one already recorded. The only count read anywhere is
    `clean()`, which the first copy already falsifies, so no control flow
    changes.
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md`: the *Several
  outputs at once* section shows a body destructuring `Legendre`, with one
  bullet. The guide was re-rendered.
- `docs/languages/buchar/design_visions_and_plans.md`: `DG-3-22-A`.
- `docs/todo.md`: the entry and its gate row are removed. `BUCHAR/3-23` is added
  for the defect below.

## Behaviour change

A program with a body group binding that was refused now compiles. A program
with a body fault reached from several binding sites reports it once. No
existing golden moved.

## Cases

- `t1365_derive_body_group_binding`: a recipe destructures `Legendre` and is
  bound at two sites with different Lagrangians. The outputs and `@text` of one
  target are checked.
- `t1366_derive_body_group_count_error`: two targets for a three-output recipe
  inside a body, reached from two sites. B0078 is reported once.
- `t1367_derive_body_group_not_derive_error`: a body group whose right-hand side
  is an `expr` call, reached from two sites. Reported once.
- `t1368_derive_body_error_reported_once`: a single body binding calling a
  recipe with too few arguments, reached from two sites. B0056 is reported once.

## Validation

- All three languages were regenerated, and the
  `build-llvm-mingw-release-dev` build has no warnings.
- `test.py run buchar compile --strategy parity --build dev`: 1800 passed,
  0 failed, including the four new cases.
  The goldens of the new cases were written through
  `test.py update --write-missing`, which enforces parity, and converted to LF.
- `check_diagnostic_codes.py`, `render_snippet_docs.py --check`,
  `validate_agent_docs.py` and `git diff --check` all pass.
- Nothing generated or submitted changed, so `bucle submit` was not needed.
- The Stable preset was not rebuilt. It compiles the same handwritten source
  file.

## Remaining risk

- A body binding's formals, and a body group's target formals, are accepted
  and ignored, so a formal used in the body leaks out as a free symbol and is
  reported as an unknown identifier at the outer binding site. It is queued as
  `BUCHAR/3-23`.
- Applying a body local, as `Hp(v, p)`, is still refused as an unknown
  identifier, the same as for a single body binding.
