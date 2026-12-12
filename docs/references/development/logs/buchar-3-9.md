<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-9 - a module using another module's `derive`, and honest file identity in diagnostics

**Commit:** `5773f978` (2026-08-11)

Completes the cross-module recipe story 3-6 opened. A module may now use a module
it imports, so a library of recipes can be layered: `base` exports `Grad`, `mid`
imports `base` and binds it, the program imports `mid` (t606).

## The missing parent scope

3-6B built the imports scope for the **program** only.
`SymbolicEliminatePass::runOnRetainedModule` gave a module's outer scope no parent
at all, so a module saw none of its own imports: the call stood unrewritten into
ordinary semantics and the first pass to look at it reported something unrelated
about one of the recipe's formals — a storage complaint about `v`, for a call that
should never have survived.

The ASTs were never the problem. `resolve_module` recurses depth-first, so every
dependency is parsed, analysed and retained before its importer. Only the scope
was missing.

## The import edges, re-read rather than recorded

`retainedModuleAsts` is a flat vector: it records which modules exist, not which
imported which. Binding all of it would resolve a name the root never imported —
which **compiles**, and is therefore worse than the failure it replaces (t607 is
that case, and it is an expected-error case for exactly that reason).

Two ways to recover the edges were weighed at a decision gate. They are now
re-read from each root's own `uses` chain at the moment the scope is built, rather
than recorded as a field on the core `sem::Context`. A Context field would make
every language carry state only BUCHAR reads, would cost both parity mechanisms
(P2 save *and* restore plus a `preserveContextFields` entry) on pain of vanishing
in dynamic mode alone, and would need a second parallel field once BUCHAR/3-10
adds `import <mod> as <alias>`. `buildImportsScope` now takes the root it builds
for, program or module, and one function serves both callers.

The reader carries the **declaration node**, not a bare name, so 3-10 reads its
alias off the node it already has. Its former sibling `recordImportSites` is gone,
folded in.

An index trap is documented at the lookup: `unitInitNames` is pushed before
`retainedModuleAsts`, so while a module is being analysed the name vector runs one
entry ahead. Bounding by the AST vector is what makes that window safe, and it is
also what correctly stops a module from finding itself.

## Diagnostics: the workaround removed rather than extended

3-6B could not print a module position. Every caret rendered against the importing
translation unit, so a module line number appeared under the importer's filename;
the t315 convention worked around it by reporting at the `import` and naming the
module in the message text.

The infrastructure to do it properly was already there — `SourceLocation` carries
`fileId`, `SourceStack` has `fileNameById`/`lineTextAt` over cached lines — and
what was missing was **id-space scope, not a map**: `nextFileId_` restarted at 1
in each `SourceStack`, and a fresh lexer is built per imported module, so
`main.bu` was fileId 1 *and* `base.bu` was fileId 1, in two spaces that both died
with their parser.

`bucle::lex::SourceFileRegistry` now owns one id space and one line cache for the
whole run, outliving the parser that filled it, and the single diagnostic printer
resolves `d.loc.fileId` instead of hardcoding the primary input. `fileId == 0`
still falls back to it, so every synthesised location behaves as before.

The workaround then had nothing left to do: `VM::error` is one line,
`validate_module_structure` is unconditionally positioned, and the export
diagnostics point at the offending declaration in the module's own file. t315
moved from `main.bu:1:1` to `store.bu:4:5`; t605 from the importer's `import` line
to `recipes.bu:4:15`. t608 locks the behaviour in against an importer that opens
with a comment — the case the 1:1 fallback used to get wrong.

This is a prerequisite of `BUCLE/DEBUGINFO`, not that phase: no `bir::Instr::dbg`,
no `!dbg`/CodeView/DWARF. Its specification records the boundary.

## One parity break, found by measurement

Sharing the id space made the **grammar file** consume id 1 in dynamic mode, where
a `.bgsyn` is read, shifting the real source to id 2. Token dumps print `fileId`,
so all 15 BUBAS frontend cases failed on hardcoded/dynamic divergence.

A grammar is not program source: it never appears in a program diagnostic, so it
needs no shared identity. `SourceStack::useIsolatedFileIds` gives it a private
space and `SyntaxParser` asks for one. The BUCHAR and PASCALLI frontend suites
print tokens too and were at the same risk; both were run.

## Files changed

- `include/bucle/compiler/frontend/lexer/lexer_source_stack.hpp`,
  `src/compiler/frontend/lexer/lexer_source_stack.cpp` — `SourceFileRegistry`;
  `SourceStack` delegates its id/path/line maps to it, with `useIsolatedFileIds`
  for non-source input.
- `include/bucle/compiler/frontend/lexer/lexer_engine.hpp`,
  `src/compiler/frontend/lexer/lexer_engine.cpp` — `useIsolatedFileIds`
  passthrough.
- `src/compiler/frontend/syntax/syntax_parser.cpp` — grammar lexing isolated.
- `src/cli/cmd/compile_engine.cpp` — the diagnostic printer resolves
  `d.loc.fileId` to a path and a source line, falling back to the primary input.
- `languages/buchar/sem/src/symbolic_pass.cpp` — `buildImportsScope` takes its
  root and reads that root's own imports; `importDecls`/`retainedModuleAst`;
  `runOnRetainedModule` parents on the imports scope; `VM::error` reduced to an
  honest location; `importSiteOf`, `recordImportSites`, `retainedModuleNameOf`
  and `subtreeContains` removed.
- `languages/buchar/sem/src/module_resolution_pass.cpp` — `collect_uses_decls`
  replaces `collect_uses_names`; `resolve_module` positions not-found, parse
  failure and cycles at the `import` responsible; `validate_module_structure`
  loses its `positioned` parameter; export diagnostics position on the
  declaration.
- `tests/buchar/cases/compile/` — t606, t607, t608 added; t315 and t605 goldens
  updated to the file and line they now name.
- `docs/todo.md` (3-9 closed, 3-10 queued),
  `docs/references/phases/buchar-3-10.md` (new),
  `docs/references/phases/bucle-debuginfo.md` (scope boundary recorded).

## Generated files regenerated

- `docs/references/development/phase_index.md`. No `bucle gen` product affected.

## Validated

- Dev release preset build — clean, no warnings.
- `buchar compile --strategy parity` — **589 passed, 0 failed**.
- `buchar frontend --strategy parity` — **2 passed, 0 failed**.
- `pascalli compile --strategy parity` — **91 passed, 0 failed**.
- `pascalli frontend --strategy parity` — **35 passed, 0 failed**.
- `bubas compile --strategy parity` — **15 passed, 0 failed**.
- `bubas frontend --strategy parity` — **15 passed, 0 failed** (0/15 before the
  grammar id-space fix; that failure is recorded above).
- `python tests/docs/validate_agent_docs.py` — OK.

## Remaining risk

- **A pre-existing mode divergence was uncovered, not introduced.** When a bridge
  pass records errors, hardcoded compilation continues into the later passes and
  dynamic does not, so a module whose structure fails validation yields a
  follow-on "not callable" error in one mode only. It is reachable only by *using*
  a member of such a module, which no case did before. t608 is deliberately kept
  clear of it. Queued as `BUCLE/PASS-ABORT-PARITY` with its own gate on which
  behavior is correct; nothing covers the divergence until that phase runs.
- The file registry is process-wide mutable state. One compile per process is the
  only regime the harness exercises, so cross-compile id reuse is untested by
  construction; correctness rests on monotonic allocation rather than on a reset.
- Restricting a root's imports scope to its own direct imports is a visibility
  narrowing. It is unobservable in the current suite and covered only by t607.
