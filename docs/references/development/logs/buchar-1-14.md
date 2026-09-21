<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-14 - literal assignment to a runtime-extent dynarray

**Commit:** `e2e0df37` (2026-08-16)

`x = [...]` on a `dynarray[T, n]` allocated the replacement from `arrayDims`
alone, where a runtime extent is a negative sentinel clamped to 0, so the target
became empty and the 1-12 length guard trapped. The replacement now preserves
the extents the target holds at the point of assignment, read per axis before
the old array is released, resolving DG-1-14-A in favour of "refill x". A
whole-array assignment already took the source's shape through its clone and is
unchanged; compile-time extents are unaffected.

Fixing that exposed a second defect, and the phase could not pass without it.
Since BUCHAR/1-12 (D4/D5) made a dense literal produce a value so it could serve
as an argument or return, **every** dynarray-literal assignment constructed the
array twice: the post-order walk built one through the language's array-literal
op, and core's assignment path ignored it and built another. With compile-time
extents the surplus array was populated, marked, and leaked, which is why the
existing goldens still passed; with a runtime extent it was empty and tripped
the length guard before the real replacement was ever allocated. The literal op's
comment recorded the assumption that made it safe — that a declaration or
assignment never reaches it — and that assumption does not hold for assignment.
The assignment now claims its literal child before lowering it, and the literal
op honours the claim, so exactly one array is built. Declarations were never
affected.

The duplicate was then surveyed across every collection type rather than left
fixed for the one type this phase names. `array` had it too — a throwaway
`alloca` plus a full duplicate set of element stores, harmless on the stack,
which is why it went unnoticed — and is fixed here by the same claim mechanism.
`list` and `set` never had it: core moves the value their literal op produces, so
their single construction is already the right one. `sparsearray` and
`sparsematrix` have no bracket-literal form (DG-INIT-D) and cannot exhibit it.
The invariant is therefore now type-complete: a collection literal that an
assignment materialises is built exactly once, for every type that can express
one.

The extent read uses a new `buchar_dynarray_dimension_or`, which yields a caller
supplied fallback for a null array rather than dereferencing it;
`buchar_dynarray_dimension` is unchanged and still fails loudly, since it backs
`.dimensions(i)`. A null target therefore allocates exactly as it did before this
phase. The runtime name reaches core as a Tier-B parameter, adding no opcode
site.

**Files changed** — core `src/compiler/lowering/ops/lower_ops.cpp`; BUCHAR
`lowering/src/buchar_runtime.cpp`, `lowering/src/lower_ops.cpp`,
`lowering/include/bucle/langs/buchar/lowering/context.hpp`, and
`lowering/buchar_lower.json`; five new compile cases t714-t718; the DG-1-14-A
record in `docs/languages/buchar/design_visions_and_plans.md`; phase tracking.

**Generated files regenerated** — `bucle gen --language buchar` followed by
`bucle submit --language buchar --what all`; of the 66 indexed records only
`lowering/src/package.cpp` and `lowering/src/lowering_engine.cpp` changed, both
carrying the new Tier-B name into the dynamic and hardcoded engines. The phase
index was regenerated.

**Validated** — the BUCHAR/dev release build passed with no warnings. Complete
parity passed BUCHAR 696/696 compile, PASCALLI 99/99 compile, BUBAS 15/15
frontend and 15/15 compile. Generation idempotence passed two cycles and all 66
indexed Dev/Stable files matched. The five new cases were written through the
parity-gated golden path. IR inspection confirmed the duplicate construction is
gone: a compile-time-extent literal assignment now emits two `buchar_dynarray_new`
calls (declaration and assignment) where it previously emitted three.

Deep parity reported 55 failures, all pre-existing and none in the changed path.
Every one is a module, unit, or stdlib-import case, and reproducing t159 by hand
showed the divergence lies entirely in the semantic artifact — the builtin
`print` symbol resolves to `scope=s1` under hardcoded and `scope=s2` under
dynamic, with a different symbol insertion order — while the emitted LLVM IR is
byte-identical between modes. This phase changes only lowering. All five new
cases pass deep.

**Remaining risk** — A null target has no shape to preserve and still allocates
empty and traps.

The field and element constraints from the phase specification are verified at
the IR level only — the claim fires and exactly one correctly-shaped array is
built — and not end to end, because every path into those positions is broken
independently of this phase. Surveying that across types rather than only for
`dynarray` showed it is one gap, not the three separate bugs first reported:
`dynarray`, `list`, and `set` all fail both as a record field and as a
static-array element, in three different ways (IR verification failure, a
silently empty program, and loss of the element type in semantics), while inline
`array` composes correctly. Nested collection literals are rejected on top of
that. This is now BUCHAR/5-26, specified with two open layout gates.

The array literal's leaf expressions are still lowered once by the post-order
walk and again during population, which is wasteful but harmless and predates
this phase. The 55 pre-existing deep-parity module divergences remain open.

The `array` half of the duplicate-materialisation fix changes no program output,
so no golden can observe it; `t673_init_literal_assign` continues to cover the
behaviour and the duplicate's removal was confirmed by IR inspection.
