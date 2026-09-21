<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-22 - the twelve remaining ARC leaks

**Commit:** `995c5037` (2026-08-25)

`BUCLE/HARN-5` measured 46 of 546 runnable BUCHAR cases leaking and `1-20`+`1-21`
balanced 34, naming twelve without diagnosing nine. Each was reduced to a minimal
program and read back at `-O 0` rather than inferred from a symptom, and the
inventory turned out to be seven distinct defects, not one - eight after
implementation uncovered a further one that the first was masking.

Spec, with the per-defect evidence: `docs/references/phases/buchar-1-22.md`.

## The inventory was misattributed

**Five of the twelve were the `return` drain, not three.** `t227` was filed under
"the fixed-string family" and `t425` under "`with`-scope ARC"; neither is either.
`impl_buchar_lower_return` has three arms, each with its own `ret`, and the
statement frame drains after all of them: the by-value arm (`return b - a * x;`
dropping the intermediate), the FS-7 fixed-string sret arm (`return concat("hi ",
name);` into a `string[31]` dropping both the fixed-to-ARC view and the
concatenation), and any literal-backed operand inside the returned expression
(`return "v-" + tag;`). Binding the same expression to a local first is clean,
which is what isolated the arm rather than the expression.

`t325` is not about units, globals or imports either: the same two blocks leak
from a record declared and constructed in the main module. The constructor
materialises `name: string = ""`, marks the field written, and the named-argument
loop then stores `"Ada"` over it without releasing what was there.

## Eight defects

* **A** - a `return` abandons its own statement temporaries. Closed by a core
  `emit_arc_temp_frame_drain_in_place` that releases the innermost frame and
  clears it without popping, called from all three arms.
* **B** - an sret aggregate call result was never registered: `impl_emit_call`
  returns on the hidden-destination path before `note_owned_call_result`. Now
  registered with `noteArcAggregateTemp`, behind the same Tier-B
  `arcOwnedResults` bool.
* **C** - a moved-out `list.pop()` element was retained again on declaration.
* **D** - a nested array literal inside a tuple literal was materialised twice,
  the engine's post-order copy abandoned unreleased.
* **E** - an aggregate list element was copied in twice, by lowering and by the
  runtime.
* **F** - self-assignment of an ARC aggregate retained without releasing: the
  aliasing guard protected one arm and the fallthrough copied in anyway.
* **G** - a record constructor's ARC field default was overwritten unreleased.
* **H** - the assignment path had no ownership arm for `set`, `sparsearray` or
  `sparsematrix`. Found only because A stopped the per-call leak that was hiding
  it: `t818`'s 1216 blocks are exactly 304 calls x 4.

## H is a wrong answer, not a leak

The three kinds fell through to the plain scalar store, which neither releases
the destination's old value nor takes ownership of the new one. The old value
leaked and the new one was stored without a retain while still registered, so the
statement drain released what the variable now pointed at. `string`, `list` and
`dynarray` each had the arm; the declaration path already handled all six kinds
(`1-11`/R2b) with the clone helpers the fix reuses. `TypeKind::Set` in that
function is PASCALLI's value bitset, not BUCHAR's `TypeKind::HashSet`, which is
why the gap reads as covered.

Its severity was established rather than argued: the same reduction leaks 12
blocks against an unmodified HEAD build and 4 with A applied, which identified
the residue as pre-existing rather than a regression.

## The AST cannot answer an ownership question

DG-1-22-E was approved as "a `MemberExprASTNode` in call position is an owned
rvalue" and that cannot work. `en.dim` and `r.name` are the same shape - a member
access with no bracket kind - and one formats a fresh string while the other
names storage the record keeps. Bound to a variable, `pop`, `.dim`, `.unit`,
`.baseunit` and `.view[U]` all leaked; `r.name` and `l[0]` were correct. Defect C
was five producers, not one.

The amended fix asks the registry instead: `consumeArcTemp` now reports whether
it actually withdrew a registration, and a withdrawn value is an owned rvalue by
definition, because `noteArcTemp` means "a fresh `+1` that no symbol names".
`1-21` already maintains that invariant exactly, registering those five producers
and deliberately not registering the borrowed element load behind `r.name`. The
producer knows what it built; the AST does not. All five closed at once, and any
future producer is covered for free.

## Validated

BUCHAR compile parity 850/850 and frontend 2/2, PASCALLI compile 101/101 and
frontend 36/36, BUBAS compile 17/17 and frontend 15/15, harness self-tests 20/20,
`test.py idempotence --language buchar` idempotent with 66 indexed files matching
the stable tree.

Eleven of the twelve are balanced and carry an `expect_heap_balance` marker:
`t227`, `t283`, `t286`, `t287`, `t293`, `t325`, `t425`, `t585`, `t656`, `t713`,
`t818`. `t818` went from 1216 blocks to zero.

The 12 alias-case failures on the first full run were not this work: this
worktree's `out/generated/` predated `BUCHAR/3-10`, so the Dev-selected parser
had no `as` rule. Regenerating fixed it; nothing tracked changed.

**Files changed.** `include/bucle/compiler/lowering/context.hpp`,
`include/bucle/compiler/lowering/ops/lower_ops.hpp`,
`src/compiler/lowering/ops/lower_ops.cpp`,
`languages/buchar/lowering/src/lower_ops.cpp`,
`languages/buchar/lowering/buchar_lower.json`, eleven `expect_heap_balance` markers
(`t227`, `t283`, `t286`, `t287`, `t293`, `t325`, `t425`, `t585`, `t656`, `t713`,
`t818`), `docs/todo.md`, `docs/done.md`,
`docs/references/phases/buchar-1-22.md`,
`docs/languages/buchar/design_visions_and_plans.md`,
`docs/references/development/phase_index.md`.

**Generated files regenerated.** `languages/buchar/lowering/src/package.cpp` and
`languages/buchar/lowering/src/lowering_engine.cpp`, from the two Tier-B sparse
clone-fn names added to `buchar_lower.json`. Two lines each; Dev/Stable
equivalence verified at 66 indexed files.

**Remaining risk.** `t288_collection_leaf_aggregate_element` is untouched and
stays open as `DYNARRAYVALUEINIT-B3b-(2)`; it must stay out of any bulk
`--heaptrc` sweep, where it spins unkillably. A marked case that allocates
nothing still passes vacuously - `HARN-5`'s inherited hole - though each of the
eleven holds allocating call sites. `impl_source_is_borrowed_lvalue` was left
unchanged, so the AST classifier still answers "borrowed" for a member call; only
the declaration path now overrides it from the registry, and an assignment
consumer that later needs the same distinction must ask the registry too rather
than the shape.
