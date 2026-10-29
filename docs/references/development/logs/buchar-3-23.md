<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-23 - a `derive` body binding with formals is a recipe-local helper

**Commit:** `88342d65` (2026-10-29)

A formal on a `derive` body binding was parsed and never bound. In
`expr h(zz) = y * x - U + zz;` the replay ignored `(zz)`, so `zz` leaked out as a
free symbol, reported as *"unknown identifier 'zz'"* (B0063) at the outer
binding site. Applying the local, `h(1.)`, was B0063 for `h`. A body group
target's formals, which the grammar required, were ignored the same way, so
`expr {pm(q), vv(q), Hp(q, r)} = Legendre(L, v, p);` compiled whatever the names.
Gate `DG-3-23-A` was resolved as (D): honour a single binding's formals and
refuse a group target's. The options are recorded in
`docs/languages/buchar/design_visions_and_plans.md`.

## What changed

Class G and H. The grammar changed and the parser was regenerated and
submitted. Lowering and runtime did not change.

- `languages/buchar/grammar/modules/buchar_declarations.bgsyn`: `<expr_target>`
  takes `<expr_formals_opt>`, so a group target's formals are optional. The rule
  still holds the same assembler action, and no terminal was added, so no token
  id moved.
- `languages/buchar/parser/src/rules/buchar_declarations.cpp`: regenerated and
  submitted.
- `languages/buchar/sem/src/symbolic_pass.cpp`:
  - A body binding with formals binds a `LocalHelper` in the replay frame: the
    declaration, its formals, and a copy of the frame where it is written.
    `applyLocalHelper` re-reads its body over that frame with its own formals
    bound on top, carrying B0056 for arity and B0092 for a self-reference, the
    latter tracked by declaration node. A bare helper name is B0093 outside a
    symbolic operator's operand and is read with its formals free inside one,
    which is a top-level `expr`'s rule.
  - `Env` keeps body bindings, helpers and formals as three disjoint name sets.
    A later binding replaces an earlier one of either kind, and a helper's
    formal shadows all three. A formal-less body binding applied to arguments,
    such as a group target `Hp(v, p)`, is B0056 at the call.
  - `checkDeriveBodyShape` refuses a formal on a body group target, at the
    formal, and a helper named in the `->` list, at the name. The walk runs it
    at each `derive` declaration, so a recipe that is never bound is checked
    too, and the replay calls it again before dropping such an output, where
    `VM::error` keeps one copy.
  - A top-level group target without formals is refused at the target before
    the group expands.
  - The `@dimcheck` fold carries helpers as `DimHelper`, folded where they are
    applied at the argument dimensions, so a dimensional fault inside one is
    located in its body.
- Cases `t1365`-`t1367`: their body groups are written without target formals.
  The two error goldens moved by column only.
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md`: a helper snippet
  and its rejected bare use in the `derive` section, a bullet on each of the two
  sections, and the body group snippet respelled. The guide was re-rendered.
- `docs/languages/buchar/design_visions_and_plans.md`: `DG-3-23-A`.
- `docs/todo.md`: the entry is removed. `BUCHAR/3-24` is added for the defect
  below.

## Behaviour change

`expr ev(s) = y * s - U;` in a body compiles, and `ev(x)` gives `y * x - U` with
the binding site's arguments. A body group target written with formals, which
compiled, is now an error at the formal. A top-level group target written
without formals, which was a syntax error, is now a semantic error at the
target.

## Cases

- `t1369_derive_body_helper`: a helper reading the recipe's formals, one taking
  everything as arguments, a helper applied inside another helper's `@d`, and
  lexical capture with a formal shadowing the recipe's.
- `t1370_derive_body_helper_bare_error`: a bare helper, B0093, once for two
  binding sites.
- `t1371_derive_body_helper_arity_error`: B0056.
- `t1372_derive_body_helper_self_error`: B0092, with a top-level `expr` of the
  same name present.
- `t1373_derive_body_helper_output_error`: a helper in the `->` list of a recipe
  that is never bound.
- `t1374_derive_body_local_applied_error`: a body group target applied to
  arguments, B0056.
- `t1375_derive_body_group_target_formals_error`: two target formal lists in a
  body, each reported once for two binding sites.
- `t1376_derive_group_target_needs_formals_error`: a top-level target without
  formals.
- `t1377_derive_body_helper_dimcheck_error`: `@dimcheck` passes a helper applied
  to `x` and reports the subtraction inside it when applied to `y`.

## Validation

- All three languages were regenerated. The `build-llvm-mingw-release-dev` and
  `build-llvm-mingw-release-stable` builds have no warnings.
- `bucle submit --language buchar --what all` promoted the parser; it was the
  only submitted file whose content changed. `test.py idempotence --language
  buchar --build dev`: 66 indexed files match the Stable tree.
- `test.py run buchar compile --strategy parity --build dev`: 1809 passed,
  0 failed, including the nine new cases. Their goldens were written through
  `test.py update --write-missing`, which enforces parity, and converted to LF.
- `test.py run buchar frontend --strategy parity --build dev`: 201 passed,
  0 failed.
- `check_diagnostic_codes.py`, `render_snippet_docs.py --check`,
  `validate_agent_docs.py` and `git diff --check` all pass.

## Remaining risk

- `@dimcheck` does not fold a body group binding: each target becomes a free
  generator, so a fault in the callee is not reached through the group. Found
  here, older than this phase, and queued as `BUCHAR/3-24`.
- A helper read whole as an operator's operand leaves its formals free under
  their own names, exactly as a top-level `expr` does, so the result can mention
  a symbol that is not a recipe formal and is then reported at the binding site.
