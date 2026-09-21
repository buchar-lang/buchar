<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-4 - a directly compiled `module` file is structure-validated (SIGSEGV fix)

**Commit:** `0c80eef2` (2026-07-30)

`module v;` followed by any top-level statement crashed the compiler. It now
produces the positioned diagnostic that the same file already got when it was
reached through an `import`.

**The recorded diagnosis was wrong on three of its four findings, and the
investigation is worth keeping** because the misleading evidence came from the
tooling, not the input. The report concluded a frontend/grammar defect: "parse
succeeded but no AST root was produced", null root, BGSYN stack-discipline
suspect, dynamic-vs-hardcoded parity defect. None of that holds:

- **The parse is fine.** `bucle parse --print-ast` emits a complete, correct
  `ProgramASTNode` for the crashing input. There is no null root and no grammar
  hole.
- **The "no AST root" note is what `--syntax-check` does.** It disables AST
  construction. Run against the *valid* control program `print("hi");` — no
  `module` line, compiles fine — it prints the identical note and exits 4.
- **It looked mode-dependent because of an unrelated CLI asymmetry.**
  `compile_engine.cpp` calls `setSyntaxCheck` only in the dynamic branch; the
  hardcoded branch ignores the flag. So one mode skipped the AST and hit the
  existing null-root guard while the other built a real AST and hit the real
  bug. **Not a parity defect** — both modes SIGSEGV identically without the flag.
- **Not a frontend defect.** `module v; print(nope_undeclared);` reports
  `unknown identifier` and exits 5, so semantics runs to completion.

**Root cause, two halves.** `impl_buchar_lower_program` diverts a module-first
program to `lower_module_program`, which deliberately creates no `main` (a module
is import-only) and so never positions the builder — `C.B.F` and `C.B.BB` stay
null for the whole walk. Its dispatch chain ended in a bare
`else { lower_item(C, item); }`, correct for `def` (creates its own function) and
for `type`/`dim`/`import` (emit nothing), fatal for a statement:
`Builder::emit` does `BB->insts.push_back(...)` on a null `BB`.

Lowering only ever saw the statement because of the second half.
`validate_module_structure` — which has rejected top-level statements in a module
file, with the exact wanted message, since 2026-06-07 — had a single call site
inside `resolve_module`, the path taken when a module is loaded **on behalf of an
importer**. The root file's own module shape was never checked, and
`ModuleResolutionPass::run` returned early on `moduleNames.empty()` before it
could be. One file, two outcomes: imported → diagnostic; compiled directly →
SIGSEGV.

**Fix.** `ModuleResolutionPass::run` now validates the root file when its first
`DECLS` item is a `ModuleDeclarationASTNode`, before the no-imports early return.
The **declared** name is passed as the module name so the name-match check stays
vacuous by construction: direct compilation has no importer whose spelling the
file must match, and widening that into a filename check would be a separate
behaviour change.

No decision gate was opened: the language had already decided (contract: a module
file is import-only), the rule and its wording already existed, and applying an
existing rule to a path that was skipping it is mechanical.

**Follow-up (same day): the caret points at the offending statement.** The first
cut inherited `validate_module_structure`'s default-constructed
`SourceLocation{}`, so every module-structure error rendered at `1:1` — on the
`module` line rather than on the statement being rejected. The diagnostics are
now positioned:

```text
main.bu:3:1: error: module 'v': statements are not allowed at the top level of
a module outside 'initialization:'/'finalization:' blocks
print("hi");
^
```

Each offending statement gets its own positioned error, and the column tracks
indentation. Two details made this less trivial than it looks:

- **A statement's own token is an interior one** — a `CallASTNode` carries its
  `(`, an assignment its `=` — so anchoring on the item node would have pointed
  mid-line (`print` → column 6). `earliest_location` takes the minimum position
  over the subtree via the generic `BaseASTNode::traverse` visitor, landing on
  the leftmost token. Generic, so it needs no per-statement-type knowledge.
- **Positioning is legal only for the root file.** `SemDiagnostic` has no path
  field, and the compile engine renders the caret by indexing the *primary
  input's* source lines with `loc.line`. An imported module's line numbers would
  therefore print a line from the wrong file. `validate_module_structure` took a
  `positioned` parameter: true from `run` (the AST *is* the primary input), false
  from `resolve_module`, where the existing 1:1 correctly lands on the `import`
  that pulled the module in. Every pre-existing imported-module golden (t315 and
  the t316-t333 family) is byte-unchanged, which is the check that this split
  holds.

**Backstop.** `lower_module_program`'s `else` became an allowlist mirroring sem's
`is_module_level_declaration`; anything else sets a positioned `lowerError`
instead of emitting into a null block. Unreachable in a well-formed compile — its
purpose is that a future gap in the sem gate surfaces as a lowering error rather
than a crash. The two lists must be widened in lockstep, which is documented at
both ends. A null-`BB` guard was rejected as the mechanism: `BB` is legitimately
null for *every* item in this walk (`def` saves and restores it), so the check
cannot distinguish safe items from dangerous ones.

The report's part 1 (a null-root guard on the hardcoded compile path) was **not**
implemented: it guards a condition that does not occur and would not have
prevented this crash. Its part 3 (hunt the BGSYN stack-discipline bug) was
dropped — there is no such bug.

- **Files changed** — `languages/buchar/sem/src/module_resolution_pass.cpp`,
  `languages/buchar/lowering/src/lower_ops.cpp`; new test
  `tests/buchar/sem/t506_module_toplevel_stmt_error`; `todo.md`, `done.md`.
- **Generated files regenerated** — none, and none required. No grammar, lexer,
  AST, semantic-JSON or lowering-JSON change; no new pass and no new op, so no
  `bucle gen` / `submit`.
- **Validated** — dev + stable presets build clean. BUCHAR 487/487, no skips,
  zero pre-existing golden churn (t506's own golden moved once, when the caret
  was positioned). PASCALLI sem, BUBAS frontend + compile, and
  `check_regen_idempotence.py` all green. Dynamic == hardcoded on the repro
  (identical diagnostic, rc=5). Non-regression checked by hand for a plain
  program, and for a directly compiled module exercising the whole allowlist
  (`import`, `basedim`, `dim`, `type … = record`, `let`, `var`, `def`) — BIR
  contains the lowered `def`, the imported stub, and `<module>_init`.
- **Remaining risk** — both carried forward as `todo.md` entries rather than
  left implicit here:
  - **BUCHAR/1-5** — `validate_module_structure` also populates
    `unitInitSet`/`unitFinalSet`, which now happens for a directly compiled
    module where it previously did not. The emission gate
    (`anyGlobalCreated || unitInitSet.count(...)`) is unchanged in every
    reachable case and the harness shows no golden movement, but that reasoning
    rests on a non-storable global always being a sem error first (t315).
    Analysis plus absence of churn, not a direct test.
  - **BUCLE/SYNTAX-CHECK-PARITY** — `--syntax-check` is honoured only by the
    dynamic branch of `compile`, and even there a *passing* check exits 4 with a
    `Note:`. Out of scope for this bug, but it is what manufactured the evidence
    that sent the original investigation into the parser.
