<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2R - statement splicing; `@compile` closed by measurement

**Commit:** `01bf469b` (2026-08-07)

The phase was specified as `@compile[...]`, an operator materialising a symbolic
expression into declarations of temporaries plus a final value. It ships as the
splicing machinery and the deliverable that needed it; the operator was not
built, because the measurement that resolved its gate removed its motivation.

**DG-3-J(a), resolved by running it.** The phase entry asked whether the
common-subexpression half is cheaper as a back-end pass pipeline. It is, and by
a wide margin. Using the entry's own example,
`sin(x)*cos(x) + sin(x)*cos(x)*sin(x)*cos(x)`:

| Configuration | `sin`/`cos` calls |
| --- | --- |
| Today, `-O0` through `-O3` | 6 |
| Unannotated + `opt -passes='default<O2>'` | 6 |
| Purity-annotated + `opt -passes=early-cse` | **2** |
| Hand-written `let _t1 := ...` expansion, today | **2** |

`early-cse` alone reproduces what `@compile` would have emitted, and does it for
every BUCLE language at once. The purity attributes are the load-bearing half:
without them a full `default<O2>` changes nothing, because a call with unknown
side effects may not be merged. The phase entry's premise that BUCHAR runs no
middle-end pipeline was confirmed — `OptLevel` reaches only
`llvm::CodeGenOptLevel` on the TargetMachine. That work is now `BUCLE/OPT-1`.

**The other motivations, weighed separately.** *Readability* — the commented
expansion as an artefact a numerical programmer inspects — was considered and
dropped: a back-end pass that optimises silently is acceptable, so inspectable
generated code is not a deliverable. *Kahan summation and statement-level
numeric techniques* survive, and are why the splice machinery was built rather
than skipped, but no rewriting rule for them is specified yet, so they do not
justify an operator. `@compile` is therefore absent from the operator table, and
`operationCount` stays where it was, owning the rewriter's cost model only.

**What shipped: the inherited deliverable.** 3-2V(c) admitted only a variable or
a numeric literal as the argument of a listing-valued `expr` call, because
`inlineDeclaration` substitutes *terms* — a formal occurring n times would
reproduce its argument n times, while the scalar path substitutes a value
lowered exactly once. The restriction lived in one predicate for this phase to
replace, and it is replaced. `F(bump())` now compiles, and `bump()` still runs
exactly once: the argument is bound to a synthesised `let _t1 := bump();`
spliced in front of the declaration, so what the elements repeat is a *read*.
t581 asserts the call count, not merely the values, which is what makes a
regression to term duplication loud rather than silent.

**Two statement-list spellings, not one.** The phase entry said to thread the
nearest enclosing `StmtItemASTNode`. That is half the structure: a `def` body is
`StmtItemASTNode { STMT, NEXT }`, but the program's own top-level chain is
`SequenceItemASTNode { ITEM, NEXT }` — and the case the deliverable needed
stands at top level, so the spelling the entry named is the one it does *not*
use. Both are handled. The discriminator was already computed in the walk for
the `@` placement rule, and is now computed once and shared.

**No `Rewrite::ReplaceAndPrepend`.** The entry called for a fourth
`RewriteOutcome` action. Without `@compile` no evaluator produces one, and
`-Wswitch` is off, so the value would have been dead and silently unhandled
rather than caught. The substance — `StatementSite`, `splicePending`, and
`WalkContext::site` — is built and is what a future `@compile` would use; the
dead enum case is not.

**A relocated subtree is copied, and that is a kernel limitation worth naming.**
The AST kernel has no `takeField`: `setField` frees the child it replaces and
`getField` yields a raw pointer the field still owns, so a subtree cannot be
detached and kept alive. Moving one would need a new descriptor in
`ast_kernel.hpp` and in every generated node — core plus generator plus a
regeneration of all three languages. `cloneSubtree` does the job locally
instead, and is sound only because splicing is restricted to `Stage::Untyped`,
before `build_scopes`, where a node carries no scope, symbol or type fact that a
copy could duplicate or strand. That restriction is enforced, not assumed.

**Determinism and collisions.** Temporaries are `_t1`, `_t2`, ... from a counter
consumed in walk order; the walk is identical in both compilation modes, so the
names are byte-identical under dynamic and hardcoded lowering (P6) with nothing
extra to keep in step. A collision with a user name is a positioned diagnostic
rather than a silent rename, since a generated declaration a programmer can read
is worth more than one that always succeeds.

**One regression caught in self-review before it shipped.** The first cut called
the new hoist whenever the callee was symbolic, which would have let a
*scalar*-bodied `expr` with a computed argument fall through to `termFromAst` —
producing a diagnostic about the inside of an argument, exactly the wrong story
the original code was shaped to avoid. Such a call now declines silently as it
always did; only a listing-valued body is rewritten.

**Files changed**

- `languages/buchar/sem/src/symbolic_pass.cpp` — `cloneSubtree`,
  `bindingExists`, `VM::tempSerial`, `StatementSite`, `WalkContext::site`,
  `splicePending`, `argumentIsRepeatable` / `computedArguments` /
  `hoistCallArguments` replacing `callArgumentsAreHoistFree`, and the
  statement-slot wiring in `rewrite`
- `tests/buchar/cases/compile/t581_listing_call_argument_hoisted/` — new
- `tests/buchar/cases/compile/t582_listing_call_argument_hoisted_in_def/` — new
- `tests/buchar/cases/compile/t559_listing_materialise_refusals/` — case 3
  removed (it is no longer a refusal); golden updated
- `docs/references/phases/buchar-3-2.md` — 3-2R section and header entry
  removed; splice machinery and the copy-not-move rule added as standing
  constraints
- `docs/languages/buchar/design_visions_and_plans.md` — DG-3-J option analysis
- `docs/todo.md` — 3-2R removed from the 3-2 queue entry, DG-3-J row dropped,
  `BUCLE/OPT-1` added with its own gate
- `docs/done.md` — this entry

**Generated files regenerated** — none. Sem-only: no grammar, AST, JSON,
lowering op, manifest record or new translation unit, so no `bucle gen` /
`submit` and no reconfigure. P3/LA5 do not apply.

**Validated**

- `cmake --build --preset "build-clang-cl-release-(buchar/dev)"` — clean, no
  warnings
- BUCHAR compile, `--strategy parity` — **556 passed, 0 failed** (baseline 554,
  plus t581 and t582)
- BUCHAR frontend, parity — 2 passed, 0 failed
- PASCALLI compile, parity — 91 passed, 0 failed
- BUBAS compile, parity — 15 passed, 0 failed; BUBAS frontend — 15 passed, 0
  failed
- Goldens written through `test.py update ... --write-missing` (t581, t582) and
  `--force` (t559), all parity-gated
- `python tests/docs/validate_agent_docs.py` — green

**Remaining risk**

`splicePending` copies the statement *and the remainder of its statement list*
into the new links, because neither can be detached. It is drained once, at the
end of the link's own `rewrite`, so both have already been walked and the copy
carries their finished form — but it does mean `VM::scopeOf` and
`VM::shapeChecked` retain keys to freed nodes for the copied region. Harmless as
built: the region is never revisited in that pass, and `symbolic-render` runs on
a fresh `VM`. It would stop being harmless if a future change made the walk
revisit a spliced region, and the cost is O(remaining statements) per splice.

`BUCLE/OPT-1` is now the only route to the CSE win, and it is unscheduled.
Should it stall, BUCHAR keeps emitting redundant transcendental calls that the
phase entry expected `@compile` to remove — accepted deliberately, since the
alternative was a BUCHAR-only frontend duplicate of a three-language back-end
fix.
