<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-3 - derive: the Symbolic VM replays a compile-time recipe (steps 4-9)

**Commit:** `63ed0a2d` (2026-08-09)

Completes BUCHAR/3-3 **in-module**. A `derive` is now executed by the Symbolic VM:
its outputs bind to `expr` declarations and no `derive` node, group node or `@`
node reaches BIR. Cross-module export was split out to **3-6** after measurement.

**The mechanism.** `runDerive` is a fourth vertex of the existing
`termFromAst` / `evaluateToTerm` / `inlineDeclaration` triangle. It opens a frame —
an `Env` whose `subst` starts as formal→argument term — folds the body's `expr`
bindings so each sees every earlier one, and exports the terms the `->` list names:
one term for a single output, a `TermKind::Listing` for several. Repetition is
re-entrancy, not iteration, so a `derive` may call a `derive` and each binding site
replays the recipe with its own arguments. No new semantic pass, so no
`buchar_sem.json` / `buchar_control_panel.cpp` hand-sync; and no synthesised names,
so `tempSerial` is untouched and there is no allocation order to keep in step (P6).

DG-5-J(J2) predicted the multi-output result would need no new `VMResult`
alternative, and it did not: `AlgebraicResult` carrying a `Listing` is the whole
representation.

**The headline result.** Two Legendre conventions from one recipe, selected at
compile time by symbol identity with no enum machinery — at `Stage::Untyped` there
are no types, so `convention == dual_minus_source` compares two `Sym` terms by
`canonicalKey` (t587: `6`, `-6`). The three-output group binding splices three
`expr` declarations with *differing* formal lists (t588: `6 3 9 12 6`).

**Three silent-wrong-answer traps, each found by running the code rather than
reading it.** All three are the same shape — the walk evaluating something whose
bindings do not exist yet — and each is now a `continue` in the field loop with its
reasoning recorded at the site:

1. *A `derive` body.* `isUnboundFormal` reads `env.enclosingDecl`'s FORMALS to
   decide whether to defer, and inside a body the enclosing declaration is the
   `expr` binding, whose FORMALS is null. So `@d[wrt = x](U)` did **not** defer: it
   differentiated the symbol `U` by the symbol `x`, folded to 0, and rewrote the
   body to `0.` permanently. Fixed by `bindsFormals` — the identical hazard
   `@table`/`@sum`/`@product` already skip their bodies for.
2. *An `@select` condition over an unbound formal.* Decided eagerly, it answered
   "false" and baked the wrong branch into the declaration. Fixed by deferring on
   `collectSymbols`, the treatment `@d[wrt=v]` and `@solve[wrt=v]` already use.
3. *A group's right-hand side.* Reached by the child walk first, a multi-output
   recipe went through the single-output path and reported "needs a group binding"
   *while already being one*. Fixed by `ownsItsCall`.

**The use-after-free, avoided by design rather than luck.** `buildScopeTree`
registers each group target's `SymbolicDecl::declNode` as the node *inside* the
group, bodies are read lazily through it, and the AST kernel has no `takeField` — so
targets can only be copied out, and overwriting the group's field frees the
originals. `expandExpressionGroup` therefore repoints the scope entries at the
copies before the group dies (t588's `twice` covers it). The mirror case — a target
referenced *above* its group, whose BODY is still null — runs the recipe on demand
and memoises on the call node, so the later expansion reuses that exact answer.

**The placeholder trap is a diagnostic, not a zero.** `differentiate` returns 0 for
every symbol but the variable, so passing placeholder symbols instead of the model
expression would silently zero every output. The no-dead-formal half of the
coverage rule catches it and names the repair (t590).

**Two corrections to the specification, both from measurement.** The rule "a subset
of the derive's formals, in order" is *inapplicable* — a target's formals are the
free symbols of the model, not of the recipe — so what ships is agreement between a
target's formals and its own term, in both directions. And `runDerive` stayed in
`symbolic_pass.cpp` rather than a new translation unit: splitting it would have
published `Env`, `VM`, `DeclScope`, `DeriveDecl` and `termFromAst` in a header to
let a sibling reach them, raising coupling to lower a line count.

**`@select`, and why it is not `@if`.** Operator names are ordinary identifiers and
`if`/`else`/`for`/`while`/`match` are keyword terminals — the constraint that made
integration `@integrate`. N-way, odd operand count means the last is the default,
and only the taken branch is converted so an untaken one may hold a listing.
Conditions are *decided*, never represented: `TermKind` has no boolean, and
`termFromAst` refuses `==` outside `@solve`'s operand, so `@select` reads its own
conditions — the third instance of that pattern after `equationFromAst` and
`readRewriteRule`.

**Cross-module measured, then rescheduled.** A module exporting a plain `expr` and
an importer calling it compiled clean, exited 0 and printed nothing — the statement
vanished from the IR. Pre-existing, and invisible because no active case exports an
`expr`. Three of the four links are closed here (`materialize_expression_type` at
export, a `prebuilt` type on `inject_export`, `TypeKind::Expression` in the
callability allowlist, and dimension inference accepting `sym->declNode` directly),
turning the silent no-op into a positioned diagnostic. The fourth is architectural —
the importer never runs `resolve_types` over a retained module AST — and is now
**3-6** with gate DG-3-AB.

**A third diagnostic `cut`.** `let` inside a derive body was rejected by the grammar
but reported as "Expected `<stmt>`, got `'::'`" four lines below, because `<top_decl>`
fell through to its `<stmt>` alternative. A `cut` after `'derive'` makes it
"Expected `<derive_body>`, got `'let'`" at the `let`. Caught while reviewing a
golden before accepting it.

**Still open:** DG-3-AA — whether a `derive` may take an unapplied function
parameter. 3-3 ships the applied form, so a model parameter is passed as the model
*expression*; the placeholder spelling is a diagnostic rather than a capability.

**Files changed:** `languages/buchar/grammar/modules/buchar_declarations.bgsyn`,
`languages/buchar/sem/src/symbolic_pass.cpp`,
`languages/buchar/sem/src/symbolic_ops.cpp`,
`languages/buchar/sem/src/module_resolution_pass.cpp`,
`languages/buchar/sem/src/json_hooks.cpp`, plus docs and the 8 new cases.

**Generated files regenerated:** `bucle gen` + `submit --what all` for buchar
(61 indexed files); dev and stable both rebuilt.

**Validated:** BUCHAR compile 574/574 (566 + t586–t593), frontend 2/2. Controls
PASCALLI 91/91, BUBAS 15/15 + 15/15. Idempotence OK (61 files match stable). Doc
validator OK, `git diff --check` clean.

**Remaining risk:** t592 quotes `id=2090`, so it joins the goldens sensitive to
terminal renumbering. A group binding inside a `derive` body parses but is refused
by `runDerive` with a positioned message rather than folded — the grammar admits it
deliberately (one recipe destructuring another) and the fold is unbuilt.
