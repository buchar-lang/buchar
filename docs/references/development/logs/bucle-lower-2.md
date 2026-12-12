<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/LOWER-2 - one core entry point materialises a global-backed symbol's slot

**Commit:** `a3c3f54d` (2026-09-30)

Core's `ensure_slot` turned a `symToGlobal`-backed symbol into an
`Op::GlobalAddr` slot and was `static`, so a language needing a slot outside an
identifier lowering restated it. `impl_materialize_global_slot` is now that step,
declared in `lower_ops.hpp`; `ensure_slot` is its first caller and BUCHAR's two
sites call it instead of restating it. No golden moved, on either preset, in any
of the three languages; the one behavioural difference is unreachable and is
recorded under *Remaining risk*.

| Site | Before | After |
| --- | --- | --- |
| core `ensure_slot`, global branch | four lines in place | `impl_materialize_global_slot(C, sym)` |
| `GlobalValueLowerer::lower_value`, program top level | restated with `global_addr_hoisted`, own frame guard | one call, `hoistToEntry = true` |
| `impl_buchar_lower_resolved_subscript` (BUCHAR/1-44) | restated with `global_addr` | one call |

## The gate turned on a copy that was not a copy

`todo.md` posed three options and described the duplication as "two lines". It is
two lines twice, but the two are not the same two:
`impl_buchar_lower_resolved_subscript` reproduced core's global branch exactly,
while `GlobalValueLowerer` needed the same address **hoisted** into the entry
block at `C.allocaInsertIdx`. It primes a slot where the global is declared, and a
program declares its top-level values inside `main`, so uses already emitted in
that frame would read an instruction defined after them if the address went in at
the insertion point.

That is why (A) - decline, and rely on `t1152` - was rejected. The detector is
real: `t1152` asserts a qualified and an unqualified spelling of one module export
against each other, so a core change that altered how a global-backed symbol
becomes a slot breaks it. It covers the subscript site and nothing covers the
declaration site, because the hoisted form has no second spelling to be asserted
against. Declining would have left one concept stated three times with a detector
for one of them.

(C) - a `LoweringContext` member - describes the thing better than (B) does, and
was still rejected. What is maintained *is* an invariant between two of the
context's own fields: `slots` and `symToGlobal` answer the same question for
different storage. But `LoweringContext` is a data holder whose only members are
two pure reads (`freshLabel`, `identifiersCaseSensitive`), and a member that emits
BIR would be new in kind for that type. It would move an emission decision out of
the file that owns lowering decisions to buy a cleaner noun for six lines.

(B) widens no boundary that was not already open. `lower_ops.hpp` is the export
surface core already offers the language trees - roughly sixty `impl_*` entry
points - and `impl_source_link_name` is the precedent for one a language *calls*
rather than one the generator dispatches from an op mapping. The new function
names no language and reads nothing but the generic context, so LA1 holds by
construction. It adds no op, so no lowering JSON, no generator site and no
generated product changes: searching `out/generated/` for the new name after a
full regeneration of all three languages returns nothing.

## The contract the entry point states

Returning `bool` rather than `void` is what lets `ensure_slot` keep its structure:
`false` means *not global-backed*, `C.slots` untouched, fall through to the alloca
arms. `true` on a symbol that already has a slot is deliberate and not a
short-circuit - a global's address is a constant valid for the whole frame, so
materialising it twice is redundant rather than wrong, and the early return makes
the function idempotent for a caller that cannot cheaply know.

`hoistToEntry` declines, returning `false`, when there is no frame with a block to
hoist into. That is the guard `GlobalValueLowerer` used to carry at its call site;
moving it inside makes it the entry point's precondition, so a second caller
wanting the hoisted form cannot forget it.

## Both call sites are proven, not assumed

Neither site is asserted from inspection. Each was disabled on its own and the
failure read, which is also what attributes the failures - the two sites are
exercised by different cases:

* the **hoisted** branch alone made to decline: `t523_def_reads_toplevel_let`,
  `t524_def_reads_toplevel_var` and `t634_program_global_no_init` fail, and
  `t1152` still passes;
* the **subscript** call alone removed: `t1152_module_export_alias_subscript`
  fails and reports `internal: qualified export 'flat' reached a subscript with no
  storage registered for it` at `main.bu:31:10` - BUCHAR/1-44's guard, still
  turning the missing slot into a positioned diagnostic rather than the
  STATUS_STACK_OVERFLOW it originally was.

Both were then restored, rebuilt, and re-confirmed green.

## The third restatement is not one

The survey found a third `ensure_*_slot` in a language tree and it is not in
scope. PASCALLI's `ensure_symbol_slot` in
`languages/pascalli/lowering/src/bir_lowerer.cpp` allocates a scalar and **never
consults `symToGlobal`**, so it is not a statement of this concept; and
`BirLowererVisitor`, the only thing that calls it, is constructed nowhere in the
repository. The live PASCALLI lowering entry is `generated_lower_entry_checked`
via `interface/src/lowering_entrypoint.cpp`. It is a legacy reference
implementation, compiled but unreachable, and removing it is not this phase's to
do.

