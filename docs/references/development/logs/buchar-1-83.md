<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-83 - a `variant` parameter boxes its argument

**Commit:** `80e5e369` (2026-10-15)

`f(7)` against `def f(v: variant)` was refused twice at one caret, while an
initializer, an assignment, a `return`, a record field and `list.append` all
boxed the same scalar. The resolution is **DG-1-83-A**, option A: a by-value
`variant` parameter accepts whatever a `variant` variable accepts. The gate and
its rejected options are in `docs/languages/buchar/design_visions_and_plans.md`.
Probes are under `local/playground/buchar/1-83/`.

## What changed

- **Core argument check** (`impl_sem_validate_call_arguments`,
  `src/compiler/sem/ops/sem_ops.cpp`). The by-value string and numeric
  widening rules became one lambda, `admitsByValue`. A by-value tagged-union
  parameter now admits an argument whose kind matches an alternative, or that
  `admitsByValue` admits for one. The rule names no language, and nothing else
  changes for other parameter types, so PASCALLI and BUBAS are unaffected.
- **The cascade** (`buchar_types_compatible`, `json_hooks.cpp`). The `error`
  early-out ran after the tagged-union arm, so an argument the core check had
  already marked `error` was reported again as `cannot pass 'error' where
  'variant' is expected`. The early-out now runs first, and its later copy was
  removed.
- **`ref variant` aliases a variant only.** The `Reference` arm compared
  referents by assignment compatibility, so `reset(ref whole)` with
  `whole: int` was accepted, and the program crashed when the callee stored a
  string through the alias. A variant referent now requires identity. The same
  arm lets a numeric referent widen (`ref float` aliasing an `int`). That
  defect is recorded as `BUCHAR/1-87`, not fixed here.
- **Lowering** (`buchar_box_variant_arguments`,
  `languages/buchar/lowering/src/lower_ops.cpp`). Core passes a variant
  parameter by address. Before `impl_buchar_lower_call` hands the call to
  `impl_emit_call`, each non-variant argument of a by-value variant parameter
  is boxed into a hoisted staging buffer with `buchar_store_variant_staging`.
  The buffer's address replaces the argument's `C.addr`, which core's
  aggregate-argument arm already prefers, and the buffer is registered with
  `noteArcAggregateTemp` so the statement drain releases its copy-in. This
  follows the pattern `emit_set_elem_to_ptr` uses. Both engines dispatch this
  op, so dynamic and hardcoded cannot differ, and core lowering is unchanged.

## Coverage

Both cases passed parity before their goldens were written:

- `t1323_variant_parameter_boxes_argument` (heap balance): `int`, `int8`,
  `float`, `complex`, a literal, fixed and dynamic strings, an owned
  concatenation temporary, a variant passed through, two variant parameters
  around an `int`, a variant result, and a call through a `def(variant)` value.
- `t1324_variant_parameter_rejections`: `bool` and `list[int]` refused once
  each, `ref whole` refused against `ref variant`, and an unknown identifier
  reported once.

The guide's Variant section states the parameter rule, using a region of each
case.

## Files changed

- **Core:** `src/compiler/sem/ops/sem_ops.cpp`.
- **Language:** `languages/buchar/sem/src/json_hooks.cpp`,
  `languages/buchar/lowering/src/lower_ops.cpp`.
- **Tests:** `t1323`, `t1324`.
- **Documentation:** `buchar_ai_guide_master.md` and the rendered guide;
  `design_visions_and_plans.md` (DG-1-83-A); `docs/todo.md` (1-83 removed,
  `BUCHAR/1-87` added, class H updated); this log.

## Generated files regenerated

`bucle gen` for all three languages before the first Dev build. No canonical
JSON changed, and no indexed product mirrors a changed file, so nothing was
submitted. `render_snippet_docs.py` rewrote the BUCHAR guide.

## Validated

- Dev and Stable built with no warnings.
- Dev, `--strategy parity`: BUCHAR compile 1481/1481, BUCHAR frontend
  201/201, PASCALLI compile 272/272, BUBAS frontend 30/30, BUBAS compile
  147/147. PASCALLI and BUBAS ran because the core argument check changed.
- Stable, `--strategy parity`, BUCHAR compile: 1481/1481.
- `test.py idempotence --language buchar --build dev`: 66 indexed files match
  the Stable tree.
- `render_snippet_docs.py --check` and `git diff --check`: clean.
  `validate_agent_docs.py` reports one error that predates this phase: the
  `BUCHAR/1-82` log still reads `pending`, although `260e7d53` carries it.

## Remaining risk

- `own v: variant` is still refused as not yet supported, so the boxing path
  is exercised only for the default borrow.
- `BUCHAR/1-87`: a numeric `ref` still aliases a number of another type.
- Diagnostics in the new error case spell types by the core's key
  (`'ref<int>'`, `'list<int>'`). `BUCHAR/1-85` owns that.
