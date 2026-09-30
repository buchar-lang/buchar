<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/PARITY-1 - the program's builtins belong to the program's global scope

**Commit:** `94a4efe6` (2026-09-30)

`--strategy parity --deep` reported *hardcoded and dynamic deep artifacts differ*
for 143 of 1229 BUCHAR compile cases - every case that imports a unit. It was two
independent defects, not one, and the smaller one was not a parity defect at all.
Both are fixed; the deep gate is green on both presets and the interim gate is
withdrawn.

| Defect | Cases | Where | Shape |
| --- | --- | --- | --- |
| A - `globalScope` claimed by an imported module | 143 | BUCHAR module resolution | hardcoded and dynamic disagree |
| B - ARC release order follows heap addresses | 2 | core lowering | one mode disagrees **with itself** |

## A - the first imported module claimed the program's global scope

`Context::createScope` claims `globalScope` for the first Global scope it ever
makes and never re-points it. BUCHAR's `analyse_retained_module` (BUCHAR/3-6)
runs five fact passes over each imported module **in the importing program's own
Context**, and `BucharBuildScopesAST` is one of them. The first imported module's
global scope therefore claimed the slot before the program's own global scope
existed, and kept it for the rest of the compile.

The consumer is `ensureBuiltinSymbol`, which parks its per-name memo for builtin
callee symbols in `globalScope` and is reached from `bindBuiltinCall`. So a
program that imports a unit recorded its builtins in a *module's* scope.

The dynamic pipeline did not: `interpretSemanticPackage` resets the Context with
`sem = {}`, and the restore block re-pushes the saved scopes into `sem.scopes`
directly rather than through `createScope`, so nothing re-claimed the slot and the
program's own global scope claimed it instead. **Dynamic was right by accident,
and hardcoded was wrong on purpose.**

Two observable consequences, and the harness saw both:

* 100 cases where only the builtin's own scope moved - a `sem` dump difference
  and nothing more;
* 41 cases where the imported module used the same builtin, so under hardcoded
  the program's call sites **shared the module's `Builtin` symbol** while under
  dynamic they got their own. `resolvedSymbol` and `resolvedCall` then named
  different symbols. `t74_module_globals` is the clearest: four `CallASTNode`
  entries bind `callee=y57` (the module's) against `callee=y106` (the program's).

Behaviour agreed in every case, which is why non-deep parity was green: a
`Builtin` symbol carries nothing but its kind and its name, so binding to the
module's copy or the program's copy lowers identically. P6 makes it a defect
anyway, and the 41 are the reason it is one - the two modes disagreed about
symbol identity, not merely about a dump.

### The fix is a window, and the window is the point

`analyse_retained_module` now saves `globalScope`, clears it, runs the fact
passes, and restores it. While the module's own passes run, the module's global
scope *is* the right answer for anything they ask; afterwards the slot is free
again, so the program's global scope claims it exactly as it does for a program
with no imports. Clearing rather than assigning is what produces both halves.

### Why not the other three options

The gate offered four and the maintainer chose this one.

**Restoring `globalScope` across the reset alone** - the strict P2 reading - was
the trap. It is one line and it turns parity green immediately, and it makes
*both* modes adopt the module's scope. It converges the two pipelines on the
defect instead of removing it. That is worth stating because P2 is written as an
unconditional obligation and here it would have been satisfied by the wrong
answer: the field was not merely unsaved, it was already wrong before the reset.

**Anchoring `globalScope` to the program root in core** would have made the
invariant structural rather than conventional, and was rejected as too wide for
what is a single language's problem: PASCALLI's module resolution creates only a
Unit scope and runs no passes in the shared Context, and BUBAS has none, so both
were already green on `--deep` before this change and neither needed core to
change underneath them.

**Taking builtins out of scopes entirely** - a `name -> Symbol*` memo on the
Context, with `symbol->scope` null - describes the thing best, since a builtin is
not a declaration and does not belong in any scope's name table. It was rejected
on blast radius: it moves the `sem` dump for every case that uses a builtin,
which collides with `9-2`. It remains the right shape if that surface is ever
reworked, and `ensureBuiltinSymbol` still injects into a real scope's name table
until then.

