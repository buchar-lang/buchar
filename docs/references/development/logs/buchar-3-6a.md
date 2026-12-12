<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-6A - cross-module `expr` works (Stage A of two, part 2 of 3)

**Commit:** `22bdf4d7` (2026-08-11)

A module exporting a plain `expr` and an importer calling it now works, in both
modes. Before this, the statement vanished from the emitted IR: the program
compiled clean, exited 0 and printed nothing. Stage B (cross-module `derive`)
remains open in `docs/todo.md`.

## The mechanism (DG-3-AB option b)

`analyse_retained_module` in `module_resolution_pass.cpp` runs the resolution
passes over each imported module's AST **directly against the importer's
Context** — not through a `PassManager`, which owns its own. That puts
`resolvedSymbol`, `resolvedType` and `constValue` where both consumers already
look, with no merge step and no second `Type*` for one meaning.

**The once-guard turned out to cost nothing.** DG-3-AB recorded a guard as the
whole price of option (b), because `resolve_types` mutates what it analyses and a
second run double-applies unit conversion. `resolve_module` already memoises on
`resolved`, so a module imported twice is processed once. The hazard is real; the
machinery for it was already there.

## Three defects closed, each measured rather than assumed

1. **Semantics never analysed an imported body.** All three maps were empty for a
   retained module AST — total, not partial: a body of pure literals failed
   identically to one with identifiers.
2. **Lowering repeated the silent no-op one layer down.** With semantics fixed,
   the program still compiled clean and printed nothing:
   `lower_symbolic_call` located the declaration by reverse-scanning
   `resolvedSymbol`, which holds no entry for an injected symbol, and returned
   without emitting a value. It never received the direct `sym->declNode` case 3-3
   added on the semantic side.
3. **A latent BUCLE core defect, dynamic-mode only.** The bridge pre-pass runs
   language passes in a Context that `configureForLanguage` had reset to the
   *default* literal type names — `integer`/`real`, PASCALLI's spellings — so the
   module's literals were typed `integer` and the importer reported
   `cannot initialize 'int' from 'integer'`. Twelve module cases failed in dynamic
   mode and none in hardcoded. Fixed by giving the pre-pass the same name policy
   the main pass gets. It would have bitten any bridge pass that typed a literal.

Plus the P1/P2 transfer the phase predicted: `resolvedType` and `resolvedSymbol`
now cross the dynamic-mode boundary in `execution.cpp` and survive the interpreter
reset, without which cross-module `expr` would have been hardcoded-only.

## The gate that had to be answered mid-phase

An exported `expr` carrying an `@` operator must be folded exactly as the
in-module spelling is, or one declaration would mean two things either side of the
boundary. But `SymbolicEliminatePass::run` ends with `sweepDeriveDecls`, which
deletes every `DeriveDeclASTNode` — correct for a program being lowered, fatal for
a module whose recipes are meant to be imported. Resolved by adding
`runOnRetainedModule`: the same rewrite without the sweep. Recipe bodies were
already safe either way, since `rewrite` declines under a `DeriveDeclASTNode`.

## The diagnostic

`cannot determine the dimension ... its body uses an operator that carries no
dimension` reported one cause for three conditions and predates 1-6's extension of
inference to dimensionless arithmetic, so it fired on programs with no units at
all. It now reports a **type**, and separates a body nobody analysed from one with
no compile-time type rule.

## Files changed

- `languages/buchar/sem/src/module_resolution_pass.cpp` — `analyse_retained_module`
  and its call site.
- `languages/buchar/sem/src/symbolic_pass.cpp` and
  `.../symbolic/symbolic_pass.hpp` — `runOnRetainedModule`.
- `languages/buchar/lowering/src/lower_ops.cpp` — direct `sym->declNode` case.
- `languages/buchar/sem/src/json_hooks.cpp` — diagnostic split plus
  `buchar_symbolic_body_is_analysed`.
- `src/compiler/sem/execution.cpp` — pre-pass name policy; the two-map transfer.
- `src/compiler/sem/interpreter.cpp` — the two maps across the reset (P2).
- `tests/buchar/cases/compile/` — t601, t602 added; t518's golden updated.
- `docs/done.md`, `docs/todo.md`.

## Generated files regenerated

- `docs/references/development/phase_index.md`. No `bucle gen` product affected:
  handwritten semantic, lowering and core source only.

## Validated

- Dev release preset build — clean.
- `buchar compile --strategy parity` — **578 passed, 0 failed**, both modes
  (576 before, plus t601 and t602).
- `pascalli compile --strategy parity` 91, `bubas compile --strategy parity` 15,
  `buchar frontend --strategy parity` 2 — all passing. Run because this phase
  changes BUCLE core, not only BUCHAR.
- Both goldens written through `test.py update`, so each is parity-gated.

## Remaining risk

`t602`'s first draft was **invalid BUCHAR** and the mistake was instructive: an
`@d[wrt = <formal>]` inside an `expr` called directly is deferred by the
silent-zero guard and cannot be typed — and it fails *identically* in-module. Read
positively that is the parity property Stage A needed; but it means the imported-`@`
path is covered only for the eliminable form (`@d[x]`), not the deferred one.

The read-only discipline over retained ASTs is now weaker than the spec assumed:
elimination **mutates** the module AST. It is exactly-once and happens before any
importer reads it, so the invariant holds, but it is enforced by `resolve_module`'s
memo rather than by anything local to the analysis. Stage B's two-importer case is
the nearest cover.
