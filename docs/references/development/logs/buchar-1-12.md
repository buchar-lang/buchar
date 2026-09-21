<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-12 - unified collection initialization

**Commit:** `f0beba1a` (2026-08-16)

A 142-case survey established that BUCHAR answered "may this initializer fill
that slot?" with three unrelated rules, selected by which type name was written:
strict identity for scalars and `array` (so `var x: float = 5;` was an error),
any-numeric-either-direction for `list`/`set` methods and conversion constructors
(so `set[int].add(1.5)` truncated silently), and no rule at all for
`dynarray`/`matrix`/`vector` literals, where the int-to-double conversion visible
in the IR was an accident of the BIR-to-LLVM store coercion. Shape and count
diverged the same way. Gates DG-INIT-A … DG-INIT-F replaced all three with one
rule and one enforcement point; their option analysis is in
`docs/languages/buchar/design_visions_and_plans.md`, the measured baseline in
`docs/references/phases/buchar-1-12.md`.

**Eight defects closed, six of them silent.** An overlong literal returned from
`impl_populate_dynarray_from_literal` after the buffer was allocated and before
anything was stored, zeroing the whole array. The same guard discarded every
literal on a runtime-extent target, because a runtime extent is a negative
sentinel in `arrayDims` and folding it as 1 collapsed the element total.
Assigning a literal to a static array was a complete no-op at every count,
including the correct one — `impl_lower_assign` admitted a valueless RHS only for
a `DynArray` target. A literal at an argument position was typed by nobody and
dropped from the call (`passes 0 argument(s), declares 1`); at a return position
it emitted `ret void` against a pointer signature. Two more surfaced only under
leak and stress checking: a dynarray built from a literal during an *assignment*
never had its element-ARC kind installed, so `dynarray[string]` leaked every
element; and `impl_populate_dynarray_from_literal` stored a collection element
without taking over its `+1`, so `dynarray[list[int], 2]` held pointers the frame
had already released — correct output most runs, an intermittent segfault
otherwise. `int(<float>)` was fixed too: it always routed through the string
parser and failed IR verification, which DG-INIT-C makes load-bearing because
narrowing is now spelled that way.

**One validator, every site.** `buchar_propagate_dense_literal_expected_type`
owns shape, count and element type for `array`, `dynarray` and the
`matrix`/`vector` spellings, and is called from the declaration, assignment,
return and call-argument hooks beside the list helper that already covered them.
It stamps the literal with the declared type, which is what lets lowering
dispatch on it — the mechanism the `list` path had and the dense path lacked.
`impl_buchar_lower_list_construct` gained the matching arms, so a valid literal
standing on its own materialises instead of vanishing.

**The rules.** A literal is legal fully flat or fully nested with every level
matching its declared extent; ragged, mis-shaped and wrong-depth spellings are
positioned errors instead of silent reshapes (A2). The count must be exact, with
`[]` the one shorthand meaning zero-filled, and a runtime extent checked at run
time against the allocated length through the conversion trap (B1). Widening is
implicit in every value position and narrowing is written `int(...)`, one
predicate shared by `buchar_types_compatible`, `buchar_list_elem_compatible` and
the lowering mirror (C1); the call boundary needed a `sitofp` at the callsite,
since an SSA operand has no store to coerce, and a Tier-B `allowNumericWidening`
parameter on the core argument-validation op, off for every other language.
`set` accepts a bracket literal (D1); `matrix`, `vector` gained the constructor
alternatives they lacked, so `matrix[float, 2, 3](src)` parses where only
`dynarray[float, 2, 3](src)` did (E1).

**Files changed:** `src/compiler/lowering/ops/lower_ops.cpp`,
`src/compiler/sem/ops/sem_ops.cpp`, `src/compiler/sem/interpreter.cpp`,
`src/gen/emit_sem_passes.cpp`,
`include/bucle/compiler/lowering/ops/lower_ops.hpp`,
`include/bucle/compiler/sem/ops/sem_ops.hpp`,
`languages/buchar/sem/src/json_hooks.cpp`,
`languages/buchar/lowering/src/lower_ops.cpp`,
`languages/buchar/lowering/buchar_lower.json`,
`languages/buchar/sem/buchar_sem.json`,
`languages/buchar/grammar/modules/buchar_expressions.bgsyn`,
`docs/languages/buchar/overview/language_ai_guide.md`,
`docs/languages/buchar/design_visions_and_plans.md`,
`docs/references/phases/buchar-1-12.md`, `docs/todo.md`, plus ten new cases
`t671`…`t680` and three refreshed message goldens `t561`…`t563`.

**Generated files regenerated:** all three languages regenerated and submitted
(BUCHAR 66, PASCALLI 76, BUBAS 47 files), because the core sem-op signature and
the grammar changed.

**Validated:** BUCHAR compile parity 661/661 (repeated under `--jobs auto` and
serially), BUCHAR frontend parity 2/2, PASCALLI compile parity 99/99, PASCALLI
frontend parity, BUBAS compile parity 15/15, BUBAS frontend parity; regeneration
idempotence OK for all three languages; `t285_dynarray_collection_element`
stress-run 30/30 after the use-after-free fix, and the ARC literal paths verified
at zero `--heaptrc` blocks. Every snippet added to `language_ai_guide.md` was
compiled and run.

**Remaining risk.** Integer-to-integer conversion stays permissive rather than
width-ordered: `int8` and `int64` are both `TypeKind::Integer` distinguished only
by name, and D4=C already promotes all integer arithmetic to i64, so DG-INIT-C
settles the int/float axis and deliberately leaves integer widths where they
were — a future gate. Assigning a literal to a runtime-extent `dynarray`
allocates the replacement from `arrayDims` alone, so the target's length is 0 and
the guard traps; preserving the target's current shape across such an assignment
is unresolved and recorded with the phase. `view` is declined by the validator
rather than judged. The shape diagnostic for a mis-shaped nested literal is
positioned at the literal, not at the offending sub-literal, which is coarser
than the ragged and element diagnostics beside it.