The P2 save/restore was added anyway, on top of the window. It carries null in
practice, because the window has already cleared the slot by the time
`interpretSemanticPackage` runs. It is there so a bridge pass that one day builds
the program's global scope cannot have it silently discarded by the reset while
the hardcoded pipeline, which never resets, keeps it.

## B - the same compiler, the same source, different BIR

`release_scope_slots` iterates `C.slots`, a `std::unordered_map` keyed by
`const ::bucle::sem::Symbol*`, so its iteration order follows the addresses the
host handed out. It sorted to recover a stable order - and sorted on `sym->name`
**alone**, which is not a total order here, because two symbols in one release set
can share a name: sibling blocks each declaring `r`, a program and an imported
module each declaring `bv`. `std::sort` is not stable, so equal names fell back on
the address order.

This is not a parity defect. It is a determinism defect that deep parity merely
exposed, and the distinguishing test is to run **one** mode twice:
`t1087_fdm_interface_condition` produced 4 distinct BIR in 4 runs of hardcoded;
`t1122_film_one_range_and_budget` produced 2 distinct BIR and 2 distinct LL in 6.
The diffs are adjacent pairs of `arc.release` and `__arc_elem_witness_plot` calls
swapping operands, which is the signature of an unstable sort on equal keys.

The comparator now breaks the tie on the slot `ValueId`, which is handed out in
lowering order and so derives from the source rather than from the allocator.

Every `main.bu` under the BUCHAR compile corpus was compiled twice in one mode to
size this - 1232 files, three more than the 1229 the suite runs, because the
sweep did not honour `harness.skip`. **Two** were unstable, both above. The 394
that produced no artifact to compare are the 391 marked expect-error plus
`t59_import_not_found`, `t72_module_bare_statement` and
`t73_module_name_mismatch`, which fail to compile by design.

Two samples per case is a floor rather than a proof, and the phase does not rest
on it: the comparator fix removes the mechanism, so it holds for cases the sweep
never distinguished.

Folding B into this phase was a gate question, since it is a different subsystem
under a different contract. It was folded because PARITY-1's exit *is* the
restored `--strategy parity --deep` gate, and B would have kept that gate flaky
on its own.

## How the 143 were attributed rather than assumed

The count alone does not say the failures share a cause, and two of them did not.
Each failing case was compiled three times - hardcoded twice, dynamic once - and
classified on whether an artifact that differs between the modes also differs
between the two runs of the *same* mode. An artifact that is unstable says
nothing about parity and was excluded before the mode comparison was read.

That is what separated B from A. Before it, `t1122` looked like the one case whose
divergence reached BIR and LLVM and therefore like a deeper instance of A; after
it, it is a case carrying both defects, whose A-half is the same single builtin
scope move as the other 142.

## Files changed

* `languages/buchar/sem/src/module_resolution_pass.cpp` - `analyse_retained_module`
  brackets its fact passes with the `globalScope` save/clear/restore window.
* `src/compiler/sem/interpreter.cpp` - `globalScope` joins the P2 save/restore
  pair around the Context reset.
* `src/compiler/lowering/ops/lower_ops.cpp` - `release_scope_slots`' comparator
  becomes a total order, tie-breaking on the slot id.
* `docs/todo.md` - phase removed, wave-2 column B freed, the `9-2`
  cross-reference and the class-collision note rewritten, and two constraints
  added for what the diagnosis turned up (DT3).

Handwritten only.

**`### BUCLE infrastructure phases` is gone, and its constraints moved rather
than went with it.** This phase was its last member, and the section was a part
section carrying a constraints preamble - so removing the phase turned 156 lines
of standing constraints into a leaf, which `validate_agent_docs.py` correctly
reported as a 162-line queue entry with no specification link (DT2). The
constraints belong to no phase, so a specification link would have been a lie
and splitting them to fit the cap would have been arbitrary. They moved verbatim
into *Standing constraints closed campaigns leave behind* under `## Sequencing`,
which is the file's own designated home for exactly this category and sits at a
depth the cap does not measure. Only the duplicated lead paragraph was dropped.
Nothing was reworded; the move is reversible if the maintainer wants them
elsewhere.

