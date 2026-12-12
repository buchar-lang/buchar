<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/VARIANT-1 - core boxes and unboxes a tagged union into the alternative semantics records

**Commit:** `305fd340` (2026-11-16)

**Kind:** fix

**Features:** buchar:data-types.variant

Core owned a `TaggedUnion`'s layout, copy, retain, destroy and `.bud` walk,
but not the box of a scalar into an alternative or the checked unbox behind
`is`, `as` and `match`. Those were BUCHAR's, with the tags and the 16-byte
width hardcoded, so a core path that had to store a variant stored the scalar
raw, and BUCHAR claimed each such store before core. Core now owns the box and
the unbox, and which alternative a value enters or a projection names is a
semantic fact. DG-VARIANT-1-A resolved this as option (B); the record is in
`docs/decisions/semantics.md`.

## What changed

- **The fact.** `sem::Context::taggedUnionAlternative` maps a node to the
  alternative it enters (a boxed value) or names (an `is`, `as`, or
  type-pattern arm). It is saved and restored across the dynamic reset and
  transferred from the bridge pre-pass, as `powerExponent` is (P2). The
  symbolic render erases it with a replaced subtree's other facts. The
  `--deep` semantic dump prints it, only where a program has one.
- **Core lowering.** `impl_store_tagged_union` boxes into alternative *k* or
  copies a whole union, in `Initialize`, `Overwrite` or `Staging` mode.
  `impl_tagged_union_alternative` reads the fact, and a box with none is an
  internal lowering error. `impl_tagged_union_bir_type` is the one layout,
  now also answered by BUCHAR's `sem_to_bir`, whose own arm named the struct
  `tagged_union` with the width written in. `impl_copy_aggregate` and the
  whole-aggregate assignment box a non-union source, so core's declaration,
  literal population and assignment paths store a variant correctly.
- **Two Tier-B ops.** `lower_tagged_union_is` and `lower_tagged_union_as`,
  whose type-error runtime the language names (`typeErrorFn`), are wired into
  the validator, the dynamic interpreter and the emitter (P3). The generator's
  supplement no longer names `buchar_lower_variant_is`/`_as` (LA1). BUCHAR's
  `match` stays Tier C and reads the arm's alternative from the fact.
- **BUCHAR semantics.** `variantAcceptingAlternative` in `variant_type.hpp`
  is the boxing rule, stated once, and the compatibility test asks it.
  `buchar_note_variant_alternative` records the answer at every accepting
  position, and the `is`, `as` and type-pattern hooks record the index they
  had computed and dropped.
- **BUCHAR lowering.** `buchar_store_variant` and its staging form delegate to
  core after emitting BUCHAR's element witness. `buchar_variant_tag`, the
  source-address helper and the two `is`/`as` ops are gone. So is 1-93's
  claim of an assigned `dynarray[variant]` literal, with the `knownExtents`
  parameter only it passed: core's own population now boxes.

## Defects fixed on the way

Both were measured on the pre-change Stable compiler.

- An assigned `array[variant]` literal, `arr = [2., fixed]`, stored each
  scalar raw, and the first read failed with `variant holds '<invalid>'`. No
  BUCHAR claim covered a static array; core's population now boxes.
- A scalar passed to a `variant` parameter of a qualified call, `vm.wrap(5)`,
  was never boxed, with the same runtime error. A qualified call is a member
  expression carrying the export's symbol (BUCHAR/3-10), so it bypassed the
  call op's argument boxing. Its argument check now records the alternative,
  and the member-expression arm boxes through `buchar_box_variant_arguments_of`.

The first draft also missed eight positions that accept through
`buchar_list_elem_compatible`: list, set and assoc literals and members, and
the list and set constructors. The internal error reported each at its source
line in the existing cases, rather than as a wrong value.

## Cases

- `t1464_variant_boxes_at_every_position`, `expect_heap_balance`: every
  accepting position, a narrow integer and a fixed string as sources, both
  array forms declared and assigned, list and assoc members, and the three
  projections.
- `t1465_variant_qualified_call_boxes_argument`, `expect_heap_balance`, with
  module `vmod.bu`: a qualified call boxing an integer, a string and a complex
  value, a variant passed through, a box made in the module, a module global.

Both fail on the pre-change compiler with the runtime error above.

## Files changed

- `include/bucle/compiler/sem/context.hpp`, `src/compiler/sem/interpreter.cpp`,
  `src/compiler/sem/execution.cpp`, `src/compiler/sem/printer.cpp` - the fact.
- `include/bucle/compiler/lowering/ops/lower_ops.hpp`,
  `src/compiler/lowering/ops/lower_ops.cpp` - box, unbox, layout.
- `src/compiler/dyn-lower/validator.cpp`, `src/compiler/dyn-lower/interpreter.cpp`,
  `src/gen/emit_lower_package.cpp` - the two Tier-B ops.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/variant_type.hpp`,
  `languages/buchar/sem/src/json_hooks.cpp`,
  `languages/buchar/sem/src/symbolic_pass.cpp` - the rule and its records.
- `languages/buchar/lowering/buchar_lower.json`,
  `languages/buchar/lowering/src/lower_ops.cpp`,
  `languages/buchar/lowering/src/dynamic_lowerer.cpp`,
  `languages/buchar/lowering/include/bucle/langs/buchar/lowering/lower_ops.hpp`.
- Goldens: `expected.sem.txt` and `expected.bir` of `t951`, `t956`, `t1298`,
  `t1323`. The BIR moved only by the struct name, `tagged_union` to
  `tagged_union_16`, and the semantic dump only by the new section.
- `docs/decisions/semantics.md`, `docs/languages/buchar/implementation_constraints.md`,
  `docs/languages/buchar/authoring/buchar_features.json`, `docs/todo.md`.

## Generated files regenerated

All three languages were regenerated with the new generator. BUCHAR's
`lowering_engine.cpp`, `lowering_registry.generated.cpp` and `package.cpp`
were submitted; PASCALLI and BUBAS products did not change.
`docs/languages/buchar/overview/implementation_status.md` was re-rendered.

## Validated

Dev and Stable built without warnings. On Dev under `--strategy parity`:
BUCHAR compile 1900 passed before the two new cases and BUCHAR frontend 210;
PASCALLI compile 379 and frontend 93; BUBAS compile 152 and frontend 33; no
failure. The two new cases pass. Generation idempotence passed for all three
languages. The 40 variant cases and the two new ones pass on Stable. A
probe of every position and a cross-module probe ran under `bucle run
--heaptrc` in both modes at `-O 0` and `-O 2`, identical and balanced.

With `--deep`, the four moved variant goldens reproduce their `sem` and
`bir`. The compile suites still fail 22 BUCHAR, 2 PASCALLI and 2 BUBAS cases
on `expected.ll`, and BUCHAR `t1382` on `expected.bir`, none of them by this
phase: the variant cases' `.ll` failed identically before it, and `t1382`'s
BIR differs only in `and`/`or` blocks. Recorded as `BUCLE/DEEP-GOLDENS-2`.

## Remaining risk

- A future position that accepts a value into a `variant` without calling
  `buchar_note_variant_alternative` builds and type-checks, then stops at
  lowering with an internal error. It cannot store a wrong value, but only a
  case reaching that position finds it.
- Core boxes an ARC alternative only when a retain copies it (`string`,
  `bigint`, resource). A union with a collection alternative is refused as an
  internal error; no language has one.
- The `expected.ll` of the four deep variant cases was already stale on the
  pre-change compiler and is untouched; recorded as `BUCLE/DEEP-GOLDENS-2`.
