<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-6B - cross-module `derive` (Stage B of two, part 3 of 3)

**Commit:** `42ae3e01` (2026-08-11)

Completes BUCHAR/3-6. A module may export a `derive`, and an importer replays it
at its own binding sites. With Stage A's `expr`, cross-module symbolic
declarations now work in both modes.

## The imports scope

`buildImportsScope` builds a `DeclScope` tree per retained module AST and binds
every exported (non-`_`-prefixed) `derive` and `expr` name into one scope that
sits **above** the program's outer scope. Shadowing then needs no rule of its own:
`lookupDerive` and `lookupSymbolic` walk the parent chain and stop at the
innermost binding, so a local declaration hides an imported one exactly as one
local scope hides another (t604).

Each module keeps its **own** tree rather than having its declarations copied into
the importer's, because `DeriveDecl::scope` records where a declaration was
written and its body is resolved there. That is what stops an importer's names
from capturing a module body's free symbols — a recipe means what it meant where
it was written, across a boundary as within one file. The structures 3-3 built
already anticipated this; nothing in them had to change.

Names are flat and unqualified, matching `inject_export`, so no qualification
syntax had to be invented. A name two modules both export keeps the first, which
is `bindName`'s rule for two declarations in one scope.

## Three defects found by measurement

1. **A module could not carry a `derive` at all.** `is_module_level_declaration`
   omitted `DeriveDeclASTNode`, so a recipe fell to the bare-statement fallback and
   the module was rejected with "statements are not allowed at the top level".
2. **A module root introduces a scope.** A module AST is a `ProgramASTNode`, so its
   top-level declarations bind in the scope the ROOT opens, not in the one handed
   to `buildScopeTree`. Harvesting from the wrong scope found nothing and every
   imported recipe stayed "not callable".
3. **Stage A's fact passes rejected recipes.** A retained module keeps the `@`
   operators inside its recipe bodies — deliberately, so the VM can replay them
   with formals bound — and the semantic passes flag any surviving `@` as
   "internal error: symbolic operator survived the Symbolic VM stage". The guard is
   right for a program, where `sweepDeriveDecls` removes every recipe before
   semantics, and wrong for a module where recipes are retained on purpose.

## Diagnostics: the t315 convention, now enforced at the VM

A node in a retained module AST carries the MODULE's position, while
`SemDiagnostic` has no path and the printer renders every caret against the
importing file. Emitting such a location raw printed a **module** line number
under the **importer's** filename — measured, with the caret landing on a blank
line. `VM::error` now detects a retained node, names the module in the message,
and reports at the `import` declaration that brought it in.

Reporting *unpositioned* was the first attempt and was wrong: an empty
`SourceLocation` renders at 1:1, which is the `import` only when the file happens
to open with one. t605 has a header comment, so the caret landed under prose.
`recordImportSites` maps each module to its `UsesDeclarationASTNode`, so the
diagnostic points at the import that is actually responsible. A module pulled in
transitively has no import statement in the program and keeps the 1:1 fallback.

Resolving `fileId` so a module position could be printed honestly stays with the
open `BUCLE/DEBUGINFO` gate.

## The read-only discipline

Audited rather than assumed. `sweepDeriveDecls` has one call site and it takes the
program root; `runOnRetainedModule` does not sweep. The rewrite walks the program
root alone, and imported recipes are reached only through `decl.body()` and
`runDerive`, which read. t603 is the indirect cover the specification asked for:
one recipe replayed at two binding sites over one shared AST, both answers
correct, so neither replay wrote to it.

## Files changed

- `languages/buchar/sem/src/symbolic_pass.cpp` — `buildImportsScope`, the
  `imports` parent for the program scope, and `VM::error`'s t315 arm with
  `retainedModuleNameOf`/`subtreeContains`.
- `languages/buchar/sem/src/module_resolution_pass.cpp` — `DeriveDeclASTNode`
  admitted as a module-level declaration; the fact-populating run discards its own
  diagnostics.
- `tests/buchar/cases/compile/` — t603, t604, t605 added.
- `docs/done.md`, `docs/todo.md` (3-6 closed).

## Generated files regenerated

- `docs/references/development/phase_index.md`. No `bucle gen` product affected.

## Validated

- Dev release preset build — clean.
- `buchar compile --strategy parity` — **581 passed, 0 failed**, both modes
  (578 after Stage A, plus t603-t605).
- `pascalli compile` 91, `bubas compile` 15, `buchar frontend` 2 — all parity,
  all passing.
- All three goldens written through `test.py update`, so each is parity-gated.

## Remaining risk

**Module diagnostics are discarded during the fact-populating run.** Necessary —
a retained module legitimately keeps `@` in recipe bodies, which those passes
flag as an internal error — and it restores the pre-3-6 reporting behaviour, since
a module was not analysed at the importer at all before. But a genuine
module-internal semantic error now surfaces only when that module is compiled on
its own. Errors raised while *replaying* a recipe are unaffected and reported
under t315.

**A module cannot yet use another module's `derive`.** `analyse_retained_module`
builds no imports scope for the module it analyses, so recipes compose only at the
program. Not exercised by any case; the natural home is a follow-up.

**`retainedModuleNameOf` couples two vectors by index.** `retainedModuleAsts` and
`unitInitNames` are filled together, once per module, by `resolve_module`, so they
are parallel — but nothing enforces it, and a future push to one alone would
misname a module in a diagnostic.