## Generated files regenerated

`bucle gen --language buchar|pascalli|bubas`, run before the first Dev build as
the stale-tree rule requires, and again after the change. No generated product
changed: the phase touches no canonical grammar, AST, semantic or lowering JSON,
so `bucle submit` had nothing to carry. `out/docs/phase_index.md` regenerated
after this log.

## Validated

The change touches core semantics and core lowering, so all three languages and
both presets. **The gate is now `--strategy parity --deep` itself**, which is the
phase's deliverable.

| Suite | Dev | Stable |
| --- | --- | --- |
| buchar compile, parity --deep | 1229 passed, 0 failed | 1229 passed, 0 failed |
| buchar compile, hardcoded --deep | 1229 passed, 0 failed | 1229 passed, 0 failed |
| buchar frontend, parity --deep | 201 passed, 0 failed | 201 passed, 0 failed |
| buchar frontend, hardcoded --deep | 201 passed, 0 failed | 201 passed, 0 failed |
| pascalli compile, parity --deep | 264 passed, 0 failed | 264 passed, 0 failed |
| pascalli compile, hardcoded --deep | 264 passed, 0 failed | 264 passed, 0 failed |
| pascalli frontend, parity --deep | 79 passed, 0 failed | 79 passed, 0 failed |
| pascalli frontend, hardcoded --deep | 79 passed, 0 failed | 79 passed, 0 failed |
| bubas compile, parity --deep | 145 passed, 0 failed | 145 passed, 0 failed |
| bubas compile, hardcoded --deep | 145 passed, 0 failed | 145 passed, 0 failed |
| bubas frontend, parity --deep | 30 passed, 0 failed | 30 passed, 0 failed |
| bubas frontend, hardcoded --deep | 30 passed, 0 failed | 30 passed, 0 failed |

Both presets configure and build with no warning. Determinism was re-checked
directly rather than inferred from a green suite: `t1087` and `t1122` each
compiled six times in one mode now yield one `sem`, one `bir` and one `ll`.

`python tests/docs/validate_agent_docs.py` passes. `git diff --check` is clean.

**An observation that is not this phase's to act on.** `9-2` records BUCHAR's 15
deep-golden cases as drifted against the compiler. All 15 compare clean under
`--deep` on both presets in this run, so either the drift was repaired since that
entry was written or it never covered these three artifacts. The entry is left
alone; whoever picks it up should re-measure before repairing anything.

## Remaining risk

* *The invariant is conventional, not structural.* `globalScope` remains
  first-wins in core, and what keeps it correct is one language remembering to
  bracket one function. A pass added to `kFactPasses` that creates a Global scope
  outside the window, or a second language adopting BUCHAR/3-6's shared-Context
  module analysis without adopting the window, reproduces the defect exactly. The
  core-anchored option was the one that would have made this impossible, and it
  was declined.
* *Nothing asserts the window.* No case fails if the save/clear/restore is
  removed and a builtin is never used after an import - the 143 detect it today
  only because the corpus happens to use `print` after importing. That is
  ordinary coverage, not a guard.
* *The determinism sweep is a floor, not a proof.* Two samples per case found two
  unstable cases; `t1122` needed six runs before its LLVM output varied, so a case
  with same-named ARC-owning locals that stayed stable across two samples would
  have been missed. The fix removes the mechanism rather than the two instances,
  so this bounds what was *measured*, not what was repaired.
* *The tie-break assumes `ValueId` is deterministic.* It is, because lowering
  walks the AST in source order and hands slots out as it goes. Nothing states
  that as a contract, and a future lowering that allocated slots from a
  pointer-ordered container would reintroduce the defect one level down.
* *A builtin is still injected into a real scope's name table.* Option 3 was
  declined, so a program's global scope still acquires names nothing declared.
  It is now always the program's own scope rather than an imported module's,
  which is the difference this phase was for, but `lookupSymbol` and
  `hook_buchar_resolve_dim_type`'s global fallback can still see a builtin as
  though it were declared there.
* *`--deep` remains opt-in.* The gate is restored, not made automatic; a suite run
  without `--deep` would not have caught either defect and still would not.
