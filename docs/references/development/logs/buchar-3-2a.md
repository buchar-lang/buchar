<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2A - `@text[mode=plain|units]`: the Symbolic VM becomes observable

**Commit:** `06ed3b3b` (2026-07-29)

`@text` is evaluated at compile time and replaced by an ordinary string literal,
so a symbolic expression can be printed without any `@` node reaching BIR.
`mode` is a compile-time enum: `plain` (the default, and what bare `@text(e)`
means) renders the expression, `units` appends one result-unit suffix
(`2 * k * x [newton]`). DG-3-B1 (surface), DG-3-B2 (two-stage pipeline) and
DG-3-B3 option 3 (structured result contract) were implemented as approved.

**The two-stage pipeline (DG-3-B2).** `@text[mode=units]` needs the resolved
quantity type of its operand, which the pre-package stage cannot have. So the VM
now has two stages: `symbolic-eliminate` (pre-package) evaluates `@d`,
`@simplify` and `@text[mode=plain]` and *defers* unit-aware text; ordinary
semantics types the operand; `symbolic-render` (post-package) finishes the job
against the populated context. `SemanticBridgePass.phase` gained `post-package`
in core, run directly against `result.sem` rather than through a `PassManager`
(which owns its Context by value). The hardcoded plan gets the same pass last,
after `fixup-recursive-call-types`.

Two consequences were load-bearing and are worth remembering:

- **The enum parameter must be consumed.** `mode=units` is spelled as a bare
  identifier, so a deferred node made name resolution report
  `unknown identifier 'units'`. Stage 1 now rewrites that identifier into an
  inert string literal — driven by the signature table, so any future enum
  parameter is normalised for free. Validation accepts both spellings, because
  shape checking runs again in the typed stage.
- **Late replacement must erase semantic facts first.** The replaced subtree has
  already been visited, so its nodes are keys in all nine pointer-keyed
  `sem::Context` maps. They are erased before `setField` frees the subtree, and
  the new string literal is given the `string`/`RValue` facts the ordinary
  `string_literal` rule would have stamped.

**Result contract (DG-3-B3).** `OperatorSig` now declares a `ResultContract`
(domain + rule) and the evaluator returns an AST-independent `VMResult` variant.
A bridge materialiser checks three separate things: the alternative matches the
declared rule, the materialised AST root is legal for that rule, and — left to
ordinary semantics — the value is acceptable where it stands. The first two are
internal-error diagnostics, never user errors. An algebraic result is
deliberately a *family* of roots (number, identifier, operation, call), which
t473 exercises; `@text` must materialise exactly a `StringLiteralASTNode`.

**A pre-existing use-after-free was fixed on the way.** `SymbolicDecl` cached
the declaration's *body* pointer, but the rewrite walk replaces a `@` node by
storing into its parent's field — which frees the old subtree. For
`let f(x) = @d[x](g);` the body *is* that node, so the next declaration to
inline `f` read freed memory (observed as `'' cannot appear inside a symbolic
expression`). The decl now stores the declaration node and reads `BODY` lazily.
This reproduces at HEAD and is independent of 3-2A.

`splitQuotient`/`negativeSummand` were also promoted out of two anonymous
namespaces into `symbolic_term`, since the renderer and the term→AST synthesis
must invert `makeSub`/`makeDiv` identically or `@text(e)` would disagree with the
code `e` compiles to.

**Files changed** — `src/compiler/sem/execution.cpp` (post-package phase);
`languages/buchar/sem/buchar_sem.json`; `interface/src/buchar_control_panel.cpp`;
`sem/src/symbolic_{pass,term,ops,validate}.cpp`,
`sem/include/.../symbolic_{pass,term,ops}.hpp`; `sem/src/json_hooks.cpp` +
`json_hooks.hpp` (`buchar_infer_symbolic_call_type`,
`buchar_quantity_unit_label`, backstop exemption); tests t464–t473 (new);
language contract §7/§8, AI guide, `todo.md`, `done.md`.

**Generated files regenerated** — `bucle gen --language buchar` +
`submit --what all` (59 files; `sem/src/package.cpp` carries the new
post-package bridge record). Regeneration verified idempotent.

**Validated** — dev + stable presets clean; BUCHAR harness 454/454 (444 + 10
new), dynamic == hardcoded for every case; PASCALLI sem + frontend and BUBAS
frontend + compile green (core semantic execution changed). New-case values
hand-computed: t464 `-k * x`, t466 `[newton]`/`[joule]`/
`[kilogram meter second^-1]`/`[dimensionless]`, t472 second derivative `2 * k`,
t473 `0`/`3`/`7`/`sin(1.5)=0.997495`.

**Remaining risk** — `@text` renders `Call` terms by name, so a builtin renamed
in the term algebra would change golden strings silently. The unit label depends
on `dimCanonicalUnit`/`dimVecKeyToDimName` being populated before
`symbolic-render`; that holds because the pass runs last, but it is an ordering
assumption, not an assertion.