## Files changed

* `include/bucle/compiler/lowering/ops/lower_ops.hpp` - declares
  `impl_materialize_global_slot` with its contract.
* `src/compiler/lowering/ops/lower_ops.cpp` - defines it; `ensure_slot`'s global
  branch becomes one call.
* `languages/buchar/lowering/src/lower_ops.cpp` - both restatements become calls;
  the two comment blocks that described restating it now describe calling it.
* `docs/visions.md` - the resolved gate and the rejected options (DT4).
* `docs/todo.md` - phase removed, class K's active-member cell cleared, gate row
  removed.

Handwritten only. `languages/buchar/lowering/src/lower_ops.cpp` is in BUCHAR's
never-generated source list, so `bucle submit` had nothing to carry.

## Generated files regenerated

`bucle gen --language buchar|pascalli|bubas`, run before the first Dev build as
the stale-tree rule requires. No generated product changed as a result of this
phase - the regeneration was the baseline refresh, not an output of the change.
`out/docs/phase_index.md` regenerated after this log.

## Validated

Class K owes all three languages and a full-suite gate. `BUCLE/PARITY-1` is open,
so the gate is `--strategy parity` plus `--strategy hardcoded --deep`, not
`--strategy parity --deep`. Both presets, all green, no golden updated:

| Suite | Dev | Stable |
| --- | --- | --- |
| buchar compile, parity | 1229 passed, 0 failed | 1229 passed, 0 failed |
| buchar compile, hardcoded --deep | 1229 passed, 0 failed | 1229 passed, 0 failed |
| pascalli compile, parity | 264 passed, 0 failed | 264 passed, 0 failed |
| pascalli compile, hardcoded --deep | 264 passed, 0 failed | 264 passed, 0 failed |
| bubas compile, parity | 145 passed, 0 failed | 145 passed, 0 failed |
| bubas compile, hardcoded --deep | 145 passed, 0 failed | 145 passed, 0 failed |
| bubas frontend, parity | 30 passed, 0 failed | 30 passed, 0 failed |
| bubas frontend, hardcoded --deep | 30 passed, 0 failed | not run |

Both presets configure and build with no warning; the two changed translation
units were recompiled deliberately to read their diagnostics rather than trusting
an up-to-date build.

`python tests/docs/validate_agent_docs.py` passes. `git diff --check` is clean.

**One failure was observed and is not this phase's.**
`--strategy parity --deep` on `t1152` reports *hardcoded and dynamic deep
artifacts differ*. `t74_module_globals`, a case this change does not touch
differently, reports the same on the same command, which is `BUCLE/PARITY-1` -
98 of the BUCHAR cases that import a unit, reproducible on a pre-`1-36` binary.
It is why the deep gate is the hardcoded one.

## Remaining risk

* *The core entry point has one non-core caller language.* BUCHAR reaches it;
  PASCALLI and BUBAS register no symbol in `symToGlobal` from their own trees, so
  their coverage of it is through core's `ensure_slot` only, which is regression
  coverage rather than coverage of the new entry point. A second language needing
  a slot outside an identifier lowering would be its second user, and until then
  the hoisted form has exactly one caller.
* *`hoistToEntry` declining is silent.* A caller that passes `true` with no frame
  gets `false` and no slot, which is the behaviour `GlobalValueLowerer`'s guard
  had; the difference is that the caller can no longer see the guard it is
  relying on. `GlobalValueLowerer` is correct because a program's top level is
  lowered inside `main`, but that is a property of the caller rather than
  something the entry point reports.
* *Idempotence on an existing slot is reasoned, not asserted by a case.* No
  reachable path calls the function for a symbol that already has a slot -
  promotion immediately precedes lowering of the same declaration item, so no
  earlier statement can have named the symbol - so the early return is defensive
  and untested. A case would have to construct a state the language cannot reach
  from source.
* *The "already has a slot" test is `slot_for`'s, which is narrower than the one
  the subscript site used.* That site tested `C.slots.count`, so a symbol mapped
  to `kNoValue` counted as having a slot and was not primed; the entry point
  tests the value, so it primes. The new answer is the right one - `kNoValue` is
  the absence a slot read already reports as absent - and nothing in the corpus
  distinguishes them, because no path stores `kNoValue` into `C.slots`. It is
  the one behavioural difference in the change, and it is unreachable rather
  than merely unobserved.
* *`t1152` remains the drift detector for the subscript site and is now redundant
  in the direction it was written for*, since that site no longer has its own
  statement to drift. What it still detects is the thing worth detecting: that
  the two spellings of one export compute the same base pointer.
* *PASCALLI's dead `ensure_symbol_slot` is left in place.* It is compiled,
  unreachable, and a reader searching for statements of this concept will find it
  and have to re-derive that it is not one. Removing `BirLowererVisitor` is a
  scope decision for whoever owns that tree.
